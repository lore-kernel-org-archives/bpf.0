Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797528306;
	b=r6ki84upeRm1qiR1YpCRV657mvMnTEI+7mXeVHowd4YUvGr5RVrrbeqKLHzrt1eNaFc3
	 Aej9iSUtuppeOWuqV8tAWa+8CQAMN2MYiM0wTHIIeVlRtLgMsrYJq5V5twP4WPwrMGGeC
	 m6lPWpH9maiFBVuh/vvckmYlLhsEl0AfdD5/Cqb3OWWJyFmAqSI8DrdTcHejz/cWkQDY1
	 Y0UwMfv8m7NUEUAgCh4KEeCmiMyVqYNlYx3aVAVSEGQo39JXH1+L2N1DOE3sle1cWniet
	 f6NL1c1VttWcAdSDVwPPnJ89TOCTJqkOP2mB2dZBv11MxdQ2chGgBwDmkIucssSaGAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797528306;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=BoFsYSoDYNfXWcW1XB+Wmz+0Mtvy+H3ZX00uEzHlUSg=;
	b=IiGqxr8wcshDLuv1kJwnF3cT6K0gpYxlr9v4SIlGtCVT0xHhwPXS7OfSBZdAeobUJuvH
	 Qdy6Y53N9JWJwjD96Dx8neCT2bEJLROwQr5ug5D2caRp4O1fGdVumO6Yqi690ltlwExUg
	 WLYT6dLE1S3688bj6AEePBApVK+wqPLPGzvuuHJkwogkDVKqXHybYiJn8D/jrOPiCHKWw
	 yvp739UHdty1sHWj5vpdWcxnmWEqqg0ceLjtDR90HVcwuNBu5DD9KBPN7adsZc+Lr9e31
	 X0fKwZ52OL+c2QjfdCOuKWLoWRLJqsnhCMKhKR0kHurbMy+swa2dl8eDGj1zhdvQmuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fSdAbJAU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5888E606A339
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 17:25:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fSdAbJAU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CE5F81F000DA;
	Thu, 17 Dec 2026 17:25:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797528305;
	bh=BoFsYSoDYNfXWcW1XB+Wmz+0Mtvy+H3ZX00uEzHlUSg=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=fSdAbJAUqgzDdION2WrsAXyoq1FoMFinZRiglq+o8pT7dTTzFghUX4QFJMlLx1jgf
	 wSQpBfy1K2934aLbxx6heD7ZaL3g41TRQPg0Of5oRBHo7nJeBFWmKGH+0vqRi1R1kU
	 LSysAsXMWGhGlGOTZuAsFq5pvWuHmxR9q9dSpT5GJDGBFRU8cuMV2EIuytNzEE/C6N
	 SglUbFG9FPbNvqlpP6Y2Mna2q94PUs+eziO0ifinfis9v3r795yEv1dmhS4x5R0z6C
	 LcleLjUPMzO74H55KM9tfkYVhv1z2TS4q1HBUjtDT02tKOuj7L9rrvqxmObVIURA89
	 LTqoWuipakbUw==
Message-ID: <sashiko-outbox-275763@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v1 02/36] selftests/bpf: Exchange a task kptr
 with the atomic instruction
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kumar Kartikeya Dwivedi" <memxor@gmail.com>, bpf@vger.kernel.org
In-Reply-To: <c0add5f483eac3e541c8e60639cd85cef77a57e7.1797527075.git.memxor@gmail.com>
References: <cover.1797527075.git.memxor@gmail.com>
 <c0add5f483eac3e541c8e60639cd85cef77a57e7.1797527075.git.memxor@gmail.com>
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
Date: Thu, 17 Dec 2026 17:25:05 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Critical] bpf: mixed kptr/scalar BPF_XCHG poisons hidden reference
  slot in pads
--

commit db24dc523df137a18956f90aaa585ac9ee50e959
Author: Kumar Kartikeya Dwivedi <memxor@gmail.com>

selftests/bpf: Exchange a task kptr with the atomic instruction

This commit adds selftests covering atomic exchange instructions on task
kptr fields, including ownership checks and landing-pad interactions.

> diff --git a/tools/testing/selftests/bpf/progs/task_kfunc_failure.c b/too=
ls/testing/selftests/bpf/progs/task_kfunc_failure.c
> index 12c8ac6099cae..7c8b42de7d89e 100644
> --- a/tools/testing/selftests/bpf/progs/task_kfunc_failure.c
> +++ b/tools/testing/selftests/bpf/progs/task_kfunc_failure.c
[ ... ]
> @@ -451,3 +516,78 @@ int BPF_PROG(task_kfunc_acquire_after_irq_restore)
>  		bpf_task_release(acquired);
>  	return 0;
>  }
> +
> +struct xchg_slot_value {
> +	struct task_struct __kptr *task;
> +	u64 value;
> +};
> +
> +struct {
> +	__uint(type, BPF_MAP_TYPE_ARRAY);
> +	__type(key, int);
> +	__type(value, struct xchg_slot_value);
> +	__uint(max_entries, 1);
> +} xchg_slot_map SEC(".maps");
> +
> +/*
> + * r9 is an owned task or the current task, as r8 says, so the landing p=
ad of the may_goto at
> + * the end can tell only from a hidden slot whether to release it. The e=
xchange insn releases r7
> + * while r2 holds r7 + 16. The insns that clear the slot of r7 would go =
in front of the exchange
> + * and use r0 as a temporary register, but r0 still points to the map va=
lue there. So the function
> + * gets no hidden slots for references, and the landing pad cannot be bu=
ilt.
> + */
> +/* Only the JITs of x86-64 and arm64 make landing pads. */
> +SEC("syscall")
> +__arch_x86_64 __arch_arm64 __load_if_JITed()
> +__failure __msg("landing pad of may_goto of the program at {{[0-9]+}}: c=
onflict: a resource is held on some paths only")
> +__naked void task_kfunc_xchg_insn_slots(void)

[Severity: Critical]
Does commit "bpf: Allow the atomic exchange instruction on kptr fields"
leave a hole in hidden reference slot handling when a single xchg_64
instruction executes on both a kptr field and a plain scalar field?

When a kptr xchg_64 passes NULL as the source register, check_kptr_xchg()
returns from release_reg() without calling bpf_pad_note_release(), so
sub->no_slots is not set.  It then calls bpf_pad_note_acquire(), which
unlike bpf_pad_note_release() does not exclude non-call instructions:

kernel/bpf/pads.c:bpf_pad_note_acquire() {
    ...
	if (reg < &frame->regs[BPF_REG_0] || reg > &frame->regs[BPF_REG_5] ||
	    (ref->type =3D=3D REF_TYPE_PTR && ref->parent_id) ||
	    (bpf_helper_call(insn) && insn->imm =3D=3D BPF_FUNC_map_lookup_elem) ||
	    !slot_ent(env, &ent, st, ref, reg, false) ||
	    !can_release_under_lock(env, st, frame, &ent))
		sub->no_slots |=3D BIT(group);
	else
		note_acquire(env, sub, env->insn_idx, &ent, reg - frame->regs,
    ...
}

If another path reaches the same xchg_64 with the same PTR_TO_MAP_VALUE
type at a non-kptr scalar offset (such as xchg_slot_value.value),
check_atomic_rmw() takes the scalar path and passes save_aux_ptr_type()
without clearing the pad_note recorded by the kptr path.

insert_slot_stores() -> bpf_pad_insns_after() then emits the hidden-slot
store after xchg_64 unconditionally.  On the scalar path, that stores an
arbitrary 64-bit map value into the slot, and a later landing pad (such as
on may_goto) passes it to bpf_task_release(), corrupting kernel memory.

Disabling hidden slots for non-call instructions in bpf_pad_note_acquire(),
matching bpf_pad_note_release(), would close this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797527075.gi=
t.memxor@gmail.com?part=3D2
