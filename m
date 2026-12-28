Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798467956;
	b=coZqO3ila4A/56dYaF5Aa8B9ILty/IKh0pFAw/R5zhsbVte769PSDreMMUhG2AAR9MT6
	 Pq86SUHiZiQMFDqHTUpejdJDjIkDKcxD4vb/kxY384RRbsbaZ4m1V8ofowGV07Kt6kjIK
	 YhqyvP8+fsuiNhFkUunldaBWEVlghxghW6nsC3sc6REl/QKrZ6j7HN6sNWtHQTnxNAjsx
	 fVeyCxBlv6XLJNijua9afTuGCi04h+IudwldMPw2yT7mn9Oq1UPxMj+WlpohY2qXdXA6M
	 JZrvZLzldi8AZRtm+MZOteFzrpIS4zvQ8CAgmt57CISbn5FAgDOK8HXdCK/i9naCQjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798467956;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=RE/85VV7dViDFDGfYaOgMeZA0It/alVfCxlfmfmI4Wk=;
	b=cij56aulpufszPcseN8qW06b8ki7mtwqdGY2OsMKcEu3A1DAkGAib8JDkhgNjKZg4yRt
	 MeFbezomb4rKluh7Ehb+c/3Z83mv7zKwBPLyUG7sj96WFYQ+/YmA9zLnrP8+DUEzNXo2i
	 ftONUu2w+tnzihqqZ2gCwZ0bBejXkjeWUxTlwp1mvugOl49bpvTJQnDws6NmzYY3CQVbu
	 35OUDBe7EV20OYLa4+iYCfXhFDbR2Moz2rb67ql1h5DYMs42tR2OmfO1dsWo/UDbjFlc/
	 A3AIkrLmcRUtF6kpeqmdKMlzrypvvarpPuVr4lIYykc67HiaH3FO52wamMJ0IjmP0Lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=blackwall.org;
	spf=none smtp.mailfrom=blackwall.org;
	dkim=pass header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b="j5T+Gcd/";
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C266606A68C
	for <bpf@vger.kernel.org>; Mon, 28 Dec 2026 14:25:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C266606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=blackwall.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=blackwall.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=j5T+Gcd/
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bce42696e3so49779675e9.0
        for <bpf@vger.kernel.org>; Mon, 28 Dec 2026 06:25:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blackwall.org; s=google; t=1798467951; x=1799072751; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RE/85VV7dViDFDGfYaOgMeZA0It/alVfCxlfmfmI4Wk=;
        b=j5T+Gcd/KChT8F9JOaeRd/JmEvqTeyyQD0etlikMbuGPXHa65RSoso3wJGsrJJ0M3e
         BeTWF0C1n8ld+iQIvmXg1QHhasscO0KHnzlEqK+IXIQqT74UJ/1yj1G7L8j2uAH9c6ew
         DR+MTSsFfKBjn63Xv+iGNYY8n1xB63t2ujHWe42mTf2KOYi3A5SWHg0S3J7tMif8QrDe
         xTL/DNEYqdNJWwRg7uKRXLWQj3ZAr+Y6bnIiM8a1zU+q1cggh8xjSRAQ+8bmgUQRXsJ+
         vDjklbATsC9mwmeRNHsOwtXDI9QNrff/S0KN359qij/463yHTOU6hPqr01VhtVoTbaDK
         OoSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798467951; x=1799072751;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RE/85VV7dViDFDGfYaOgMeZA0It/alVfCxlfmfmI4Wk=;
        b=Fzn/O/Nak6SzAHS0UyYCocJXD/iBh0vc8YUJ4KzfknIMTAJFQEX1iWJnC7fm4fzD7P
         bwrBAsxdpFNpdJk5DO1NQezYUslAQ16boWB5+9imXqLt3chPbp5auyRliK734N6pSFXe
         7dybGvXvfGhSL6/gVaC/iKeTOQF9BzyEFI6GIVOApy1H2tUXTbYthL+V+WeASzod8xvM
         CUNlCIeAJKleWn37TtvR9XXUYH9wgbQyhEU4oqo1pmxTT4xpwO1eqk2lPv+mrxuPD0Lm
         eFWo18AQrfu7CqPaJDaRKnYNlv7MzSJzSFYtLeYqmzY5+Va2KsWMNib4C78Vsp+SUXEs
         juXw==
X-Forwarded-Encrypted: i=1; AL+hErF8ZAz3T1FKZWsKBkUaBDGEQPse3LagJdgo3ce+Rrax4gQyfXubhkO6nRaxhHqbFdY/gQE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHc7IGB8UjDaF2HAwH3bsrLaXat8Y5NS5U849lmn0doUo0p/zMm
	/hl0zBD8IhtdTnxWW4UxbUXa8el0W4Sj3wDYkejRsQRcTw9ts5B0COMvJKpYUr18NHo=
X-Gm-Gg: AZFdTZexJszrIPigjtF9AlHpMKu0Tz0bMOi7CoH5uAZrvX1+mbZfL/Ufkouh6TT6S3d
	1Nd0BmWgJrSdJNx0phxB1Ec6peM6vOO/bonhipbCX3Cv2NLhNrfo3Y3823e2bYg9aDurUTDieZv
	eGSo8ndWaNcxB6M/ct7KdXJwl4R95yGIF4IsIL7Qr62lkzYWsGRyWOdZxIepkmFCCk/FbLDhv8l
	c3IGIM6mWx0NOb2bv+vFbEbvRL3BKGqM4GsVQBiINXaW2+JETr1TmW9HG0EDry4PTFvby1ZFaWX
	mHm0UFkx+3U29DtB9gNFG3bh+JnRDlGuZogtLYQnwPuAYthoCwnZ5ZvaHRZdpCG/2+fc3kcg0tz
	wQ0SEOlPZwXtKpgr8c59NdoLm0d/ih+qS8xyT7zIBJidByB8CIzzs2pcczt+7mnronmS3Iew9rl
	NH01K8w6bksrR3TC7bBjbjFw7W78+1U55H0gLmeuK0CeOkbN8XmtG5nXvBZyLuG4uS5r2pA6jFT
	3G9OLYzHNMYlAUdk0imOgKF4/NosvxqzfU4fqtWrgg7C5Gedhex11W3Dqnsg88J39DYWuKEzc5e
	QH0ZiXv/fLHCO4/8XJdDBSzofvU/ZeUlvEVbxtROC5STafzVqIlyqnXyj3fNguxVW6r6gBa545f
	0+w==
X-Received: by 2002:a05:600c:3b0e:b0:4bb:e561:dda3 with SMTP id 5b1f17b1804b1-4bdd4b23460mr311279355e9.23.1798467951103;
        Mon, 28 Dec 2026 06:25:51 -0800 (PST)
Received: from [192.168.0.102] ([109.160.72.185])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bddfe1fc2fsm254313705e9.0.2026.12.28.06.25.49
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 28 Dec 2026 06:25:50 -0800 (PST)
Message-ID: <cca066df-e365-4dae-adfa-33bc3d06cb82@blackwall.org>
Date: Mon, 28 Dec 2026 16:25:42 +0200
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net] net: bridge: drop packets without an Ethernet header
To: Minjun Choi <sbfmt06@gmail.com>, Ido Schimmel <idosch@nvidia.com>
Cc: Jamal Hadi Salim <jhs@mojatatu.com>, Jiri Pirko <jiri@resnulli.us>,
 "David S . Miller" <davem@davemloft.net>, Eric Dumazet
 <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
 Simon Horman <horms@kernel.org>, Shmulik Ladkani
 <shmulik.ladkani@gmail.com>, bridge@lists.linux.dev, netdev@vger.kernel.org,
 bpf@vger.kernel.org, stable@vger.kernel.org
References: <20261228115219.875-1-sbfmt06@gmail.com>
Content-Language: en-US
From: Nikolay Aleksandrov <razor@blackwall.org>
In-Reply-To: <20261228115219.875-1-sbfmt06@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/28/26 13:52, Minjun Choi wrote:
> act_mirred can redirect packets from a device without link layer header,
> for example an ip6gre tunnel, to the ingress of an Ethernet device. The
> MAC header offset is then the start of the payload. If the Ethernet device
> is a bridge port, the bridge takes the payload for the Ethernet header,
> and doesn't check that it is long enough.
> 
> The ebtables targets snat, dnat and redirect write to that header. With a
> payload of 8 bytes that ends at skb->end, ebt_snat_tg() writes the last
> four bytes of the new address to struct skb_shared_info. One of them is
> nr_frags, and skb_release_data() then releases whatever is in frags[],
> which is not initialized:
> 
>   BUG: kernel NULL pointer dereference, address: 0000000000000008
>   RIP: 0010:skb_release_data+0xc8/0x200
>    consume_skb
>    dummy_xmit
>    dev_hard_start_xmit
>    __dev_queue_xmit
>    br_dev_queue_push_xmit
>    br_forward_finish
>    __br_forward
>    br_flood
>    br_handle_frame_finish
>    br_handle_frame
>    __netif_receive_skb_core
>    netif_receive_skb
>    tcf_mirred_to_dev
>   Kernel panic - not syncing: Fatal exception in interrupt
> 
> An unprivileged user can do this in a user and network namespace.
> 
> Drop packets with less than ETH_HLEN bytes between the MAC header and
> skb->data. There can be more, a VLAN device with reorder_hdr off leaves
> the tag there. bpf_redirect() and generic XDP also check for the header.
> 
> The bug was found, and this fix and changelog were written, with the help
> of an AI assistant (Claude). It was tested in QEMU on x86-64: the
> reproducer does not crash the kernel anymore, and ping still works between
> bridge ports, with snat and dnat rules, and with a VLAN device as port
> that has reorder_hdr off.
> 
> Fixes: 53592b364001 ("net/sched: act_mirred: Implement ingress actions")
> Cc: stable@vger.kernel.org
> Signed-off-by: Minjun Choi <sbfmt06@gmail.com>
> ---
> The reproducer is not posted here, I send it to the maintainers separately.
> 
> act_mirred itself can't refuse these packets: redirecting packets without a
> link layer header to an Ethernet device is a normal setup, for example from
> ppp to ifb.
> 
>  net/bridge/br_input.c | 6 ++++++
>  1 file changed, 6 insertions(+)
> 
> diff --git a/net/bridge/br_input.c b/net/bridge/br_input.c
> index 74f8436dd90..4ec5b150ad0 100644
> --- a/net/bridge/br_input.c
> +++ b/net/bridge/br_input.c
> @@ -361,6 +361,12 @@ static rx_handler_result_t br_handle_frame(struct sk_buff **pskb)
>  	if (unlikely(skb->pkt_type == PACKET_LOOPBACK))
>  		return RX_HANDLER_PASS;
>  
> +	/* act_mirred can redirect packets here from devices without an
> +	 * Ethernet header.
> +	 */
> +	if (unlikely(skb->data - skb_mac_header(skb) < ETH_HLEN))
> +		goto drop;
> +
>  	if (!is_valid_ether_addr(eth_hdr(skb)->h_source)) {
>  		reason = SKB_DROP_REASON_MAC_INVALID_SOURCE;
>  		goto drop;

Ugh.. so we have to sprinkle this check in multiple places because of broken ways of redirecting.
Very ugly, at least drop the unnecessary comment.

I'd fix this in a more central place for everyone instead of sprinkling these checks all over.

Cheers,
 Nik
