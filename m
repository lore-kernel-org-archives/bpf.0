Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798739202;
	b=mLGHt+5vRTdGLPYDpgpkTT21swwxfcm30z4ZxYMBsHL1Q10oQXJ+AH0JQ7zd1RTyOVg9
	 SAxoMBrxCydurLDGKu0i0G8YG4X2dWEqH6kjr2kB97zerY2mwEQD2GauDnUG8H4zh6Wn5
	 NrPvlMISNEAjhpSYOtLVt991/VsPXPIUPbUT8sumiDyDBsXXuZURUGmveH625srDIxF0f
	 ZIr942n9GmZift7NcUZMaq90ZqYolIZESln6qq30tNX9qjyrKJLNzbtwcz+T/VJIu7L8B
	 YY8D55tVsNkDPtzBj9oTqYzWZ7bU4JAHn6RqBSxhJPvF5eyuNrv9RL6UIUKQhvUKAdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798739202;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=EMPjvkxmPNg5nUXebjQQ/pOVltu43f1VY0MISjBujvw=;
	b=fnE+FZjsJYZaAZx7ibJu8c+K14F0/MHxviahBcLs946aX9LPwB+mB8+OlRG4qNsC+sAz
	 0ipAEH8xcffITtN8qbxazyIjJq0iyVgAUZErDEUvfUtkJZ1+V7URMrQ3X14KN433AymxQ
	 MzSzuccIQGcU+AahVNl6IvJSbhqbYUKc/MkLaNYJyWLtZDS4n+jQCrl3LbeL1kY90gHM4
	 2QDczM3tf8Bo9HhHvv5xSmbJuaoHYLquQpuC47Gx7N00DBmUIDmWFa81eyoBqZNyfLlrQ
	 91S1QQUyYq3klQ2TuYT5i1JmwjgqcdREIzIOBQ14tZqwA8Ct4wpiyz4vU+LjRJZIUiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ib68i52v;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12006606A31F
	for <bpf@vger.kernel.org>; Thu, 31 Dec 2026 17:46:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12006606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ib68i52v
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bc37c1b6deso70680025e9.3
        for <bpf@vger.kernel.org>; Thu, 31 Dec 2026 09:46:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798739200; x=1799344000; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EMPjvkxmPNg5nUXebjQQ/pOVltu43f1VY0MISjBujvw=;
        b=Ib68i52vyr4abuAfCfZHSujb7txwwhmJg+ibn1eNgs/MIbO7C56TOD/O0QFRuPrEgc
         u6sIa+IUeLPwabg0X/TFptlXWppzPSJXSfUkXWLHx2n1fP5ogmuqv92SRNeRs3ogigcR
         Q8PYZxbJ+EtwfTVnwdJuhO/EoP8DtNql4mrdAKiaH0Qaf5Hyqx5ouMDjSqvnSEMiQkYA
         pZelK3EuwECvTBRGqbllNtaXSd5n0jogVPENczDvTSJUwlJwaSN1nBriXY/JpULiucd7
         rK00x4Ny2ywTdiCrmw3rtZhujhaycppQUqNO9gRAR3rAnOkLPjvF87TV4kLBIavOFNXR
         zJ7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798739200; x=1799344000;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EMPjvkxmPNg5nUXebjQQ/pOVltu43f1VY0MISjBujvw=;
        b=KnYRGEmB8JvV3f0EyA8sjJaVNwATBEPG67l92dgTQ/QXVXuvSb8QRHl4WRSRX/xAqm
         LS7IirLDO6UKZaVKP+uCFTCPoH7z4OYQ7NL9O6o15dPiYkWPfeQa7b1rc0nFAm0wsPxF
         gphawoa3a/PqmfjNUdDirb7ksaOwGbnb3WJUzcAUkR8wZ0a9gGpIpH2gvMXJ3dL4RE3h
         NCJTewH4k3Vbiu+5NBTeccelutXEqCAB+kVLX5CO2T/jWeOM/7twR3GafpHrQH7oM+nD
         yRcP4wHXFYSvlYcHUuw+IrnYZTNkBvwEmcl/d80ow9qltGlZmS/ip4VoOoX0jmQMSKZo
         JAEA==
X-Forwarded-Encrypted: i=1; AL+hErFEL/U3z4+2+Nsdb8qN+mXAMW94KxhzjGj/9CoVGyvhEJR9jKeFWgjHNxc786/Oi+n+m3c=@vger.kernel.org
X-Gm-Message-State: AB4q+uEDcle0A2ho2kJo20h63zOqhlUQ890ZSTNJlrwe9nJT4z/PEkwN
	NaQ2fX6lU1cigY0ZHFiZa+d2eJsKCcCHkLCkbi/0KaOE4EDcHsRitWLx
X-Gm-Gg: AZFdTZfnYY8Fw1i82PSaZzptI9p2WtNprtZ92DrSGeaKeJcsS5VcUEJ26sJQsqwizVH
	HLqtIaxAWoeNXmXg3i3YwjgIfTlqdL7IStr32+gj8ad1uUvbHak7iyj46Fn3fxsjUGJZJ+S65Cq
	W7razB5f4d9aj+cNRhy5HgHrCCeivTjlZggLEVL1rZVYucz+vBcNA000pQ/V+XWrmRS2n8ku93s
	MzAblQxDKtoS2nGNnzliZp2QtqJOKYjceXStN+ydd0YTP4JIxH7W1GgxWEkSQanVKBDngtMmwad
	nKlmEzK2BHnuXQUuD4qL3t3MunPh+eGLjIIqP//m7v4GnU03iCiYvN7VBTmnmlUma7MYy33YAE4
	ZJeoF0oveCRs/8RgpNpfLdXzSRBkRUugijRv5QFyCDKVUR7XFCbh1yUz33S2a7HosuGi1qNeCrN
	bPRuWRVvBrRUNYHlIbLQYO9vY0JQpR4HYTkdFqfJdaZXC4AjCBd6dwaTm3ML78C7lcKl6JhOUx2
	bDR6WQDuzFiOGZ/fxrvBiFI/suNuPfVoUwbxmsWsWUQu1LKs8OmiXR+A7hCAMdIlEO9HdB21+iY
	O6gnah3418DUMps+LPZxReDRPtTya9c+UArl+NOqSC1swX9/LocU5t8VIsimYWs+jfeeS9vCds8
	rnUQtAg==
X-Received: by 2002:a05:600c:1d01:b0:4bc:39de:955 with SMTP id 5b1f17b1804b1-4bdcf8d6685mr494757745e9.23.1798739200338;
        Thu, 31 Dec 2026 09:46:40 -0800 (PST)
Received: from [192.168.18.21] ([46.197.184.18])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef44748f1dsm73469932f8f.21.2026.12.31.09.46.38
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 31 Dec 2026 09:46:40 -0800 (PST)
Message-ID: <c7506ae2-85fd-48a0-beb6-528065850fc3@gmail.com>
Date: Thu, 31 Dec 2026 20:46:37 +0300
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
Subject: Re: [PATCH net v2 1/2] virtio_net: do not count XDP queues without
 VIRTIO_NET_F_MQ
To: Jiaming Fan <fan.jiaming@hotmail.com>
Cc: "Michael S. Tsirkin" <mst@redhat.com>, Jason Wang <jasowangio@gmail.com>,
 =?UTF-8?Q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>,
 Jesper Dangaard Brouer <hawk@kernel.org>,
 John Fastabend <john.fastabend@gmail.com>,
 Xuan Zhuo <xuanzhuo@linux.alibaba.com>, Stanislav Fomichev
 <sdf@fomichev.me>, Andrew Melnychenko <andrew@daynix.com>,
 netdev@vger.kernel.org, virtualization@lists.linux.dev, bpf@vger.kernel.org,
 Dust Li <dust.li@linux.alibaba.com>
References: <20261229175058.577998-1-omermetekaya0@gmail.com>
 <20261229175058.577998-2-omermetekaya0@gmail.com>
 <OS3PR01MB1025123589AF82B6503B4D6E9E72FA@OS3PR01MB10251.jpnprd01.prod.outlook.com>
Content-Language: en-US
From: =?UTF-8?Q?=C3=96mer_Mete_Kaya?= <omermetekaya0@gmail.com>
In-Reply-To: <OS3PR01MB1025123589AF82B6503B4D6E9E72FA@OS3PR01MB10251.jpnprd01.prod.outlook.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



On 12/31/26 18:30, Jiaming Fan wrote:
>> A device can offer VIRTIO_NET_F_RSS and several queue pairs without
>> VIRTIO_NET_F_MQ. virtnet_set_queues() then returns 0 without changing
>> curr_queue_pairs, but virtnet_xdp_set() still sets xdp_queue_pairs.
>>
>> is_xdp_raw_buffer_queue() then takes regular send queues for XDP queues.
>> They are not cleaned from the RX NAPI and stall: attaching XDP and sending
>> regular traffic triggers the netdev watchdog on queue 0. The next patch
>> selects the XDP send queue by xdp_queue_pairs and would then also skip the
>> tx lock or index sq[] out of bounds.
>>
>> Share the regular queues if the number of queues cannot be changed.
>>
>> Pointed out by Jiaming Fan and Sashiko in review. 
> 
> hmmm... What I mean is, that virtnet_set_queues() finds there is no MQ, does nothing, but returns 0.
> 
> Maybe this is the root cause, right ?
> 
Right, the root cause is in virtnet_set_queues(), I can reproduce
the ethtool -L problem too: it returns 0, but only 2 queue pairs are used.
> Why don't we fix it there?
> 
> And even v2 applied, on a mq=off,rss=on, ethtool -L has the same problem
> 
> eg.
> - ethtool -L eth0 combined 8 // succeeds
> - ethtool -l eth0 // combined is still 2
> 

will send v3, thanks.

>> Reproduced in QEMU with
>> mq=off,rss=on, 8 queue pairs and 2 CPUs under XDP_TX, XDP_REDIRECT and
>> regular TX load: the watchdog fires without this patch and stays quiet
>> with it.
>>
>> Fixes: c7114b1249fa ("drivers/net/virtio_net: Added basic RSS support.")
>> Signed-off-by: Ömer Mete Kaya <omermetekaya0@gmail.com>
>> ---
>> New in v2.
>>
>>  drivers/net/virtio_net.c |   10 +++++++---
>>  1 file changed, 7 insertions(+), 3 deletions(-)
>>
>> diff --git a/drivers/net/virtio_net.c b/drivers/net/virtio_net.c
>> index 5eef2c3159..8c805c1f3f 100644
>> --- a/drivers/net/virtio_net.c
>> +++ b/drivers/net/virtio_net.c
>> @@ -6110,7 +6110,7 @@ static int virtnet_xdp_set(struct net_device *dev, struct bpf_prog *prog,
>>  	unsigned int max_sz = PAGE_SIZE - room - ETH_HLEN;
>>  	struct virtnet_info *vi = netdev_priv(dev);
>>  	struct bpf_prog *old_prog;
>> -	u16 xdp_qp = 0, curr_qp;
>> +	u16 xdp_qp = 0, curr_qp, max_qp;
>>  	int i, err;
>>  
>>  	if (!virtio_has_feature(vi->vdev, VIRTIO_NET_F_CTRL_GUEST_OFFLOADS)
>> @@ -6140,10 +6140,14 @@ static int virtnet_xdp_set(struct net_device *dev, struct bpf_prog *prog,
>>  	if (prog)
>>  		xdp_qp = nr_cpu_ids;
>>  
>> +	/* virtnet_set_queues() cannot add queues without VIRTIO_NET_F_MQ */
>> +	max_qp = virtio_has_feature(vi->vdev, VIRTIO_NET_F_MQ) ?
>> +		 vi->max_queue_pairs : curr_qp;
>> +
>>  	/* XDP requires extra queues for XDP_TX */
>> -	if (curr_qp + xdp_qp > vi->max_queue_pairs) {
>> +	if (curr_qp + xdp_qp > max_qp) {
>>  		netdev_warn_once(dev, "XDP request %i queues but max is %i. XDP_TX and XDP_REDIRECT will operate in a slower locked tx mode.\n",
>> -				 curr_qp + xdp_qp, vi->max_queue_pairs);
>> +				 curr_qp + xdp_qp, max_qp);
>>  		xdp_qp = 0;
>>  	}
>>  
>> -- 
>> 2.43.0
>>

