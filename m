Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797552143;
	b=WSC1d9Z6iZ3uGylo97DmxhDM7pPeN5nsqibMur+c43JQRBMH0FrHU8GJFo8PJwEa4B7R
	 aCtXp12M9yZuBRCZlXqJvz06ndJARfAvPte0+u4UwKBcOCWkK8qjt2jWubQNVOepONCiG
	 +VVOvTamHoWRqn2RT83lSAUIXQGWfq3u2Pqvk1BgLOYxMe+YGcgVj0EEcCNJON2mqKA1R
	 oRTXTiK4O53L/GGsV8Sm7n6hu6u+SJB8FfDhFPU3EEByHM+sZxZVNpmNr9DnJsTMu1Uvy
	 yIYXDHLlfhPXqMdlywz2PfnAqnXJ0Fa5HJfUCDx0bYkIKNlsGYsK6kdB2sNesx23QkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797552143;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=UqmSZeP2BAGQbQirflEIUFuPZDRgpUrK7Gp9KmLzTAM=;
	b=UK03UwAT2t/WJxbkR9atbnlR4RyfSZtSRqEzmwBwEMEC2MjxQFwAcaGvCra4B4QPa4uv
	 ms/1c+SFaGmnamzUDQxLwBwvNUz9D2L3wMH7LCgWLVQ2OA5b0Qlb6jp93Rj0QR/8m2qzP
	 /L8LgoVy5HzwSGtjBw7AkrzpG03iiw3SZDDJqI50GsGjYgWQKKYiL2jYyQxNLfle17RHv
	 GVYO9yItJq37Y/T6IwBebLC1X56Bhhw4p9ABcYFMraxZLIRbKCK7eid3VxoDNtjL8zyKS
	 s4HxMFDTHUgMd2hQSQEiIj8cwvVYoQ3ByvQyLpxvQ4gI2Sfei7vaej4a0l9JrvCoHtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W7hVXuZV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0D42606A323
	for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 00:02:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W7hVXuZV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 12C7A1F000D9;
	Fri, 18 Dec 2026 00:02:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797552143;
	bh=UqmSZeP2BAGQbQirflEIUFuPZDRgpUrK7Gp9KmLzTAM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=W7hVXuZVjiKxhVn0wb/JqqMDcbnUtbIcyHpRy3RbvlXkAoSr4Zb5uM6PXeR4Zh2d/
	 tDShPq/kNJCh9fVIErMbUHwQP7L/LIlD11njUnZqRz+zaRdmfqEy9wbMCactdCvhLB
	 /vGf7GfXOoXg5YcjaFEmOCOMhUZcpawX17tvVq7/Udqx7uf6rCjTjaFVYyud7pDrdS
	 WrrpEqzC6B0EROKnLbQE9IZOiC6ZwtBVqqM2vUjCdbsAI8Au/FUBOwDLb6bqx2FNa8
	 4MEcsNy+DqIpwfMMEFQQER0euXjhAt26Sfxe7QEWSnQeI4kw+W0bF0LAbRvzXfbpND
	 +9GGtms3RXAjQ==
Message-ID: <sashiko-outbox-276450@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v6 30/36] bpf, preload, oomd: add PSI policy
 source and tests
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
In-Reply-To: <38fabdadfe4637afb93f423086d5655a50575fed.1797549893.git.bgardon@google.com>
References: <cover.1797549893.git.bgardon@google.com>
 <38fabdadfe4637afb93f423086d5655a50575fed.1797549893.git.bgardon@google.com>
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
Date: Fri, 18 Dec 2026 00:02:20 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] bpf: oomd_psi split config maps and psi_oom_wq_cb()
  monitored_cgid TOCTOU
- [Medium] bpf: oomd_psi LRU cooldown_state eviction bypasses
  cooldown_ms and starves wq
- [Medium] bpf: single-slot wq_map in oomd_psi_avgs() drops concurrent
  PSI triggers
--

commit 4afd169135e45eb79c6a35bf843682e3a683230e
Author: Ben Gardon <bgardon@google.com>

bpf, preload, oomd: add PSI policy source and tests

This commit adds a proactive PSI-triggered OOM policy in
kernel/bpf/preload/oomd/oomd_psi.bpf.c that attaches to
tp_btf/psi_avgs_work_tp and schedules a bpf_wq callback to call
bpf_out_of_memory() when a cgroup's 10-second full memory pressure
average reaches pressure_threshold_pct, along with a BPF selftest.

> diff --git a/kernel/bpf/preload/oomd/oomd_psi.bpf.c b/kernel/bpf/preload/=
oomd/oomd_psi.bpf.c
> new file mode 100644
> index 0000000000000..e38548201691c
> --- /dev/null
> +++ b/kernel/bpf/preload/oomd/oomd_psi.bpf.c
> @@ -0,0 +1,290 @@

[ ... ]

> +/*
> + * 10-second full memory pressure threshold in integer percent [1..100]
> + * (0 disables proactive PSI triggering).
> + */
> +struct {
> +	__uint(type, BPF_MAP_TYPE_ARRAY);
> +	__uint(max_entries, 1);
> +	__type(key, __u32);
> +	__type(value, __u64);
> +} pressure_threshold_pct SEC(".maps");
> +
> +/* Optional cgroup ID to scope monitoring (0 monitors all cgroups). */
> +struct {
> +	__uint(type, BPF_MAP_TYPE_ARRAY);
> +	__uint(max_entries, 1);
> +	__type(key, __u32);
> +	__type(value, __u64);
> +} monitored_cgid SEC(".maps");
> +
> +/* Optional per-cgroup cooldown in ms (0 uses OOMD_PSI_DEFAULT_COOLDOWN_=
MS). */
> +struct {
> +	__uint(type, BPF_MAP_TYPE_ARRAY);
> +	__uint(max_entries, 1);
> +	__type(key, __u32);
> +	__type(value, __u64);
> +} cooldown_ms SEC(".maps");

[Severity: Medium]
Can splitting pressure_threshold_pct, monitored_cgid, and cooldown_ms
across separate unlocked array maps cause unintended global or
out-of-scope OOMs during live reconfiguration?

Because monitored_cgid =3D=3D 0 monitors all cgroups including root, updati=
ng
the threshold and scope from userspace requires two separate map updates.
oomd_psi_avgs() reads both maps independently and can observe a torn pair
such as (new_threshold, 0), triggering bpf_out_of_memory(NULL, 0, 0) on
the whole host.

In addition, psi_oom_wq_cb() re-checks configured_threshold_pct() after
workqueue deferral but never re-checks configured_monitored_cgid()
against elem->pending_cgid, so even disarming the threshold around a
scope change can still fire on a stale cgroup:

CPU0 (oomd_psi_avgs / kworker)        CPU1 (userspace)
oomd_psi_avgs()
  elem->pending_cgid =3D cgid_A
  bpf_wq_start(&elem->wq, 0)
                                      pressure_threshold_pct =3D 0
                                      monitored_cgid =3D cgid_B
                                      pressure_threshold_pct =3D T
psi_oom_wq_cb()
  configured_threshold_pct() -> T
  bpf_out_of_memory(memcg_A, 0, 0)    <-- out-of-scope OOM

Since check_map_prog_compatibility() rejects bpf_spin_lock in tracing
programs, bundling these fields into a single struct in a single-entry
BPF_MAP_TYPE_HASH (atomically replaced via RCU) or guarding it with
bpf_res_spin_lock, and re-validating monitored_cgid in psi_oom_wq_cb(),
would avoid both races.

[ ... ]

> +/* Per-pressured-cgroup last trigger timestamp to prevent cross-cgroup s=
tarvation. */
> +struct {
> +	__uint(type, BPF_MAP_TYPE_LRU_HASH);
> +	__uint(max_entries, 4096);
> +	__type(key, __u64);
> +	__type(value, __u64);
> +} cooldown_state SEC(".maps");

[Severity: Medium]
Can LRU eviction from the 4096-entry cooldown_state map bypass
cooldown_ms rate limiting when monitored_cgid is 0?

in_cooldown() treats a missing lookup as not in cooldown, so once a
cgroup's entry is evicted it can trigger proactive OOMs on every 2-second
PSI_FREQ tick instead of respecting cooldown_ms.

Because cgroup_create() allocates a psi_group even for cgroups without
+memory enabled, those cgroups still fire psi_avgs_work_tp, claim the
global wq_map slot in oomd_psi_avgs(), fail oomd_memcg_from_id() in
psi_oom_wq_cb(), and still call arm_cooldown().  Churning more than 4096
cgroups (including delegated child cgroups without +memory) therefore
evicts legitimate cgroups' cooldown timestamps while contending on
wq_map.

Storing per-cgroup cooldown state in BPF_MAP_TYPE_CGRP_STORAGE and
verifying memcg presence before claiming wq_map would prevent
cross-cgroup eviction and workqueue contention from non-memcg cgroups.

[ ... ]

> +	elem =3D bpf_map_lookup_elem(&wq_map, &key);
> +	if (!elem)
> +		return 0;
> +
> +	if (in_cooldown(cgid))
> +		return 0;
> +
> +	if (!__sync_bool_compare_and_swap(&elem->pending, 0, 1))
> +		return 0;
> +
> +	elem->pending_cgid =3D cgid;
> +	elem->pending_is_root =3D is_root;

[Severity: Medium]
Does the single-entry wq_map silently drop concurrent PSI triggers and
starve pressured cgroups when multiple cgroups fire in the same tick?

psi_group_change() schedules avgs_work at 2-second PSI_FREQ intervals
across all ancestors in the same jiffy, and elem->pending remains set
across kworker scheduling delay and the entire synchronous
bpf_out_of_memory() call in psi_oom_wq_cb().  Any other pressured cgroup
whose callback runs during that window fails the compare-and-swap on
elem->pending and must wait at least another 2-second tick.

With N simultaneously pressured cgroups under monitored_cgid =3D=3D 0, at
most one cgroup is serviced per PSI_FREQ tick.  At the default 5000 ms
cooldown, once more than three cgroups are pressured together, earlier
cgroups exit cooldown while their 10-second avg10 is still above
threshold and can repeatedly reclaim the single slot, starving the
remaining cgroups.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797549893.gi=
t.bgardon@google.com?part=3D30
