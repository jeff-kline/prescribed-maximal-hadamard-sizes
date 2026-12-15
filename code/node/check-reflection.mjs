// Private finite tests. Node.js, no dependencies.
import assert from 'node:assert/strict';
const range=n=>Array.from({length:n},(_,i)=>i);
const gcd=(a,b)=>b?gcd(b,a%b):a;
const pop=x=>x?1+pop(x&(x-1)):0;
for(let a=0;a<16;a++){
  const x=range(4).map(i=>1-2*(a>>i&1));
  const y=x.map(t=>t-x.reduce((u,v)=>u+v,0)/2);
  assert.equal(y.reduce((s,t)=>s+t*t,0),4);
  assert(y.every(t=>(t&1)===1-pop(a)%2));
  assert.deepEqual(y.map(t=>t-y.reduce((u,v)=>u+v,0)/2),x);
}
function C(r,x,y){return x!==y && !!(r & (1<<Math.floor(Math.log2(x^y))));}
let cases=0;
for(const g of [8,16,32])for(let r=1;r<g;r+=2){
  for(let w=0;w<32*g;w++){
    const c=w%4||4;
    const l=range(8*g).map(i=>8*g+3*i+((3-8*g%3)%3)).find(t=>(4*r*t-w+c)%(32*g)===0);
    assert(l>=8*g && l<32*g);
    const A=1+4*l*g;
    assert.equal(gcd(A*r+g*c,A),1);
  }
  // Enumerate the actual D places and Walsh masks. The local model
  // takes small l independently of the previous congruence check.
  for(const l of [1,3,5])for(const c of [1,2,3,4]){
    const groups=[
      [[-l,(r&2)?1:0,15]],[[0,0,3],[0,1,3]],[[1,0,5],[1,2,5]],
      [[0,0,15]],[[0,1,15]]
    ]; // outer center, inner column, set of beta bits
    const counts=Array(8).fill(0);
    let odd=0,one=0,two=0;
    for(let a=-2*l;a<=l+1;a++)for(const anti of [0,1])
    for(let b=0;b<g;b++)for(let i=0;i<g;i++){
      function mask([u,j,bits]){
        let hit=false;
        if(a===u)hit=!anti && (b===0?C(r,i,j):C(c,b,0));
        else hit=Math.abs(a-u)<=l && C(r,i,j);
        if(!hit)return 0;
        // Permit either Young flip, shared by both inner columns.
        return a!==u && ((a+u+b+anti)&1)?((bits&5)<<1)|((bits&10)>>1):bits;
      }
      const [f,x,y,s,t]=groups.map(G=>G.reduce((m,z)=>m^mask(z),0));
      odd+=pop(f|x|y);one+=pop(s);two+=pop(s|t);
      for(let j=1;j<=7;j++)
        counts[j]+=pop((j&1?f:0)^(j&2?x:0)^(j&4?y:0));
    }
    const A=1+4*l*g;
    assert.equal(one,4*(A*r+g*c));assert.equal(two,one+4*A);
    assert.equal(odd%2,1);
    assert(Math.min(...counts.slice(1))>=4*g);
    cases++;
  }
}
// Form the four entries directly from the possible block types.
// -1 denotes D0, 0..3 denote the Walsh types.
const beta=range(4);
for (let L=1; L<16; L++) if(pop(L)===2)
for(const i of [-1,0,1,2,3])for(const j of [-1,0,1,2,3])
if(i===j || (i<=0 && j<=0))
for(const a of beta)for(const flip of [0,1])for(const eq of [false,true])
for(const sign of [1,-1]){
  function entry(k,b){
    const x=a^flip;
    return k===-1?(eq && x===b?-1:1):(-1)**pop((x^b)&k);
  }
  const cols=beta.filter(b=>L>>b&1);
  const v=cols.map(b=>entry(i,b)).concat(cols.map(b=>sign*entry(j,b)));
  const bad=v.reduce((p,t)=>p*t,1)<0;
  assert.equal(bad,eq && i!==j && !!(L>>(a^flip)&1));
  assert.equal(beta.map(b=>entry(i,b)).reduce((p,t)=>p*t,1)<0,i===-1 && eq);
}
// For scalar entries in the two matrix factors, actually apply both
// transposed shifts and then undo the translations on the two bands.
for(const q of [33,53])for(const u of [6,10])for(const a of [1,3,5]){
  const N=2*q;
  function shift(v,d){
    const out=Array(N).fill(0);
    for(const [i,x] of v.entries())out[(i+d+N)%N]=(i+d<0||i+d>=N?-1:1)*x;
    return out;
  }
  const I=range(a).flatMap(i=>[i,i+q]);
  for(const k of I){
    const v=range(N).map(i=>+(i===k));
    const parts=[[-u,3],[u,-3],[-q-u,7],[-q+u,7]].map(([d,t])=>shift(v,d).map(x=>t*x));
    const total=range(N).map(i=>parts.reduce((s,t)=>s+t[i],0));
    const plus=shift(total,u),minus=shift(total,-u),wrap=shift(v,-q);
    for(const i of I){
      assert(plus[i]-minus[i]===6*v[i]);
      assert(plus[i]+minus[i]===14*wrap[i]);
    }
  }
}
console.log(cases,'local layouts passed. Reflection, residue, direct block parity and signed shift checks passed.');
