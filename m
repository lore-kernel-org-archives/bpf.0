Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798468222;
	b=TXTQJTmmpNbv/Q2t/R9gyYRQVMJrqnI4E0fhm7Gy7W6sat6XPazaRk2MZma93zhzhhEz
	 n0Q1CxtKhID8EPWRFm7NRtsNGMFCKXXOh7nD7HwuvMeM1QcfyWRqSX7/TmuULWbUVVRIj
	 EtV/O9fJV4SU4b8Ip2MkQnOCvzZKPsfYclCe9FKg4oQDyiR3SRw2fXFIllUJQyEOyV42I
	 m8uazNh+nVg1kaHXeA85/Q09c2fjT6GUuTYMhXkvp3TZwgt6nvjCug54656dkMHC5nF/Y
	 +Jft4awvC5YXMIpYDVrJY0/UNmnajVX0X9zWYhOOzim7AqkwBCnKNHUXr/21tAmfZGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798468222;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=cIFLCi0Ipncpy0n9kp97aXKzR3QJThA7bXtOkjKc3rU=;
	b=EniuynNfM1C5zXT5XNLETfpARnL7pGi2vQAnkv2L2aVssu7TprcIhK9wbnHcp8lXIkaD
	 KeIvjYqs0wN6bGoO4cyp9YDYifjfMVAR5NZTWemjiDqLqmyX+Y3ZXagKlkJX5a54GIVC/
	 TYiwOnbMxfIcMiHRIM2FnP94qQuH/Z9XgAio4Qt9KeNJcC4JeoFCePqaOtdRaSfTVItA1
	 l52QRNPF+u9eygegulfJOE5DGx4i1t0hsl45vNK8H2jZYfy7P4Yd9uQ/YSiKDGoqwIiwV
	 iRI3Zm0sh6c8xrnIRvMY4jo2AaCKbqe6oUU2D0Kuef221JwLpir6TsBYltdM2AeSE+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=blackwall.org;
	spf=none smtp.mailfrom=blackwall.org;
	dkim=pass header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=f8iNRTKx;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37317606A699
	for <bpf@vger.kernel.org>; Mon, 28 Dec 2026 14:30:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37317606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=blackwall.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=blackwall.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=f8iNRTKx
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bdd71a0288so31692175e9.1
        for <bpf@vger.kernel.org>; Mon, 28 Dec 2026 06:30:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blackwall.org; s=google; t=1798468219; x=1799073019; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cIFLCi0Ipncpy0n9kp97aXKzR3QJThA7bXtOkjKc3rU=;
        b=f8iNRTKxJRMs0sRXpaeojzY6kr2PUidqXIwWlDABBzcMjDwu5D+KZTNpySpR/vAhzP
         OL34gvFYClXP1su1sEqrj13uepjofFf/vKlxR44aO6IQX1yNygaNNgeJ4jlvKYOwBAYy
         ZZm59jYSuTI679dgCVVV+IbF23kE+KaTSLpcnQXyvT+MyuhQuJ1d+Kyuv7OsU2sluCpI
         ODoSLq3eXhMyCbT6vbRcoCb7T+xGw7/0Vgm6+Q0eom6zIgkNFtcr6gLVrbGTjY6eucg6
         UI2wnh9WTiKCjk95gkHSY5Hv4tdO8IqG/jHg4kBoD6LHQuHd4UySnX+A159o6+fQDgpF
         0koA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798468219; x=1799073019;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cIFLCi0Ipncpy0n9kp97aXKzR3QJThA7bXtOkjKc3rU=;
        b=BoGTpEWz/Wd16yDVLfEZYgN9dTvU9tfcqVs+wxw1sYgdaWuTFBhanYqxriQGHFvf9D
         OavBzOPS1UsBunowgOOhSMD4sCStnMy1kYC31YISFReWWKsBSki5b0MVK9Mb4rht77AE
         N+JtbDE0VIYXg6bpgInR58XI+4dRIi5dan8YIP64VXq+1viq68jF/cuuUvngSGiSQXOS
         knSm3/IqB+UCCZuSbnwHh1/QSz8VVq9ZIffx/gCAYceSZtXsOKFgT4qy/n+twKMUq2OE
         7khtqoE6r0GWyh2fFL2TQH6PMN2c2kBNOD/WfXBxOrznzttSl6XEzoJMCFNZPg4Tcd3M
         Qvxw==
X-Gm-Message-State: AB4q+uGq3FxkABlHZgTQBuiEevZO5FSzr3I7zPm21Lh0AIKDH+jCCnzK
	3PzelrYzN7JsNuB42ECNbjRaRuqjKdAYkf0GhEDwEYCnlWXt088tAqteB7bSySNbHLY=
X-Gm-Gg: AZFdTZeA+ogXd/5DZUgS6b95ZMj5UNE8XIzIkED7PS/AVrmqMlUm/zYOXrAwJr5ub6y
	vWy7YEb3wJNKVbTInMR6xX9XYkgUhetTbPnSo3xijWCUHcYqpzh8MtR6J41+ZpQIMbPluTYcbeg
	caHCZg9yW8aPdush2lLlljC8BdFTL6bgEGe5ZPWRrzKae+Gp0BGffBpedVHdiuFxeSgeK7et2sW
	NgMDtW1iZjuHuZrDOHuEXdWYD4C1yZMHlAp/Bvab7sxETC+EjwMnSK4Y505om13G3lLaNdu0ThV
	6sMqOGL19Zv79Oddv23vyJmkjiTxFovK7aP4qtggus7fIwPrx7Wn+72Xh3C8UAI/qGFKTcrXGNk
	5QBoch4w1PDDEkuwb903VERmnk/Xq37KPM5roL8a89/Nu3E3DGgbF9S6qUw47nlgHY1JocO4raU
	jUivJ1utqnLmtFEUqZVaj76Nk1QKFL4csINU1jIX7peA4BlgzTr06glQ5VFcYPtX1MByczeZ7P+
	qAiVOs1PkzVQApGTN+lN+FpAwXFJ2HCDBR6yJzo0Ew8oZRXfObZ2Q0rjxOwEI8QjYcB5+xEICxl
	JtAr4zzsixzmPocYE8rcEAZn69C6YxlgJ9wOZePEPptCDinOC4Lw1aU=
X-Received: by 2002:a05:600c:4690:b0:4bd:bae4:b9cc with SMTP id 5b1f17b1804b1-4bdcf8ab6c0mr343096445e9.13.1798468219524;
        Mon, 28 Dec 2026 06:30:19 -0800 (PST)
Received: from [192.168.0.102] ([109.160.72.185])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdcec99e9asm414332835e9.10.2026.12.28.06.30.18
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 28 Dec 2026 06:30:19 -0800 (PST)
Message-ID: <dc473b35-f96f-42dc-aa66-f58a16cda055@blackwall.org>
Date: Mon, 28 Dec 2026 16:30:17 +0200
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
Subject: Re: [PATCH net v2] netkit: limit IFLA_NETKIT_{HEAD,TAIL}ROOM in
 netlink policy
To: Weiming Shi <bestswngs@gmail.com>, Daniel Borkmann
 <daniel@iogearbox.net>, Ido Schimmel <idosch@nvidia.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: bpf@vger.kernel.org, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, Xiang Mei <xmei5@asu.edu>,
 stable@vger.kernel.org, co+388b6aaeaf83499b@bugs.sh
References: <20261227092827.19088-2-bestswngs@gmail.com>
Content-Language: en-US
From: Nikolay Aleksandrov <razor@blackwall.org>
In-Reply-To: <20261227092827.19088-2-bestswngs@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/27/26 11:28, Weiming Shi wrote:
> IFLA_NETKIT_HEADROOM and IFLA_NETKIT_TAILROOM accept any u16 value up to
> U16_MAX and store it directly in dev->needed_headroom and
> dev->needed_tailroom. An unbounded tailroom forces up to 64 KiB of
> tailroom reservation on every locally generated skb, and when
> LL_RESERVED_SPACE(dev) exceeds U16_MAX (for example with
> IFLA_NETKIT_HEADROOM = 65535 under userns CAP_NET_ADMIN),
> skb_reset_network_header() truncates the 16-bit skb->network_header
> offset and leaves skb_network_offset(skb) negative (-65536). In
> neigh_resolve_output(), __skb_pull() converts that to 0xffff0000 and
> moves skb->data ~4 GiB past skb->head before dev_hard_header() writes
> the link-layer header out of bounds:
> 
>   BUG: unable to handle page fault for address: ffffed1040930001
>   Oops: Oops: 0000 [#1] SMP KASAN NOPTI
>   RIP: 0010:eth_header (net/ethernet/eth.c:86)
>   Call Trace:
>    neigh_resolve_output (net/core/neighbour.c:1632)
>    ip_finish_output2 (include/net/neighbour.h:554 net/ipv4/ip_output.c:236)
>    ip_output (include/linux/netfilter.h:314 net/ipv4/ip_output.c:437)
>    ip_send_skb (include/net/dst.h:471 net/ipv4/ip_output.c:131 net/ipv4/ip_output.c:1536)
>    udp_send_skb (net/ipv4/udp.c:1212)
>    udp_sendmsg (net/ipv4/udp.c:1494)
>    __sys_sendto (net/socket.c:798 net/socket.c:816 net/socket.c:2281)
>    __x64_sys_sendto (net/socket.c:2288 net/socket.c:2284)
>    do_syscall_64 (arch/x86/entry/syscall_64.c:61 arch/x86/entry/syscall_64.c:89)
>    entry_SYSCALL_64_after_hwframe (arch/x86/entry/entry_64.S:121)
>   Kernel panic - not syncing: Fatal exception
> 
> Cap IFLA_NETKIT_HEADROOM and IFLA_NETKIT_TAILROOM at 1024 bytes via
> NLA_POLICY_MAX() in netkit_policy, leaving ample room for tunnel and
> encryption encapsulation while rejecting excessive reservations at
> device creation. Found with LLM-assisted review, reproduced on an
> unmodified kernel in QEMU, and tested against netkit headroom/tailroom
> reproducers and tools/testing/selftests/net selftests.
> 
> Fixes: b9ed315d3c4c ("netkit: Allow for configuring needed_{head,tail}room")
> Cc: stable@vger.kernel.org
> Suggested-by: Ido Schimmel <idosch@nvidia.com>
> Reported-by: <co+388b6aaeaf83499b@bugs.sh>
> Signed-off-by: Weiming Shi <bestswngs@gmail.com>
> ---
> v2:
>   - Limit IFLA_NETKIT_{HEAD,TAIL}ROOM in netkit_policy instead of adding
>     skb_network_offset() checks in neighbour output (Ido Schimmel, Sashiko)
>   - Update Fixes tag to commit b9ed315d3c4c
> v1: https://lore.kernel.org/netdev/20261220132659.75794-4-bestswngs@gmail.com/
> 
>  drivers/net/netkit.c | 7 +++++--
>  1 file changed, 5 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/net/netkit.c b/drivers/net/netkit.c
> index 0753c0b531c6..edc07d646e1e 100644
> --- a/drivers/net/netkit.c
> +++ b/drivers/net/netkit.c
> @@ -25,6 +25,9 @@
>  #define NETKIT_NUM_RX_QUEUES_REAL 1
>  #define NETKIT_NUM_TX_QUEUES_REAL 1
>  
> +#define NETKIT_HEADROOM_MAX       1024
> +#define NETKIT_TAILROOM_MAX       1024
> +
>  struct netkit {
>  	__cacheline_group_begin(netkit_fastpath);
>  	struct net_device __rcu *peer;
> @@ -1254,8 +1257,8 @@ static const struct nla_policy netkit_policy[IFLA_NETKIT_MAX + 1] = {
>  	[IFLA_NETKIT_MODE]		= NLA_POLICY_MAX(NLA_U32, NETKIT_L3),
>  	[IFLA_NETKIT_POLICY]		= { .type = NLA_U32 },
>  	[IFLA_NETKIT_PEER_POLICY]	= { .type = NLA_U32 },
> -	[IFLA_NETKIT_HEADROOM]		= { .type = NLA_U16 },
> -	[IFLA_NETKIT_TAILROOM]		= { .type = NLA_U16 },
> +	[IFLA_NETKIT_HEADROOM]		= NLA_POLICY_MAX(NLA_U16, NETKIT_HEADROOM_MAX),
> +	[IFLA_NETKIT_TAILROOM]		= NLA_POLICY_MAX(NLA_U16, NETKIT_TAILROOM_MAX),
>  	[IFLA_NETKIT_SCRUB]		= NLA_POLICY_MAX(NLA_U32, NETKIT_SCRUB_DEFAULT),
>  	[IFLA_NETKIT_PEER_SCRUB]	= NLA_POLICY_MAX(NLA_U32, NETKIT_SCRUB_DEFAULT),
>  	[IFLA_NETKIT_PAIRING]		= NLA_POLICY_MAX(NLA_U32, NETKIT_DEVICE_SINGLE),
> 
> base-commit: 4fce10a18a46651e1994b112e8fb44038d1c02b3

I think 1024 bytes are more than enough, I don't think we even have a valid use case even beyond 256
at the moment so it should fit all comfortably with plenty of room.

Ido thank you for the nice suggestion, this is indeed much better.

Acked-by: Nikolay Aleksandrov <razor@blackwall.org>

Thanks,
 Nik 
