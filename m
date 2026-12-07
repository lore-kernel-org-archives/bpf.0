Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796681235;
	b=LdO/dvliUgP9oVE8/El9K7vO7P/QER76f/M7vQJdZ4ZPtz3TPy5mEzqZ0mk/ZBUbOxGU
	 EQ8ddf4o6UboUowxJ2j3PrvCjSyGVULlyFGeaI6nnd27ow0Zbr0s3ofTF8/P2RCn/129o
	 GNfHrcGfKZWRltoBX7S5Ys9JOdfR+TMeuSTh7WfY//l0VYP7t/mf4yowhp1+H0zt0ZFhU
	 GCAJnqOf7o4AjFKexX/+LVnD301z82vDCKfFwI1U7ygmEju6GWCDQI07cEgW4mBiCd5P7
	 PD+8jaZqC8t0x69XulRj+X/jOEwKwITcHroS9PKV5ze/d0JUYH5sA3AP434n8QOiHxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796681235;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=R9Do0iq0HNUl1AFNX/ImaR/MN9ZwzGE6XBIbGBi0UZE=;
	b=SguhvTLlnpvwC1xf7rBG473Cfe8doi1A8fNxi37aUvVDVJ3Lf5V9hXKtLYMBXuIFVLWt
	 v6nBxP2jiOFgq2KjelMZO23sPj2P+gMBzYkyT1+/wmcfZv6LWebAaSU+dcyQ2/QF9rBqe
	 kfoI3EBRX8Mq23PanNvbj4ZQGWbgG12dNNPeRk5Jc6LKo53XQdWQnvBVmBbi/jI6kAblu
	 jjF28bIflTBge0PlSVnqepCptyfXO7fTBCQjNLxRey6pgW24Kwm7lO+Cyt7BsXd5rlnrq
	 Ui9/FhFyrT/OE66Z1vul/IEOPez1az8oOz/vgdqkoSzTczy2ex1tEKJ7gU46uSD6IhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I0q0NOOw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF325606A32F
	for <bpf@vger.kernel.org>; Mon,  7 Dec 2026 22:07:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I0q0NOOw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 58C311F00936;
	Mon,  7 Dec 2026 22:07:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796681235;
	bh=R9Do0iq0HNUl1AFNX/ImaR/MN9ZwzGE6XBIbGBi0UZE=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=I0q0NOOwzHz+Qe179uRteQS7uNTfAPSBI36mcNW+Y0qWtGKnMxy/U1FWEfWMeaDsI
	 165FJ8gXiDnAj6gliczzxayA5OuV+4ktVM8qiu7BBVuPA7zfUOPdpbvMkAWjqvo8K0
	 bPCyVg2u4mxLJyQ563F/9FtxWPmgRj/wLyncDRQtpGjNFXOjNOr82c9T8uOqHPmERJ
	 AkS00P0cR2HWImxlxBBdBZEr0bS+QdQU4NkUGqTsplZZrNU2oGaspKyn75sMbxwyW/
	 DZiGmwqpu8V8LdVRl4UEKCZeuXdLqK5fddVtrIcbcwNaBvhBzSfd/WST6XWG+7/lNx
	 CHgJt7Y4CNAGw==
Message-ID: <sashiko-outbox-255240@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH bpf-next 2/4] bpf: Track 4-byte spills into the half
 of a slot closer to FP
Reply-To: sashiko-reviews@lists.linux.dev
To: "Swarn Priya" <priya13swarn@gmail.com>, bpf@vger.kernel.org
In-Reply-To: <20261207212227.1207691-3-priya13swarn@gmail.com>
References: <20261207212227.1207691-1-priya13swarn@gmail.com>
 <20261207212227.1207691-3-priya13swarn@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 22:07:14 +0000
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] bpf: stack_write_high_half32() breaks zero tracking for
  narrow stack reads
- [Medium] bpf: stack_write_high_half32() destroys low-half spill
  equation refinement
- [Medium] bpf: stack_write_high_half32() breaks get_max_map_key()
  NULL-check elision
- [Medium] bpf: stack_write_high_half32() breaks loop widening, joins,
  and pruning
- [Medium] bpf: high-half scalar tracking causes helper writes to scrub
  low-half spills
- [Medium] bpf: stack_write_high_half32() breaks STACK_ZERO and 4-byte
  spill tracking
--

commit 0a2740386a93f1d2bfb4fac6c76d0919f9874304
Author: Swarn Priya <priya13swarn@gmail.com>

bpf: Track 4-byte spills into the half of a slot closer to FP

This commit tracks 4-byte scalar stores into the upper half of an 8-byte
stack slot on little-endian systems when the lower half already holds a
4- or 8-byte scalar spill, combining both halves into an 8-byte scalar
spill and forgetting the slot's equation.

> diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
> index 28b90c9af60f9..369d92590cefe 100644
> --- a/kernel/bpf/verifier.c
> +++ b/kernel/bpf/verifier.c
> @@ -4014,6 +4014,63 @@ static void scalar_from_halves32(struct scalar *s,=
 struct tnum lo, u32 lo_min,

[ ... ]

> +static bool stack_write_high_half32(struct bpf_verifier_env *env,
> +				    struct bpf_func_state *state, int off, int spi,
> +				    struct bpf_reg_state *reg, struct bpf_insn *insn)
> +{

[ ... ]

> +	scalar_from_halves32(scalar_of(tmp_reg), lo, lo_min, lo_max, hi, hi_min=
, hi_max);
> +	scalar_of(tmp_reg)->from_unproven =3D (reg && scalar_of(reg)->from_unpr=
oven) ||
> +					    scalar_of(&ss->spilled_ptr)->from_unproven;
> +	save_register_state(env, state, spi, tmp_reg, BPF_REG_SIZE);

[Severity: Medium]
Does promoting a 4-byte zero store at r10 - 4 to an 8-byte STACK_SPILL
regress constant-zero tracking for narrower stack reads?

Before this patch, storing 0 to r10 - 4 next to a non-zero or unknown
scalar spill at r10 - 8 left slot_type[0..3] as STACK_ZERO, so 1-byte,
2-byte, and variable-offset reads from [r10 - 4 .. r10 - 1] yielded
constant 0.  Now save_register_state() marks all 8 bytes as STACK_SPILL
with a non-zero or unknown 64-bit spilled_ptr.

Because check_stack_read_fixed_off() only extracts the high half for
4-byte reads, and both check_stack_read_fixed_off() and
mark_reg_stack_read() test for a full 64-bit zero on spilled_ptr, those
reads now return an unknown scalar and previously accepted programs can
be rejected.

[Severity: Medium]
Can promoting the slot to an 8-byte STACK_SPILL break get_max_map_key()
NULL-check elision for 4-byte array map keys?

When a bounded 4-byte key at r10 - 8 shares a slot with another 4-byte
store at r10 - 4, save_register_state() sets all 8 bytes to STACK_SPILL.
get_max_map_key() then sees spill_size =3D=3D 8 instead of key_size (4) and
returns -EOPNOTSUPP.

Similarly, if a 4-byte zero key is stored at r10 - 4 next to a large or
unknown scalar at r10 - 8, slot_type[0..3] is no longer STACK_ZERO, so
get_max_map_key() checks 64-bit reg_umax(&ss->spilled_ptr) >=3D max_entries
and fails.  Previously accepted programs that omit a NULL check after
bpf_map_lookup_elem() on an array map will now be rejected.

[Severity: Medium]
Will packing two independent 32-bit locals into one 64-bit spilled_ptr
regress loop widening, state joins, and dead high-half pruning?

If a loop keeps a bounded index at r10 - 8 and increments a counter at
r10 - 4, bits 32..63 of spilled_ptr grow past U32_MAX.  At the loop
header join, join_range() -> scalar_widen() widens max to S64_MAX,
resets r32 to CNUM32_UNBOUNDED, and widens var_off, wiping the bounds on
the unmodified low-half variable and rejecting loops that cannot be
peeled.

If only one branch writes *(u32 *)(r10 - 4), join_slot() fails memcmp()
between the 4-byte and 8-byte slot_type arrays and scrubs the slot in
Pass 0, while compare_slots() returns CMP_ALL in Pass 1 and forces state
splitting.

Also, when r10 - 4 is dead and r10 - 8 is live, __clean_func_state()
poisons slot_type[0..3] to STACK_POISON without clearing bits 32..63 of
spilled_ptr, so stacksafe() compares all 64 bits in regsafe() and fails
to prune states differing only in the dead high half.

[Severity: Medium]
Does marking slot_type[0..3] as STACK_SPILL cause writable helper or
subprog accesses to r10 - 4 to scrub an unrelated scalar spill at
r10 - 8?

Suppose a program stores a bounded scalar at r10 - 8, initializes
r10 - 4 with a 4-byte scalar store, and then passes r10 - 4 as a 4-byte
writable buffer to a global subprog or non-const kfunc.
check_stack_range_initialized() with clobber =3D true now sees
*stype =3D=3D STACK_SPILL on slot_type[0..3], marks ss->spilled_ptr unknown,
and scrubs all 8 bytes of slot_type.

Before this patch, slot_type[0..3] stayed STACK_ZERO or STACK_MISC, so
slot_type[4..7] and ss->spilled_ptr were preserved.  Reloading
*(u32 *)(r10 - 8) now yields an unbounded scalar and rejects previously
accepted programs.

[Severity: Medium]
Even with commit "bpf: Keep the high 32 bits of a spill whose other half
is dead", does replacing STACK_ZERO and 4-byte spills with an 8-byte
STACK_SPILL still regress across checkpoints?

After a checkpoint where the low half at r10 - 8 is dead,
bpf_scalar_forget_low32() turns spilled_ptr into [0, U32_MAX] while
keeping all 8 bytes marked STACK_SPILL.  For a 4-byte zero stored at
r10 - 4, 1-byte and 2-byte fixed-offset reads in
check_stack_read_fixed_off(), variable-offset reads in
mark_reg_stack_read(), and 4-byte zero array keys in get_max_map_key()
all lose constant-zero tracking because slot_type[0..3] is no longer
STACK_ZERO and spilled_ptr is non-zero.

Likewise, a bounded 4-byte array key at r10 - 8 still fails
get_max_map_key() because spill_size is now 8 rather than 4, causing
previously accepted programs to be rejected.

> +	bpf_equations_forget_xreg(env, env->cur_state,
> +				  bpf_xreg(state->frameno, bpf_spi_to_xreg(spi)));
> +	return true;
> +}

[Severity: Medium]
Does calling bpf_equations_forget_xreg() unconditionally here break
bounds propagation for a register spilled into the low half?

Consider a sequence that spills a live register to the low half, writes
the sibling upper half, and then bounds-checks the register before
reloading:

  *(u32 *)(r10 - 128) =3D r6
  *(u32 *)(r10 - 124) =3D 1
  if r6 > 7 goto out
  r7 =3D *(u32 *)(r10 - 128)

Before this patch, the store to r10 - 124 took the else branch in
check_stack_write_fixed_off(), preserved the 4-byte low spill, and kept
the equation created by bpf_equations_spill(), so bpf_equations_jump()
refined ss->spilled_ptr to [0, 7].  Deleting the slot equation here
causes r7 to reload as [0, U32_MAX] and rejects previously accepted
programs.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207212227.1207=
691-1-priya13swarn@gmail.com?part=3D2
