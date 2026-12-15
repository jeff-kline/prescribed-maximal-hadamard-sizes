// Run with node check.mjs.
// Robinson, Amicable orthogonal designs (1976), Lemma 1, p. 305.
// Walsh–Paley signs are encoded as (diagonal, character, constant off diagonal)
// for each of the four translation offsets.
const top = [
[1,2,3,2,4,3,4],
[3,-2,4,-2,4,-3],
[1,3,-4,-2,4],
[-4,-3,4,2],
[1,2,-3],
[-3,-2],
[1]
];
const B = [
[1,1,-1,1,-1,-1,1,-1],
[1,-1,1,1,-1,1,-1,-1],
[-1,1,-1,-1,-1,1,-1,-1],
[1,1,-1,1,1,1,-1,1],
[-1,-1,-1,1,1,1,1,-1],
[-1,1,1,1,1,-1,-1,-1],
[1,-1,-1,-1,1,-1,-1,-1],
[-1,-1,-1,1,-1,-1,-1,1]
];
const mul=(a,b)=>a.map(ar=>b[0].map((_,j)=>ar.reduce((sum,x,k)=>sum+x*b[k][j],0)));
const eye=n=>Array.from({length:8},(_,i)=>Array.from({length:8},(_,j)=>i===j?n:0));
const transpose=a=>a[0].map((_,j)=>a.map(r=>r[j]));
const coeff=[1,2,3,4].map(x=>B.map((row,i)=>row.map((_,j)=>{
 if(i===j)return 0;
 const v=i<j?top[i][j-i-1]:-top[j][i-j-1]; return Math.abs(v)===x?Math.sign(v):0;
})));
const same=(a,b)=>JSON.stringify(a)===JSON.stringify(b);
const test = { symmetric:same(B,transpose(B)), hadamard:same(mul(B,B),eye(8)), masks:coeff.map((a,i)=>({gram:same(mul(a,transpose(a)),eye(i===0?1:2)),ami:same(mul(a,B),transpose(mul(a,B))),anti:coeff.slice(0,i).every(b=>same(mul(a,transpose(b)),mul(b,transpose(a)).map(row=>row.map(x=>0-x))))}))};
if (!test.symmetric || !test.hadamard ||
    test.masks.some(mask => !mask.gram || !mask.ami || !mask.anti)) {
  throw Error("The order-eight mask identities failed");
}

function enumerate(P) {
const words = Array.from({length:16},(_,q)=>Array.from({length:4},(_,a)=>(q>>a&1)?-1:1));
const chi=(j,a)=>(((j&a)&1)^((j&a)>>1&1))?-1:1;
const b=[[1,0],[-1,0],[0,1],[0,-1]];
const accum=[];
for(const x of words) for(let o=0;o<256;o++) {
 const y=Array.from({length:4},(_,a)=>b[o>>2*a&3][0]),z=Array.from({length:4},(_,a)=>b[o>>2*a&3][1]);
 const trans=v=>Array.from({length:4},(_,j)=>v.reduce((s,u,a)=>s+chi(j,a)*u,0));
 const X=trans(x),Y=trans(y),Z=trans(z);
 const A=X.map((u,j)=>(u-Z[j])**2+P*Y[j]**2);
 const B=X.map((u,j)=>2*(u-Z[j])*Y[j]);
 const C=X.map((u,j)=>(u+(P-1)*Z[j])**2);
 accum.push({x,y,z,X,Y,Z,A,B,C});
}
return accum;
}

function fit(p, m, depth = 5, width1 = true, traceConstraint = false) {
 const md=2**depth;
 const types=enumerate(p).filter(x=>x.Z[0]===0&&x.Z[1]===0);
 const v=a=>{
   const signature=[...a.A,...a.B,a.C[2],a.C[3],...(width1?[a.C[1],a.C[0]]:[])].map(x=>x/4);
   if (traceConstraint) {
     const mismatches=a.x.filter((x,i)=>x*a.z[i]===-1).length;
     signature.push(mismatches-(p+1)*a.z.filter(Boolean).length/4);
   }
   return signature;
 };
 const cap=j=>j===11?4:md;
 const norm=w=>w.map((x,j)=>((x%cap(j))+cap(j))%cap(j));
 const key=w=>norm(w).join(',');
 const small=w=>w.map((x,j)=>x& (j===11?3:7)).join(',');
 const zero=[m,m,m,m,0,0,0,0,m,m,...(width1?[m,m]:[]),...(traceConstraint?[m]:[])];
 const all=Array.from(new Map(types.map(a=>[key(v(a)),{a,w:v(a)}])).values());
 const at=k=>Array.from(new Map(all.map(({a,w})=>{const u=norm(w.map(x=>x*k));return [key(u),{a,w:u}]})).values());
 const add=(a,b)=>norm(a.map((x,i)=>x+b[i]));
 const sub=(a,b)=>norm(a.map((x,i)=>x-b[i]));
 const low=[];
 const A=at(1),B=at(2);
 for(let i=0;i<A.length;i++)for(let j=0;j<=i;j++) {
   const w=add(A[i].w,A[j].w);
   if(w.every((x,k)=>(x&1)===(zero[k]&1)))low.push({w,masks:[A[i].a,A[j].a]});
 }
 const hi=new Map();
 for(const a of at(8))for(const b of at(16))hi.set(key(add(a.w,b.w)),[a.a,b.a]);
 const mid=new Map();
 for(let i=0;i<B.length;i++)for(let j=0;j<=i;j++)for(let k=0;k<=j;k++){
   const w=add(add(B[i].w,B[j].w),B[k].w),mod8=small(w);
   if(!mid.has(mod8))mid.set(mod8,new Map());
   const group=mid.get(mod8);
   if(!group.has(key(w)))group.set(key(w),{w,masks:[B[i].a,B[j].a,B[k].a]});
 }
 for(const {w,masks} of low){
   const target=sub(zero,w);
   for(const p of (mid.get(small(target))?.values()??[])){
     const h=hi.get(key(sub(target,p.w)));
     if(h)return [...masks,...p.masks,...h].map(a=>[a.x,a.y,a.z]);
   }
 }
 return null;
}

const weightedMasks = [1, 1, 2, 2, 2, 8, 16];
function verifyWitness(prime) {
  const witness = fit(prime, 5);
  if (!witness) throw Error("Expected a witness for m = 5");
  const types = enumerate(prime);
  const chosen = witness.map(signs => {
    const key = JSON.stringify(signs);
    return types.find(block => JSON.stringify([block.x, block.y, block.z]) === key);
  });
  const signature = chosen.reduce((sum, block, i) => {
    const v = [...block.A, ...block.B, ...block.C].map(x => x / 4);
    return sum.map((x, j) => x + weightedMasks[i] * v[j]);
  }, Array(12).fill(0));
  const expected = [20*prime+17, 5, 5, 389, 0, 0, 0, 0, 17, 5,
    3*(2*prime-1)**2+2, 24*(2*prime-4)**2+5];
  if (!same(signature, expected)) throw Error("Unexpected spectral signature");
  return signature;
}

const primeClasses = [1, 5, 9, 13, 17, 21, 25, 29];
for (const p of primeClasses) {
  for (const m of [1, 17]) {
    // Grant arbitrary widths by omitting the two exceptional constants.
    if (fit(p, m, 5, false)) throw Error(`Unexpected lift at p = ${p}, m = ${m}`);
  }
}

const supportedLowResidues = [];
for (let m = 1; m < 32; m += 2) {
  if (m % 16 === 1) continue;
  const p = m % 16 === 9 ? 109 : 41;
  if (!fit(p, m)) throw Error(`Missing low-bit witness at p = ${p}, m = ${m}`);
  supportedLowResidues.push({m, primeClass: p % 32});
}

// Check a seed with compatible low widths and with the total Gram trace.
const subclassSeed = fit(9, 5, 5, true, true);
if (!subclassSeed) throw Error("Missing subclass seed");
const seedMismatchCount = subclassSeed.reduce((sum, [x,,z], i) =>
  sum + weightedMasks[i]*x.filter((entry,j)=>entry*z[j]===-1).length, 0);
const seedConstantCount = subclassSeed.reduce((sum, [,,z], i) =>
  sum + weightedMasks[i]*z.filter(Boolean).length, 0);
if (seedMismatchCount !== 35 || seedConstantCount !== 76) {
  throw Error("Unexpected subclass seed budget");
}

const prime = 65537n;
const m = 8796495683589n;
const n = 4n * m;
const remainder = m % ((prime + 1n) / 2n);
const bulkBudget = n / (2n * (prime - 3n)**2n);
if (n >= 2n * prime * (prime - 5n)**2n || remainder <= bulkBudget) {
  throw Error("Expected the bulk obstruction in the example");
}
console.log(JSON.stringify({m5Prime97Signature: verifyWitness(97),
  excludedPrimeClasses: primeClasses, excludedMResidues: [1, 17],
  supportedLowResidues,
  subclassSeed: {primeClass: 9, m: 5, seedMismatchCount, seedConstantCount},
  bulkExample: {p: Number(prime), n: Number(n), leastRemainder: Number(remainder),
    integerBudget: Number(bulkBudget)}
}, null, 2));
