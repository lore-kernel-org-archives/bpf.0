Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796842778;
	b=gPWliugGETPcb52yVMg5aCv+9R772DQV8uXDlNBN+DPeGMLjPJem68QCTPJ+H8yoisLy
	 gwz0c9bW7MvS7uMlroYNv8CBtaJTuvV7u3w9LhoBE09iTdwXA8zVU1w+l+18onUopIslk
	 njohNGS98KyDiWfVXPrzGvclgd4u+tpTnXTW/kiemlyLm5FSJcU6Q0PKVnPCxUBsA+3Mf
	 zYYO58NEKRNVyBZNFLHwYs//Hq6bBlM55x2gTnrGzN73rFXuDJ9Y7n0fgA6VmY+JnIKQ2
	 ekzYNjP20XhDTMAsXtj8DGJlpCPT9/69N/uzTu5Fk487yaOhGkrazndZIHmwqXVw/GQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796842778;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=11SaqtkYqwwPEAOed7BgkqlI/e/kjHJ15YCmTQVylVM=;
	b=Ibkj/Q0os0Uy/gC9Pb9dGeixRAQae8Av6zYFSmChoq9xWj3iAXqiF6FiLuBS+f+3nim2
	 zO2yjGpalWYnXHDw8pWqkozENPyv/GbuI4t/9q3vulF/hUmxYQJakynUFLBQ4USxnL40s
	 E7O3lbigTl7NZM2taHvtX0s6W/loDpnNnppCfDivbmbXJ/7pwUuPJ6RKYnCwrCzORtosa
	 u1uMFX5sB2oqecFRcU+tdmtRNmrSKtVTIvGuU4xb0Y0UnPMcq8kqltKwP2XN3itQcQ3b8
	 tSIFTkwA1PW/WGCiV6kTOT5vRhBRbLTd262F8qSGxjURG3ykxC5CW/N64aPmPvYt4wQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ex5tJMhB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74C4E606A325
	for <bpf@vger.kernel.org>; Wed,  9 Dec 2026 18:59:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ex5tJMhB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 578F21F00936;
	Wed,  9 Dec 2026 18:59:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796842778;
	bh=11SaqtkYqwwPEAOed7BgkqlI/e/kjHJ15YCmTQVylVM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Ex5tJMhBL1ODc7iI/DqFjb8dSL+H6MSHCemrgoB6HrTFN2jXzTIVI0j01phCDCROO
	 R+UZT+es58u+Og/bwLDSXakOeL82npaw2lrHqXUWoC1xYQjsRUpDyBbIAQhCPhKYfk
	 1cTSroob9VWGd/bDasQWXDEAdZ0UcupegzVaglOBGqmnjsbX7AB2n/8+MmmtmAtyYq
	 kDm4yb3cJlahpB2DM7/Vyx9E0+46mvBYBVHAqTd7eSREibo2n+yDEpHyo5S+QT5/LM
	 +Zcl6/FjjsmYTiOorUe5j0yHh6/zb/hSlR7ygyr33WXGlFpdJibvq6abTQfTRQnmk1
	 xxEuFORRXxhqA==
Message-ID: <sashiko-outbox-259408@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v5 12/13] selftests/bpf: Add systemd-oomd style
 OOM policy test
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
In-Reply-To: <20261209183232.2129429-13-bgardon@google.com>
References: <20261209183232.2129429-1-bgardon@google.com>
 <20261209183232.2129429-13-bgardon@google.com>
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
Date: Wed, 09 Dec 2026 18:59:34 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [Medium] bpf: oomd_detach_locked() detaches root cgroup BPF link
  asynchronously
- [Medium] bpf: load_oomd_skel() races on calling process fd table
  during sysfs enable
- [Medium] selftests/bpf: unbounded waitpid() in run_builtin_oomd_test()
  can hang runner
- [Low] selftests/bpf: commit message omits builtin_oomd test and config
  changes
- [Low] selftests/bpf: reaped worker PID not cleared in
  run_and_wait_for_oom()
- [Low] selftests/bpf: duplicate CONFIG_BPF_PRELOAD=3Dy across arch config
  fragments
- [Low] selftests/bpf: silent test__skip() on open() error in
  run_builtin_oomd_test()
--

commit 4c194ecede70113a63832dd2ad309441f401f792
Author: Roman Gushchin <roman.gushchin@linux.dev>

> selftests/bpf: Add systemd-oomd style OOM policy test
>
> Add a BPF OOM policy example that mirrors the core candidate selection
> rules used by systemd-oomd.
>
> The policy treats leaf cgroups and memory.oom.group cgroups as candidates.
> User-space ManagedOOMPreference-style inputs, are supplied through a cgro=
up-id
> keyed map. The policy excludes "omit" candidates, demotes "avoid" candida=
tes,
> and ranks the rest by memory.stat pgscan delta with memory.current as the=
 tie
> breaker.
>
> The selftest:
> 1. builds a small systemd-like hierarchy with various types of memory hol=
ders:
>   a. omitted
>   b. avoided
>   c. normal
>   d. oom_score_adj=3D-1000
> 2. attaches the policy through cgroup struct_ops
> 3. forces a memcg OOM
> 4. verifies that the selected cgroup, selected task, skipped-candidate
>    accounting, and BPF OOM status match expectations.
>
> Signed-off-by: Roman Gushchin <roman.gushchin@linux.dev>
> Signed-off-by: Ben Gardon <bgardon@google.com>

[Severity: Low]
Should the commit message also describe the builtin_oomd subtest, the reuse
of kernel/bpf/preload/oom/reactive-systemd-oomd/oomd.bpf.c, and enabling
CONFIG_BPF_PRELOAD and CONFIG_BPF_PRELOAD_OOMD in tools/testing/selftests/b=
pf/config?
Those changes are currently mentioned only in the v4 -> v5 changelog below
the --- separator, which is stripped when the patch is applied.

[ ... ]

> diff --git a/tools/testing/selftests/bpf/config b/tools/testing/selftests=
/bpf/config
> index ce0db4be4d260..b388dfd77fb5d 100644
> --- a/tools/testing/selftests/bpf/config
> +++ b/tools/testing/selftests/bpf/config
> @@ -143,3 +143,5 @@ CONFIG_SMC_HS_CTRL_BPF=3Dy
>  CONFIG_DIBS=3Dy
>  CONFIG_DIBS_LO=3Dy
>  CONFIG_PM_WAKELOCKS=3Dy
> +CONFIG_BPF_PRELOAD=3Dy
> +CONFIG_BPF_PRELOAD_OOMD=3Dy

[Severity: Low]
CONFIG_BPF_PRELOAD=3Dy is already set in all five architecture-specific
fragments (config.x86_64, config.aarch64, config.ppc64el, config.riscv64,
and config.s390x).  Adding it here causes Kconfig override warnings when
vmtest.sh concatenates the fragments; should the duplicate entries be
removed from the config.<arch> files?

> diff --git a/tools/testing/selftests/bpf/prog_tests/test_oomd.c b/tools/t=
esting/selftests/bpf/prog_tests/test_oomd.c
> new file mode 100644
> index 0000000000000..ccff4fcb3d630
> --- /dev/null
> +++ b/tools/testing/selftests/bpf/prog_tests/test_oomd.c

[ ... ]

> +	for (i =3D 0; i < ARRAY_SIZE(cgroups); i++) {
> +		if (cgroups[i].worker.pid > 0) {
> +			if (!ASSERT_EQ(waitpid(cgroups[i].worker.pid, &status,
> +					       WNOHANG),
> +				       0, "non-target task survived"))
> +				return -1;
> +		}
> +	}

[Severity: Low]
If a non-target worker exited early, does waitpid(..., WNOHANG) reap it
without clearing cgroups[i].worker.pid?

On return, cleanup_workers() -> memory_holder_cleanup() calls
kill(w->pid, SIGKILL) whenever w->pid > 0, which can signal an unrelated
process if the PID is reused while test_progs runs as root.  Saving the
waitpid() return value and resetting worker.pid =3D -1 when reaped (as
test_oom.c does) avoids this.

[ ... ]

> +	fd =3D open(param, O_RDONLY);
> +	if (fd < 0) {
> +		test__skip();
> +		return;
> +	}

[Severity: Low]
Should this log a reason before calling test__skip() and restrict skipping
to errno =3D=3D ENOENT?  test__skip() emits no diagnostic text on its own, =
and
skipping on any open() failure masks unexpected errors such as EACCES when
the sysfs parameter exists.

[ ... ]

> +	if (!ASSERT_OK(write_sysfs_param(param, "1"), "enable_builtin"))
> +		return;

[Severity: Medium]
Can enabling the built-in policy via sysfs race on current->files when the
writer shares its file descriptor table with another thread?

Writing "1" invokes oomd_enabled_set() -> oomd_enable_locked() ->
load_oomd_skel() in kernel/bpf/preload/bpf_preload_reactive_systemd_oomd.c
directly in the calling userspace process's context:

CPU0 (sysfs writer)               CPU1 (sibling thread, CLONE_FILES)
oomd_enabled_set()
  load_oomd_skel()
    oomd_bpf__open_and_load()
      /* installs fds in current->files */
                                  dup2(other_map_fd, skel_fd)
    bpf_map_get(skel_fd)          <-- captures substituted map
    close_fd(skel_fd)             <-- closes sibling's fd

Because load_oomd_skel() looks up the temporary skeleton fds by numeric fd
and later closes them via close_and_clear_fd() -> close_fd(), a concurrent
thread sharing current->files can substitute a different BPF map into
oomd_ops_map, oomd_policies_map, or oomd_decisions_map, or have an
unrelated fd closed out from under it.

[ ... ]

> +	target_pid =3D target->worker.pid;
> +	if (!ASSERT_OK(memory_holder_start(&trigger->worker), "trigger_oom"))
> +		goto cleanup;
> +
> +	if (!ASSERT_EQ(waitpid(target_pid, &status, 0), target_pid, "wait_built=
in_target"))
> +		goto cleanup;

[Severity: Medium]
Can this waitpid() block forever if OOM kills a worker other than batch-a?

In run_builtin_oomd_test(), target points to cgroups[4] (batch-a.service),
which is spawned with expect_terminated =3D false and sits in
for (;;) sleep(1000) in memory_holder_spawn() once baseline allocation
completes.  If a regression causes the built-in policy or kernel OOM
fallback to kill batch-b (or any other worker), trigger dies or exits after
allocating, memory pressure ends, and waitpid(target_pid, &status, 0) never
returns.  That hangs test_progs until an external timeout kills it and
skips cleanup, leaving the built-in policy enabled and bpffs mounted.

[ ... ]

> +	ASSERT_OK(write_sysfs_param(param, "0"), "disable_builtin");

[Severity: Medium]
Does disabling the built-in policy return while the root cgroup BPF link is
still attached?

Writing "0" calls oomd_enabled_set() -> oomd_detach_locked() in
kernel/bpf/preload/bpf_preload_reactive_systemd_oomd.c, which only calls
bpf_link_put(oomd_link) and clears oomd_link =3D NULL.  bpf_link_put() defe=
rs
actual detachment (bpf_link_free() -> cgroup_struct_ops_link_dealloc()) to
system_wq:

CPU0 (sysfs writer)               kworker (system_wq)
oomd_enabled_set("0")
  oomd_detach_locked()
    bpf_link_put(oomd_link)
      schedule_work(&link->work)
    oomd_link =3D NULL
/* returns success */
next OOM or re-enable             <-- old link still attached
                                  bpf_link_put_deferred()
                                    cgroup_struct_ops_link_dealloc()

OOM events right after disabling (including later OOM tests in test_progs)
can still invoke the disabled built-in policy, and quickly re-enabling can
attach a duplicate link while the previous one is still active.  Calling
oomd_link->ops->detach(oomd_link) under oomd_lock before
bpf_link_put(oomd_link) detaches the link synchronously.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209183232.2129=
429-1-bgardon@google.com?part=3D12
