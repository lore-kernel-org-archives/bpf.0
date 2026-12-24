Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798078839;
	b=W468IfkWMphZpoMGh9OxPJTck2XK42GgmyP/AqqdeS6EzFob44puoruadVw9So9P9Wbd
	 g6GnA/orF9tidx3cSS/U3jy5MnE/Eb1IWRuptuOYtXdjyNPmQ470gBy2me/2IsfHqNtfN
	 d+eTpLyZ2eO7YqLt+5WHG5jqtM5e47Vh55bajgtxGvGeehm2EKW0C3tS0uEfviLemPbIZ
	 /KuKqGpjb456COIki4Gm7kD3ELj/vB39S4o+AeQ6pnqKby3bHqJP2oApfqSuCZ6CEfIAV
	 BVtkEzPzwuUSSj/05x3bGthVDP+faAyotSa2SbiJKNoSHp5gcwKNfbOWUHmGUdpp+NA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798078839;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=wW/IZnKACqhvp6WReuWNPa2yDzD9Wi+OT8pWt4vBp1A=;
	b=QnGbL+Uofdap0XKKF78Lxtppdk3F2mqFcYMeZeRZ7wxIdTuvVFN0qLjNP7EjKHpTWXWK
	 DOQut8p4bnDmE4o+3wjhBXtgyhBEdtkHfv1AghjxDnq32DrYuarre3Jut/OA+ffCXfrNw
	 pPi7uHabGWid5N6zTD+XxgdupmasCtHXzHelNtPb+J/U+kLxyL+rkHQD+DN3LKyBhuGFW
	 Bmayp4HTK44md5qhGcJolRlBaTd4bvrfROyNe5w4ksrXxQ4/EzeesktEx0ibKaFiWC86R
	 YLiHsfr7wI0N2lYXs9Z007MMGWJIwyqu7GwWWP9ZXwwV1FNV68Qj4dDQgxiXY1VzXrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BnPl560i;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C655606A31A;
	Thu, 24 Dec 2026 02:20:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BnPl560i
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7DADF1F000D9;
	Thu, 24 Dec 2026 02:20:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798078838;
	bh=wW/IZnKACqhvp6WReuWNPa2yDzD9Wi+OT8pWt4vBp1A=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=BnPl560irT2z5qtxYd9Q8iAEOSQg/u4gSlaytJsonSTqRtXK7xM3uJHHknyEryapW
	 /n6A9ZDlLkjuIKgd1KjsgjPE9f0VcLS5XRTYLXDiU6z1B6RztS/EEeNa6r1K8jze/S
	 bNBcB89DdkTvUTct4HGDsfplE/HC1TJcwxVWn6Zdz45N1NuFXInflF0dHbjJ40vw5w
	 O/hzv9GeYt9vBX/t6PhcdwMaFlqlXDJgZpvjBSBzbdKIQuUToXSiDKVf4GT87O6aPX
	 KARGpb1FkyQzBkYPq0lvINpAbX7de1BQnd7dziLSYDboPI1PfDqhUVHAYDfBp6EapV
	 n6w2jFWthhVeQ==
Subject: Re: [PATCH net v4 2/6] ip_tunnel: clear encapsulation metadata on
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
Date: Thu, 24 Dec 2026 02:20:36 +0000
Message-ID: <179807883600.179043.6941853886224340831@kernel.org>
In-Reply-To: <5d784bff984ce570e7c115c36d43ec8ecd70fce2.1797722463.git.kyuwoncho18@gmail.com>
References: <5d784bff984ce570e7c115c36d43ec8ecd70fce2.1797722463.git.kyuwoncho18@gmail.com>
X-sashiko-severity: Low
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

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] Concern: iptunnel_pull_offloads() (include/net/ip_tunnels.h) is
  the only decap site this patch moves to skb_clear_encap().

--

ip_tunnel: clear encapsulation metadata on decapsulation

This commit makes iptunnel_pull_offloads() call skb_clear_encap() instead
of only clearing skb->encapsulation. As a result, a stale inner_protocol
and inner header record no longer survive decapsulation.

geneve_post_decap_hint() now saves the inner protocol before
iptunnel_pull_header() and restores it afterwards, so GRO-hinted Geneve
GSO keeps working.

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

[Severity: Low]
This change covers iptunnel_pull_offloads() only. Several other
receive-side decap paths still clear only skb->encapsulation, so they
leave a non-zero skb->inner_protocol behind:

  ipv6_srh_rcv() and ipv6_rpl_srh_rcv() in net/ipv6/exthdrs.c
  bpf_skb_clear_encap() in net/core/filter.c
  the END_DT6 branch of bpf_lwt_seg6_action() in net/core/filter.c
  bpf_skb_net_hdr_pop() in net/core/filter.c
  xfrm_input() in net/xfrm/xfrm_input.c

skb_mpls_push() records a new inner header only when inner_protocol is
zero:

net/core/skbuff.c:skb_mpls_push() {
    ...
	if (!skb->inner_protocol) {
		skb_set_inner_network_header(skb, skb_network_offset(skb));
		skb_set_inner_protocol(skb, skb->protocol);
	}
    ...
}

Suppose a packet is encapsulated twice, decapsulated through one of these
paths, and then has MPLS pushed by OVS. Could it still reach
ovs_fragment()->prepare_frag() with a negative network offset that gets
used as an unsigned copy length?

Later patches in this series appear to convert each of these sites to
skb_clear_encap(). Each of those patches carries its own Fixes: tag:

  "ipv6: clear encapsulation metadata after SRH decapsulation"
  "bpf: clear encapsulation metadata after decapsulation"
  "bpf: drop a stale inner header record when popping header bytes"
  "xfrm: clear encapsulation metadata after tunnel mode decapsulation"

If so, the issue is gone once the whole series is applied, and the gap
exists only in the intermediate state. Is this the intended split?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/cover.1797722463.git.kyuwoncho18%40gmail.com
