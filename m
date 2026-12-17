Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797491380;
	b=Ypb0M/73ysAgoLC0hUKhdpkhZ94lkiEhjNJ33fKDMNzx/rfd578fyChHvi4uPBhCewmV
	 pvedsGJLaCw8iEZhYfETqTcv+OBLZn1WWaWcmQ2tDQA85X1gMsq1GPREpFzoSFLkf01n/
	 AIgPDmVIXZnpbr9OsCJk0Fmz75ylQmyHGTm4lA9WgW5v79I60EtE8rqDtO54efqjre2j2
	 waZdw1o/psHUb6BNzdv6A+IFIR2V1Kq6x1WP0Fti3vJY2uNsqy//xBVKb43zs7wAeKFYd
	 FakJO+JOfPcYYcBmcdAJHFvl/UH4ExaXlr1ICZjBnEC2tRoZpxkTmF0pwDalxKl1IfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797491380;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=HcuTaohJ7OrHDZpk/IEgaQ2fYyiI0pX1bb4tHwrATAo=;
	b=k/Wsa/UeXmZhMoj07YZPBG1QJKw/ffvZKLXITSsFNmz+zILZCKGHFaKvzUUwj7jFa5Vn
	 5jAAQK6jVbMlZBZ19Smv4orOJ1D6MO4o4XgVanxiMb0azrYv8r1zP/K5BDgT+H9kkCBQq
	 ESqLOH/Gw4JsBHA2SuvIMOiTzQF8riCJSL4JI0flDn6/zvRHHfJH7l9tkQKVxG/oNl4LF
	 ZBptx3PHint7U7FtoJSqrEBfc5CWwQxTprb2W5A23l+hfEMSugqi3umIvR7FdzTIAKKPu
	 IF7ed8l42CB1JfsXf/Acd3HE3DWahnPb5BU3DgQYbLAiec+IS2uXk9TRW5bT48hLFoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DgaDtwTg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C32E606A31D
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 07:09:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DgaDtwTg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 32B351F00936;
	Thu, 17 Dec 2026 07:09:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797491379;
	bh=HcuTaohJ7OrHDZpk/IEgaQ2fYyiI0pX1bb4tHwrATAo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DgaDtwTgjQv8uvzi1VQQ2C70WPBTIgbNytM2cXstG6WEKEoFPdAr4fGgBe4JLoQOo
	 WiIMZEMMZHjJc7XY5ZDjzfrfsQMiXVm2VO+kuCvhvNnSZVRqDBhOcVcumCRr44v0Rr
	 M+nj5Eu/geT28h3fPVeekyrc6A2V46qcXfXz1LT0VXxJpft9Zwu5/7DUC3JZxefQrf
	 BolI+lbdce9WJNiS10j0jFVdkNj4Dx4aii17cQCG2rj76KsaLnFermmEyT5rXbKBlp
	 GFPkjovK4Lp2IuXCHANXR5kHNJRpYYmuAOpG/U7XdxoqMc2B19LHCUAnCoPKl49T4E
	 80liZcZIcVdGw==
Message-ID: <sashiko-outbox-274661@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH bpf-next v3 4/6] selftests/bpf: add a prog_tests
 runner for memcg_ops_lockholder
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
Cc: "Hui Zhu" <zhuhui@kylinos.cn>
In-Reply-To: <58259e8c149d4128232d73fdced3a1f9899de2d3.1797488932.git.zhuhui@kylinos.cn>
References: <cover.1797488932.git.zhuhui@kylinos.cn>
 <58259e8c149d4128232d73fdced3a1f9899de2d3.1797488932.git.zhuhui@kylinos.cn>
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
Date: Thu, 17 Dec 2026 07:09:36 +0000

Thank you for your contribution! Sashiko AI review found 9 potential
issues to consider:
- [Medium] selftests/bpf: hardcoded 4K page sizing in breach_and_churn()
  fails on 64K
- [Medium] selftests/bpf: unpinned anonymous overage swapped out in
  breach_and_churn()
- [Medium] selftests/bpf: hook attachment order race in
  test_memcg_ops_lockholder()
- [Medium] bpf: parallel test_memcg_ops_lockholder() races with global
  rwsem hooks
- [Low] selftests/bpf: missing inotify skip handling and
  CONFIG_INOTIFY_USER config
- [Low] selftests/bpf: memory.high reset before report_cgroup() and
  signal omitted
- [Low] selftests/bpf: child stderr lost under test_progs stdio hijack
  and _exit()
- [Low] bpf: race on .bss reads before link detach in
  test_memcg_ops_lockholder()
- [Low] bpf: parent stays in over-high cgroup in
  test_memcg_ops_lockholder()
--

commit 91a89e9a20e2b65b238cc320b192c19d02cdd57d
Author: Hui Zhu <zhuhui@kylinos.cn>

selftests/bpf: add a prog_tests runner for memcg_ops_lockholder

This commit adds a BPF prog_tests runner that puts a cgroup over
memory.high, triggers fsnotify charges from the kernfs notify worker while
holding cgroupfs locks, and verifies that the memcg_ops_lockholder policy
defers inline enforcement.

> diff --git a/tools/testing/selftests/bpf/prog_tests/memcg_ops_lockholder.=
c b/tools/testing/selftests/bpf/prog_tests/memcg_ops_lockholder.c
> new file mode 100644
> index 0000000000000..4fdf2294f44c4
> --- /dev/null
> +++ b/tools/testing/selftests/bpf/prog_tests/memcg_ops_lockholder.c

[ ... ]

> +#define MEM_HIGH	"1M"
> +#define OVERAGE_SZ	(8UL << 20)
> +#define RETOUCH_SZ	(2UL << 20)
> +#define NR_WATCHES	64

[Severity: Medium]
Will these hardcoded 4K-based sizes cause the test to time out and fail on
64K-page kernels?

MEMCG_CHARGE_BATCH is 64 pages (4 MiB on 64K pages), so faulting RETOUCH_SZ
(32 pages) only triggers a single try_charge_memcg() stock miss and leaves
current->memcg_nr_pages_over_high at 64, which does not exceed
MEMCG_CHARGE_BATCH.  Likewise, __obj_cgroup_charge() rounds each obj_stock
miss up to PAGE_SIZE (64 KiB), so 64 inotify watches (~9 KiB per
notification) cannot drain the per-cpu obj_stock to reach a second
try_charge_memcg() miss.  As a result, bpf_memcg_high_defer() is never
invoked and the parent polls for 20 seconds before failing on deferrals.
Scaling the sizes with sysconf(_SC_PAGESIZE) would avoid this.

[ ... ]

> +	for (i =3D 0; i < NR_WATCHES; i++) {
> +		fd =3D inotify_init1(IN_NONBLOCK);
> +		if (fd < 0)
> +			break;
> +		for (j =3D 0; j < ARRAY_SIZE(files); j++) {
> +			if (inotify_add_watch(fd, files[j], IN_MODIFY) >=3D 0)
> +				continue;
> +			fprintf(stderr, "child: watch %s: %s\n", files[j],
> +				strerror(errno));
> +			return -1;
> +		}
> +		/* Left open on purpose: the fds die with this task. */
> +	}
> +
> +	if (i < MIN_WATCHES) {
> +		fprintf(stderr, "child: only %d inotify instances: %s\n", i,
> +			strerror(errno));
> +		return -1;
> +	}

[Severity: Low]
Should inotify_init1() failing with ENOSYS or EMFILE skip the test instead
of failing it?

When CONFIG_INOTIFY_USER is disabled or fs.inotify.max_user_instances
leaves fewer than MIN_WATCHES instances available, watch_memory_events()
returns -1, the child calls _exit(1), and the parent fails on
ASSERT_GT(skel->bss->deferrals, 0ULL, "deferrals") without checking for a
skip exit code.  Using a dedicated exit code to call test__skip() with a
reason string would match kselftest policy, and CONFIG_INOTIFY_USER=3Dy
should also be added to tools/testing/selftests/bpf/config.

[ ... ]

> +	if (fchdir(cgfd)) {
> +		fprintf(stderr, "child: fchdir: %s\n", strerror(errno));
> +		_exit(1);
> +	}

[Severity: Low]
Are these child fprintf(stderr, ...) diagnostics lost under test_progs?

In default and parallel (-j) runs, test_progs redirects stdout and stderr
via open_memstream() to a parent-owned in-memory buffer.  After fork(), the
child writes to its private copy-on-write buffer and exits with _exit(1)
without flushing, so every error message in watch_memory_events() and
breach_and_churn() is silently discarded and all failure paths collapse to
exit status 1.

[ ... ]

> +	mem =3D mmap(NULL, OVERAGE_SZ, PROT_READ | PROT_WRITE,
> +		   MAP_PRIVATE | MAP_ANONYMOUS, -1, 0);
> +	if (mem =3D=3D MAP_FAILED) {
> +		fprintf(stderr, "child: mmap: %s\n", strerror(errno));
> +		_exit(1);
> +	}
> +	memset(mem, 0xa5, OVERAGE_SZ);
> +
> +	/*
> +	 * The helpers name the workdir after the pid of the test, so from a
> +	 * child it takes the _parent() variant to find the same one.
> +	 */
> +	if (write_cgroup_file_parent(CGROUP_PATH, "memory.high", MEM_HIGH)) {
> +		fprintf(stderr, "child: cannot set memory.high\n");
> +		_exit(1);
> +	}

[Severity: Medium]
Can this anonymous overage be swapped out when swap is enabled on the host?

Neither memory.swap.max is set to 0 nor are the pages pinned with mlock().
When memory.high is lowered to 1M, memory_high_write() synchronously calls
try_to_free_mem_cgroup_pages() with MEMCG_RECLAIM_MAY_SWAP, swapping out
the anonymous pages down to memory.high, and reclaim_high() does the same
after the retouch.  Once memory.current drops below memory.high,
kernfs_notify_workfn() never sees an over-high breach and the test times
out after 20 seconds with zero deferrals.

[ ... ]

> +void test_memcg_ops_lockholder(void)

[Severity: Medium]
Should this be serial_test_memcg_ops_lockholder() instead of a parallel
test?

Under test_progs -j, this test attaches nine global rw_semaphore
fentry/fexit trampolines and an unscoped
fentry/__mem_cgroup_handle_over_high hook (over_high_enter) while ops_link
only covers CGROUP_PATH.  Concurrent workers touching cgroupfs can hit the
attach window and leak per-task lock depth, or trigger over_high_enter()
from another cgroup and increment violations, causing flaky failures as
well as system-wide rw_semaphore trampoline overhead across parallel
workers.

[ ... ]

> +	cgfd =3D test__join_cgroup(CGROUP_PATH);
> +	if (!ASSERT_GE(cgfd, 0, "join_cgroup"))
> +		return;

[Severity: Low]
Does keeping the parent test_progs process inside CGROUP_PATH expose it to
the same 2-second memory.high throttle?

After fork(), copy-on-write faults or allocations during polling and
teardown (such as write_cgroup_file() resetting memory.high to max) charge
CGROUP_PATH while it is over its 1M limit, sending the parent into
__mem_cgroup_handle_over_high() for up to MEMCG_MAX_HIGH_DELAY_JIFFIES.
Creating the cgroup with create_and_get_cgroup() and moving only the child
into it, as serial_test_arena_memcg() does, would keep the parent out of
the throttled cgroup.

[ ... ]

> +	/* The hooks and the syscall program: only the hooks get attached. */
> +	bpf_object__for_each_program(prog, skel->obj) {
> +		if (bpf_program__type(prog) !=3D BPF_PROG_TYPE_TRACING)
> +			continue;
> +
> +		if (!ASSERT_LT(nr_links, MAX_LINKS, "nr_links"))
> +			goto done;
> +
> +		links[nr_links] =3D bpf_program__attach(prog);
> +		if (!ASSERT_OK_PTR(links[nr_links], bpf_program__name(prog)))
> +			goto done;
> +		nr_links++;
> +	}
> +
> +	ops_link =3D bpf_map__attach_cgroup_opts(skel->maps.kernfs_lockholder,
> +					       cgfd, NULL);
> +	if (!ASSERT_OK_PTR(ops_link, "attach_ops"))
> +		goto done;

[Severity: Medium]
Can attaching the tracing hooks in ELF section order leak per-task lock
depth and trigger spurious violations or false deferrals?

In progs/memcg_ops_lockholder.c, the seven fexit/down_* hooks precede
fentry/up_read, fentry/up_write, and over_high_enter.  Because each
bpf_program__attach() is a separate syscall, another task can acquire and
release a tracked kernfs rwsem in the gap between attaching down_* and
up_*:

CPU0 (test_progs)                  CPU1 (concurrent task)
bpf_program__attach(down_*)
                                   down_read(kernfs_rwsem)
                                     note_acquire() -> st->depth =3D 1
                                   up_read(kernfs_rwsem)
                                     (up_read_enter not attached yet)
bpf_program__attach(up_*)
                                   __mem_cgroup_handle_over_high()
                                     over_high_enter()  <-- st->depth > 0

That task permanently keeps st->depth > 0 even without holding any lock,
which causes either spurious violations or false deferrals.  Attaching
up_read_enter and up_write_enter before the down_* hooks avoids this since
note_release() already ignores unmatched releases.  Similarly,
over_high_enter is attached before ops_link, so global violation counting
starts before the deferral policy is active; attaching ops_link before
over_high_enter closes that window.

[ ... ]

> +	write_cgroup_file(CGROUP_PATH, "memory.high", "max");
> +
> +	if (!ASSERT_GT(skel->bss->deferrals, 0ULL, "deferrals")) {
> +		report_cgroup(status, exited && WIFEXITED(status));

[Severity: Low]
Does resetting memory.high to max here defeat the diagnostic in
report_cgroup()?

report_cgroup() reads memory.high to show whether pressure was active, so
calling write_cgroup_file() first makes it always print memory.high=3Dmax.
Also, passing exited && WIFEXITED(status) drops the termination signal if
the child died unexpectedly with WIFSIGNALED(status).

[ ... ]

> +	/* A holder that reached inline enforcement means the policy failed. */
> +	ASSERT_EQ(skel->bss->violations, 0ULL, "violations");
> +	/* An untracked holder would have passed for the wrong reason. */
> +	ASSERT_EQ(skel->bss->mark_failures, 0ULL, "mark_failures");
> +
> +done:
> +	bpf_link__destroy(ops_link);
> +	for (i =3D 0; i < nr_links; i++)
> +		bpf_link__destroy(links[i]);

[Severity: Low]
Should the tracing links be detached before asserting violations and
mark_failures?

The polling loop exits on the first deferral while kernfs_notify_workfn()
may still be delivering inotify events and updating the .bss counters via
__sync_fetch_and_add(), so checking violations and mark_failures before
destroying links[] (and destroying ops_link before links[]) can miss late
updates or race with active hooks.  The plain non-atomic load of
skel->bss->deferrals in the polling loop also races with those concurrent
kernel atomics, since bpftool strips qualifiers from .bss skeleton fields;
using __atomic_load_n() while polling and detaching the tracing links
before ops_link and the final assertions would avoid both races.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797488932.gi=
t.zhuhui@kylinos.cn?part=3D4
