Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798205495;
	b=IPYgP9Q7VdNwGjJBjXLv2rKvovGVRKUoOxLrRYdWFqxh9UJ9Xb3A3zIgF0qAmgmeTRH6
	 RgAXoPu0XCnOmSix8Gk9yYzpRDOK9S7GZ5eIygOJocYhioTa0IMBz8drHM9o93HXPxM6Q
	 KMyrNXWnUtfrAlY7CWoymdmT7NA/zsdazyVQ/V2qEfl2iQs9i2/riVtlDEh/m0nBw11Nx
	 jVk7u2rFrvv0xjqvR+uJznXkatL6R3jlinJBMOvFLLXq2nzOpFpsudACdLZtSqfwKspGG
	 z3Tkb74iq1BodsYvoEQJERTHwuiGcxQ8/V0KOlxnol/EYEE2jQY2K3esTnGh+IbOdcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798205495;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=bL2ZBBa/6RIXLWaR8OkIvGgk3A6RxbcEx183PpkTHuU=;
	b=ECXM/RGwQFBGPS9/x7wPT3weamptSdURNTxB0N+1IN/TufRJZnJVWV7xbjBGJ/WzAviu
	 CvLaKK7OpUKqn+ufJTFuHCnprOwC08rpAX5ZsIxAVWy8RuTmdMoxShs9tzaNQg6cZd5e4
	 T5LTT8v/LtTuMcKGQ6kfaKj128Z7m6j01aTuCXfzTEP3hrqF3mLP5wEtD8lIuQhGlpeKe
	 PkI4Pn29qtUin0ufzdfer5ahCXBKLnB8qW2uAN6UcqRNfJ1dQx+JHKO/ynF6Yw1XsDZah
	 erYYsC1YCEPoJutwPyqq9L11uc5LqOu9BJnODcicfkD2Bqd9KDdGx2y9qGgxvbqrn6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DEjVsg4I;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81998606A31A
	for <bpf@vger.kernel.org>; Fri, 25 Dec 2026 13:31:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DEjVsg4I
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F30D31F000D9;
	Fri, 25 Dec 2026 13:31:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798205495;
	bh=bL2ZBBa/6RIXLWaR8OkIvGgk3A6RxbcEx183PpkTHuU=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=DEjVsg4IiiQxkcVjeTTTRTeqQQaqcLls8FQB1I8cYM4CEv8I/M+jUXrU8X6cZzSZU
	 h5OGpFdw5B4o8/J0vW78lQcEM5ktsURGanCSF/3iB3vzAY4GiL/rubCLm5kBC2mqIT
	 qwJoH2a0z2Pa5OZ+qM777kYueQPr9yf9g8JPayF0DrvTyKOBq1yBaa4To7bgbQ4V+V
	 Q3CKMAO3imIxPThWTTPg2bNWbKJJSt3QokdHNBSJo1B35zwg4x+YXR/TWYtn6sMn47
	 1o9Lx7w8I0k6IyLr2c60pMZWECLVJVv6EIA3SVIBYNL6E0Dyb2KOST+Cs/S/HN09Of
	 l57uB2SEvtkCA==
Message-ID: <sashiko-outbox-288283@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next 13/15] bpf: Bound the pointers of a loop that
 only data_end stops
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sebastian Drazsky" <sebastian@sebastiandrazsky.com>, bpf@vger.kernel.org
In-Reply-To: <20261225130949.55536-14-sebastian@sebastiandrazsky.com>
References: <20261225130949.55536-1-sebastian@sebastiandrazsky.com>
 <20261225130949.55536-14-sebastian@sebastiandrazsky.com>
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
Date: Fri, 25 Dec 2026 13:31:34 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] bpf: redundant flow_find() and bucket rescans in
  flow_prune_with_pkt_len()
--

commit 2740e0400bd695345f708da359a834322283a5de
Author: Sebastian Drazsky <sebastian@sebastiandrazsky.com>

bpf: Bound the pointers of a loop that only data_end stops

This commit adds widening thresholds and jump-derived bounds for packet
pointers and trip indices in loops bounded only by data_end, and prunes
loop-header states against settled states that lost their checked packet
bytes.

> diff --git a/kernel/bpf/flow.c b/kernel/bpf/flow.c
> index 4ccd5386805c5..687aa1757f20e 100644
> --- a/kernel/bpf/flow.c
> +++ b/kernel/bpf/flow.c

[ ... ]

> @@ -1191,6 +1193,32 @@ static bool flow_is_stale(const struct flow_state =
*t, const struct flow_state *s
>  	return false;
>  }
> =20
> +/*
> + * @s came around a loop and is about to become one more state of the he=
ader. The header state
> + * that has settled can subsume it, and they do not meet: that one lost =
the checked bytes of a
> + * packet pointer when it was widened, @s has some, see bpf_hash_live_ty=
pes(). The length of the
> + * packet proves the accesses instead. Without this, @s goes on trip by =
trip.
> + */
> +static bool flow_prune_with_pkt_len(struct bpf_verifier_env *env, struct=
 flow_state *s)
> +{
> +	struct flow_state *t, *tn;
> +
> +	if (!bpf_find_xreg_equation(&s->st.equations, BPF_XREG_PKT_LEN))
> +		return false;
> +	s->no_pkt_bytes =3D true;
> +	flow_for_each_near(env, s, t, tn) {
> +		if (!flow_same_join_key(env, t, s) || !bpf_state_subsumes(env, &t->st,=
 &s->st))
> +			continue;
> +		if (env->log.level & BPF_LOG_LEVEL2)
> +			verbose(env, "from %d to %d: pruned\n", s->prev_insn_idx, s->st.insn_=
idx);
> +		flow_check_trip_counts(env, t, s);
> +		return true;
> +	}
> +	s->no_pkt_bytes =3D false;
> +	flow_find(env, s);
> +	return false;
> +}

[Severity: Low]
Can flow_prune_with_pkt_len() avoid rescanning the same bucket and calling
flow_find() a third time on a miss?

When env->precision->live_types_over is set or s has no live packet pointer
with checked bytes left (such as after widening), s->no_pkt_bytes does not
change s->hash.  flow_for_each_near() still runs flow_find(), allocates a n=
ew
join_key_id, and rechecks the bucket that flow_prune_or_join() just scanned.

On every miss, clearing s->no_pkt_bytes and calling flow_find() again also
performs another full hash and tree lookup just to restore hash, first, las=
t,
and join_key_id.  These extra env->cost charges feed into flow->apart_cost =
and
can push packet programs with loops over the live_types_over budget earlier.

Returning early when env->precision->live_types_over is set, saving and
restoring those four fields around the lookup, and skipping the scan when
s->hash is unchanged would avoid both the redundant rescan and the third
flow_find().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225130949.5553=
6-1-sebastian@sebastiandrazsky.com?part=3D13
