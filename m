Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798512517;
	b=nBi6mVRsC9+I0uJu3HVrntBT04HT4a6h5CulvgbUcQSyfFu9+CPi3WnJ3B5QdFIthLIV
	 WAhdVk8SCPHkgwZI3cEGwMYOhMkkcGAyuoASCPdIbVLRtAKQ/2P0EYDRFK8xfKz9+rDOx
	 EqY0tu7dUVNvWg4kWynUhlUthsGzvs+ZCJdKBhG+cql7rCi3VRM2pb9sJyQo+wzfzwQyJ
	 lDqhr6CdmimgIWqamSpD1tcHrWCXfkx6FYQOn1Re1aSOH9t75PKk2OvTlw2CT7/P7sHNZ
	 uvvONG389sJnvmcDUB0rPLj1GKnIRSy51b2ZKsrmUr0dTgywA9sKc47JdE5kem0jhNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798512517;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=KDw/YDGICFyMROawtQmEEy5JI+NGNkuxGFERC5OhPuI=;
	b=Uxov7P5qvNMB6NCFNqhruO4h967e395M8Q5wHl7KXDzBMQmHCoc57toINUFYMsVGNiZJ
	 03dGW6Mvd0BY3W5od/q7KALAiwqsTTyX+q4H0C5Fmzpw6oTNgH/tTH9NaGRERgbseylDU
	 2TPwLzT6ykHzgKUYtnM8n6cvcjJ0RIsuXhO+LWR0gvn/51IbXI04doLYLZQZzHRSi2cfR
	 j6/SmQ3U+se8g/Nf86Hw8AZBqbGMwAgnt7LZfoJElEoHSd2P2Gal5o/4WuQIHwMir0Yob
	 2CaqIhSx2NkNTbT0N9vtGYcRuHVru8nTUZ32t/1hU13JITiiNT8sMPdtNcfRoSRgIwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F2X6X7eo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92937606A689
	for <bpf@vger.kernel.org>; Tue, 29 Dec 2026 02:48:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F2X6X7eo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 514C61F000DA;
	Tue, 29 Dec 2026 02:48:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798512517;
	bh=KDw/YDGICFyMROawtQmEEy5JI+NGNkuxGFERC5OhPuI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=F2X6X7eovU/IUl9hRH7ZmY+jUPqbIm0EApNDJhCrR750Ix5/Y4HZxuOGdmCRNz34F
	 RHn8AH1Nqji9m+AGV8lvg+nLPvbXNQwHIsdjl0cfSZUCVuFWwCJP9sQNMxGL2BxdaL
	 ql0djYfblCM6iqDGPxxNVKQqIoxMCKkXSpx9OoqnhPHFD6GEQ8LlBXoJr9x9FPapN3
	 4hMqKJqt72kqnhlTyYp+0amx1DXWU4LFA9KU5+oBk40YP4XhW9LO6/Iw+YEve2Yic2
	 Zj+qW/MxvV4SZFS83TFq+t1mjFxXmfWIMIbNDPswpHcaxeCNV9P9TmMGkB3GTgEUrL
	 XsdZodrrC3NmQ==
Message-ID: <sashiko-outbox-291111@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC net-next v2 4/5] netfilter: nft_payload: fix L4 csum
 update for CHECKSUM_PARTIAL
Reply-To: sashiko-reviews@lists.linux.dev
To: lvjunyu <lvjunyu@cmss.chinamobile.com>
Cc: bpf@vger.kernel.org
In-Reply-To: <20261228024749.1312869-5-lvjunyu@cmss.chinamobile.com>
References: <20261222092050.523576-1-lvjunyu@cmss.chinamobile.com>
 <20261228024749.1312869-5-lvjunyu@cmss.chinamobile.com>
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
Date: Tue, 29 Dec 2026 02:48:36 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] netfilter: unused skb_copy_bits() in nft_payload_l4csum_update()
--

commit 2d3cf6975469c90b49ba818d54827f15006bfe44
Author: lvjunyu <lvjunyu@cmss.chinamobile.com>

netfilter: nft_payload: fix L4 csum update for CHECKSUM_PARTIAL

This commit delegates the CHECKSUM_PARTIAL branch of
nft_payload_l4csum_update() to inet_proto_csum_replace_by_diff() so that
complete checksums are updated in place while pseudo-header seeds keep the
seed formula, converting a zeroed complete checksum to CSUM_MANGLED_0.

> diff --git a/net/netfilter/nft_payload.c b/net/netfilter/nft_payload.c
> index 5b76af68b7049..310b425785fb6 100644
> --- a/net/netfilter/nft_payload.c
> +++ b/net/netfilter/nft_payload.c
> @@ -742,8 +742,32 @@ static int nft_payload_l4csum_update(const struct nf=
t_pktinfo *pkt,
>  					      tsum);
>  		}
>  	} else {
> -		sum =3D ~csum_fold(csum_add(csum_sub(csum_unfold(sum), fsum),
> -					  tsum));
> +		__sum16 *csump;
> +
> +		/* Under CHECKSUM_PARTIAL this is only reached for a network
> +		 * header rewrite, i.e. a pseudo-header change.  Let the
> +		 * helper tell the seed at the offload target apart from a
> +		 * complete checksum (LCO, fraglist GRO).  It writes the
> +		 * field in place, so make it writable first;
> +		 * skb_ensure_writable() may move skb->data.
> +		 */
> +		if (skb_ensure_writable(skb, l4csum_offset + sizeof(sum)))
> +			return -1;
> +
> +		csump =3D (__sum16 *)(skb->data + l4csum_offset);
> +		inet_proto_csum_replace_by_diff(csump, skb,
> +						csum_sub(tsum, fsum),
> +						true,
> +						pkt->state->pf =3D=3D NFPROTO_IPV6);
> +		/* A complete checksum that folds to zero must be stored as
> +		 * CSUM_MANGLED_0: for IPv6 UDP and UDP-Lite zero is not a
> +		 * valid checksum, and for IPv4 UDP it would turn a
> +		 * checksummed packet into a nocheck one.  A seed may
> +		 * legitimately be zero and must not be mangled.
> +		 */
> +		if (*csump =3D=3D 0 && !skb_csum_is_seed(csump, skb))
> +			*csump =3D CSUM_MANGLED_0;
> +		return 0;

[Severity: Low]
Can skb_copy_bits() move into the non-CHECKSUM_PARTIAL branch?

Now that the CHECKSUM_PARTIAL path updates *csump in place and returns earl=
y,
the unconditional skb_copy_bits() before the branch copies into an unused s=
um
on every CHECKSUM_PARTIAL packet.  skb_ensure_writable() already checks
packet length and fragment readability before accessing skb->data.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228024749.1312=
869-1-lvjunyu@cmss.chinamobile.com?part=3D4
