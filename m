Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797551760;
	b=A8f4kiJdfkkTCyQ9QwAfdaNqLLarN0L8x8AQB23sUfI431FlThBKgklRH5LCOV4y47f5
	 y4oXMlrXQsl4DDVuIWZzGwVnoSdu537C5VzChasRycdErYqHPqPKCXEHtHfJjtoyNJsnV
	 8R+EulFfEO3y6vkdCeLQpgpHc1w1Y8l3bwOy9U/R2EE1VR0GBg56cMPTRGqU/+ky5ZLAm
	 23clj/IxqZAO9+Jvzw7e27eapQ6oV8bGcllotE/Bjhv0S9amE/ElSainottgL8C6LIogn
	 XgqWagpeZt0/u3jClt1WiKhusMq8Fs4apUJNk+ChX1onGbMIKxgVktgdnORHjjC7eZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797551760;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=m12SBFWOSmIlp58rfh/PkBlDZL9zDhRQof02kSPGvvA=;
	b=XjYXerjoiXnQMDhLS061PPQTxm5Mr1FYdRXI66q3oLLWkxXSXxm7OTvJY/xmcnRVV4ej
	 Lv5vkHIcHdG17GBXQNG6kbZS8scMWtGNMkqbaQhCOM8Q+ICL/JkdOKc+4Y5HsO1VKXC5o
	 hR0V/o4Cqbo5QfkYNIJ9BE2yfUwFvvRBSi5/1W5UOLHTaq1qVmWbFKTkhBzrs/5/15jli
	 TmKoWqNeb6nnEYC15HLwgLj914Xpl4fc8BVjPxSG/Ub2mTJZlawKsp26xtuHJDI//786S
	 v8Y0cbYlXru5JIhU5D8RFvMalEfiipgWSdd6ZJqpL/lr1UVG4rupZaY9VsCvGzYiprQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aRS7ykAy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E90F606A31D
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 23:55:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aRS7ykAy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4F3371F000D9;
	Thu, 17 Dec 2026 23:55:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797551759;
	bh=m12SBFWOSmIlp58rfh/PkBlDZL9zDhRQof02kSPGvvA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=aRS7ykAyKP6/2qLYfhp4pY5dvpnL7+TPtm6b+AMNfciLnuq3ikDOsksaPCpyI2PgU
	 VWmwBiEVTdPbq5+JXWFRtBmixTGLD8cqBkVMMhK989CJfooZZ8rPXIjwUhEeS1McgP
	 dZ/CSHjLga91nx8XOsIH43kKVS1u8opFXcXOiZxXWssl7fGGQVVNWy7Ge9lGJPP0M9
	 FTa9C+y0WzdBbqP4HZRn2LuHH6dSYrSXYqgelWWjB4S28z7pZ9e2YVYMvHDy9Krhms
	 VTNuIQljuI12XLOwvaUQrRa3JWi2nIoojdV0OqiJz9uEa8CGjFgZZoMOdv55P9x4FX
	 PGYthWlfrF/pw==
Message-ID: <sashiko-outbox-276430@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v6 10/36] bpf, preload, oomd: add reactive
 policy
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
In-Reply-To: <823033597b20cd1ac4a37ab3df0941966d06de3b.1797549893.git.bgardon@google.com>
References: <cover.1797549893.git.bgardon@google.com>
 <823033597b20cd1ac4a37ab3df0941966d06de3b.1797549893.git.bgardon@google.com>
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
Date: Thu, 17 Dec 2026 23:55:57 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] bpf: oomd_select_victim_memcg() skips subtrees at depth cap
  OOMD_MAX_DFS_DEPTH
- [Medium] bpf: oomd_reactive iterates every thread instead of processes
  under locks
- [Medium] bpf: oomd_terminate_memcg() repeats dump_header() per task
  under oom_lock
- [Medium] bpf: oomd_reactive_oom() misses mm_match_cgroup check and
  skips retry
- [Medium] bpf: full-tree css_task_iter under RCU in
  oomd_mem_cgroup_has_oom_target()
- [Medium] bpf: quadratic rescan and uncached omits in
  oomd_select_best_child()
--

commit 75955c754b235f40ad34c3b21a274c3a4131232f
Author: Ben Gardon <bgardon@google.com>

bpf, preload, oomd: add reactive policy

This commit adds a standalone BPF OOMd reactive policy in
kernel/bpf/preload/oomd/ that selects cgroups to terminate on kernel-declar=
ed
OOMs using root-owned user.oomd_omit and user.oomd_avoid xattrs, greedy
top-down DFS with backtracking, and whole-cgroup termination via
bpf_oom_kill_process().

> diff --git a/kernel/bpf/preload/oomd/oomd_cgroup_selection.bpf.h b/kernel=
/bpf/preload/oomd/oomd_cgroup_selection.bpf.h
> new file mode 100644
> index 0000000000000..b6f361b88940b
> --- /dev/null
> +++ b/kernel/bpf/preload/oomd/oomd_cgroup_selection.bpf.h
> @@ -0,0 +1,541 @@

[ ... ]

> +static __always_inline bool
> +oomd_memcg_has_local_eligible_task(struct mem_cgroup *m)
> +{
> +	struct task_struct *task;
> +
> +	bpf_for_each(css_task, task, &m->css, 0) {
> +		if (oomd_task_eligible(task))
> +			return true;
> +	}
> +	return false;
> +}

[Severity: Medium]
Should this css_task loop and the one in oomd_terminate_memcg() iterate
processes with CSS_TASK_ITER_PROCS instead of passing 0?

With flags set to 0, css_task_iter_next() yields every individual thread,
acquiring global css_set_lock and taking a task refcount per thread while
holding oom_lock (and bpf_rcu_read_lock() here).  On cgroups with heavily
multi-threaded processes, such as protected oom_score_adj=3D-1000 daemons or
victims already marked with signal->oom_mm, this amplifies css_set_lock
contention and RCU hold times.

Switching to CSS_TASK_ITER_PROCS would match oomd_mem_cgroup_has_oom_target=
()
and mem_cgroup_scan_tasks(), provided zombie thread-group leaders with a NU=
LL
task->mm are still handled.

[ ... ]

> +		if (!(BPF_CORE_READ(pos, flags) & CSS_ONLINE))
> +			continue;
> +		child =3D bpf_get_mem_cgroup(pos);
> +		if (!child)
> +			continue;
> +		best->has_child =3D true;
> +
> +		ccgrp =3D pos->cgroup;
> +		ccgid =3D oomd_cgroup_id(ccgrp);
> +		if (!ccgid) {
> +			bpf_put_mem_cgroup(child);
> +			continue;
> +		}
> +
> +		seen =3D bpf_map_lookup_elem(opts->visited_map, &ccgid);
> +		if (seen && *seen =3D=3D gen) {
> +			bpf_put_mem_cgroup(child);
> +			continue;
> +		}
> +
> +		if (!ccgrp || !oomd_cgroup_populated(ccgrp)) {
> +			bpf_put_mem_cgroup(child);
> +			continue;
> +		}
> +
> +		oomd_cgroup_xattr_policy(ccgrp, st->xattr_buf,
> +					 sizeof(st->xattr_buf), &cprio);
> +		if (cprio <=3D OOMD_POLICY_OMIT) {
> +			if (stats)
> +				stats->skipped_omit++;
> +			bpf_put_mem_cgroup(child);
> +			continue;
> +		}

[Severity: Medium]
Can backtracking in oomd_select_victim_memcg() cause quadratic sibling
rescanning and double-counted skipped_omit stats here?

Each backtrack re-runs oomd_select_best_child() over all online children of
cur under bpf_rcu_read_lock() and oom_lock, up to OOMD_MAX_DFS_STEPS times.
Because bpf_get_mem_cgroup() and bpf_put_mem_cgroup() run before checking
opts->visited_map or oomd_cgroup_populated(), every already-visited or empty
sibling incurs refcount traffic on each pass.

In addition, children with user.oomd_omit=3D1 are never recorded in
opts->visited_map, so every backtrack repeats the kernfs ownership and xattr
lookups for omitted siblings and increments stats->skipped_omit again.
Recording omitted children in visited_map and checking visited/populated
status before acquiring a memcg reference would avoid both issues.

[ ... ]

> +		is_oom_group =3D !(depth =3D=3D 0 && opts->skip_base) &&
> +			       BPF_CORE_READ(cur, oom_group);
> +		is_depth_cap =3D depth + 1 >=3D OOMD_MAX_DFS_DEPTH;
> +
> +		/* If oom.group is not set and the depth cap not reached, traverse dow=
n a level. */
> +		if (!is_oom_group && !is_depth_cap)
> +			oomd_select_best_child(cur, cur_prio, gen, st, opts,
> +					       stats, &best);
> +
> +		/* Descend into the highest-ranked unvisited child. */
> +		if (best.found) {
> +			bpf_put_mem_cgroup(cur);
> +			if (depth + 1 < OOMD_MAX_DFS_DEPTH) {
> +				depth++;
> +				st->stack_cgids[depth & (OOMD_MAX_DFS_DEPTH - 1)] =3D best.cgid;
> +				st->stack_prios[depth & (OOMD_MAX_DFS_DEPTH - 1)] =3D best.prio;
> +			} else {
> +				bpf_map_update_elem(opts->visited_map,
> +						    &best.cgid, &gen, BPF_ANY);
> +			}
> +			continue;
> +		}
> +
> +		/* Terminal candidate (oom.group or leaf within depth cap): select if =
eligible. */
> +		if (is_oom_group ||
> +		    (!is_depth_cap && !best.has_child &&
> +		     !(depth =3D=3D 0 && opts->skip_base))) {

[Severity: High]
Does hitting OOMD_MAX_DFS_DEPTH silently skip the cgroup at depth 31 and its
entire subtree?

When depth reaches OOMD_MAX_DFS_DEPTH - 1 and memory.oom.group is 0,
is_depth_cap is true, so oomd_select_best_child() is skipped and the termin=
al
candidate check rejects cur because !is_depth_cap is false.  The DFS then
marks cur visited and backtracks out to sibling subtrees.

Since cgroup v2 defaults cgrp->max_depth to INT_MAX, an unprivileged user in
a delegated subtree can nest 31+ cgroups to make their workload immune to
oomd_reactive and redirect OOM kills onto other users' or system services'
cgroups (including user.oomd_avoid=3D1 cgroups).  Treating a depth-capped
cgroup as a terminal candidate (or falling back to the in-kernel OOM killer)
would close this bypass.

[ ... ]

> +			t =3D bpf_task_acquire(task);
> +			if (!t)
> +				continue;
> +			err =3D bpf_oom_kill_process(oc, t, msg);

[Severity: Medium]
Can calling bpf_oom_kill_process() once per task repeat dump_header() and
full process-list scans under oom_lock?

When the chosen leaf cgroup has default memory.oom.group=3D0 and multiple
processes, mem_cgroup_get_oom_group() returns NULL so each process re-enters
oom_kill_process().  With oom_rs using DEFAULT_RATELIMIT_BURST (10) and
sysctl_oom_dump_tasks enabled by default, a single reactive OOM event can
trigger up to 10 consecutive dump_header()/dump_tasks() dumps and an
O(P * N) series of for_each_process() scans in __oom_kill_process(), stalli=
ng
oom_lock and delaying OOM recovery on hosts with many processes.

> diff --git a/kernel/bpf/preload/oomd/oomd_reactive.bpf.c b/kernel/bpf/pre=
load/oomd/oomd_reactive.bpf.c
> new file mode 100644
> index 0000000000000..80f14f0d41ce5
> --- /dev/null
> +++ b/kernel/bpf/preload/oomd/oomd_reactive.bpf.c
> @@ -0,0 +1,99 @@

[ ... ]

> +	if (base_memcg)
> +		base_memcg =3D bpf_get_mem_cgroup(&base_memcg->css);
> +	else
> +		base_memcg =3D bpf_get_root_mem_cgroup();
> +
> +	if (!base_memcg)
> +		return 0;
> +
> +	/* Back off without overwriting decision while a prior target exits */
> +	bpf_rcu_read_lock();
> +	if (oomd_mem_cgroup_has_oom_target(base_memcg)) {
> +		bpf_rcu_read_unlock();
> +		ret =3D 1;
> +		goto out_put_base;
> +	}
> +	bpf_rcu_read_unlock();

[Severity: Medium]
Can oomd_mem_cgroup_has_oom_target() cause global css_set_lock contention a=
nd
RCU stalls on global OOMs?

On a global OOM, base_memcg is root_mem_cgroup and no prior OOM target exis=
ts
yet, so oomd_mem_cgroup_has_oom_target() walks every populated cgroup and
opens a css_task iterator for each under a single unbroken
bpf_rcu_read_lock() without cond_resched().  Every iterator start, next, and
end acquires global spin_lock_irqsave(&css_set_lock), stalling fork, exit,
and cgroup migrations across all CPUs while holding oom_lock.

By comparison, mem_cgroup_scan_tasks() forbids root_mem_cgroup and calls
cond_resched() outside RCU; for global OOMs, bpf_iter_task_new() with
BPF_TASK_ITER_ALL_PROCS could scan processes locklessly under RCU without
touching css_set_lock.

> +	chosen =3D oomd_select_victim_memcg(base_memcg, &select_state, &opts,
> +					  &local.target_cgid, &sel_stats);
> +	local.scanned_candidates =3D sel_stats.scanned_candidates;
> +	local.skipped_omit =3D sel_stats.skipped_omit;
> +	local.skipped_ineligible =3D sel_stats.skipped_ineligible;
> +
> +	if (chosen) {
> +		ret =3D oomd_terminate_memcg(oc, chosen, select_state.walk_ids,
> +					   "bpf oomd reactive policy",
> +					   &local.terminated_pid,
> +					   &local.terminate_ret, NULL);
> +		bpf_put_mem_cgroup(chosen);
> +	}

[Severity: Medium]
If oomd_terminate_memcg() fails to kill any task in chosen, won't returning=
 0
bypass user.oomd_omit and user.oomd_avoid policies?

oomd_task_eligible() mirrors most of bpf_oom_kill_process()'s checks, but on
memcg OOMs it omits mm_match_cgroup(task->mm, oc->memcg), so a cgroup whose
tasks have mm->owner outside oc->memcg (for example via clone(CLONE_VM)
without CLONE_THREAD) is selected as chosen and then rejected with -EINVAL =
by
bpf_oom_kill_process().  A concurrent exit, vfork(), or oom_score_adj change
between selection and termination hits the same path.

Because oomd_reactive_oom() calls oomd_select_victim_memcg() only once and
returns 0 when oomd_terminate_memcg() kills nothing, out_of_memory() falls
back to select_bad_process(), which ignores user.oomd_omit and
user.oomd_avoid and can kill protected cgroups even when other eligible
candidates exist.  Marking chosen visited and retrying selection (and
checking mm_match_cgroup on memcg OOMs) would preserve the policy.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797549893.gi=
t.bgardon@google.com?part=3D10
