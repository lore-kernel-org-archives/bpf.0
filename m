Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797491941;
	b=loWYGRciY5+OLvTnCBS1nagY221jIoa785hM2N2J6xPHupP1mPOEkcGASGJPJugOgHxJ
	 Ui6AAvQiGCBSvnV6rkFZLXmL43UN3upPEVmUma0L1AGI1V4XJKatyzn0b+zvlGT8PmqOD
	 FeXHNUb1ytq+X6fEeckTARhJwtpQURZfgtA8Wy7RVJk1S1CKA403THyL8J2IT7f5D334a
	 r0EztfQwQSyv04TK+z05v6LokA6xMD7GRtJp1GUtra0UMn62LCASB/8CdTIRWDyx4Utr5
	 NkJG0VTey/iD99aTqjcavkur2A+1r6rrVgeFDOqzZ3LCUDuheuMPHlh1EBwn8kXT1rQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797491941;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ql6BsiPIpgVuETEhkMBaoY4pbqFcGilWeCixvRQyVIc=;
	b=DZB975XmmYNHsEH+FyjwTEfqNZdlHR7dMiB0RGZYwKfsEz7/lTyGHu88meQiRdoxO6iM
	 KfYoQ+bb4fJMi4MQmGDy34tVIsch445ULk1GVsM1sBK180hKQtyZfTtsax7uAvTusS/ee
	 6qFlHDQ58pDRr/mwyG6vVfNMUE3DTvdNEKxrg/KckYjurYUOKBUiRnnmC5WS0WJ2Y6+Ln
	 rCs/O1ubcnA1Lzgur3uThBUdo7XhsEyAyOccxI4olWeZDX0ZgXbGnkD3g7vEfUQrjlCxN
	 9z1psM1wp3bKhwKogQqL1LCd1dvWBUpMxPOCnOBGJdigZy4eXQFIK9EX8lDYkRssNtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B1ooWo7U;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34266606A329
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 07:19:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B1ooWo7U
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 119BD1F00936;
	Thu, 17 Dec 2026 07:18:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797491940;
	bh=ql6BsiPIpgVuETEhkMBaoY4pbqFcGilWeCixvRQyVIc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=B1ooWo7UZjJ9Pooyko0TvevLyvGuiupuSc57nl4Ru9QpDqYG/Wypq6h9ey/hceFNO
	 lRFqBYOAa9NI7X6FodlgIviok0ssFVLXPyDrqMNy1zT0r0M1sU/hK5dyN7f5Sm7CS7
	 beMnRyVfTN4YWoxyySotal3e4pgLj/Oo843KAajai+qfyAGbVkZFiqAu2asIJMq+mk
	 eiA5/meAGgoCq82kER743jrXpceZFd/8MQbQ/hwUZuv29eSfE360hqpg3Yr45aIxtA
	 HrIxqoN88ulb/8u+zFlrnKFqfCZhtuQqgWVwsnGZfmdYzxePFsRU31orJIlbfd7ztv
	 P/EhSBEQA7gvw==
Message-ID: <sashiko-outbox-274671@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH bpf-next v3 2/6] memcg_ext: allow BPF to defer
 memory.high enforcement
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hui Zhu" <hui.zhu@linux.dev>, "Alexei Starovoitov" <ast@kernel.org>, "Daniel
 Borkmann" <daniel@iogearbox.net>, "John Fastabend" <john.fastabend@gmail.com>, "Andrii
 Nakryiko" <andrii@kernel.org>, "Martin KaFai Lau" <martin.lau@linux.dev>, "Eduard
 Zingerman" <eddyz87@gmail.com>, "Kumar Kartikeya Dwivedi" <memxor@gmail.com>, "Song
 Liu" <song@kernel.org>, "Yonghong Song" <yonghong.song@linux.dev>, "Jiri
 Olsa" <jolsa@kernel.org>, "Johannes Weiner" <hannes@cmpxchg.org>, "Michal
 Hocko" <mhocko@kernel.org>, "Roman Gushchin" <roman.gushchin@linux.dev>, "Shakeel
 Butt" <shakeel.butt@linux.dev>, "Muchun Song" <muchun.song@linux.dev>, "JP
 Kobryn" <jp.kobryn@linux.dev>, "Andrew Morton" <akpm@linux-foundation.org>, "Shuah
 Khan" <shuah@kernel.org>, davem@davemloft.net, "Jakub Kicinski" <kuba@kernel.org>, "Jesper
 Dangaard Brouer" <hawk@kernel.org>, "Stanislav Fomichev" <sdf@fomichev.me>, "KP
 Singh" <kpsingh@kernel.org>, "Tao Chen" <chen.dylane@linux.dev>, "Mykyta
 Yatsenko" <yatsenko@meta.com>, "Leon Hwang" <leon.hwang@linux.dev>, "Anton
 Protopopov" <a.s.protopopov@gmail.com>, "Amery Hung" <ameryhung@gmail.com>, "Tobias
 Klauser" <tklauser@distanz.ch>, "Eyal Birger" <eyal.birger@gmail.com>, "Rong
 Tao" <rongtao@cestc.cn>, "Hao Luo" <haoluo@google.com>, "Peter Zijlstra" <peterz@infradead.org>, "Miguel
 Ojeda" <ojeda@kernel.org>, "Nathan Chancellor" <nathan@kernel.org>, "Kees
 Cook" <kees@kernel.org>, "Tejun Heo" <tj@kernel.org>, "Jeff Xu" <jeffxu@chromium.org>, mkoutny@suse.com, "Jan
 Hendrik Farr" <kernel@jfarr.cc>, "Christian Brauner" <brauner@kernel.org>, "Randy
 Dunlap" <rdunlap@infradead.org>, "Brian Gerst" <brgerst@gmail.com>, "Masahiro
 Yamada" <masahiroy@kernel.org>, "Willem de Bruijn" <willemb@google.com>, "Jason
 Xing" <kerneljasonxing@gmail.com>, "Paul Chaignon" <paul.chaignon@gmail.com>, "Lance
 Yang" <lance.yang@linux.dev>, "Jiayuan Chen" <jiayuan.chen@linux.dev>, "Emil
 Tsalapatis" <emil@etsalapatis.com>, "Ihor Solodrai" <ihor.solodrai@linux.dev>, "Barry
 Song" <baohua@kernel.org>, "Geliang Tang" <geliang@kernel.org>, bpf@vger.kernel.org, linux-mm@kvack.org
Cc: "Yafang Shao" <laoar.shao@gmail.com>
In-Reply-To: <5ad999babc97492ddb2cf461f569af93ed138e7f.1797488932.git.zhuhui@kylinos.cn>
References: <cover.1797488932.git.zhuhui@kylinos.cn>
 <5ad999babc97492ddb2cf461f569af93ed138e7f.1797488932.git.zhuhui@kylinos.cn>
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
Date: Thu, 17 Dec 2026 07:18:57 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] mm: undefined bpf_memcg_high_policy() link error without
  CONFIG_BPF_SYSCALL
- [Medium] bpf: missing BTF_TYPE_SAFE_TRUSTED for struct bpf_memcg_ctx
  blocks kfuncs
- [Medium] mm: deferring inline high reclaim leaks debt on PF_KTHREAD
  workers
- [Low] bpf: unused-but-set-variable warning in !CONFIG_CGROUP_BPF
  foreach stub
- [Low] mm: kernel-doc prototype mismatch on high_policy in struct
  bpf_memcg_ops
- [Low] mm: cgroup_bpf_tryget_live() calls percpu_ref_tryget_live_rcu()
  after exit
--

commit c6ecce1af79ec4b8736ea90022beefc637fb07a8
Author: Shakeel Butt <shakeel.butt@linux.dev>

memcg_ext: allow BPF to defer memory.high enforcement

This commit adds the high_policy operation to bpf_memcg_ops so BPF
programs attached to a cgroup hierarchy can defer inline memory.high
reclaim and throttling in try_charge_memcg() to the return-to-userspace
path.

> diff --git a/include/linux/bpf-cgroup.h b/include/linux/bpf-cgroup.h
> index ba0862d61d6ed..16ba47fa72300 100644
> --- a/include/linux/bpf-cgroup.h
> +++ b/include/linux/bpf-cgroup.h
> @@ -505,6 +505,9 @@ static inline int cgroup_bpf_struct_ops_attach(struct=
 bpf_map *map,
>  }
> =20
>  #define cgroup_bpf_enabled(atype) (0)
> +/* Nothing can be attached, so the walk has nothing to walk. */
> +#define bpf_cgroup_struct_ops_foreach(var, item, cgrp, atype)		\
> +	for ((void)(cgrp), (item) =3D NULL, (var) =3D NULL; 0; )

[Severity: Low]
Will this stub trigger -Wunused-but-set-variable on W=3D1 builds when
CONFIG_CGROUP_BPF=3Dn?

The macro assigns (item) =3D NULL without reading item, and
bpf_memcg_high_policy() never references item in the loop body, which
fails the build under CONFIG_WERROR=3Dy when CONFIG_MEMCG=3Dy,
CONFIG_BPF_SYSCALL=3Dy, and CONFIG_CGROUP_BPF=3Dn.  Adding (void)(item) to
the stub would silence it.

[ ... ]

> diff --git a/include/linux/bpf_memcontrol.h b/include/linux/bpf_memcontro=
l.h
> index 8204d894761e5..76ea5d1c3d325 100644
> --- a/include/linux/bpf_memcontrol.h
> +++ b/include/linux/bpf_memcontrol.h
> @@ -5,13 +5,62 @@

[ ... ]

> +/* Read-only snapshot.  Only values the caller already has. */
> +struct bpf_memcg_ctx {
> +	struct mem_cgroup	*memcg;			/* charged memcg */
> +	struct mem_cgroup	*memcg_over_limit;	/* NULL if none found */
> +	struct task_struct	*task;			/* current */
> +	u64			cgroup_id;
> +	u64			over_limit_cgroup_id;	/* 0 if none */
> +	u64			nr_pages_over_high;
> +	u32			gfp_flags;
> +};

[Severity: Medium]
Can a high_policy program actually pass ctx->memcg,
ctx->memcg_over_limit, or ctx->task to kfuncs?

Because struct bpf_memcg_ctx is not registered with BTF_TYPE_SAFE_TRUSTED
or BTF_TYPE_SAFE_TRUSTED_OR_NULL in kernel/bpf/verifier.c,
check_ptr_to_btf_access() strips PTR_TRUSTED when reading these fields.
The verifier will then reject passing them to memcg kfuncs such as
bpf_mem_cgroup_usage() or to trusted task kfuncs.  Registering
BTF_TYPE_SAFE_TRUSTED(struct bpf_memcg_ctx) for memcg and task, and
BTF_TYPE_SAFE_TRUSTED_OR_NULL(struct bpf_memcg_ctx) for memcg_over_limit,
would allow kfunc calls while enforcing NULL checks on memcg_over_limit.

>  struct bpf_memcg_ops {
> +	/**
> +	 * high_policy - say where memory.high should be enforced
> +	 * @ctx: snapshot of the charge
> +	 *
> +	 * Return: bits from enum bpf_memcg_high_request, or 0.  Other bits
> +	 * are dropped.
> +	 */
> +	u32 (*high_policy)(const struct bpf_memcg_ctx *ctx);
>  };

[Severity: Low]
Does this trigger a kernel-doc prototype mismatch warning?

Since struct bpf_memcg_ops has no /** kernel-doc header, kernel-doc parses
this block as a standalone function comment and warns "expecting
prototype for high_policy(). Prototype was for u32() instead".  Either
document struct bpf_memcg_ops with a /** header and use @high_policy:, or
change /** to a plain /* comment.

[ ... ]

> +u32 bpf_memcg_high_policy(struct mem_cgroup *memcg,
> +			  struct mem_cgroup *over_limit, gfp_t gfp_mask);

[Severity: Medium]
Does this break linking when CONFIG_MEMCG=3Dy and CONFIG_BPF_SYSCALL=3Dn?

mm/Makefile only builds bpf_memcontrol.o under CONFIG_BPF_SYSCALL, while
try_charge_memcg() in mm/memcontrol.c calls bpf_memcg_high_policy()
unconditionally without a !CONFIG_BPF_SYSCALL inline stub here.  Commit
"memcg_ext: arbitrate low protection requests like memory.low" later in
the series adds the #if IS_ENABLED(CONFIG_BPF_SYSCALL) stub, so moving
that guard into this patch would preserve bisectability.

> diff --git a/include/linux/cgroup.h b/include/linux/cgroup.h
> index 123c713dcc918..d5416f675858f 100644
> --- a/include/linux/cgroup.h
> +++ b/include/linux/cgroup.h
> @@ -967,10 +967,17 @@ static inline void cgroup_bpf_put(struct cgroup *cg=
rp)
>  	percpu_ref_put(&cgrp->bpf.refcnt);
>  }
> =20
> +/* Fails once the cgroup is gone and its bpf state has been freed. */
> +static inline bool cgroup_bpf_tryget_live(struct cgroup *cgrp)
> +{
> +	return percpu_ref_tryget_live_rcu(&cgrp->bpf.refcnt);
> +}

[Severity: Low]
Is it safe to call percpu_ref_tryget_live_rcu() on cgrp->bpf.refcnt after
cgroup_bpf_release() has run percpu_ref_exit()?

A dying mem_cgroup keeps struct cgroup alive via memcg->css after
cgroup_bpf_release() exits cgrp->bpf.refcnt, so bpf_memcg_high_policy()
can still reach cgroup_bpf_tryget_live():

CPU0                               CPU1
cgroup_bpf_release()               bpf_memcg_high_policy()
  ...                                rcu_read_lock_dont_migrate()
  percpu_ref_exit(&bpf.refcnt)       cgroup_bpf_tryget_live(cgrp)
    ref->percpu_count_ptr |=3D ...       percpu_ref_tryget_live_rcu()
    ref->data =3D NULL                     ref->percpu_count_ptr <-- data r=
ace

percpu_ref_tryget_live_rcu() is only documented as valid between init and
exit, and percpu_ref_exit() requires no active users.  Although
__PERCPU_REF_ATOMIC_DEAD prevents dereferencing ref->data today, the
unmarked read-modify-write in percpu_ref_exit() races with the lockless
read in percpu_ref_tryget_live_rcu() under CONFIG_KCSAN_STRICT=3Dy.

[ ... ]

> diff --git a/mm/memcontrol.c b/mm/memcontrol.c
> index ec5acc3f8303e..adff2c9719f95 100644
> --- a/mm/memcontrol.c
> +++ b/mm/memcontrol.c

[ ... ]

> @@ -2916,8 +2934,17 @@ static int try_charge_memcg(struct mem_cgroup *mem=
cg, gfp_t gfp_mask,
>  	 */
>  	if (current->memcg_nr_pages_over_high > MEMCG_CHARGE_BATCH &&
>  	    !(current->flags & PF_MEMALLOC) &&
> -	    gfpflags_allow_blocking(gfp_mask))
> -		__mem_cgroup_handle_over_high(gfp_mask);
> +	    gfpflags_allow_blocking(gfp_mask)) {
> +		/*
> +		 * The loop above left @memcg as the first memcg it found over
> +		 * memory.high or swap.high -- possibly the charged one itself
> +		 * -- or NULL if it found none.  Note the debt can be left over
> +		 * from an earlier charge, so NULL does not mean no pressure.
> +		 * The policy wants the memcg we charged.
> +		 */
> +		if (!bpf_memcg_high_defer(leaf_memcg, memcg, gfp_mask))
> +			__mem_cgroup_handle_over_high(gfp_mask);
> +	}
>  	return ret;
>  }

[Severity: Medium]
What happens if a PF_KTHREAD worker defers inline memory.high reclaim
here?

BPF_MEMCG_HIGH_DEFER_INLINE relies on resume_user_mode_work() to pay
current->memcg_nr_pages_over_high on return to userspace, which pure
kernel threads never run.  When a shared kworker charges a cgroup via
set_active_memcg() (for example kernfs_notify_workfn() ->
inotify_handle_inode_event()), skipping inline reclaim without
scheduling memcg->high_work leaves memory.high unenforced and leaks
current->memcg_nr_pages_over_high onto the kworker.

The next time that kworker handles work for an unrelated memcg that does
not defer inline reclaim, __mem_cgroup_handle_over_high() will apply the
leaked debt as reclaim and throttling against the wrong memcg.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797488932.gi=
t.zhuhui@kylinos.cn?part=3D2
