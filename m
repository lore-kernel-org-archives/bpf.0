Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797491627;
	b=nwI1GQC+kGZKdQpRZ4cyVKCJ7q7Zp0JXTSfXLrnocHuxfDZlRY3DKlQwj8jqYJ/xI/43
	 XAH03viABT7gkMbu0gyyzs6iFKcIb+rHu7AzLqJJPiN8yqpRavs5oB2VkRdpThuuhZVbb
	 AgPst3upGg6ZePFYcXYRXpGNddGCIcRjM0x0+I4a6aaYvE3k+JPgMHcyon5oMZLSZX9yO
	 OLlE4KjAFcStmmK3sLeNt1fCE8ICREVTCME1JR7tLvi1aC+wX469n9ead432+QRfL5FSn
	 CE3wwvDiGax6Vdp4Q/QAZbujqrmPMe4IRLcPLOJI8/G2uAAntR8ORlNOmDtULEnou2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797491627;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=SqZOY3iH2y19/R3DRG8LWMm32DNohsn9JztCyGiroqE=;
	b=Qbo9xAehcOjIHCyG66UWmqjQlEsDRVyaGqxYxQzBRLiJIuc2979DtSXFLYEt6K87fvWb
	 UWnXLeALe8HGyfiR2/V8qdNO6mu+tkiva2GqtRdt2UlT2vTjzKFvKTIr0O+LLPTrELi+B
	 Dkn4rf7Obyn+g9tNzSpjYYsuMxPunjToLtWz0synF/WIit5eNCIDYGSYDmAIkiASqR9pP
	 JomWAFMYDkR5lk8ApOcHkp/jkGp0M2e5iIg5N5MR3D55wjlZPbCTDBcay6rPQTL7Id347
	 qSrwEuYog3oX7nKWKoma8JkFbRQQ0NID0KCRf4wvGIWQNB1uDu2UjB9486GouIxcbSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NFEplcV+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BD47606A329
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 07:13:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NFEplcV+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F368C1F01564;
	Thu, 17 Dec 2026 07:13:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797491626;
	bh=SqZOY3iH2y19/R3DRG8LWMm32DNohsn9JztCyGiroqE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NFEplcV+AnmrZNRaHy6/fPjiszrVJ787t4YbXY5CU06zomD79dr25JTEF8xuwE0Bl
	 EC2QA0PJdO9SORilwN+sfpRPxEpJRsiDsSH3BFVUAjBOmjJ83bJPqUHMaQP++NvZwW
	 yEmegoSvBkBQySqPeeLriowfKvbtIrIsDcWIi+XfLolylukZ6/rk59jM92lIHp1Cq3
	 8/kBE2IkxNKqGN1wWg0WvbSwZoSlgucOHNCiEo4l1F6HtnB4GL/vJG3KBEqwLnN7w5
	 pg9OWnf3MWVoh+6yaQ4zAMXTaMyY3IRlzuBkVCkxZXdqiKxXttXsAkWSXKTFn3jK4l
	 l86+4OVczvKBQ==
Message-ID: <sashiko-outbox-274666@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH bpf-next v3 3/6] selftests/bpf: add a cgroupfs
 lock-holder bpf_memcg_ops sample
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
In-Reply-To: <4626fef9b72eba78bccd8bcf091483a4cf3da16e.1797488932.git.zhuhui@kylinos.cn>
References: <cover.1797488932.git.zhuhui@kylinos.cn>
 <4626fef9b72eba78bccd8bcf091483a4cf3da16e.1797488932.git.zhuhui@kylinos.cn>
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
Date: Thu, 17 Dec 2026 07:13:43 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] selftests/bpf: kthread deferral leaks
  memcg_nr_pages_over_high debt
- [Medium] mm: bpf_memcg_high_policy() bypasses policy on dying cgroups
  and subtrees
- [Medium] selftests/bpf: attach-order race in memcg_ops_lockholder
  leaks st->depth
- [Low] selftests/bpf: .bss false sharing between rwsem addresses and
  policy counters
--

commit 328ef3a790f7c57dc7440272f9a0d20068b5c9ab
Author: Shakeel Butt <shakeel.butt@linux.dev>

selftests/bpf: add a cgroupfs lock-holder bpf_memcg_ops sample

This commit adds a sample bpf_memcg_ops program that tracks per-task
holds on cgroupfs kernfs_rwsem and kernfs_supers_rwsem and defers inline
memory.high enforcement while either lock is held.

> diff --git a/tools/testing/selftests/bpf/progs/memcg_ops_lockholder.c b/t=
ools/testing/selftests/bpf/progs/memcg_ops_lockholder.c
> new file mode 100644
> index 0000000000000..09a74f21f3da0
> --- /dev/null
> +++ b/tools/testing/selftests/bpf/progs/memcg_ops_lockholder.c
> @@ -0,0 +1,222 @@

[ ... ]

> +/* Set by resolve_locks() below, before any of the hooks are attached. */
> +__u64 kernfs_rwsem_addr;
> +__u64 kernfs_supers_rwsem_addr;
> +
> +struct lock_state {
> +	__s32 depth;
> +};
> +
> +struct {
> +	__uint(type, BPF_MAP_TYPE_TASK_STORAGE);
> +	__uint(map_flags, BPF_F_NO_PREALLOC);
> +	__type(key, int);
> +	__type(value, struct lock_state);
> +} lock_state SEC(".maps");
> +
> +/* Charges from a task holding one of the locks: each is a stall avoided=
. */
> +__u64 deferrals;
> +/* Charges from everyone else, where we said nothing. */
> +__u64 passthroughs;

[Severity: Low]
Will kernfs_rwsem_addr and kernfs_supers_rwsem_addr share a cacheline
with deferrals and passthroughs in .bss?

All six global __u64 variables total 48 bytes in the same .bss array
map.  Every system-wide rw_semaphore down_*() and up_*() call reads
kernfs_rwsem_addr and kernfs_supers_rwsem_addr, while every
kernfs_high_policy() call dirties that same cacheline with
__sync_fetch_and_add() on passthroughs or deferrals.  Putting the
counters in per-CPU storage (or separating the read-mostly lock
addresses onto their own cacheline) would avoid cross-CPU cacheline
bouncing on rw_semaphore fast paths.

[ ... ]

> +SEC("fexit/down_read")
> +int BPF_PROG(down_read_exit, struct rw_semaphore *sem)
> +{
> +	note_acquire(sem);
> +	return 0;
> +}

[ ... ]

> +SEC("fentry/up_read")
> +int BPF_PROG(up_read_enter, struct rw_semaphore *sem)
> +{
> +	note_release(sem);
> +	return 0;
> +}
> +
> +SEC("fentry/up_write")
> +int BPF_PROG(up_write_enter, struct rw_semaphore *sem)
> +{
> +	note_release(sem);
> +	return 0;
> +}

[Severity: Medium]
Can attaching the acquire hooks before the release hooks permanently
leak st->depth for tasks that acquire and release a kernfs lock during
attachment?

libbpf attaches skeleton programs sequentially in ELF order (and before
struct_ops maps), so several BPF_LINK_CREATE syscalls run between
attaching down_read_exit() and up_read_enter():

CPU0 (loader)                     CPU1 (task)
attach fexit/down_read
                                  down_read(&kernfs_rwsem)
                                    note_acquire() -> st->depth =3D 1
                                  up_read(&kernfs_rwsem)
                                    (not attached yet)  <-- depth leaked
attach fentry/up_read

Unlike an unpaired release (which clamps to 0), an unpaired acquire
leaves st->depth >=3D 1 for the rest of the task's lifetime.
kernfs_high_policy() then permanently defers inline enforcement for that
task, and when the task later returns to userspace via
resume_user_mode_work() -> __mem_cgroup_handle_over_high(),
over_high_enter() sees st->depth > 0 and increments violations.

Similarly, because over_high_enter() is attached before
kernfs_lockholder is active, any lock holder hitting inline enforcement
during that attach window also increments violations.  Attaching
fentry/up_* before fexit/down_* and attaching kernfs_lockholder before
over_high_enter() (detaching in reverse order) would close both windows.

> +/* If a holder gets here, the policy did not work. */
> +SEC("fentry/__mem_cgroup_handle_over_high")
> +int BPF_PROG(over_high_enter)
> +{
> +	struct lock_state *st;
> +
> +	st =3D bpf_task_storage_get(&lock_state, bpf_get_current_task_btf(), NU=
LL, 0);
> +	if (st && st->depth > 0)
> +		__sync_fetch_and_add(&violations, 1);
> +	return 0;
> +}

[Severity: Medium]
Can over_high_enter() record violations when a lock holder charges a
dying cgroup or a cgroup outside the attached subtree?

During cgroup_rmdir() -> cgroup_destroy_locked(), CGROUP_LIFETIME_OFFLINE
kills cgrp->bpf.refcnt synchronously before mem_cgroup_css_offline()
reparents pending charges.  In mm/bpf_memcontrol.c,
bpf_memcg_high_policy() checks the leaf cgroup and bails out without
walking to a live ancestor:

mm/bpf_memcontrol.c:bpf_memcg_high_policy() {
	...
	if (!cgroup_bpf_tryget_live(cgrp))
		goto out;
	...
}

Charges targeting that offlining memcg (for instance from
inotify_handle_inode_event() under kernfs_supers_rwsem during
mkdir+rmdir churn) skip even a root-attached policy, fall through to
inline __mem_cgroup_handle_over_high() in try_charge_memcg(), stall the
lock holder, and increment violations.

Separately, if kernfs_lockholder is attached to a non-root cgroup, the
global down_*/up_* and over_high_enter() hooks still track tasks outside
that subtree, which bypass kernfs_high_policy() and increment
violations.

> +/* BPF_PROG() uses "ctx" for the raw argument array, hence "mctx" here. =
*/
> +SEC("struct_ops")
> +__u32 BPF_PROG(kernfs_high_policy, const struct bpf_memcg_ctx *mctx)
> +{
> +	struct lock_state *st;
> +
> +	/*
> +	 * mctx->task is the charging task.  No F_CREATE, so this is just an
> +	 * RCU read, and the counters are atomics on .bss.  Both are fine here.
> +	 */
> +	st =3D bpf_task_storage_get(&lock_state, mctx->task, NULL, 0);
> +	if (!st || st->depth <=3D 0) {
> +		__sync_fetch_and_add(&passthroughs, 1);
> +		return BPF_MEMCG_HIGH_NO_OPINION;
> +	}
> +
> +	__sync_fetch_and_add(&deferrals, 1);
> +
> +	/* The kernel ORs this with what the other policies return. */
> +	return BPF_MEMCG_HIGH_DEFER_INLINE;
> +}

[Severity: Medium]
Does returning BPF_MEMCG_HIGH_DEFER_INLINE for a kernel thread leak
current->memcg_nr_pages_over_high debt and misattribute it to later work
items?

kernfs_notify_workfn() runs on a system_wq kworker while holding
kernfs_supers_rwsem, and inotify_handle_inode_event() charges
GFP_KERNEL_ACCOUNT allocations to group->memcg via set_active_memcg().
When try_charge_memcg() defers inline enforcement, it leaves the debt in
current->memcg_nr_pages_over_high and sets TIF_NOTIFY_RESUME.

The only non-inline drain is resume_user_mode_work() ->
mem_cgroup_handle_over_high(GFP_KERNEL), which never runs for kernel
threads, and the workqueue core does not clear memcg_nr_pages_over_high
between work items.  When that kworker later runs an unrelated work item
that calls set_active_memcg(other_memcg) without holding a kernfs lock,
__mem_cgroup_handle_over_high() resolves NULL current->mm to
active_memcg() and bills the accumulated reclaim and throttling penalty
to other_memcg; otherwise the debt is never paid.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797488932.gi=
t.zhuhui@kylinos.cn?part=3D3
