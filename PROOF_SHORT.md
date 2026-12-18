# A short bound for the disjoint unions theorem

This is the proof behind the Lean files in this repository, in ordinary mathematical language. It
uses one lemma of A. D. Taylor [1] and elementary counting. Part (a) of the theorem is checked in
Lean. Part (b) uses the same two main steps, which are in Lean, with better starting values and a
different final computation, which are not. See [Section 5](#5-what-lean-checks).

**Definitions.** A *system* of size $m$ is a set of $m$ pairwise disjoint nonempty finite sets. For a system $D$ let $\mathrm{NU}(D)$ be the set of all nonempty unions of members of $D$. Let $U(t,r)$ be the least $n$ such that for every $r$-colouring of the nonempty subsets of $\lbrace 1,\dots,n \rbrace$ there is a system $F$ of size $t$ with $\mathrm{NU}(F)$ in one colour. The same $n$ works for $r$-colourings of $\mathrm{NU}(V)$ for any system $V$ of size at least $n$. Put $T_0(x)=x$ and $T_{h+1}(x)=2^{T_h(x)}$. All logarithms are to base 2.

Taylor [1, Theorem 3.1] proved that $U(t,r)$ is at most the stack $r^{3^{r^{3^{\cdots}}}}$ with $2r(t-1)$ entries.

> **Theorem.**
>
> (a) For all $t,r\ge 1$ we have $4\cdot U(t,r) \le T_{2(t+r-2)}(12)$.
>
> (b) For $t\ge 3$ and $r\ge 2$ we have $U(t,r) \le T_{2(t+r-4)}(15)$.

For two colours, (b) is $T_{2t-4}(15)$.

## 1. Taylor's lemma

**Lemma 1 (Taylor [1, Lemmas 2.1 and 3.2]).** Let $m,K\ge 2$ and $b(m,K)=2^{m-2}K^{3^{m-1}}$. If $V$ is a system of size at least $b(m,K)$ and $\mathrm{NU}(V)$ is coloured with at most $K$ colours, then there is a system $\lbrace d_1,\dots,d_m \rbrace \subseteq \mathrm{NU}(V)$ such that $d_1\cup s$ has the colour of $d_1$ for every $s\in \mathrm{NU}(\lbrace d_2,\dots,d_m \rbrace)$.

*Proof.* Take $v_1,\dots,v_{K+1}\in V$ and let $w_p=v_1\cup\dots\cup v_p$.

For $m=2$, two of $w_1,\dots,w_{K+1}$ have the same colour, say $w_p$ and $w_q$ with $p < q$. Take $d_1=w_p$ and $d_2=w_q\setminus w_p$. This uses $K+1\le K^3$ sets.

Let $m\ge 3$ and let $W$ be the rest of $V$. For $S\in \mathrm{NU}(W)$ choose $f(S)=(p,q,c)$ with $p < q$ such that $w_p\cup S$ and $w_q\cup S$ both have colour $c$. Then $f$ has at most $K\binom{K+1}{2}\le K^3$ values. If $W$ has size at least $b(m-1,K^3)$, induction gives a system $t_1,\dots,t_{m-1}$ in $\mathrm{NU}(W)$ with $f(t_1\cup s)=f(t_1)=(p,q,c)$ for every union $s$ of some of $t_2,\dots,t_{m-1}$. Put $d_1=w_p\cup t_1$, $d_i=t_i$ for $1 < i < m$, and $d_m=w_q\setminus w_p$. A union of $d_1$ with some of the other $d_i$ is $w_p\cup t_1\cup s$ or $w_q\cup t_1\cup s$ with $s$ as above or empty, so it has colour $c$. The number of sets needed is at most $K+1+b(m-1,K^3)\le 2\cdot 2^{m-3}K^{3^{m-1}}=b(m,K)$. ∎

## 2. The step

**Proposition 2.** Let $t,r\ge 2$, $L=U(t,r-1)$ and $M=U(t-1,r)$. Then

$$U(t,r)\le \bigl(r(L-1)+1\bigr)\cdot b\bigl(M+1, r^{r2^{L-1}}\bigr).$$

*Proof.* Let $\chi$ be an $r$-colouring. Cut the ground set into $r(L-1)+1$ blocks of size $b(M+1,r^{r2^{L-1}})$ and use them one after the other. For each colour $c$ keep a system $V_c$ of sets from used blocks such that no member of $\mathrm{NU}(V_c)$ has colour $c$. At the start every $V_c$ is empty. We stop when some $V_c$ has size $L$, so before that all sizes are at most $L-1$.

Let $\mathcal X_c=\mathrm{NU}(V_c)\cup\lbrace\emptyset\rbrace$ and $\mathcal X=\bigcup_c \mathcal X_c$. Then $\mathcal X$ has at most $1+r(2^{L-1}-1)\le r2^{L-1}$ members. In a fresh block, colour each nonempty $S$ by the vector $(\chi(X\cup S))_{X\in\mathcal X}$. Lemma 1 gives $d$ and a system $D$ of size $M$ in this block, disjoint from $d$, such that

$$\chi(X\cup d\cup s)=\chi(X\cup d)\quad\text{for all } X\in\mathcal X \text{ and } s\in \mathrm{NU}(D).$$

*Case 1:* for some colour $c$, no $X\in\mathcal X_c$ has $\chi(X\cup d)=c$. Add $d$ to $V_c$. The new unions are the sets $X\cup d$ with $X\in\mathcal X_c$, so $\mathrm{NU}(V_c)$ still avoids $c$. If $V_c$ now has size $L=U(t,r-1)$, then $\mathrm{NU}(V_c)$ uses at most $r-1$ colours and contains the required system of size $t$.

*Case 2:* for every colour $c$ there is $X_c\in\mathcal X_c$ with $\chi(X_c\cup d)=c$. Since $D$ has size $U(t-1,r)$, there is a system $E\subseteq \mathrm{NU}(D)$ of size $t-1$ with $\mathrm{NU}(E)$ in one colour $c$. Let $B=X_c\cup d$. It is disjoint from the members of $E$, and $B\cup s$ has colour $c$ for $s=\emptyset$ and for every $s\in \mathrm{NU}(E)$. So $E\cup\lbrace B\rbrace$ is the required system.

Case 1 can occur at most $r(L-1)$ times before some $V_c$ has size $L$, so the blocks suffice. ∎

## 3. The bounds

### 3.1. Part (a)

Here we start from $U(t,1)=t$ and $U(1,r)=1$. We show by induction on $t+r$ that

$$4\cdot U(t,r)+4(r+1)\le T_{2(t+r-2)}(12)\qquad(t,r\ge 1). \qquad (1)$$

*Start.* For $t=1$ the left side is $4(r-1)+12$, and for $r=1$ it is $4(t-1)+12$. Both follow from $4s+12\le T_{2s}(12)$ for $s\ge 0$.

*Step.* Let $t,r\ge 2$, let $L$ and $M$ be as in Proposition 2, and put $K=r^{r2^{L-1}}$ and $x=2r+L+2M$. We use $k\le 2^k$ several times.

- $r(L-1)+1\le 2^{r+L}$.
- $b(M+1,K)\le 2^M K^{4^M}$, and $K^{4^M}=r^{r2^{L-1}4^M}\le 2^{r\cdot r\cdot 2^{L-1}\cdot 4^M}\le 2^{2^x}$.
- So $U(t,r)\le 2^{r+L+M+2^x}\le 2^{2^{x+1}}$. Also $r+1\le 2^{2^{x+1}}$, and therefore $4\cdot U(t,r)+4(r+1)\le 8\cdot 2^{2^{x+1}}\le 2^{2^{x+2}}$.

Let $Z=T_{2(t+r-3)}(12)$. By induction $4L+4r\le Z$ and $4M+4(r+1)\le Z$. Hence

$$4(x+2)=8r+4L+8M+8\le 8r+(Z-4r)+(2Z-8r-8)+8=3Z-4r\le 4Z.$$

So $x+2\le Z$, and (1) follows because $2^{2^Z}=T_{2(t+r-2)}(12)$. ∎

The factor 4 in (1) is what makes the induction close: it absorbs the factor $2^{L}\cdot 4^{M}$ in the exponent.

### 3.2. Part (b)

Two exponentials in height are saved by starting from $t=2$ instead of $t=1$.

**Boundary values.** Clearly $U(t,1)=t$. Next, $U(2,r)\le e\cdot r!$: colour the edge $ij$, $0\le i < j\le n$, by $\chi(\lbrace i+1,\dots,j\rbrace)$. If $n\ge \lfloor e\cdot r!\rfloor$ there is a triangle in one colour [2], and it gives two disjoint intervals whose union has the same colour. For $r=2$ this is $U(2,2)\le 5$, and the colouring of $\lbrace 1,2,3,4\rbrace$ with sizes 1, 4 in one colour and 2, 3 in the other gives equality. Finally $U(2,r)\ge 2^r$: give a set $A$ with $|A| < 2^r$ the colour $\lfloor\log|A|\rfloor$.

**Recursion.** Let $t\ge 3$, $r\ge 2$ and $N=\max(U(t,r-1),U(t-1,r))$. Then $N\ge U(2,r)$, so $N\ge 5$ and $N\ge 2^r$, which gives $r^2\le (4/3)^N$. By Proposition 2 and Lemma 1,

$$\log\bigl(3\cdot U(t,r)\bigr)\le \log(3rN)+N-1+\tfrac12 r\log r\cdot 6^N\le 3N+\tfrac12\cdot 8^N\le 8^N .$$

So $Y(t,r)=3\cdot U(t,r)$ satisfies

$$Y(t,r)\le T_2\bigl(\max(Y(t,r-1),Y(t-1,r))\bigr)\qquad (t\ge 3, r\ge 2).$$

**Induction on $t+r$.** We show $Y(t,r)\le T_{2(t+r-4)}(15)$ for $t\ge 3$, $r\ge 2$. The boundary values satisfy the same inequality: $Y(t,1)=3t\le T_{2(t-3)}(15)$ for $t\ge 3$, and $Y(2,r)\le T_{2(r-2)}(15)$ for $r\ge 2$, because $Y(2,2)=15$, $Y(2,3)\le 48$, and passing from $r$ to $r+1$ multiplies the bound $3e\cdot r!$ by $r+1$ while the right side $x$ becomes $2^{2^x}$. The recursion adds 2 to the height when $t+r$ grows by 1. ∎

## 4. Comparison and remarks

1. **Against Taylor.** Let $\varphi(y)=r^{3^y}$, so that Taylor's bound is $\varphi$ applied $r(t-1)$ times to 1. For $t\ge 3$ and $r\ge 2$ write $r(t-1)=(t+r-3)+(e+1)$ with $e=(r-1)(t-2)\ge 1$, and let $Y$ be $\varphi$ applied $e$ times to 1. Then $Y\ge r^3\ge 8$, so $T_2(12)=2^{2^{12}} < 2^{3^8}\le \varphi(Y)$. If $u < v$ then $2^{2^u} < \varphi(v)$, so the remaining $t+r-3$ double exponentials keep the inequality. Hence $T_{2(t+r-2)}(12)$ is smaller than Taylor's bound for all $t\ge 3$, $r\ge 2$. The bound in (b) is smaller still.
2. **Why the height is smaller.** The main tool, Lemma 1, is Taylor's. Taylor applies it $r(t-1)$ times in a nested way and uses the pigeonhole principle on the colours at the end. Here the applications inside one step are made in separate blocks, so they are not nested, and each step lowers either $t$ or $r$ by one. The heights therefore add instead of multiplying.
3. **Counting entries.** $T_h(x)$ is a stack with $h+1$ entries. So (a) has $2(t+r-2)+1$ entries and (b) has $2(t+r-4)+1$, against $2r(t-1)$ in Taylor's bound. For $t=3$, $r=2$ this is 7 and 3 against 8.
4. **The case $t=2$.** The truth is at most $e\cdot r!$, so the theorem is only of interest for $t\ge 3$.
5. **Lower bounds** are far away. Taylor records $U(t,2) > 2^{ct}$ for every $c < 1$ and large $t$.
6. For $r\ge 3$ the bound in [PROOF_STARS.md](PROOF_STARS.md) is smaller. Its height does not depend on $r$, but the proof is longer. It is in Lean as well.

## 5. What Lean checks

| In this text | In Lean |
|---|---|
| Lemma 1 | `lemma21`, `lemma21_shift` in `DisjointUnions/Taylor.lean`, with the function `bT` |
| $U(t,1)=t$ and $U(1,r)=1$ (upper bounds) | `DU_one_colour`, `DU_one_set` in `DisjointUnions/Step.lean` |
| Proposition 2 | `step_aux`, `DU_step` in `DisjointUnions/Step.lean` |
| Section 3.1 | `bT_le`, `step_arith`, `G_bound` in `DisjointUnions/Tower.lean` |
| Part (a) | `DU_tower_four`, `disjoint_unions` in `DisjointUnions/Main.lean` |
| Remark 1 for part (a) | `new_lt_taylor` in `DisjointUnions/Compare.lean` |

`DU t r n` is the Lean form of $U(t,r)\le n$.

There is one difference. In the proof of Lemma 1 the Lean file counts ordered pairs $(p,q)$, which gives $(K+1)^2K$ values of $f$ instead of $K\binom{K+1}{2}$. The bound it uses is therefore $2^MK^{4^M}$ in place of $b(M+1,K)$, for $K\ge 3$. Section 3.1 is written with this weaker bound, so the computation is the same as in Lean.

Not in Lean: the boundary values in Section 3.2, the recursion for $Y$, and so part (b).

## References

[1] A. D. Taylor, Bounds for the disjoint unions theorem, *J. Combin. Theory Ser. A* **30** (1981), 339–344.

[2] R. E. Greenwood, A. M. Gleason, Combinatorial relations and chromatic graphs, *Canad. J. Math.* **7** (1955), 1–7.
