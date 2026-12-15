# Section 2 edits check (cold examiner)

Scope: five passages of `paper/main.tex` Section 2 (`sec:core`), lines 111, 131, 157, 172, 180. Sources read: Kline two-thirds paper, Sections 2 to 6 (lines 84 to 202); Young 2612.12372v1, Lemma 2 and Sections 2 and 3 (lines 43 to 340). Everything was checked by hand. No code was run.

## 1. "The matrix $S$ is nonsingular and commutes with $G=\dots$" (line 111): PASS

- Young's Lemma 2 (young l.71–73) requires $R,Q_0,Q_1,L_\nu$ to commute pairwise. Each $t\times t$ block of $S$ (young l.305–319) is $\pm$ a block of the form $D$, $Q_0$, $Q_1$ or $L_\nu$, possibly multiplied by $R$ (the entries of $H_U$ are $\pm I_t,\pm R$). So every block commutes with $Q_0$ and $Q_1$.
- I also checked the commutation directly for the types listed in kline §6 (l.177). For example, $(F_i\otimes U)(F_0\otimes J)=0=(F_0\otimes J)(F_i\otimes U)$ because $UJ=JU=0$. Also $F_jF_0=F_0F_j=4\delta_{j0}F_0$, and $RQ_jR=Q_j$.
- Write $X=nI_t-s_0Q_0-s_1Q_1$. The blocks of $SG$ are $S_{ab}X$ and those of $GS$ are $XS_{ab}$, so $SG=GS$. $G$ is positive definite: its eigenvalues are $n$, $\lambda_0$ and $\lambda_1$, and each is positive. Hence $S$ is nonsingular, $S\Tr=S^{-1}G$ and $S\Tr S=S^{-1}GS=G$. The argument is correct, and it agrees with kline §5 (l.162, 167).
- Documentation: the symbol $G$ is used here for the Gram matrix, but in the Introduction (l.70) and from l.183 onward it means the reflection $I_4-J_4/2$. Rename one of them.

## 2. "In [young, §2] and [kline, §4] the Paley types …" (line 131): PASS

- Table convention: Young (l.122–130) gives $F_i\otimes U\pm F_j\otimes I_P$ the multiplicity $r_{ij}$, and $x_j,y_j$ are the row and column sums of $(r_{ij})$. So the row index belongs to the $U$ factor, as the passage states. The counts table (young l.133–137) shows that the Gram depends on the table only through its margins: the pair sum is $2(F_i^2\otimes U^2+F_j^2\otimes I)$. This justifies "any nonnegative table with these margins". Neither source says so in words, but it follows directly (documentation).
- Margins: $x_0,x_1\in(M/P-P,M/P]$ and $x_{2,3}=M/P-2M/(P(P+1))+O(P)$, so $x_i\sim M/P$. Since $u_0=u_1=0$ and $x_j>M/P-P$, we get $0\le y_{0,1}=M-Px_{0,1}<P^2=o(M/P)$ (by $P^3=o(M)$), and $y_{2,3}=2M/(P+1)+O(P^2)\sim2M/P$. These match young l.147–159 and kline l.136–140.
- Prefill: each row loses about $0.2M/P$ and each of columns 2 and 3 loses about $0.4M/P$, so every remaining margin is nonnegative. I also checked the eight zero and pivot types against $F_if_j=4\delta_{ij}f_j$: each acts on its mode as the table says, and all eight types are distinct.

## 3. "$t(N_P-h)=s_0+s_1-2N_P\le3\Delta_P/8+1$ …" (line 157): PASS

- $tN_P=n-2N_P$ and $th=n-s_0-s_1$, which gives the identity. Using $s_0\le N_P+\Delta_P/8+1$ and $s_1\le N_P+\Delta_P/4$ gives the bound $3\Delta_P/8+1$.
- $s_1-h=(s_1-N_P)+(N_P-h)\le\Delta_P/4+(3\Delta_P/8+1)/t\le\Delta_P/2$. Adding $l\le\tau h$ gives $\le\Delta_P/2+\tau h$.
- With $\tau\le1/2$ and $h\le N_P\le s_1$, we have $\tau h\le16s_1/32$, so the claim reduces to $\Delta_P/2+180\le3s_1/32$. This holds for large $n$, since $\Delta_P/N_P=(t+2)/t^2\to0$.
- Lower end: $s_1-h+l\ge\Delta_P/8+1\ge126$. Here $h\le N_P$ holds because $s_0,s_1\ge N_P$.
- Bonus check of the range claim: the Frobenius number of $\{8,19\}$ is 125. Take $a\le18$. Then $a+b=(d+11a)/19\le N'+18/19$ with $N'=s_1/32$, and since $a+b$ is an integer, $a+b\le N'$. So the endpoints $126$ and $19s_1/32-180$ are correct and tight in this sense.

## 4. "The Paley types $F_a\otimes U\pm F_j\otimes I_P$ with $j\in\{0,1\}$ …" (line 172): PASS (one sharpening)

- Offsets: in Young's units, the list length $l_\nu$ equals $r_{ij}$ for each sign. So columns 0 and 1 use $2(y_0+y_1)<4P^2$ offsets. ✓
- $P^2=o(q)$: $q\ge 2E\asymp M/P$, and $P^3/M=O(g^{-4})$ (l.116) gives $P^2/q=O(g^{-4})\to0$. Directly: $q\asymp n^{2/3}$ and $P^2\asymp n^{2/3}g^{-4}$. ✓
- Touched columns: the dropped rows have outer indices in a window of width $w=\lceil l/K\rceil\le2\tau q+1$. Let the acting outer differences form $c=O(1)$ intervals of total length $L'$. Then the touched block columns number at most $K(L'+cw)$, out of $h=2qK$, which gives $L'/(2q)+O(\tau)+o(1)$. The blocks acting on direction $j\in\{0,1\}$ are: outer difference 0 ($Z$), $z^q$, the exceptional list ($\ell<32g$), the $Q_j$ lists ($b_j=O(g^4)$) and the Paley column-$j$ lists ($<4P^2$). All of these are $o(q)$. So the bound $(O(1/P_*+\tau)+o(1))h$ follows.
- Sharpening (optional): $F_j\otimes(J-2I_P)$ and $F_j\otimes J$ occur only for $j=2,3$ and annihilate $v_0,v_1$. So for $T_0,T_1$ the touched count is actually $(O(\tau)+o(1))h$, and the $O(1/P_*)$ term is not needed there. The remark that $L_0'/q=O(1/P)$ follows from kline §6 is also correct: kline l.180 allows $O(n/P^2)$ non-Paley blocks per row, each offset gives $\asymp K$ blocks per row, and $q\asymp n/(KP)$.

## 5. "$\lambda_j=n-ts_j\ge2N_P-t\Delta_P/4\ge13N_P/8$ …" (line 180): PASS

- $n-tN_P=2N_P$, which gives the first inequality, using $s_j\le N_P+\Delta_P/4$. For $j=0$ this needs $\Delta_P/8+1\le\Delta_P/4$, which holds for large $n$.
- $t\Delta_P=n/t=N_P(t+2)/t\le3N_P/2$ iff $t\ge4$. Then $2N_P-3N_P/8=13N_P/8$. This matches kline §5 (l.157, 160).

## Overall verdict: PASS

There are no errors, gaps or missing hypotheses in the five passages. Two non-blocking items: (i) documentation: $G$ is overloaded between the Gram matrix at l.111 and $I_4-J_4/2$; (ii) sharpening: in passage 4 the $O(1/P_*)$ term is unnecessary for $T_0,T_1$.
