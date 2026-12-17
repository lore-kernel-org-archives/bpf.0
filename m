Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797551737;
	b=LvEuGSamp2Cjl3s6dL0Q/aThKQRisvmfu5S+qyFS9lW3zyvyWKV6/4GslModnLRUqgbJ
	 DIfSwvBTpzPEBf2rDKhnHty8XxKkJOfEtW7kztZZEjbmPp9q7n4n1L5RbRnh3fW9EjvqH
	 26+Rw25SD5SeXtLyyhpu2WE0AnJ/oPROhhJJKisHIP+dFaQH/KMhr/YqtgoexSMZsnk7m
	 9+eXExjSTzWJ9F+Q2K/APcgtLYDU6Xdm6UQgI2G8fGySDSFdZpTQ5vQnirfgrNQxsxsrs
	 D8hTZtfw6YbAeXtxD5YQDcTgyg3qQOPKgnEvP9GMe/sIVdD2vGJttpzB24PzNL0kuIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797551737;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=AwCJUKtdgfWmeG6YBLtC/Wna/nwZJICZBCnLV6E2ojc=;
	b=q1ZIq2j9qqlJyaPQE/oaDKuk9oMTyyOm5SJe8mBNIl2vxdYDHO+30bjk2k5eSnU8jXzg
	 yNcCzH3NN1sCRTuAvEi1zs9qWuWXfENNmR7gn18SXzBd6akuC1PdeytxXR97t3Gi73sW7
	 8dHe2v50BqQSUte6CqsbxQIhy758eM3NkiJgGVjVPH1vj/nTzm/7p1rv4Hwz6HkVj3YDS
	 kqlfj4PRpJ146kVZ5WJq78oPX1qzR3I/5pRt8I+NynvBExgAwmhgpXbhOw05n2itd8Uto
	 kWf0eU5FY//MdV7ixmDmzsudCgMM7eH7YKk0SCvrEBWDh2jke5gAieZXBfn9keH7nrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lmH7XHiy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87008606A31D
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 23:55:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lmH7XHiy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7E8D71F000D9;
	Thu, 17 Dec 2026 23:55:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797551737;
	bh=AwCJUKtdgfWmeG6YBLtC/Wna/nwZJICZBCnLV6E2ojc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lmH7XHiyW3wrKG1perVrIsUtKbgWNRpmRnge4cLtXFAvPyf7ufyuZdEZHJQ6KWtZ1
	 xQMShhja88EiXRaVfyaUheHspoxi4gysRq6aZ2MMsut5wKyLb+otC8u3b3RdysJY90
	 hC2qTcdn7/TYAHWsiFL1bFLREEbsJ+yGim/qByBWPHWpfoK1xj56hHkgVz+aJJE8jy
	 /9HwTEEm6kCLvR9Jvs1QaqsQhC7ktgW8cmt1lCamYslBRTBo68XNsNfEKIsFXWLvDQ
	 02Zmrx8gYhBc1DVR2TI7iJ9xno+EfvfySK+FZ2cuPSRxLJFTiY+qRHp7oVeK3I0rXe
	 KRFrkaCiFSniQ==
Message-ID: <sashiko-outbox-276428@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v6 24/36] bpf, preload, oomd: add
 bpf_preload_oomd_threshold boot loader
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
In-Reply-To: <ff921386d44c608a64a16ea0aa6f528ba02cd4e5.1797549893.git.bgardon@google.com>
References: <cover.1797549893.git.bgardon@google.com>
 <ff921386d44c608a64a16ea0aa6f528ba02cd4e5.1797549893.git.bgardon@google.com>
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
Date: Thu, 17 Dec 2026 23:55:35 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] bpf: bpf_preload_oomd_threshold_init() arms 1 Hz hrtimer when
  unconfigured
- [Low] selftests/bpf: test_builtin_oomd_threshold() resets live OOMd
  maps on cleanup
--

commit 8b1580b832b000b407d3f42b9ba9e2a120647eff
Author: Ben Gardon <bgardon@google.com>

bpf, preload, oomd: add bpf_preload_oomd_threshold boot loader

This patch adds CONFIG_BPF_PRELOAD_OOMD_THRESHOLD to load and start the BPF
OOMd free memory threshold trigger at boot and expose its config and stats
maps in bpffs, along with oomd_reactive's proactive_min_priority and
decisions maps.  It also adds a builtin_oomd_threshold selftest.

> diff --git a/kernel/bpf/preload/bpf_preload_oomd_threshold.c b/kernel/bpf=
/preload/bpf_preload_oomd_threshold.c
> new file mode 100644
> index 0000000000000..1719e6380b7e1
> --- /dev/null
> +++ b/kernel/bpf/preload/bpf_preload_oomd_threshold.c

[ ... ]

> +	start_prog =3D bpf_prog_get_type(skel->progs.start.prog_fd,
> +				       BPF_PROG_TYPE_SYSCALL);
> +	if (IS_ERR(start_prog)) {
> +		err =3D PTR_ERR(start_prog);
> +		start_prog =3D NULL;
> +		goto out_close;
> +	}
> +	err =3D oomd_preload_run_syscall_prog(start_prog);
> +	bpf_prog_put(start_prog);
> +	if (err)
> +		goto out_close;
> +
> +	bpf_preload_maps_register(&threshold_preload_ops);
> +
> +out_close:
> +	/*
> +	 * Close all temporary fds explicitly because fd 0 may be allocated
> +	 * early during init and skel_closenz() skips 0 (see bpf_preload_kern.c=
).
> +	 */
> +	oomd_preload_close_and_clear_fd(&skel->progs.start.prog_fd);
> +	oomd_preload_close_and_clear_fd(&skel->progs.stop.prog_fd);

[Severity: Medium]
Should bpf_preload_oomd_threshold_init() arm the 1 Hz bpf_timer at boot whi=
le
free_mem_target is still 0?

With enabled defaulting to true, oomd_preload_run_syscall_prog(start_prog)
starts a non-deferrable CLOCK_MONOTONIC hrtimer every second even though
free_mem_target is 0.  In timer_cb(), bpf_timer_start() self-rearms from
softirq context, where hrtimer_keep_base() sees timer->base->running =3D=3D=
 timer
and keeps the wakeup pinned to the boot CPU base, preventing indefinite
NO_HZ_IDLE sleep on idle systems.

Closing skel->progs.stop.prog_fd also leaves no way to stop the timer at
runtime.  The later commit "bpf, preload, oomd: support runtime disable via
enabled parameter" adds one-way teardown via sysfs, but still starts the 1 =
Hz
timer at boot and tears down the bpffs maps when disabled.

[ ... ]

> diff --git a/tools/testing/selftests/bpf/prog_tests/test_oomd_threshold.c=
 b/tools/testing/selftests/bpf/prog_tests/test_oomd_threshold.c
> index b2f8e3457d1e4..4dc3989857fed 100644
> --- a/tools/testing/selftests/bpf/prog_tests/test_oomd_threshold.c
> +++ b/tools/testing/selftests/bpf/prog_tests/test_oomd_threshold.c

[ ... ]

> +	if (!ASSERT_OK(bpf_map_lookup_elem_flags(cfg_fd, &key, &def_cfg,
> +						 BPF_F_LOCK),
> +		       "read_default_config") ||
> +	    !ASSERT_EQ(def_cfg.free_mem_target, 0, "default_target_zero") ||
> +	    !ASSERT_EQ(def_cfg.base_cgid, 0, "default_base_zero"))
> +		goto out;

[ ... ]

> +out:
> +	if (cfg_fd >=3D 0) {
> +		set_threshold_config(cfg_fd, 0, 0);
> +		close(cfg_fd);
> +	}
> +	if (min_prio_fd >=3D 0) {
> +		set_proactive_min_priority(min_prio_fd, 0);
> +		close(min_prio_fd);
> +	}

[Severity: Low]
Can the cleanup path clobber live oomd_threshold_config and
oomd_proactive_min_priority values on the host?

If the host already has a non-zero threshold configured and the
default_target_zero check jumps to out:, cleanup unconditionally zeroes both
maps even though the test never modified them.  Even on the normal path,
oomd_proactive_min_priority is reset to 0 without saving and restoring its
previous value.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797549893.gi=
t.bgardon@google.com?part=3D24
