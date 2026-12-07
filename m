Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796681751;
	b=pu8tOp7BaMb0dCqpJKVexWIF5uR31aq12E9JfP0PCM+ngWR/ZaUH7N8ZAPN1m/z6GJxL
	 jQZmUtOBBXOzKmaNnNiAewTU8YcTzRfdlFeigvj7y5Fk+mKSVYYOHDngI4Icodph7J9Qh
	 +bxJHcEjr7VQavGoBmxdPw3a9kusuOQoV6iY5ZEYjoCl3FK0zQ2R+zMPzn2buxJcx0jKJ
	 GxwI+QX0d/onQ0rLYOdzUsXr7DNXDDwMfIfctj+DB3XTcC1/HkxCYrZ5t0TGeZPP0EaHB
	 oAxHFqogAOgzuWdCeM4a/MASPAKGJvP7n3sDYP27yCnSm9K4JHt81rMuZapHd9sFfZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796681751;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=C/v3PM+u1scMAttd32DyXtcGHdmyxdKcBzjdfVHynRA=;
	b=n1q9Fx/f+9HZPTCLGXzpg/npMDKC29GiICVK9wGBAgIpekIhC8xiI+f2csl27pYi6+w+
	 GoIwfbLmf4T27TZ2FukA79OH60SPsQJaJia1quD+oZHBb/26yI+q64ym1HU48DvLO6QE8
	 9pZw+CcMNWLLeQSDWclbdD/doE5jm3asnDQ5XFUO0Hin9IxYqQsH9fJhb31jNzAeF/i27
	 Hebk9hplsHMFIg2kbMCzLvp31Zt8c8qEw6BaOz+Sqv8oiIX1YSoFZqa3xxB4tcroGKYYU
	 MxdcA4xnasoT48mnHl1RN7SlnVd9rRKCjEo4ZiC2OhH9a4YL4y5kReiLskjKL8udVeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YQIovFOi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAAF4606A31D;
	Mon,  7 Dec 2026 22:15:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YQIovFOi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5ED9F1F00936;
	Mon,  7 Dec 2026 22:15:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796681751;
	bh=C/v3PM+u1scMAttd32DyXtcGHdmyxdKcBzjdfVHynRA=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=YQIovFOibcmviOFG2wleZLU3AJp9UfcnrRs+0cOv85iul89ynGzS/g5TZK2VfLYnh
	 KUVyDE8JvWDC6WKWhSn3t8GcdHVUzWYYVGipWwh6DDbUTVT1i8Mpd6EH+NLwA9md+p
	 tKkpM1ytG+SMhMM0aArvsAAFpcGnWfEeT/L8eEEeKrnyuy8WzlUkk3JcBxTiRoyhkC
	 VmxfvDTA9nRWYQKkOwGOpIhMHLGeZ+9DdlfypmHvQvVth959VmqjLztj/abo3GnX1d
	 cZ9HFBBbERtdNmR59ac3pkf3kTSxABgA3SbF8vWOFqHR+ez+mSRR/ybEK7AMpdwVRs
	 opZMHhEN9540A==
Content-Type: multipart/mixed; boundary="===============0300524950092610611=="
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <7d9d9c4cdaa2a43d5762908fb31f508a34ab91e4f5aa6e7c64a1989b240b05ae@mail.kernel.org>
In-Reply-To: <20261207212227.1207691-3-priya13swarn@gmail.com>
References: <20261207212227.1207691-3-priya13swarn@gmail.com>
Subject: Re: [RFC PATCH bpf-next 2/4] bpf: Track 4-byte spills into the half of a slot closer to FP
From: bot+bpf-ci@kernel.org
To: priya13swarn@gmail.com,bpf@vger.kernel.org
Cc: ast@kernel.org,daniel@iogearbox.net,andrii@kernel.org,eddyz87@gmail.com,memxor@gmail.com,martin.lau@linux.dev,song@kernel.org,yonghong.song@linux.dev,jolsa@kernel.org,emil@etsalapatis.com,ihor.solodrai@linux.dev,john.fastabend@gmail.com,shuah@kernel.org,linux-kselftest@vger.kernel.org,priya13swarn@gmail.com,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Mon,  7 Dec 2026 22:15:49 +0000 (UTC)

--===============0300524950092610611==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> bpf: Track 4-byte spills into the half of a slot closer to FP

TL;DR:
- Turning the slot into an 8-byte spill may break get_max_map_key(), so array
  map lookups without NULL check could be rejected
- Narrow-fill zero detection and the other half's equation are also lost,
  possibly rejecting previously loading programs

> diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
> --- a/kernel/bpf/verifier.c
> +++ b/kernel/bpf/verifier.c

[ ... ]

> +static bool stack_write_high_half32(struct bpf_verifier_env *env,
> +				    struct bpf_func_state *state, int off, int spi,
> +				    struct bpf_reg_state *reg, struct bpf_insn *insn)
> +{

[ ... ]

> +	scalar_of(tmp_reg)->from_unproven = (reg && scalar_of(reg)->from_unproven) ||
> +					    scalar_of(&ss->spilled_ptr)->from_unproven;
> +	save_register_state(env, state, spi, tmp_reg, BPF_REG_SIZE);
> +	bpf_equations_forget_xreg(env, env->cur_state,
> +				  bpf_xreg(state->frameno, bpf_spi_to_xreg(spi)));
> +	return true;
> +}

Can this turn the slot into an 8-byte spill and break get_max_map_key()?
Programs that used to load without a NULL check on an array map lookup
look like they would now be rejected.

Before this patch, a 4-byte scalar store into the half closer to FP of a
slot whose other half holds a 4 or 8-byte scalar spill went to the final
else branch of check_stack_write_fixed_off().  That branch kept the farther
half as a 4-byte spill and marked the written bytes STACK_MISC, or
STACK_ZERO when the stored value is 0.

Now the slot becomes [STACK_SPILL x 8] with a combined value, while
get_max_map_key() depends on the old layout:

    for (i = off; i >= 0 && stype[i] == STACK_ZERO; i--)
            zero_size++;
    ...
    for (i = off; i >= 0 && stype[i] == STACK_SPILL; i--)
            spill_size++;
    if (spill_size != key_size)
            return -EOPNOTSUPP;

Case (a), zero key in the half closer to FP:

    call bpf_get_prandom_u32
    *(u32 *)(r10 - 8) = r0      ; 4-byte spill, half farther from FP
    r1 = 0
    *(u32 *)(r10 - 4) = r1      ; was STACK_ZERO, now part of an 8-byte spill
    r2 = r10
    r2 += -4
    r1 = map_array ll           ; BPF_MAP_TYPE_ARRAY
    call bpf_map_lookup_elem
    r0 = *(u32 *)(r0 + 0)       ; no NULL check

Before, zero_size == 4, so *value = 0 and PTR_MAYBE_NULL was cleared in
check_helper_call().  After, there is no STACK_ZERO.  The spill path finds
spill_size == 4, but reg_umax() of the combined value is
(0 << 32 | U32_MAX), which is >= max_entries.  The result stays
map_value_or_null and the load fails with "invalid mem access
'map_value_or_null'".

Case (b), key spilled into the half farther from FP, then another u32
stored next to it:

    r1 = 0
    *(u32 *)(r10 - 8) = r1      ; key
    r1 = 1
    *(u32 *)(r10 - 4) = r1      ; other u32 in the same slot
    r2 = r10
    r2 += -8
    ... bpf_map_lookup_elem, dereference without NULL check

Before, spill_size == 4 == key_size and reg_umax == 0, so the NULL check
was elided.  After, spill_size == 8 != key_size, so get_max_map_key()
returns -EOPNOTSUPP and the program is rejected.

Narrow loads lose the known zero in the same way.  With case (a),
r3 = *(u8 *)(r10 - 1) used to give 0 through zero_cnt in
check_stack_read_fixed_off().  It is now unknown unless the whole 64-bit
value is 0.

The commit message says compilers put two 32-bit variables in one slot,
which is exactly the layout of these programs.  It lists only two changed
selftest expectations, and the later commits in the series (d3bfc5dd42c1,
0d87f798c1e3) do not touch get_max_map_key() or STACK_ZERO handling.

Should get_max_map_key() and the narrow-fill zero detection handle a 4-byte
half of an 8-byte scalar spill, or should this path be skipped when the
written bytes would have become STACK_ZERO or are next to a 4-byte key
spill?

Separately, the bpf_equations_forget_xreg() call also drops the equation of
the spill in the half farther from FP.  Before this patch the else branch
kept the 4-byte spill and made no equation call, so the slot kept the
equation from bpf_equations_spill().  A later 4-byte fill went through
bpf_equations_fill() and bpf_equations_after_insn(), where assign_sym() ->
bpf_xreg_expr() returned that sym and expr_low_bits()/take_expr_if_fits()
took its refined bounds.

This program, a variant of write_next_to_spill in verifier_equations.c with
the check on r6 instead of a fill, loaded before and looks like it is
rejected now:

    call bpf_ktime_get_ns
    r6 = r0
    *(u32 *)(r10 - 128) = r6    ; slot = sym(r6)
    *(u32 *)(r10 - 124) = 1     ; now: slot equation forgotten
    if r6 > 7 goto 9f           ; refines sym(r6) only
    r7 = *(u32 *)(r10 - 128)    ; before: [0, 7]; after: [0, U32_MAX]
    r1 = r10
    r1 += -8
    r1 += r7
    *(u8 *)(r1 + 0) = 0

The forget is needed for soundness, because an 8-byte fill would otherwise
claim slot == r6.  Is the loss of the existing equation of the other half
intended?  The commit message says the other case is left alone because
"its equation would have to be forgotten", but does not say that this case
also loses the equation of the half farther from FP, and no later commit in
the series restores it.


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/47925814636
--===============0300524950092610611==--
