Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798566784;
	b=0q64144XLlnEEBDEqet+G9iDbZdexf30mg3QVuL9HEtQtlu4tRZlkhIucraGGHEPFsAQ
	 eE5Os84hHOdyhx3ZwR5TwU4tVHEM1v5fwnwdi8oMhOrUH7kw7xGWOU5QewKaxRnjuUGVm
	 Ms/RVuBEuwYxjyFJH2ROur0hJq5D4GLZD5y/e7MIuLwIj+bR/0thu99dLTm6sVEU5ZFlU
	 KBNtNSLpWylHTSVuwIBb7hdW4rkJ5UiUoSI1rgeg5TbA/CG9T0jd19HmlfWV+oHTJB9Lw
	 mZz2nqYrf9AoyoGGBjMgCqG472upSPu+O8dC5cvuUy5cRA4dlNTYlbymECKWyQjQsvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798566784;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=oXibXULgIhI+zbTQeLWxerGJNucB3KAfH/b9cwfe9Is=;
	b=KY1k1SxoVqeJUy5lbraA7vE5UsSJCyhFH4M0So8urzToYTothTnKBiAu9Heg+Js0nAJI
	 xQduU5GlJlbiBQqqEwhLFIG1Uzr/u/NHn9Kv6nBVKy5T3tmIA20gPnz5HV2NLVJNwKHT3
	 L7sv4lWPcjCIO7kvX6ceLrd/0d1R9I7g42ERRQnvJ3IOQT0eUXTqkOSGTt5mWhoepSL3D
	 6mP6nFJAUxE4HCpf5NF0xwDMNPm+lU8jqJx+8Po4N+AI4+2EKjtAZgI8i0O+1sLXuqElX
	 Mbqxk8NnEEf4LWe3TuQiA2GSGa68uFWx6AnYANhJ8ZOaV8MVz9PsG5+wF5Qghg4qZ3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MAbmbg26;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49FEE606A335
	for <bpf@vger.kernel.org>; Tue, 29 Dec 2026 17:53:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49FEE606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MAbmbg26
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bdb7bf1054so42545725e9.1
        for <bpf@vger.kernel.org>; Tue, 29 Dec 2026 09:53:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798566783; x=1799171583; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oXibXULgIhI+zbTQeLWxerGJNucB3KAfH/b9cwfe9Is=;
        b=MAbmbg26AzhuDOIutiu4bO7I7DEW4y657RVlnnPyTT3XSFnNVWNbdX2r16i4fM/+0G
         5w3JXCvzuUuAa0ygDiDB/PTWUyhnmxQNnoWA4ftfo4Z4f+8Am8g/rUHv+9xCqYUo+A6e
         ZEDIvSMhWCuyQuv3yIU7Qo34cVGzUeWwqDfK0msN4PzVO3MUrCFUFLsdVmIS19K46HqX
         anB/myBOL+reMzCs05J3ZHV3L48Go5VT3lneDTwXocROgKH8vSpdCijpjQ13bl5MxvDX
         kdsgpm+QOeH7bnaUqjI33q3sJ5aiF87hQQmt0PHQqm7EZWZLENDHyziULMtv+hICVOfa
         UWKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798566783; x=1799171583;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oXibXULgIhI+zbTQeLWxerGJNucB3KAfH/b9cwfe9Is=;
        b=DEn+40n5MWxea1cR5tpD3u0HROXlWD+3QZ4uIZ/9xl95CDS2WjEELQdazJInvYsInH
         ysjbB37MFqj7ze76AkSFuAApMI7+44eg3X4Bz5mj5v7Kufwp/m8N2gbaNsHjefPMwKuZ
         0YvL0chg1nea1GQMNa2Uk2LRrObEdo3BTYqTq31s9LRlN5O9a7qbc7vqI5XZ/gMOPcYs
         DIh+QNl2fY2vLDqrLmoBBf/mjET7SciiL4Y6x9IbvzyzD9T1cMKNrQ63LDFMm3LJVt7H
         23DKSIGyEKiPFcQZeR9ahdluzOrXVVboGKB8n55th9kzNxDPCzDtF5uMT8DTtBcqiELs
         jX/Q==
X-Forwarded-Encrypted: i=1; AL+hErGywt/VGQR/blujrhOiyIkA5eqK1EvAJBeKCAHdLYv2q1mdYnQhUuHNBiGKIaPPGSrMLLY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHFWTNSAjJQ+pyqH7qtehi0XRJz1p3HZn4RKtIWgETph3DSv7GG
	uVspy4WM3HoMBOdC2itBJddh0hGf9C1siYGiLA/pEq6oPPOvfMO+pNz8
X-Gm-Gg: AZFdTZc0XGG67/qExY3w1MY+8UxoFxRpxnu4n8OXDxvmJp/d9KxOdN5vgYB7fFBs4AK
	hnuJJlQf4gXBUjudr6uvCMf5dNLtWTazPqvKo2sOvtXAlmSrt5UnfHFgsJzU+BZU69cUQLeJ3wt
	0D8xnLOucEOSPNArz8vf90BAlfQyhKy6dBflFm+xDf5q3ebMHponhLX+3+xaHNT7XiLlJdcSk5F
	4e3pDgtvQqriAwpNXLrJ4QL/xacicRePT8ljnNIHwPkL7/lGfX/34o2ifTwmXq/hXOcvs9r7C9U
	4VpqGr4WBUhR1PhjLOJwu9dghkhrW9Zl1oFqiy8gPPfp0aEezJA23RUuMd7h5TVnC8XX/x8s2Zj
	CYj0VhGY7xcNC9pGIxDccql2g00TOhe//PSQ80QCgTcmboen9Bo7gcFhxNfXQp2gZ3yeBnegfum
	zMFGyWEpiFzgeUX3pFHjhToRcKUZgw4P36wS8AaE7QmncQdPgLVdxBAgAQX+JXxSE8+H9MktYKk
	Lf0Ay6Hb84M7E1eunugnEI1NbHuhfHa4HFksTt5nPVtvzyvQcdiako6P3ZVDaWJji2wMY7A4x6I
	ImBMhaDN+kq4sfnfVzOCFPpqaDJMzpAGHzUkoDPcmATrNvHuN/4+3+LbvAfk
X-Received: by 2002:a05:600c:3b9d:b0:4bd:ca55:7184 with SMTP id 5b1f17b1804b1-4bdcf85be56mr379597965e9.3.1798566782634;
        Tue, 29 Dec 2026 09:53:02 -0800 (PST)
Received: from [192.168.18.21] ([46.197.184.18])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb4d445bdsm814855445e9.4.2026.12.29.09.53.00
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 09:53:02 -0800 (PST)
Message-ID: <f6a42e8e-4085-425d-8b8b-6ac28298209f@gmail.com>
Date: Tue, 29 Dec 2026 20:53:00 +0300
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
Subject: Re: [PATCH net] virtio_net: fix out-of-bounds send queue index for
 XDP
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
 <sdf@fomichev.me>, Dust Li <dust.li@linux.alibaba.com>,
 netdev@vger.kernel.org, virtualization@lists.linux.dev, bpf@vger.kernel.org
References: <20261228145343.299794-1-omermetekaya0@gmail.com>
 <OS3PR01MB10251D7D663873D960E2E1D87E722A@OS3PR01MB10251.jpnprd01.prod.outlook.com>
Content-Language: en-US
From: =?UTF-8?Q?=C3=96mer_Mete_Kaya?= <omermetekaya0@gmail.com>
In-Reply-To: <OS3PR01MB10251D7D663873D960E2E1D87E722A@OS3PR01MB10251.jpnprd01.prod.outlook.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



On 12/28/26 20:36, Jiaming Fan wrote:
>> When there are not enough queues for XDP, xdp_queue_pairs is 0 and XDP
>> has to share the regular send queues. virtnet_xdp_get_sq() instead
>> checks curr_queue_pairs > nr_cpu_ids, which can also be true in that
>> case. It then picks sq[curr_queue_pairs + cpu], past the end of the
>> array, and does so without the tx lock.
>>
>> Test xdp_queue_pairs, which says whether dedicated queues exist.
> 
> What if RSS is negotiated but MQ is not?
> 
> virtnet_set_queues() returns 0 without updating curr_queue_pairs. But virtnet_xdp_set() still sets xdp_queue_pairs. 
> 
> So XDP may pick a regular TX queue and skip the lock, race with start_xmit(), right ?
> 
> In an RSS-only, driver may incorrectly record the number of XDP queues. this might be a separate, pre-existing bug
> 

Right. I can reproduce this with mq=off,rss=on: the regular tx queue
stalls even without my patch, and v1 oopses with maxcpus=1. v2 adds a
patch that keeps xdp_queue_pairs at 0 when queues cannot be added.

Thanks for the review.

v2:
https://lore.kernel.org/all/20261229175058.577998-2-omermetekaya0@gmail.com/
>> Found by Sashiko. Reproduced in QEMU with 8 queue
>> pairs, 2 CPUs and XDP_TX: KASAN reports slab-out-of-bounds in
>> __free_old_xmit() without this patch. With it, XDP_TX works and KASAN
>> is quiet.
>>
>> Fixes: 97c2c69e1926 ("virtio-net: support XDP when not more queues")
>> Signed-off-by: Ömer Mete Kaya <omermetekaya0@gmail.com>
>> ---
>>  drivers/net/virtio_net.c | 6 +++---
>>  1 file changed, 3 insertions(+), 3 deletions(-)
>>
>> diff --git a/drivers/net/virtio_net.c b/drivers/net/virtio_net.c
>> index 2b58b7e4f059..ac87a87574ef 100644
>> --- a/drivers/net/virtio_net.c
>> +++ b/drivers/net/virtio_net.c
>> @@ -1589,7 +1589,7 @@ static int __virtnet_xdp_xmit_one(struct virtnet_info *vi,
>>  	return 0;
>>  }
>>  
>> -/* when vi->curr_queue_pairs > nr_cpu_ids, the txq/sq is only used for xdp tx on
>> +/* when vi->xdp_queue_pairs is not zero, the txq/sq is only used for xdp tx on
>>   * the current cpu, so it does not need to be locked.
>>   *
>>   * Here we use marco instead of inline functions because we have to deal with
>> @@ -1603,7 +1603,7 @@ static int __virtnet_xdp_xmit_one(struct virtnet_info *vi,
>>  	typeof(vi) v = (vi);                                            \
>>  	unsigned int qp;                                                \
>>  									\
>> -	if (v->curr_queue_pairs > nr_cpu_ids) {                         \
>> +	if (v->xdp_queue_pairs) {                                       \
>>  		qp = v->curr_queue_pairs - v->xdp_queue_pairs;          \
>>  		qp += cpu;                                              \
>>  		txq = netdev_get_tx_queue(v->dev, qp);                  \
>> @@ -1621,7 +1621,7 @@ static int __virtnet_xdp_xmit_one(struct virtnet_info *vi,
>>  	typeof(vi) v = (vi);                                            \
>>  									\
>>  	txq = netdev_get_tx_queue(v->dev, (q) - v->sq);                 \
>> -	if (v->curr_queue_pairs > nr_cpu_ids)                           \
>> +	if (v->xdp_queue_pairs)                                         \
>>  		__netif_tx_release(txq);                                \
>>  	else                                                            \
>>  		__netif_tx_unlock(txq);                                 \
>> -- 
>> 2.43.0
>>
>>

