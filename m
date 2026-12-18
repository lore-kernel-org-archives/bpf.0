Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797552103;
	b=3Ij8ZvrdQ7AF0miN7o0eLDgscIkdlZ43IgQ6kjGJfhyxQ5GnjP86gdj70lrS9WXkm1rs
	 ggZz6ixVbaM/cy4+eJ+3mmVvxpe+djktEIw/Ecl1QlMu6YM+TX73is7YyAV8Q9reJI/0b
	 KYCuHbMb6JRZcyQvSXRj2wIaLb4SmONPukgxRaTiQBqX7pF41Z2/80H3OdYLNt5M+JxbB
	 Fi52WJ+w0hAG5B+Tvn9qqZatJywLjeDVh0hdTr5JBtqqjuslnQ1B6xkJZO97l8pTsDUEF
	 ui0zaRDBd1eIxC3rZnyoES7OuLGG+RtG9WWxsgUO2nTfLW0J+npmVL4yN0lytdnxrbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797552103;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=AYrWyPQfqxkXo6dK0G8z2rWVTjSXelKzR6QaTPQLOvQ=;
	b=tEtG1PfICUgckEhv+WfEPiS33PpYRiJqVDsLIrwf86xMn+c6oI9FXBWbYAsc5hgCGCMd
	 Cf9d5wzXgQlPWb4ACxa3h77BZ1cdK2tvnYG9+9hOmNWiY3+bGzDQbahN/YMRI0WN9yLOa
	 u4pLnSDDhcl5xXuCFChP9DimPncmDlkV1kSL8p9sDW2Y3qP0BVSf6wHb57UHHsm0vJ+xr
	 32lTigti+8j7QJIp8nVqJJr3I3HE9qhcUCgrpYH11ePL0VeecoPTcfL//tg1O7VyHaHTX
	 BD56TjtqWheT2aEYQuCcj4WPzhRMUxKZbn0Webm0oQA/JbfOuDHOfnJGaSXrG5lppPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GOy9xPWp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D27C4606A31D
	for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 00:01:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GOy9xPWp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6958A1F000D9;
	Fri, 18 Dec 2026 00:01:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797552103;
	bh=AYrWyPQfqxkXo6dK0G8z2rWVTjSXelKzR6QaTPQLOvQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GOy9xPWp2xPlEUZzaW8fvN0d8Gl3nw+1Az68x/JevDnVBy/T3KWdoWv7q1qUijZEl
	 pBTPLZ5lxl0y5oR6MELlgzNHW3iWnDpEtFLgXtgAP5sTn21bmz7pFUI+wuyWzkhUKo
	 YK+g0Tcd4Xvl2V2oQzmbD3qgW5dGod1Hw5G+pIH0Bv5gqoyJi9FjKrUXXzHUfWv/ct
	 Jb2k/ntt2XoQPm/lEowUklmxB81Jwd+9OVoFiMUA/WqAk4ls7WJH7zUKokvcCpuvCR
	 nB279JnYEo0INHpTEJ1ZJ86skDJEDad1JIBJv6cy5aTUkuVE2V9myuwlHg/oK3L97z
	 KFSVpcj/7CnIg==
Message-ID: <sashiko-outbox-276447@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v6 36/36] Documentation/bpf: Document BPF OOM
 handling, kfuncs, and built-in policies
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
In-Reply-To: <c6b0cbc390175bbdf64fcb6a56d30824780adf73.1797549893.git.bgardon@google.com>
References: <cover.1797549893.git.bgardon@google.com>
 <c6b0cbc390175bbdf64fcb6a56d30824780adf73.1797549893.git.bgardon@google.com>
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
Date: Fri, 18 Dec 2026 00:01:41 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] bpf, oom: CAP_SYS_ADMIN bypass in
  cgroup_bpf_struct_ops_attach() and oom kfunc
- [Low] MAINTAINERS: BPF memory management entry omits oomd_preload.h
- [Low] docs/bpf: bpf_oom.rst omits required Kconfig dependencies
--

commit 1b09530147546a51b6d0965286e6b44511ba7a99
Author: Ben Gardon <bgardon@google.com>

Documentation/bpf: Document BPF OOM handling, kfuncs, and built-in policies

This commit adds Documentation/bpf/bpf_oom.rst covering BPF OOM handling,
kfuncs, and the built-in OOMd policies, links it into the BPF
documentation index, and updates the MAINTAINERS entry.

> diff --git a/Documentation/bpf/bpf_oom.rst b/Documentation/bpf/bpf_oom.rst
> new file mode 100644
> index 0000000000000..e041c88873119
> --- /dev/null
> +++ b/Documentation/bpf/bpf_oom.rst
> @@ -0,0 +1,307 @@

[ ... ]

> +A reactive policy defines a ``struct bpf_oom_ops`` map with
> +``SEC(".struct_ops.link")`` and attaches it to a cgroup via
> +``bpf_map__attach_cgroup_opts()``. ``target_fd =3D=3D 0`` requires
> +``CAP_SYS_ADMIN`` and attaches to the caller's cgroup namespace root.

[Severity: High]
Can a process without CAP_SYS_ADMIN bypass this check and attach a
bpf_oom_ops policy to the root cgroup?

In cgroup_bpf_struct_ops_attach(), CAP_SYS_ADMIN is only checked when
target_fd =3D=3D 0:

kernel/bpf/cgroup.c:cgroup_bpf_struct_ops_attach() {
    ...
	if (attr->link_create.target_fd) {
		cgrp =3D cgroup_get_from_fd(attr->link_create.target_fd);
	} else if (!capable(CAP_SYS_ADMIN)) {
		err =3D -EPERM;
		goto cleanup;
	} else {
		cgrp =3D cgroup_get_from_path("/");
	}
    ...
}

Passing an O_RDONLY fd on /sys/fs/cgroup takes the cgroup_get_from_fd()
branch, resolving the root cgroup without checking CAP_SYS_ADMIN or write
permission.  Similarly, bpf_oom_kfunc_filter() in mm/oom_kill.c omits
capable(CAP_SYS_ADMIN), unlike the proactive OOM and raise_max filters.

A caller with CAP_BPF and CAP_PERFMON (or a delegated BPF token) can
therefore attach a BPF_F_PREORDER bpf_oom_ops policy to the root cgroup
and either suppress global OOM handling by returning 1 or kill arbitrary
processes via bpf_oom_kill_process().

Should CAP_SYS_ADMIN be required unconditionally when attaching
bpf_oom_ops and in bpf_oom_kfunc_filter()?

[ ... ]

> +Reactive Policy (``CONFIG_BPF_PRELOAD_OOMD_REACTIVE``)
> +------------------------------------------------------
> +
> +``kernel/bpf/preload/oomd/oomd_reactive.bpf.c`` (``bool`` under
> +``BPF_PRELOAD``, requires ``CONFIG_BPF_LSM=3Dy``):

[Severity: Low]
Do the Kconfig prerequisites listed for the three built-in BPF OOMd
policies omit required dependencies from kernel/bpf/preload/Kconfig?

All three options (BPF_PRELOAD_OOMD_REACTIVE, BPF_PRELOAD_OOMD_THRESHOLD,
and BPF_PRELOAD_OOMD_PSI) depend on 64BIT, NET, BPF_JIT_DEFAULT_ON, and
BPF_EVENTS.

Here, BPF_PRELOAD_OOMD_REACTIVE omits 64-bit kernels, CONFIG_NET=3Dy,
CONFIG_BPF_JIT_DEFAULT_ON=3Dy, and CONFIG_BPF_EVENTS=3Dy.  The threshold and
PSI sections below also omit CONFIG_NET=3Dy and CONFIG_BPF_JIT_DEFAULT_ON=
=3Dy,
and threshold omits CONFIG_BPF_EVENTS=3Dy (listed only for PSI above).

[ ... ]

> diff --git a/MAINTAINERS b/MAINTAINERS
> index 99f94a6b16485..c20e06b822462 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -5178,7 +5178,10 @@ M:	Shakeel Butt <shakeel.butt@linux.dev>
>  L:	bpf@vger.kernel.org
>  L:	linux-mm@kvack.org
>  S:	Maintained
> +F:	Documentation/bpf/bpf_oom.rst
>  F:	include/linux/bpf_oom.h
> +F:	kernel/bpf/preload/bpf_preload_oomd_*.c
> +F:	kernel/bpf/preload/oomd/
>  F:	mm/bpf_memcontrol.c
>  F:	mm/bpf_oom.c

[Severity: Low]
Should this entry also list kernel/bpf/preload/oomd_preload.h?

Neither kernel/bpf/preload/bpf_preload_oomd_*.c nor
kernel/bpf/preload/oomd/ matches oomd_preload.h, which is shared by all
three bpf_preload_oomd_*.c boot loaders, so patches touching it will not
CC these maintainers via scripts/get_maintainer.pl.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797549893.gi=
t.bgardon@google.com?part=3D36
