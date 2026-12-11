Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797033006;
	b=0sjj70aXRBQHjrykzKvvxyhDwIOo9OQB1v46KzLJc7nZXYAt4at2h5pv0aurwmCigg/u
	 FlwBpq3Ld30WZbFlJbtn76+9Sr9kNNqykts6QBzrT2V+GRDyBQ5Sn3sT2n9hcnZJxqrpZ
	 dU6o3XKT+E7f+MWwaL9BRz59sHEdsU9MkJ3JDNxWHsda2e56ymEZz6hXiyAvkJacJajxx
	 5f43MbuFR905mX18j3tnNTjBJiPzsHZqrkGYAhWfPxdvswxy6A5w7xmFigigtYDB3wp5W
	 CtmANtvZ6+9mdzjd3wWoJVspCdO5hIkPYRE/SP5o5Y6n7ReppPXlWyCns/wg2MsROkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797033006;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=04JXf5xnaS9kbDIr2bWh2rt45DghNarij8gbp5TiQds=;
	b=CFLbYRXiDAh4SZE1n3slbZmBA9lNpJRykadXoXktxdsZ17d8Qq9b9lLvgAndVntLMu/L
	 RJmAlRhSPZKsfZk711iQHhe8u0bfMTi0AkQfC+hmbOESGRTQ+vLjeXXIyG4DL6RUiXznj
	 6jGKXU3GxsWO2DYTOkiXwx6N029DirB3P0KNIrIFNkVD5qU3KgiiqlZj2jqQBajd7KUIw
	 WFQl3S+3IDTnpzIB15iEoHHP87+kckT08MXIlKvy+tGFQuciT0opzaWPgpjrq5zAfaVR+
	 l4h4sJenjS0Hp4OHU6K6gWp35pt2Fi5bRvv/SvCK3qBv5gndvvN7IlfLnZYj0x6HEJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NTuo0oWi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E7CE606A325
	for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 23:50:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NTuo0oWi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1672A1F01566;
	Fri, 11 Dec 2026 23:50:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797033006;
	bh=04JXf5xnaS9kbDIr2bWh2rt45DghNarij8gbp5TiQds=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=NTuo0oWi9yy0UeC5YsQff1aeUNkkmJ5bdHM0fQS4LldCtyOlC0txD/U1aTzYZvAmE
	 kPzXewHFlNWPTEYtdp/ILHDhH1VQKQYrstG0oAiRKwg5K5YUfQKmCgRX4nzgcCEI77
	 10zdgDd6/9S6oikOfLUx01l9ZOaTj7mjreryWhNmKu7TZ3PzD3AdPsQ7AgCbE3HZmj
	 kEexukOuO9yncWZYlXbSQ1sLgP2FoRKg4dMgAYh8Up6Rvj0yOD0sbyKA7nKC84j8jl
	 cUbIwozhO0NetbHIGO+WvM/vyrDo8f05VWdBRQy3nVzyGQyx1csiKFfIDNBkO2uj+9
	 z7lln7XDhp3Mg==
Message-ID: <sashiko-outbox-264748@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next 1/2] bpf: Recover from misaligned atomics on
 PTR_TO_MEM
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>, bpf@vger.kernel.org
In-Reply-To: <20261211233127.703146-1-alexei.starovoitov@gmail.com>
References: <20261211233127.703146-1-alexei.starovoitov@gmail.com>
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
Date: Fri, 11 Dec 2026 23:50:05 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] bpf: mark_may_goto_mod_ref() omits maybe_misaligned atomics
  in subprogs
--

commit 68a56bcfeab7108646f94e87f04a7fe671c8c16d
Author: Alexei Starovoitov <ast@kernel.org>

bpf: Recover from misaligned atomics on PTR_TO_MEM

This commit marks potentially misaligned PTR_TO_MEM atomics in the verifier
and adds exception table entries for them in the arm64 and x86-64 JITs so
faults are skipped and reported to the program stream instead of crashing.

> diff --git a/arch/arm64/net/bpf_jit_comp.c b/arch/arm64/net/bpf_jit_comp.c
> index 0b4c2d5601eab..ccab2abda0b8d 100644
> --- a/arch/arm64/net/bpf_jit_comp.c
> +++ b/arch/arm64/net/bpf_jit_comp.c

[ ... ]

> @@ -1821,6 +1841,12 @@ static int add_exception_handler(const struct bpf_=
verifier_env *env,
>  	}
> =20
>  	ex->type =3D EX_TYPE_BPF;
> +	if (misaligned) {
> +		ex->fixup |=3D BPF_FIXUP_ATOMIC;
> +		ex->data =3D ctx->idx - idx;
> +		if (ctx->prog->aux->may_goto_in_reg)
> +			ex->fixup |=3D BPF_ARENA_MAY_GOTO;
> +	}
> =20
>  	ctx->exentry_idx++;
>  	return 0;

[Severity: Medium]
Can prog->aux->may_goto_in_reg be false here (and in x86-64 ex_handler_bpf(=
))
for a non-main subprogram that only has a maybe_misaligned atomic?

mark_may_goto_mod_ref() does not check aux->maybe_misaligned:

kernel/bpf/fixups.c:mark_may_goto_mod_ref() {
	...
	/* A report clears the count. So does a fault in arena that is skipped. */
	if (insn_is_jit_may_goto(insn) || aux->may_dump_stack ||
	    (is_arena_access(insn) && !aux->fault_unwinds &&
	     !bpf_is_unwind_goto(insn + 1)))
		cg->marks[s] |=3D MAY_GOTO_MOD;
	...
}

Without MAY_GOTO_MOD, insert_subprog_may_goto_spills() leaves may_goto_in_r=
eg
false on subprograms and omits task-slot spills/fills for callbacks and
indirect callees.  Both arm64 add_exception_handler() and x86-64
may_goto_clear_cnt() then skip clearing the trip count on fault.

If a timed may_goto loop calls a global function like inc(u64 *p) with an
unaligned pointer, the loop can take up to BPF_MAX_TIMED_LOOPS consecutive
traps and stack dumps before may_goto checks the clock.  Marking subprograms
with maybe_misaligned BPF_STX insns in mark_may_goto_mod_ref() fixes this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211233127.7031=
46-1-alexei.starovoitov@gmail.com?part=3D1
