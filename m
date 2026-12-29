Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798545189;
	b=ljbSnnUI72etSBvRCyzcsCCkpZdq9fjNqnKM+s1pQZ63UoMF2fU0c71Xpvztsb01yRSx
	 BmvwRRVJEPgplI0BqeiH1IrJ76e8bW4kqzUy0pxOF3DyJ8BLUBzPdItxJugftg3QR/E0v
	 v+JY00SWbUiT76jLWwR06k43COk59URK8hxMIdeEM8KWwhBElAqUaPyQR5nywCpUO8l+G
	 p6MiuX4r1HU3hemQGGR6VOriY2rVJnGqUvOLsVWcVn36iH2SAUOQrcGYbIotFaGk2VUQ6
	 zukLcakWvSlL35D6BeXOwFAnFBFty+0WvxOo0M++rfqiu95FgIVqJuuhesAYBbaf9vA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798545189;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=HF0glao80kY2sMh0MY6BWVq4V3hlNxI+9QXHZowu0Zk=;
	b=RW1efrjEK810gQnG+Z29Cemf7dApEsWWFFvBXvOw68INaCch2FFZUrEKBbS3rISDZTkW
	 p45+6dSVSsZaSomA+0H/m2csX3t1WiI5QFSUaAPjF5HgKJX6Po1az0d3hXLyHMmuBOl1s
	 CpADzUqpX7wo2nbn7wMw3XCsKQHjv4Nju68dwoK9/V3nTpWkR02y8njO+DogB9QPaSRFm
	 cFlOn20mMdNlEGbfj5FSlO8tag/oS6Df1NwgsHVTS9wapyI1kM03gdvxdaAMQdWxx9FyQ
	 eoSIjeumCrwjZQehKkY8cT3s/5LjkhA1rMEJqVAlCxYLaFFrMv0eeo+EjphvCHE/itQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZtQbpySo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96759606A31F
	for <bpf@vger.kernel.org>; Tue, 29 Dec 2026 11:53:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZtQbpySo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1CD5B1F000D9;
	Tue, 29 Dec 2026 11:53:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798545189;
	bh=HF0glao80kY2sMh0MY6BWVq4V3hlNxI+9QXHZowu0Zk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZtQbpySoVatYaRyzN6BEYfd3BvD6Xj1DSKA5fpNk308lYN9MXr6/WZifMnGJq2qLM
	 Yfn3wi9AW0DLrLMChGpTTa1BTYT2y3bh9s7pTXpt1mB4zcC4QVWBmGYsFlt6TX6ME8
	 0Y1SO4ogrT1rcXSdxaGswoRkkX2U/Wa0C+L2O47urS7Y8qB0ZXyGrnnbCTAFcAQ8IC
	 d5ID4S5yXa7YECg7/FFlDdkG9CGxADwpalZsgNUTl5ENHO5JyXt9LOdLMUQUFdIUCx
	 vSosGFioGAkstCjyKoYNVs5LB9HusZZd/uyHqss+zLfBrsWUY+iTgcDTWurslmG5RJ
	 hAhtjNLoXyuug==
Message-ID: <sashiko-outbox-291462@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net] net: bridge: drop packets without an Ethernet
 header
Reply-To: sashiko-reviews@lists.linux.dev
To: "Minjun Choi" <sbfmt06@gmail.com>
Cc: bpf@vger.kernel.org
In-Reply-To: <20261228115219.875-1-sbfmt06@gmail.com>
References: <20261228115219.875-1-sbfmt06@gmail.com>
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
Date: Tue, 29 Dec 2026 11:53:08 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Critical] net: sched: incomplete fix leaves act_mirred ingress OOB
  write/reads open
- [Medium] net: bridge: < ETH_HLEN check allows misaligned headers and
  misstates VLAN
- [Low] net: bridge: missing skb_drop_reason on new drop path in
  br_handle_frame()
--

commit daa0642e8137148ec18b1ac0da7924a0ceac2c9a
Author: Minjun Choi <sbfmt06@gmail.com>

net: bridge: drop packets without an Ethernet header

This commit adds a check in br_handle_frame() to drop packets that have
fewer than ETH_HLEN bytes between the MAC header and skb->data.

> diff --git a/net/bridge/br_input.c b/net/bridge/br_input.c
> index 74f8436dd905e..4ec5b150ad0cb 100644
> --- a/net/bridge/br_input.c
> +++ b/net/bridge/br_input.c
> @@ -361,6 +361,12 @@ static rx_handler_result_t br_handle_frame(struct sk=
_buff **pskb)
>  	if (unlikely(skb->pkt_type =3D=3D PACKET_LOOPBACK))
>  		return RX_HANDLER_PASS;
> =20
> +	/* act_mirred can redirect packets here from devices without an
> +	 * Ethernet header.
> +	 */
> +	if (unlikely(skb->data - skb_mac_header(skb) < ETH_HLEN))
> +		goto drop;
> +
>  	if (!is_valid_ether_addr(eth_hdr(skb)->h_source)) {
>  		reason =3D SKB_DROP_REASON_MAC_INVALID_SOURCE;
>  		goto drop;

[Severity: Critical]
Does guarding only br_handle_frame() leave the act_mirred ingress redirect
out-of-bounds write reachable even on a bridge setup?

If an unprivileged user enslaves a BOND_MODE_ALB bond to a bridge and
redirects a short headerless ip6gre packet (< 6 bytes ending at skb->end
with PACKET_HOST) via act_mirred ingress redirect to a bonding slave,
bond_handle_frame() runs before br_handle_frame():

drivers/net/bonding/bond_main.c:bond_handle_frame() {
	...
	if (BOND_MODE(bond) =3D=3D BOND_MODE_ALB &&
	    netif_is_bridge_port(bond->dev) &&
	    skb->pkt_type =3D=3D PACKET_HOST) {
		...
		bond_hw_addr_copy(eth_hdr(skb)->h_dest, bond->dev->dev_addr,
				  bond->dev->addr_len);
	}
	...
}

Because skb->data =3D=3D skb_mac_header(skb), bond_hw_addr_copy() writes 6
bytes past skb->end into struct skb_shared_info, corrupting nr_frags and
crashing in skb_release_data() when br_handle_frame() later drops the skb.

Other Ethernet rx_handlers such as OVS netdev_port_receive(),
hsr_handle_frame(), and macvlan_handle_frame() also assume a full Ethernet
header and remain exposed to unchecked skb_push(ETH_HLEN) or out-of-bounds
reads.

The ppp-to-ifb case uses egress redirect (TCA_EGRESS_REDIR) into
ifb_xmit(), and ifb_ri_tasklet() restores skb->dev to skb->skb_iif before
calling netif_receive_skb().  Validating the link-layer header in
tcf_mirred_to_dev() when want_ingress && m_mac_header_xmit would fix the
root cause for all Ethernet rx_handlers without breaking ppp-to-ifb.

[Severity: Medium]
Should this check be !=3D ETH_HLEN instead of < ETH_HLEN?

The commit message says a VLAN bridge port with reorder_hdr off leaves the
VLAN tag between the MAC header and skb->data, but vlan_do_receive() skips
tag reinsertion when netif_is_bridge_port(vlan_dev) is true, so those
frames still arrive with skb->data - skb_mac_header(skb) =3D=3D ETH_HLEN.

Packets with more than ETH_HLEN bytes there (such as an act_mirred redirect
from a non-bridge VLAN with reorder_hdr off) still enter bridge forwarding,
where br_dev_queue_push_xmit() and maybe_deliver_addr() unconditionally
push ETH_HLEN and corrupt or truncate the transmitted Ethernet header.

[Severity: Low]
Can this drop path set an explicit skb_drop_reason, such as
SKB_DROP_REASON_PKT_TOO_SMALL (as br_dev_xmit() does) or
SKB_DROP_REASON_DEV_HDR?  Every other drop path in br_handle_frame() sets
reason instead of leaving SKB_DROP_REASON_NOT_SPECIFIED.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228115219.875-=
1-sbfmt06@gmail.com?part=3D1
