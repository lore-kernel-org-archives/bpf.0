Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798078842;
	b=lsRDCQKbmvIJHfwQ0XSyLsNg7iNAHNC+KdI4iYq+REAaenV3oB4Tay4Ry646EZ9quu9M
	 QoAZ7aq+LhlZWzvSNwPj8ZRp1aFOnMiE6QPKkTGQE3WjJdeOeqGLmP6AF1xZeoG1f2HUf
	 p+QIlCjWNk3VKt4ab4IHTjIKsr0xhsEwgvTRlr4Ptsbpd8yUirbS9IttBjpfLn0a0Fb+1
	 3hPJWtA2lZGiBU4ZyV92SwWA88lYrPyVcN18FbBjHRtlXnZ4+G5+KDDpMCToceZfGWpt9
	 buYSym1eU7OxjTOG7Fu53JM6IADFthVsfnNEpSEG0fWeb9KGujD1TsWnA/TMr3xgcdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798078842;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=I391qIVazP/iDPrGFc3mCod9acI4K4KGw5+uLngXtU4=;
	b=R9m5Ki4caczxekBivz+aU8jmOWKZP3C9X3KJdbqxD63SIU+jjT8gMnRFYr+sTBpLXvjm
	 H3ppL/xjSX9/7Gr/twBlPwZN1uBN4RKTFDvhGyORC0rCNvFTi3P37CGrdMxGBVzIa5Smj
	 vsOC8t6cZ9I/qyWRjzMPXk7bHZ2hejHox/Q18yW1A+LmwykXQ5OcYojzvt36nHrgJRzod
	 i5l13Yqkr695MPldMtN5m8Ktp0ErFAaomOvIfIV3DuP0KEqKokv5kO4euOMGO+YvfkMpm
	 wN7iWULn3NyKJhnBG/Nw8lrsUip9/sFMVW7KzJJZ3xF0Jq6PEwVqlLYiGL5VIPBJ5uA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=clwjeyhD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0881C606A31A;
	Thu, 24 Dec 2026 02:20:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=clwjeyhD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5F9C51F000D9;
	Thu, 24 Dec 2026 02:20:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798078841;
	bh=I391qIVazP/iDPrGFc3mCod9acI4K4KGw5+uLngXtU4=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=clwjeyhD6QuJbxHcPdtkjkc+AWKcrv5/l27jMzlZuXOhHSGmqKLoRBa4hALlCPbJn
	 GglNRQT8CME2sUC4scDCukwsutRBcohOCeNQM4vUg/051OcVMfGxSyWykED3DWb+9C
	 EOzgBxNATSQk5cjmW06Cbyj6iV49LSfviu9DDoqZK5tejXQ139cscKByN7uwgaTkfd
	 61FR5wV8ZlrCrCfX5QFAHxYYStzzzDk5GPqiIEWm4Q21awsfXYEjbG05mgwM8xPKxi
	 wLGmE5YbrSX4ubEo/tyejkEJGQhKx3DQhwirPr4WZQ33e3Wq4BdGTWsqOUaH2FBLjx
	 O77oFMoIdeiUw==
Subject: Re: [PATCH net v4 3/6] ipv6: clear encapsulation metadata after SRH
 decapsulation
From: netdev-bot+sashiko@kernel.org
To: kyuwoncho18@gmail.com
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, dsahern@kernel.org, idosch@nvidia.com, willemb@google.com,
 horms@kernel.org, i.maximets@ovn.org, jbenc@redhat.com, ecree@solarflare.com,
 ecree.xilinx@gmail.com, jesse@kernel.org, julius@bairaktaris.de,
 hangbin.liu@linux.dev, steffen.klassert@secunet.com,
 herbert@gondor.apana.org.au, andrew+netdev@lunn.ch, ast@kernel.org,
 daniel@iogearbox.net, andrii@kernel.org, eddyz87@gmail.com, memxor@gmail.com,
 martin.lau@linux.dev, song@kernel.org, yonghong.song@linux.dev,
 jolsa@kernel.org, emil@etsalapatis.com, ihor.solodrai@linux.dev,
 john.fastabend@gmail.com, sdf@fomichev.me, david.lebrun@uclouvain.be,
 alex.aring@gmail.com, nhudson@akamai.com, mtottenh@akamai.com,
 aglasgal@akamai.com, m.xhonneux@gmail.com, netdev@vger.kernel.org,
 bpf@vger.kernel.org, ipsec@lists.linux.dev
Date: Thu, 24 Dec 2026 02:20:38 +0000
Message-ID: <179807883892.179043.13906108255319195036@kernel.org>
In-Reply-To: <a5040ce291e42bf5bf9805663b678b6ec3fcc916.1797722463.git.kyuwoncho18@gmail.com>
References: <a5040ce291e42bf5bf9805663b678b6ec3fcc916.1797722463.git.kyuwoncho18@gmail.com>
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

Critical: 0 · High: 1 · Medium: 0 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The commit says it makes both routing-header receive paths
  'invalidate all encapsulation metadata when they expose the inner…

--

ipv6: clear encapsulation metadata after SRH decapsulation

This patch replaces the open-coded skb->encapsulation = 0 in
ipv6_srh_rcv() and ipv6_rpl_srh_rcv() with skb_clear_encap(). The goal is
to stop a stale inner protocol record surviving SRH/RPL decapsulation,
where it can later be reused by an MPLS push and reach ovs_fragment().

Closes: https://lore.kernel.org/netdev/179680550482.3148.3977482052125443948@kernel.org/

> diff --git a/net/ipv6/exthdrs.c b/net/ipv6/exthdrs.c
> index 843f78d2c6c08..ed4d45c6db1c3 100644
> --- a/net/ipv6/exthdrs.c
> +++ b/net/ipv6/exthdrs.c
> @@ -406,7 +406,7 @@ static int ipv6_srh_rcv(struct sk_buff *skb, struct inet6_dev *idev)
>  
>  			skb_reset_network_header(skb);
>  			skb_reset_transport_header(skb);
> -			skb->encapsulation = 0;
> +			skb_clear_encap(skb);

[Severity: High]
The commit message says this makes both paths "invalidate all
encapsulation metadata when they expose the inner packet". Does it do
that for GSO packets?

skb_clear_encap() only resets encapsulation, encap_hdr_csum,
inner_protocol and inner_protocol_type. The tunnel bits in
skb_shinfo(skb)->gso_type stay set.

For a GRO-aggregated stream of outer IPv6 | SRH (segments_left == 0) |
IPv6 | TCP, ip6ip6_gro_complete() has already done this:

net/ipv6/ip6_offload.c:ip6ip6_gro_complete() {
    ...
	skb->encapsulation = 1;
	skb_shinfo(skb)->gso_type |= SKB_GSO_IPXIP6;
    ...
}

ip4ip6_gro_complete() does the same for an IPv4 inner packet. Once
ipv6_srh_rcv() decapsulates and calls netif_rx(), the skb has
encapsulation == 0, but gso_type is still SKB_GSO_TCPV6 | SKB_GSO_IPXIP6
and the inner header offsets are unchanged.

The existing decap helper also clears the gso_type bits:

include/net/ip_tunnels.h:iptunnel_pull_offloads() {
	if (skb_is_gso(skb)) {
		...
		err = skb_unclone(skb, GFP_ATOMIC);
		if (unlikely(err))
			return err;
		skb_shinfo(skb)->gso_type &= ~(NETIF_F_GSO_ENCAP_ALL >>
					       NETIF_F_GSO_SHIFT);
	}

	skb_clear_encap(skb);
	return 0;
}

The sibling SRv6 decap path, decap_and_validate() in
net/ipv6/seg6_local.c, already uses it.

Can the leftover IPXIP6 bit lead to corrupted forwarded packets? One
possible path:

  ipv6_srh_rcv() -> netif_rx()
    -> forward via a seg6 inline route
       -> __seg6_do_srh_inline() moves the IPv6 header and writes a new
          SRH, without touching the inner offsets or gso_type
    -> __skb_gso_segment() keeps NETIF_F_GSO_PARTIAL, because the
       device lists IPXIP6 in gso_partial_features
       -> skb_segment() emits segments that still carry SKB_GSO_IPXIP6
    -> i40e_tso()

i40e_tso() checks only the gso_type tunnel bits, not skb->encapsulation.
It then writes through the stale inner header:

drivers/net/ethernet/intel/i40e/i40e_txrx.c:i40e_tso() {
    ...
		ip.hdr = skb_inner_network_header(skb);
		l4.hdr = skb_inner_transport_header(skb);
		...
			ip.v6->payload_len = 0;
    ...
}

By that point inner_network_header points into the new daddr/SRH bytes,
so every TSO segment would have those bytes zeroed. ice appears to behave
the same way.

This gso_type handling is unchanged from before the patch. Still, the
patch is meant to remove stale encap metadata after SRH decap, and this
piece is still reachable from remote traffic.

Would iptunnel_pull_offloads() be a better fit here, as in
decap_and_validate()? If so, the skb_unclone() failure would need
handling, for example by dropping the skb.

>  			if (hdr->nexthdr == NEXTHDR_IPV4)
>  				skb->protocol = htons(ETH_P_IP);
>  			__skb_tunnel_rx(skb, skb->dev, net);
> @@ -514,7 +514,7 @@ static int ipv6_rpl_srh_rcv(struct sk_buff *skb, struct inet6_dev *idev)
>  
>  			skb_reset_network_header(skb);
>  			skb_reset_transport_header(skb);
> -			skb->encapsulation = 0;
> +			skb_clear_encap(skb);

The same question applies to ipv6_rpl_srh_rcv(). A GRO-aggregated
IPv6 | RPL SRH | IPv6 | TCP packet would leave this path with
SKB_GSO_IPXIP6 still set in gso_type.

>  
>  			__skb_tunnel_rx(skb, skb->dev, net);
>

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/cover.1797722463.git.kyuwoncho18%40gmail.com
