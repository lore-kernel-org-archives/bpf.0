Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797551117;
	b=HL8ZsrmDFg5lz9An7jFCT/po/MN3mljptwWp7ogDy6gjchLylmSc5v4OT4pAlEwrhjH1
	 1L/jgJeVd8Ca4c87WcKOpff0FiUkVZLIXocAILK1YA8EFzgIiex/tV1upYQYNM3zLGX/0
	 HrA+989Q8e/yb1f7Qcm4KfzrhbQqwVHzKzkqxzq9kYglDdWEbY6UR1rl6bDu6naOtI39r
	 TZxrlIxDLu0CZ3UMglmgzJpgDD1q9bxRgwaz+k+YHOBCuI14EM/a83BI0MnNGS/Zpz6TS
	 wv9oMSsDmz2gMopgC/4OWPV3u/JedcKaOsyS1zc/puKQENn7vXARAswW36yb5aCY5zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797551117;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=vKwidsp4PRZY10AS9gfhJt3x6BScqSB3SVrGQwEIgXA=;
	b=WlnYhMBwbDi2oZVOejo+qitPBumCgXViKMbFARrx828C8bnzNhHyPhD+Ca7I6Zzr/c3E
	 VzAjB9gDV2RlMrwQD/u2Ax3omFiHXUbNitJ8RwNL3ovioTNRIw8PAZEI1CwQ0KiAZYOxl
	 zduaIaTPQxbKFrCNtKHazVqY3PIaNIZ9sAG+6wu3axtMPEGADJT4ZQ8prxL/DxssWp66y
	 +XX80kxTb4Or3db+gm3z7suFILEpgqa5cpqDUFH5L5g+oQvRfinspxv8DH6926q8/xoo6
	 ELwtW4h+FVUN9OuxLW4m0U4g9Q2KcONdfT2FkrgPgxdiPLQHX+dcfAvvfwVnnf907CQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FiGX77r3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A344606A32C
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 23:45:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FiGX77r3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 877641F000D9;
	Thu, 17 Dec 2026 23:45:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797551117;
	bh=vKwidsp4PRZY10AS9gfhJt3x6BScqSB3SVrGQwEIgXA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FiGX77r3ElqzWO5CpG2+bGlLdrRakKdaG8PbWA/O/fuwKxsc7NSuACCHp8MJlxQht
	 jzcFEVkoMjk7Y8n057G66xdUgv391KDwtI/t5GNrkrrTq4OOMNHkN1iWtMcnQMcvWh
	 rPF68zmYjQIXMR4B3XZWz3s0BqJA+2e/MDS+SK92thg9a7n42Kv6a9l1qOsiW7EHrM
	 2+8fK1bcGkOD/ztd7JZwyhEvs8wjfNjCnsRW+EBnpG5ApeJsq14Ytjtetwv8Y1mj3t
	 6+M2E6LXW7D4eDOY7XZWwRHM4aWwf5Eji6pTFWTqVKX9EuN40mQCKUkfP2PKElxuGb
	 f2w3tS+TXjQEA==
Message-ID: <sashiko-outbox-276405@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v6 16/36] mm, oom: clamp oc->totalpages in
 constrained_alloc()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ben Gardon" <bgardon@google.com>, "Alexei Starovoitov" <ast@kernel.org>, "Daniel
 Borkmann" <daniel@iogearbox.net>, "Andrii Nakryiko" <andrii@kernel.org>, "Andrew
 Morton" <akpm@linux-foundation.org>, "Johannes Weiner" <hannes@cmpxchg.org>, "Michal
 Hocko" <mhocko@kernel.org>, "Shakeel Butt" <shakeel.butt@linux.dev>, "Roman
 Gushchin" <roman.gushchin@linux.dev>, "Tejun Heo" <tj@kernel.org>, "Lian
 Wang" <lianux.mm@gmail.com>
Cc: "JP Kobryn" <jp.kobryn@linux.dev>, "Eduard Zingerman" <eddyz87@gmail.com>, "Kumar
 Kartikeya Dwivedi" <memxor@gmail.com>, "Martin KaFai Lau" <martin.lau@linux.dev>, "Song
 Liu" <song@kernel.org>, "Yonghong Song" <yonghong.song@linux.dev>, "Jiri
 Olsa" <jolsa@kernel.org>, "Emil Tsalapatis" <emil@etsalapatis.com>, "Ihor
 Solodrai" <ihor.solodrai@linux.dev>, "Muchun Song" <muchun.song@linux.dev>, "David
 Rientjes" <rientjes@google.com>, "Suren Baghdasaryan" <surenb@google.com>, "Josh
 Don" <joshdon@google.com>, "Sweet Tea Dorminy" <sweettea-kernel@dorminy.me>, "Chuyi
 Zhou" <zhouchuyi@bytedance.com>, "Yafang Shao" <laoar.shao@gmail.com>, "Chris
 Down" <chris@chrisdown.name>, "Peter Zijlstra" <peterz@infradead.org>, "Steven
 Rostedt" <rostedt@goodmis.org>, "Masami Hiramatsu" <mhiramat@kernel.org>, "Mathieu
 Desnoyers" <mathieu.desnoyers@efficios.com>, "Ingo Molnar" <mingo@redhat.com>, benbwgardon@gmail.com, bpf@vger.kernel.org, linux-mm@kvack.org, mkoutny@suse.com
In-Reply-To: <7d08587213f818bb20bb0a7929fb2e151bfacf71.1797549893.git.bgardon@google.com>
References: <cover.1797549893.git.bgardon@google.com>
 <7d08587213f818bb20bb0a7929fb2e151bfacf71.1797549893.git.bgardon@google.com>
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
Date: Thu, 17 Dec 2026 23:45:15 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] mm, oom: constrained_alloc() clamp adds swap when memcg swap
  is disabled
- [Medium] mm, oom: constrained_alloc() ignores tighter ancestor
  memory.max limits
--

commit 1d8e1e0141ef314313158f7f70f73088a5a2beff
Author: Ben Gardon <bgardon@google.com>

mm, oom: clamp oc->totalpages in constrained_alloc()

This commit clamps oc->totalpages in constrained_alloc() to
totalram_pages() + total_swap_pages for memcg OOMs so that unlimited
memcgs do not overflow or distort oom_badness() calculations.

> diff --git a/mm/oom_kill.c b/mm/oom_kill.c
> index 438e440486be7..a3075412a78b0 100644
> --- a/mm/oom_kill.c
> +++ b/mm/oom_kill.c
> @@ -256,7 +256,9 @@ static enum oom_constraint constrained_alloc(struct o=
om_control *oc)
>  	int nid;
> =20
>  	if (is_memcg_oom(oc)) {
> -		oc->totalpages =3D mem_cgroup_get_max(oc->memcg) ?: 1;
> +		unsigned long max =3D mem_cgroup_get_max(oc->memcg);
> +
> +		oc->totalpages =3D min(max, totalram_pages() + total_swap_pages) ?: 1;
>  		return CONSTRAINT_MEMCG;
>  	}

[Severity: Medium]
Does clamping the combined value to totalram_pages() + total_swap_pages
add unavailable swap to oc->totalpages when a memcg disables swap?

mem_cgroup_get_max() already caps its swap addition to total_swap_pages
and omits swap when memory.swap.max is 0, leaving memory.max unclamped.

With unlimited memory.max and memory.swap.max set to 0, this clamp pulls
total_swap_pages into oc->totalpages and inflates the oom_score_adj
scaling in oom_badness().  Clamping memory.max to totalram_pages() in
mem_cgroup_get_max() (after cgroup v1 memsw swap accounting) avoids this.

[Severity: Medium]
Can oc->totalpages still be inflated to host size when a proactive OOM
targets an unlimited descendant cgroup under a smaller ancestor limit?

Unlike reactive memcg OOMs that run on the ancestor whose limit was hit,
a proactive BPF OOM can target a child whose memory.max is unlimited
while an ancestor enforces a much smaller limit.

mem_cgroup_get_max() only reads memcg->memory.max without walking
parent_mem_cgroup(), so clamping solely to host RAM + swap scales
oom_score_adj in oom_badness() by host memory and swamps task RSS inside
the bounded subtree.

Walking parent_mem_cgroup() in mem_cgroup_get_max() to take the minimum
ancestor limit would keep oc->totalpages accurate for nested cgroups.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797549893.gi=
t.bgardon@google.com?part=3D16
