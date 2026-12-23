Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798017679;
	b=4gXgHkgVb2AF1+/fouwGKIqGSMeMBHHJDJ56EJKl/foQskgBPZGblo8qDPhrETCm/27Q
	 krISfzFcWoBJU7Jjhbz4peAauv6T3e4IFbANbN1KXw0/E9vkx2sRer8cIrtSKG69tYdgK
	 hYU3uf8x55N/FUadk0sKWMqLUHFKnaa5haeOZcSMyUWuCe3PLVOdID0vW1sq9Ddze8Z/K
	 2BIRIM6B0OWrxN1N+G9Vpc1yKAmW1wePvvQrI0D+yNOHJXXtoqBDB5EO/ukfmddq33Phh
	 07fP+YCATA+x8QTuO5ZM1owsfHtnPPJUoAt0nMjpZ2sMMCmd4KAMBBnJatxY9XpklPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798017679;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=uEuR2hDswNUXfh1W9IwWngMowvza9s2/PIAfEDdfUFM=;
	b=gf+wDpma9YwajSJcZ8k99BQ4Wpt5TlkKDrFYyLRh3fSCG8If/9prm6NdsckvUD4MEWMF
	 giJD3JsvfzPvvuVpG/Oi9281oolHb3TjeU3zY85I8i/zfHtBUtg+sYO/VkNHd9PIeLjUl
	 yZl6SiVurXzGFJiTK5sZKK8RTOnWMmDLCD37eVxyofKXX+0/FW+kOG5l7VQE7l2CaLg7M
	 TQf2W4AP2y9qTEm7v2cxwwwIjOWz+bt/GrBDxyGfNogPCaq89QJwAr19mg4vhSRx2y4ez
	 2DjwAlXs5MTbxI734CZlyBO5fDuVYpbrZHC9xbs/N9mGI+C/6RGLe6YjinPSapIIhWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="MyN/TL9y";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AC39606A31A
	for <bpf@vger.kernel.org>; Wed, 23 Dec 2026 09:21:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MyN/TL9y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 086501F000D9;
	Wed, 23 Dec 2026 09:21:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798017679;
	bh=uEuR2hDswNUXfh1W9IwWngMowvza9s2/PIAfEDdfUFM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MyN/TL9yYh6t5EVtTtwTn37qK2YA6Uv1XAZtbG03Zgt2duL6j0Fpe0NXcGMDFUfrv
	 HkWovQ5Nwq5Yocqs5ELADawU9TQ8Y3/THoOXJuElMxoKVZvtVFz1RhVHxkiJ2jRsaz
	 OmAUMYYnklcy/5OcqfY1E0uzkDlSjOfhQIJWo7M9tzYqVgI1k7St/ByymbzoShmnqA
	 tw0xt/zNa9aA29XaShOC8nP7rIbYUIGEniXRBLu1dviBWd0lxiJoM5KrayiMyfHoJo
	 HcFxALVjYFNV6E5Z2tiw1WMqtR7vaosu6+Bhv5bd0cGFQHSk2b8MxYd3Z/g5VAwdt6
	 HMVnlj8b9n6bA==
Message-ID: <sashiko-outbox-285861@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC net-next 1/5] net: update complete checksums in
 inet_proto_csum_replace*()
Reply-To: sashiko-reviews@lists.linux.dev
To: lvjunyu <lvjunyu@cmss.chinamobile.com>
Cc: bpf@vger.kernel.org
In-Reply-To: <20261222092050.523576-2-lvjunyu@cmss.chinamobile.com>
References: <20261222092050.523576-1-lvjunyu@cmss.chinamobile.com>
 <20261222092050.523576-2-lvjunyu@cmss.chinamobile.com>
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
Date: Wed, 23 Dec 2026 09:21:18 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] net: unscoped SKB_GSO_UDP_TUNNEL_CSUM check misclassifies
  inner checksums
- [Medium] net: inet_proto_csum_replace*() fails to exclude
  SKB_GSO_PARTIAL
- [Medium] net: inet_proto_csum_replace*() skips valid and intermediate
  zero checksums
- [Low] net: commit message falsely claims nf_nat and flowtable carry
  workarounds
--

commit 54bac8a16a84b41d4ece480c5e5fb36c1ec66b80
Author: lvjunyu <lvjunyu@cmss.chinamobile.com>

net: update complete checksums in inet_proto_csum_replace*()

This commit updates inet_proto_csum_replace4(), inet_proto_csum_replace16(),
and inet_proto_csum_replace_by_diff() to distinguish complete checksums from
pseudo-header seeds under CHECKSUM_PARTIAL, updating non-zero complete
checksums in place instead of applying the seed formula.

> Rewriting the outer addresses or ports of such a packet through the
> helpers either corrupts the checksum (pseudohdr applies the seed
> formula to a complete checksum, so the delta ends up with the wrong
> sign) or drops the update (no pseudohdr, no-op), and the peer drops
> the packet with a bad outer UDP checksum.  The netfilter NAT path
> and the flowtable fastpath carry local workarounds today; act_nat,
> the OVS actions, IPVS and nft_payload have the same problem.
[ ... ]
> This is the shared-helpers fix that supersedes the netfilter-local
> workarounds (the nf_nat and flowtable series of the same author);
> those can be simplified away once this lands.

[Severity: Low]
Are these references to existing netfilter workarounds accurate for the
current tree?  Neither net/netfilter/nf_nat_proto.c nor
net/netfilter/nf_flow_table_ip.c carries a local LCO workaround today;
nf_nat_ipv4_csum_update() calls inet_proto_csum_replace4() directly and
nf_flow_nat_ip_udp() still uses the original check.  Referencing unmerged
out-of-tree patch series as already present leaves inaccurate history in
the commit log.

> diff --git a/net/core/utils.c b/net/core/utils.c
> index dd86913988f4d..51d35a2610568 100644
> --- a/net/core/utils.c
> +++ b/net/core/utils.c
> @@ -432,10 +432,33 @@ void inet_proto_csum_replace4(__sum16 *sum, struct =
sk_buff *skb,
>  			skb->csum =3D ~csum_add(csum_sub(~(skb->csum),
>  						       (__force __wsum)from),
>  					      (__force __wsum)to);
> -	} else if (pseudohdr)
> -		*sum =3D ~csum_fold(csum_add(csum_sub(csum_unfold(*sum),
> -						    (__force __wsum)from),
> -					   (__force __wsum)to));
> +	} else if (sum =3D=3D (__sum16 *)(skb_checksum_start(skb) +
> +				      skb->csum_offset) ||
> +		   skb_shinfo(skb)->gso_type & SKB_GSO_UDP_TUNNEL_CSUM) {

[Severity: Medium]
Can this unscoped SKB_GSO_UDP_TUNNEL_CSUM check misclassify a complete inner
transport checksum as a pseudo-header seed?

When a non-GSO packet with a complete inner checksum is encapsulated in a
checksummed UDP tunnel and aggregated via inner fraglist GRO,
udp_gro_complete() sets SKB_GSO_UDP_TUNNEL_CSUM and clears encap_mark so
inner tcp4_gro_complete() or udp4_gro_complete() takes the is_flist path.
That leaves the inner transport checksum complete while CHECKSUM_PARTIAL
still points to the outer UDP header.

If inet_proto_csum_replace*() is then called on the inner checksum (for
example via bpf_l4_csum_replace() before decapsulation), the seed formula is
applied to the complete inner checksum, corrupting it and causing peer drop=
s.
The same applies to inet_proto_csum_replace16() and
inet_proto_csum_replace_by_diff(); the SKB_GSO_UDP_TUNNEL_CSUM branch should
verify that sum actually points to the outer UDP checksum field.

[Severity: Medium]
Should this SKB_GSO_UDP_TUNNEL_CSUM check also exclude SKB_GSO_PARTIAL?

When a GSO UDP tunnel skb undergoes GSO-partial segmentation (for example on
a bnxt VF representor forwarding to pf_dev via dev_queue_xmit()),
__skb_udp_tunnel_segment() replaces the outer uh->check seed with a complete
LCO checksum via gso_make_checksum(skb, ~uh->check) while leaving both
SKB_GSO_UDP_TUNNEL_CSUM and SKB_GSO_PARTIAL set and CHECKSUM_PARTIAL pointi=
ng
at the inner header.

A subsequent egress outer IP or UDP port rewrite (such as egress NAT, TC
act_nat, or BPF) then enters the seed branch and corrupts the outer UDP
checksum across every hardware TSO segment, causing peer drops.  The same
applies to inet_proto_csum_replace16() and inet_proto_csum_replace_by_diff(=
);
requiring (skb_shinfo(skb)->gso_type & (SKB_GSO_UDP_TUNNEL_CSUM |
SKB_GSO_PARTIAL)) =3D=3D SKB_GSO_UDP_TUNNEL_CSUM avoids this.

[ ... ]

> +	} else {
> +		/* *sum is not the offload target and does not carry a GSO
> +		 * tunnel seed: it holds a complete checksum - the LCO state
> +		 * of a locally generated encapsulated packet, a fraglist
> +		 * GRO aggregation, or a transport header embedded in an
> +		 * ICMP error - or zero when the tunnel has the outer
> +		 * checksum disabled.  Update a nonzero checksum in place,
> +		 * keep a zero field zero; a zero checksum of a protocol
> +		 * that has no nocheck mode is indistinguishable from the
> +		 * latter and is left alone too.
> +		 */
> +		if (*sum)
> +			csum_replace4(sum, from, to);
> +	}

[Severity: Medium]
Can this if (*sum) guard drop checksum updates when an intermediate or valid
complete checksum is 0x0000?

csum_fold() produces raw 0x0000 whenever a ones-complement sum equals 0xfff=
f.
In multi-step UDP callers such as __udp_manip_pkt() or
__udpv4_gso_segment_csum(), if the IP address update folds the outer UDP
checksum to 0x0000 on an LCO CHECKSUM_PARTIAL packet, the subsequent
inet_proto_csum_replace2() port update is skipped by if (*sum), and the
caller then turns 0x0000 into CSUM_MANGLED_0, silently corrupting the
checksum.

For TCP or ICMP headers embedded in a CHECKSUM_PARTIAL ICMP error (such as =
in
tcp_manip_pkt()), 0x0000 is a valid complete checksum and is left un-update=
d.
In bpf_l4_csum_replace() with BPF_F_MARK_MANGLED_0 | BPF_F_MARK_ENFORCE on a
zero checksum, if (*sum) skips the diff before net/core/filter.c overwrites
*ptr with CSUM_MANGLED_0, violating the UAPI contract.

The same guard is in inet_proto_csum_replace16() and
inet_proto_csum_replace_by_diff(); because a valid UDP CHECKSUM_PARTIAL
pseudo-header seed is never 0x0000, UDP callers can guard on uh->check !=3D=
 0
directly and this else branch can update *sum unconditionally.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222092050.5235=
76-1-lvjunyu@cmss.chinamobile.com?part=3D1
