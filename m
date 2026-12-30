Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798667324;
	b=FZTD4xnQFG2B/f4VC4moEQaJT1u70ahNF0jFBy3JcrGFwDLdba8Xop0TETvxQ12IshF9
	 Veb+zB3uJGR29bJL0GVyU49vdXiKqI4xq4dAov3YdmqLyl7BbzA2N0v0zAkLPk3FepifJ
	 MYWI992C5x6lUhv+fozvhpctqMDB6o1sPqdEjfmdw2VGZi0s5Hm3AdHdvRQJ2/o1NjV5T
	 GnSwZvyUL28UQk54WW60IlCa2psJ/Td85wExQLlyX2rvPHM0p5UDGW0W9JwIp5XbWRgRq
	 wD0/b1phld8trWkLynNuy9p4obuuG+eMUwFg6PX82fK6f/bK4Dbt4NL1R4PoWk6mPDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798667324;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=mMPNKLr/ckOw4Cll6pOT+UR3WHlLICZoRDo+osf2iTI=;
	b=iwyGuoYoknrWDpQMSBRF/+2Sgyx3VIGJXqd/vmnqNmy4/ryEOcWOo1k4yW9fExdrEV9b
	 qYz3UydLajVB25Zv+YjfGs19hzJZpB1TdrWbnzvMVtCVFi7TwGFkSM/5armRVAoCiW6iK
	 In8VWd744CD87+PDvWUWfdtjHLFVHfrVqeKsWQeEvvW5Kfuu8ISkzxJvFTanQbX+rMVpZ
	 3n3sqKRjVjx+R6lzaJY9NNSoms6JBovrW48Drm3UKst8aBMw/zfml+cHaCTza8HnGRTRS
	 LaGMU9+qlppOnXEyLDMpLXV6y9GIsc5n2qQtkNgT1WNHX5xdq6PUEXJFA6J1+TejQgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nASG3oXm;
	arc=none smtp.remote-ip=74.125.229.6
Received: from mail-dy2-f6.google.com (mail-dy2-f6.google.com [74.125.229.6])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DB16606A687
	for <bpf@vger.kernel.org>; Wed, 30 Dec 2026 21:48:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DB16606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nASG3oXm
Received: by mail-dy2-f6.google.com with SMTP id 5a478bee46e88-38d2a81304dso3612734eec.0
        for <bpf@vger.kernel.org>; Wed, 30 Dec 2026 13:48:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798667323; x=1799272123; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mMPNKLr/ckOw4Cll6pOT+UR3WHlLICZoRDo+osf2iTI=;
        b=nASG3oXmLdx49Pj59NgEVCZMrE2nT4sa8YnKyg/rGG9Bf19g+TJ3Z7NSgrhNYkoLKT
         FS221vzbuY6rxX9hNDDXtvktN0JYTr8UkN+Zl0tPAXaD6OujYiPz9ZRztl0T6yqLtBBY
         kZQKjp2d+xE7NJY2L05r4kcLm7lJGNaillWjGKQ36BCL58ag9IBxzuI4QxZMRwrWZ5/i
         sYolPE8jlyY7vp/zm2PQh1hNJkMi/8gvKEyTZ2uD2Eqky7uyh+eUFxNt59i0gf7EQrlo
         FkmscvtGglhDH2kAg0DtUYStNLlursWRakqpVKq4wVQPrVKlGKTO/H/gykwfYI2J662v
         rvAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798667323; x=1799272123;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mMPNKLr/ckOw4Cll6pOT+UR3WHlLICZoRDo+osf2iTI=;
        b=RfrxENu4Vfjo/+eD0o/7y+d11LBgHIfRiqkooBjfe5omBTvVFd9vLityqftIp8+5Uj
         cYTOVaGStx0hVIHkWCKF4r6tipegpwNpHEPk1J+137S1Kj9ZbIyh6zju37vP4iPKrKmh
         w+eZ5I46QfNq3Ttjj0Ta1nvaeEcC3ZpLYk456iLkQsZbPn7P1VJIAeoQzP0vRSaiLZT4
         2D9edROSg/f/IGMC1CbIiUcVKGX+YUt2C9xaunpZyGXpT7OAoqwTyM+4CmESwTNjpJRd
         bvbTD0fRZX+i9jdSzhI3umkyP9iy0bDAJ0MpOQafxTiqlYDQl8q7OwVUzwOn2n13Ki02
         ZeGg==
X-Forwarded-Encrypted: i=1; AL+hErGD9X/sUfgw8+Hz50E8H/x9YOTpPnGiGPNnSuc3uQwCojxXq+kYrSvJacK/uf+1SUKsrY8=@vger.kernel.org
X-Gm-Message-State: AB4q+uG9LHndFMIv0jiC/d9aEmmPxoNg36TxEOHDS/wQM6Qs1k5OMXoI
	+kNnHnwkVAIJO4Lywro7kUl6bKy0OBNVGKRs0842pzB6Q4qsjgVhZ+3z
X-Gm-Gg: AZFdTZfajiwxrc1hCBItyC5XjkgUmlXWnMCweRaf3aS6YIDAW/yJJP/7L3l1P9X/W2s
	6RDFOWt3OfDc+vGVmzg4hl4/q32nHKJlCH/evVI60CXdQC7YQWRfRm8OT/t/HCnXDeAhEwmXl3e
	gfxyeiZ8RWYEKf3fRGDbErvyt02XWfV99s4ftXFuHZcHg6HYfa0oJwgSUv3b3wTIXrPAD8jLbs8
	X5QbvPhuIgpzzHwWr9P9AJnlLg/ejxu+K2IISJGQMYBdhx6FawfO9m3CHbIURKS8vq1eA5uS35l
	GVCvUMyDs0em/T4xX3PvlWFqPGyzszHKdZl9mq3NKYkUvriFWwSC2JNegjoGTRSg7zVWQ50KbJo
	r9Zu86JZcSuUmsptYcgjPEfAjfZ6fjHyoPYTvfUkw4nAI0Oz7TTlZYCO/6sycQDc38ToIqFulmy
	APFlBqxXMDPu/WZW1nCMUIGtmSoHIPXpMVrQyfRA/XG5xxB9VQvNFzd0kihAjo4DfAPidZ6jMJv
	+zyEzN1ROyn53fFH5H77Vwq75wpqIgdTasWklPMr7dPctQXEv/XTwU9FN9Scb+UbljvabWm4obI
	WJY0tFYFB9puzl+b8UbFKmSbVZwufd7/6GgI9lcuCIgqknwHWB3CEUuGlAGrIsdFPg==
X-Received: by 2002:a05:7300:1345:b0:38a:c470:1ed7 with SMTP id 5a478bee46e88-38d7240d5e3mr7874958eec.1.1798667323239;
        Wed, 30 Dec 2026 13:48:43 -0800 (PST)
Received: from localhost ([2a03:2880:9ff:72::])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d372e570esm51226184eec.21.2026.12.30.13.48.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 13:48:42 -0800 (PST)
Date: Wed, 30 Dec 2026 13:48:37 -0800
From: Stanislav Fomichev <sdf.kernel@gmail.com>
To: Minjun Choi <sbfmt06@gmail.com>
Cc: Magnus Karlsson <magnus.karlsson@intel.com>, 
	Maciej Fijalkowski <maciej.fijalkowski@intel.com>, Stanislav Fomichev <sdf@fomichev.me>, 
	=?utf-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>, "David S . Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, 
	Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>, 
	Willem de Bruijn <willemb@google.com>, Alexei Starovoitov <ast@kernel.org>, 
	Daniel Borkmann <daniel@iogearbox.net>, Jesper Dangaard Brouer <hawk@kernel.org>, 
	John Fastabend <john.fastabend@gmail.com>, netdev@vger.kernel.org, bpf@vger.kernel.org, 
	stable@vger.kernel.org
Subject: Re: [PATCH net v3] xsk: don't expose the TX metadata address as a
 hardware timestamp
Message-ID: <azV7vTmDDvHDJnBj@devvm16445.scu0.facebook.com>
References: <20261230183650.896-1-sbfmt06@gmail.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261230183650.896-1-sbfmt06@gmail.com>

On 12/31, Minjun Choi wrote:
> xsk_skb_metadata() stores the kernel address of the completion timestamp
> field in skb_shinfo(skb)->xsk_meta, which is in a union with hwtstamps.
> That is fine while the skb belongs to the sender. But a packet sent over a
> virtual device such as veth is received with the same shared info, and
> clones for packet sockets share it as well. A socket with
> SOF_TIMESTAMPING_RAW_HARDWARE then gets the address as the hardware
> timestamp of the packet:
> 
>   hardware timestamp -47801047.176400072 is address 0xff562d33803000c8
> 
> An unprivileged user can do this in a user and network namespace. It tells
> them where the kernel maps the umem, that is memory whose content they
> control.
> 
> The skb destructor already knows the umem address of the packet, and the
> metadata is at a fixed offset in front of it. So don't store the pointer,
> but calculate it in the destructor. Packets with a requested timestamp get
> their own destructor for that, so nothing else has to be stored. The
> hwtstamps field then stays zero.
> 
> On 64-bit, destructor_arg holds the address itself, and its lowest bit is
> a flag. An odd address loses that bit, and its timestamp would be written
> one byte too low. So store such an address in struct xsk_addrs, like all
> addresses on 32-bit. The completion ring then also returns it unchanged.
> 
> The bug was found, and this fix and changelog were written, with the help
> of an AI assistant (Claude). It was tested in QEMU, on x86-64 over veth and
> virtio-net with KASAN and with PREEMPT_RT, and on 32-bit x86 over
> virtio-net and e1000, with single and multi-buffer packets, in aligned and
> unaligned mode.
> 
> Fixes: 48eb03dd2630 ("xsk: Add TX timestamp and TX checksum offload support")
> Cc: stable@vger.kernel.org
> Signed-off-by: Minjun Choi <sbfmt06@gmail.com>
> ---
> v3:
>  - Use a separate destructor for packets with a timestamp, so no bit is
>    needed (Stanislav Fomichev)
>  - Keep only the check for odd addresses from v2
> v2: https://lore.kernel.org/netdev/20261229140122.707-1-sbfmt06@gmail.com/
> v1: https://lore.kernel.org/netdev/20261228121924.1200-1-sbfmt06@gmail.com/
> 
> 6.18.y has the same bug, but the code around it differs, so this patch will
> need a backport there.
> 
>  include/linux/skbuff.h |  5 +---
>  net/xdp/xsk.c          | 57 +++++++++++++++++++++++++++++-------------
>  2 files changed, 40 insertions(+), 22 deletions(-)
> 
> diff --git a/include/linux/skbuff.h b/include/linux/skbuff.h
> index c609cafc7a1..2f1338ec2bb 100644
> --- a/include/linux/skbuff.h
> +++ b/include/linux/skbuff.h
> @@ -613,10 +613,7 @@ struct skb_shared_info {
>  	/* Warning: this field is not always filled in (UFO)! */
>  	unsigned short	gso_segs;
>  	struct sk_buff	*frag_list;
> -	union {
> -		struct skb_shared_hwtstamps hwtstamps;
> -		struct xsk_tx_metadata_compl xsk_meta;
> -	};
> +	struct skb_shared_hwtstamps hwtstamps;
>  	unsigned int	gso_type;
>  	u32		tskey;
>  
> diff --git a/net/xdp/xsk.c b/net/xdp/xsk.c
> index 1e9f243de05..28584aa7a1c 100644
> --- a/net/xdp/xsk.c
> +++ b/net/xdp/xsk.c
> @@ -836,7 +836,7 @@ static struct xsk_addrs *xsk_addrs_alloc(struct sk_buff *skb)
>  
>  static int xsk_skb_destructor_set_addr(struct sk_buff *skb, u64 addr)
>  {
> -	if (IS_ENABLED(CONFIG_64BIT)) {
> +	if (IS_ENABLED(CONFIG_64BIT) && likely(!(addr & 0x1UL))) {

nit: this feels like it deserves a comment.. something along the lines
of "can't use the bit trick when the user address is odd, see
xsk_skb_complete_tx_timestamp" or something similar. Fine to go as is,
but if noone pulls within 24h, maybe repost a v4 with a comment
(and carry the acked-by ofc). Thanks!

Acked-by: Stanislav Fomichev <sdf@fomichev.me>
