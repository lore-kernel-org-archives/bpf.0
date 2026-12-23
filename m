Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798017680;
	b=rITHcnRfFSRtbZLeofYwg3CHaSbrfTGqecchnwytsgVnBV6fSNPblcg/mc6+g86kIGpV
	 3KJlqsqa/+XnS/iqV0U1qRnn+e1/LhqhvEbwGvgJimoBvAKQRsJty70LJoZ8yruwjrtbc
	 36QAlp2ezVIphUKbaDOqe1/FXsm4/Mu0Ske6yymz/BPgWg6q+WyYYbFdx6yVvobKoi+rl
	 ZV/EYxWZjga5XcoTopcVOaqvDu7hPYJqTvsZd/9AVVenZjUe7+XuhkZoKckCNY19MUreQ
	 GUunSfI/7twAT30zLDSi1+tZpiWXxx0/Y30sgAemnh40Ref/sEoqEWznj7wePApgrmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798017680;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=sn3GHIwAw93/C8aWZwKTv0Z5ZctW3ZhlJ62wCDujIOc=;
	b=EhmQYdHm5gSs3BvcuXIdg/r4vJg+4QzPMG4KGkW122zs4MjS4tW8lI+e+D5fcKtSgK4f
	 f5hSh5mz0Z6fX9/L37Lxighwvj1+wuvWaNUK1cFnXsspKvvT7uoxoOZn20EXPFyBYbiK7
	 2cyI+rOpk3MmPSsSzJUPc4ZKrE6FXHbCumqJtUQIAg9x7QwIcAsZ7RNJwXaWSMyJxXYv+
	 wypb+ne+8IFMB+AToT030XJOwQ2vaJ8iXR6LXMTgCRhPIOi83z+fVXyEq3b9wKO25OZzi
	 QVExlrCFELbkLmQLfYxO0lphmHqf/V1q832NcPlw4JOUCvIxDhmIRbGDjmNtOLCGhSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mVvi8pug;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82287606A33E
	for <bpf@vger.kernel.org>; Wed, 23 Dec 2026 09:21:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mVvi8pug
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 224561F000D9;
	Wed, 23 Dec 2026 09:21:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798017680;
	bh=sn3GHIwAw93/C8aWZwKTv0Z5ZctW3ZhlJ62wCDujIOc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mVvi8pughGcdGYAUSY/Egv/rQ90337LsaPxsBIOVBKADs1Fvn7qbu9N9bIdu5m9rj
	 nx7ACx5jSCRBCQl3aT/TePCP9lhGV5cINwYvbDLJx6VGMk560AXdUGrsxjr8/K+++t
	 dnq8TeUuZ8aInxg1pMWDBdJ/+SeMVmjZL2wL5nVMi84Jt4fNaKHA7CvBkG1ZJzyk8s
	 gnxgi6yt7AsjGy3KvhQd7YEEDipmrv5ySn6ZyFvoap7CrPscvaphk5VD7gfAXIxbu8
	 SgDYLWVBcqm186S4mdf0QkNNauWFt0F+9ZrJAXl9fid9PjHKiapLgg1yLraNfDs46/
	 RXa8hK6megpSQ==
Message-ID: <sashiko-outbox-285864@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC net-next 4/5] netfilter: nft_payload: fix L4 csum
 update for CHECKSUM_PARTIAL
Reply-To: sashiko-reviews@lists.linux.dev
To: lvjunyu <lvjunyu@cmss.chinamobile.com>
Cc: bpf@vger.kernel.org
In-Reply-To: <20261222092050.523576-5-lvjunyu@cmss.chinamobile.com>
References: <20261222092050.523576-1-lvjunyu@cmss.chinamobile.com>
 <20261222092050.523576-5-lvjunyu@cmss.chinamobile.com>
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
Date: Wed, 23 Dec 2026 09:21:19 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] netfilter: nft_payload_l4csum_update() misses CSUM_MANGLED_0
  on LCO/GRO
- [Low] netfilter: nft_payload_l4csum_update() commit log and comment
  contradict code
--

commit 799cbacd490527d6ecd1aa625c3f9d48e4161d13
Author: lvjunyu <lvjunyu@cmss.chinamobile.com>

netfilter: nft_payload: fix L4 csum update for CHECKSUM_PARTIAL

This commit delegates the CHECKSUM_PARTIAL branch of
nft_payload_l4csum_update() to inet_proto_csum_replace_by_diff() instead
of open-coding the offload seed update.

> diff --git a/net/netfilter/nft_payload.c b/net/netfilter/nft_payload.c
> index 5b76af68b7049..6dbb0fa06862f 100644
> --- a/net/netfilter/nft_payload.c
> +++ b/net/netfilter/nft_payload.c
> @@ -742,8 +742,22 @@ static int nft_payload_l4csum_update(const struct nf=
t_pktinfo *pkt,
>  					      tsum);
>  		}
>  	} else {
> -		sum =3D ~csum_fold(csum_add(csum_sub(csum_unfold(sum), fsum),
> -					  tsum));
> +		/* Under CHECKSUM_PARTIAL this is only reached for a network
> +		 * header rewrite, i.e. a pseudo-header change.  Let the
> +		 * helper tell the seed at the offload target apart from a
> +		 * complete checksum (LCO, fraglist GRO) and from a disabled
> +		 * one.  It writes the field in place, so make it writable
> +		 * first; skb_ensure_writable() may move skb->data.
> +		 */

[Severity: Low]
Does a disabled checksum ever reach this branch?

nft_payload_l4csum_update() calls nft_payload_l4csum_offset() before
checking skb->ip_summed, and the IPPROTO_UDP case returns early when
uh->check is zero via nft_payload_udp_checksum().

TCP, UDP-Lite, and ICMPv6 have no disabled checksum mode, so neither this
comment nor the commit message's claim about nocheck tunnels matches the
actual control flow.

> +		if (skb_ensure_writable(skb, l4csum_offset + sizeof(sum)))
> +			return -1;
> +
> +		inet_proto_csum_replace_by_diff((__sum16 *)(skb->data +
> +							   l4csum_offset),
> +						skb, csum_sub(tsum, fsum),
> +						true,
> +						pkt->state->pf =3D=3D NFPROTO_IPV6);
> +		return 0;

[Severity: Medium]
Can this leave a 0x0000 checksum on a UDP or UDP-Lite packet instead of
converting it to CSUM_MANGLED_0?

For LCO or fraglist GRO packets where CHECKSUM_PARTIAL targets the inner
header, inet_proto_csum_replace_by_diff() calls csum_replace_by_diff(),
which can fold to 0x0000 (for example, on a no-op rewrite of a 0xffff
checksum).

Unlike nft_csum_replace() in the non-PARTIAL branch, this path never
converts a zero result to CSUM_MANGLED_0.  For IPv6 UDP and UDP-Lite that
causes the receiver to drop the packet, and for IPv4 UDP it silently
turns a checksummed packet into a nocheck one.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222092050.5235=
76-1-lvjunyu@cmss.chinamobile.com?part=3D4
