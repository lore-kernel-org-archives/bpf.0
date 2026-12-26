Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798292489;
	b=FdSBLzBHSxTyhoOAIoJTvuT6ymWS9FlhmJnyuC8uUu3rzrDp3UuRLlnTrmLZjhk1akGh
	 Yg0rGTeSgrkBS6EsnUB1KfLimWF1gJ7kLNnll87JwmUDwlnq6C8rT5XMpHZGOKkjp9NWo
	 UMoQGffWP56lOEvE/pHqR0qv3QU4V8j2pEp/Yp+osgGD0Uzv/kL4HPvibTubCOZo9lCFZ
	 shJbamtN5VJSf0lYCwbUnmPHfNuNvoj2SGtdPwUCaCoUH8IedLqabGWdWB5CuQgTlIlg6
	 6QVuUFNuwfHjvs7Qf7BywvLCWWExsJqlPUPvtN8e0UPt0MEyN+Ws4d09CXSNGb/Q2hA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798292489;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=pKDl4hhbSs+KdQc8Sv0YXl4/UmSTwcnefkeYWp/1B8M=;
	b=eP7iG5yjNPOUgvC8a44ZVlCJsX40J88zEHi9/HGVuUSjpD3R3OOiTiOPdplagNpikuyi
	 dk84r8QBFviVsQx8FB3t49W4cGkh4/cqmiYKbDVcztmDXtXTki6v5nMp1czLakBQoCSv+
	 XcSIRYFi9EwqjTOu83AUYT9g6T2jkZolKA0Y+EXuP+MjwC8SzCv9z2soBHT/toMkVYHpQ
	 V2T2ZgE/05fgESJs4HwRPI3P16Pxv+do38UGQcfz50skoDN+l/GLYXOkqRZ+CkHZryI7t
	 io46paBYL2QpinyJMK25a9VA1A/Ipqrml+L+I3/5kEgo4GKw4XZHi8GYaknU340VmrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P6u6zdUG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0412F606A31A
	for <bpf@vger.kernel.org>; Sat, 26 Dec 2026 13:41:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P6u6zdUG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 736A71F000DA;
	Sat, 26 Dec 2026 13:41:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798292488;
	bh=pKDl4hhbSs+KdQc8Sv0YXl4/UmSTwcnefkeYWp/1B8M=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=P6u6zdUGBuoRRHX9Hx+b9zYqOsNLyFPndhhxQQj3Bl8RYHF9aBRBfgRmWPryhNv8J
	 NNdsWVoF6X8QfrQYWhA3Or7sqQpVjycGZwz48MDaBiQRhXN/RrmvuG4WFqUPAIEDBc
	 9vi0BCdfuBO7Kmk2FFKTvMHCfx+HE7vhfuQlfdCgp34kF+IjMlBbqwxI9NMEi+LYDh
	 w5c8hBp+MpJ/fJcX9UuEIbz++pKW6QPklNkvDmIjakYbTI8sW0gymROIG3MYpOIGIg
	 6UoT1OpZJhgL8GiLbAb750jcJCV4LXlCwHskTrKPhlcn9LA14cVLrzb2y5fEbGO0L9
	 peJ5SdloxNC3Q==
Message-ID: <sashiko-outbox-288981@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v2 08/15] bpf: Keep the difference of two
 pointers into one object
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sebastian Drazsky" <sebastian@sebastiandrazsky.com>, bpf@vger.kernel.org
In-Reply-To: <20261226132126.95296-9-sebastian@sebastiandrazsky.com>
References: <20261226132126.95296-1-sebastian@sebastiandrazsky.com>
 <20261226132126.95296-9-sebastian@sebastiandrazsky.com>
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
Date: Sat, 26 Dec 2026 13:41:28 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] bpf: pkt_range_falls() counts unchecked packet pointers toward
  pkt_falls
- [Low] bpf: pkt_range_falls() calls pkt_bytes_left() before checking
  src->range
--

commit 79819f69c5531e8e37808c02aeacde66bc516fc0
Author: Sebastian Drazsky <sebastian@sebastiandrazsky.com>

bpf: Keep the difference of two pointers into one object

This commit records a linear equation for the subtraction of two pointers
into the same object when a later unproven instruction depends on the
result, and accelerates shrinking packet pointer ranges during widening
joins in loops.

> diff --git a/kernel/bpf/join.c b/kernel/bpf/join.c
> index 1383eb531567a..9b393c70e0513 100644
> --- a/kernel/bpf/join.c
> +++ b/kernel/bpf/join.c

[ ... ]

> +static s64 pkt_range_falls(struct join *j, const struct bpf_reg_state *o=
ld,
> +			   const struct bpf_reg_state *src)
> +{
> +	const struct loop_stack_entry *top =3D bpf_top_loop(j->dst->frame[j->ds=
t->curframe]);
> +	s64 left =3D pkt_bytes_left(src);

[Severity: Low]
Can pkt_bytes_left(src) underflow s64 here when src->range is negative?

Adding a [0, S64_MAX] scalar to a packet pointer leaves reg_smax(src) at
S64_MAX, and a pkt > data_end branch calls mark_pkt_end() to set
src->range to BEYOND_PKT_END (-2).  Since pkt_bytes_left(src) runs before
the src->range < 0 check below, it computes (-2) - S64_MAX on that join.

Moving pkt_bytes_left(src) after the src->range < 0 check avoids the
signed underflow and skips the subtraction on early-return paths.

> +
> +	/* a join at the entry of a function has call_loop, that is not on the =
stack */
> +	if (!j->env->bypass_spec_v1 || src->type !=3D PTR_TO_PACKET || !top ||
> +	    top->loop !=3D j->leftover_loop || !j->widen || old->range < 0 || s=
rc->range < 0 ||
> +	    left >=3D pkt_bytes_left(old))
> +		return 0;
> +	j->pkt_fell =3D true;

[Severity: Low]
Should old->range < 0 be old->range <=3D 0 so unchecked packet pointers do
not count toward top->pkt_falls?

When old->range and src->range are both 0, pkt_bytes_left() is
-reg_smax().  If reg_smax(src) grows past reg_smax(old) during a widening
join, left < pkt_bytes_left(old) is true and sets j->pkt_fell even though
neither state had any checked bytes.

Because bpf_states_join() increments the loop-wide top->pkt_falls counter
whenever j.pkt_fell is set, unchecked pointers can exhaust the 16-fall
grace period early and cause other checked packet pointers in the same
loop to lose half their remaining bytes prematurely.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226132126.9529=
6-1-sebastian@sebastiandrazsky.com?part=3D8
