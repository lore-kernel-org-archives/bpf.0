Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434967;
	b=j2s5thLq6b4MqQGYWtIYVn9YnMTiNRds7i8KtynNZUVfd57UOt+4H5A7jTjJ1p+nSkK4
	 L9nayaLsCBCmwkFTf+Qa/WMYiEhnsWlfhNbrIor4X4g5vLSVRyhu3b/JfRsducTIxzhiI
	 BHvEs6uUC5BMNdD0jpMZOsKb6BIrOYuTfRDEC4nTSVTinhFJKQGUOk+j43Q3HiqmuY/2b
	 znz4TkT7UIQ+IL+dtmkOZ8Dp3EK89IkQAGxPZAarrPDl2xP5TubimwoxcGv5pkwpvSFY3
	 rOV/LNexx2Lz/vv/gQqoBQ8IKnjTycihZaqC8CQFCOViFJGkN+4FHLzNZucUky65a4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434967;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=s4Yc3ppI3UPqSOsZ1n1UefFzxbKZSNcxvp54kGhzvO0=;
	b=wGJNI6G1pgyTG2EK/xzXrazDU0psNxyfyW1nTrZWFTHVvebAr7azKRCS3yufusF9VxQS
	 QLW9VARSUAI7muC2zTPM0Fi3b450jO0yc/aqwJCzVxUiVtO6G6JcUPExkH0EkOqYRHd3h
	 FjqH/OBRrReCAs/84f/LV2AJoIlyR2y9+lWSaOs+JTKjIDdJNPUFBpAU1AVUd8B1kmyTY
	 ygdjewGMeAw1qajTBzGWpau/JnlT7Uh+3yTDy1l0uczoGs6XmHbEP8WYcu5oOz9EDFHah
	 yg0VUgAlHylumBopXJq6qaHpIUB6XUnjHELQG4sMvOA2rkHEUhQ36unyqXd2hs8x5Jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="e/A1sB3c";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EB37606A322
	for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 15:29:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e/A1sB3c
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0D77E1F01562;
	Wed, 16 Dec 2026 15:29:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797434967;
	bh=s4Yc3ppI3UPqSOsZ1n1UefFzxbKZSNcxvp54kGhzvO0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=e/A1sB3cIKHOAbrG6qre/0fXade02LqooWPg5DKlyFy+hoV2PtoZz9/nH+iahKfcp
	 kUw7rudl9xQDJW9ILpFCwN6NVeRuq8zuU3VRR+O8qUykufNUzZiyhT44eA/4xyEvyJ
	 FP3haSj5myJNj2cewKMEkpLdnw6xmeKFxjR4KZ56E2KXCxgLVD63D99xVOjqxetMWZ
	 Am19U+L7e1JG6TTJ7N6ShD58hQTEfotG3qcCwQ6YJtlMfcPgpk4bCBVSOt2EbKsqrk
	 fOBVsj0UqW46XxoUoJoe9KldYgaHHZxMSUm2ELnxkhLLsU4g6d17+gQCxl4BlxRx+q
	 okawOx/p3kBww==
Message-ID: <sashiko-outbox-273326@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 2/6] cgroup/rstat: Sum per-CPU subtree totals when
 reading cpu.stat
Reply-To: sashiko-reviews@lists.linux.dev
To: "Chuyi Zhou" <zhouchuyi@bytedance.com>
Cc: bpf@vger.kernel.org, tj@kernel.org, hannes@cmpxchg.org, mkoutny@suse.com
In-Reply-To: <2c28b3ad0d94263e27779eef08873e33c237eaaf.1797406441.git.zhouchuyi@bytedance.com>
References: <cover.1797406441.git.zhouchuyi@bytedance.com>
 <2c28b3ad0d94263e27779eef08873e33c237eaaf.1797406441.git.zhouchuyi@bytedance.com>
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
Date: Wed, 16 Dec 2026 15:29:26 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] cgroup/rstat: cpu_stat_mutex held across sleeping
  css_rstat_flush_stats()
- [Low] cgroup/rstat: unaligned rstat_base_cpu causes subtree_bstat
  false sharing
--

commit 5212bd9343e59da6fb46cb8bf7a02fce30156997
Author: Chuyi Zhou <zhouchuyi@bytedance.com>

cgroup/rstat: Sum per-CPU subtree totals when reading cpu.stat

This commit removes the shared bstat and last_bstat fields from struct cgro=
up
and instead sums each CPU's subtree_bstat during the per-CPU flush loop when
reading cpu.stat.  It also adds a per-cgroup cpu_stat_mutex to serialize
sampling and cputime_adjust() for non-root cgroups.

> diff --git a/kernel/cgroup/rstat.c b/kernel/cgroup/rstat.c
> index 3ebb5e69a1a6b..4455aec83a8a8 100644
> --- a/kernel/cgroup/rstat.c
> +++ b/kernel/cgroup/rstat.c

[ ... ]

> @@ -447,12 +440,41 @@ __bpf_kfunc void css_rstat_flush(struct cgroup_subs=
ys_state *css)
>  			} else
>  				pos->ss->css_rstat_flush(pos, cpu);
>  		}
> +
> +		/*
> +		 * Even with an empty flush list, the target's subtree total
> +		 * includes time charged before tasks migrated or the CPU
> +		 * went offline.
> +		 */
> +		if (sum) {
> +			struct cgroup_rstat_base_cpu *bc;
> +
> +			bc =3D cgroup_rstat_base_cpu(css->cgroup, cpu);
> +			cgroup_base_stat_add(sum, &bc->subtree_bstat);
> +		}
>  		__css_rstat_unlock(css, cpu);
>  		if (!cond_resched())
>  			cpu_relax();

[Severity: Low]
Can unconditionally loading bc->subtree_bstat on every possible CPU cause
cacheline straddling and cross-cgroup false sharing?

css_rstat_init() allocates rstat_base_cpu with alloc_percpu(), which only
aligns to 8 bytes.  At 136 bytes (168 with CONFIG_SCHED_CORE), subtree_bstat
straddles two 64-byte cachelines on 37.5% to 50% of cgroups and shares a li=
ne
with its own or an adjacent cgroup's hot bstat.

Reading cpu.stat on an idle or cpuset-confined cgroup now pulls remote dirty
cachelines from active neighboring cgroups on every possible CPU and doubles
subtree_bstat cacheline loads on unaligned cgroups.  Allocating rstat_base_=
cpu
with cacheline alignment would avoid both.

[ ... ]

> @@ -736,15 +752,18 @@ static void cgroup_force_idle_show(struct seq_file =
*seq, struct cgroup_base_stat
>  void cgroup_base_stat_cputime_show(struct seq_file *seq)
>  {
>  	struct cgroup *cgrp =3D seq_css(seq)->cgroup;
> -	struct cgroup_base_stat bstat;
> +	struct cgroup_base_stat bstat =3D {};
> =20
>  	if (cgroup_parent(cgrp)) {
> -		css_rstat_flush(&cgrp->self);
> -		__css_rstat_lock(&cgrp->self, -1);
> -		bstat =3D cgrp->bstat;
> -		cputime_adjust(&cgrp->bstat.cputime, &cgrp->prev_cputime,
> +		/*
> +		 * Never submit an older sample to cputime_adjust() after a
> +		 * newer one. Propagation takes no ancestor reader mutexes.
> +		 */
> +		mutex_lock(&cgrp->cpu_stat_mutex);
> +		css_rstat_flush_stats(&cgrp->self, &bstat);
> +		cputime_adjust(&bstat.cputime, &cgrp->prev_cputime,
>  			       &bstat.cputime.utime, &bstat.cputime.stime);
> -		__css_rstat_unlock(&cgrp->self, -1);
> +		mutex_unlock(&cgrp->cpu_stat_mutex);
>  	} else {
>  		root_cgroup_cputime(&bstat);
>  	}

[Severity: Medium]
Is holding cpu_stat_mutex across the entire css_rstat_flush_stats() walk a
latency regression for concurrent cpu.stat readers?

Previously, concurrent readers of the same cgroup ran css_rstat_flush()
without a per-cgroup mutex.  Now cpu_stat_mutex is held in uninterruptible
sleep while css_rstat_flush_stats() calls cond_resched() on every possible
CPU.

If a low-priority or cpu.max-throttled reader is preempted or throttled at
cond_resched() while holding cpu_stat_mutex, every other reader of that
cgroup's cpu.stat blocks in uninterruptible sleep behind it.

Because queued readers already hold kernfs active references from
kernfs_seq_start(), a concurrent cgroup rmdir waiting in kernfs_drain() also
stalls behind them.

Under CONFIG_VIRT_CPU_ACCOUNTING_NATIVE, cputime_adjust() ignores
prev_cputime entirely, so taking cpu_stat_mutex there is pure serialization
overhead.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797406441.gi=
t.zhouchuyi@bytedance.com?part=3D2
