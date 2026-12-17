Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797551408;
	b=MZelB7X4KTKi7XOPlo7jk1/i6R7DQP6rGQ4DcqINlT/zINnsTQeqJZdOG3Vj2ZAtH3dF
	 3EhocgHJKCeF3U8hrHwT6NARV5rieB3Lv15AldRoQXrzVjGXA4D/K5kn8xv+P7OWFJ57t
	 +aahadkPxmoF/0MFJr8apJJ4VTAfcLqpg1TlQ/rfXuxYK9PGUDLQyd2X4Lj2IHzxGsQDV
	 YGmTWqgWNSXib1Dgl4lnnCpoT9l/0PlhU8zcTqR4dIotCv4501YWHeYBZy58DpW2Hc9aW
	 0w+SXu8eH/2HqivtTyx+jFRL2oLqXOL72OENd14BX4zNMwUYPAreVSIKDHsiWuHUwpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797551408;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=SX6OUAggODMqZMq2zMZZwq8JdMeOoZN4zd/+bWziw+k=;
	b=FOMLmT/00kndjjt6xghlnrcDZ1bj7z9ITsYtPP5B6NhmBDhWK5TN7BrAs2abbetWuRRN
	 GWMzW53GGD25caH1UoNMiB85RPP+ns+vqBRid7IZd8jInp7hE1iNNCWMXdMF7BEjwxxlu
	 o+OQHQF7bzJph8bWD3/+HVeP/GZxVxonihMSfDXllJp5uE5FvFSikzmJNuUdFR9wiwkf2
	 voTGDMkk88cWYgeinEo6Gb83ToviFHQP9/pabHmUpJ7eR7Rnpexh/V6JIoDiE3QmPZkOF
	 T3gjkB2ScGteOBR+sA0bdue4dndTlCIowXnkP5Xpy5K1yzvCUp8uesKEFaYkuyTC96A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mxzx0l6v;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBF50606A31D
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 23:50:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mxzx0l6v
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0BD381F000DB;
	Thu, 17 Dec 2026 23:50:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797551407;
	bh=SX6OUAggODMqZMq2zMZZwq8JdMeOoZN4zd/+bWziw+k=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mxzx0l6vR4exAXGMWJtN/R/QYn5+mte+0dfdR6v0G5IGiS0KQWtqpwl8Z3tphgOEN
	 9mUsrJVPJzpZo9Ps7rNLqVeKGQx3NGjEkVELWdwn/KLDd8RYn506oJ8NhzDZLstDBZ
	 jaLSsZUDpG4vOrAHN8NHAiAo7NYlOlu+jWntL9WXiNqNq71LkWEtgEphatBYgYz9JW
	 26kIywB1VB9awmmJ5wQTdxD/verpJ5xDvb+sM6iGfwBJxWBlLZSVD3N8NuvtEjQW7g
	 KaeykQkdATv31JVFc6RDxNgYxZ8UNWGX4bn8+Sw0mYZ18XO3EQawnfSEUCie08UB3k
	 SBhm9rg7Sf7EA==
Message-ID: <sashiko-outbox-276419@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v6 15/36] bpf, preload, oomd: add
 bpf_preload_oomd_reactive boot loader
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
In-Reply-To: <be749f9790856461a927bc3188ba5a749de0e5e1.1797549893.git.bgardon@google.com>
References: <cover.1797549893.git.bgardon@google.com>
 <be749f9790856461a927bc3188ba5a749de0e5e1.1797549893.git.bgardon@google.com>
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
Date: Thu, 17 Dec 2026 23:50:05 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] bpf: boot reactive OOM policy allows depth-cap OOM evasion via
  nested cgroups
- [Medium] bpf: BPF_LINK_UPDATE leaves boot pgscan_timer_map uref and
  sampler running
- [Medium] bpf: unconditional 1 Hz memcg tree walk and hrtimer wakeup
  from boot
--

commit 34d514ac97324bc5e94e1c9f140f9cb9a12cf29e
Author: Ben Gardon <bgardon@google.com>

bpf, preload, oomd: add bpf_preload_oomd_reactive boot loader

This commit adds a built-in boot loader (CONFIG_BPF_PRELOAD_OOMD_REACTIVE)
that loads and attaches the precompiled reactive BPF OOMd policy to the root
cgroup during late_initcall_sync and starts its pgscan sampling timer.  It
also enables the option in the BPF selftest config and adds a corresponding
selftest subtest.

> diff --git a/kernel/bpf/preload/bpf_preload_oomd_reactive.c b/kernel/bpf/=
preload/bpf_preload_oomd_reactive.c
> new file mode 100644
> index 0000000000000..cf4bb3b0876ee
> --- /dev/null
> +++ b/kernel/bpf/preload/bpf_preload_oomd_reactive.c

[ ... ]

> +static int __init bpf_preload_oomd_reactive_init(void)
> +{
> +	struct oomd_reactive_bpf *skel;
> +	struct bpf_prog *start_prog;
> +	struct bpf_link *link =3D NULL;
> +	int err;

[ ... ]

> +	/*
> +	 * Keep usercnt >=3D 1 on pgscan_timer so the periodic pgscan sampler's
> +	 * bpf_timer and bpf_wq stay active after the skeleton fds are closed.
> +	 */
> +	pgscan_timer_map =3D bpf_map_get_with_uref(skel->maps.pgscan_timer.map_=
fd);
> +	if (IS_ERR(pgscan_timer_map)) {
> +		err =3D PTR_ERR(pgscan_timer_map);
> +		pgscan_timer_map =3D NULL;
> +		goto out_close;
> +	}

[Severity: Medium]
When userspace replaces the boot policy via BPF_LINK_UPDATE or detaches it
via BPF_LINK_DETACH, what drops this pgscan_timer_map uref?

cgroup_struct_ops_link_update() only puts old_map, leaving
pgscan_timer_map->usercnt >=3D 1.  Because array_map_free_internal_structs()
only cancels bpf_timer and bpf_wq when usercnt reaches zero, the replaced
policy's 1 Hz sampler keeps running and pinning its maps indefinitely.

Even with commit "bpf, preload, oomd: support runtime disable via enabled
parameter", writing 0 to enabled also detaches policy_link, so it cannot st=
op
the orphaned sampler without detaching the replacement policy.

> +
> +	/* bpftool generates it with target_fd =3D=3D 0 (root of cgroup ns) */
> +	err =3D oomd_reactive_bpf__attach(skel);
> +	if (err)
> +		goto out_close;

[Severity: High]
Does attaching oomd_reactive_oom() to the root cgroup at boot let an
unprivileged user in a delegated cgroup2 subtree evade OOM termination by
nesting 31 or more cgroups?

cgroup.max.depth defaults to INT_MAX.  In oomd_select_victim_memcg(), once
the walk reaches depth 31 (OOMD_MAX_DFS_DEPTH - 1) on a cgroup with
memory.oom.group=3D0, is_depth_cap prevents both descending further and
selecting that cgroup as a terminal candidate:

kernel/bpf/preload/oomd/oomd_cgroup_selection.bpf.h:oomd_select_victim_memc=
g() {
	...
		if (!is_oom_group && !is_depth_cap)
			oomd_select_best_child(cur, cur_prio, gen, st, opts,
					       stats, &best);
	...
		if ((is_oom_group ||
		     (!is_depth_cap && !best.has_child &&
		      !(depth =3D=3D 0 && opts->skip_base))) &&
		    cur_prio >=3D opts->min_priority) {
	...
}

The walk then marks the depth-31 cgroup visited and backtracks to root
because oomd_select_best_child() sets best->has_child before checking
visited_map.  From root, it SIGKILLs an unrelated sibling cgroup belonging =
to
another user or service and returns 1, bypassing select_bad_process().

Should a depth-capped subtree be treated as a selectable candidate, or retu=
rn
0 to fall back to the kernel OOM killer?

[ ... ]

> +	start_prog =3D bpf_prog_get_type(skel->progs.start.prog_fd,
> +				       BPF_PROG_TYPE_SYSCALL);
> +	if (IS_ERR(start_prog)) {
> +		err =3D PTR_ERR(start_prog);
> +		goto out_close;
> +	}
> +	err =3D oomd_preload_run_syscall_prog(start_prog);
> +	bpf_prog_put(start_prog);

[Severity: Medium]
Can starting the 1 Hz pgscan sampler unconditionally at boot cause continuo=
us
overhead on large hosts and prevent deep idle on tickless systems?

start_prog arms a non-deferrable CLOCK_MONOTONIC hrtimer
(HRTIMER_MODE_REL_SOFT) whose system_wq callback runs
oomd_pgscan_sample_tree() on root_memcg every second even with no memory
pressure.

Each tick calls bpf_mem_cgroup_flush_stats() (twice the 2-second cadence of
deferrable stats_flush_dwork in mm/memcontrol.c) and walks all populated
cgroups with css refcounts, cgroup local storage allocations, and per-cgroup
spinlocks.

On hosts with thousands of cgroups this adds steady O(N) kworker work and
global rstat_lock contention, while on NO_HZ_IDLE systems the non-deferrable
timer wakes idle CPUs every second.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797549893.gi=
t.bgardon@google.com?part=3D15
