Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797551452;
	b=f9b0hIBx9QDSTLYcy8pLs5SYswS+xfbpXpeJGwyMGMI+hALjCekbfqaRKrz7/n9fD9gf
	 N0ot+R8opxvC+i1krwL9dJc3RSZH1KPeVCeoWx2KtMn0i40MYot64eNNmP8CttqXcCCYl
	 pCEyLxgRNKGXUhPTWr8UzVOHsmqTmXNAxLEPyH05bM+DKeCI23P/6YqDmxhQ+GHriSySj
	 dJwqijcfC9A7e8YIO4tDN6QNsuAWvmaRZlNFh96p1IwW50LuF2hahROn2zeP2hmw5OOO8
	 xNcldS/rcgolEp/1x3/LtmGEXqsjyUZNG/7rgk48phKN/GjTh6xxcR1U9flzjpxKV7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797551452;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=JIq29xf+UxBlaVSUl/zoZFdiKCDk6iYwvODQUTqb25M=;
	b=zeodY7XzKClLo1hHu5D01DpI0ILFw9Yff5zPnN+hioOD4ADg2HO+E9EHElreoZcbrQQf
	 TMnKsH89+2nNeS9T3oSTbMmC/zl9tTh5UrIRxC8Mzl2S1WJbmfWvP/shcSCfAVnsP8Z2P
	 jXJ94QCJHrWh/hGLSDE5LcPdRGOOrHUkhQesazlvcS+z/KmOnd5nLcb1SMHRJOwCWKWUR
	 jhp22Tqck1f8xDZCchSoBjLzSeCUyv+PIEJZNUXPXnqiM7J3BwvB8vwezOqJkUOMb+BKh
	 Gp3d+6kFRTBub6kJwuUMv8vMiOiqI5NwkYcujQnhbyD6vjADgpkj1ItMvtVsntdpzUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A8Qcl+eN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21CD0606A31D
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 23:50:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A8Qcl+eN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1CDE01F000D9;
	Thu, 17 Dec 2026 23:50:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797551451;
	bh=JIq29xf+UxBlaVSUl/zoZFdiKCDk6iYwvODQUTqb25M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=A8Qcl+eNqy1IPjOxzfxpQFqqZuysS4HfK2DAzh4eF8wwzjDrMK/4WnnJ3MhUcucU0
	 8pqn3KEG8/xEZ+j0YB4m2k4uqhm4JTmB6dAO+wuo2FaM75pFYVkLbVyuBglJRoFLd2
	 HwE05NuDM7roeH9WkmDHVDspu5rW9hxO7juISfV4HlDTUOEKT+SmOv8mGifTdS0gjt
	 GAYkJFb/cXnWiHlZ5gYxlBNtxFK6yHCrEHfNutMNtRcdXk9Pdo/xIRngnyP1JxVaro
	 hCmWm70kghnNa0oHrsqOaKBVlhGFVWBdVIuEpawxw5q76riybJg5c8vimYxvHUArqY
	 xx3wBxueXJS5A==
Message-ID: <sashiko-outbox-276420@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v6 20/36] bpf, preload, oomd: add
 proactive_min_priority to reactive policy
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
In-Reply-To: <54901b519da26f9328ab786035ba1864825d3869.1797549893.git.bgardon@google.com>
References: <cover.1797549893.git.bgardon@google.com>
 <54901b519da26f9328ab786035ba1864825d3869.1797549893.git.bgardon@google.com>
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
Date: Thu, 17 Dec 2026 23:50:49 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] bpf: depth >=3D 31 cgroups bypass oomd_select_victim_memcg() and
  proactive OOM
- [Medium] bpf: oomd_reactive_oom() returns 1 on proactive no-kill,
  violating contract
- [Medium] bpf: TOCTOU race on base_populated check in
  oomd_reactive_oom()
- [Medium] bpf: quadratic sibling rescans and DFS exhaustion under
  oom_lock
--

commit ccdcdadc0557cb12e074cdf030f3a9ed76b22ce1
Author: Ben Gardon <bgardon@google.com>

bpf, preload, oomd: add proactive_min_priority to reactive policy

This commit adds a configurable proactive_min_priority map applied when
oc->bpf_declared is set, tracks skipped_min_priority in selection stats
and decisions, and returns 1 on populated proactive OOMs that select no
victim so out_of_memory() does not fall through to select_bad_process().

> diff --git a/kernel/bpf/preload/oomd/oomd_cgroup_selection.bpf.h b/kernel=
/bpf/preload/oomd/oomd_cgroup_selection.bpf.h
> index 0fa14611a1e49..bca365c606c28 100644
> --- a/kernel/bpf/preload/oomd/oomd_cgroup_selection.bpf.h
> +++ b/kernel/bpf/preload/oomd/oomd_cgroup_selection.bpf.h

[ ... ]

> @@ -438,26 +439,30 @@ oomd_select_victim_memcg(struct mem_cgroup *base_me=
mcg,
>  		}
> =20
>  		/* Terminal candidate (oom.group or leaf within depth cap): select if =
eligible. */
> -		if ((is_oom_group ||
> -		     (!is_depth_cap && !best.has_child &&
> -		      !(depth =3D=3D 0 && opts->skip_base))) &&
> -		    cur_prio >=3D opts->min_priority) {
> -			bool has_elig;
> -
> -			bpf_rcu_read_lock();
> -			has_elig =3D oomd_mem_cgroup_has_eligible_task(cur);
> -			bpf_rcu_read_unlock();
> -
> -			if (has_elig) {
> +		if (is_oom_group ||
> +		    (!is_depth_cap && !best.has_child &&
> +		     !(depth =3D=3D 0 && opts->skip_base))) {

[Severity: High]
Can an unprivileged user in a delegated cgroup v2 subtree bypass proactive
OOM enforcement by nesting child cgroups 31 levels deep?

At depth 31 (OOMD_MAX_DFS_DEPTH - 1) with memory.oom.group unset,
is_depth_cap is true and is_oom_group is false, so oomd_select_victim_memcg=
()
skips both child traversal and terminal candidate selection.  Because cgroup
v2 leaves max_depth at INT_MAX by default, workloads placed at depth >=3D 31
become invisible to selection.

With oomd_reactive_oom() now forcing ret =3D 1 on any populated proactive O=
OM
that kills nothing, out_of_memory() no longer falls back to
select_bad_process().  That lets deeply nested unprivileged workloads evade
proactive OOM completely and redirects kills onto sibling cgroups at
shallower depth.  Treating a depth-capped cgroup as a selectable terminal
unit (or not suppressing fallback on depth truncation) would close this
bypass.

> +			if (cur_prio < opts->min_priority) {
>  				if (stats)
> -					stats->scanned_candidates++;
> -				if (out_cgid)
> -					*out_cgid =3D cur_cgid;
> -				chosen =3D cur;
> -				break;
> +					stats->skipped_min_priority++;
> +			} else {

[Severity: Medium]
Can many leaf or memory.oom.group siblings below opts->min_priority cause
quadratic rescans under oom_lock and exhaust OOMD_MAX_DFS_STEPS?

oomd_select_best_child() only filters OOMD_PRIORITY_OMIT, so terminal
children with cprio < opts->min_priority are still evaluated (xattr lookups,
usage, page state, and pgscan spinlock), selected, and descended into before
being rejected here.  Backtracking then rescans all siblings on the parent,
producing O(min(N, 255) * N) sibling evaluations while bpf_out_of_memory()
holds the global oom_lock.

With 256 or more such siblings, the 512-step OOMD_MAX_DFS_STEPS budget is
exhausted before reaching eligible descendants in lower-usage sibling
subtrees.  configured_proactive_min_priority() also leaves values above
OOMD_PRIORITY_MAX (1000) unclamped, so an impossible threshold still runs a
full rstat flush and DFS walk.  Pruning terminal children below
opts->min_priority in oomd_select_best_child() and short-circuiting when
min_priority > OOMD_PRIORITY_MAX would avoid both.

> diff --git a/kernel/bpf/preload/oomd/oomd_reactive.bpf.c b/kernel/bpf/pre=
load/oomd/oomd_reactive.bpf.c
> index 8d95a05284bab..281f16d8ae011 100644
> --- a/kernel/bpf/preload/oomd/oomd_reactive.bpf.c
> +++ b/kernel/bpf/preload/oomd/oomd_reactive.bpf.c

[ ... ]

> @@ -169,19 +196,25 @@ int BPF_PROG(oomd_reactive_oom, struct oom_control =
*oc,
> =20
>  	/* Back off without overwriting decision while a prior target exits */
>  	bpf_rcu_read_lock();
> -	if (oomd_mem_cgroup_has_oom_target(base_memcg)) {
> +	base_cgrp =3D BPF_CORE_READ(base_memcg, css.cgroup);
> +	base_populated =3D base_cgrp && oomd_cgroup_populated(base_cgrp);
> +	if (base_populated && oomd_mem_cgroup_has_oom_target(base_memcg)) {
>  		bpf_rcu_read_unlock();
>  		ret =3D 1;
>  		goto out_put_base;
>  	}
>  	bpf_rcu_read_unlock();
> =20
> +	if (!base_populated)
> +		goto out_record;

[Severity: Medium]
Can a concurrent task migration into base_cgrp race with this base_populated
check and let select_bad_process() kill a protected task?

CPU0                                CPU1
bpf_out_of_memory()
  mutex_lock(&oom_lock)
  out_of_memory() -> bpf_handle_oom()
    oomd_reactive_oom()
      base_populated =3D false
      return 0
                                    cgroup_migrate_execute()
                                      spin_lock_irq(&css_set_lock)
                                      css_set_move_task(...)
  select_bad_process(oc)            <-- kills protected task

cgroup_migrate_execute() serializes task attachment with css_set_lock rather
than oom_lock.  If a proactive OOM fires on a transiently empty cgroup with
residual charged memory while a task attaches to base_cgrp or a descendant,
returning 0 here bypasses the proactive fallback guard and lets
select_bad_process() kill a task protected by user.oomd_omit,
user.oomd_avoid, or proactive_min_priority.

[ ... ]

> @@ -191,6 +224,16 @@ int BPF_PROG(oomd_reactive_oom, struct oom_control *=
oc,
>  					   &local.terminate_ret, NULL);
>  		bpf_put_mem_cgroup(chosen);
>  	}
> +	if (!ret && is_proactive) {
> +		/*
> +		 * Never fall through to select_bad_process() on a populated
> +		 * proactive OOM: kernel fallback ignores oomd xattrs and
> +		 * proactive_min_priority.
> +		 */
> +		ret =3D 1;
> +	}

[Severity: Medium]
Does unconditionally setting ret =3D 1 here violate the return contract of
struct bpf_oom_ops and bpf_out_of_memory()?

include/linux/bpf_oom.h documents a positive return from
handle_out_of_memory as indicating that memory was freed/expanded or an
already-exiting victim is in progress, and bpf_out_of_memory() documents
returning 1 only when forward progress was made.  Returning 1 when no task
was terminated makes bpf_out_of_memory() report false forward progress to
callers and breaks out of bpf_handle_oom(), shadowing any later root
post-order bpf_oom_ops handler.

Because this triggers for every !ret && is_proactive case, it also fires
when all tasks are ineligible, when bpf_oom_kill_process() fails on every
task, or on a global proactive OOM with tasks only in the root cgroup
(skip_base).  Using a dedicated no-fallback mechanism (such as a flag on
bpf_out_of_memory() or a distinct veto return in bpf_handle_oom() that skips
select_bad_process() while returning 0 from out_of_memory()) would preserve
the kfunc contract and handler chaining.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797549893.gi=
t.bgardon@google.com?part=3D20
