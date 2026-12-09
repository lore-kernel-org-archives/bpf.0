Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796842458;
	b=V07YDSfpgBH3neAfZy6BXW0sjXsap6w2jtN8uveJMU1lghRp2+WaL/XR2M5Qgl2zUmEs
	 +sA8ng3wRzwG7YKESknCIJmqmUo6+GMK4fDFh8VTCQRb3MT9wFNjdC9PHazxaCfbYAmzR
	 1IwtLt/zdzaGuoD7cuzF3nmIaruHfliz6uIm6vCmnbi0HYsHrJ/V3IVK/vU4K+voS0y5f
	 vdvF4eJwfbVUlP9+36D+6uHm+7IaBPc9d7VGfQu4Le3w10DqhrZPCM/az9nGJIPfAIB9x
	 uHSK70Xai1ay1txP7AaInjus9D8ibP5bCNX0ljsP3yKTDX7zlYxO5/8aDNqJctPo/dQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796842458;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=MuPDPoR3qnjuJo1LXTuti88SmNLPEcC3WFHqtLQPbOI=;
	b=USEfMjGug/QrD2S1uzSI6ByOCMnOT4cut7g0F6xkLQB5HLhsNFsmQ3bzL8AUZEuIYPu2
	 N7GGkx7ZmP1YWlmoBUE7J1gNnlLHgcZmqZE+65bXpnbZVh+u1B4kQoQuC2KeNevk0fma+
	 KSIgl0CwwsRaEebfYAOg3oIGYqDBbXUANfAnErpdZN5RgOev/kyD9fXheBeI4q3nSuePR
	 J5cJ2J2iBBvXdfE8cPhOkXZ1FqBAkwjmafyIocqoPTQoegb4kqSSiNYiPT/7rVSB4EpC0
	 /Jp1vfFYTtR6SP12gFkcmK7JZARo1Is8H+WXJ9ZWK+NqO1+BknF7BGoG4TA1rH6Z6pQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="l/CEGIaQ";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45DC5606A331
	for <bpf@vger.kernel.org>; Wed,  9 Dec 2026 18:54:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l/CEGIaQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 79CF91F0092B;
	Wed,  9 Dec 2026 18:54:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796842457;
	bh=MuPDPoR3qnjuJo1LXTuti88SmNLPEcC3WFHqtLQPbOI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=l/CEGIaQq62QBQiYrh7rwc/h39PuS1VmBXcUbciQ+SW4BpbzxWbiUpVrn+qLT9+fL
	 Kjq1lLqGAySCZ36ge508h5kOdddo766z24VyO0FYnvvSoXKqrRPFL+4Ne9wBqU8Hfu
	 OOXZc+0J5bH5H8FLAwyHI04dSAoT1xxyZXydhHsTvmWQYZtMf8L51DRIAC1nodZXsB
	 s2XVOZht2qDC5bBmRLlGX5G0gnAIlVnmnZPHGTolD6F/4xr9reMYTjZTzFoWgFzTji
	 gl9F0d9u1RVgSGoCgoCKv+gmTjz642qR6WKK4H59Wg83f86hLSVYjE8jwkzc3/msMs
	 aB+Hr0KzVrhcg==
Message-ID: <sashiko-outbox-259394@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v5 04/13] mm, bpf: introduce BPF OOM struct ops
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ben Gardon" <bgardon@google.com>, "Alexei Starovoitov" <ast@kernel.org>, "Daniel
 Borkmann" <daniel@iogearbox.net>, "Andrii Nakryiko" <andrii@kernel.org>, "Andrew
 Morton" <akpm@linux-foundation.org>, "Johannes Weiner" <hannes@cmpxchg.org>, "Michal
 Hocko" <mhocko@kernel.org>, "Shakeel Butt" <shakeel.butt@linux.dev>, "Roman
 Gushchin" <roman.gushchin@linux.dev>, "Tejun Heo" <tj@kernel.org>
Cc: "JP Kobryn" <jp.kobryn@linux.dev>, "Eduard Zingerman" <eddyz87@gmail.com>, "Kumar
 Kartikeya Dwivedi" <memxor@gmail.com>, "Martin KaFai Lau" <martin.lau@linux.dev>, "Song
 Liu" <song@kernel.org>, "Yonghong Song" <yonghong.song@linux.dev>, "Jiri
 Olsa" <jolsa@kernel.org>, "Emil Tsalapatis" <emil@etsalapatis.com>, "Ihor
 Solodrai" <ihor.solodrai@linux.dev>, "David Rientjes" <rientjes@google.com>, "Suren
 Baghdasaryan" <surenb@google.com>, "Josh Don" <joshdon@google.com>, "Sweet
 Tea Dorminy" <sweettea-kernel@dorminy.me>, "Chuyi Zhou" <zhouchuyi@bytedance.com>, "Yafang
 Shao" <laoar.shao@gmail.com>, "Lian Wang" <lianux.mm@gmail.com>, benbwgardon@gmail.com, bpf@vger.kernel.org, linux-mm@kvack.org, mkoutny@suse.com
In-Reply-To: <20261209183232.2129429-5-bgardon@google.com>
References: <20261209183232.2129429-1-bgardon@google.com>
 <20261209183232.2129429-5-bgardon@google.com>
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
Date: Wed, 09 Dec 2026 18:54:16 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] mm, bpf: UAF of v1 cgroup_root in bpf_oom_cgroup() on global
  OOM
- [Low] mm, bpf: include/linux/bpf_oom.h missing linux/types.h for bool
  and false
--

commit 65dc88b2443c6786f1af71fb08e3d020d40c81f1
Author: Roman Gushchin <roman.gushchin@linux.dev>

mm, bpf: introduce BPF OOM struct ops

This commit introduces the bpf_oom_ops cgroup struct_ops interface
(CGROUP_OOM_OPS) for custom BPF-based OOM policies, invoked from
out_of_memory() before the in-kernel OOM selector unless triggered by
SysRq.

> diff --git a/include/linux/bpf_oom.h b/include/linux/bpf_oom.h
> new file mode 100644
> index 0000000000000..23e3131a12be8
> --- /dev/null
> +++ b/include/linux/bpf_oom.h
> @@ -0,0 +1,44 @@
> +/* SPDX-License-Identifier: GPL-2.0-or-later */
> +
> +#ifndef __BPF_OOM_H
> +#define __BPF_OOM_H
> +
> +struct cgroup;
> +struct oom_control;

[ ... ]

> +#if defined(CONFIG_CGROUP_BPF) && defined(CONFIG_MEMCG)
> +bool bpf_handle_oom(struct oom_control *oc);
> +#else
> +static inline bool bpf_handle_oom(struct oom_control *oc)
> +{
> +	return false;
> +}
> +#endif
> +
> +#endif /* __BPF_OOM_H */

[Severity: Low]
Should this header include <linux/types.h> for bool and false?  Without
it, standalone compilation via make HEADER_CHECK=3Dinclude/linux/bpf_oom.h
headercheck (or including linux/bpf_oom.h before linux/types.h) fails
with unknown type name bool.

[ ... ]

> diff --git a/mm/bpf_oom.c b/mm/bpf_oom.c
> new file mode 100644
> index 0000000000000..94601dedc7b20
> --- /dev/null
> +++ b/mm/bpf_oom.c

[ ... ]

> +static struct cgroup *bpf_oom_cgroup(struct mem_cgroup *memcg)
> +{
> +	if (cgroup_subsys_on_dfl(memory_cgrp_subsys) && !mem_cgroup_disabled())=
 {
> +		struct cgroup *cgrp;
> +
> +		memcg =3D memcg ?: root_mem_cgroup;
> +		cgrp =3D READ_ONCE(memcg->css.cgroup);
> +		if (cgrp->root =3D=3D &cgrp_dfl_root)
> +			return cgrp;
> +	}
> +
> +	/*
> +	 * Fall back to the cgroup v2 root when memory cgroups are disabled or
> +	 * mounted on cgroup v1 (cgroup BPF only attaches to the v2 hierarchy).
> +	 */
> +	return &cgrp_dfl_root.cgrp;
> +}
> +
> +/**
> + * bpf_handle_oom() - Invoke attached cgroup BPF OOM policies
> + * @oc: OOM control structure describing the OOM event
> + *
> + * Return: true if a BPF policy handled the OOM, false to fall back to t=
he
> + * in-kernel OOM handler.
> + */
> +bool bpf_handle_oom(struct oom_control *oc)
> +{
> +	const struct bpf_prog_array_item *item;
> +	struct bpf_oom_ops *bpf_oom_ops;
> +	struct cgroup *cgrp;
> +	int ret =3D 0;
> +
> +	lockdep_assert_held(&oom_lock);
> +
> +	if (!cgroup_bpf_enabled(CGROUP_OOM_OPS))
> +		return false;
> +
> +	cgrp =3D bpf_oom_cgroup(oc->memcg);
> +
> +	bpf_cgroup_struct_ops_lock_sleepable();

[Severity: Medium]
Can bpf_oom_cgroup() dereference a freed v1 cgroup_root on a global OOM?

bpf_handle_oom() calls bpf_oom_cgroup(oc->memcg) while holding only
oom_lock, outside rcu_read_lock(), cgroup_mutex, and css_set_lock.  When
oc->memcg is NULL, bpf_oom_cgroup() substitutes root_mem_cgroup, loads
root_mem_cgroup->css.cgroup, and dereferences cgrp->root.

When a cgroup v1 memory hierarchy is mounted, rebind_subsystems() points
root_mem_cgroup->css.cgroup to the dynamically allocated v1 cgroup_root
before disabling cgroup_subsys_on_dfl_key.  If that v1 hierarchy is then
unmounted, cgroup_free_root() frees it with kfree_rcu(), which does not
wait for bpf_oom_cgroup():

CPU0                              CPU1
bpf_handle_oom(oc) /* !oc->memcg */
  bpf_oom_cgroup(NULL)
    cgroup_subsys_on_dfl() -> true
                                  mount cgroup v1 memory
                                    rebind_subsystems()
                                      css->cgroup =3D &v1_root->cgrp
    cgrp =3D READ_ONCE(...)
    <preempted>
                                      static_branch_disable(...)
                                  umount cgroup v1 memory
                                    cgroup_destroy_root()
                                      cgroup_free_root(v1_root)
                                        kfree_rcu(v1_root, rcu)
                                  <RCU grace period frees v1_root>
    if (cgrp->root =3D=3D ...)  <-- use-after-free

This causes a use-after-free read of cgrp->root on the freed v1
cgroup_root.  When !memcg or mem_cgroup_is_root(memcg), returning
&cgrp_dfl_root.cgrp directly avoids reading the mutable
root_mem_cgroup->css.cgroup pointer altogether.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209183232.2129=
429-1-bgardon@google.com?part=3D4
