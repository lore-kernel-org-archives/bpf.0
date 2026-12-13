Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797179222;
	b=daxeALEbtwK/miCPbcshyah/yh4dqkqsPNMj1SBVONpnu8/Y6dOGofLG4icWZtn9iPYc
	 04i4qJUyqcuImbYpXgTENSfJRdMS3I6H5IAg/A3Y8iqLKyL2wiaVYpVsBmCXVEVyOvrL6
	 oem1pvxGqSMsi/gzl0vfrCK8LEgrwFU13IFksBT7Twvl2dGGPUX/mih1AonLDiR/JaMEt
	 +9bqESRB51m6loNcaP4HxUWLBh0Web6egy/zS2JWoNY/FQwOnhBOhCiNVAqvOsYTBPLhq
	 AEBq1+PLVNF0wQMyTutNL0FMBHd6qDpUBSaGFlvWx8a+faFB6joNQA+09Acspp3kiuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797179222;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=M4taM23H0bvg3CPJ36bflpDBtXf+LKrfymWwW+xYaLc=;
	b=X6nHA576xXgUfyBymwWCVJ7KmXCJSlvq7rL6X+Sm2zukJtTZXQ+W7/6m21tMFTFGVx8n
	 g7OnaEsL7+F8bGdOXZxxx/i7/J59RJNa/Rjm9KO3NEgbMZVaDAZrGJ/iPQWgidJrEe5CP
	 GzvOejMwJ7pwTyWecLO2Rb2n5jEH1EwliQyRYhwQcQ6Hj7+EoCaj4QLmNK3y+BMYke06U
	 SSI3VxWZXL4Jrs3YsRs1+BilakVuC3N9msz9OwtTorD5syOKf27RS3VwTBfVpiYSeDSLs
	 +KM5xt1KGNVJuh3s6mS5PY3rVEvOYbrIOM0fvhOjmc2EZrQy/AiAkgHyXbRRc+kDxSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L5NcAf4V;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 681A1606A327;
	Sun, 13 Dec 2026 16:27:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L5NcAf4V
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5FACB1F00936;
	Sun, 13 Dec 2026 16:27:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797179222;
	bh=M4taM23H0bvg3CPJ36bflpDBtXf+LKrfymWwW+xYaLc=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=L5NcAf4VUNwhaDvRH2CKZ0LrcM8y2nZKHSMoAVpZhE9lS53OBlACVv3ysCZa0msYu
	 +ZNXwg9+RzAPAdABEsz5s8OPwqTPF7snz7Nm/EvAzQuKPuZdVs6K/3I1r1RMohiqOW
	 GXeJBPUO3aWz/RxGTAedLRTVKxVMuXBjRt3NvalTrPYwvfaxkyGSY0rQXKyAZz5zex
	 QNBUcRX+06zeahgbwePLmv9TTRPy9ABD0wydfZ0C0eWzUPQebS2D7nNeasdgMVqDoV
	 9BdKpOhXXVQMkGGz8itcOZ2Pz9GqUQUfYH8A6hB6zOvSlguLWE4XdLFX1gAo2IEA7Z
	 vlGXs8cefVM4g==
Subject: Re: [PATCH net v2 2/5] geneve: restore inner protocol after GRO-hint
 decapsulation
From: netdev-bot+sashiko@kernel.org
To: kyuwoncho18@gmail.com
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, dsahern@kernel.org, idosch@nvidia.com, willemb@google.com,
 horms@kernel.org, i.maximets@ovn.org, jbenc@redhat.com, ecree@solarflare.com,
 ecree.xilinx@gmail.com, julius@bairaktaris.de, andrew+netdev@lunn.ch,
 ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org, eddyz87@gmail.com,
 memxor@gmail.com, martin.lau@linux.dev, song@kernel.org,
 yonghong.song@linux.dev, jolsa@kernel.org, emil@etsalapatis.com,
 ihor.solodrai@linux.dev, john.fastabend@gmail.com, sdf@fomichev.me,
 david.lebrun@uclouvain.be, alex.aring@gmail.com, nhudson@akamai.com,
 m.xhonneux@gmail.com, netdev@vger.kernel.org, bpf@vger.kernel.org
Date: Sun, 13 Dec 2026 16:26:59 +0000
Message-ID: <179717921980.3136.9828052222336027994@kernel.org>
In-Reply-To: <24cee3924d3b97573cdd5b22c30c2f4a4e3ea615.1797024885.git.kyuwoncho18@gmail.com>
References: <24cee3924d3b97573cdd5b22c30c2f4a4e3ea615.1797024885.git.kyuwoncho18@gmail.com>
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

- [Medium] In geneve_post_decap_hint() (drivers/net/geneve.c:631), the
  new skb_set_inner_protocol(skb, p) assumes the inner header offsets…

--

geneve: restore inner protocol after GRO-hint decapsulation

This commit makes geneve_post_decap_hint() restore skb->inner_protocol
from the ethertype carried in the GRO hint option. Decapsulation now
invalidates the inner protocol along with the outer encapsulation state.
The inner header offsets are left unchanged, on the assumption that they
still describe the packet that GRO aggregated.

Closes: https://lore.kernel.org/netdev/179680550482.3148.3977482052125443948@kernel.org/

> diff --git a/drivers/net/geneve.c b/drivers/net/geneve.c
> index 0ab729f055ea0..d638da6d0529e 100644
> --- a/drivers/net/geneve.c
> +++ b/drivers/net/geneve.c
> @@ -628,6 +628,7 @@ static int geneve_post_decap_hint(const struct sock *sk, struct sk_buff *skb,
>  	 * After stripping the outer encap, the packet still carries a
>  	 * tunnel encapsulation: the nested one.
>  	 */
> +	skb_set_inner_protocol(skb, p);
>  	skb->encapsulation = 1;

[Severity: Medium]

Does this assumption also hold for SKB_GSO_DODGY skbs? The commit message
says:

  "The inner header offsets still describe the packet aggregated by GRO
  and remain unchanged."

However, geneve_post_decap_hint() also accepts DODGY skbs from tun, tap or
vhost:

	if (unlikely(skb_shinfo(skb)->gso_type & SKB_GSO_DODGY &&
		     !geneve_opt_gro_hint_validate(skb->data, gro_hint)))
		return -EINVAL;

For those skbs, virtio_net_hdr_tnl_to_skb() sets the inner offsets. It
sets an L3 inner protocol and points inner_mac_header at the innermost IP
header:

	skb_set_inner_protocol(skb, inner_isv6 ? htons(ETH_P_IPV6) :
						 htons(ETH_P_IP));
	...
	skb->inner_network_header = inner_nh + skb_headroom(skb);
	skb->inner_mac_header = inner_nh + skb_headroom(skb);

Consider a guest that runs VXLAN inside Geneve with the GRO hint. It
builds the hint from skb->inner_protocol, and VXLAN TX set that to
ETH_P_TEB. So inner_proto_id is 0, and geneve_opt_gro_hint_off() returns
p = ETH_P_TEB:

	*type = proto_id_map[id];

After the added line, the skb has inner_protocol == ETH_P_TEB, but
inner_mac_header points at an IP header, not an Ethernet header.

Suppose this nested-tunnel GSO skb is then forwarded and segmented in
software:

skb_udp_tunnel_segment()
  protocol = skb->inner_protocol;    /* ETH_P_TEB */
  __skb_udp_tunnel_segment()
    mac_len = skb_inner_network_offset() == 0
    skb_mac_gso_segment()
      skb_network_protocol()
        eth = (struct ethhdr *)skb->data;   /* really the IP header */
        type = eth->h_proto;

For IPv4, h_proto would be the first two bytes of the source address.

Wouldn't segmentation then usually fail with -EPROTONOSUPPORT and drop the
packet, or pick the wrong GSO handler?

The same misreading could happen with hardware offload. Some drivers'
features_check reads inner_eth_hdr(skb)->h_proto when inner_protocol is
ETH_P_TEB.

Before this patch, the ETH_P_IP or ETH_P_IPV6 value set by the source
survived iptunnel_pull_header() on this path, and segmentation worked.
Later in the series, iptunnel_pull_offloads() clears inner_protocol
through skb_clear_encap(). That leaves this line as the only thing that
sets the value on the hint path.

A mismatched hint gives the same problem on the L3 side, for example an
inner_proto_id that selects IPv4 when the inner packet is TCPV6.

For DODGY skbs, should the hinted ethertype be checked against the skb's
existing inner offsets? Or should it only be applied when GRO built the
skb?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/cover.1797024885.git.kyuwoncho18%40gmail.com
