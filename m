Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797796853;
	b=1yXnFCQ65Xo1N5bxttWzr+MdpGeVmF+T8PxSYnMFBpyCabmfjZWAm/QqxUth2IxL9HW4
	 YoXVRxUwG6YaNR83jphLZffmaSWrQIVD+Tn3814UPAVm7J+b53Pqh00VF5XTUQW9DNDQZ
	 dhgUfJOtTwyPvEkx84UnJ5wRc4EEjTaAWmR4yAk0he65fu2dm12+2cKPFU/Jk04cypamC
	 78Hohce8L2iQw2oQLJI52W2kZpT+MzBuKXmwJH9PdLkHbricrNNLDRsb6LDQiIwEgrHPL
	 Wdd+QZ9Tyif8nzyN2vUVVGRkyelxmKwibqO22O7kGZAsfF9/sBgBmlXtpbxytbXyTmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797796853;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=YjRoIOsOsc7D/F7FIq2Na9XrHmJSl7ReYYHErESl7eI=;
	b=Ep4lofOj2mOqui+6Hrn7oFqdBbcERW5yVuvtqLpH+txes9vEZK7gdkVPfn2O8I+rsz4W
	 zi9M0iZWWjZRT8pR03A07YSv4WqYXOo2Kg/0Egz1fCvEmgrXsO0pQ5XkzA2XR1JdbpkFA
	 gbq3W6KoYH/4VBAoWDn3a01oCRQBanGfTZwgmMJcWUEjfyzblu3XlcB4LTEWE9V4Yy9M4
	 zoaz+a9E0ds732GlfiDimKMG14DLCdlyH9IhS3qU143JZ3M1bIGlLxAxe8Ske+2jvaIkC
	 3WyMmIOKL+dhGtJp4RZ6DXKywjhxGr+il79aiFiJZ3ZZiE4Z9K+7k+rwD9MMOFsTxRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dzLBGL1x;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5469C606A31A
	for <bpf@vger.kernel.org>; Sun, 20 Dec 2026 20:00:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dzLBGL1x
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1754F1F000D9;
	Sun, 20 Dec 2026 20:00:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797796853;
	bh=YjRoIOsOsc7D/F7FIq2Na9XrHmJSl7ReYYHErESl7eI=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=dzLBGL1xAznwV4O9bS7sVlMxL7TSowztFdx2g3hvHz54FcRxqtbDr3CsV8fRWHK2B
	 6MnZHvg9jKhL9HDUlM4D9U4FKytLP8Q7NBQqM4qf7+s8zlJ6aivi/L8Dihjj46BJyM
	 w820RyZYW4LAXwusazIAD79T0pWmHZ6TQFqClow6QvPvYUMDg2RVZw6jV8sqNCHd9h
	 9juEcrHwXIQROuZEzvI8puNqRO9X+0WnWcQ8TRrODMJxJEiHnlLkrL9GAhKFRuCV7F
	 Dx5amOgfGs+rdyWjWUvFY6+GjXRBjfXK4oD0yz4OwRSzaQh0a/B5oVt1vcRo429yKz
	 ylvp7Izf3o/Pw==
Message-ID: <sashiko-outbox-280656@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v3 1/2] bpf: Fill a narrow read from inside an
 8-byte scalar spill
Reply-To: sashiko-reviews@lists.linux.dev
To: "Swarn Priya" <priya13swarn@gmail.com>, bpf@vger.kernel.org
In-Reply-To: <20261220193845.4016153-2-priya13swarn@gmail.com>
References: <20261220193845.4016153-1-priya13swarn@gmail.com>
 <20261220193845.4016153-2-priya13swarn@gmail.com>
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
Date: Sun, 20 Dec 2026 20:00:52 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] bpf: keeping dead half of const spills in
  __clean_func_state() breaks pruning
--

commit c9775c5e4c5ba0265ca0a46d2a8aa95a8384e0f6
Author: Swarn Priya <priya13swarn@gmail.com>

bpf: Fill a narrow read from inside an 8-byte scalar spill

This commit fills narrow reads from any offset inside an 8-byte scalar spill
by right-shifting the spilled value, and keeps 8-byte constant scalar spills
intact during stack cleanup when only one half is live.

Link: https://lore.kernel.org/bpf/20261207212227.1207691-1-priya13swarn@gma=
il.com/

> diff --git a/kernel/bpf/states.c b/kernel/bpf/states.c
> index 4a2dbe48b26d7..942824b9c097d 100644
> --- a/kernel/bpf/states.c
> +++ b/kernel/bpf/states.c
> @@ -246,6 +246,9 @@ static void __clean_func_state(struct bpf_verifier_en=
v *env,
>  					/* keep what is known about the low half */
>  					if (bpf_register_is_null(spill))
>  						continue;
> +					if (bpf_spill_size(slot) =3D=3D BPF_REG_SIZE &&
> +					    tnum_is_const(spill->var_off))
> +						continue;

[Severity: Medium]
Can skipping cleanup here leave differing values in the dead 32-bit half of
spilled_ptr and break state pruning?

Previously, non-zero 8-byte scalar spills with a dead high half were degrad=
ed
to STACK_MISC and STACK_POISON, so paths with different constants pruned.
Now stacksafe() compares the full 64-bit spilled_ptr via regsafe(), so stat=
es
that differ only in the dead half fail to subsume each other.

During PARTITION_ADD_DEPS, data_deps tracks slots at 8-byte spi granularity
and compare_slots() compares the full 64-bit constant.  When branches differ
by more than U16_MAX in the dead half, scalar_union() resets step to 1,
has_gap() sets CMP_GAP, and bpf_must_keep_apart() prevents joining.

Across N such branches, states can grow as 2^N until env->over_limit is hit.
Since bpf_undo_precision() does not undo PARTITION_ADD_DEPS, programs that
previously verified can be rejected with -E2BIG.

Zeroing the dead 32-bit half of the constant spill here (accounting for
endianness) would preserve the live half while allowing states that differ
only in the dead half to prune.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220193845.4016=
153-1-priya13swarn@gmail.com?part=3D1
