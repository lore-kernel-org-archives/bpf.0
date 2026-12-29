Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798558147;
	b=KbZW8qwWQynF2iy62Y781O6WZ4A6mfAZtPPkLYhjLipxp0cv+1o442az/HxoS0ZOaEGb
	 GXq0/NmBSX4mvZFMPDyBnbk6MFEyILZa9aa3xkMHVX4aywry9AFZhjveGN3frfvaRfQ2D
	 Rm2wf8TA7U+x6oYA/x6qGX6QTVdZGIZ0U05w7He2NA7VbwA9va+GbRFliQ0lGu3cCoRZD
	 SemoybNpNVaJFVvLXf5mhiBIlo8THfcZMakRNWbJ7FAyKBx2MxmTLNMo735/xwsPOBlBF
	 1mYnzFVbl6oVUpsuUalG2YFLLMPLYQjbAXwjV3EOVfxIVSDY+29i6gNHarWMn6iNXJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798558147;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=YmroQ/TtKArBAICvBiXxnONJiRYTMqzq3T3Nj/yadWA=;
	b=B8PI9Npzo1mAcmOLkZQTFK1HsZ6r3lLUOQYiUjzujzehUrsD56lPEumhPvb1qAbrGMf3
	 Ip4anhOS1SwOn/e59M4mEI1WbJeNLed0W8CHjL24n6zuDtw97M09J9exYmG/VL/QaNL1o
	 oQeJ+buSKmF3cIhUCxLKlobWlKOQObAWr1yycHl7VNuYI6VC6xrPJcwW3vMiboO2pM2Z/
	 NK/wVT04ZNjt37BuFtLCHW7ca2F7YoppD4F/BUJk3wFuwYILtFqXTxcnnUI3p/8SuucQa
	 Y1vxU2DWNPiugHcdJe//IqN6w+ijX6bNV7c/AEBmDlU/ZvRx/+FV80aPLayTipJm+iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d8Lplike;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56C11606A31F;
	Tue, 29 Dec 2026 15:29:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d8Lplike
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 292D61F000DA;
	Tue, 29 Dec 2026 15:29:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798558146;
	bh=YmroQ/TtKArBAICvBiXxnONJiRYTMqzq3T3Nj/yadWA=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=d8Lplike7XARj/Vvf2eYVpKcUUutA8e6CGwkk7PufSQgsYJrje2cjrBQYP4NjK1uJ
	 nYLUEMHnh2yx0JGWqckkjZ3FPNQFwIGc6QTYbhsXxrO8YWqupKmBTXyUZWNVo/KjQS
	 72ZK9CFO/S6EnutXn/65kkxkjD1pjTh8nwedYIE6A6+gpWcUApO/JEJv80CxuZGhPN
	 x4qE90jMNNLyFV2vAEASn8ZoGTdpiJtsJyor9qAP3BeUR+lSmEqjyp+vKbiARh/toi
	 uYI9hVEIuRjK/F60ASYb8iuFf3Kx1WsajwA91F3T98Vf0Tku2u0xuyo+KgQVD7BUdt
	 beVTabPMaURqg==
Subject: Re: [PATCH net v2] netkit: limit IFLA_NETKIT_{HEAD,TAIL}ROOM in
 netlink policy
From: netdev-bot+sashiko@kernel.org
To: bestswngs@gmail.com
Cc: daniel@iogearbox.net, razor@blackwall.org, idosch@nvidia.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, bpf@vger.kernel.org,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org, xmei5@asu.edu,
 stable@vger.kernel.org, co+388b6aaeaf83499b@bugs.sh
Date: Tue, 29 Dec 2026 15:29:05 +0000
Message-ID: <179855814569.2435140.6550107355122681933@kernel.org>
In-Reply-To: <20261227092827.19088-2-bestswngs@gmail.com>
References: <20261227092827.19088-2-bestswngs@gmail.com>
X-sashiko-severity: High
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 0 · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

New issues:
- [High] The fix caps headroom only when it is supplied through
  IFLA_NETKIT_HEADROOM at device creation.
- [Low] The commit message says an unbounded tailroom "forces up to 64
  KiB of tailroom reservation on every locally generated skb".
- [Low] netkit_policy now rejects IFLA_NETKIT_HEADROOM and
  IFLA_NETKIT_TAILROOM values above 1024, but the netlink spec was not…

--

netkit: limit IFLA_NETKIT_{HEAD,TAIL}ROOM in netlink policy

This commit caps IFLA_NETKIT_HEADROOM and IFLA_NETKIT_TAILROOM at 1024 bytes
through NLA_POLICY_MAX() in netkit_policy. The goal is to stop an oversized
needed_headroom from truncating skb->network_header, which leads to an out of
bounds link-layer header write in neigh_resolve_output().

> IFLA_NETKIT_HEADROOM and IFLA_NETKIT_TAILROOM accept any u16 value up to
> U16_MAX and store it directly in dev->needed_headroom and
> dev->needed_tailroom. An unbounded tailroom forces up to 64 KiB of
> tailroom reservation on every locally generated skb, and when

[Severity: Low]
This isn't a bug in the code, but is "every locally generated skb" accurate
here?

The common IPv4 datagram path, __ip_append_data() in net/ipv4/ip_output.c,
does not read dev->needed_tailroom. It sizes the allocation from
LL_RESERVED_SPACE(), the extension header length and the dst trailer length:

	alloc_extra = hh_len + 15;
	alloc_extra += exthdrlen;
	...
		alloc_extra += rt->dst.trailer_len;

dst_init() in net/core/dst.c sets trailer_len to 0, and only the xfrm bundle
code later sets it to something else, based on the xfrm state.

The cost applies to paths that do read dev->needed_tailroom, such as
raw_send_hdrinc() in net/ipv4/raw.c, ARP, IGMP and AF_PACKET.

Would "on locally generated skbs in paths that honor dev->needed_tailroom" be
more precise?

> LL_RESERVED_SPACE(dev) exceeds U16_MAX (for example with
> IFLA_NETKIT_HEADROOM = 65535 under userns CAP_NET_ADMIN),
> skb_reset_network_header() truncates the 16-bit skb->network_header
> offset and leaves skb_network_offset(skb) negative (-65536).

[ ... ]

> diff --git a/drivers/net/netkit.c b/drivers/net/netkit.c
> index 0753c0b531c61..edc07d646e1ed 100644
> --- a/drivers/net/netkit.c
> +++ b/drivers/net/netkit.c

[ ... ]

> @@ -1254,8 +1257,8 @@ static const struct nla_policy netkit_policy[IFLA_NETKIT_MAX + 1] = {
>  	[IFLA_NETKIT_MODE]		= NLA_POLICY_MAX(NLA_U32, NETKIT_L3),
>  	[IFLA_NETKIT_POLICY]		= { .type = NLA_U32 },
>  	[IFLA_NETKIT_PEER_POLICY]	= { .type = NLA_U32 },
> -	[IFLA_NETKIT_HEADROOM]		= { .type = NLA_U16 },
> -	[IFLA_NETKIT_TAILROOM]		= { .type = NLA_U16 },
> +	[IFLA_NETKIT_HEADROOM]		= NLA_POLICY_MAX(NLA_U16, NETKIT_HEADROOM_MAX),

[Severity: High]
Can needed_headroom still grow past NETKIT_HEADROOM_MAX through
netkit_set_headroom()? The policy only covers values supplied through the
netlink attribute, while the ndo_set_rx_headroom callback has no upper bound:

drivers/net/netkit.c:netkit_set_headroom() {
	...
	if (headroom < 0)
		headroom = NET_SKB_PAD;
	...
		headroom = max(nk->headroom, nk2->headroom);

		peer->needed_headroom = headroom;
		dev->needed_headroom = headroom;
	...
}

The bridge calls this through br_add_if()->update_headroom() with the largest
headroom among its ports, and OVS does the same in ovs_update_headroom().

>From reading the code (this was not reproduced at runtime), one L2 netkit pair
nk0a/nk0b looks sufficient to ratchet the value up:

  1. enslave nk0a to br0
  2. create a vxlan device on top of nk0b
  3. enslave the vxlan device to br0
  4. repeat steps 2 and 3 with a new vxlan device

In step 2, vxlan_config_apply() in drivers/net/vxlan/vxlan_core.c adds to the
lower device's value without a limit:

	needed_headroom = lowerdev->hard_header_len;
	needed_headroom += lowerdev->needed_headroom;
	...
	needed_headroom += vxlan_headroom(flags);

For IPv4 that is 64 bytes more than nk0b. In step 3 the bridge pushes the
result into nk0a, and netkit_set_headroom() copies it to the peer nk0b, so
each round raises nk0b by 64. vlan_dev_init() allows steps of 4 in the same
way, and macsec_set_head_tail_room() also adds to the lower device's headroom.

Older vxlan devices can be deleted along the way. del_nbp() in
net/bridge/br_if.c only recalculates the headroom when the removed port holds
the current maximum:

	if (netdev_get_fwd_headroom(dev) == br->dev->needed_headroom)
		update_headroom(br, get_max_headroom(br));

Once nk0b's needed_headroom reaches 65506 or more, LL_RESERVED_SPACE(nk0b) is
at least 65536. For example, starting from an allowed value of 40, 1023 rounds
give 65512.

Isn't that the same condition the commit message describes, where
skb->network_header is truncated, skb_network_offset() goes negative and
neigh_resolve_output() moves skb->data out of bounds before
dev_hard_header() writes the link-layer header?

	__skb_pull(skb, skb_network_offset(skb));

The steps are link creation and bridge enslavement, so they need the same
userns CAP_NET_ADMIN as the original trigger.

As a side effect, netkit_fill_info() reports dev->needed_headroom as
IFLA_NETKIT_HEADROOM, so a dump can return a value that the new policy would
reject as input.

Should netkit_set_headroom() clamp the value as well, or should an over-large
offset be rejected where it is consumed?

> +	[IFLA_NETKIT_TAILROOM]		= NLA_POLICY_MAX(NLA_U16, NETKIT_TAILROOM_MAX),

[Severity: Low]
Should the netlink spec be updated along with these two policy entries?

In Documentation/netlink/specs/rt-link.yaml, linkinfo-netkit-attrs still
describes both attributes as plain u16 with no maximum:

      -
        name: headroom
        type: u16
      -
        name: tailroom
        type: u16

A client that follows the spec and sends headroom=2048 in RTM_NEWLINK is now
rejected, and the published description does not explain why.
NETKIT_HEADROOM_MAX and NETKIT_TAILROOM_MAX are private to
drivers/net/netkit.c, so the limit is not visible in
include/uapi/linux/if_link.h either.

Could a "checks: max: 1024" entry be added to both attributes, similar to what
the same file already does for txqlen?

>  	[IFLA_NETKIT_SCRUB]		= NLA_POLICY_MAX(NLA_U32, NETKIT_SCRUB_DEFAULT),

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261227092827.19088-2-bestswngs%40gmail.com
