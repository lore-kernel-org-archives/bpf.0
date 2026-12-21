Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797816070;
	b=r6fOSnHLyH/CwvdpF1FogGLVgmCYd+dx5Fiuh4sjxMuCHJkVAwl+6SmwHftu5iRL5ZeF
	 Vr3OrVsK3XFnqO1KZ+l4Xiaohuw3d80wBZ2fB+s+eNG5QJSrhEVaeIQ+I7w/L1sbtuIVt
	 Nl617pE8RnN6AEt0hOlSyjsBYoFeiA9b+Avhc2Qogomb3zZSD8gRSo1nL+6taPXaRXudF
	 xkoEzzZB3Vk+uziWJ+wuwnsnMbtMZMgqjO6HW8KhDyzPmny/1Ara82f4XO9yU/7trNI9R
	 lnbYsWfo+mSq7q8cI8MljvKiXK2nsrrT2Bui/CSj5LBO8t4aY6FrrGjjm2UnTjb6mOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797816070;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=PwHIUb9njviCcf0gQ9IB3vfzc0p6dLUbtbfOg6haJ1g=;
	b=xbY+Uzbl+8uSw1NCF9E1kEdBdn2ggFAAd8oG3hO6J/+Yr6IGjs58hMUZ2clh7C/2NI/R
	 u+463vILyEYVqEHc19cy2j+/kcMofaSKeMgnrtLS+OdnSLVnnb1ic0fF9V7+0VXBoIBQu
	 kEyqH5YEEqjbwGjzp5UDYHLA5DidA3DIFesYbbrp+V8GUCL4RKv+BA/n0ucIcj8Hu0lm3
	 idcGk+6RGVNBwi4rixEnVOWJH2IJ7R5vCZrhAR0e0RRsnI9orE7Og/uOQsvzhDBbH+yq8
	 O8I9DLJKxjrO6Sdq/10XjTGnHWtHob7uhfEF2LoaS8+S33nGwGPnbWKY3FsSKDN7gMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hfDJn2vJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 491CE606A31A
	for <bpf@vger.kernel.org>; Mon, 21 Dec 2026 01:21:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hfDJn2vJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 11A031F000D9;
	Mon, 21 Dec 2026 01:21:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797816070;
	bh=PwHIUb9njviCcf0gQ9IB3vfzc0p6dLUbtbfOg6haJ1g=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hfDJn2vJ4W4dW+KRA+w6akuDi+IFU6JbNQEVNuAk4fS5oHd0gp8Vxukh7FczCh0fq
	 HZVOgse6+qrivf89CG+mhayaEJjwDDZrshjJUPIWO6kl1Eb5RqvSkZstx+//SouBFU
	 Saf29SZr98HqRQgLjd+UnUk4MdPv2rBn5ZSjFDoJ6s2zlI0RYKkNRN/1+3ZMqd44RF
	 StLY7A1ac2+02KB4KFB0VZQtI/i9IZdxoZ8vL4TVzfjmnBX2iX7sgB5+0/2HU0cWpW
	 ojtSBi7JHkNeW8YKqnuerjqX+tpRK6exFI7eJOtQZYZjNBvE1VnwuyI8Osy+Lq/wIm
	 MCIcKLCjAfwkA==
Message-ID: <sashiko-outbox-280805@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v4 6/6] xfrm: clear encapsulation metadata after
 tunnel mode decapsulation
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kyuwon Cho" <kyuwoncho18@gmail.com>
Cc: bpf@vger.kernel.org
In-Reply-To: <13178b0db26fe5b8c0dada9baadbfe320f0c0c00.1797722463.git.kyuwoncho18@gmail.com>
References: <cover.1797722463.git.kyuwoncho18@gmail.com>
 <13178b0db26fe5b8c0dada9baadbfe320f0c0c00.1797722463.git.kyuwoncho18@gmail.com>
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
Date: Mon, 21 Dec 2026 01:21:09 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] xfrm: leave stale tunnel GSO flags after skb_clear_encap() in
  xfrm_input()
--

commit fc3de9c56d61999728ad84d6487e0d6603d310cf
Author: Kyuwon Cho <kyuwoncho18@gmail.com>

xfrm: clear encapsulation metadata after tunnel mode decapsulation

This commit calls skb_clear_encap() in xfrm_input() before re-injecting
a tunnel-mode decapsulated packet through gro_cells_receive().

> diff --git a/net/xfrm/xfrm_input.c b/net/xfrm/xfrm_input.c
> index 5ed87d51392a5..1e7c3a52ac8aa 100644
> --- a/net/xfrm/xfrm_input.c
> +++ b/net/xfrm/xfrm_input.c
> @@ -747,6 +747,7 @@ int xfrm_input(struct sk_buff *skb, int nexthdr, __be=
32 spi, int encap_type)
>  			sp->olen =3D 0;
>  		if (skb_valid_dst(skb))
>  			skb_dst_drop(skb);
> +		skb_clear_encap(skb);

[Severity: High]
Does calling skb_clear_encap() here leave stale tunnel GSO bits (such as
SKB_GSO_IPXIP4) in skb_shinfo(skb)->gso_type?

When a GRO-coalesced IPIP packet (marked with SKB_GSO_IPXIP4 by
ipip_gro_complete()) is decapsulated via xfrm_tunnel_rcv() -> xfrm_input()
and forwarded out a driver like i40e, clearing skb->encapsulation without
clearing gso_type creates a regression.

With skb->encapsulation cleared, i40e_features_check() skips inner-header
validation and i40e_tx_enable_csum() no longer drops the frame.  i40e_tso()
still checks gso_type for SKB_GSO_IPXIP4, writes to stale inner header
offsets (which can precede skb->data), and submits malformed TSO descriptor=
s.

Should this call iptunnel_pull_offloads(skb) instead (handling -ENOMEM from
skb_unclone()), as other tunnel decapsulators do?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797722463.gi=
t.kyuwoncho18@gmail.com?part=3D6
