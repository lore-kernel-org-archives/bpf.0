Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797552041;
	b=QAxYxCBaO7vsdVlR9u/W2jN6Ap36kZDEYY1JVMlTOrGJdUZsqkz4HBVjqAXQVIFdBKle
	 Ocwsdy/EDHMBpQwYvIDwtdtdb5SZQrIO3Q1usxMry64mPsIxKi0s2jAIu9yLN7EnypA4G
	 vpjWbT+3Lj46xmtwkDH/YS/hRr/c2GBVZ0hIQYLQQCBPgPhyOvKONxeT4+LGbDVgfpljZ
	 5rsvTWr8djQxj5xVI7adFlkO1CRfUauFtubeqCfJpq9cgahvnd02ZPYGAIdhELzPUr2sC
	 qrN+WZbBZIBOc4GArKS/NPvlHrUfS3EnsSqBrsL9zdgcSbab+uqrWtRwo1+2QvWBNlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797552041;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=lWdhsP+exbGO9P0r6OpNjakJjyMhUKfAzrZkpYZLnjU=;
	b=ms1QsQruXPwhNqOYSelCS58BRGzgs0qlpblMYbhfpzFeohyQi/KHJAOLxAaZO3cLX7fd
	 kIEiFAYquNfNuhFU3Kn+/WYB7jK6lArr3pXnschZ0xLZ7ryW6Hq+6bBDvNo+6HSlVVd+2
	 /Se8/O7aAXXFTCPp5/hbMutyJBAdP2ghFjfd/nnyevsaj19PtzjO///nBJSjkKhtUAPyu
	 9SJefN3QFZPeIx8MViTQv3/YLteh8eBogkV78iZf38RY1zBcs4V8axi0cWOBWFfBEwTkd
	 QKT29VqHLftOV+O4PscHVAEM2Tx2zSOh903w7qsOM7us51hP+bvD8UZFgFTDs2BGKmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="I/F9MEU5";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E05E5606A31D
	for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 00:00:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I/F9MEU5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 289621F000D9;
	Fri, 18 Dec 2026 00:00:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797552040;
	bh=lWdhsP+exbGO9P0r6OpNjakJjyMhUKfAzrZkpYZLnjU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=I/F9MEU59JOAB74aq6gGBj4Xu2HlssAanuqt2oDTRUJHW0zChLULFmx8vDfnnqF6W
	 EP4sJvmsb7NAO9FzrshYdflKdP1WBu6f4zXBWeqBRr03YXA7BapXXz1f3xi1+w0eI+
	 o62i5O+GbuuuAlTUR+EANu6VhgriL9wCYftgbFiB/pwBACLgeo9kPcChtXRAqly+8g
	 kAvkYrubxTCzbrMQXtSe5oN0Wjvm9V7QTQGW3GZl9ubgAVdmRBIkXDyRkVf8Z2sxt8
	 Ewf3TWJ04+7bH4mYJnCSt4Aw8cPwITWsxEYCFLeiqVIm2kAuqn7VVsx4z9jBvCIPTm
	 IxwV0lktqGb0A==
Message-ID: <sashiko-outbox-276445@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v6 33/36] bpf, preload, oomd: support runtime
 disable via enabled parameter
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
In-Reply-To: <ee9bd9c7dce7aee91e314e7f44480b6f3088fe13.1797549893.git.bgardon@google.com>
References: <cover.1797549893.git.bgardon@google.com>
 <ee9bd9c7dce7aee91e314e7f44480b6f3088fe13.1797549893.git.bgardon@google.com>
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
Date: Fri, 18 Dec 2026 00:00:38 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] bpf: init error paths leave state.enabled true after teardown
  in oomd preload
- [Medium] bpf: psi_teardown() skips raw_tp detach and defers link_idr
  release
- [Low] bpf: missing kernel-parameters.txt update for writable oomd
  enabled params
--

commit e45f253204fe312947116fa3c591a1326a7659b9
Author: Ben Gardon <bgardon@google.com>

bpf, preload, oomd: support runtime disable via enabled parameter

This commit makes the enabled module parameter writable on the three
built-in BPF OOMd loaders so an administrator can disable and tear down
each policy at runtime.

> diff --git a/kernel/bpf/preload/bpf_preload_oomd_psi.c b/kernel/bpf/prelo=
ad/bpf_preload_oomd_psi.c
> index f7878877c7a88..0d8c26386115c 100644
> --- a/kernel/bpf/preload/bpf_preload_oomd_psi.c
> +++ b/kernel/bpf/preload/bpf_preload_oomd_psi.c

[ ... ]

> @@ -41,24 +39,35 @@ static struct bpf_preload_map_ops psi_preload_ops =3D=
 {
>  	.num_maps =3D 4,
>  };
> =20
> -static void free_maps(void)
> +static void psi_teardown(void)
>  {
> +	if (maps_registered) {
> +		bpf_preload_maps_unregister(&psi_preload_ops);
> +		maps_registered =3D false;
> +	}
> +	oomd_preload_detach_and_put_link(&tp_link);
> +	oomd_preload_put_map_uref(&wq_map);

[Severity: Medium]
Does psi_teardown() actually detach tp_link when userspace holds a
reference to it?

tp_link uses bpf_raw_tp_link_lops, which has no .detach callback and
only unregisters the probe in .release when refcnt hits zero.  If
userspace holds an fd via BPF_LINK_GET_FD_BY_ID, bpf_link_put() never
reaches zero and oomd_psi_avgs stays attached after enabled flips to N.

Even without an external reference, bpf_link_put() defers
bpf_link_free() to system_wq, so the tracepoint can still run after
wq_map's uref is dropped and the link_idr entry for both tp_link and
policy_link is not guaranteed to be freed when the sysfs write returns.

[ ... ]

> +DEFINE_OOMD_PRELOAD_STATE(psi_state, psi_teardown);
> +module_param_cb(enabled, &oomd_preload_enabled_ops, &psi_state, 0644);
> +MODULE_PARM_DESC(enabled, "Attach built-in BPF OOMd proactive PSI trigge=
r at boot (default: 1; write 0 to disable and detach)");

[Severity: Low]
Should Documentation/admin-guide/kernel-parameters.txt be updated for
bpf_preload_oomd_psi.enabled, bpf_preload_oomd_reactive.enabled, and
bpf_preload_oomd_threshold.enabled?

All three CONFIG_BPF_PRELOAD_OOMD_* options are built-in bools, and
their kernel-parameters.txt entries still describe only boot-time
control without the new runtime sysfs disable behavior and one-way
restriction.

[ ... ]

> @@ -128,10 +138,11 @@ static int __init bpf_preload_oomd_psi_init(void)
>  out:
>  	oomd_psi_bpf__destroy(skel);
>  	if (err) {
> -		oomd_preload_detach_and_put_link(&tp_link);
> -		free_maps();
> +		psi_teardown();
>  		pr_warn("failed to attach PSI OOM trigger: %d\n", err);
>  	}
> +	psi_state.initialized =3D true;
> +	mutex_unlock(&psi_state.lock);
>  	return err;
>  }
>  late_initcall_sync(bpf_preload_oomd_psi_init);

[Severity: Medium]
Should psi_state.enabled be cleared to false on this error path (and
similarly in bpf_preload_oomd_reactive_init() and
bpf_preload_oomd_threshold_init())?

Because these are built-in late_initcall_sync() functions, a non-zero
return does not remove the sysfs enabled parameter.  Leaving
state.enabled true after teardown makes reads falsely report Y, writes
of 1 return 0 instead of -EOPNOTSUPP, and writes of 0 run teardown again.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797549893.gi=
t.bgardon@google.com?part=3D33
