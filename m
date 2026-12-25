Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798205490;
	b=gdKSPVQmY0X/FUiiaq/mx4aaTtMEZsqQN2nXP3SB2c++4cLD/gGXAGJEFVGTstaxjmSo
	 bu01nMCd7D0C34UBKOHyT2rX5Cm94chrBBIbVmGFT+jon35R3sCwaajm/ZCt8E3Rk9YeP
	 cSnVp9nYOWOm7yaPyheodrF3P1hNYf37o1B7IcTDuhSLwKyakExUEQzaETsnMFyBjuP6d
	 NIGMnkV+hc64lUYe9eV+ZPozauBpA59o0GFyhZkdvfqKVr0/Eq3YdzNtQYar8vKK/QqQQ
	 uW3waXvAgEadnKLSpfXNTwNlqjy7zggE4RnAe1SHzC/XvplhWyJ+iL4RkufpUzFfuPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798205490;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=9J008ZgsQALrDQAXtOsie6Rjej7FS4ofMoBVGjwosm8=;
	b=5TOaMQUfj8drpOk7+Qr7taJ0XhOdB83lpkO/LNYwZVRf6wZM56lBGQOI/QUzVX1ymQlf
	 JAthLmvKp6QxUy1uoR2y+cc0nkNtl7IDEKHMAZ1/mRaj6HQ11IVPgY/+ujd/N/+Ye5/fT
	 7sVA52ROnz1lCBrRdEoQ16UBVtvmt+22IfuRZqUrfaaBYpWXEZFPLpyu0w+OPpbCUGOsr
	 8xZtrYE00VR7oymaiUuGNVAsyi0/aHq6lTfXjdPtssK2ITpDitXWpSLx8S3yKwsrWR8sj
	 86G5F97wR5uI1LWWGLHd/tOw2m5K2G7SAxOLaBr/Lh3MrlFCjzbmWdJc2fM8A9Nc6pQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X1mQScZ9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 023F8606A31A
	for <bpf@vger.kernel.org>; Fri, 25 Dec 2026 13:31:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X1mQScZ9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 679071F000D9;
	Fri, 25 Dec 2026 13:31:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798205489;
	bh=9J008ZgsQALrDQAXtOsie6Rjej7FS4ofMoBVGjwosm8=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=X1mQScZ9bGjQwTIBzqi3ht9yYNnlW+HYIOI5TVUUbNVAqbayyvRLfSHrQmmyOdZvg
	 lftjCpHf1B2RTyh5R4Y8ygvYge+E1I5SyP1rG2cd+QQ/TcNX9CKz5jhx8HcmfvSvku
	 eRG6vy34+kiDtoEzC6ikTC26RbvRXzsDR+KPx892pF83UEe+okCbLJvH87w/453oHx
	 MF0f7ILxUswYVgluuLPPLWlBzErrVbsrRTYyWsFb2qmb3al4p333TxKm8gfPtBGJu9
	 vFihcc/7GKmwRw1cPY8iFCNkKc6poW3iCyIPuJPv++PMsAIhOPC5lOO667eNcbH7DK
	 Ff6CRbpJswVXg==
Message-ID: <sashiko-outbox-288281@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next 03/15] bpf: Compare packet pointers with a
 64-bit jump
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sebastian Drazsky" <sebastian@sebastiandrazsky.com>, bpf@vger.kernel.org
In-Reply-To: <20261225130949.55536-4-sebastian@sebastiandrazsky.com>
References: <20261225130949.55536-1-sebastian@sebastiandrazsky.com>
 <20261225130949.55536-4-sebastian@sebastiandrazsky.com>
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
Date: Fri, 25 Dec 2026 13:31:26 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] bpf: widen_pkt_jmp32() speculative widening reverted by later
  main prog
- [Medium] bpf: widen_pkt_jmp32() speculative mutations not rolled back
  on nospec
- [Medium] bpf: widen_pkt_jmp32() checks coarse sub->proven in
  multi-entry loads
- [Medium] bpf: widen_pkt_jmp32() mutates insn state during
  run_path_sensitive()
- [Medium] bpf: sticky aux->number_jmp32 poisoned across passes in
  widen_pkt_jmp32()
--

commit 7ce02d6e06fee496a1e8d8eddc46741db08ff189
Author: Sebastian Drazsky <sebastian@sebastiandrazsky.com>

bpf: Compare packet pointers with a 64-bit jump

This commit widens 32-bit conditional jumps (BPF_JMP32) to 64-bit jumps
(BPF_JMP) when both operands are packet pointers, reverting to 32-bit and
repeating the pass if another path reaches the jump with non-packet operand=
s.

> diff --git a/include/linux/bpf_verifier.h b/include/linux/bpf_verifier.h
> index 7a59e737e0c08..437287a6407bb 100644
> --- a/include/linux/bpf_verifier.h
> +++ b/include/linux/bpf_verifier.h
> @@ -1366,6 +1366,9 @@ struct bpf_insn_aux_data {
>  	u32 acquires:1; /* a reference or a lock */
>  	u32 releases:1;
>  	u32 fault_full:1; /* an access to arena: its plan records every state */
> +	/* for widen_pkt_jmp32() */
> +	u32 pkt_jmp:1; /* a 32-bit jump that is a 64-bit jump now */
> +	u32 number_jmp32:1; /* a 32-bit jump that has to stay one */

[Severity: Medium]
Can an imprecise early pass poison aux->number_jmp32 for all later passes?

On pass 0 before env->err is set, an imprecise state (for example from
join_reg() turning mismatched register types into NOT_INIT, or
fork_stack_load() leaving a spilled packet pointer as SCALAR_VALUE under
allow_ptr_leaks) can reach widen_pkt_jmp32() with !pkt and set number_jmp32.

Because number_jmp32 sits outside struct bpf_insn_fixups and is never clear=
ed
by restore_snapshot() or bpf_flow_new_pass(), later higher-precision passes
keep widening disabled even when only packet pointers reach the jump.

That causes programs relying on widening for packet bounds to be rejected, =
or
leaves accepted programs with a 32-bit jump that miscompares across a 4 GB
boundary.

[ ... ]

> diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
> index 410131e5eee42..b84cd6b3b1fcb 100644
> --- a/kernel/bpf/verifier.c
> +++ b/kernel/bpf/verifier.c
> @@ -20194,6 +20194,48 @@ static int cut_range(struct bpf_verifier_env *en=
v, const struct bpf_insn *insn,
>  	return 1;
>  }
> =20
> +/*
> + * __sk_buff->data is a u32 for the compiler. It knows that the upper ha=
lf is 0 and can use a
> + * 32-bit jump for
> + *	if (data < data_end)
> + * The registers have pointers, so make it the 64-bit jump that the prog=
ram means.
> + */
> +static int widen_pkt_jmp32(struct bpf_verifier_env *env, struct bpf_insn=
 *insn)
> +{
> +	const struct bpf_subprog_info *sub =3D &env->subprog_info[cur_func(env)=
->subprogno];
> +	const struct bpf_reg_state *regs =3D cur_regs(env);
> +	struct bpf_insn_aux_data *aux =3D cur_aux(env);
> +	bool pkt =3D BPF_SRC(insn->code) =3D=3D BPF_X && BPF_OP(insn->code) !=
=3D BPF_JSET &&
> +		   reg_is_pkt_pointer_any(&regs[insn->dst_reg]) &&
> +		   reg_is_pkt_pointer_any(&regs[insn->src_reg]);
> +
> +	/* An unproven insn can have made the operand. The pass fails, the next=
 one looks again. */
> +	if (!pkt && env->err)
> +		return 0;

[Severity: Medium]
Should widen_pkt_jmp32() avoid mutating insn->code and aux flags when
env->path_sensitive is set?

After a failed pass, find_failing_path() -> run_path_sensitive() clears
env->err, explores guessed or infeasible paths, and never checks
env->faults_late to restart.  A probe hitting a BPF_JMP32 here continues wi=
th
mixed 64-bit/32-bit semantics, and log_failing_path() can diverge on replay.

Because restore_snapshot() does not restore insn->code, aux->pkt_jmp, or
aux->number_jmp32, those mutations also survive into later real passes, whe=
re
a spurious number_jmp32 blocks widening or a spurious pkt_jmp in a
sub->proven subprogram causes a real scalar path to fail with -EINVAL.

> +	if (aux->pkt_jmp && !pkt) {
> +		/* the 64-bit jump is what an earlier pass or main prog is proven with=
 */
> +		if (env->has_good_pass || sub->proven) {
> +			verbose(env, "jump at insn %d compares packet pointers for some progr=
ams only\n",
> +				env->insn_idx);
> +			return -EINVAL;
> +		}

[Severity: Medium]
Is sub->proven too coarse here to tell whether an earlier main program reli=
ed
on this jump being widened?

check_proven_mains() sets sub->proven =3D aux[sub->start].seen, which is tr=
ue
whenever main0 entered the shared subprogram even if it never executed this
BPF_JMP32 instruction.

If main1 then visits the jump on a packet-pointer path first (setting
aux->pkt_jmp) and later on a scalar path, sub->proven rejects main1 with
-EINVAL instead of reverting the jump to BPF_JMP32 and repeating main1's
pass.

That is a regression for valid multi-entry programs accepted before this
patch, and makes acceptance depend on path traversal order.

> +		/* A path has numbers here. Repeat the pass, and leave the jump as it =
is. */
> +		aux->pkt_jmp =3D false;
> +		aux->number_jmp32 =3D true;
> +		insn->code =3D BPF_JMP32 | BPF_OP(insn->code) | BPF_X;
> +		env->faults_late =3D true;
> +		return 0;
> +	}

[Severity: Medium]
Can a later main program silently revert a 64-bit jump that an earlier main
program relied on along a speculative path?

If main0 enters a shared subprogram S only on a speculative state,
sanitize_mark_insn_seen() does not set aux[sub->start].seen, leaving
sub->proven false in check_proven_mains().  widen_pkt_jmp32() still widens
the jump on that path, letting main0 prove speculative bounds without nospe=
c.

When main1 runs with env->has_good_pass reset to false and enters S
non-speculatively with scalars, both checks are false and widen_pkt_jmp32()
reverts insn->code back to BPF_JMP32 without re-verifying main0.

The JITed program then executes main0 against a 32-bit jump with no nospec
barrier, allowing a speculative out-of-bounds read past skb->data_end if the
packet pointer wraps a 4 GB boundary.

[ ... ]

> @@ -23292,13 +23334,15 @@ static int do_check_block(struct bpf_verifier_e=
nv *env, int prev_insn_idx)
>  		if (err)
>  			return err;
> =20
> +		if (bpf_insn_is_cond_jump(insn->code))
> +			err =3D widen_pkt_jmp32(env, insn);
>  		bpf_equations_before_insn(env);
>  		held =3D held_cnt(state);
>  		from_unproven =3D reads_from_unproven(env);
>  		fixups =3D insn_aux->fixups;
>  		prog_requirements =3D get_prog_requirements(env);
>  		env->no_report =3D state->speculative;
> -		err =3D do_check_insn(env, &do_print_state) ?: bpf_equations_after_ins=
n(env);
> +		err =3D err ?: do_check_insn(env, &do_print_state) ?: bpf_equations_af=
ter_insn(env);

[Severity: Medium]
Are widen_pkt_jmp32() mutations rolled back when a speculative path fails in
do_check_insn() and is dropped by nospec_ends_path()?

widen_pkt_jmp32() runs on speculative states before fixups is saved and
before do_check_insn() validates operands, while nospec_ends_path() only
restores insn_aux->fixups.

In a sub->proven subprogram, a discarded speculative path with wrapping
packet pointers can set aux->pkt_jmp and rewrite insn->code to BPF_JMP befo=
re
check_cond_jmp_op() returns -EACCES, causing a real scalar path to fail with
-EINVAL.

Conversely, a discarded speculative path with NOT_INIT or scalar operands
leaves aux->number_jmp32 permanently set, disabling widening on real
packet-pointer paths.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225130949.5553=
6-1-sebastian@sebastiandrazsky.com?part=3D3
