Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.125
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797297842;
	b=FUVptcy7coPBsHueu4CdGhxxfxfeSmvFlbSDUCgbIxOmz5aREYjE09gHC+69EdWkpET+
	 WzlSExWbE2zgJefm1OEGx5NNYX+gs2l9vgfw2klto+WkOe2sQb3sl7YDUwwLueVbTEeQC
	 OU44XA2I4LsfpkFvW7X/VboPguzF6TWw9N6VtobOcWq6Vm1XhQ2lU/FDXcq3NvIlm+Y4R
	 moJLRaHnAZEXcBOH0Jo8XdmjiODliRbGItSXlmL8VOru9AchDWCEoLS06ZV75x4bX0R6T
	 co4oweCfEOZyU9qz+zwz7+/IKmHe5IyT3LrJ4Q2MODeR2EcFae7BjaBo7JblMnkK0uA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797297842;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=UAJ5wDoj2LjqrBL23BOmarZl4+3GNYqUxOr+fEFcPss=;
	b=0vrBjz1k+Z4MjBCslpx3DDUiebamtdzsEc3hJso8//cm0UH1zB6evi0i7am49EDlUf2Z
	 djQgT4YHSGmGZwgfJHgvvdGDFdbdsr10atYVoUauI9js19mefIC1+AucyepG8uk6HlA+C
	 6QYCGzfRf7xXXz/eMYgi/3IuR3n5aeZ1I7qNyRFZhqwjRLVHUhXhWVc0VXM1rHttupsPC
	 zOxgkUTdjgry/CfDguYNh8YjjdWdsds8sQYrqnXofMojzAgso352nXDQylVUWn6d5Z71V
	 QlL9+QygSkojslfaQgMxN0JeL1DF/TcIAaS6cKxnzdvgkXPTba1VZ4ZfbVesfKD3hNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=dybUntmm;
	arc=none smtp.remote-ip=91.218.175.125
Received: from mta0.migadu.com (out-125.mta0.migadu.com [91.218.175.125])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E673606A329
	for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 01:24:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E673606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=dybUntmm
X-Envelope-To: bpf@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=RJVkCYqrOFEn7efwJytHJOzowSQnUfFC4UW1VXU/1nI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797297839; v=1; x=1797902639;
 b=dybUntmmgx/4YYCICqH6uGkkJSP5iz9U/WqT4As5K0WgIYbeUSlCYuBjj60n9itfikII6bjV
 2wGbTk9ZPA7GwxgUKltBFOGoAnBrt15C1qSqxXex4bqnETfergZP3yzTpS45OKwt8po1QTbfiTv
 4MaIer12spUOJ+c1U1HYPYko=
X-Envelope-To: bpf@vger.kernel.org
Received: by mta12.migadu.com with ESMTPS id 7781d002dd6693dc;
	Tue, 15 Dec 2026 01:23:58 +0000
X-Mizu-Trace-ID: 7781d002dd6693dc
X-Migadu-Flow: FLOW_OUT
Date: Tue, 15 Dec 2026 09:23:44 +0800
From: Hangbin Liu <hangbin.liu@linux.dev>
To: Kyuwon Cho <kyuwoncho18@gmail.com>
Cc: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	David Ahern <dsahern@kernel.org>, Ido Schimmel <idosch@nvidia.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>, Ilya Maximets <i.maximets@ovn.org>,
	Jiri Benc <jbenc@redhat.com>, Edward Cree <ecree@solarflare.com>,
	Edward Cree <ecree.xilinx@gmail.com>,
	Jesse Gross <jesse@kernel.org>,
	Julius Bairaktaris <julius@bairaktaris.de>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	John Fastabend <john.fastabend@gmail.com>,
	Stanislav Fomichev <sdf@fomichev.me>,
	David Lebrun <david.lebrun@uclouvain.be>,
	Alexander Aring <alex.aring@gmail.com>,
	Nick Hudson <nhudson@akamai.com>,
	Max Tottenham <mtottenh@akamai.com>,
	Anna Glasgall <aglasgal@akamai.com>,
	Mathieu Xhonneux <m.xhonneux@gmail.com>, netdev@vger.kernel.org,
	bpf@vger.kernel.org
Subject: Re: [PATCH net v3 4/5] ipv6: clear encapsulation metadata after SRH
 decapsulation
Message-ID: <ayCWoKtToenIAVxk@fedora>
References: <cover.1797260836.git.kyuwoncho18@gmail.com>
 <5394d52ad7a1d297db74fd491cc453578304ba2c.1797260836.git.kyuwoncho18@gmail.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <5394d52ad7a1d297db74fd491cc453578304ba2c.1797260836.git.kyuwoncho18@gmail.com>

On Tue, Dec 15, 2026 at 01:13:01AM +0900, Kyuwon Cho wrote:
> The SRv6 and RPL receive paths clear skb->encapsulation after removing an
> encapsulating routing header, but leave the inner protocol record behind.
> Nested encapsulation can therefore leave inner_network_header before
> skb->data after the second decapsulation.
> 
> The stale record can later be reused by an MPLS push and reach
> ovs_fragment() as a negative network offset.  Use skb_clear_encap() so
> both routing-header receive paths invalidate all encapsulation metadata
> when they expose the inner packet.
> 
> Fixes: 1ababeba4a21 ("ipv6: implement dataplane support for rthdr type 4 (Segment Routing Header)")
> Fixes: 8610c7c6e3bd ("net: ipv6: add support for rpl sr exthdr")
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://lore.kernel.org/netdev/179680550482.3148.3977482052125443948@kernel.org/
> Signed-off-by: Kyuwon Cho <kyuwoncho18@gmail.com>
> ---
>  net/ipv6/exthdrs.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
> 
> diff --git a/net/ipv6/exthdrs.c b/net/ipv6/exthdrs.c
> index 843f78d2c6c0..ed4d45c6db1c 100644
> --- a/net/ipv6/exthdrs.c
> +++ b/net/ipv6/exthdrs.c
> @@ -406,7 +406,7 @@ static int ipv6_srh_rcv(struct sk_buff *skb, struct inet6_dev *idev)
>  
>  			skb_reset_network_header(skb);
>  			skb_reset_transport_header(skb);
> -			skb->encapsulation = 0;
> +			skb_clear_encap(skb);
>  			if (hdr->nexthdr == NEXTHDR_IPV4)
>  				skb->protocol = htons(ETH_P_IP);
>  			__skb_tunnel_rx(skb, skb->dev, net);
> @@ -514,7 +514,7 @@ static int ipv6_rpl_srh_rcv(struct sk_buff *skb, struct inet6_dev *idev)
>  
>  			skb_reset_network_header(skb);
>  			skb_reset_transport_header(skb);
> -			skb->encapsulation = 0;
> +			skb_clear_encap(skb);
>  
>  			__skb_tunnel_rx(skb, skb->dev, net);
>  
> -- 
> 2.43.0
> 

Reviewed-by: Hangbin Liu <liuhangbin@kylinos.cn>
