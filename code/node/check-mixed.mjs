// Selected finite checks only. Run with Node.js, no dependencies.
import assert from 'node:assert/strict';
const range=n=>Array.from({length:n},(_,i)=>i);
function walsh(x){
  let y=x.slice();
  for(let d=1;d<y.length;d*=2)for(let i=0;i<y.length;i++)if(!(i&d)){
    const a=y[i],b=y[i+d];y[i]=a+b;y[i+d]=a-b;
  }
  return y;
}
for(const D of [2,4,8,16]){
  let pure=0,mixed=0;
  for(let a=0;a<2**D;a++){
    const x=range(D).map(i=>1-2*((a>>>i)&1)),y=walsh(x);
    assert.equal(y.reduce((s,t)=>s+t*t,0),D*D);
    for(let j=0;j<D;j++)
      assert.equal(Math.abs(y[j])<D,y.some((t,i)=>i!==j && t!==0));
    const i=y.findIndex(t=>t!==0 && Math.abs(t)<D);
    if(i<0){pure++;continue;}
    mixed++;y[i]*=-1;
    assert(walsh(y).every(t=>Math.abs(t)!==D));
  }
  assert.equal(pure,2*D);
  console.log('Walsh order',D,'pure',pure,'mixed',mixed);
}
// Shifts with a strict majority unmarked have at most one marked set.
for(const D of [2,4]){
  const L=6;
  for(let k=0;k<(2*D+1)**(L-1);k++){
    let z=k;
    const v=[0,...range(L-1).map(()=>{const a=z%(2*D+1);z=Math.floor(z/(2*D+1));return a;})];
    const sets=[new Set(),new Set()];
    for(let s=-D;s+Math.max(...v)<=D;s++){
      const w=v.map(x=>x+s);
      [x=>x!==0,x=>Math.abs(x)<D].forEach((f,j)=>{
        const marks=w.map(f);if(marks.filter(Boolean).length<L/2)sets[j].add(marks.join());
      });
    }
    for(const S of sets) assert(S.size<=1);
  }
}
const F=[[1,1,1,1],[1,-1,1,-1],[1,1,-1,-1],[1,-1,-1,1]];
const pairs=[[1,2,2,0],[0,3,2,1],[3,3,3,2],[2,2,2,3]];
for(const [j,[a,b,c,d]] of pairs.entries()){
  // Walsh multiplier of the two summands U and I, independent of P.
  function act(r){return F[j].reduce((s,t,i)=>s+t*F[r][i],0)}
  assert.deepEqual([act(a),act(b),act(c),act(d)],[0,0,0,4]);
}
assert.equal(new Set(pairs.flatMap(([a,b,c,d])=>[4*a+b,4*c+d])).size,8);
for(const P of [5,13,17,29])for(const Q of [5,13,17,29]){
  if(P===Q)continue;
  for(let target=P*Q;target<P*Q+Q;target++){
    const a=range(Q).find(i=>(target-P*i)%Q===0);
    const b=(target-P*a)/Q;
    assert(Number.isInteger(b)&&b>=0&&P*a+Q*b===target);
  }
}
console.log('Majority masks, quotient pivots and residue tests passed.');
