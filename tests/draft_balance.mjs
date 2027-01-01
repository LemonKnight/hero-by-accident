// node tests/draft_balance.mjs [lobbies per scenario]
import assert from 'node:assert/strict'
const runs = Number(process.argv[2] ?? 5000)
function random(seed) {
  return () => {
    seed = (Math.imul(seed, 1664525) + 1013904223) >>> 0
    return seed / 4294967296
  }
}
function shuffle(a, rng) {
  for (let i=a.length-1; i>0; i--) {
    const j = Math.floor(rng()*(i+1))
    ;[a[i],a[j]] = [a[j],a[i]]
  }
  return a
}
const seats = Array.from({length:8}, (_,i)=>i)
function simulate(seed, pool, cost, style, stats) {
  const deal=random(seed), pick=random(seed+13579), fight=random(seed+24680)
  const [common,rare,epic] = pool
  const types = common[0]+rare[0]+epic[0]
  const tags = shuffle(Array.from({length:42},(_,i)=>i),deal)
  if(types>42) tags.push(...shuffle([...tags],deal).slice(0,types-42))
  const cards=[], stacks=pool.map(([n,count],r)=>{
    const stack=[]
    for(let i=0;i<n;i++) {
      const id=cards.length, tag=tags[id]
      cards.push({r,o:tag%6,d:tag%7})
      for(let j=0;j<count;j++) stack.push(id)
    }
    return shuffle(stack,deal)
  })
  const players=seats.map(()=>({hp:45,n:new Uint8Array(types),
    o:Math.floor(deal()*6),d:Math.floor(deal()*7),first:0}))
  let round=0
  function record(label, group) {
    const s=stats[label] ??= {n:0,two:0,three:0,zero:0,target:0,high:0,epic:0,early:0,any:0}
    for(const p of group) {
      let a=0,b=0,e=0
      for(let i=0;i<types;i++) {
        const k=Math.floor(p.n[i]/cost)
        b+=k
        if(cards[i].r===2) e+=k
        a+=Math.floor((p.n[i]%cost)/(cost/2))
      }
      s.n++; s.two+=a; s.three+=b; s.zero+=b===0; s.target+=b>=2&&b<=4
      s.high+=b>=5; s.epic+=e>0; s.early+=p.first===1; s.any+=a+b>0
    }
  }
  const alive=()=>players.filter(p=>p.hp>0)
  for(let phase=0;phase<5;phase++) {
    const packs=seats.map(()=>phase===0?
      [...stacks[0].splice(-14),...stacks[1].splice(-2)]:[])
    if(phase===0) stacks[3]=shuffle(stacks.flat(),deal)
    else for(const pack of packs) pack.push(...stacks[3].splice(-8))
    let step=0
    for(const steps of [3,2,2,1]) {
      round++
      for(let t=0;t<steps;t++,step++) for(const seat of seats) {
        const p=players[seat], pack=packs[(seat-step+8)%8]
        for(let j=0;j<(phase===0?2:1);j++) {
          let best=-Infinity, index=0
          for(let i=0;i<pack.length;i++) {
            const id=pack[i], c=cards[id], copies=p.n[id]%cost
            const match=Number(p.o===c.o)+Number(p.d===c.d)
            let score=pick()
            // Ghost proxy: rarity first, then original affinities.
            if(p.hp<=0) score+=3*c.r+match
            else if(style!=='random') {
              score+=match+0.45*c.r
              if(style!=='tags' && copies)
                score+=(style==='focus'?2:0.65)*(copies===cost-1?2:1)
            }
            if(score>best) { best=score; index=i }
          }
          const id=pack.splice(index,1)[0]
          if(++p.n[id]===cost && !p.first) p.first=round
        }
      }
      const active=shuffle(alive(),fight)
      if([1,4,7,8,12,16,20].includes(round)) record(round,active)
      const loss=[6,7,8,9,10][phase]
      for(let i=0;i<active.length;i+=2) {
        // Equal win chances. An odd player's clone cannot damage its original.
        const loser=active[i+Number(fight()<0.5)]
        if(loser) loser.hp-=loss
      }
      if(alive().length<=1 || round===20) {
        record('last',active)
        record('winner',alive())
        return
      }
    }
    assert.ok(packs.every(pack=>pack.length===0))
  }
}
for(const pool of [[[10,22],[6,18],[4,14]],[[14,12],[16,9],[12,6]],[[16,12],[16,8],[16,4]]]) {
  assert.equal(pool.reduce((s,[n,c])=>s+n*c,0),384)
  for(const cost of [6,4]) for(const style of ['random','tags','balanced','focus']) {
    const stats={}
    for(let i=1;i<=runs;i++) simulate(Math.imul(i,2654435761),pool,cost,style,stats)
    console.log(pool.reduce((s,[n])=>s+n,0),cost,style,JSON.stringify(stats))
  }
}
