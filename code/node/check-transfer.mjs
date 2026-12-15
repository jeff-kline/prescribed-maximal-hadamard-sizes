// Elementary bounds in partial-basis.md only. This is not a proof of the asymptotic inputs.
import assert from 'node:assert/strict';
// sqrt(0.02) < .15. Lower bound for left side of the Bessel contradiction.
assert(15**2>200);
assert(1625*99**2*10 > 101**2*115**2);
const rho=1e-5;
assert(1-(1+rho/10)/(1+rho) > rho/2);
assert(1-(1-rho/10)/(1+rho)**2 < 3*rho);
assert(8*.45/(32*300)>3*rho);
assert(2/256+.002<.01);
for(let a=126;a<126+19;a++){
  const i=Array.from({length:19},(_,j)=>j).find(j=>(a-8*j)%19===0);
  assert(a>=8*i);
  assert(i+(a-8*i)/19<=a/8);
}
// Difference-support calculation for several finite sizes, including wrap-around.
for(const q of [1025,4097,13001]) {
  const L=Math.floor(q/1200), r=Math.floor(2*q/256), bad=new Set();
  for(let i=0;i<r;i++)for(let s=-L;s<=L;s++)for(const b of [0,q])
     bad.add((2*q+i+s+b)%(2*q));
  assert(bad.size<=2*(r+2*L));
  assert(100*bad.size<2*q);
  assert(300*r>=2*q);
}
console.log('Bessel slack, targeting margins, coin counts and sample cyclic supports passed.');
