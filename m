Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796991909;
	b=tPvvOGz3oqTc+HZb2OJAGiN+OkUUn4DcaWFELqp2NEVNYtwvVwk1S5/ymzPCvSu46r/E
	 NL5WCM3E/+DDk8XcbX3kBMLCB7POm6bNC6QIB3wpffWWwO6ft6akjdOV6mPEyzFkf2156
	 u2MzQGuq9wm+c4C2YuUqPf4/GXSNJ6iOiOu0on6NoPGu0o/+v+oaY0b32pLJS4UfUKTC6
	 LUARVXNwInZBq6xbWahFQb/7vTj7t5ZUFtvWPq6180sKjxfpU+CyWmOcKZDHhwdHZYW31
	 dzZ4B5IGu5U+wSE9uTlix8yvZyTKtohzTIfTTtt3Mi+8ZLHyy+wwinY1qwZn0fwTytA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796991909;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=qelzLOwLpNYg1lftV7K7WiIeH2kWWtmqlr75M0ZKjeo=;
	b=WWXXAA8olbnw11PgkJ1RUI5V5gIgSfrHJsvyJJhCQRSHoC5oQrU/XikjrCZZAHVNK3Y3
	 DbiDlDfmsWfMErvD9kce0Obr/9kktf6Q0AGmbViUAD4/LpaQ4/nJmIjM0g8rSVlSYBZcX
	 9majCTj1ZhxBuVKXbXkQOXdhNbgANkdALEUo1HHrcG89rmxAwMUs3Godyqurw0yJaAuES
	 3FlAEs41+7PDm9MmTy+hU1GW6VV0QWb/+PB852SRaeyClRW0/HLSxbm7SBZageV05TkrK
	 rP9lR+7RmAvG/0z3LqMk2+4zgbaG+rDB65qL7Ut4PIiRwv/pd+Cz2/JssUsvlp2HLhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V6L+Cm5G;
	arc=none smtp.remote-ip=209.85.222.182
Received: from mail-qk1-f182.google.com (mail-qk1-f182.google.com [209.85.222.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 167CC606A31A
	for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 12:25:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 167CC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V6L+Cm5G
Received: by mail-qk1-f182.google.com with SMTP id af79cd13be357-93f269e335eso101909885a.3
        for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 04:25:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796991908; x=1797596708; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=qelzLOwLpNYg1lftV7K7WiIeH2kWWtmqlr75M0ZKjeo=;
        b=V6L+Cm5Gnup9gnfY6ajfJk9ak1dy/Bx24mhf1cHyST4vf3lEAvy3p1/f+RpjWEoFB8
         sn3eTAx8jQF0CMDLfug40r7FNSfh4OxXxS9kXTsEbIGEet1+Gf6xXfvrH1EANEwszvMg
         oQ++IYmK47d02ajuRwyMRpRE7+6G5VUqRve/rWVo4zSSp+Ycx/Pwuh1MgvWamymhbO2F
         jNi0U2vCvE9R7TZFDuEEtCPpYqBSU3B2lbCqVWo2QQK0LqiM9aNoVjJ2TK7wBtawfmPX
         Ceeq5ZRGS0Q2bZRyob1KtcWiChkAbj3jolQe2JedF8xvgRSVM+s5DcCGNwwes2yUSCa9
         C8fA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796991908; x=1797596708;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qelzLOwLpNYg1lftV7K7WiIeH2kWWtmqlr75M0ZKjeo=;
        b=QpiTLPSDk2pkT27MEO7NEweRnDfQ9xkaIVIQJjnG5T8VZ/9RtYMUyGW8/iWdXaZMLC
         BtDmxfuBvVZo9hcl7KwEKB8e+xeAyP52aMrQ+yrns6zd8+bSfTmN7tL7MlvqJCY3AMgd
         vN6Z1aJ/3pB61pUwY1ji7d52gZ3n4+Fc2ktOJ9KxYqL75hRJQ10nf9xtfwVzu2fKVxbS
         AvK8/utamt2rUpwG4CrLpK/q5iYFF4/K3R4oCnzi7k+yLBJHruznhLZVqn+IXFFgvjd5
         qn3kGJnRpvqxbKjy02f2YS33zk+iBzExyV67tKsNSl4d3pEKq7AzvvOsfChDo0brn+cl
         dVrw==
X-Forwarded-Encrypted: i=1; AL+hErHXpVvl1jSgqkybMsa2UriaBr0gnepwY8TIgX2j5ppWoDg1ng1tZWsYMcMbLLdMgaDD+To=@vger.kernel.org
X-Gm-Message-State: APuU4Z/gZa7fFJoI3rqSWpfty/cypr1GadwLXOmlOaJ7SJtoGoty8+1W
	Cex0xHopt2O+B2acQAZ2R914C/Whn5Pr8Iss7dLjh/IAl2El4Zu3MizX
X-Gm-Gg: AZFdTZdaLGydn8VF7ClMTj6x/XKSqL+5k1QGEvsaDmwDb2A03pFdeayV+lCpP+iIId2
	Ufb9KetATJoRl9kKy8RzTpP00Rkc6bXFI+Pq8HdeexQL3mQj09iQYgSMFLDBWwZ+NIAd9hHzHG8
	3CXd66hw39sQ7rNp3Ygw29iCXc0z8bsQHGhal2J9O4b7efYf3OjS1rxl+zhLZnJpMYrMI8gNyIs
	kGeXuSKuZB3bo94xp3REMMBxJqA65wnEWP5pZB6dYygwKneie7hSyrnDABmaNiRDzFcFKoabWmk
	R32PT92Y0DcCUr3LzMa+efP+XIBccLNF7hbE8T6JL6IdaIMjUK5yQXwrsCrWNgsvbeawrOtiY8c
	FKhJ0iEf2dR8KuIdix6/PdnNgnEKgKY/3SpBWo4dgglkA7mhkhcG7KTH5ZTPPPZ797dDvsCplcy
	zIVq/HSBPYN+lsJNAuPgAdKoeAg5U/d4D9pZXaDq0GqsdgrWZ1gZHFEI/8p/WIusZOHqMKqXcsP
	HZr7tE+t2hti6CpDPNU3uPUf/rjYXwSMxOG8b7KxFEriiQcHm3SorI0BVc7C8CRe/xYpE0AWqZx
	PxefEX+mPEgvN9h0GKIJnTWkbLldBqBblQ==
X-Received: by 2002:a05:620a:1729:b0:93e:bcbf:4ad with SMTP id af79cd13be357-94ae6e5ac4amr316029585a.33.1796991907966;
        Fri, 11 Dec 2026 04:25:07 -0800 (PST)
Received: from localhost ([2600:4040:9399:4000:e553:72e5:7d37:c7ef])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ae50f6394sm221869285a.39.2026.12.11.04.25.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 04:25:07 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Fri, 11 Dec 2026 07:25:06 -0500
Message-Id: <DNHWGTD06MPP.TSWQ79XENVBI@gmail.com>
Cc: <alexanderduyck@fb.com>, <kuba@kernel.org>, <kernel-team@meta.com>,
 <andrew+netdev@lunn.ch>, <davem@davemloft.net>, <pabeni@redhat.com>,
 <ast@kernel.org>, <daniel@iogearbox.net>, <hawk@kernel.org>,
 <john.fastabend@gmail.com>, <sdf@fomichev.me>,
 <dimitri.daskalakis1@gmail.com>, <mohsin.bashr@gmail.com>,
 <edumazet@kernel.org>, <linux-kernel@vger.kernel.org>,
 <netdev@vger.kernel.org>, <bpf@vger.kernel.org>, <daskald@meta.com>
Subject: Re: [PATCH net-next 2/4] eth: mpnic: report per-skb Rx hashes
From: "Daniel Zahka" <daniel.zahka@gmail.com>
To: <netdev-bot+sashiko@kernel.org>, <daniel.zahka@gmail.com>
X-Mailer: aerc 0.21.0-threadmapfix
References: <20261209-mpnic-rss-v1-2-76f5baa71327@gmail.com>
 <179698941267.3148.15430380908599657479@kernel.org>
In-Reply-To: <179698941267.3148.15430380908599657479@kernel.org>

On Fri Dec 11, 2026 at 6:43 AM EST, netdev-bot+sashiko wrote:
> Thank you for your contribution! Sashiko AI review found more severe
> issue(s) in other patches of this series. This mail is only an FYI, in ca=
se
> you want to address the nit picks below when you respin.
>
> Low priority / nit picks for your consideration:
>
> - [Low] mpnic_rx_hash() in drivers/net/ethernet/meta/mpnic/mpnic_txrx.c
>   only ever reports PKT_HASH_TYPE_L4 or PKT_HASH_TYPE_NONE.
>
> --
>
> eth: mpnic: report per-skb Rx hashes
>
> This commit turns on NETIF_F_RXHASH for mpnic. It fills in the skb hash
> from the 32b RSS hash in the Rx metadata completion descriptor.
> mpnic_rss_write() builds a bitmap of RCD packet types that are hashed on
> the full 4-tuple, and mpnic_rx_hash() uses it to decide when to report
> PKT_HASH_TYPE_L4.
>
>> diff --git a/drivers/net/ethernet/meta/mpnic/mpnic_txrx.c b/drivers/net/=
ethernet/meta/mpnic/mpnic_txrx.c
>> index 90bb37fab8cad..c5b606e390901 100644
>> --- a/drivers/net/ethernet/meta/mpnic/mpnic_txrx.c
>> +++ b/drivers/net/ethernet/meta/mpnic/mpnic_txrx.c
>> @@ -831,6 +831,21 @@ static void mpnic_rx_csum(u64 rcd, struct sk_buff *=
skb,
>>  	}
>>  }
>> =20
>> +static void mpnic_rx_hash(u64 rcd, struct sk_buff *skb)
>> +{
>> +	unsigned int pkt_type =3D FIELD_GET(MPNIC_RCD_META_PKT_TYPE, rcd);
>> +	struct mpnic_net *mpn =3D netdev_priv(skb->dev);
>> +	enum pkt_hash_types type =3D PKT_HASH_TYPE_NONE;
>> +
>> +	if (unlikely(!(skb->dev->features & NETIF_F_RXHASH)))
>> +		return;
>> +
>> +	if (READ_ONCE(mpn->rss_l4_hash_mask) & BIT(pkt_type))
>> +		type =3D PKT_HASH_TYPE_L4;
>> +
>> +	skb_set_hash(skb, FIELD_GET(MPNIC_RCD_META_RSS_HASH, rcd), type);
>
> [Severity: Low]
> When the driver already knows the hash layer, should this also report
> PKT_HASH_TYPE_L3 (and PKT_HASH_TYPE_L2)?
>
> As written, mpnic_rx_hash() only ever picks PKT_HASH_TYPE_L4 or
> PKT_HASH_TYPE_NONE.
>
> mpnic_pkt_hash_opt[] maps the IPV4, IPV6, V6V4 and V6V6 packet types to
> MPNIC_IPV4_HASH_OPT and MPNIC_IPV6_HASH_OPT. mpnic_rss_init() sets both
> of those to an L3 hash:
>
> drivers/net/ethernet/meta/mpnic/mpnic_rpc.c:mpnic_rss_init() {
>     ...
> 	u32 l3 =3D RXH_IP_SRC | RXH_IP_DST;
>     ...
> 	mpn->rss_flow_hash[MPNIC_ETHER_HASH_OPT] =3D RXH_L2DA;
> 	mpn->rss_flow_hash[MPNIC_IPV4_HASH_OPT] =3D l3;
> 	mpn->rss_flow_hash[MPNIC_IPV6_HASH_OPT] =3D l3;
>     ...
> }
>
> So those frames get PKT_HASH_TYPE_NONE, which skbuff.h describes as
> "Undefined type". The same is true for OTHER frames, which are hashed on
> RXH_L2DA.
>
> The comment above enum pkt_hash_types says "A driver should set the most
> specific hash possible". It only allows a less specific type if the
> driver "can't unambiguously determine" the layer.
>
> mpnic_rss_write() already walks rss_flow_hash[] to build
> rss_l4_hash_mask. Could it build L3 and L2 masks the same way? For
> comparison, fbnic_skb_hash_type() in the fbnic driver reports L4, L3 and
> L2.
>
> skb_set_hash() only checks for type =3D=3D PKT_HASH_TYPE_L4, and mpnic do=
es
> not implement xmo_rx_hash. That means the resulting skb hash fields are
> the same either way. The only effect is that the reported type is less
> specific than it could be.
>
> The later patches in the series don't change mpnic_rx_hash(), so this is
> still the case at the end of the series.
>

The idea is that this is more work than is necessary, considering the
stack distills the type down into l4 or not anyway.

>> +}
>> +
>
> [ ... ]

