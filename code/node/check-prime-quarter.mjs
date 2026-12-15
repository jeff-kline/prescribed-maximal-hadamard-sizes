// Local checks of ingredients in prime-quarter.md, not the general construction.
import assert from 'node:assert/strict';
const range=n=>Array.from({length:n},(_,i)=>i);
const mat=(n,f)=>range(n).map(i=>range(n).map(j=>f(i,j)));
const dot=(x,y)=>x.reduce((s,t,i)=>s+t*y[i],0);
const tr=A=>mat(A.length,(i,j)=>A[j][i]);
const mul=(A,B)=>{const C=tr(B);return A.map(r=>C.map(c=>dot(r,c)))};
const F=[[1,1,1,1],[1,-1,1,-1],[1,1,-1,-1],[1,-1,-1,1]];
const table=[[1,2,0,2],[0,3,1,3],[3,3,3,2],[2,2,2,3]];
for(const P of [5,13,17]){
 const res=new Set(range(P).map(i=>i*i%P));
 const U=mat(P,(i,j)=>i==j?0:res.has((i-j+P)%P)?1:-1);
 assert.deepEqual(mul(U,U),mat(P,(i,j)=>P*Number(i===j)-1));
 const act=(a,b,j)=>mat(P,(s,t)=>F.reduce((z,_,u)=>z+F[j][u]*(F[a][0]*F[a][u]*U[s][t]+F[b][0]*F[b][u]*Number(s===t)),0));
 for(const [j,[a,b,c,d]] of table.entries()){
    assert.deepEqual(act(a,b,j),mat(P,()=>0));
    const V=act(c,d,j);
    assert.deepEqual(V,mat(P,(s,t)=>j<2?4*U[s][t]:4*Number(s===t)));
    const Z=mul(V,tr(V));
    for(const m of [9,11,21,23]){
      const scale=16*(j<2?P:1);
      assert(range(m).some(x=>x*scale%m===1));
      for(let r=1;r<P;r++)for(let i=0;i<P;i++)
        assert.equal(Z[i][r]-Z[i][0],scale*(Number(i===r)-Number(i===0)));
    }
 }
}
for(let L=4;L<=12;L+=2){
 for(let code=0;code<3**L;code++){
   let a=code, sum=0,sq=0,c=[0,0,0];
   for(let j=0;j<L;j++){const v=a%3;a=Math.floor(a/3);sum+=v;sq+=v*v;c[v]++;}
   if(L*sq-sum*sum<L)assert(Math.max(...c)>=L-1 && !((c[0]>0)&&(c[2]>0)));
 }
}
console.log('Four Walsh gaps and pivots checked at P=5,13,17 with odd prime and composite moduli. Half variances checked through size 12 for levels 0,1,2.');
