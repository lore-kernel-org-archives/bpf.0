Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796682258;
	b=VJwN+h50SEIdusJ/w+FEABgEk6ghMlVqOGqn276h1saq3IKETaQof+qIe/JRvZPQzmGm
	 VSdWyVhxuRKss7ooaQeajcCzTyBVU0+gU4t60/CHv5NnVXJlWcX63owe6uBJcsIsffU/W
	 3TkvyfXfUqVWEAfEJbPCTUFRjE10Dp3dSGBPG/AzBtIizUWt9NmbZWPIFXpIrndQmniNi
	 aYRsUw7zspDDA+yCe7x5drDqfrJENOEVWqOzGjM7VTmZv/z211wIsF5WmYEbxPVvikxYL
	 aejVBtKTbg0B7RUjGtz/w7s4S8Lb32Fk/wRLdkl7bDGHwMwiwJQ0GvuF/sJtmDDeJdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796682258;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=jyLBKInZ6AgnLRL7tnAzfe65+r95gmgFFOe4+5seUbg=;
	b=3Bou1nboaynf0esFwP9Ppn763dYgGC7ABhd4j19ofAa3tXJSvym9Fj1pV4YRWaKMj/dS
	 7RTKjs9dKNoG+hOamklsuVxQKULPHvFyGSOeyWZxw+IU/ZIkY3imWwbjUp6ZoPsbCZakF
	 +ml0XBzs9aNBYvHJb3hKB5EYGivPt01W/jSJY/oflbkZTEL6nnZmnWESdN8Y5DQoYss1k
	 GxoWQvQU8KhfdSpgy+CR544LxxpWp8Ip20Ar2I5OJI+B5Oc1Ct4X7u5TXQMpMp6tWZjBc
	 0G+Zlb7Kn33RhOPu8k9xemXMP/QvQKhlrBPTpLxTLC6LgU1JwmbLy9mdznBknC6dGtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cAf7VWol;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 218D0606A699
	for <bpf@vger.kernel.org>; Mon,  7 Dec 2026 22:24:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cAf7VWol
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E179E1F00936;
	Mon,  7 Dec 2026 22:24:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796682258;
	bh=jyLBKInZ6AgnLRL7tnAzfe65+r95gmgFFOe4+5seUbg=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=cAf7VWolZG7JhYzss29nWRA8+Xi4L6GoL1xL4x6LwHstV6QJANvHGAszSTZE7XN/r
	 ATwRtXfrlXAJ2Q7OLFaIiVzoCkLeT0WKcpv6km+UCCwNp5T0NyXl0w8O1OGRKfQ1zg
	 LFuoEgpPZuH9uyMxrcYpp+ToCVwGd6F9+FqPDoRdfc9WaAzbuaCiFLU+e8WJwQh53c
	 9wqn8Qlm5/WORwe+Mu72sAqDmzzOXbUkBw/OVg6/zuTGfzaDHejZ37ZIcLIYmLfWPP
	 wGvofCRNf39EL4vFPFo2e8fTmyr9kFxFUz57udEQwihve9XLd6q3K4gmFmc1+aO+/A
	 KG7siaui9D0Hg==
Message-ID: <sashiko-outbox-255276@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH bpf-next 3/4] bpf: Keep the high 32 bits of a spill
 whose other half is dead
Reply-To: sashiko-reviews@lists.linux.dev
To: "Swarn Priya" <priya13swarn@gmail.com>, bpf@vger.kernel.org
In-Reply-To: <20261207212227.1207691-4-priya13swarn@gmail.com>
References: <20261207212227.1207691-1-priya13swarn@gmail.com>
 <20261207212227.1207691-4-priya13swarn@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 22:24:17 +0000
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] bpf: __clean_func_state() keeps unbounded STACK_SPILL,
  regressing pruning
--

commit dd4d51a2405d696e45d59167ec0008ccdde70959
Author: Swarn Priya <priya13swarn@gmail.com>

bpf: Keep the high 32 bits of a spill whose other half is dead

This commit preserves the high 32 bits of an 8-byte scalar spill on
little-endian systems during stack cleanup when only the half closer to FP
is alive, instead of degrading the slot to STACK_MISC and STACK_POISON.  It
adds bpf_scalar_forget_low32() to forget the low 32 bits and updates the
verifier_spill_fill selftests.

> diff --git a/kernel/bpf/states.c b/kernel/bpf/states.c
> index 4a2dbe48b26d7..4968b58bd6582 100644
> --- a/kernel/bpf/states.c
> +++ b/kernel/bpf/states.c

[ ... ]

> @@ -246,6 +247,20 @@ static void __clean_func_state(struct bpf_verifier_e=
nv *env,
>  					/* keep what is known about the low half */
>  					if (bpf_register_is_null(spill))
>  						continue;
> +					/*
> +					 * On little endian the live half holds the high
> +					 * 32 bits of an 8-byte spill: keep them. The dead
> +					 * half stays STACK_SPILL, nothing reads it ahead.
> +					 */
> +					if (bpf_spill_size(bpf_stack_slot(st, i)) =3D=3D BPF_REG_SIZE &&
> +					    !IS_ENABLED(CONFIG_CPU_BIG_ENDIAN)) {
> +						u64 xreg =3D bpf_xreg(frame, bpf_spi_to_xreg(i));
> +
> +						spill->id =3D 0;
> +						bpf_scalar_forget_low32(scalar_of(spill));
> +						bpf_equations_forget_xreg(env, vst, xreg);
> +						continue;
> +					}

[Severity: Medium]
Should this fall through to STACK_MISC/STACK_POISON degradation when the hi=
gh
32 bits of spill are completely unknown?

For an unknown 64-bit scalar or a signed range straddling zero,
bpf_scalar_forget_low32() leaves spill completely unbounded, yet all 8 bytes
stay STACK_SPILL with no precision gain over STACK_MISC/STACK_POISON.

In stacksafe(), an old_slot left as STACK_SPILL fails to prune a cur_slot
holding STACK_ZERO in slot_type[0..3] (for example, from a 4-byte zero store
to r10 - 4) because scalar_reg_for_stack() rejects STACK_ZERO, whereas
STACK_MISC/STACK_POISON previously subsumed it.

When the slot is in precision dependencies, compare_slots() sees STACK_SPILL
against STACK_ZERO and returns CMP_ALL (including CMP_TYPE), so
bpf_must_keep_apart() blocks pruning and joining even at loop headers.  This
regression can multiply states and push accepted programs over limits.

Checking whether scalar_half32() retained any constraint (min > 0 ||
max < U32_MAX || t.mask !=3D U32_MAX) and falling through to the existing
degradation otherwise would avoid this without losing precision.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207212227.1207=
691-1-priya13swarn@gmail.com?part=3D3
