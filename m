Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797448003;
	b=vzzlKfNTm6t18KJ/6cThGSC4CIWkUzRSkIVp8J/WhsRs3qzii3GiEHzeluazBMSprLjy
	 JL5aAloB5pFECb498o5EClXhq+Z4SpSYryVCmY0BFuVQ5GLKoQlm4oPy/BhCEKC9Ub84I
	 IJ0Ud6Sxdn2dfvLF+C3OV3J1y1A0IV8ynsfM9TbnkT+oxZfL+5qTkBCvddmEVbcFL7jI+
	 cFPw/6LtbBWhBbTYT0afIpLTtZdZaRJux1FKGKlEl6Hf8ZCKgP2zbW89FWJHTlbPZIcGl
	 sB02/8NHKYBAuPVPEfd6+SuJilzhVtnEBY9OpjgD4LufJqZszFMjDqgRM+ygyJBdxtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797448003;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=NWBcRpSpZXbxhKmQK8hCb8Kc0HlZGcJ9iObeS278f6c=;
	b=BqRCSpY5FTrIiZhcaWbfoyN/iyrcdQsjQPhKycqA2qzrMeb/GL3NT5XvgZtl/51lSPcs
	 Wvuf4ut1P7/v9+9JgLLPk1O9wtS3DPbmMprP9fNaYRdsj8U/Vx8ghn+2Tmbg0SzO2kalY
	 yCeAz+FjITrS71P6/a+k4Zgsg01Nyl3lbbRlz+vV60mywOXMZRZCnWCHbGZLxjPtRr/i8
	 7Ooj37g+Eu7Ly6JdvNCYRIwQX1bfot8KAJUumrd6gJgc0PAiRB6zCW1rCLoRXIsQGczEv
	 pvt0+4UsljcaA3vIk323Fc9tTyq9TTRkTIKWVdy1bnusLIzjmjNG9ySlj7VwwqCC+Vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eLS4K2jY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8059606A31D
	for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 19:06:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eLS4K2jY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6A0581F01562;
	Wed, 16 Dec 2026 19:06:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797448003;
	bh=NWBcRpSpZXbxhKmQK8hCb8Kc0HlZGcJ9iObeS278f6c=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=eLS4K2jYvCzsNQpQ2oppfFg30M8n9iOVlGflqKQJsC55Dfwm4GO2kRJ7TmsxsJcCK
	 raPL2HPjPfZ8h3OvLme8Gio20Ge6wtqzAyCg7C++D4r0hm7pIqMeDKVLzBg3TDvIHz
	 ldyUlEUBDEqSGnzTK8dP3AOG8lQrdJ3JM+ShqoxqbCUQMPrSe1oxDtgjFr1VWZkXAT
	 JqNqGJ+/gb567icl6dvpmXOwHmULGj8ejBeloW6TeHopJ7/6qSy9T2C1CSaLZSkfUK
	 gVfpNTW5O8PtrF2OV8QZtDRPb0u9Cyigh2YCbqS4No7od7eTGs5dUYrXXniH/Vlod0
	 NszvFqooZBrxQ==
Message-ID: <sashiko-outbox-273707@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf 1/9] xdp: free the frame copy when redirecting an
 XSK zero-copy buff fails
Reply-To: sashiko-reviews@lists.linux.dev
To: "Graeme Smecher" <gsmecher@t0.technology>, bpf@vger.kernel.org
In-Reply-To: <20261216185622.5655-2-gsmecher@t0.technology>
References: <20261216185622.5655-1-gsmecher@t0.technology>
 <20261216185622.5655-2-gsmecher@t0.technology>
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
Date: Wed, 16 Dec 2026 19:06:43 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] bpf: multi-line comment in xdp_do_redirect() violates BPF
  comment style
--

commit 35cde4a457467fd728a9513ecc7d82a5318e71e0
Author: Graeme Smecher <gsmecher@t0.technology>

xdp: free the frame copy when redirecting an XSK zero-copy buff fails

This commit frees the newly allocated xdp_frame in xdp_do_redirect() when
redirecting an XSK zero-copy buffer fails after conversion.

> diff --git a/net/core/filter.c b/net/core/filter.c
> index 4e1e1b71049cd..ffcf41283d463 100644
> --- a/net/core/filter.c
> +++ b/net/core/filter.c
> @@ -4784,12 +4784,25 @@ int xdp_do_redirect(struct net_device *dev, struc=
t xdp_buff *xdp,

[ ... ]

> +	/* A frame converted from an XSK buff is a copy in a page of its own,
> +	 * and the XSK buff has already been released, so the caller cannot
> +	 * free it on error.
> +	 */

[Severity: Low]
BPF code (including net/core/filter.c) uses the standard kernel multi-line
comment style with the opening /* on its own line, even when surrounding
code in the file still uses the older networking style.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216185622.5655=
-1-gsmecher@t0.technology?part=3D1
