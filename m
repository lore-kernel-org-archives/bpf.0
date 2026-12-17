Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797551149;
	b=YGQWyi6ZC16Mx0AK3z0kXrizRQKk+LtwY92xZAl3Km+mdDdbwDQVgxM6FQy84Sxzg88N
	 Kd15unSm1czsYVxpUIqBqVQHbrbeppZ1SO2Nt3TlSE1Ff45DyZwBmnABHmFjguFIIEN+M
	 /N3bpYrn7AJ4dwsZdCn+AEBja9oqNJ0XBVgxS1H/K2lLjytPfgyUA8t9cnfcD8FywbRuf
	 f6TZmZ4gRBNAFMORiO/g1LP8W7dhaxlYVgzpzcosExb+QrD0GQ+GToL4Zga1cy8m/2oLn
	 lXQlKjFmEZSmh2qqWlMfPZIbEkoo0Zvw/Sb1p1qR7icTxmjFoOjQB+38LBIvwUqEzqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797551149;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=f0q+XiNatao5Yy9ovex4JiXN6lNtEKm725JoMu3TqQg=;
	b=vL3XUmRFVoGbURTQ+Zt/St15m43Qdg2Fy5bKHcxPMJ5N8lWXPPW8CgShciCPmZ3SMeCz
	 cebCDWCoogWYGGURcIEjQCi7NfeOiFcv+XE9GJiMjTSItENCRrMdvxEe3ONaqjOvVLapU
	 PV6bVYdkL1MiGl0lPk2r3I4Log/MZ9Fuh9lILy5Fv++0iH9Tcf3l/96NDbsLhCH/CUfzp
	 zUB6tKBUmqGXHLnIk0jQLo/4aax8qo91f3cJJ0Bwst3ym1do6K/oonE6rgVExofV3R4Ml
	 9CtNuHWx9U9Ds0ZzqyudCjD5LNzdZeDH8+YYpGyzFh4Nj8XF0GuMkKTx52xkT28tLNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AuF4IkoM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F9D8606A31D
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 23:45:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AuF4IkoM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A4DB71F000DA;
	Thu, 17 Dec 2026 23:45:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797551149;
	bh=f0q+XiNatao5Yy9ovex4JiXN6lNtEKm725JoMu3TqQg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=AuF4IkoMYKJzX4VCWl70yScaxOMnYBNKi4aNBPHRua2wobc13AfCr6Gin7tIBJZP4
	 iCjgLE+J2FyxfIVZ+llibl9r9tam1x0qSC813CRu2JVhH5a2BENe/ItwKwVDag+wSp
	 1pFiNIIPs4adghgkQKu4KG6z6t0E7E/d/vZF/Ea2OaRoITcOm2lekTYl/lCqG5jDx6
	 iHkdr4lNB7P6YFA3qbKAc7pTbHU2pH7VY+PzEJq6YZYvC/YNgTMorzrY4VXvmvp7T6
	 aiuM7rkD60nLfGG1jFz2ojxLElERdheozBURMi/ReeQvdbgjGqZzeeXbgta8hggxBK
	 nN0h+SIqGCz7A==
Message-ID: <sashiko-outbox-276406@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v6 11/36] selftests/bpf: Add BPF OOMd reactive
 policy xattr tests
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
In-Reply-To: <da988d97ca076117a0479f87f940f2ec82968a0c.1797549893.git.bgardon@google.com>
References: <cover.1797549893.git.bgardon@google.com>
 <da988d97ca076117a0479f87f940f2ec82968a0c.1797549893.git.bgardon@google.com>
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
Date: Thu, 17 Dec 2026 23:45:47 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] bpf: oomd_select_victim_memcg() skips cgroups at depth cap
- [Low] selftests/bpf: undersized protected.slice weakens omit test
--

commit ac7f0f66d42e2b0d97cb2d820d3aa81ea60367a3
Author: Ben Gardon <bgardon@google.com>

selftests/bpf: Add BPF OOMd reactive policy xattr tests

This commit adds BPF selftests for the reactive OOMd policy covering
user.oomd_omit and user.oomd_avoid cgroup xattrs, ancestor inheritance,
ignoring non-root-owned cgroup xattrs, and whole-cgroup termination.

> diff --git a/tools/testing/selftests/bpf/Makefile.skel b/tools/testing/se=
lftests/bpf/Makefile.skel
> index 84f12e9a008fe..3627b7197b7e5 100644
> --- a/tools/testing/selftests/bpf/Makefile.skel
> +++ b/tools/testing/selftests/bpf/Makefile.skel
> @@ -96,6 +96,12 @@ $(BPF_OBJS): $(RDIR)/%.bpf.o: progs/%.c progs/*.h			\
>  	$(call msg,$(BPF_CC_MSG),$(BINARY),$@)
>  	$(Q)$(cmd_bpf_compile)
> =20
> +$(RDIR)/test_oomd_reactive.bpf.o: ../../../../kernel/bpf/preload/oomd/oo=
md_reactive.bpf.c \
> +				  ../../../../kernel/bpf/preload/oomd/oomd_reactive.h \
> +				  ../../../../kernel/bpf/preload/oomd/oomd_common.bpf.h \
> +				  ../../../../kernel/bpf/preload/oomd/oomd_cgroup_priority.bpf.h \
> +				  ../../../../kernel/bpf/preload/oomd/oomd_cgroup_selection.bpf.h

[Severity: High]
Can oomd_select_victim_memcg() in oomd_cgroup_selection.bpf.h (added in
commit "bpf, preload, oomd: add reactive policy") silently skip any workload
placed at depth 31 or deeper?

When depth reaches OOMD_MAX_DFS_DEPTH - 1 without memory.oom.group set on an
ancestor, is_depth_cap skips both child traversal and terminal candidate
selection:

kernel/bpf/preload/oomd/oomd_cgroup_selection.bpf.h:oomd_select_victim_memc=
g() {
	...
		is_depth_cap =3D depth + 1 >=3D OOMD_MAX_DFS_DEPTH;

		/* If oom.group is not set and the depth cap not reached, traverse down a=
 level. */
		if (!is_oom_group && !is_depth_cap)
			oomd_select_best_child(cur, cur_prio, gen, st, opts,
					       stats, &best);
	...
		/* Terminal candidate (oom.group or leaf within depth cap): select if eli=
gible. */
		if (is_oom_group ||
		    (!is_depth_cap && !best.has_child &&
		     !(depth =3D=3D 0 && opts->skip_base))) {
	...
}

Execution then marks the cgroup visited and backtracks.  Because default
cgroup.max.depth is INT_MAX, an unprivileged user in a delegated memory
cgroup subtree can create 31 nested subdirectories to bypass the root-only
user.oomd_omit boundary and divert OOM kills onto unrelated sibling users or
system services.

Treating a depth-capped cgroup as a selectable terminal unit (like
is_oom_group, since oomd_mem_cgroup_has_eligible_task() and
oomd_terminate_memcg() already walk arbitrary descendant depth) would close
this gap.

> diff --git a/tools/testing/selftests/bpf/prog_tests/test_oomd_reactive.c =
b/tools/testing/selftests/bpf/prog_tests/test_oomd_reactive.c
> new file mode 100644
> index 0000000000000..0fe07cd1730ea
> --- /dev/null
> +++ b/tools/testing/selftests/bpf/prog_tests/test_oomd_reactive.c
> @@ -0,0 +1,530 @@

[ ... ]

> +static void run_user_oomd_xattr_inheritance_and_root_only_test(void)
> +{
> +	/*
> +	 * protected.slice sets user.oomd_omit=3D1 (inherited by important.serv=
ice
> +	 * at 40 MB). grpwrite.service (root:65534, 0775, 35 MB) and
> +	 * unpriv.service (UID 65534, 25 MB) also set user.oomd_omit=3D1, but
> +	 * both are writable by non-root users so their xattrs must be ignored:
> +	 * grpwrite.service must be chosen and skipped_omit must stay 1.
> +	 */
> +	struct oomd_cgroup_desc descs[] =3D {
> +		{ .path =3D "/oomd_test", .max =3D 125 * MB },
> +		{ .path =3D "/oomd_test/protected.slice",
> +		  .xattr =3D XATTR_OMIT },
> +		{ .path =3D "/oomd_test/protected.slice/important.service",
> +		  .target =3D 40 * MB },
> +		{ .path =3D "/oomd_test/workload.slice" },
> +		{ .path =3D "/oomd_test/workload.slice/grpwrite.service",
> +		  .target =3D 35 * MB, .xattr =3D XATTR_OMIT,
> +		  .owner_gid =3D 65534, .mode =3D 0775,
> +		  .expect_terminated =3D true },
> +		{ .path =3D "/oomd_test/workload.slice/unpriv.service",
> +		  .target =3D 25 * MB, .xattr =3D XATTR_OMIT,
> +		  .owner_uid =3D 65534 },
> +		{ .path =3D "/oomd_test/workload.slice/batch.service",
> +		  .target =3D 35 * MB, .trigger =3D true },
> +	};

[Severity: Low]
Does victim selection in this test actually depend on protected.slice being
omitted?

oomd_select_best_child() ranks direct children of /oomd_test by cumulative
memory usage.  At OOM, workload.slice holds ~85 MB (35 MB + 25 MB + ~25 MB
from batch.service) while protected.slice holds 40 MB, so DFS picks
workload.slice and terminates grpwrite.service even if protected.slice is
not omitted; a combined failure where protected.slice is not skipped and
unpriv.service is erroneously skipped would still pass skipped_omit =3D=3D =
1.

Sizing important.service larger than workload.slice's total at OOM, with a
correspondingly higher memory.max, would ensure victim selection itself
fails if protected.slice omission breaks.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797549893.gi=
t.bgardon@google.com?part=3D11
