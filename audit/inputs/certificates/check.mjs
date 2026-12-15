// node check.mjs   No dependencies, no network access. The only data are certificates.json.
import assert from 'node:assert/strict';
import { readFileSync } from 'node:fs';
const data=JSON.parse(readFileSync(new URL('./certificates.json',import.meta.url)));
const cols=Array.from({length:32},(_,i)=>i);
const entry=(r,j)=>1-2*((r>>>j)&1);
function gram(A){
  assert(A.length>=13 && A.length<=24);
  for(const r of A) assert(Number.isInteger(r)&&r>=0&&r<2**32);
  for(let i=0;i<A.length;i++)for(let k=0;k<=i;k++)
    assert.equal(cols.reduce((s,j)=>s+entry(A[i],j)*entry(A[k],j),0),i===k?32:0);
}
// Signed sums of vectors mod p. A pair fits exactly as one Number below p^2 < 2^40.
const p=1000003;
const mod=x=>((x%p)+p)%p;
for(let i=2;i*i<=p;i++) assert(p%i!==0);
// Full column rank of the stacked array permits lifting each modular
// row relation even when the Hadamard order h is divisible by p.
function fullRank(rows){
  const M=rows.map(r=>cols.map(j=>entry(r,j)));
  for(const j of cols){
    const i=M.findIndex((r,l)=>l>=j && mod(r[j])!==0);
    assert(i>=j);
    [M[i],M[j]]=[M[j],M[i]];
    for(let l=j+1;l<M.length;l++){
      const a=M[j][j],b=M[l][j];
      for(let k=j;k<32;k++) M[l][k]=mod(a*M[l][k]-b*M[j][k]);
    }
  }
}
function half(vectors){
  let L=[0];
  for(const [a,b] of vectors){
    const out=[];
    for(const z of L){
      const u=Math.floor(z/p),v=z%p;
      out.push(mod(u+a)*p+mod(v+b),mod(u-a)*p+mod(v-b));
    }
    L=out;
  }
  return L;
}
function obstruct(U){
  const L=new Set(half(U.slice(0,16)));
  // The sum sets are closed under negation.
  return half(U.slice(16)).every(x=>!L.has(x));
}
assert.equal(obstruct(cols.map(()=>[1,0])),false);
assert.equal(obstruct(cols.map(j=>[+(j===0),0])),true);
const sums=new Set();
for(const [A,B,c,d] of data.pairs){
  gram(A);gram(B);
  fullRank(A.concat(B));
  const D=[32-A.length,32-B.length];
  const U=cols.map(j=>[c,d].map(t=>{
    assert.equal(t.length,A.length+B.length);
    assert(t.every(x=>Number.isInteger(x)&&Math.abs(x)<p));
    const value=A.reduce((s,r,i)=>s+t[i]*entry(r,j),0);
    const other=B.reduce((s,r,i)=>s+t[A.length+i]*entry(r,j),0);
    assert.equal(mod(value+other),0);
    return mod(value);
  }));
  assert(obstruct(U));
  for(let a=0;a<=14;a++)for(let b=0;a+b<=14;b++)sums.add(a*D[0]+b*D[1]);
  console.log('Simultaneous modular certificate passed for',...D);
}
assert(data.pairs.some(([A,B])=>A.length===24 && B.length===13));
const [A,B]=data.special;
gram(A);gram(B);
assert.equal(A.length,14); assert.equal(B.length,13);
assert.equal(A[0],0);assert.equal(B[0],0);
// Find all possible supports by incremental intersection of binary equations.
// Maintain a basis of the kernel. If a functional is nonzero, remove a
// pivot and add it to every other basis vector with nonzero value.
function parity(x){let t=0;while(x){x&=x-1;t^=1}return t}
let basis=cols.map(j=>1<<j);
for(const r of [-1,...A,...B]){
  const l=basis.findIndex(x=>parity(x&r));
  if(l<0)continue;
  const [u]=basis.splice(l,1);basis=basis.map(x=>parity(x&r)?x^u:x);
}
let supports=[0];
for(const v of basis)supports=supports.concat(supports.map(x=>x^v));
assert.equal(new Set(supports).size,64);
// Ternary kernel with exactly these nonzeros. Exact signed dot products.
function hits(M,T){
  function list(J){
    let V=[M.map(()=>0)];
    for(const j of J){
      const V1=[],col=M.map(r=>entry(r,j));
      for(const z of V)for(const a of [-1,1])V1.push(z.map((x,i)=>x+a*col[i]));
      V=V1;
    }
    return V.map(z=>z.join(','));
  }
  const i=T.length>>1,lo=new Set(list(T.slice(0,i)));
  return list(T.slice(i)).some(v=>lo.has(v));
}
assert(hits(A,[]));assert(hits(A.slice(0,1),[0,1]));assert(!hits(A,[0]));
for(const t of supports){
  const J=cols.filter(j=>(t>>>j)&1),K=cols.filter(j=>!((t>>>j)&1));
  assert(!(J.length<=K.length?hits(A,J)&&hits(B,K):hits(B,K)&&hits(A,J)));
}
console.log('Deficit 37 passed, all',supports.length,'possible supports checked, including empty and full.');
sums.add(37);
const gaps=Array.from({length:126},(_,i)=>i).filter(i=>!sums.has(i));
assert.deepEqual(gaps,[1,2,3,4,5,6,7,9,10,11,13,21]);
console.log('Through 125 with at most 14 slots, uncovered deficits:',gaps.join(' '));
// For d >= 126 the paper argument uses the unique i in [0,18] with 8i = d mod 19.
for(let d=126;d<145;d++)assert(cols.slice(0,19).some(i=>(d-8*i)%19===0 && d>=8*i));
console.log('Residue check passed.');
