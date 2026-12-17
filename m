Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797551367;
	b=SgiivDTEmN7sAA1y7aVC60yDSFMGycKmaOBUfL8ikPZJtydSlyUkWe6+osg62pR0Rb56
	 mMD0bayOP2qpT1K+jIr4iqm5FEb47nFBm3Bym4tq20eI2vLdDxXErZp9tfrpzm0l1lcIW
	 ke0eqCYv8zXi5BP/qD3hJoB2SCCkubChRO+rhor1rlwsMiUlMUE/SLhvFeFrR6oACnO1C
	 aVrDWoAmqzn9XfhumqJqigkCzrflccw6FjrBLNEUk6fCwTvcG/nmZ4SzT14b+kxWZrQ65
	 CHBHxRdd5Sy/q7U3RbQkyTJT6kJ48wY/INfQPp7UsUamn9W4j2gKposlbnWDIUifrqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797551367;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=OTsKHPS4t5WkexpUbal+bp+sNjjGOyn7yHyKa2dKQuw=;
	b=AER0/mlpcBgCUypLPHdYTWpbNdo06I0u7hbL3IMYcuiasVClkRur42gVY08X9+PYsHoe
	 Xa9pPhccxWcm9FJZRU8Er+13ShMB10XS2HOFqzjEpzk7IRx7vfE9JYOMQJjr7e87WGpVc
	 YlnO5r09bLMooqc+8iThBkGIajnknErpj0v07Rlr02zqsacK3W5rHjDtIsXMfW3MHLsAV
	 C+Yr6k/WCEI5PKVhwzdDwJuq8SUZI/wuoIli8rYabiKArFk/Tn6Y4f+8ltyxLWFpJRLMf
	 be1UqmkCpjDzZlnaO1PlDtMGrbfPDBfv1UUrrDmc4LrjimfkFSLXxq2nP0I9wkLmnmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QfNFhGws;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32C5E606A31D
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 23:49:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QfNFhGws
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5A9E91F000D9;
	Thu, 17 Dec 2026 23:49:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797551366;
	bh=OTsKHPS4t5WkexpUbal+bp+sNjjGOyn7yHyKa2dKQuw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QfNFhGwsDYuScQ3kWRZMmjfLK6JA33c7zc403dxYS7Q2PUxHbf9sCAOkRI1fEBWyu
	 WK9nU1NdnIAwOduLokzHnnMOTE/CoIsCy3nVv2D5W87aW41t5dJshJpDtA4ozRXK0x
	 ftTHlc+g3QfVnTHjtZCH6iwiR6SNBtq7l6J0EM1Ip4L19mU9Hx+udg8rJQ2qKqPB9y
	 LP7v9mZRbgnzIkSmIa1z7itMhORcjjUWOaUm0pTCIxXPrHtzZTPQfUeDWRS7RQXHVT
	 I3dao/chYegPHjBjItSPCNA/ZqZLp1aSjOPW7vnuyKtIKnMBAlkJHXpZkU/vvO0ChQ
	 uacKt3Vk0I9CA==
Message-ID: <sashiko-outbox-276409@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v6 03/36] bpf: add is_kfunc_allowed() hook to
 struct bpf_verifier_ops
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
In-Reply-To: <237811ec7c4d4f119919a522e4485725987a93c9.1797549893.git.bgardon@google.com>
References: <cover.1797549893.git.bgardon@google.com>
 <237811ec7c4d4f119919a522e4485725987a93c9.1797549893.git.bgardon@google.com>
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
Date: Thu, 17 Dec 2026 23:49:20 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] bpf: landing pads bypass is_kfunc_allowed() in multi-entry
  programs
--

commit 0c65b370d3cbf830e9842e61ab0ef10a8033c0c4
Author: Ben Gardon <bgardon@google.com>

bpf: add is_kfunc_allowed() hook to struct bpf_verifier_ops

This commit adds an is_kfunc_allowed() callback to struct bpf_verifier_ops
so struct_ops programs can enforce a kfunc allowlist, and tags dual-mode
sleepable kfuncs with KF_SLEEPABLE in sleepable contexts.

> diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
> index 81ad79307b777..76a2328469b5d 100644
> --- a/kernel/bpf/verifier.c
> +++ b/kernel/bpf/verifier.c

[ ... ]

> @@ -16100,7 +16129,9 @@ int bpf_fetch_kfunc_arg_meta(struct bpf_verifier_=
env *env,
> =20
>  	/* The analyses of the code are for all main progs. check_kfunc_call() =
asks for each. */
>  	if (!kfunc.flags ||
> -	    (env->main_cnt =3D=3D 1 && !btf_kfunc_is_allowed(kfunc.btf, kfunc.i=
d, env->prog)))
> +	    (env->main_cnt =3D=3D 1 &&
> +	     (!btf_kfunc_is_allowed(kfunc.btf, kfunc.id, env->prog) ||
> +	      !ops_kfunc_is_allowed(env, kfunc.btf, kfunc.id, *kfunc.flags))))
>  		return -EACCES;
> =20
>  	meta->kfunc_flags =3D *kfunc.flags;

[Severity: Medium]
Can unwinding landing pads in multi-entry programs bypass
ops_kfunc_is_allowed()?

Multi-entry struct_ops programs share subprograms with env->main_cnt > 1
via can_share_subprogs().  When env->main_cnt > 1, bpf_fetch_kfunc_arg_meta=
()
skips both btf_kfunc_is_allowed() and ops_kfunc_is_allowed(), relying on
check_kfunc_call() and valid_for_main() to enforce per-entry allowlists.

However, unwinding landing pads synthesize release and critical-section
kfunc calls and check permission solely through get_release() in
kernel/bpf/pads.c, which calls bpf_add_kfunc_call() and
bpf_fetch_kfunc_arg_meta().

Neither bpf_add_kfunc_call() nor btf_find_release_kfunc() checks
ops->is_kfunc_allowed(), and the settled calls are emitted after
verification by bpf_insert_sites() -> collect_pads() -> emit_pad() without
passing through check_kfunc_call() or valid_for_main().

A multi-entry struct_ops program with an unwind or cancellation site can
therefore emit and execute release or critical-section kfuncs rejected by
ops->is_kfunc_allowed(), violating restrictive locking or sleepability
invariants.

Since check_pass() settles landing pads after do_check_main() has restored
enter_main(env, 0), get_release() would need to validate synthesized kfuncs
against all main entries that can reach the pad rather than only env->prog.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797549893.gi=
t.bgardon@google.com?part=3D3
