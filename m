Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798078847;
	b=5ZAFHhlWF/JfZWtwZsD72aJ/iLAXJR8nr/0qaJBCQsjAY1sK3XnEmiijoWACvdqynEo7
	 TlWUOHqqRCj0kZ+KVMp2nyfkCokHFK/B+wxcqHcBlmMhhIaG7tsMFqneUChhm213fQrrh
	 Q/uiesZvDfg9AAJjL/ZwLEdfkytOo0hzUWLLTqoSJifMyrKSzpVbUzyzoo3CABC4Vny6r
	 lkh0PXdEr8X9Co6q2UtKaqvaz2DpkLQJ3xpfwVY6lrbz2jciWBhfCndr8sope0eB4Bb2U
	 HhOUgVykMEo2zfHYZnUyEsDVxr+E/nbfAMfmISm08q+Gka3A4t8vZ4GwIRcTT7q3cDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798078847;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=eYxoIIiEhg1F645ieBvVH35aGBknczC/TrLp+qZ4OqA=;
	b=3H95S8Hvuf2ihUrctSsGAThOaQi/NqhKHlyGCbInYRlpH85nsiPg+UKCViAjuYryBZ60
	 9hUoWjGwzOwOyxwVPOOdTldFNtrZkr95yO/yolao5H/Avfz5PKBfAEkaeNFmfITtddN6r
	 kyj0SrbrgMCMU7km6LqTBJTZYMsxWNmPi9UpFLjDrrQzvcvOgZNU5tuG1vZJmfAUnmjzi
	 JpUaPKRxVSaKIrygw/dXjtNiS+DTGAW+m2IWeH/WKXhkY6KJrYtvFCqq9LsW/klcMQh+v
	 lFzWVZGCJKbl0Q9eNURcpD6VPEVbBbctXN8SUniSHWTxOK0PuVZ4A0xtFJl3D4HVTfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MHVnTEKw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52730606A333;
	Thu, 24 Dec 2026 02:20:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MHVnTEKw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CD91A1F000D9;
	Thu, 24 Dec 2026 02:20:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798078846;
	bh=eYxoIIiEhg1F645ieBvVH35aGBknczC/TrLp+qZ4OqA=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=MHVnTEKwCTO4eA9OHCgrGr0smQvCD9c8jQDUq9fnkWplEfNePXIfy86e2V95yxXOJ
	 UK69eoihTrjIKi74HH6gLbvYp+kNc8Nu/e1V8NYkPUB1g5COW2Wi6XSeZy0XEAyYEL
	 5Ylu3KzKGKhK0dDniUwfZ/BP+CPTIPSRv4MJmcPlTlYbRXm6H4Phfp+7PKMuJEJff1
	 pxPQ+QT968/EXtHeED1rD+MPrKQ2NHxZOQT/GzxzdQmXiTYC83lC4EgCnARpW2xjus
	 5N//bE54oZpx/f87m1h1Mzht2mZvXHs1TRdwww2WFnM1c1leCizJvC5ONmTIP8ZznH
	 BWoyGf1SMrtog==
Subject: Re: [PATCH net v4 6/6] xfrm: clear encapsulation metadata after
 tunnel mode decapsulation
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
Date: Thu, 24 Dec 2026 02:20:44 +0000
Message-ID: <179807884441.179043.6438018916671510086@kernel.org>
In-Reply-To: <13178b0db26fe5b8c0dada9baadbfe320f0c0c00.1797722463.git.kyuwoncho18@gmail.com>
References: <13178b0db26fe5b8c0dada9baadbfe320f0c0c00.1797722463.git.kyuwoncho18@gmail.com>
X-sashiko-severity: Medium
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

Critical: 0 · High: 0 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] In xfrm_input() (net/xfrm/xfrm_input.c:750), the new
  skb_clear_encap() call in the decaps branch clears skb->encapsulation,…

--

xfrm: clear encapsulation metadata after tunnel mode decapsulation

This commit adds skb_clear_encap() to the decaps branch of xfrm_input().
The goal is to drop stale inner protocol and inner header state after
tunnel, BEET or IP-TFS decapsulation, before the inner packet is
re-injected through gro_cells. The commit message says this fixes stale
inner_network_header offsets that MPLS push and OVS fragmentation can
later misuse.

Closes: https://lore.kernel.org/netdev/179752402947.3147.14305599023090182482@kernel.org/

> diff --git a/net/xfrm/xfrm_input.c b/net/xfrm/xfrm_input.c
> index 5ed87d51392a5..1e7c3a52ac8aa 100644
> --- a/net/xfrm/xfrm_input.c
> +++ b/net/xfrm/xfrm_input.c
> @@ -747,6 +747,7 @@ int xfrm_input(struct sk_buff *skb, int nexthdr, __be32 spi, int encap_type)
>  			sp->olen = 0;
>  		if (skb_valid_dst(skb))
>  			skb_dst_drop(skb);
> +		skb_clear_encap(skb);

[Severity: Medium]
Should the tunnel GSO bits in skb_shinfo(skb)->gso_type be cleared here
as well?

As written, a GSO skb leaves this branch with skb->encapsulation == 0
while SKB_GSO_IPXIP4 or SKB_GSO_IPXIP6 is still set. Neither the decaps
branch nor xfrm4_remove_tunnel_encap()/xfrm6_remove_tunnel_encap()
touches gso_type.

Other in-tree decap helpers keep these two pieces of state in step. For
example, iptunnel_pull_offloads() in include/net/ip_tunnels.h:

static inline int iptunnel_pull_offloads(struct sk_buff *skb)
{
	if (skb_is_gso(skb)) {
		...
		err = skb_unclone(skb, GFP_ATOMIC);
		...
		skb_shinfo(skb)->gso_type &= ~(NETIF_F_GSO_ENCAP_ALL >>
					       NETIF_F_GSO_SHIFT);
	}

	skb_clear_encap(skb);
	return 0;
}

bpf_skb_net_shrink() in net/core/filter.c also clears encapsulation
"only when no tunnel GSO flags remain".

Such skbs can reach this path. ipip_gro_complete() sets
skb->encapsulation = 1 and SKB_GSO_IPXIP4. sit_gro_complete(),
ip6ip6_gro_complete() and ip4ip6_gro_complete() do the same with
IPXIP4 or IPXIP6. When no ipip device claims the packet, the call chain
is:

tunnel4 -> xfrm_tunnel_rcv() -> xfrm_input() -> decaps branch

This is the same IPcomp IPIP state path that the commit message
describes.

Once encapsulation is 0, netif_skb_features() no longer masks the skb
with hw_enc_features. A device that advertises NETIF_F_GSO_IPXIP4 then
gets a TSO skb whose flags disagree.

i40e is one example. i40e_tso() picks tunnel TSO from the gso_type
bits, while i40e_tx_enable_csum() builds the tunnel context only when
skb->encapsulation is set:

drivers/net/ethernet/intel/i40e/i40e_txrx.c:i40e_tx_enable_csum() {
    ...
	if (skb->encapsulation) {
	...
	default:
		if (*tx_flags & I40E_TX_FLAGS_TSO)
			return -1;
    ...
}

Take a nested IPIP-in-IPIP GSO skb, for example one built with stacked
ipip devices and sent over veth. The xfrm IPIP state strips the outer
layer, and the remaining IPIP packet is forwarded out such a NIC.

i40e_tx_enable_csum() then takes the non-encap branch and sees
l4_proto == IPPROTO_IPIP with TSO. It returns -1 and the packet is
dropped. Before this patch, encapsulation=1 plus IPXIP4 still described
the remaining tunnel consistently.

In the common single-level GRO case the inner offsets still point at
live headers, so there is no crash. The skb still leaves the decap path
with offload metadata that contradicts itself.

Could the encap GSO bits be stripped here the way
iptunnel_pull_offloads() does it? The skb is already uncloned in
xfrm4/6_remove_tunnel_encap(). If the mismatch is intended, could the
commit message explain why it is acceptable?

>  		if (async)
>  			dev_put(dev);
>  		gro_cells_receive(&gro_cells, skb);

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/cover.1797722463.git.kyuwoncho18%40gmail.com
