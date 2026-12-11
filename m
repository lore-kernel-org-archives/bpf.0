Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796992085;
	b=vluY2LZvNG08ie/RLIc91f/g29uHPE8teLiG/MTJGZs3Uy0Y9tNMhhC75OJoU4IC57xK
	 zgqdwmjymdsU0AKTSfYtYR3BqH6ATJvzdkT21bWfWPRgjkc/Mv9Q4kbgzdNNQvEwuNyS8
	 9tYVcU3knzgT60vQBXPPavNX7R83SCZuR2f9Hk1hIArLw+j+pgZehbjkotxSox9DIk9Ja
	 lJEHf0BXPX5jDv0xq0aghMukg3AEFQlAkv/uTtJC/q/pTCrasTrhEO/L9sLT/6GL30TOh
	 ErVPVyL4AqyuTcrjFiVa3S6LayuUqtpFI20tH6L1m8320jAIrUMhxPkm6Ql2f+q9dfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796992085;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=YFcSm8yGL7aKkZGUAwPvhhihCTfChez79QJnPTgedQk=;
	b=plNJ6Fzu6e9tNBQGnRBWpzk1KhzTnkQUiNoqB1d/uod0T860KGU4MXTb8CAWBQ/1Ji48
	 ii7aVe2Mf8akHjoLn6VgKmHKYRXWHE18F59XVenXKZCKmeFfvBNsjNK5iySBPHI0fl9Oq
	 8MjAEhyN2fGSLKdCgVxOnDazcbR2xYfNUeAcCI23KtvAX0VSzwCK1S35bMPExfD0x9Ou9
	 3/E/pqwCB+25omnn/DAllki5yHkMkaN6tD6uGOL+7N5p8gFCZIyMI/yHUC+VC/1C1Oq52
	 XmlXhCxSbJqV2RNO/mDIeghMEor9ct+fOlz2JRV/m5nkMmgjMyvYRR86CSLDOQ8krQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gZg+0l40;
	arc=none smtp.remote-ip=209.85.160.181
Received: from mail-qt1-f181.google.com (mail-qt1-f181.google.com [209.85.160.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA090606A6A0
	for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 12:28:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA090606A6A0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gZg+0l40
Received: by mail-qt1-f181.google.com with SMTP id d75a77b69052e-55e717f7c9fso7764791cf.1
        for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 04:28:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796992084; x=1797596884; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=YFcSm8yGL7aKkZGUAwPvhhihCTfChez79QJnPTgedQk=;
        b=gZg+0l40dWnfBwwF3Uv6YZC8GOnZF0lc4um/DG0wuspzrg2GWV+Nn+zSL9NcMff+LB
         xuIRo3sC3n8yXMxQOQaabb71Tv/CYMWK0rq8vV9lsnp7Z4ReWZJrtUcFoQl1OMlTEU7/
         nD8uYJbVBeGyCtSczh66TLgmpLl2X97coozf2FRkPHx4ck0f5AiKIbtn+FlpyTIpJb+a
         kPxo4kT517bEIWK3Umg4sYxoDZjshNPZzmBIOEppcjvShT4Ik0gRwP0xYvkQFvFBeOJ4
         mTpr5gNriJaUkBD9rhnbQEEvP1YhvHOkTuUCJLEpPrJuoQmB33nUFWKrx/nTFA22vvuA
         dDkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796992084; x=1797596884;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YFcSm8yGL7aKkZGUAwPvhhihCTfChez79QJnPTgedQk=;
        b=sQBIRWGLwsLnUNy9T5bOCFsaZfYiKeqnS1ElQt359+4rGc2+WN1G9/hKkFNzsi+AyO
         PeGwHBE0tozP4Sf9f+EAtguhmWGCuYz2mRb+yewLW866HUsRnyU6UYX53gSjikQUztev
         Qqndbh0FvjTnXBpByz/MV2qPmlmSELL/YMy1IUHvvE4euzR7EPPTMUmZcT6vwexht7lG
         zZrcYxdXAPxER6wDZS5IZwhbpP9Ye2k/euFlqvRHbwedy+b+nd+t6asiOziYo2AqsxCC
         PLSk97csNsIcn1MIHnXMcDQdW6z+tItw5LFfqwJvBg5z3xuMhNXryIiyYdAap8PL75Ah
         uoTQ==
X-Forwarded-Encrypted: i=1; AL+hErHNSKSQnkZqd6wMFxUKgEPsqENmAM65j/PTAuxJTV59jb41KRemxIUFkrewtaUDJBFbjl0=@vger.kernel.org
X-Gm-Message-State: APuU4Z9E4Ie/B8wrR/xMzmYY/5d2OPymfhTLPqTqm0BgC0pjWW+ckwy6
	UXDqTqGgHE3cdY0y8/8q/edVwvFYV3BhaX+3JLGSUtZufP1RPRnOWMoA
X-Gm-Gg: AZFdTZeW5P0TLfW6+jzXu7bwTC/KBc/nWSV41JLIlp+3yVskcMarUzpQK4sb77G1tSj
	DVMN3WZPeZU5Ob58ph987T0ghbSmP3CIV/sxxwoXrXusoux5JPyNXC8wAx3sek76XT1gc3/FY0z
	MvTsEtc1AVjG2iX+Akn3BZfBfOPIHHJBG7rDNC4rlynS9GBiiO8TRBHE2ShOrrA7ovOqbXKgNG6
	8qdbu02D2YU2fDqTWyIuza64oJx4N7ZJrYsezh9anWrP36ysG/ihAGnLjps7oVJU1Abm0K1SG3E
	MmRGDPhvinEGU81H4mYkWSGr9+Kyy3Yr78pEuZeh+dpmpZNqgoYZ+nX1MLO+zze8LA3zfVfYc64
	xhZSLQ+duAuPQmUl9y+DXPxpLQ9cGzz42EY6aluabo+K91RVtNjPSneM4mtsusbB3XjQ3t5Mta2
	iZ3eye1pgXI+Egy8o/Vn3CEph9mfR2B5gI+7KpM2JxAAHEoUIRGPwhFrtvCx9fFs84yeru0zOia
	z8oJvKYhQgUpKRDX7IptQVGgwKFn5KRRxsuMqHLM/AeoV0mVBhgEnbsQnHj1klU3CMueJrKszie
	pBKEi4ySwXx32fz1NsC//oySC3Y2JvPLyA==
X-Received: by 2002:a05:622a:1ba8:b0:55d:3201:308f with SMTP id d75a77b69052e-55e990a4487mr43965551cf.9.1796992083924;
        Fri, 11 Dec 2026 04:28:03 -0800 (PST)
Received: from localhost ([2600:4040:9399:4000:e553:72e5:7d37:c7ef])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923e3f19e72sm20161046d6.43.2026.12.11.04.28.02
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 04:28:03 -0800 (PST)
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
Date: Fri, 11 Dec 2026 07:28:02 -0500
Message-Id: <DNHWJ27LE8HW.3P2D42WC5XEZB@gmail.com>
Cc: <alexanderduyck@fb.com>, <kuba@kernel.org>, <kernel-team@meta.com>,
 <andrew+netdev@lunn.ch>, <davem@davemloft.net>, <pabeni@redhat.com>,
 <ast@kernel.org>, <daniel@iogearbox.net>, <hawk@kernel.org>,
 <john.fastabend@gmail.com>, <sdf@fomichev.me>,
 <dimitri.daskalakis1@gmail.com>, <mohsin.bashr@gmail.com>,
 <edumazet@kernel.org>, <linux-kernel@vger.kernel.org>,
 <netdev@vger.kernel.org>, <bpf@vger.kernel.org>, <daskald@meta.com>
Subject: Re: [PATCH net-next 3/4] eth: mpnic: support configuring the RSS
 key and indirection table
From: "Daniel Zahka" <daniel.zahka@gmail.com>
To: <netdev-bot+sashiko@kernel.org>, <daniel.zahka@gmail.com>
X-Mailer: aerc 0.21.0-threadmapfix
References: <20261209-mpnic-rss-v1-3-76f5baa71327@gmail.com>
 <179698941452.3148.17148695991827861403@kernel.org>
In-Reply-To: <179698941452.3148.17148695991827861403@kernel.org>

On Fri Dec 11, 2026 at 6:43 AM EST, netdev-bot+sashiko wrote:
> Thank you for your contribution! Sashiko AI review found more severe
> issue(s) in other patches of this series. This mail is only an FYI, in ca=
se
> you want to address the nit picks below when you respin.
>
> Low priority / nit picks for your consideration:
>
> - [Low] The ethtool RSS key interface added by this patch reports and
>   accepts a key longer than what the driver programs into the hardware.
>
> --
>
> eth: mpnic: support configuring the RSS key and indirection table
>
> This patch adds ethtool ops to the mpnic driver so the RSS key and
> indirection table can be read and replaced with ethtool -x / -X. Only the
> Toeplitz hash function is accepted. It also makes mpnic_rss_indir_size()
> non-static so the ethtool code can use it.
>
>> diff --git a/drivers/net/ethernet/meta/mpnic/mpnic_ethtool.c b/drivers/n=
et/ethernet/meta/mpnic/mpnic_ethtool.c
>> new file mode 100644
>> index 0000000000000..a299dd785f128
>> --- /dev/null
>> +++ b/drivers/net/ethernet/meta/mpnic/mpnic_ethtool.c
>
> [ ... ]
>
>> +static u32 mpnic_get_rxfh_key_size(struct net_device *netdev)
>> +{
>> +	return MPNIC_RSS_KEY_BYTES;
>> +}
>
> [ ... ]
>
>> +static int mpnic_get_rxfh(struct net_device *netdev,
>> +			  struct ethtool_rxfh_param *rxfh)
>> +{
>> +	struct mpnic_net *mpn =3D netdev_priv(netdev);
>> +	u32 size =3D mpnic_rss_indir_size(mpn->num_rx_queues);
>> +
>> +	rxfh->hfunc =3D ETH_RSS_HASH_TOP;
>> +
>> +	if (rxfh->key)
>> +		memcpy(rxfh->key, mpn->rss_key, sizeof(mpn->rss_key));
>
> [ ... ]
>
>> +static int mpnic_set_rxfh(struct net_device *netdev,
>> +			  struct ethtool_rxfh_param *rxfh,
>> +			  struct netlink_ext_ack *extack)
>> +{
>> +	struct mpnic_net *mpn =3D netdev_priv(netdev);
>> +
>> +	if (rxfh->hfunc !=3D ETH_RSS_HASH_NO_CHANGE &&
>> +	    rxfh->hfunc !=3D ETH_RSS_HASH_TOP) {
>> +		NL_SET_ERR_MSG_MOD(extack, "Only Toeplitz hash is supported");
>> +		return -EOPNOTSUPP;
>> +	}
>> +
>> +	if (rxfh->key)
>> +		memcpy(mpn->rss_key, rxfh->key, sizeof(mpn->rss_key));
>
> [Severity: Low]
> Does the key size reported to userspace match what the hardware is
> actually programmed with?
>
> mpnic_get_rxfh_key_size() returns MPNIC_RSS_KEY_BYTES, which is
> MPNIC_RSS_KEY_QWORDS * 8 =3D 56 bytes (448 bits). This memcpy() stores al=
l 56
> user bytes in mpn->rss_key. However, mpnic_rss_write() masks the last qwo=
rd
> before it writes it:
>
> drivers/net/ethernet/meta/mpnic/mpnic_rpc.c:mpnic_rss_write() {
>     ...
> 	for (int i =3D 0; i < MPNIC_RSS_KEY_QWORDS; i++) {
> 		key =3D get_unaligned_le64(&mpn->rss_key[i * 8]);
> 		if (i =3D=3D MPNIC_RSS_KEY_QWORDS - 1)
> 			key &=3D MPNIC_RSS_KEY_LAST_MASK;
> 		mpnic_wr64(mpd, MPNIC_RSS_KEYS(0, i), key);
> 	}
> }
>
> MPNIC_RSS_KEY_LAST_MASK is CSR_GENMASK(41, 0), so the device receives
> 6 * 64 + 42 =3D 426 key bits. Bits 2-7 of byte 53 and all of bytes 54-55 =
are
> dropped without any error.
>
> mpnic_get_rxfh() returns the cached mpn->rss_key, so after
> ethtool -X <dev> hkey ... the output of ethtool -x includes those bits in
> the active key, even though the hardware never got them.
>
> Hashing itself is not affected. The largest input hashed here is the IPv6
> 4-tuple (36 bytes), and a Toeplitz hash over it reads at most 320 key bit=
s,
> so the dropped bits are never used. The only effect is that the readback
> does not match the device. The later patch "eth: mpnic: support configuri=
ng
> the RSS hash fields" does not change this code.
>
> Could the driver advertise the real key width, mask the cached copy in
> mpnic_set_rxfh() so the readback matches the hardware, or reject keys tha=
t
> set bits in the unsupported range with an extack message?
>

The real key width is 426b, so it won't be divisible by 8b anyway. At
that point, we thought it was easier to just store the 8B aligned size
which makes writing to the hw a bit simpler.

>> +	if (rxfh->indir) {
>> +		for (int i =3D 0; i < rxfh->indir_size; i++)
>> +			mpn->rss_indir[i] =3D rxfh->indir[i];
>> +	}
>
> [ ... ]

