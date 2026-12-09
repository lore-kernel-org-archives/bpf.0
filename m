Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796842302;
	b=P/JYZ4DueYDZfPRJAxZty+2ILzeFO4/02KMOmdn3jau8rhWCRDetvDhEgyXL4uxKECaC
	 GlNub/xfQ31HNHheJxNlcY+5dP+b3Mcz9bWdaLwpk6sePBtczHYIZQW9xWWMHUT0d8uRu
	 HdyngWXZNbWsMHotNAqRrQoI3gHA7zcyqfGW8/8q0+Rt67fh9Ec7cNP/Fd1wbdIoRhuKA
	 tJWUisvvUEzug7VfG4DWo0q0ho9nAl6o6L8rxsXmUIPbcg9ykCPcJARUU1KCzrcJ0nT34
	 za+KX8xkauChHeRgsDOwpGYOMoC2gN4lTzAtKRJP/ODUoq1Bgf8z3HfSH9te5COUCGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796842302;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=0JCZfQs/vUvS36Toxxn5CHvg/SLHp1/TZ7Wrc+/CiCc=;
	b=TzKr+KR3RxHiaWcC76ZVd38i6GDtRD0HpQINK8I0eYynW0lGn9QDFO5OOfKRWI8O/rqf
	 MOkfzEpDUosGkLzwOzKC0JsjWkOILIwwjV8I/bXdAAPDK62HeHFhOz4fLoT9zUWg2J17o
	 0KYZUCXXvuSUP6XoTR1tLVdFF2zSZgvHHnTaRCoUl13Oz6pHowE5NGI8/DK4UjtLZ+50j
	 DTLAfVC55kt6nS+9dUiOvAzwbxLCj3U0ngdOuEzZMePM/H8I9gXP3qmmii+UhBtq/QIAX
	 cRzR9MPWwNWG56jXVDyV1pjn0h5ZNxOAhA15wdad8XEVcqh/V3lkd8zpgKtogI4HHoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LlH7ZueX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22D36606A31A
	for <bpf@vger.kernel.org>; Wed,  9 Dec 2026 18:51:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LlH7ZueX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CD4F71F00936;
	Wed,  9 Dec 2026 18:51:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796842301;
	bh=0JCZfQs/vUvS36Toxxn5CHvg/SLHp1/TZ7Wrc+/CiCc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LlH7ZueXoPhpOG5K55lvwE9AMQGyIrXH62UiNWTuRa5EQzWamuJHAQHbD2RaVQnOs
	 fa98Mx1bxCGtHG2dxrM0lv/3HqmkkrcWsiF0TlZX3KtAMxgVZhvHI9ieqYyLxY4Fup
	 3/jhmkaEj8gTdvq+/Vhu3/gwgBk6Y9RjIvbcek6IGPIbDoYJlhwyBhx/pyewQ9E7oA
	 wJMHQgmKdO5/YEUDSqtFWCht5sEuflpmueMsgFvu3LncybVJoxqE81pIAIrDhnz+KU
	 Z1xITFN6k311XR90chVeU1QfzZ88f/r/IrojMg2rGtWRIw59d8W0++ftECuhap/PYz
	 Pttjy1N0OH22Q==
Message-ID: <sashiko-outbox-259393@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v5 08/13] bpf, cgroup: add kernel-internal
 cgroup struct_ops attach helper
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
In-Reply-To: <20261209183232.2129429-9-bgardon@google.com>
References: <20261209183232.2129429-1-bgardon@google.com>
 <20261209183232.2129429-9-bgardon@google.com>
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
Date: Wed, 09 Dec 2026 18:51:35 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] bpf: cgroup_bpf_struct_ops_attach_cgroup() omits link_idr ID
  allocation
- [Low] bpf: missing API documentation for
  cgroup_bpf_struct_ops_attach_cgroup()
- [Low] bpf: open-coded map check in
  cgroup_bpf_struct_ops_attach_cgroup()
--

commit e7d969d64f3a986ad0996c048177f6c5d3a7b5ca
Author: Ben Gardon <bgardon@google.com>

bpf, cgroup: add kernel-internal cgroup struct_ops attach helper

This commit extracts __cgroup_bpf_struct_ops_attach() from
cgroup_bpf_struct_ops_attach() and exports a kernel-internal helper
cgroup_bpf_struct_ops_attach_cgroup() to attach a cgroup struct_ops map
directly to a struct cgroup without a userspace cgroupfs file descriptor.

> diff --git a/kernel/bpf/cgroup.c b/kernel/bpf/cgroup.c
> index dba22e99197d3..48e21e2cabe05 100644
> --- a/kernel/bpf/cgroup.c
> +++ b/kernel/bpf/cgroup.c

[ ... ]

> @@ -3325,20 +3294,104 @@ int cgroup_bpf_struct_ops_attach(struct bpf_map =
*map, const union bpf_attr *attr

[ ... ]

> +struct bpf_link *cgroup_bpf_struct_ops_attach_cgroup(struct bpf_map *map,
> +						     struct cgroup *cgrp,
> +						     u32 flags)

[Severity: Low]
Should this newly exported BPF_INTERNAL helper have a kernel-doc comment
documenting its caller contract?

Callers need to know that it sleeps (GFP_KERNEL), takes cgroup_mutex and
cgroup_bpf_mutex via cgroup_bpf_lock_hierarchy(), requires a cgroup v2
default-hierarchy cgroup, takes references on map and cgrp, and returns a
bpf_link that must be released with bpf_link_put().

[ ... ]

> +	/*
> +	 * Unlike cgroup_bpf_struct_ops_attach() (which is only reached after
> +	 * bpf_struct_ops_link_create() validates the map), kernel callers
> +	 * invoke this helper directly.
> +	 */
> +	if (map->map_type !=3D BPF_MAP_TYPE_STRUCT_OPS ||
> +	    !bpf_struct_ops_map_cgroup_atype(map))
> +		return ERR_PTR(-EINVAL);

[Severity: Low]
Should this reuse bpf_struct_ops_valid_to_reg(map) instead of open-coding
the map_type check?

Both bpf_struct_ops_link_create() and cgroup_struct_ops_link_update() call
bpf_struct_ops_valid_to_reg() to also check BPF_F_LINK and
BPF_STRUCT_OPS_STATE_READY with the smp_load_acquire() barrier that pairs
with __bpf_struct_ops_map_update_elem().

[ ... ]

> +	bpf_link_init(&link->link, BPF_LINK_TYPE_STRUCT_OPS,
> +		      &cgroup_struct_ops_link_ops, NULL, BPF_STRUCT_OPS);
> +
> +	cgroup_get(cgrp);
> +	err =3D __cgroup_bpf_struct_ops_attach(map, cgrp, flags, 0, 0, link);
> +	if (err) {
> +		kfree(link);
> +		return ERR_PTR(err);
> +	}
> +
> +	return &link->link;

[Severity: Medium]
Does attaching this link without allocating a link_idr ID leave link->id at
0 and hide the active attachment from userspace link APIs?

Because the link is never inserted into link_idr, BPF_LINK_GET_NEXT_ID,
BPF_LINK_GET_FD_BY_ID, and bpf_link iterators omit it even though
BPF_PROG_QUERY reports the attached map on the cgroup.

Userspace also cannot reference it as a BPF_F_BEFORE or BPF_F_AFTER anchor
with BPF_F_LINK | BPF_F_ID, since bpf_get_anchor_link() -> bpf_link_by_id()
rejects id 0 with -ENOENT.

Allocating and publishing a link_idr ID here (without requiring a userspace
fd) would keep the link visible and referenceable like other attached BPF
links.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209183232.2129=
429-1-bgardon@google.com?part=3D8
