# The disjoint unions theorem: a tower whose height does not depend on the number of colours

**How far this has been checked.** Theorem 2 has a complete Lean 4 proof with the constants given here, and Theorem 1 has one with a slightly larger $n$ (see the end of Section 7). Both are in [DisjointUnions/Stars](DisjointUnions/Stars/Main.lean). Theorem 3 is by hand only. Two independent AI referee sessions read the first version and accepted it. One of them rewrote it with better constants, and a third referee session checked the rewritten text line by line and accepted it. Its requests for a fuller argument in Section 6 and a comparison in Section 7 are included below. The reports are in [referees/](referees/). No human expert has checked it.

**What was found in the literature.** The theorem is due to Graham and Rothschild [9], and the bound to compare with is A. D. Taylor's [1]. A search on 2026-12-18 found no better stated bound than his for this theorem; the [README](README.md#literature) says what was read and what was not. For sums of integers and for subspaces of $\mathbb F_2^n$, bounds whose height does not depend on the number of colours were known before ([2], [3], [4]). The argument below is an analogue for set unions of methods known there: a dichotomy between rare and dense colours, used at several scales. Section 7 gives more details.

Taylor's bound is a tower whose height grows with the number of colours. The theorem below shows that this growth is not needed.

## 0. Definitions and results

A *system* of size $m$ is a set of $m$ pairwise disjoint nonempty finite sets. For a system $D$, $\mathrm{NU}(D)$ is the set of all nonempty unions of members of $D$. Let $U(t,r)$ be the least $n$ such that for every $r$-colouring of the nonempty subsets of $[n]=\lbrace 1,\dots,n \rbrace$ there is a system $E$ of size $t$ with $\mathrm{NU}(E)$ in one colour. Every larger $n$ then has the same property, and so has every system $V$ of size at least $U(t,r)$: each $r$-colouring of $\mathrm{NU}(V)$ has a system $E\subseteq \mathrm{NU}(V)$ of size $t$ with $\mathrm{NU}(E)$ in one colour.

Put $T_0(x)=x$ and $T_{h+1}(x)=2^{T_h(x)}$. We write $\log$ for the logarithm to base 2 and $\ln$ for the natural one.

Let $\chi$ be a colouring and $D$ a system. A *star* of colour $c$ over $D$ is a nonempty set $x$, disjoint from all members of $D$, such that $\chi(x)=c$ and $\chi(x\cup s)=c$ for every $s\in\mathrm{NU}(D)$.

> **Theorem 1 (stars).** Let $m\ge 1$, $r\ge 2$ and $\log n\ge (8r\cdot 2^m)^r$. For every $r$-colouring of the nonempty subsets of $[n]$ there is a system $D$ of size $m$ such that every colour that occurs on $\mathrm{NU}(D)$ has a star over $D$.

> **Theorem 2.** For $t\ge 3$ and $r\ge 2$,
>
> $$U(t,r)\le 2^{2^{2r\cdot U(t-1,r)}} .$$
>
> Hence $U(t,r)\le T_{2(t-2)}(6r\cdot r!)$ for all $t\ge 2$, $r\ge 2$.

So for fixed $t$ the number of exponentials is fixed. The number of colours still enters, through the top entry $6r\cdot r!$.

*Theorem 1 implies the recursion.* Let $m=U(t-1,r)$ and take $D$ from Theorem 1. Then $\mathrm{NU}(D)$ contains a system $E$ of size $t-1$ with $\mathrm{NU}(E)$ in one colour $c$. This colour occurs on $\mathrm{NU}(D)$, so it has a star $x$ over $D$. The set $x$ is disjoint from the members of $E$, and the unions of $E\cup\lbrace x\rbrace$ are the members of $\mathrm{NU}(E)$, the set $x$, and the sets $x\cup s$ with $s\in\mathrm{NU}(E)\subseteq \mathrm{NU}(D)$. All have colour $c$. So $n$ has the property required of $U(t,r)$ as soon as $\log n\ge(8r\cdot 2^m)^r$.

**Why one scale is not enough.** Colour a set by the order of magnitude of its size, with different colours at different magnitudes. If $D$ consists of sets of one magnitude, its unions have the colour of that magnitude, and a much larger $x$ has another colour. With $r$ colours and $r+1$ magnitudes some colour must come back. Theorem 1 makes this precise for arbitrary colourings.

## 1. Three facts about product measures

For $0\le p\le 1$ let $\mu_p$ be the law of the random subset of $[n]$ that contains each point with probability $p$, independently. For a family $F$ of subsets, $\mu_p(F)$ is the probability that the random set belongs to $F$.

**Lemma 1 (change of density).** If $0 < p\le q\le\frac12$ then $\lvert\mu_q(F)-\mu_p(F)\rvert\le \dfrac{q-p}{2}\sqrt{\dfrac{n}{p(1-p)}}$ for every family $F$.

*Proof.* Let $S$ have law $\mu_s$. Differentiating $\sum_{A\in F}s^{\lvert A\rvert}(1-s)^{n-\lvert A\rvert}$ gives

$$\frac{d}{ds}\mu_s(F)=\mathbb E\Bigl[1_F(S) \frac{\lvert S\rvert-ns}{s(1-s)}\Bigr].$$

Since $\lvert S\rvert-ns$ has mean 0, this is a covariance divided by $s(1-s)$. By Cauchy-Schwarz it is at most $\frac12\sqrt{ns(1-s)}/(s(1-s))=\frac12\sqrt{n/(s(1-s))}$ in absolute value, because $1_F$ has standard deviation at most $\frac12$. For $p\le s\le\frac12$ we have $s(1-s)\ge p(1-p)$. ∎

**Lemma 2 (little information has little influence).** Let $(\ell_i,z_i)$, $i=1,\dots,n$, be independent pairs of random variables with finitely many values, $z_i\in\lbrace 0,1\rbrace$ not constant. Let $0\le\rho\le1$ with $\mathrm{Var}(\mathbb E[z_i\mid\ell_i])\le\rho^2 \mathrm{Var}(z_i)$ for all $i$. Then for every real function $f$ on $\lbrace0,1\rbrace^n$

$$\mathrm{Var}\bigl(\mathbb E[f(z)\mid\ell_1,\dots,\ell_n]\bigr)\le\rho^2 \mathrm{Var}(f(z)).$$

*Proof.* Let $\phi_i=(z_i-\mathbb Ez_i)/\sqrt{\mathrm{Var}z_i}$ and $\phi_A=\prod_{i\in A}\phi_i$ for $A\subseteq[n]$. The $\phi_A$ form an orthonormal basis of the functions of $z$, so $f=\sum_A\hat f(A)\phi_A$ and $\mathrm{Var}f=\sum_{A\ne\emptyset}\hat f(A)^2$. Let $g_i=\mathbb E[\phi_i\mid\ell_i]$. Then $\mathbb Eg_i=0$, $\mathbb Eg_i^2\le\rho^2$, and by independence $\mathbb E[\phi_A\mid\ell]=\prod_{i\in A}g_i$. For $A\ne B$ the products over $A$ and over $B$ are orthogonal, since some index lies in exactly one of $A$, $B$ and its $g_i$ has mean 0. Hence the left side is $\sum_{A\ne\emptyset}\hat f(A)^2\prod_{i\in A}\mathbb Eg_i^2\le\rho^2 \mathrm{Var}f$. ∎

**Lemma 3 (boxes).** Let $X$ be a finite set, $G:X^m\to[0,1]$ a random function with $\mathbb E G(v)\ge\alpha$ for every fixed $v$. Let $v^0,v^1\in X^m$ be uniform, independent of each other and of $G$. For $\sigma\in\lbrace0,1\rbrace^m$ let $v^\sigma=(v_1^{\sigma_1},\dots,v_m^{\sigma_m})$. Then $\mathbb E\prod_{\sigma}G(v^\sigma)\ge\alpha^{2^m}$.

*Proof.* First let $G$ be a fixed function with mean $\gamma$. We show that the expectation is at least $\gamma^{2^m}$ by induction on $m$. For $m=1$ it equals $\gamma^2$. For $m\ge2$ fix $w^0,w^1$ in the last coordinate and put $G'(v')=G(v',w^0) G(v',w^1)$ for $v'\in X^{m-1}$. The product over $\sigma$ is the corresponding product for $G'$. By induction and convexity the expectation is at least

$$\mathbb E_{w^0,w^1}\bigl(\mathbb E_{v'}G'(v')\bigr)^{2^{m-1}}\ge\bigl(\mathbb E_{v'}(\mathbb E_wG(v',w))^2\bigr)^{2^{m-1}}\ge\gamma^{2^m}.$$

For random $G$ apply this to each outcome and use convexity once more: the mean of $\gamma$ over the outcomes is at least $\alpha$. ∎

## 2. The two-scale lemma

In words: given finitely many families that are dense at rates at least $p$, and a family $H$ that is very rare at all rates close to a much smaller $\varepsilon$, there is a system at scale $\varepsilon$ whose unions avoid $H$ and over which *each* of the dense families has a star.

**Lemma 4.** Let $m,q\ge1$ be integers, $0 < \tau\le1$,

$$\beta=\Bigl(\tfrac12\bigl(\tfrac{\tau}{2}\bigr)^q\Bigr)^{2^m},\qquad L=\Bigl\lceil\frac{2m}{\beta}\Bigr\rceil .$$

Let $\varepsilon > 0$ and $0 < p\le\frac14$ satisfy

$$\text{(A)}\quad 8 (mL\varepsilon)^2 n\le\tau^2p,\qquad\qquad\text{(B)}\quad \varepsilon n\ge\ln\frac{8m}{\beta}.$$

Let $G_1,\dots,G_q$ be families of subsets of $[n]$ and $p_1,\dots,p_q\in[p,\frac14]$ with $\mu_{p_i}(G_i)\ge\tau$. Let $H$ be a family with $\mu_{b\varepsilon}(H)\le2^{-m-3}\beta$ for all integers $1\le b\le mL$.

Then there are a system $D$ of size $m$ and sets $x_1,\dots,x_q$, disjoint from all members of $D$, such that $\mathrm{NU}(D)\cap H=\emptyset$, and $x_i\in G_i$, $x_i\cup s\in G_i$ for all $i$ and all $s\in\mathrm{NU}(D)$.

*Proof.* Put $\theta=mL\varepsilon$.

*Step 0: sizes.* We have $\beta\le4^{-(1+q)}$, so by (B) $\theta n=mL \varepsilon n\ge\frac{2m^2}{\beta}\ln8\ge\frac4\beta\ge8q$. Dividing (A) by $8\theta n$,

$$\frac\theta p\le\frac{\tau^2}{8\theta n}\le\frac{\tau^2}{64q}. \qquad (1)$$

In particular $\theta\le\frac14$, so $b\varepsilon\le\frac14$ for $b\le mL$, and $p_i+\theta\le\frac12$ for all $i$. Also $s(1-s)\ge p(1-p)\ge\frac34p$ for $p\le s\le\frac12$.

*Step 1: the random sets.* Each point of $[n]$ independently receives one of the labels $(j,h)$, $1\le j\le m$, $1\le h\le L$, with probability $\varepsilon$ each, or no label, with probability $1-\theta$. Let $s^{j,h}$ be the set of points with label $(j,h)$. Each point without a label is put into $y_i$ with probability $p_i/(1-\theta)\le\frac13$, independently for all points and all $i=1,\dots,q$. Points with a label are in no $y_i$. For $v\in\lbrace0,\dots,L\rbrace^m$ let

$$s^v=\bigcup_{j=1}^m\ \bigcup_{h\le v_j}s^{j,h},\qquad \lvert v\rvert=v_1+\dots+v_m .$$

Fix $v$ and $i$ and put $a=\lvert v\rvert\varepsilon\in[0,\theta]$. The points of $y_i\cup s^v$ are independent, and each is present with probability $(1-\theta)\frac{p_i}{1-\theta}+a$. So $y_i\cup s^v$ has law $\mu_{p_i+a}$.

*Step 2: the mean stays large.* By Lemma 1 and (A),

$$\mathbb P(y_i\cup s^v\in G_i)\ge\tau-\frac\theta2\sqrt{\frac{4n}{3p}}=\tau-\theta\sqrt{\frac{n}{3p}}\ge\tau-\frac{\tau}{\sqrt{24}}\ge\frac{3\tau}4 .$$

*Step 3: the mean is spread evenly over the labellings.* Let $\ell$ be the labelling and $h_i=\mathbb P(y_i\cup s^v\in G_i\mid\ell)$. Let $z$ be the indicator that a given point is in $y_i\cup s^v$. Given its label, $\mathbb E[z\mid\text{label}]$ is 1 with probability $a$, is 0 with probability $\theta-a$, and is $\frac{p_i}{1-\theta}$ with probability $1-\theta$. So

$$\mathrm{Var}\bigl(\mathbb E[z\mid\text{label}]\bigr)=a+\frac{p_i^2}{1-\theta}-(p_i+a)^2\le\theta+\frac{\theta}{1-\theta} p_i^2\le2\theta,\qquad \mathrm{Var}(z)\ge\frac34p .$$

Lemma 2 with $\rho^2=8\theta/(3p)$, which is less than 1 by (1), gives $\mathrm{Var}(h_i)\le\rho^2/4\le\theta/p\le\tau^2/(64q)$. By Chebyshev's inequality and Step 2, $\mathbb P(h_i < \frac\tau2)\le\frac{16}{\tau^2}\cdot\frac{\tau^2}{64q}=\frac1{4q}$. So with probability at least $\frac12$ all of $h_1,\dots,h_q$ are at least $\frac\tau2$.

*Step 4: all families at once.* Given $\ell$ the sets $y_1,\dots,y_q$ are independent. Let $G(v)$ be 1 if $y_i\cup s^v\in G_i$ for all $i$, and 0 otherwise. Then for every fixed $v$

$$\mathbb E G(v)=\mathbb E h_1h_2\cdots h_q\ge\tfrac12\bigl(\tfrac\tau2\bigr)^q .$$

*Step 5: a box.* Take $v^0,v^1$ uniform in $\lbrace0,\dots,L\rbrace^m$, independent of everything else. By Lemma 3 all $2^m$ values $G(v^\sigma)$ are 1 with probability at least $\beta$. The probability that $v^0_j=v^1_j$ for some $j$ is at most $\frac{m}{L+1}\le\frac\beta2$. So there are *fixed* $v^0,v^1$ with $v^0_j\ne v^1_j$ for all $j$ such that, over the random sets alone, all $G(v^\sigma)$ are 1 with probability at least $\frac\beta2$. The set of vectors $v^\sigma$ does not change when $v^0_j$ and $v^1_j$ are exchanged, so we may write $a_j=v^0_j < v^1_j=b_j$. Put

$$e_j=\bigcup_{a_j < h\le b_j}s^{j,h},\qquad x_i=y_i\cup s^{(a_1,\dots,a_m)} .$$

The $e_j$ are pairwise disjoint and disjoint from the $x_i$. For $J\subseteq[m]$ let $e_J=\bigcup_{j\in J}e_j$. Then $x_i\cup e_J=y_i\cup s^{v^\sigma}$, where $\sigma$ is the indicator of $J$. So with probability at least $\frac\beta2$ we have $x_i\cup e_J\in G_i$ for all $i$ and all $J$, including $J=\emptyset$.

*Step 6: avoiding* $H$. The numbers $a_j,b_j$ are now fixed. For $J\ne\emptyset$ the set $e_J$ has law $\mu_{b\varepsilon}$ with $b=\sum_{j\in J}(b_j-a_j)$ and $1\le b\le mL$. So some $e_J$ is in $H$ with probability at most $2^m\cdot2^{-m-3}\beta=\frac\beta8$. Some $e_j$ is empty with probability at most $m(1-\varepsilon)^n\le me^{-\varepsilon n}\le\frac\beta8$, by (B).

Since $\frac\beta2-\frac\beta8-\frac\beta8 > 0$, some outcome has all the required properties, with $D=\lbrace e_1,\dots,e_m\rbrace$. ∎

## 3. The pigeonhole over $r+1$ scales

*Proof of Theorem 1, apart from the size of* $n$. Let $F_c$ be the family of sets of colour $c$. The empty set has no colour and lies in no $F_c$.

**Thresholds.** Put $\tau_r=\frac1{2r}$ and, for $k=r,r-1,\dots,1$,

$$\beta_k=\Bigl(\tfrac12\bigl(\tfrac{\tau_k}2\bigr)^r\Bigr)^{2^m},\qquad L_k=\Bigl\lceil\frac{2m}{\beta_k}\Bigr\rceil,\qquad \tau_{k-1}=\frac{2^{-m-3}\beta_k}{r} .$$

So $\tau_0 < \tau_1 < \dots < \tau_r$ and $\beta_1 < \dots < \beta_r$.

**Scales.** Put $u_1=\ln(8m/\beta_1)$ and $u_{k+1}=8 (mL_ku_k/\tau_k)^2$ for $k=1,\dots,r$. Then $1 < u_1 < \dots < u_{r+1}$. Let $n\ge4u_{r+1}$ be an integer and $\varepsilon_k=u_k/n$. So $\varepsilon_1 < \dots < \varepsilon_{r+1}\le\frac14$.

**Dense colours.** For $k=0,1,\dots,r$ let

$$C_k=\lbrace c:\ \mu_p(F_c)\ge\tau_k\ \text{for some}\ p\in[\varepsilon_{k+1},\tfrac14]\rbrace .$$

When $k$ decreases, the threshold $\tau_k$ falls and the interval $[\varepsilon_{k+1},\frac14]$ grows. Hence

$$C_r\subseteq C_{r-1}\subseteq\dots\subseteq C_1\subseteq C_0 .$$

Moreover $C_r\ne\emptyset$: at $p=\varepsilon_{r+1}$ the numbers $\mu_p(F_c)$ add up to $1-(1-p)^n\ge1-e^{-u_{r+1}}\ge\frac12$, so one of the $r$ colours has $\mu_p(F_c)\ge\frac1{2r}=\tau_r$.

**Pigeonhole.** These are $r+1$ nested nonempty subsets of a set of $r$ colours. They cannot all be different, so $C_k=C_{k-1}$ for some $k$ with $1\le k\le r$. Fix such a $k$.

**Use of Lemma 4.** Take $\varepsilon=\varepsilon_k$, $p=\varepsilon_{k+1}$, $\tau=\tau_k$, $q=r$. As $(G_i,p_i)$ take the pairs $(F_c,p_c)$, $c\in C_k$, where $p_c\in[\varepsilon_{k+1},\frac14]$ is a rate with $\mu_{p_c}(F_c)\ge\tau_k$; repeat some pairs so that there are exactly $r$. Let $H$ be the union of the $F_c$ with $c\notin C_k$.

- (A) reads $8(mL_ku_k)^2\le\tau_k^2u_{k+1}$ and holds with equality. (B) holds because $u_k\ge u_1\ge\ln(8m/\beta_k)$.
- For $1\le b\le mL_k$ the rate $b\varepsilon_k$ lies in $[\varepsilon_k,\frac14]$ by Step 0 of Lemma 4. A colour $c\notin C_k=C_{k-1}$ therefore has $\mu_{b\varepsilon_k}(F_c) < \tau_{k-1}$. So $\mu_{b\varepsilon_k}(H)\le r\tau_{k-1}=2^{-m-3}\beta_k$.

The lemma gives a system $D$ of size $m$ such that only colours of $C_k$ occur on $\mathrm{NU}(D)$, and every colour $c\in C_k$ has a star $x_c$ over $D$. (It is nonempty since $x_c\in F_c$.) This is the conclusion of Theorem 1, for every $n\ge4u_{r+1}$.

## 4. The size of $n$

It remains to show $\log\lceil4u_{r+1}\rceil\le(8r\cdot 2^m)^r$.

**Thresholds.** Let $\lambda_k=\log(1/\tau_k)$ and $\Lambda_k=\lambda_k+1$. Then $\Lambda_r=2+\log r$, $\log(1/\beta_k)=2^m(1+r\Lambda_k)$ and

$$\Lambda_{k-1}=\kappa+2^mr \Lambda_k,\qquad \kappa=m+4+2^m+\log r .$$

Since $3\kappa\le8(2^mr-1)$ for $m\ge1$, $r\ge2$ (equality at $m=1$, $r=2$), summing the geometric series gives

$$\Lambda_0\le(2^mr)^r\Bigl(\Lambda_r+\frac{\kappa}{2^mr-1}\Bigr)\le(2^mr)^r(5+\log r). \qquad (2)$$

Also $\lambda_{k-1}\ge2^mr\lambda_k\ge4\lambda_k$, so $\lambda_k\le4^{-k}\lambda_0$, and $\lambda_0\ge87$ (the value at $m=1$, $r=2$).

**Scales.** We have $mL_k\le3m^2/\beta_k$ and $1/\beta_k=1/(2^{m+3}r\tau_{k-1})$. Since $m^2\le\frac98 2^m$, this gives $mL_k\le\frac1{4\tau_{k-1}}$. So

$$\log u_{k+1}=3+2\log\frac{mL_k}{\tau_k}+2\log u_k\le2(\lambda_{k-1}+\lambda_k)+2\log u_k\le10\cdot4^{-k}\lambda_0+2\log u_k .$$

Iterating, $\log u_{r+1}\le2^r\bigl(\log u_1+10\lambda_0\sum_{k=1}^{r}8^{-k}\bigr)\le2^r\bigl(\log u_1+\tfrac{10}7\lambda_0\bigr)$. Next, $8m/\beta_1=m/(2^mr\tau_0) < 1/\tau_0$, so $u_1 < \ln(1/\tau_0)=\lambda_0\ln2\le\lambda_0$ and $\log u_1\le\log\lambda_0\le\lambda_0/13$, because $\lambda_0\ge87$. Altogether

$$\log\lceil4u_{r+1}\rceil\le3+1.51\cdot2^r\lambda_0\le2^{r+1}\lambda_0\le2^{r+1}(5+\log r) (2^mr)^r\le(8r\cdot 2^m)^r .$$

The first step uses $\lceil4u\rceil\le8u$ for $u > 1$, and the last one uses $2(5+\log r)\le4^r$ for $r\ge2$. This proves Theorem 1. ∎

## 5. The recursion and the base case

**The case $t=2$.** We have

$$2^r\le U(2,r)\le\lfloor e\cdot r!\rfloor .$$

*Lower bound:* give a set $A\subseteq[2^r-1]$ the colour $\lfloor\log\lvert A\rvert\rfloor$. If disjoint $A$, $B$ have colour $i$, then $\lvert A\cup B\rvert\ge2^{i+1}$, so $A\cup B$ has another colour. *Upper bound:* let $n=\lfloor e\cdot r!\rfloor$ and colour the edge $ij$, $0\le i < j\le n$, of the complete graph on $n+1$ vertices by $\chi(\lbrace i+1,\dots,j\rbrace)$. By the classical bound for triangles [8], every $r$-colouring of the edges of the complete graph on $\lfloor e\cdot r!\rfloor+1$ vertices has a triangle in one colour. It gives two disjoint intervals whose union has the same colour. For $r=2$ the bound is $U(2,2)\le5$, and colouring $\lbrace1,2,3,4\rbrace$ with sizes 1, 4 in one colour and sizes 2, 3 in the other shows $U(2,2)=5$.

**Proof of Theorem 2.** Let $t\ge3$ and $m=U(t-1,r)$. By Section 0, used with $n=2^{(8r\cdot 2^m)^r}$ (an integer), $\log U(t,r)\le(8r\cdot 2^m)^r$. Now $m\ge U(2,r)\ge2^r\ge3+\log r$, so $8r\le2^m$ and $(8r\cdot 2^m)^r\le2^{2rm}$. This is the recursion.

Let $Z_t=2r\cdot U(t,r)+1$ and $Y=2^{2^{2rU(t-1,r)}}$. Then $Z_t\le2rY+1\le Y^2=2^{2^{Z_{t-1}}}=T_2(Z_{t-1})$ for $t\ge3$. Hence $U(t,r)\le Z_t\le T_{2(t-2)}(Z_2)$. Finally $Z_2=2r\cdot U(2,r)+1\le2e\cdot r\cdot r!+1\le6r\cdot r!$, since $(6-2e) r\cdot r!\ge1$ for $r\ge2$. ∎

For $r=2$ the top entry can be taken as $Z_2=21$. For large $m$ the proof gives the exponent $(r+o(1)) U(t-1,r)$ instead of $2r\cdot U(t-1,r)$.

## 6. Different sizes for different colours

Let $U(t_1,\dots,t_r)$ be the least $n$ such that every colouring of the nonempty subsets of $[n]$ with colours $1,\dots,r$ has, for some $c$, a system of size $t_c$ with all nonempty unions in colour $c$. If $t_c=1$ then colour $c$ can be dropped without changing $U$: either it does not occur or we are done. For one colour $U(t)=t$.

**Theorem 3.** Let $t_1,\dots,t_r\ge2$, $r\ge2$, and $m=U(t_1-1,\dots,t_r-1)$. Then $\log U(t_1,\dots,t_r)\le(8r\cdot 2^m)^r$. Let $t$ be the largest and $s$ the second largest of $t_1,\dots,t_r$, counted with multiplicity. Then

$$U(t_1,\dots,t_r)\le T_{2(s-1)}\bigl(r(t-s+4+\log r)+1\bigr).$$

*Proof.* Take $D$ of size $m$ from Theorem 1. For some $c$ there is a system $E\subseteq\mathrm{NU}(D)$ of size $t_c-1$ with all unions in colour $c$. Add the star of colour $c$. This proves the recursion, which lowers *all* the $t_c$ by 1 at the same time.

For $0\le j\le s-1$ let $m_j$ be the value of $U$ for the sizes $t_c-(s-1)+j$, where the colours with size at most 1 are dropped. So $m_{s-1}=U(t_1,\dots,t_r)$. For $j=0$ at most one colour is left, with size $t-s+1$, so $m_0=t-s+1$ (if $t=s$, no colour is left and we put $m_0=1$). For $j\ge1$ at least two colours have size at least 2, namely the two largest. So the recursion applies, with $r'\le r$ colours, and

$$\log m_j\le(8r'\cdot 2^{m_{j-1}})^{r'}\le(8r\cdot 2^{m_{j-1}})^r .$$

Let $Z(m)=r(m+3+\log r)+1$, so that $(8r\cdot 2^m)^r=2^{Z(m)-1}$. With $Y=2^{2^{Z(m_{j-1})-1}}$ we get $m_j\le Y$ and

$$Z(m_j)\le Z(Y)=rY+r(3+\log r)+1\le Y^2=T_2(Z(m_{j-1})) .$$

Hence $U(t_1,\dots,t_r)=m_{s-1}\le Z(m_{s-1})\le T_{2(s-1)}(Z(m_0))$, and $Z(m_0)=r(t-s+4+\log r)+1$. (Here $T_h$ is used for real top entries.) ∎

So the height depends only on the *second largest* size. For two colours and $s\le t$: $U(s,t)\le T_{2(s-1)}(2(t-s)+11)$. In the diagonal case Theorem 2 is better by two exponentials, because it starts from $U(2,r)\le e\cdot r!$.

## 7. Comparison and remarks

**Taylor [1].** He proves $U(t,r)\le r^{3^{r^{\cdot^{\cdot^{3}}}}}$, a stack with $2r(t-1)$ entries. His proof stabilises $r(t-1)+1$ sets one after another, pays two exponentials for each of them after the first, and uses the pigeonhole principle on the colours at the end. In Theorem 2 the pigeonhole principle is applied to $r+1$ *densities* inside one step. One more scale multiplies $\log(1/\tau)$ by about $2^mr$ and does not add an exponential. This is why $r$ stays out of the height. Counting entries, Theorem 2 has $2t-3$ of them, with $6r\cdot r!$ on top.

| $(t,r)$ | Taylor, entries | Theorem 2, entries |
|---|---|---|
| $(3,2)$ | 8 | 3 |
| $(3,3)$ | 12 | 3 |
| $(5,5)$ | 40 | 7 |
| $(t,r)$ | $2r(t-1)$ | $2t-3$ |

The bound itself is smaller too, not only its height. Let $\varphi(y)=r^{3^y}$. Taylor's bound is $\varphi$ applied $r(t-1)$ times to 1. For $t\ge3$ and $r\ge2$ we have $r(t-1)\ge t=(t-2)+2$ and $6r\cdot r! < r^{3^{r^3}}=\varphi(\varphi(1))$. Since $u < v$ implies $2^{2^u} < \varphi(v)$, applying this $t-2$ times shows that the bound of Theorem 2 is below Taylor's.

**The short bound.** The note [PROOF_SHORT.md](PROOF_SHORT.md) uses only Taylor's lemma and gives $U(t,r)\le T_{2(t+r-4)}(15)$ for $t\ge3$, $r\ge2$. For $r=2$ the height is the same as here and the top entry is smaller, so that bound is better. For $r\ge3$ Theorem 2 is better: it saves $2(r-2)$ exponentials.

**Integers.** For sums of integers the bound of Sanders [2] is stronger in the number of colours: for every fixed partition regular system it is double exponential in a power of $r$. His theorem does not give disjoint sets, and we do not know an analogue of that strength for disjoint unions. The natural question is whether $U(t,r)\le2^{2^{r^{O(1)}}}$ for fixed $t$, with the exponent depending on $t$. Theorem 2 gives $2t-4$ exponentials above $6r\cdot r!$.

**Related methods.** The dichotomy used here (a colour is either so rare at some scale that it can be avoided, or it has a star) is close to the sparsity-expansion dichotomy of Chapman and Prendiville [3] and to the bootstrapping of Sanders [2], both for integers. Older qualitative roots are in Bergelson [5] and in Bergelson and Hindman [6]. For subspaces of $\mathbb F_2^n$, Bishnoi and Kucheriya [4] have a tower whose height does not depend on the number of colours, with a different proof, and Conlon, Fox, Pham and Yepremyan [7] remark that Sanders' method can be adapted there. None of these results was found to imply Theorem 2.

**Subspaces of $\mathbb F_2^n$.** Let $R_2(t;k)$ be the least $n$ such that every $k$-colouring of the nonzero vectors of $\mathbb F_2^n$ has a $t$-dimensional subspace whose nonzero vectors have one colour. Colour a nonempty $S\subseteq[n]$ with the colour of its indicator vector. Disjoint nonempty sets have independent indicator vectors, and the nonzero vectors of their span are the indicators of the nonempty unions. So, for $t,k\ge2$,

$$R_2(t;k)\le U(t,k)\le T_{2(t-2)}(6k\cdot k!)\le T_{2t-3}(2.3k\log k) ,$$

because $\log(6k\cdot k!)\le2.3k\log k$ for $k\ge2$. The reduction is well known. Bishnoi and Kucheriya [4] have $2^{t-1}-2$ exponentials above $c_tk\log k$, so for every fixed $t\ge4$ and many colours this is better, and for $t=3$ theirs is. The [README](README.md#a-corollary-for-subspaces) has a table. The first two inequalities together are the theorem `subspace` in Lean.

**Differences in the Lean proof.** Lean proves Theorem 1 under the condition $\log n\ge4^{r+1}\cdot r\cdot(3r\cdot 2^m)^r+2$ instead of $(8r\cdot 2^m)^r$. This is enough for Theorem 2 as stated. Finite sums with product weights replace the measures, Lemma 2 is proved by induction instead of with an orthonormal basis, and Step 3 of Lemma 4 uses a first moment bound instead of Chebyshev's inequality.

**Lower bounds** are far away. Taylor records $U(t,2) > 2^{ct}$ for every $c < 1$ and large $t$, and $U(t,r)\ge U(2,r)\ge2^r$.

**The case $m=1$ of Theorem 1** is the case $t=2$: a set $d$ and a star over it are two disjoint sets with their union in one colour. There the bound $2^{(16r)^r}$ is poor compared with $e\cdot r!$. The theorem is of interest for $t\ge3$ only.

## References

[1] A. D. Taylor, Bounds for the disjoint unions theorem, *J. Combin. Theory Ser. A* **30** (1981), 339–344.

[2] T. Sanders, Bootstrapping partition regularity of linear systems, *Proc. Edinb. Math. Soc.* **63** (2020), 630–653. arXiv:1904.07581.

[3] J. Chapman, S. Prendiville, On the Ramsey number of the Brauer configuration, *Bull. Lond. Math. Soc.* **52** (2020), 316–334. arXiv:1904.07567.

[4] A. Bishnoi, G. Kucheriya, Multicolor vector space Ramsey numbers over the binary field, 2026. arXiv:2607.17263.

[5] V. Bergelson, A density statement generalizing Schur's theorem, *J. Combin. Theory Ser. A* **43** (1986), 338–343.

[6] V. Bergelson, N. Hindman, Density versions of two generalizations of Schur's theorem, *J. Combin. Theory Ser. A* **48** (1988), 32–38.

[7] D. Conlon, J. Fox, H. T. Pham, L. Yepremyan, On the clique number of random Cayley graphs and related topics, 2024. arXiv:2412.21194.

[8] R. E. Greenwood, A. M. Gleason, Combinatorial relations and chromatic graphs, *Canad. J. Math.* **7** (1955), 1–7.

[9] R. L. Graham, B. L. Rothschild, Ramsey's theorem for $n$-parameter sets, *Trans. Amer. Math. Soc.* **159** (1971), 257–292.

We know [5] and [6] only through reviews and later papers.
