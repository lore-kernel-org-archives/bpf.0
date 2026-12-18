Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797620653;
	b=ADKH5YxUR14pQvFty87oWeP4GpJQGs9ZCzjUu8lzdqdreYOks0iHcAHoEgSaE0CZQ9Cs
	 cT8Lqi7SPuD8TWIbwXU5L7tM4fY9SzUABwW13nuaX7J7xdsDgvScWYfAXXzDvfly19FBH
	 dP7gFJwxYy9Pp16OTiF96ZVcjKiEadMV+DAD/Mv84wTwflk1zmX/ZwL6QC8t3e5Px4Bjc
	 jGekZfyygcs+MHdlDPqatp7ZOCcYa0JnZxVhYTJSg9l+l1m/6x8qtQIyDoCltgdy89Z/M
	 PtFztfqKFRZX3DFCm3tk6bQXAKzN0z6qySM1BqxaxS0VfWRuqIXLuut4kAUrSShXn1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797620653;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=xzlNbcGbGaahP0u1GiJMSld7dvLxLJpXTiGPPH8K4Hg=;
	b=A/TD3u3DhXxIuzWgv7b1rdqgOcXQrp4rEGc/fMpTysDwbH4V5qYORWoD/IESSE7KPzYv
	 mDpcb3WgHISwL62U4qCUXuTq4yl8ced+857VlHs/lv30cKprvMLkMgyIwxig4ao1VH4eS
	 sFqO2W8ZpqBglYL+wLsxm3xAzyTtnYORubH91hO5hjDh/dJTG67ir+qG/E34GSW6GyO4K
	 L3XBxfxs4qeg+H7dIT4yLUQkcOqIR2zvufDvPj/3MgfW/0p8pcCOfzMKD9Az71xXcZ76O
	 9Av9CvABIvJjwf7N2L2zVPoD194BtUPLoboZ+VGj/W784sXwmwxbzpscoho/Fi1N2Yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RJYN6f5S;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF323606A680
	for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 19:04:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RJYN6f5S
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 895801F000DC;
	Fri, 18 Dec 2026 19:04:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797620653;
	bh=xzlNbcGbGaahP0u1GiJMSld7dvLxLJpXTiGPPH8K4Hg=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=RJYN6f5SandjbmiM2d4JH2bYrHp1+0xgdOWfRy2QYA/o8/K4QD78PUw22ar36eieL
	 2NhrM1YBbyR70r4HJ2obpjxGGrlAqVwDM3opWaoujHpGNVk0r3/79R11LxmzjmuLfs
	 NsF8BsFrdDxtH5ssvT2VxeScqFyStRd2+XxxwQlht0v92pAfTHzF51WiXJdYmKC0pI
	 y18PBW74E62Qu3wym1lHg6/ZqZfO3uAUix/YrfFLBmFW/QUu9cIcEtNNQ5ryjepLBl
	 JU9f3Fv0n4l9uEOEJjYiF2peO3+cAqxx//IK0cyYXqMV9rbcmWJXfedhK+DBO2c1A8
	 YmriZO3Ueg6sg==
Message-ID: <sashiko-outbox-278472@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next 2/3] bpf: lwt: keep the inner transport header
 of an encapsulated packet
Reply-To: sashiko-reviews@lists.linux.dev
To: "Julius Bairaktaris" <julius@bairaktaris.de>, bpf@vger.kernel.org
In-Reply-To: <20261218184532.1340667-3-julius@bairaktaris.de>
References: <20261218184532.1340667-1-julius@bairaktaris.de>
 <20261218184532.1340667-3-julius@bairaktaris.de>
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
Date: Fri, 18 Dec 2026 19:04:13 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] bpf: split inner headers in bpf_lwt_push_ip_encap() corrupt
  tunnel TSO
- [High] bpf: bpf_lwt_push_ip_encap() keeps unset inner_transport_header
  on flist GRO
- [Low] bpf: multi-line comment in bpf_lwt_push_ip_encap() violates BPF
  style
- [Low] bpf: missing Fixes trailer for commit ca78801a81e0
It also noticed 1 related pre-existing issue this patch does not
introduce:
- [High] bpf: skb->csum corruption in bpf_lwt_push_ip_encap() [1]
--

commit b46ef21744ab41d9bb41aa1351b35cdca9504b5b
Author: Julius Bairaktaris <julius@bairaktaris.de>

> bpf: lwt: keep the inner transport header of an encapsulated packet
>
> bpf_lwt_push_ip_encap() resets the inner headers to the current ones for
> every packet. A forwarded IPIP or SIT packet that is GSO already has its
> inner transport header on its innermost TCP header. The reset moves it
> to the transport header ip_rcv_core() set, the header after the outer
> IPv4 header, which is the middle IP header. qdisc_pkt_len_segs_init()
> then takes the data offset of a TCP header from the source address of
> that IPv4 header: below 80.0.0.0, in 10.0.0.0/8 for example, it is
> below 5 and every such GSO packet is dropped as
> SKB_DROP_REASON_SKB_BAD_GSO; other addresses give the packet a wrong
> length. The reset is there since commit ca78801a81e0 ("bpf: handle GSO
> in bpf_lwt_push_encap").
>
> Keep the inner transport header of a packet that is encapsulated
> already. Its inner network and mac headers still move to the header the
> program pushes the encapsulation in front of: GRE and UDP tunnel GSO
> find the next level there, and IPIP GSO segments the middle header as a
> packet of its own.
>
> Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>

[Severity: Low]
This is a standalone fix for GSO packet drops introduced by commit
ca78801a81e0 ("bpf: handle GSO in bpf_lwt_push_encap").  Should it include:

  Fixes: ca78801a81e0 ("bpf: handle GSO in bpf_lwt_push_encap")

> diff --git a/net/core/lwt_bpf.c b/net/core/lwt_bpf.c
> index 34eb62da18e29..7cbb701c8c90c 100644
> --- a/net/core/lwt_bpf.c
> +++ b/net/core/lwt_bpf.c
> @@ -685,11 +685,18 @@ int bpf_lwt_push_ip_encap(struct sk_buff *skb, void=
 *hdr, u32 len, bool ingress)
>  	if (unlikely(err))
>  		return err;
> =20
> -	/* push the encap headers and fix pointers */
> -	skb_reset_inner_headers(skb);
> +	/* push the encap headers and fix pointers; a packet that is
> +	 * encapsulated already keeps the transport header of its innermost
> +	 * packet as inner transport header
> +	 */

[Severity: Low]
BPF code uses the standard kernel multi-line comment style with the opening
/* on its own line, like the comment a few lines below in
bpf_lwt_push_ip_encap().

> +	if (skb->encapsulation) {
> +		skb_set_inner_network_header(skb, skb_network_offset(skb));
> +	} else {
> +		skb_reset_inner_headers(skb);
> +		skb->encapsulation =3D 1;
> +	}
>  	skb_reset_inner_mac_header(skb);  /* mac header is not yet set */
>  	skb_set_inner_protocol(skb, skb->protocol);

[Severity: High]
Does moving inner_network_header to the middle IP header while keeping
inner_transport_header on the innermost TCP header break tunnel TSO?

struct sk_buff only tracks a single inner layer, and hardware TSO drivers
assume inner_network_header directly encloses inner_transport_header.
Because handle_gso_encap() ORs the outer tunnel flag into a flat gso_type
bitmask, tcp_gso_segment() accepts the 3-IP-header skb via skb_gso_ok() on
NICs advertising tunnel TSO and hands it directly to ndo_start_xmit().

Drivers then use inner_ip_hdr(skb) (the middle IP header) for inner offload
setup: ionic_tx_tcp_inner_pseudo_csum() computes the TCP pseudo-header
checksum from the middle IP addresses and leaves the innermost IP header
unsegmented, corrupting packets on the wire; ice_tx_csum() sees
IPPROTO_IPIP instead of IPPROTO_TCP and drops the TSO packet at TX; and
i40e_tx_enable_csum() computes EXT_IPLEN across both outer and middle IP
headers on GSO_PARTIAL, corrupting the outer IPv4 checksum.

In addition, gso_features_check() and skb_has_ipv6_extension_hdr() inspect
skb_inner_network_offset(skb), so they check IP_DF and IPv6 extension
headers on the middle IP header rather than the innermost one.

When the already-encapsulated packet is a GRE or UDP tunnel rather than
IPIP/SIT, resetting inner_mac_header to the middle IP header also makes
skb_inner_mac_header(skb) - skb_transport_header(skb) negative in
gre_gso_segment() and __skb_udp_tunnel_segment(), dropping the packet with
-EINVAL.

[Severity: High]
Can preserving skb->inner_transport_header when skb->encapsulation is set
retain an unset or wrapped offset on fraglist-GRO packets?

When NETIF_F_GRO_FRAGLIST is enabled on ingress, forwarded encapsulated TCP
packets take the NAPI_GRO_CB(skb)->is_flist early return in
tcp4_gro_complete() or tcp6_gro_complete(), bypassing tcp_gro_complete().
That leaves skb->inner_transport_header at 0 even though ipip_gro_complete()
set skb->encapsulation =3D 1.

Downstream, skb_gso_validate_network_len() -> skb_gso_transport_seglen()
calls inner_tcp_hdrlen(skb) without pskb_may_pull(), reading headroom bytes
and underflowing the unsigned length, and qdisc_pkt_len_segs_init() drops
the packet as SKB_DROP_REASON_SKB_BAD_GSO.  If headroom shrank before
encapsulation (for example via skb_pp_cow_data() ->
skb_headers_offset_update()), the unset 0 wraps around u16 to near 65535
and inner_tcp_hdrlen(skb) reads out of bounds past skb->head.

> -	skb->encapsulation =3D 1;
>  	skb_push(skb, len);
>  	if (ingress)
>  		skb_postpush_rcsum(skb, iph, len);

[Severity: High]
This problem wasn't introduced by this patch, but on the ingress path
skb_postpush_rcsum() folds the caller-supplied hdr buffer into skb->csum
before ip_fast_csum() populates iph->check [1].

When an incoming CHECKSUM_COMPLETE packet is encapsulated with an outer
IPv4 header whose iph->check is 0, skb->csum accumulates the non-zero sum
of the unchecksummed header while ip_fast_csum() later writes iph->check in
place without updating skb->csum.  That leaves skb->csum out of sync with
the packet, causing subsequent checksum verification during local delivery
or tunnel decapsulation to fail and drop the packet.

[1] https://sashiko.dev/#/bug/linux-00db6074-f1af-4b99-92e6-4c4fcf380771

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218184532.1340=
667-1-julius@bairaktaris.de?part=3D2
