Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797847440;
	b=j4RVOnIMlQGu4BVmrMpyYGJMDxb54eIxJrU2tunWI8hUjfq1TXyLaZF1/k0krLK6xOtb
	 uXUnAOJR7YAEGy8s1EFoe/SNXvWiJucLl0tfEe0OmN+Hx/2ci4d0B5b4HO8qsLUf3okIr
	 pIcJzrhgznxWU28wj1pl757A9hPr2jVzgai07OpNBCjtdAlQTusomtAS7qu1QNJ9uKoTH
	 yuOunwnLtbo0QHKryjugjAg/eYy/GRl6hjJYtxECFSpLqduNDleyJvFUqH1ohgeRrr7Tp
	 PixBWq1WEtNzCoeamxkPTaD1du9/KwqrfGyDH5o8ucBUvlasJtgxlWXvUAp89oGrLkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797847440;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=rj4Y2E/SxmCAgEgY1ysbZCDLdkDk0DTgcJkMHlhvBTk=;
	b=M0jPjs0Vq7gLRovXMemtADeQLAbVriCrPPWRXqZlWo2/ggkfGu/ZWNc1mqjOYldA2GVJ
	 Ki8MVDgVkdhxCtm6DHs0gPlmbyC+JfW6hGHG6/b2a6F7IiKWvNFtE0ixevB+5BYELwmbE
	 T1hVG40OxgKUwGKpwhUa3DWy6XioJrUpY83o410cmaH/Cj/rZl/IxaBj5VVBghnJUXsi6
	 4UtC9IjajTVZk9tZMHA6HLHiyp6Gn39Y4abZksvnyeJdGcVJN0qEuk2M+PZvrWInMN7Gt
	 etcMIDrDt8MWcjYhUWwjsZaegWP4KC5rHlzSg8pJw6KNouNdZ3B8GQ1xzpCz877IFjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YgboYavo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE06D606A686
	for <bpf@vger.kernel.org>; Mon, 21 Dec 2026 10:04:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YgboYavo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F01831F000D9;
	Mon, 21 Dec 2026 10:03:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797847440;
	bh=rj4Y2E/SxmCAgEgY1ysbZCDLdkDk0DTgcJkMHlhvBTk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YgboYavoRGLOLJ1OtaFVS1dv47moI7x5P88ZsQOeXnCiDNT3w59YHEhLY8CKJXUMi
	 a7nU+rPxYvNPadILSbaVQSHgpYAoOKQO5TVh8AiK6Y+bdT/nB0F9K8vGjrAV4+fV1M
	 Qanbc7S5aGveAMpfTRZabWwUxrA2s7R8+gpl4eQ1WVBT2l7M43EBkhXC540sAYUP7d
	 XFJtewC9E8fXYyNpQ5hQ7Rc3NLIfS/bI9X7CQDxQjDeoMzVImKBWLlpXgtoXhdLvGA
	 +OYD2u/IOXcwnB5kFGWVHvH11wTuvLHb9i/Guj6SsBxo6Lha2W2BG0LyX0U0Dky7KM
	 m+nmqaLGLDPEw==
Message-ID: <sashiko-outbox-281408@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v2 1/4] cgroup/rstat: Skip CPUs with no pending
 updates in css_rstat_flush()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Chuyi Zhou" <zhouchuyi@bytedance.com>
Cc: bpf@vger.kernel.org, tj@kernel.org, hannes@cmpxchg.org, mkoutny@suse.com
In-Reply-To: <5fc71abbaadc8b6ce55d28d444d7b486d80856c4.1797845576.git.zhouchuyi@bytedance.com>
References: <cover.1797845576.git.zhouchuyi@bytedance.com>
 <5fc71abbaadc8b6ce55d28d444d7b486d80856c4.1797845576.git.zhouchuyi@bytedance.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 10:03:59 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] cgroup/rstat: write_seqcount_end() smp_wmb() allows UAF in
  css_rstat_exit()
- [Medium] cgroup/rstat: raw_seqcount_try_begin() double-locks on
  CONFIG_PREEMPT_RT
- [Medium] cgroup/rstat: no-op write_seqcount_begin/end() sustains lock
  convoys
- [Low] cgroup/rstat: unaligned struct rstat_backlog causes per-CPU
  false sharing
--

commit 070c16d6ee759a4e5d85491e1dbf7dbd4d969ce3
Author: Chuyi Zhou <zhouchuyi@bytedance.com>

cgroup/rstat: Skip CPUs with no pending updates in css_rstat_flush()

This commit adds a per-CPU sequence counter alongside the rstat backlog
llist_head so css_rstat_flush() can skip taking the rstat lock on CPUs
with no pending updates and no concurrent flush in progress.

Link: https://lore.kernel.org/bpf/DNMOMYGOUFS9.3I0HV4F3EFTHJ@gmail.com/
Link: https://lore.kernel.org/bpf/e4061512-f4f1-4c7f-a249-16a17c221e80@byte=
dance.com/

> diff --git a/kernel/cgroup/rstat.c b/kernel/cgroup/rstat.c
> index d72fe721cea05..b6b08c7da3cc6 100644
> --- a/kernel/cgroup/rstat.c
> +++ b/kernel/cgroup/rstat.c

[ ... ]

> @@ -10,8 +11,13 @@
> =20
>  #include <trace/events/cgroup.h>
> =20
> +struct rstat_backlog {
> +	struct llist_head lhead;	/* lockless update list head */
> +	seqcount_spinlock_t seq;	/* odd while this cpu is being flushed */
> +};
> +
>  static DEFINE_SPINLOCK(rstat_base_lock);
> -static DEFINE_PER_CPU(struct llist_head, rstat_backlog_list);
> +static DEFINE_PER_CPU(struct rstat_backlog, rstat_base_backlog);
> =20
>  static void cgroup_base_stat_flush(struct cgroup *cgrp, int cpu);

[Severity: Low]
Should struct rstat_backlog be cacheline-aligned?  Both rstat_base_backlog
and the dynamic ss->rstat_backlog allocations in ss_rstat_init() only get
8-byte alignment, so a 16-byte (or larger under CONFIG_PREEMPT_RT and
CONFIG_DEBUG_LOCK_ALLOC) struct can straddle a cacheline boundary or share
a cacheline with unrelated per-CPU variables.

Because remote flushers now write backlog->seq twice per non-skipped CPU in
css_rstat_flush(), unaligned placement causes cross-socket false sharing
with adjacent per-CPU data, and write_seqcount_end() bounces the shared
cacheline back from a worker CPU that ran __css_rstat_updated() during the
flush loop.  Aligning struct rstat_backlog to a cacheline boundary avoids
straddling and adjacent false sharing.

[ ... ]

> @@ -394,6 +406,22 @@ static inline void __css_rstat_unlock(struct cgroup_=
subsys_state *css,
>  	spin_unlock_irq(lock);
>  }
> =20
> +/*
> + * Skip this CPU if it has nothing to flush. Use the sequence counter
> + * to detect a concurrent flush even when the backlog is empty and
> + * the target css is off the update tree.
> + */
> +static bool css_rstat_can_skip_cpu(struct rstat_backlog *backlog,
> +				   struct css_rstat_cpu *rstatc)
> +{
> +	unsigned int seq;
> +
> +	return raw_seqcount_try_begin(&backlog->seq, seq) &&
> +	       llist_empty(&backlog->lhead) &&
> +	       !READ_ONCE(rstatc->updated_next) &&
> +	       !read_seqcount_retry(&backlog->seq, seq);
> +}

[Severity: Medium]
Can passing seqcount_spinlock_t (&backlog->seq) to raw_seqcount_try_begin()
double-lock on CONFIG_PREEMPT_RT?

On CONFIG_PREEMPT_RT, when seq is odd, raw_seqcount_try_begin() reaches
__seqprop_spinlock_sequence(), which blocks on spin_lock(s->lock) and
immediately calls spin_unlock(s->lock).  If rstatc->updated_next is
non-NULL or backlog->lhead received a new update, css_rstat_can_skip_cpu()
still returns false and css_rstat_flush() immediately acquires the exact
same lock a second time via __css_rstat_lock().

Since css_rstat_can_skip_cpu() never spins on an odd seq and falls straight
through to the lock, passing &backlog->seq.seqcount avoids the redundant
rt_mutex round-trip while keeping lockdep checks on write_seqcount_begin()
and write_seqcount_end().

> @@ -421,10 +449,15 @@ __bpf_kfunc void css_rstat_flush(struct cgroup_subs=
ys_state *css)
> =20
>  	might_sleep();
>  	for_each_possible_cpu(cpu) {
> +		struct rstat_backlog *backlog =3D ss_backlog_cpu(css->ss, cpu);
>  		struct cgroup_subsys_state *pos;
> =20
> +		if (css_rstat_can_skip_cpu(backlog, css_rstat_cpu(css, cpu)))
> +			continue;
> +
>  		/* Reacquire for each CPU to avoid disabling IRQs too long */
>  		__css_rstat_lock(css, cpu);
> +		write_seqcount_begin(&backlog->seq);

[Severity: Medium]
Does calling write_seqcount_begin(&backlog->seq) unconditionally under the
lock sustain lock convoys on no-op passes?

When a single update on a CPU causes several readers of unrelated cgroups
to fail css_rstat_can_skip_cpu() and queue on the lock, the first reader
drains backlog->lhead, and each subsequent queued reader does no work yet
still writes backlog->seq twice on the same cacheline as backlog->lhead.
Newly arriving readers then observe the odd or changed sequence count, fail
css_rstat_can_skip_cpu(), and join the convoy.

Checking llist_empty(&backlog->lhead) && !css_rstat_cpu(css, cpu)->updated_=
next
under the lock before write_seqcount_begin() would break the convoy and
avoid dirtying the backlog cacheline on empty passes.

>  		pos =3D css_rstat_updated_list(css, cpu);
>  		for (; pos; pos =3D pos->rstat_flush_next) {
>  			if (is_self) {
> @@ -434,6 +467,7 @@ __bpf_kfunc void css_rstat_flush(struct cgroup_subsys=
_state *css)
>  			} else
>  				pos->ss->css_rstat_flush(pos, cpu);
>  		}
> +		write_seqcount_end(&backlog->seq);
>  		__css_rstat_unlock(css, cpu);

[Severity: Medium]
Can write_seqcount_end(&backlog->seq) before __css_rstat_unlock() allow a
use-after-free during css_rstat_exit() on weakly-ordered architectures?

css_free_rwork_fn() relies on css_rstat_exit() -> css_rstat_flush() as a
quiescence barrier before synchronously freeing css->rstat_cpu and invoking
ss->css_free(css) with no further RCU grace period.  Because
write_seqcount_end() only issues smp_wmb() before incrementing seq to even,
preceding loads in the flush callbacks are not ordered before the even
store on architectures like arm64 or riscv:

CPU0 (ancestor flush)              CPU1 (css_free_rwork_fn)
css_rstat_flush(ancestor)
  __css_rstat_lock()
  write_seqcount_begin(&seq)
  css_rstat_updated_list()
    drain backlog->lhead
    rstatc->updated_next =3D NULL
  mem_cgroup_css_rstat_flush()
    [load memcg->vmstats reordered]
  write_seqcount_end(&seq)
    smp_wmb()  (Store->Store only)
    seq++      (now even)
                                   css_rstat_exit(css)
                                     css_rstat_flush(css)
                                       css_rstat_can_skip_cpu() -> true
                                     free_percpu(css->rstat_cpu)
                                   mem_cgroup_css_free(css)
                                     kfree(memcg->vmstats)
    atomic_long_read(stats_updates)  <-- use-after-free
  __css_rstat_unlock()

If the delayed load in mem_cgroup_css_rstat_flush() reads non-zero data
from reallocated slab memory, it also executes a use-after-free write via
atomic_long_set(&memcg->vmstats->stats_updates, 0).  Adding smp_mb() before
write_seqcount_end(&backlog->seq), or not taking the lockless skip path
from css_rstat_exit(), closes this window.

Note that the later commit "cgroup/rstat: Use per-CPU locks to build flush
lists" moves __css_rstat_unlock() before write_seqcount_end() on the
non-empty path, which incidentally adds a release barrier there, though the
regression remains active here and in the following patch.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797845576.gi=
t.zhouchuyi@bytedance.com?part=3D1
