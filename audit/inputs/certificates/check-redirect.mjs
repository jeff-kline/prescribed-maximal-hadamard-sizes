// Independent scalar checks. Run with Node.js. No packages.
import assert from 'node:assert/strict';
const four=[0,1,2,3],signs=t=>four.map(i=>(t>>i&1)?-1:1);
const walsh=x=>four.map(i=>four.reduce((s,j)=>s+x[j]*(-1)**((i&j&1)+((i&j)>>1)),0));
const blocks=[];
for(let a=0;a<16;a++)for(let b=0;b<16;b++)for(let c=0;c<16;c++){
 const u=signs(b),v=signs(c);
 const X=walsh(signs(a)),Y=walsh(four.map(i=>(u[i]-v[i])/2)),Z=walsh(four.map(i=>(u[i]+v[i])/2));
 blocks.push({X,Y,Z});
}
const isTail=b=>b.Z.slice(0,2).some((z,i)=>Math.abs(z)===4&&z*b.X[i]>=0);
const isD2=b=>b.Z[2]===4&&b.X[2]===2&&b.X.every((x,i)=>i===2||x===-2);
const pure=b=>b.Z.slice(0,2).some((z,i)=>Math.abs(z)===4&&z===b.X[i]);
let total=0,direct=0;
for(let p=1;p<128;p+=4){
 const key=({X,Y,Z},shift)=>four.flatMap(i=>{
  const x=X[i],y=Y[i],z=Z[i];
  const a=[(x-z)**2+p*y*y-shift,2*(x-z)*y];
  if(i>=2)a.push((x+(p-1)*z)**2-shift);
  return a.map(t=>t&127);
 }).join(',');
 const tab=new Map();
 for(const b of blocks){
  const k=key(b,0);if(!tab.has(k))tab.set(k,[]);tab.get(k).push(b);
 }
 for(const a of blocks)for(const b of tab.get(key(a,4))??[]){
   total++;assert(isTail(b));
   if(isD2(a)){direct++;assert(pure(b));}
 }
}
assert.equal(total,5120);assert.equal(direct,64);
console.log({rawBlocks:blocks.length,orderedPairsConsidered:32*blocks.length**2,total,direct});
// Test the redirected Gram and both appended widths with integer arithmetic.
// Width choices are arithmetic controls only, no full core built here.
const mod=(a,b)=>(a%b+b)%b;
const g=256n,K=g*g,P=7340033n,t=4n*P;
assert.equal((P-1n)%(8n*K),0n);
for(let a=2n;a*a<=P;a++)assert(P%a!==0n);
for(let j=1n;j<256n;j+=2n){
 const c=j%4n,c1=224n,c0=g-1n-c-c1,ell=j*3n;
 const A=1n+4n*ell*g,d=A*j+g*c,B=[A*(g-j)+g*c0+K,g*c1];
 const M=P**4n+j*P+5n,n=128n*K*M+4n*d,N=n/(t+2n)+1n;
 const L=d*(P-1n)/(8n*K),u=M%(P+1n),E=4n*(M-u)/(P+1n);
 const x0=M/P-j,x1=M/P-mod(M/P-4n*M+L+x0,P),V=E-x0-x1;
 const x2=V/2n-mod(V/2n+4n*u-L,P),x=[x0,x1,x2,V-x2];
 const y=x.map((v,i)=>M-P*v-(i===2?4n*u:0n));
 const z=[0n,0n,(x2-(P-4n)*u-L)/P,x[3]/P];
 const s=[],b=[];
 for(let i=0;i<2;i++){
  const top=32n*K*x[i]-t*B[i];b.push((top-N)/(4n*t*K));s.push(top-b[i]*4n*t*K);
  assert(s[i]>=N&&s[i]<=N+n/(4n*t*t));
 }
 const sum=v=>v.reduce((s,t)=>s+t,0n);
 assert.equal(sum(x),sum(y));assert([...x,...y,...z,...b].every(a=>a>=0n));
 const h=d+sum(B)+4n*K*(2n*(E+u+sum(z))+sum(b));
 assert.equal(n,h*t+sum(s));assert(s.every(v=>v>=h));
 for(let i=0;i<4;i++){
  const ui=i===2?u:0n;
  assert.equal(4n*d+128n*K*(P*x[i]+y[i]+4n*ui),n);
  const constant=4n*d+128n*K*(y[i]+(P-2n)**2n*ui+P*P*z[i])
    +(i===2?d*t*(t-4n):0n)+(i<2?(B[i]+4n*K*b[i])*t*t+s[i]*t:0n);
  assert.equal(constant,n);
 }
}
console.log('128 scalar Gram, multiplicity and width controls passed.');
