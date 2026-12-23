Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798017681;
	b=Y6fdWP+2yfbj6hZejijIhW7kR4Knvn2OlrEpcmV8IL0qsFuOg5UogsKWLeAnK4w7ds6T
	 G+prYE5iGly/K/LZfXoq7AFYE9lcKGr9VnYNUTDCVq3DkrPocw4yBUxhDtvbZqd2HqA2Z
	 +iX2FVbMi/voLhTcMKTS22kcQ7QpG4XwOFAsYfWMqOAg7wbnWgGAIzvBrAfkIFjICxSAD
	 7/0brtYwVWiZ9Wwoj7WLgv0Wi94P/Q+J6reI2RaN0/PS2TuYVXFBTpx/ZmyrDgedF3Vth
	 17ArvTeJkDLM613CZuFlkJx225wPMEFpxO/mJQkLwLGVEykXK3f8ommHgLWesFOyPxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798017681;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ZbMydtRQI92m6kFRQGGnlc5qikYCZXpBPsKZaVFlMG8=;
	b=ULAYp5bB5KWR+NylegwGZLonDezAn/MV2dA8WsQiq1YXYwH6++utLpVcTOsv/qMPt7lO
	 +dOMwhWYvzgCJcZuEbbUTxTxjm0HiXg32jimJ0crBsuSt8pQSiL1uX0HdXJVqAQsz/UjH
	 pgxoeGJGlJHJ3nYRtdHE5W8KXATZAnR5pmL959cAu7ZIfq3ItVTIdApg/LQ3f1U4Ldcre
	 AUC4NdIojizgoxIwQYyCd6vhCikP6vUAcPJdKoPTQzbqTj7tfp894XD9x2lmyJmqnDwpC
	 jzRJaJtvMlK8Y2evNESZDwsD1hLFBCkycqBArtTGKg11722o68yaQJAtcJO/UH9FQQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BJmllign;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE921606A680
	for <bpf@vger.kernel.org>; Wed, 23 Dec 2026 09:21:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BJmllign
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A47C31F000D9;
	Wed, 23 Dec 2026 09:21:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798017680;
	bh=ZbMydtRQI92m6kFRQGGnlc5qikYCZXpBPsKZaVFlMG8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BJmllignMI9mGPodHZhFsfzK3OPwgtFV55f4JIN5oUCspTeli0kzUSIftZxsQBn9/
	 Ct4bzqX6GlMSm5aKW2CSPrRnZhDysHkRL4lNf5gZYXazEKpCVm9tr1i698WtVjkGsz
	 9ZwPXkDvv7ryDncyMvyara/z/rr/rX7st6pe3HHB7bLAS5hrAC0BzVVaR/EEPScCAd
	 QFlRMOXkBACvWnYVuLmPJnSXTUQOtMj1c7UwMoIx18jyEuKyaoaBFk9xlPAymXyDmJ
	 rDIvFt2gP9PZKV9opbznbHhpRjgzVdLTRHdOX3TC+CC0uhr4b8/xLJaNXR0g9xEoVT
	 qW/MnUzmUJhVw==
Message-ID: <sashiko-outbox-285865@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC net-next 5/5] ipvs: use inet_proto_csum_replace*()
 for CHECKSUM_PARTIAL updates
Reply-To: sashiko-reviews@lists.linux.dev
To: lvjunyu <lvjunyu@cmss.chinamobile.com>
Cc: bpf@vger.kernel.org
In-Reply-To: <20261222092050.523576-6-lvjunyu@cmss.chinamobile.com>
References: <20261222092050.523576-1-lvjunyu@cmss.chinamobile.com>
 <20261222092050.523576-6-lvjunyu@cmss.chinamobile.com>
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
Date: Wed, 23 Dec 2026 09:21:20 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] ipvs: tcp_partial_csum_update() and udp_partial_csum_update()
  omit port delta
- [Medium] ipvs: udp_partial_csum_update() omits CSUM_MANGLED_0 for
  complete checksums
--

commit 19492463643e9d118d7430792182dcb3d2885bf1
Author: lvjunyu <lvjunyu@cmss.chinamobile.com>

ipvs: use inet_proto_csum_replace*() for CHECKSUM_PARTIAL updates

This commit replaces the open-coded CHECKSUM_PARTIAL updates in
tcp_partial_csum_update() and udp_partial_csum_update() with calls to
inet_proto_csum_replace*() so that non-offload-target headers carrying a
complete checksum are updated properly.

> diff --git a/net/netfilter/ipvs/ip_vs_proto_tcp.c b/net/netfilter/ipvs/ip=
_vs_proto_tcp.c
> index 25d4576d0e129..30159d4c18a87 100644
> --- a/net/netfilter/ipvs/ip_vs_proto_tcp.c
> +++ b/net/netfilter/ipvs/ip_vs_proto_tcp.c
> @@ -130,23 +130,20 @@ tcp_fast_csum_update(int af, struct tcphdr *tcph,
> =20
> =20
>  static inline void
> -tcp_partial_csum_update(int af, struct tcphdr *tcph,
> -		     const union nf_inet_addr *oldip,
> -		     const union nf_inet_addr *newip,
> -		     __be16 oldlen, __be16 newlen)
> +tcp_partial_csum_update(struct sk_buff *skb, int af, struct tcphdr *tcph,
> +			const union nf_inet_addr *oldip,
> +			const union nf_inet_addr *newip,
> +			__be16 oldlen, __be16 newlen)
>  {
>  #ifdef CONFIG_IP_VS_IPV6
>  	if (af =3D=3D AF_INET6)
> -		tcph->check =3D
> -			~csum_fold(ip_vs_check_diff16(oldip->ip6, newip->ip6,
> -					 ip_vs_check_diff2(oldlen, newlen,
> -						csum_unfold(tcph->check))));
> +		inet_proto_csum_replace16(&tcph->check, skb, oldip->ip6,
> +					  newip->ip6, true);
>  	else
>  #endif
> -	tcph->check =3D
> -		~csum_fold(ip_vs_check_diff4(oldip->ip, newip->ip,
> -				ip_vs_check_diff2(oldlen, newlen,
> -						csum_unfold(tcph->check))));
> +		inet_proto_csum_replace4(&tcph->check, skb, oldip->ip,
> +					 newip->ip, true);
> +	inet_proto_csum_replace2(&tcph->check, skb, oldlen, newlen, true);
>  }

[Severity: High]
Does tcp_partial_csum_update() (and udp_partial_csum_update() below) miss
the transport port delta when the header is not the offload target?

Before calling these helpers, the TCP and UDP SNAT/DNAT handlers rewrite
the source or destination port.  For a non-offload-target CHECKSUM_PARTIAL
header such as an LCO outer UDP header, inet_proto_csum_replace*() updates
a complete checksum in place and the NIC does not recompute it.

Whenever vport !=3D dport, the port change is left out of that checksum and
the peer drops the packet.

Passing oldport and newport with pseudohdr =3D false would cover complete
checksums while staying a no-op for offload-target seeds.  Care is also
needed if an earlier update folds a complete checksum to 0x0000, since
inet_proto_csum_replace*() skips updating when *sum is zero.

[ ... ]

> diff --git a/net/netfilter/ipvs/ip_vs_proto_udp.c b/net/netfilter/ipvs/ip=
_vs_proto_udp.c
> index ab3ab95241687..452184a7534e3 100644
> --- a/net/netfilter/ipvs/ip_vs_proto_udp.c
> +++ b/net/netfilter/ipvs/ip_vs_proto_udp.c
> @@ -118,23 +118,20 @@ udp_fast_csum_update(int af, struct udphdr *uhdr,
>  }
> =20
>  static inline void
> -udp_partial_csum_update(int af, struct udphdr *uhdr,
> -		     const union nf_inet_addr *oldip,
> -		     const union nf_inet_addr *newip,
> -		     __be16 oldlen, __be16 newlen)
> +udp_partial_csum_update(struct sk_buff *skb, int af, struct udphdr *uhdr,
> +			const union nf_inet_addr *oldip,
> +			const union nf_inet_addr *newip,
> +			__be16 oldlen, __be16 newlen)
>  {
>  #ifdef CONFIG_IP_VS_IPV6
>  	if (af =3D=3D AF_INET6)
> -		uhdr->check =3D
> -			~csum_fold(ip_vs_check_diff16(oldip->ip6, newip->ip6,
> -					 ip_vs_check_diff2(oldlen, newlen,
> -						csum_unfold(uhdr->check))));
> +		inet_proto_csum_replace16(&uhdr->check, skb, oldip->ip6,
> +					  newip->ip6, true);
>  	else
>  #endif
> -	uhdr->check =3D
> -		~csum_fold(ip_vs_check_diff4(oldip->ip, newip->ip,
> -				ip_vs_check_diff2(oldlen, newlen,
> -						csum_unfold(uhdr->check))));
> +		inet_proto_csum_replace4(&uhdr->check, skb, oldip->ip,
> +					 newip->ip, true);
> +	inet_proto_csum_replace2(&uhdr->check, skb, oldlen, newlen, true);
>  }

[Severity: Medium]
Can udp_partial_csum_update() turn a nonzero complete UDP checksum into
0x0000?

For a non-offload-target CHECKSUM_PARTIAL packet with a nonzero outer UDP
checksum, inet_proto_csum_replace*() delegates to csum_replace4() /
csum_fold(), which returns 0x0000 instead of CSUM_MANGLED_0 when the sum
folds to 0xffff.

Even when uhdr->check is already 0xffff (CSUM_MANGLED_0), the
unconditional inet_proto_csum_replace2() call with oldlen =3D=3D newlen fol=
ds
it to 0x0000.  IPv6 peers drop such packets as illegal zero-checksum UDP
packets, and IPv4 receivers treat them as having no checksum.

Saving uhdr->check beforehand and setting it to CSUM_MANGLED_0 when it was
nonzero and folded to zero preserves disabled 0x0000 outer checksums while
avoiding zero checksums on checksum-enabled packets.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222092050.5235=
76-1-lvjunyu@cmss.chinamobile.com?part=3D5
