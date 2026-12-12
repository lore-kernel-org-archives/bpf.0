Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797070543;
	b=FNZFm7IC/ruYa2Pp7A5m+lYuPL7+1q/1j3wcrQd++5TcKzFLcTRWSOmUg2mkS+3ZK+BQ
	 xsTYJZKlCt0UuqzOxr8oU/8+Xjt8rTGCOCJX3ydxXAkX+lv7A94Ik82OXuKR42EhV0hmi
	 dcOnOw7XRRM64dXX50UBcuRK942StQlG4Nf8UspOh986ALmx2yduHz9AOeWbP+SnZlipX
	 hB3lifwwSsGbXchLRADlgnmsfnsdeGp08s6KjuiFdfPQhfJaJa0muYFZ4Opd5WUJzB1I4
	 lnifHLN5PcBJc1pR5CuQCzumOPMQxGh1XRasWA5mnbRjm7IrO/CqyyRVKeSHjMpDMIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797070543;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:Content-Language:To:
	 Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=5r1A3Rv1ZoqDHlTG36Yovq1kq9MtAeVY/lDDj03Pqmk=;
	b=yqIbbN+ztF+D7ItQony6AtatP7zt59rWdG/VSrrA51W7z7gB72SvsYM+fVltIgZWM5L5
	 FEiPnC8yJ2TM+QNS85zPFJHiXMaNkF05d8Ht2NrwPlUzCwGu0I4dC4VBykAJQsTcv+W7f
	 Ve2uwwcfKGGUyeYgwGRoWqhO9pS9q8ZqDjndn63l19zNWpiuvb8OhZybRcXSYk79fT8Jk
	 HNRopK3w0eQOnOF56Z1pen+xU+wobdoTmyKVUtk6h5/rDU7JveTsetwgb+uCFZo0/nYAE
	 acF/I5tM2xfPhVJmUNlvEWXioNyPmq+DRaPMS6fgqkxQz9ycRO9VXKHWN1BILskBFtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=blackwall.org;
	spf=none smtp.mailfrom=blackwall.org;
	dkim=pass header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=fUNbEos1;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64BA2606A31D
	for <bpf@vger.kernel.org>; Sat, 12 Dec 2026 10:15:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64BA2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=blackwall.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=blackwall.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=fUNbEos1
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bc2532ec42so13924545e9.1
        for <bpf@vger.kernel.org>; Sat, 12 Dec 2026 02:15:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blackwall.org; s=google; t=1797070541; x=1797675341; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5r1A3Rv1ZoqDHlTG36Yovq1kq9MtAeVY/lDDj03Pqmk=;
        b=fUNbEos1qsQte2jN03f0TpkFBWTl++eTEb2IJBYXdDwDkXfnPvGvgADpJ2yfWT/DLA
         u10mHEiaaVT9kRRrY0DTu3KSfWniWn+zKwIZvAnS7/BBq7JWx5biOzQdUFHqhjmZQ3S5
         BVm001Bbdh8pu401CRdMi7YWzeKpYRgBNSQlQMLCpYAdLAlx7MQFUocnbhQdBXYU7GMy
         U60RXWRukoNfyfRAi5v9ZFir8c9urZ9OLCv2vGn8W2Lt/V/AO90B8dXinTCkKejH7lmR
         XNN8I8a+VABqBDZ1rrQA1httQl443MW3w0o+Wt5ugmNACvvvyNDsz1Cca3tP2wS3101Y
         1v8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797070541; x=1797675341;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5r1A3Rv1ZoqDHlTG36Yovq1kq9MtAeVY/lDDj03Pqmk=;
        b=t8DCFk/PuIfumOI7R8NCrYjLBFuNugwfamnIAmOR3x+Rzjot51XEbE99gcHIuyVsqf
         ZTrQ1Oizgd9UcV1RIMqq942DxCM/4LUc/zw7KgOKE23vC4QR9GlbSOVnYEQYtvRxhq16
         3yg64esCd5sxytnFWgDzrTeBPhu9AeNT5qURMGZuYvG6kjuv/bmln+ZI2Y9Z0+uaUGXU
         JU34AltYoJD5R1emGwBBTxaySGqQWxTxzhCR0uCbm+iwDWTJq17kVyr6beONIrlUIxYQ
         oQPRuzWm8CNigFfc3LbgA9JQa8YCHcKEuid04hoO8psbwb8MEAceFll/qFUDpBLwLRus
         uv/g==
X-Forwarded-Encrypted: i=1; AL+hErGzXHmip/62RlhFCWyhK4dgRtRPFfXl87GrZ5lv/h192YsxHJiASbYRGdTcDxSzrgkM378=@vger.kernel.org
X-Gm-Message-State: APuU4Z9y1+o2yEaL5BvQKi3RZbNaYKb9w2coGnqD5HyTfctxutL8MMNZ
	1RYJH13365pwVo4c5v8eHS3UhHUiuJHg4R+W5Hs9cIqDN0+IAty2fRDCes748aKdoag=
X-Gm-Gg: AZFdTZeIaOWzMedyADfQXvSSWLSeJWFXEVUifa16Jq1AhFC3V4o6332d4QMM14ydkjV
	tO7iYCDawLhsQAU/DKmJbhbIU8ZE0WDCP0bObCzr1ZtNa3MX7SRVA2w1C8FsX884JnEOxuyJk9N
	ZF3zlMjqF4AkBUsEB6npsjJwptzCf+hT9dh7dj+TYknj8RDgck4M9aveFMaPNic+iX7pfWP6Q2x
	0I267wmQ9tSR/KDuSsQEsrxsEmtwISl3hgir2qqcZaqyXmuEZK0hDGGqp66sLf0FvJ4GiPocAuA
	vUYd+Vc+K3/+316s83QMV0eDR5KSf3WPwhkw0Zfb4wyRV2VVAPLLZzWH+PfxfBwV3Plq4axgBQf
	3lY9nB44P2ZTUrfVmrC7pZhWubMm4qZSKr62X9keH2hRYGvuN1m+PC0LNsHweksw/Sfxhp2kNmg
	IFBMUU3yTHkjdEWl++scPg/zstRUboZdjCtmrr3S1aqBQtkxZkG1G6b8VijtGeJS7OByGhJIIjQ
	oGw9ER7SMZJ9JKYFy7ios9FGEJwMK/3iOrnKL3ASONBqoE9hdwuIfoEJrrAdY90NUL8dm70PlfP
	WqFvQVyUkp8ca36HAirD8XsrhtD4ySWHhwnn+ZDUlzKnBf2lt88AWcLkMJM=
X-Received: by 2002:a05:600c:310f:b0:4bb:5de1:e90f with SMTP id 5b1f17b1804b1-4bc368b27afmr11343625e9.31.1797070540606;
        Sat, 12 Dec 2026 02:15:40 -0800 (PST)
Received: from [192.168.0.161] (78-154-14-127.ip.btc-net.bg. [78.154.14.127])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e341e7a178sm11643939f8f.22.2026.12.12.02.15.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 12 Dec 2026 02:15:40 -0800 (PST)
Message-ID: <b4bff8f3-143d-428c-9265-0acd6b6b8895@blackwall.org>
Date: Sat, 12 Dec 2026 12:15:39 +0200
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
Subject: Re: [PATCH net-next] netkit: Add software tx timestamping
Content-Language: en-US, bg
To: Jiayuan Chen <jiayuan.chen@linux.dev>, netdev@vger.kernel.org,
 willemb@google.com
Cc: Daniel Borkmann <daniel@iogearbox.net>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 bpf@vger.kernel.org
References: <20261212085133.146378-1-jiayuan.chen@linux.dev>
From: Nikolay Aleksandrov <razor@blackwall.org>
In-Reply-To: <20261212085133.146378-1-jiayuan.chen@linux.dev>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/12/2026 10:51, Jiayuan Chen wrote:
> veth calls skb_tx_timestamp() in its xmit, netkit does not. A socket in
> a netkit pod that asks for SOF_TIMESTAMPING_TX_SOFTWARE gets no
> SCM_TSTAMP_SND for traffic that stays on the node, e.g. pod to pod, as
> no other driver xmit is on that path. Same for the SND callback of BPF
> tx timestamping. Traffic redirected to a NIC still gets one from the
> NIC driver, since skb->sk survives the redirect.
> 
> Do the same as veth: call skb_tx_timestamp() in netkit_xmit() before
> the BPF program runs, and report the capability via ethtool. Traffic
> redirected to a NIC now gets two reports, one per device, same as veth
> with a tc redirect.
> 
> Doing it only for NETKIT_PASS was considered too, to get one report per
> packet, but a redirect with BPF_F_INGRESS would still get none then.
> 
> Signed-off-by: Jiayuan Chen <jiayuan.chen@linux.dev>
> ---
>   drivers/net/netkit.c | 2 ++
>   1 file changed, 2 insertions(+)
> 
> diff --git a/drivers/net/netkit.c b/drivers/net/netkit.c
> index 82e608e733d9..f076ab63c82c 100644
> --- a/drivers/net/netkit.c
> +++ b/drivers/net/netkit.c
> @@ -106,6 +106,7 @@ static netdev_tx_t netkit_xmit(struct sk_buff *skb, struct net_device *dev)
>   		     !pskb_may_pull(skb, ETH_HLEN) ||
>   		     skb_orphan_frags(skb, GFP_ATOMIC)))
>   		goto drop;
> +	skb_tx_timestamp(skb);
>   	netkit_prep_forward(skb, !net_eq(dev_net(dev), dev_net(peer)),
>   			    nk->scrub);
>   	eth_skb_pkt_type(skb, peer);
> @@ -353,6 +354,7 @@ static void netkit_get_drvinfo(struct net_device *dev,
>   
>   static const struct ethtool_ops netkit_ethtool_ops = {
>   	.get_drvinfo		= netkit_get_drvinfo,
> +	.get_ts_info		= ethtool_op_get_ts_info,
>   };
>   
>   static int netkit_queue_create(struct net_device *dev,

Do you have a concrete workload in mind with this or actual need for it?
Note that skb_tx_timestamp() is not free, especially if CONFIG_NETWORK_PHY_TIMESTAMPING=y.
But let's first establish for what purpose do you need it and also why measuring via ebpf
wouldn't work for it.



