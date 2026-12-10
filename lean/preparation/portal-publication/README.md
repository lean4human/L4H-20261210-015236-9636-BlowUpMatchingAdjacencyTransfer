# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Monterde–Pal–Kirkland’s adjacency perfect state transfer question for uniform perfect matchings in blow-up graphs

## Original statement

    Is it true that, under the stated assumptions, adjacency perfect state transfer always occurs at time $\pi/2$ between the endpoints of every matching edge above $v$? More precisely, prove or disprove that for every clone index $j$,
    $$\left|\left(\exp\!\left(i\frac{\pi}{2}H\right)\right)_{(v,j),(v,\rho(j))}\right|^2=1.$$
    This is the uniform perfect-matching construction for the final question of §11 of the paper, using the adjacency eigenvalue support in place of the Laplacian eigenvalue support in Theorem 10.

## Source or original work

    Hermie Monterde, Hiranmoy Pal, Steve Kirkland, Laplacian quantum walks on blow-up graphs, arXiv:2504.11585v1 (2025). §11, Future work, p. 22 (printed and PDF), final question beginning “Lastly, we ask: does Theorem 10 hold for the adjacency case?” The referenced Laplacian Theorem 10 is in §10, p. 20.

## Definitions and assumptions

    Let $G$ be a finite simple undirected graph on $m$ vertices, with adjacency matrix $A$, and let $v$ be a vertex of $G$. Assume that the adjacency eigenvalue support of $v$ consists of integers. In other words, for every $\lambda\in\mathbb{R}$ and complex vector $x$ satisfying $Ax=\lambda x$ and $x_v\ne 0$, we have $\lambda\in\mathbb{Z}$. Let $n$ be a positive integer divisible by $4$, and let $\rho$ be any fixed-point-free involutive permutation of the $n$ clone indices. With vertices ordered by $(w,j)$, form the $n$-fold blow-up of $G$ and insert the same perfect matching $\{\{(w,j),(w,\rho(j))\}:j\in\{0,\ldots,n-1\}\}$ in each clone set above $w\in V(G)$. The resulting graph has adjacency matrix $H=A\otimes J_n+I_m\otimes P_\rho$, where $J_n$ is the all-ones matrix and $P_\rho$ is the permutation matrix of $\rho$.

## Source attribution

Authors: Hermie Monterde, Hiranmoy Pal, Steve Kirkland

Location: §11, Future work, p. 22 (printed and PDF), final question beginning “Lastly, we ask: does Theorem 10 hold for the adjacency case?” The referenced Laplacian Theorem 10 is in §10, p. 20.

Monterde, Pal and Kirkland prove Theorem 10 for the Laplacian Hamiltonian and pose the adjacency question in the final paragraph of §11. The TrureTuring declaration at the fixed revision proves the uniform perfect-matching construction in every clone set under integral adjacency support at the chosen vertex, as registered in issue #22707. The fixed declaration also permits disconnected base graphs. Its conclusion covers the matching edges above the chosen vertex. The single-clone-set insertion and periodicity of unmatched vertices in a literal adjacency analogue of Theorem 10 remain outside this declaration.

Previous manuscript commit: `7403837e4054b9e7d898fd13471da811a56ae8a3`

## 中文题面

在所述假设下，$v$ 上方每条匹配边的两个端点之间，是否总能在时刻 $\pi/2$ 发生邻接矩阵意义下的完美态转移？具体而言，证明或否证对于每个克隆指标 $j$，
$$\left|\left(\exp\!\left(i\frac{\pi}{2}H\right)\right)_{(v,j),(v,\rho(j))}\right|^2=1.$$
本题采用 TrureTuring 档案 #22707 对论文第 11 节最后一个开放提问所固定的解释。在每个克隆集中加入同一完美匹配，并以邻接特征值支撑对应定理 10 中的拉普拉斯特征值支撑。
