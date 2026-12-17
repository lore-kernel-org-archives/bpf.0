Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797551475;
	b=BAss7xrMZ8Atdu2H1FG6DhipLmmBSHgtVaQTRlJTGJxAUi+7FrjZNsqXJy/FEOboqYqX
	 XUjyinwOevEp0BJJTzBZa846MrBUeRxxKGcKJ8NVy3kMUep+QEvsDuY8I11deV3yJhtmE
	 c43mXd2kntTEe1C2B5VhfirrMxqM/23teXC71y5dFla2RfVAd9Im1rjw2L8N2hqIp5Xow
	 petlMZLudUIm7Z4VayNK0XkP17tlPVP3DZX32TnPGHfog3r47iafQm5m1pW8MsgZn9TzY
	 tMhBYHhtDCuzv/JY6OVIBgF7p8rOke+3FpgY6JAQyOnU5vn55vkV4bCegLTpAzkzTQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797551475;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=UqZeuQvZiJP+/Zutlqu4651Q5W9oRTKgqETPgb7KCLY=;
	b=nCsPDsaYxcNQzf+PuabBZhdyCwbMkeLIQtqfF0VTBS/3OcfKvVUWEBdaBOJjb/ViE3cY
	 budHlBu7BYdEYkr8MEzL7oPOdii3j7YKkXTJ7PZ7sWh7hAZyUxa96I/fRXEGgu4IUM8wk
	 7YtcA10+mzT92VQW8RG1S4Rh1XP/rjumylDrE1R8T7Yt8O+QQSpjLsuQhXGDoNf95ghiS
	 QnppO5RQrVXvNHdj4WdskEnMZnRjreyljogZlZckxpWfsbmYdF/TdNoJC78UvZghk3LRe
	 A5UMBfpbAxobhsbaoF9T7AVuhZ5VBxM2+PaJ/pavM6xW5cCAltburGZv9ajhhnbJa+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oRPd9tnL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B83C606A32D
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 23:51:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oRPd9tnL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BF7F31F00AE7;
	Thu, 17 Dec 2026 23:51:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797551474;
	bh=UqZeuQvZiJP+/Zutlqu4651Q5W9oRTKgqETPgb7KCLY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=oRPd9tnLySRFLcpI5kwGaui55OnsAZYpx0cBup1Oz35mpxDG5ePmv0chU5I4wT6hF
	 d+x74PgBVItu3bBAZbtwVL/4VeyJbVvLhesNrfNLyq/sU0NDYFIJ7Hr35qjEMmRv+2
	 bx9OYh5xy2okHttSyrbGHDc+UF4SEnkhWDxEYPHFb//Q64E9n9iDh7nbpyBJiPC5ss
	 VkIjylfqLQbkpUbVJQtWn3gKLFFncK1mFHqQBI0t+AjLWFF//LKW+SngPr9X728smE
	 CcHXt2rGA/qzqX01mNRfmUlphD4tfh/GLfdjR5vX/OZxf15ibFuJsnXCym/B7eZKWM
	 eZQo0XGpN4Tnw==
Message-ID: <sashiko-outbox-276421@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v6 12/36] bpf, preload, oomd: add pgscan delta
 ranking to reactive policy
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
In-Reply-To: <0bc69f7dd2af29fdb04ad980506362449b2f5f25.1797549893.git.bgardon@google.com>
References: <cover.1797549893.git.bgardon@google.com>
 <0bc69f7dd2af29fdb04ad980506362449b2f5f25.1797549893.git.bgardon@google.com>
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
Date: Thu, 17 Dec 2026 23:51:12 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] bpf: race between stop(), start(), and in-flight
  pgscan_wq_cb()
- [Medium] bpf: unbounded 1Hz RCU CSS walk and storage alloc in
  oomd_pgscan_sample_tree()
- [Medium] bpf: non-deferrable 1Hz timer and root rstat flush in
  pgscan_wq_cb()
--

commit 0cb11ac8c0d48019345bb47fb39029b21fbe0939
Author: Ben Gardon <bgardon@google.com>

bpf, preload, oomd: add pgscan delta ranking to reactive policy

This patch adds periodic 1-second pgscan delta tracking via a bpf_timer and
sleepable bpf_wq in oomd_pgscan.bpf.h and oomd_reactive.bpf.c, and ranks
cgroup candidates by recent pgscan delta ahead of memory.current.

> diff --git a/kernel/bpf/preload/oomd/oomd_pgscan.bpf.h b/kernel/bpf/prelo=
ad/oomd/oomd_pgscan.bpf.h
> new file mode 100644
> index 0000000000000..172c7f5cbf9be
> --- /dev/null
> +++ b/kernel/bpf/preload/oomd/oomd_pgscan.bpf.h

[ ... ]

> +static __always_inline void oomd_pgscan_sample(void *state_map,
> +					       struct cgroup *cgrp,
> +					       __u64 pgscan, __u64 now_ns,
> +					       __u64 max_age_ns)
> +{
> +	struct oomd_pgscan_entry *cur;
> +
> +	if (!cgrp)
> +		return;
> +	cur =3D bpf_cgrp_storage_get(state_map, cgrp, NULL,
> +				   BPF_LOCAL_STORAGE_GET_F_CREATE);
> +	if (!cur)
> +		return;
> +
> +	bpf_spin_lock(&cur->lock);

[ ... ]

> +static __always_inline void
> +oomd_pgscan_sample_tree(void *state_map, struct mem_cgroup *base_memcg,
> +			__u64 max_age_ns)
> +{
> +	struct cgroup_subsys_state *pos;
> +	__u64 now_ns;
> +
> +	bpf_mem_cgroup_flush_stats(base_memcg);
> +	now_ns =3D bpf_ktime_get_ns();
> +
> +	bpf_rcu_read_lock();
> +	bpf_for_each(css, pos, &base_memcg->css, BPF_CGROUP_ITER_DESCENDANTS_PR=
E) {
> +		struct mem_cgroup *memcg;
> +		struct cgroup *cgrp;
> +
> +		if (!(BPF_CORE_READ(pos, flags) & CSS_ONLINE))
> +			continue;
> +		if (!(BPF_CORE_READ(pos, nr_populated_csets) +
> +		      BPF_CORE_READ(pos, nr_populated_children)))
> +			continue;
> +		cgrp =3D pos->cgroup;
> +		if (!cgrp)
> +			continue;
> +		memcg =3D bpf_get_mem_cgroup(pos);
> +		if (!memcg)
> +			continue;
> +		oomd_pgscan_sample(state_map, cgrp, oomd_memcg_pgscan(memcg),
> +				   now_ns, max_age_ns);
> +		bpf_put_mem_cgroup(memcg);
> +	}
> +	bpf_rcu_read_unlock();
> +}

[Severity: Medium]
Can oomd_pgscan_sample_tree() cause scheduling latency spikes and unnecessa=
ry
slab growth on hosts with large cgroup hierarchies?

bpf_wq_work() runs pgscan_wq_cb() under migrate_disable() and
rcu_read_lock_trace(), and oomd_pgscan_sample_tree() holds bpf_rcu_read_loc=
k()
across an unbroken BPF_CGROUP_ITER_DESCENDANTS_PRE walk of the entire root
memcg tree every second.  Offline dying memcgs stay linked on parent->child=
ren
until css_release_work_fn() drops their last reference, so the loop travers=
es
every online and dying memcg without yielding, disabling preemption on
!CONFIG_PREEMPT_RCU kernels and delaying RCU grace periods.

For every online populated cgroup=E2=80=94even idle ones with pgscan =3D=3D=
 0 or when root
pgscan has not changed=E2=80=94oomd_pgscan_sample() permanently allocates
BPF_MAP_TYPE_CGRP_STORAGE via BPF_LOCAL_STORAGE_GET_F_CREATE and acquires t=
he
IRQ-disabling bpf_spin_lock().  Skipping the walk when root pgscan is uncha=
nged
and avoiding storage allocation for zero-pgscan cgroups would prevent both =
the
extra walks and the slab bloat.

> diff --git a/kernel/bpf/preload/oomd/oomd_reactive.bpf.c b/kernel/bpf/pre=
load/oomd/oomd_reactive.bpf.c
> index 80f14f0d41ce5..1e218eb2b339d 100644
> --- a/kernel/bpf/preload/oomd/oomd_reactive.bpf.c
> +++ b/kernel/bpf/preload/oomd/oomd_reactive.bpf.c

[ ... ]

> +static int pgscan_wq_cb(void *map, int *key, void *value)
> +{
> +	struct pgscan_timer_elem *elem =3D value;
> +	struct mem_cgroup *root_memcg;
> +
> +	if (!sampler_running)
> +		return 0;
> +
> +	root_memcg =3D bpf_get_root_mem_cgroup();
> +	if (root_memcg) {
> +		oomd_pgscan_sample_tree(&oomd_pgscan_state, root_memcg,
> +					OOMD_PGSCAN_MAX_AGE_NS);
> +		bpf_put_mem_cgroup(root_memcg);
> +		__sync_fetch_and_add(&pgscan_samples, 1);
> +	}
> +
> +	if (sampler_running)
> +		bpf_timer_start(&elem->timer, OOMD_PGSCAN_INTERVAL_NS, 0);
> +	return 0;
> +}

[Severity: Medium]
Does re-arming elem->timer every second prevent idle CPUs from staying in d=
eep
C-states and increase contention on memory_cgrp_subsys.rstat_ss_lock?

bpf_timer_start() arms a non-deferrable HRTIMER_MODE_REL_SOFT timer, so
pgscan_timer_cb() and pgscan_wq_cb() wake a CPU every second indefinitely e=
ven
on completely idle or NO_HZ systems.

Each tick also calls bpf_mem_cgroup_flush_stats(root_memcg), which runs
css_rstat_flush() across for_each_possible_cpu() under spin_lock_irq() on t=
he
global memory_cgrp_subsys.rstat_ss_lock whenever pending updates exceed the
batch threshold.  Because the kernel's flush_memcg_stats_dwork() intentiona=
lly
uses a 2-second deferrable timer and still flushes unconditionally with
force =3D true, this doubles periodic full-tree rstat flushing against recl=
aim,
kswapd, and memory.stat readers on large systems.

[ ... ]

> +/* Start asynchronous 1-second pgscan sampling with an immediate baselin=
e. */
> +SEC("syscall")
> +int start(void *ctx)
> +{
> +	struct pgscan_timer_elem *elem;
> +	__u32 key =3D 0;
> +	int err;
> +
> +	elem =3D bpf_map_lookup_elem(&pgscan_timer, &key);
> +	if (!elem)
> +		return -EINVAL;
> +
> +	err =3D bpf_timer_init(&elem->timer, &pgscan_timer, CLOCK_MONOTONIC);
> +	if (err && err !=3D -EBUSY)
> +		return err;
> +	err =3D bpf_timer_set_callback(&elem->timer, pgscan_timer_cb);
> +	if (err)
> +		return err;
> +
> +	err =3D bpf_wq_init(&elem->wq, &pgscan_timer, 0);
> +	if (err && err !=3D -EBUSY)
> +		return err;
> +	err =3D bpf_wq_set_callback(&elem->wq, pgscan_wq_cb, 0);
> +	if (err)
> +		return err;
> +
> +	sampler_running =3D 1;
> +	return bpf_timer_start(&elem->timer, 0, 0);
> +}
> +
> +/* Stop asynchronous pgscan sampling. */
> +SEC("syscall")
> +int stop(void *ctx)
> +{
> +	struct pgscan_timer_elem *elem;
> +	__u32 key =3D 0;
> +
> +	sampler_running =3D 0;
> +	elem =3D bpf_map_lookup_elem(&pgscan_timer, &key);
> +	if (!elem)
> +		return 0;
> +	bpf_timer_cancel(&elem->timer);
> +	return 0;
> +}

[Severity: Medium]
Can an in-flight pgscan_wq_cb() race with stop() and start() to clobber the
timer or keep sampling after stop() returns?

stop() clears sampler_running and cancels elem->timer, but does not quiesce=
 or
fence an already-queued or running pgscan_wq_cb().  In addition,
pgscan_wq_cb() increments pgscan_samples before checking sampler_running to
re-arm elem->timer, which test_oomd_reactive.c hits directly when pausing a=
nd
resuming around memory_holder_trigger_pgscan():

kworker (pgscan_wq_cb)            syscall (test_oomd_reactive)
----------------------            ----------------------------
__sync_fetch_and_add(
    &pgscan_samples, 1)
                                  wait_pgscan_samples() sees >=3D 1
                                  stop()
                                    sampler_running =3D 0
                                    bpf_timer_cancel(&elem->timer)
                                  memory_holder_trigger_pgscan()
                                  start()
                                    sampler_running =3D 1
                                    bpf_timer_start(..., 0, 0)
if (sampler_running)
  bpf_timer_start(..., 1s, 0)     <-- overwrites 0-ns immediate timer

If stop() runs after pgscan_wq_cb() passes its initial sampler_running chec=
k,
the callback continues updating oomd_pgscan_state and incrementing
pgscan_samples after stop() returns.  Because bpf_timer_start() and
bpf_timer_cancel() are not mutually serialized, pgscan_wq_cb() can also pass
the callback check in bpf_timer_start() before stop() cancels the timer and
leave elem->timer armed past stop().  Finally, start() leaves sampler_runni=
ng
set to 1 if bpf_timer_start() fails (for example, with -EINVAL after a
concurrent stop() cleared the timer callback).

Tracking an atomic generation counter across start()/stop() and checking it
before sampling and re-arming would fence stale pgscan_wq_cb() runs.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797549893.gi=
t.bgardon@google.com?part=3D12
