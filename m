Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796102753;
	b=esBELn8s2wbWy5MAI0HnrTUp/3dKmssXXPBcjV3sSiTlNZBTOqM6jOCtRCYCZ8rI8FSU
	 QqCszTqGciKqzEbAq+QJqo6+qYS+eKI2Jo6RFuG5cVkfopTP6r3MncHYcWCj5RmCtxODr
	 RG35NdyHmYYRP71IHdJOIqsP5sRW2oVAPp01XNRPnO3y/b+xCgTVHB85Xtd4sYShPXG3i
	 oOpZKxDl2mxOCKi1NrMUdV0lJ/rSTyfImoW0ppMCZmJfV1Q1aUvTcKEFKHo3k5j4mz3Az
	 W0Hr/Np4VbRlxB0PVxjYhaROrDl8D9fNLyKyY6HpMBDVeF48JbygBm2NDgRSUkqF4kQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796102753;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=X8GlKOAvmwqnTawxlTVI3gPVkAcnMYmUJrteg0+5QC8=;
	b=CkCe6eED2QkYHufN6x/1cDaSIdYrqpxWJvVKgZ6cMQx3DoOeDCF7uW80sPGmpeIKnde6
	 Dhc3NHMVVWvvkmK6UcUZJI0JdtOJHzcimtyxt0RkYaTmCF9Lw53A+z+rprypWTZVDXdPk
	 wL/vF8XlFJ2D03QH1yOqK3Eu6Mk53ITPZ3wuIr0c4GPZxmouJ5KxonE6bxAHsGF3nJfha
	 T55aNhL7J1Ups7mT7suyMk7E5A5TISTCHhz9XIqi3N2t7HUWBnADH+kAI/qehdErmhu6u
	 XoESWWzLLwMX5xf9zzkxLoRHOtdDeNcJZCmoz+igoMNkdDaklknU8nNCbstkZIU1KqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="BqnBYG/r";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8233B606A31A
	for <bpf@vger.kernel.org>; Tue,  1 Dec 2026 05:25:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BqnBYG/r
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9B4421F00893;
	Tue,  1 Dec 2026 05:25:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796102753;
	bh=X8GlKOAvmwqnTawxlTVI3gPVkAcnMYmUJrteg0+5QC8=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=BqnBYG/rUS3uldwsBr//KjYRsqZUf8/030k2DcNgFaAtfyDaCDGzCkGvgoG+S1qtd
	 LQc4hHm+8ASBSmSKTh6C3RDdTdq5Q7SnZKHlGtvpom6wggLQfLma/paoSApuRlueaH
	 spA2iYpEA1xybYYrKfWBtPriSFB/LZWRdZItMMWBBGfSjxQAR/GJ8CCo+qg6kw9AeW
	 G0ZIEpYa+C8kzINRnGTP8UfnjZ8WZ88BWF7aMONHsX00+IAgtJET/3+/tNhg+9PN7A
	 jbg30emWD1iuivLaLmjcp9KDHlbS+fZ3USQqpJgH4ym2UryIdGuzTLepP1KYZdfmQa
	 aPoI65NeQ9ImA==
Content-Type: multipart/mixed; boundary="===============7894550149598978265=="
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <da23c3bb5bbfb07b69c826c5c8172f66d41a55e5eba1ccfd47b71e8eaf3c35f6@mail.kernel.org>
In-Reply-To: <eb3cae5e701839f5bf7fb0cc0fc0b3dac0bb26a1.1796099738.git.memxor@gmail.com>
References: <eb3cae5e701839f5bf7fb0cc0fc0b3dac0bb26a1.1796099738.git.memxor@gmail.com>
Subject: Re: [PATCH bpf-next v1 63/73] bpf: Reject a program whose cleanup pad a cancellation cannot enter
From: bot+bpf-ci@kernel.org
To: memxor@gmail.com,bpf@vger.kernel.org
Cc: ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,eddyz87@gmail.com,emil@etsalapatis.com,ihor.solodrai@linux.dev,kkd@meta.com,kernel-team@meta.com,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Tue,  1 Dec 2026 05:25:51 +0000 (UTC)

--===============7894550149598978265==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> bpf: Reject a program whose cleanup pad a cancellation cannot enter

TL;DR:
- Comment and log text may misstate why a function lost hidden slots (e.g.
  callee returning with a lock); verifier log only
- Comment saying only rejected loads pay for the marks may be inaccurate; nit

> diff --git a/include/linux/bpf_verifier.h b/include/linux/bpf_verifier.h
> --- a/include/linux/bpf_verifier.h
> +++ b/include/linux/bpf_verifier.h

[ ... ]

> @@ -1708,8 +1718,13 @@ struct bpf_subprog_info {
>  	/* where it is cancelled or unwinds, callees included: bits by enum bpf_site_kind */
>  	u16 left_at;
>  	/* in this pass it cannot have hidden slots for these groups, bits by enum bpf_pad_group */
>  	u8 no_slots: 4;
> +	/*
> +	 * Of those, the groups that it lost because a state in a cleanup pad for a cancellation
> +	 * released something of a caller. For the log, see bpf_pad_log().
> +	 */
> +	u8 no_slots_cleanup_pad: 4;

Does this comment match what sub_no_slots() records?

The writer sets the bit for any reason, not only for a release of a caller:

static void sub_no_slots(struct bpf_subprog_info *sub, const struct bpf_verifier_state *st,
			 u8 groups)
{
	sub->no_slots |= groups;
	if (state_is_in_cleanup_pad(st))
		sub->no_slots_cleanup_pad |= groups;
}

Some callers in bpf_pad_note_return() are about what the callee acquired:

	sub_no_slots(sub, st, BIT(BPF_PAD_GROUP_LOCKS)); /* callee returns holding a lock */

A cancelled frame's cleanup pad can call a static subprog that returns
holding a bpf_res_spin_lock.  In that case nr_locks reaches sub_no_slots()
with state_is_in_cleanup_pad(st) true, so no_slots_cleanup_pad gets LOCKS
although nothing of a caller was released.

print_cleanup_pad_conflict() then prints "what its code releases of a
caller may keep func#%d from getting hidden slots", and the stated reason
is wrong for that case.

Should the recording be limited to the release paths, or should the comment
and the log line say "what its code did"?  Only the verifier log is
affected, not acceptance or rejection.

[ ... ]

> @@ -3976,7 +4288,9 @@ static bool insn_returns(const struct bpf_insn *insn)
 [ ... ]

>   * The pass has an error, and a cancellation entered a cleanup pad in it: a state went through the
>   * entry of a call, see bpf_pad_enter(). That may be so only because two calls are verified
>   * together, like the calls of count() above with a cleanup pad after them. The error can then be
>   * anywhere, and the pass that keeps the two calls apart has none. So after a pass with any error,
>   * mark every function in which a state entered a cleanup pad, for note_causes_below(). No verdict
>   * rests on the marks. Only a load that is rejected pays for them, in load time.
>   */
>  static void note_entered(struct bpf_verifier_env *env)

Is "Only a load that is rejected pays for them" accurate?

note_entered() runs from bpf_pads_note_causes() after any pass with an
error, and check_pass() does:

	if (ret && env->err)
		bpf_pads_note_causes(env);

Say pass 0 fails on a conflict at a site in function G that has nothing to
do with cleanup pads, while a cancellation entered a cleanup pad in
function F without a conflict.  note_entered() marks F, so pass 1 also
keeps apart the jumps around F's calls and the loops below them.  If pass 1
has no error, do_check_all() accepts the load, which has still paid for the
marks.

The count() case described in the same comment also has the accepted load
paying for the extra pass.  Would something like "Only a load that has a
pass with an error pays for them, in load time" be closer to the code?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/46579809730
--===============7894550149598978265==--
