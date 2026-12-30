Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798621952;
	b=YMWzD5U3Jb1ST27V9+T8uOuNw4xv9L6vxs09H5o5egxPCmz2dhMIypq/4nnKryJ5gPq7
	 U603WLsRx9LtR0Ii3F4BZ+0kWm5tbqyA5wckCTPPLsTROXkhiutNFnmsL3/iENfTU57rY
	 wIWM0BQJLlVg+x1qre8/SnLewB4plJxDj6h53jfMZhg1m6AgwS7Fd++HCOQT5NnbTGxE/
	 zDYgjcwQGVZrAywTdSk1pPN1ZhXs7SFi3ZtYHddkUFbsTaYqaWw68IUYFfgCrQ/XWUswJ
	 UU+F1Un8xF9ZocFF7UbJSz5PYhB+7kh7KGTrR8Rqkp/XHYTbpORH81fTi7WnZGM/GfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798621952;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=YHRQVxRvFilgx8vChhkx8kxZ6i8u2hd3LpAEdIzkEVY=;
	b=xKZVwgGW3WKodJK/HOdoGSIFC25wChxPj9al1pc/bmNxxVjkJqYRa4w8buANACb44UW6
	 mIefdhTOgw3GK7VsK7/vZ3e1Uz62V9KyjZxE0mSRF/3B1k8IpXasraR5Tjd94sWMZWMN1
	 cG+4eBJS1Va+qa+iGZ5k36Fj3d6dVCPM3j7WPVrBhqvnSFB/Qttx93293FZNg0McItSRp
	 UTIgdwqsZ+shFSsMu00oHGm4EU7Teqf8w9g8albqPjvjmrHcxapFJM1XWia8Ua912Nx+j
	 +IeNom4pU3+WttjJIP5l9CBHAGmOur1S41JTupDqWClntWqd7cBVDNVYHt9jf1MzUoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EggNTuDM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1939D606A31F
	for <bpf@vger.kernel.org>; Wed, 30 Dec 2026 09:12:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EggNTuDM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 91D561F000D9;
	Wed, 30 Dec 2026 09:12:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798621951;
	bh=YHRQVxRvFilgx8vChhkx8kxZ6i8u2hd3LpAEdIzkEVY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EggNTuDMiJXqjaKn8Mi53r2HO/gWOeU02RZxaz1QavGiXQ6t7S6fueLnWyMUzQMjR
	 uxjjoivB20RY3dUKYpw7jywMG9S61MzIw/LBp/CDibH3a4luINrBtqdX7J7nDEjpJ/
	 8wuScaEUAELMmLIYriikT3peqxRpVOXGxDXCtzkukOFQ7wVEVDtASXRV8wEmNYz8ub
	 WrMhYbamIDS7IIOzCooDFMcXvEEBwbDfXtSvFkhj5k5899f7CDf1iwP8ezBFHcHjaS
	 cEB6OPqxamDlT0FRSN8xLAxISLcFY5uMt7pUopRX6FxcGPAOHMrDZQoTMmNOPi5Tmh
	 el/GgYnBm9kjQ==
Message-ID: <sashiko-outbox-292560@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC net-next v3 1/5] net: update complete checksums in
 inet_proto_csum_replace*()
Reply-To: sashiko-reviews@lists.linux.dev
To: lvjunyu <lvjunyu@cmss.chinamobile.com>
Cc: bpf@vger.kernel.org
In-Reply-To: <20261229091148.1522972-2-lvjunyu@cmss.chinamobile.com>
References: <20261222092050.523576-1-lvjunyu@cmss.chinamobile.com>
 <20261229091148.1522972-2-lvjunyu@cmss.chinamobile.com>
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
Date: Wed, 30 Dec 2026 09:12:31 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] net: skb_csum_is_seed() misclassifies nested complete tunnel
  checksums
- [Medium] net: skb_csum_is_seed() misses outer UDP seeds on non-PARTIAL
  GSO skbs
--

commit 9bc29430b12cbd21a2f60e1205abfe604d15a27d
Author: lvjunyu <lvjunyu@cmss.chinamobile.com>

net: update complete checksums in inet_proto_csum_replace*()

This commit adds skb_csum_is_seed() to distinguish pseudo-header checksum
seeds from complete checksums under CHECKSUM_PARTIAL, and updates
inet_proto_csum_replace4(), inet_proto_csum_replace16(), and
inet_proto_csum_replace_by_diff() to use it.

> diff --git a/include/linux/skbuff.h b/include/linux/skbuff.h
> index c609cafc7a14e..ecc01ce2955be 100644
> --- a/include/linux/skbuff.h
> +++ b/include/linux/skbuff.h
> @@ -3265,6 +3265,58 @@ static inline unsigned char *skb_checksum_start(co=
nst struct sk_buff *skb)

[ ... ]

> +static inline bool skb_csum_is_seed(const struct sk_buff *skb,
> +				    const __sum16 *sum)
> +{
> +	const unsigned char *start;
> +	const unsigned char *p =3D (const unsigned char *)sum;
> +
> +	if (skb->ip_summed !=3D CHECKSUM_PARTIAL)
> +		return false;

[Severity: Medium]
Can an outer UDP GSO tunnel checksum hold a pseudo-header seed when
skb->ip_summed is not CHECKSUM_PARTIAL?

With NETIF_F_GRO_FRAGLIST on UDP-encapsulated traffic, udp4_gro_complete()
writes the seed into outer uh->check and sets SKB_GSO_UDP_TUNNEL_CSUM, while
inner tcp4_gro_complete() calls __skb_incr_checksum_unnecessary() and leaves
ip_summed as CHECKSUM_UNNECESSARY or CHECKSUM_COMPLETE.

Rewriting the outer IP address or UDP port via inet_proto_csum_replace*()
then applies the complete-checksum formula to the uncomplemented seed, so
__skb_udp_tunnel_segment() emits segments with bad outer UDP checksums.

> +	start =3D (const unsigned char *)skb_checksum_start(skb);
> +	if (p =3D=3D start + skb->csum_offset)
> +		return true;
> +
> +	if (p >=3D start)
> +		return false;
> +
> +	return (skb_shinfo(skb)->gso_type &
> +		(SKB_GSO_UDP_TUNNEL_CSUM | SKB_GSO_PARTIAL)) =3D=3D
> +		SKB_GSO_UDP_TUNNEL_CSUM;
> +}

[Severity: Medium]
Does treating any field before csum_start as a seed misclassify nested
complete tunnel checksums?

In VXLAN-in-VXLAN encapsulation, __skb_udp_tunnel_segment() converts the
middle UDP checksum to a complete checksum with csum_start still at the
innermost header.  Outer vxlan_build_skb() -> udp_tunnel_handle_partial()
then clears SKB_GSO_PARTIAL and adds SKB_GSO_UDP_TUNNEL_CSUM.

Both the outermost UDP seed and the middle complete checksum now lie before
csum_start.  If bpf_l4_csum_replace() updates the middle checksum via
inet_proto_csum_replace*(), skb_csum_is_seed() falsely returns true and
corrupts it, causing the peer to drop the packet.

Matching only the outermost UDP checksum field rather than any p < start
would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229091148.1522=
972-1-lvjunyu@cmss.chinamobile.com?part=3D1
