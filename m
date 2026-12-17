Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797524032;
	b=K4iFjr5R6NkxbNlCSP4JwTIB/3v5XpT6rqe75rCjqUq7fx5osziGSNIE4FyZguwGaWJk
	 mutoQNLSdbbshSaYqsX3aSGQ9N5duXN5aFqaSjExKSozQvVchUK2M9xfdhRjv4mfO8Qq0
	 P5vBEOz9uhnv3JFj10Ngclq2mWMJEdyvifCaKwRloBVUrUFYMYyZRx3iCGLZ74AgmInib
	 CtDRKBWvS88ecLCaFxri/0BBXwwKq410qJeAmm+ajlZHlaBdANYsyP3H72wgizlZRhMPE
	 79FnzZa8281UoKiyP6oKaR11GhtJiDV+bBby+hCAn/0kyGmun3iTqi2m1wagEd6Ofkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797524032;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=+7J+ZzgvNs/e3g5bpx/W5rQgZpc9KTgJn+G48wXpcDg=;
	b=mrRR65x07oi2H7Evqn96qFGZHLzH+BfOLv7S+nenSDEke/jqyYvf22UAlCv7TySu7ecf
	 ZUiPptW+4ko+6Vj1s4TVhjrPhOJnXUyaM9NqvVq+sRoI/QNkxJPCKY1vzTySY2rHIkPM1
	 Tpbxfm1jgiLiHmQoSuzEhW83kA9b3NmPeN4xkKxmG84M6xBLOlnHjdJu0aW+k8opH4la0
	 Bbe59TCl6aPEM0HXalZJMgr3psyofKY4Kyx8ia1uJDPiOZMaSAc1suPWc50Ad+ngj6msZ
	 S0vVf/43G/mpW9ZEGWO2uyDa/2QykgorhAcKUC3KgXUWcrKA5xoN9U6snctUXpD+sLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DAi6FBtd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21CCC606A32C;
	Thu, 17 Dec 2026 16:13:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DAi6FBtd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DC89F1F00AEC;
	Thu, 17 Dec 2026 16:13:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797524031;
	bh=+7J+ZzgvNs/e3g5bpx/W5rQgZpc9KTgJn+G48wXpcDg=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=DAi6FBtdMsfigFC7efw4mmg9awOT7gb0A3eL4V7wsxpFE2WochaTMwdEPsf4j5xjw
	 7oxI0keC1L8UenJ6bbOZk+iwqyGDz1nyQKMwhs7EVUpvuWL0ca1RuRmCBueeUTDQxr
	 UuBfbweHODwNHNqcql6BWfD1R9KsGzaVYGFkO5U+YJ/W675+DQCg7fqX08vHjdkwYe
	 OZnfaQq+UvPA4Xr4sEcOWzuFoaRtxqdM1pfto7aBMrMLM98N5dxEXLi0gdMOjhPrFP
	 mps9DnJK7TLQvi+38bM6ZcGWt6N1dFptwuTRodVPFrzhPXFhwTkwdOzwGKw01cneJr
	 HlRXtKgtNXDJA==
Subject: Re: [PATCH net v3 3/5] ip_tunnel: clear encapsulation metadata on
 decapsulation
From: netdev-bot+sashiko@kernel.org
To: kyuwoncho18@gmail.com
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, dsahern@kernel.org, idosch@nvidia.com, willemb@google.com,
 horms@kernel.org, i.maximets@ovn.org, jbenc@redhat.com, ecree@solarflare.com,
 ecree.xilinx@gmail.com, jesse@kernel.org, julius@bairaktaris.de,
 andrew+netdev@lunn.ch, ast@kernel.org, daniel@iogearbox.net,
 andrii@kernel.org, eddyz87@gmail.com, memxor@gmail.com, martin.lau@linux.dev,
 song@kernel.org, yonghong.song@linux.dev, jolsa@kernel.org,
 emil@etsalapatis.com, ihor.solodrai@linux.dev, john.fastabend@gmail.com,
 sdf@fomichev.me, david.lebrun@uclouvain.be, alex.aring@gmail.com,
 nhudson@akamai.com, mtottenh@akamai.com, aglasgal@akamai.com,
 m.xhonneux@gmail.com, netdev@vger.kernel.org, bpf@vger.kernel.org
Date: Thu, 17 Dec 2026 16:13:49 +0000
Message-ID: <179752402947.3147.14305599023090182482@kernel.org>
In-Reply-To: <b48e3008f9aec8ecd6d645e1bba6ef3c106abb89.1797260836.git.kyuwoncho18@gmail.com>
References: <b48e3008f9aec8ecd6d645e1bba6ef3c106abb89.1797260836.git.kyuwoncho18@gmail.com>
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 1 (1) · Medium: 0 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The fix is incomplete, even with the whole series applied.

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but the sink the
  commit message names is still unhardened at the end of the series.

--

ip_tunnel: clear encapsulation metadata on decapsulation

This patch makes iptunnel_pull_offloads() call skb_clear_encap(). Before
it only cleared skb->encapsulation. The goal is to stop nested IPIP
decapsulation from leaving a stale inner_protocol and inner_network_header
behind, which skb_mpls_push() and ovs_fragment() later use.

Closes: https://lore.kernel.org/netdev/179638227378.3146.17732161383387547386@kernel.org/

> diff --git a/include/net/ip_tunnels.h b/include/net/ip_tunnels.h
> index 5cccf4c0e6913..90f4c9ca1cc1e 100644
> --- a/include/net/ip_tunnels.h
> +++ b/include/net/ip_tunnels.h
> @@ -669,7 +669,7 @@ static inline int iptunnel_pull_offloads(struct sk_buff *skb)
>  					       NETIF_F_GSO_SHIFT);
>  	}
>  
> -	skb->encapsulation = 0;
> +	skb_clear_encap(skb);
>  	return 0;
>  }

[Severity: High]
Is the nested IPIP case from the commit message fully closed by this
change?

Later patches in the series cover the SRH, RPL and BPF decap paths:
"ipv6: clear encapsulation metadata after SRH decapsulation" and "bpf:
clear encapsulation metadata after decapsulation". The xfrm tunnel-mode
decap still seems to be left out. In net/xfrm/xfrm_input.c:

xfrm4_remove_tunnel_encap() {
    ...
	skb_reset_network_header(skb);
	skb_mac_header_rebuild(skb);
	if (skb->mac_len)
		eth_hdr(skb)->h_proto = skb->protocol;
    ...
}

xfrm6_remove_tunnel_encap() does the same thing. Neither function touches
skb->inner_protocol or the inner_* offsets.

The same [IPIP2][IPIP1][P] packet can reach xfrm instead of ipip_rcv().
On the receiver, an IPcomp tunnel-mode state makes ipcomp_tunnel_create()
create a kernel IPPROTO_IPIP xfrm state in tunnel mode. If no ipip device
matches, the packet goes this way:

xfrm_tunnel_rcv()
  xfrm4_rcv_spi()
    xfrm_input()
      xfrm4_remove_tunnel_encap()

The packet is then re-injected through gro_cells_receive(), and the second
layer is handled the same way. After both layers:

- skb->data is at P.
- inner_network_header is 20 bytes before skb->data.
- inner_protocol is still non-zero, set by skb_set_inner_ipproto() on the
  sender.

xfrm_state_ok() accepts kernel states that match an optional ipcomp
"level use" template, so the policy check passes.

Suppose the packet then reaches an OVS port and gets an MPLS push.
skb_mpls_push() keeps the stale offset:

	if (!skb->inner_protocol) {
		skb_set_inner_network_header(skb, skb_network_offset(skb));
		skb_set_inner_protocol(skb, skb->protocol);
	}

ovs_fragment() then sets skb->network_header = skb->inner_network_header.
That gives the same negative offset and oversized memcpy() in
prepare_frag().

Other combinations reach the same state:

- The outer layer is decapsulated by an xfrm IPIP state and the inner
  layer by ESP tunnel mode.
- xfrm6_tunnel or IPcomp6 is used for IPv6.

Setting this up needs CAP_NET_ADMIN in a userns-owned netns. That is the
same privilege as the reported IPIP case.

Do xfrm4_remove_tunnel_encap() and xfrm6_remove_tunnel_encap() also need
skb_clear_encap()? Alternatively, the clearing could happen at a common
point, or the OVS sink could be hardened.

[Severity: High]
This isn't a bug introduced by this patch, but the sink the commit message
names is still unhardened at the end of the series. In ovs_fragment() in
net/openvswitch/actions.c:

	if (eth_p_mpls(skb->protocol)) {
		orig_network_offset = skb_network_offset(skb);
		skb->network_header = skb->inner_network_header;
	}

	if (skb_network_offset(skb) > MAX_L2_LEN) {

skb_network_offset() returns int and MAX_L2_LEN is an int constant. The
comparison is therefore signed, and a negative offset passes it.

prepare_frag() then does:

	unsigned int hlen = skb_network_offset(skb);
	...
	memcpy(&data->l2_data, skb->data, hlen);

Here data is the per-CPU ovs_frag_data and l2_data is u8[MAX_L2_LEN]. A
negative offset becomes a copy of about 4 GiB out of bounds.

skb_mpls_push() also treats a non-zero inner_protocol as proof that
inner_network_header is valid, and never range-checks it.

Could ovs_fragment() reject skb_network_offset(skb) < 0, or compare as
unsigned? That would block this write no matter which decap path leaves
the stale state behind, including the xfrm path above.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/cover.1797260836.git.kyuwoncho18%40gmail.com
