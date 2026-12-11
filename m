Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797032732;
	b=e5WN/DXzOcujIRdgXQr4zZG72WBjUG83HU3GCpHIEML7ucxcx0j6OAcBgBGlHocy1mug
	 eMcqMJLMcNQgjqBI3y+lEZEB+MzC2mIA2e0i6Liy8RvqyUdNIYuxB7400ut81e82LOjfF
	 mhN+rzqt9AEYunfPDJxtaVkWYQCE+IgdX/QN59FHR4DW1eE98WwbYT10gip6HeDNG63Zi
	 iNTYyVzUfCWyUfOh0BVdZ/gRV5LW3f0ZmdBdlQqaWpbsufXYRv/vImqBdoJZnJh5S8dO8
	 ph6Gm7L4FwW+bmhtOYv+BfdR2Vk+vze593OAixvIheTsTBhTD4Pdx8mkjJPlLJ90ClQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797032732;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=crgCxv91+UTflOu4Y0WHFfz/PSSl+5Pc7ARMOYfHcFk=;
	b=utCspfSvEBZD3+WaRRqhuC2JG8mWiuAxeueqTcFU65TWi014GFkEBftDaxvoSRUoh2nQ
	 6bBHOCIdpLixt46+074JxCS8byOWn+XWcr+QkzOvCdNp9yX1IrQv+jS9ElMNgy4KQTQVn
	 kVnaur7i/9dX6XYi1EoULd2L2H4C1pSORmSKnxHuCFRxQhZ/cYm/hPtIx9mACuPdFrOi9
	 Iprv+0DmPyZQH2uPalOKgG8KvAx/j1Joh/PbrElJzHuq4HPLRGg7EkmqAFfgtIDovdUnr
	 2qSN3rFsPTAP3ueGSAz5r6u5ed91jl99TYZCQsMIwO3uov7vG5UrNbADAhzvjBsfFZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g4cdn474;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E512606A31D
	for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 23:45:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g4cdn474
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CBF0A1F01567;
	Fri, 11 Dec 2026 23:45:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797032731;
	bh=crgCxv91+UTflOu4Y0WHFfz/PSSl+5Pc7ARMOYfHcFk=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=g4cdn4745okAwAhEx7fbmOAEBFTOlQfShYU0aZv0rK8+7Yk3ohMqlLCkcab0i153+
	 7/zTaKadWElPd1qnbvHYsqlMJjYY8l+fC2SAWs9i2YOXjggqQEdhAzFsjyN17rx8LQ
	 w8mTX76ref9NJpC/1vRQS01gUa+FS0Pr2qaGjB4hFD6EfG+G6UCmjlaNw7+p9Zx27u
	 ODBcdPJJr2828mYfLq2xdjO/K36APt0jR4sV3vzZ71AiMXSKonssa32oyKrR0GPd8o
	 FdM+cvHQy45zU9qtP/BrQxcLr1d2P0I/Nm+o/6fY0oqi6qwnMzFjhiXI6XvmeMV+1+
	 KVtICvaEtLt0Q==
Message-ID: <sashiko-outbox-264738@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next 2/2] selftests/bpf: Test a misaligned atomic on
 PTR_TO_MEM
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>, bpf@vger.kernel.org
In-Reply-To: <20261211233127.703146-2-alexei.starovoitov@gmail.com>
References: <20261211233127.703146-1-alexei.starovoitov@gmail.com>
 <20261211233127.703146-2-alexei.starovoitov@gmail.com>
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
Date: Fri, 11 Dec 2026 23:45:30 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] bpf: mark_may_goto_mod_ref() misses maybe_misaligned atomics
  in subprogs
--

commit a31eafe049a303d2c4768d63c0487e499a143f8a
Author: Alexei Starovoitov <ast@kernel.org>

selftests/bpf: Test a misaligned atomic on PTR_TO_MEM

This commit adds a BPF verifier selftest that passes a misaligned pointer
to a global subprogram performing an atomic_fetch_add on PTR_TO_MEM.

> diff --git a/tools/testing/selftests/bpf/progs/verifier_xadd.c b/tools/te=
sting/selftests/bpf/progs/verifier_xadd.c
> index 7bde3da2f36ed..f5c8b7d339b10 100644
> --- a/tools/testing/selftests/bpf/progs/verifier_xadd.c
> +++ b/tools/testing/selftests/bpf/progs/verifier_xadd.c
> @@ -26,6 +26,28 @@ __naked void xadd_w_check_unaligned_stack(void)
>  "	::: __clobber_all);
>  }
> =20
> +char buf[128] __attribute__((aligned(64)));
> +
> +__noinline int fetch_inc(__u64 *p)
> +{
> +	__u64 val =3D 1;
> +
> +	if (p)
> +		asm volatile ("%[val] =3D atomic_fetch_add((u64 *)(%[p] + 0), %[val]);"
> +			      : [val]"+r"(val) : [p]"r"(p) : "memory");
> +	return val;
> +}

[Severity: Medium]
Does mark_may_goto_mod_ref() miss aux->maybe_misaligned for subprograms
like fetch_inc() when called from a timed may_goto loop?

In commit "bpf: Recover from misaligned atomics on PTR_TO_MEM", clearing
the may_goto counter on fault is gated on may_goto_in_reg in arm64
add_exception_handler() and x86_64 may_goto_clear_cnt().  However,
mark_may_goto_mod_ref() does not check aux->maybe_misaligned:

kernel/bpf/fixups.c:mark_may_goto_mod_ref() {
    ...
			/* A report clears the count. So does a fault in arena that is skipped. =
*/
			if (insn_is_jit_may_goto(insn) || aux->may_dump_stack ||
			    (is_arena_access(insn) && !aux->fault_unwinds &&
			     !bpf_is_unwind_goto(insn + 1)))
				cg->marks[s] |=3D MAY_GOTO_MOD;
    ...
}

Because a subprogram whose only may_goto-clearing instruction is a
maybe_misaligned atomic never gets MAY_GOTO_MOD,
bpf_insert_may_goto_spills() leaves may_goto_in_reg false and faults never
clear the loop counter.

A timed may_goto loop calling such a subprogram can then trigger up to
BPF_MAX_TIMED_LOOPS (65,535) consecutive alignment traps and stack dumps
per clock check, risking multi-second CPU stalls or softlockups.  Checking
aux->maybe_misaligned in mark_may_goto_mod_ref() would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211233127.7031=
46-1-alexei.starovoitov@gmail.com?part=3D2
