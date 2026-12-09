Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796842575;
	b=p3OuAB0AUqOUNw3ja/EiGPZe/j+cJ2uZyVe4xUrplRbtUnm4E+VFeVTCW0HBCvnIJOZ9
	 1U/2/sTkebGXKGgtECmBc5pLBL7REIKjnSjvs7hE1vjrUgD+LKN58qa6ZNQvmAajqOSWt
	 1pOCraR5mkUhHV8PbF3oPhuFdTTAC1K8iOwhPitS8WpSiUd6HeWRPl/5xl6jQl5OVEjAQ
	 741pxTepVpiGpBhGNCjjGnl4nroEZgEycWj4SZDDVbHYZvVwXTgJtdy4WNmVP/2ILTKyY
	 gLZ+9DQLGAhr6azx9SFwe/NK4PoIA+zaMYKPpynPw9yqZKheT49rgQlOPY7yPQfX6aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796842575;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=dbFEVpqT8pPELACbq7Bce+XowJT2rBMn8izJ+DOgkZo=;
	b=HgZ/ULs5AeF7vi7ngx2aMrzOV/NWKyUvkwsJ2KJwoKxQPpQ4x6JhaKDbhp0Bu6IdAo9A
	 O2KtQMc+8AcI0bJQFyTVnSmzYumoVis2o00gAt+E5tUGdJ4iQhyG590BYcyhsmVHbpvNK
	 IfajuXmE5gD9M+BQpf9J0kzqDFxjPK252sOzBk8MJkcjjIMwW+547czz0V/amg/Po3+PA
	 iqXZ4RC2UyGw5N2qgLL6zAIPIRjQH7rwYNoBsA/yyUyME41VSC7NqemmYTRT+jWgGQWbX
	 z9hBJk+re94MMT6Om9/QhvI5ZYWcx0sVxjYP9LX2kWDm6RinmqFWQ19RnwXgUr5Hv+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lgutsPup;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B91E7606A323
	for <bpf@vger.kernel.org>; Wed,  9 Dec 2026 18:56:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lgutsPup
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1581E1F0092B;
	Wed,  9 Dec 2026 18:56:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796842575;
	bh=dbFEVpqT8pPELACbq7Bce+XowJT2rBMn8izJ+DOgkZo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lgutsPupVKU8/bbZNORanE4hNqjOhmuMacgCF58ZyvIQSz8ecX1vMVZEhPLYi7Nh/
	 EDN9lUvTzOuhk0/iuBElVqwXG3LrIcaAKRmcjLrWI6NmNDHVv3SQDeyLwaWpnggOew
	 JOB72csoMNhyMIt09fzJJvgaKp1q4xRhbCv6GI04CeGXFgc9jhJ4snpiz0KzR0P8Y/
	 x52dFEZGrqQzRa+APhepKrYzrcIZEs7BcJH7I9E3qNYK+hNsA60JqJZQ+APzG3EUD6
	 3JEwpQwDiYo+qjBua6R1bylxjIbp98+8biLyJPhJtZWOcGRVubkd5iQenanTF7bgJR
	 hhtJc0rzcHAwQ==
Message-ID: <sashiko-outbox-259398@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v5 13/13] Documentation/bpf: Document BPF OOM
 handling and kfuncs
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
In-Reply-To: <20261209183232.2129429-14-bgardon@google.com>
References: <20261209183232.2129429-1-bgardon@google.com>
 <20261209183232.2129429-14-bgardon@google.com>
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
Date: Wed, 09 Dec 2026 18:56:13 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] bpf: bpf_oom.rst omits MMF_OOM_SKIP check for exiting OOM
  victims
- [Low] bpf: bpf_oom.rst omits CONFIG_BPF_JIT and CONFIG_DEBUG_INFO_BTF
  prerequisites
--

commit 500135de03a31e5e113d0a869bc9f1d51af63de7
Author: Ben Gardon <bgardon@google.com>

Documentation/bpf: Document BPF OOM handling and kfuncs

This commit documents BPF OOM policy attachment, execution semantics,
kfuncs, and the built-in CONFIG_BPF_PRELOAD_OOMD policy in
Documentation/bpf/bpf_oom.rst, adds it to Documentation/bpf/index.rst,
and lists it in MAINTAINERS.

> diff --git a/Documentation/bpf/bpf_oom.rst b/Documentation/bpf/bpf_oom.rst
> new file mode 100644
> index 0000000000000..a4a5ac0f05ef1
> --- /dev/null
> +++ b/Documentation/bpf/bpf_oom.rst
> @@ -0,0 +1,117 @@

[ ... ]

> +BPF OOM handling requires ``CONFIG_CGROUP_BPF=3Dy`` and ``CONFIG_MEMCG=
=3Dy``.

[Severity: Low]
Should this also list CONFIG_BPF_JIT=3Dy and CONFIG_DEBUG_INFO_BTF=3Dy as
required options?

Without CONFIG_BPF_JIT=3Dy, register_bpf_struct_ops() is a no-op stub;
without CONFIG_DEBUG_INFO_BTF=3Dy, __register_bpf_struct_ops() skips
registration due to missing vmlinux BTF.  With only CONFIG_CGROUP_BPF=3Dy
and CONFIG_MEMCG=3Dy, bpf_oom_ops is silently never registered.

[ ... ]

> +To check whether a task is already exiting due to OOM, read
> +``BPF_CORE_READ(task, signal, oom_mm) !=3D NULL`` directly via CO-RE.

[Severity: Low]
Is checking signal->oom_mm !=3D NULL sufficient without also checking that
MMF_OOM_SKIP is clear?

mark_oom_victim() binds task->signal->oom_mm to the lifetime of
signal_struct, so it stays non-NULL even after oom_reap_task() finishes
reaping or gives up on a stuck victim and sets MMF_OOM_SKIP.

A policy that backs off on signal->oom_mm !=3D NULL alone will livelock on a
victim with MMF_OOM_SKIP set instead of killing another task.  Both
oom_evaluate_task() and the built-in oom_mm_is_active() require
MMF_OOM_SKIP to be clear before backing off.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209183232.2129=
429-1-bgardon@google.com?part=3D13
