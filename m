Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.145.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796428643;
	b=VZf6Jo5TBw/gV0CT2s96GNZkfIuOV6X+Ph85p0eOJSD1kwpmAUu1pqCOXOLJkDyU8Tk4
	 NHEakaSA80Nmsp90dUOPOeysH34VV8NaOwwmGEaj68ZVOe8L77QHSSNceXZHSehwSQ2o+
	 YSRayXFUtT9a4MDe3jobbutTIdTjLPfp45y9LIk8nV8xfN6z80ig3kAIkG0k9o2BSHlmC
	 glg4hkbxfNkFcy0XMSJBQSVml0TRaavJZgZDqVUeXYz2j0wQL81IyVhDX2XveF1XAXHmB
	 OiCQBDYa0OzoVLncz8UkdWKl1lgAaG4mbg/uOI9kOREwINGGuOsaJTtmrKRnYACT1og==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796428643;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version;
	bh=gALkrtJFxzGQb3jvUK3UsoQPEOUBpstnys9Z7w+roSo=;
	b=buvw0qF2hfCB2wrVIIl9/AnNIWUTsFpQhKK1Typ2OVkjAo2kxgjIBIRILIIILZCuimUM
	 bGoitGYoP5LXxNeijiEVN7avYYbdca4RGDdBq9lFmNyuuKBR1wvvC/ppwkekaQ+GhVWAh
	 Lrqgbu6u03CVnEya0XCRIujko9UeF1VdnxYVjd3/ac5YMNI/buW7gy7t8363w9Z6+e4FC
	 OKdi7dvYu6W83zbuAIiXdzZ3bCIY0YI+tO4m/5r15YLzk6HdmC5ajWPckfrdcCLUajwJb
	 XKoNrmygy/BRItzwx8OHdkoLsaaMqcSiZEt+7pVz79BX04ph58w3UeQA5gjnXJ83XxA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b="O9P6Us/A";
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.145.42
Received: from mx0a-00082601.pphosted.com (mx0a-00082601.pphosted.com [67.231.145.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9467A606A32D
	for <bpf@vger.kernel.org>; Fri,  4 Dec 2026 23:57:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9467A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=O9P6Us/A
Received: from pps.filterd (m0109333.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4NAfQX1266011
	for <bpf@vger.kernel.org>; Fri, 4 Dec 2026 15:57:22 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pps82601-s2048-2026-q3; bh=gALkrtJFxzG
	Qb3jvUK3UsoQPEOUBpstnys9Z7w+roSo=; b=O9P6Us/ANz997HIi7KY4fGT9sAK
	sZnwYBU7bA/+84fnQ1UkHgg96Nc24p+ojFhnQi+7WGYS1fqhXefDDvy6jOmQ35QO
	UkuciEaiQRvbm8B4QoNMDyMEUun7DsqfQJox+DxWpwzmuCs8H2A+Xzecp6y2vLKZ
	oNIXsrg/MbgcDgrA+tA0iiXru+5Of/mHX6fn9Z9tAaFloXTN5l8eNTJ0/ZIIEJjz
	qbCJY+ouRRezJyUU6ttdIR+35TFH1r7f3z5ZSp0SH0JXwc6fCxwuWkkovqFBiMvk
	45bxEXEexrGNA8maoYRLmFKqUDDPucfWWF1vArOnMLXeYf+2CEIupXY8/fg==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jc3tq9psn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <bpf@vger.kernel.org>; Fri, 04 Dec 2026 15:57:21 -0800 (PST)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f05b674e3eso14741685ad.0
        for <bpf@vger.kernel.org>; Fri, 04 Dec 2026 15:57:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796428641; cv=none;
        d=google.com; s=arc-20260327;
        b=k9ZYicATPddfrG1J3E0Of8J8ZsDzx98OX0JVbFdlD8AYxxWCbjHnm2RpSleQ4sXqx2
         RfYd0nuJsuvDfPWpK2ijEFlZHy9Bph309Xm/GfNaEpCobtlWAtIT6REB4fhAOtDYFBsF
         UgBp78zv9CU/LvntGFdqDYIPBD6yt7V9l7Pu/chzKzmtd9lzo50X3eBiB6FoUC/YDcdI
         eR3+dXZ+gxUkUA8iP8bNGy3iCPMDQ2U2wHYftpzOVDdFUaDxG0+vdJhEgdqOqmBOpL35
         o9IrevtOAUcDoaCoxXQa8SqzYVgOs5yZ5NhtHp6gcKMRNQ1X7qBj2mcEjlrQmCc4622T
         PgjA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version;
        bh=gALkrtJFxzGQb3jvUK3UsoQPEOUBpstnys9Z7w+roSo=;
        fh=je8o4Vrve3x1wPY7LDpY/3b8GaxEUaIJDvhDIU6uXfk=;
        b=GAQKNN9UH1Dki7oNMfvsnF/0eJAm0pURhw7Wh1sk+2bUUHTy106QMvTz1qaLOZkpBU
         00eE+5QdVQz1xyzZvyB3mGqFEfYhqSIzrix3PhRlnF1K7up6FfeZw+r7D+6sh3nUEOMc
         ihgWBJPVz+lYKJmj4S7jUQHy23qQ8kLYNoWJo6UvnBBKo37sh7QVKBQaRStFom8tSDYH
         4z611Fmja8oNnmdIM/9FyN+D5uFn9Bl4ma+pTBH3K07nkuPVcW2JlvssdzTxSdhCiCe4
         s8nJNzZitLYn5vGCnDIJY/yGY2zOityqpOcVYE1SLKlxc2pdNrgrd2sGwxPauTMHi0Qn
         UtGg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796428641; x=1797033441;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=gALkrtJFxzGQb3jvUK3UsoQPEOUBpstnys9Z7w+roSo=;
        b=WUSQFxlHHfQUu9z7lnUsuTLtKIsCISPCYO/eIkGx0Nt4wy79yBqBPqsBhM/PAx+AuO
         8DpfqqqgM3GHSDzqJRvITqP77Ql4iaGfHdTZJFCBVfliDQPBKB1zIFb2DngXATgVBkzH
         AoJs/xRlbMFlvotljRvirkaf16TIKbLMr8SauXzR6MhK7I/NucpIXOiERlDfAkBc7h1x
         YwM7snZt/gVsudTDSIfMCwPv3VegXc5Bs+l45OaOX9j5zfNZ+30k1JE8PGmLx7b1yzgz
         Y+fg7Z0tFYZfuFAj5hJ6PZ/BxNQ5vHsrlodQCYpFRi4PgnUki95pS8MVEkgJfjePD3D0
         TeCA==
X-Forwarded-Encrypted: i=1; AL+hErGen0KwPNGTorYLVFl6Efm5UNJtPeKpE5cD6TYmpsRzvWuOCPRW7DhBAjFK6WiJxXO7Ga8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHvPn6U0+L2XbpxCPT4uggR2kuWuFJ04rwureWFlA2VLOQD5N9Y
	M6HngTHdivlpfqVXBoH/NX07qwGvm4VRdSZAhrHAO/5jFjJfXd0BQJN8k3SnLUrgcDMItoeOTew
	4illdMVkLhAe6VacexSdk8mYK+wmgY4F2e4aaMmjSpHdJiByPfFp+My52Oq8Gu22Ge8sGtV8QRK
	aX1zqON13TbGQwO4RjTOhA9yFW3zw=
X-Gm-Gg: AZFdTZeWubjS6NxamO1FpxoZv6mEGrxvuWUHpakCbVcYn2eiXjzGq76fkk/iJ8EqbqN
	7+Dxz11O/hPgTSbojkBf2mjmLxd2/YnVIk8qjSsjhTJfoHFu3dDbAfACz8Z9ka+bZJgsNDC7+E/
	6pjzYckHF7Wsdy4wsvaUDyLSTbGruyl7I0IJ5E9P/kD9KXIApnINlXw9W3FeLKaz1XG2o4YuTWI
	y5EWH3tdajMcaSi74VMPJBxIDVgWDxrpQ0P3fgnyqfb1brRjUs=
X-Received: by 2002:a17:902:d4c4:b0:2f1:3886:3926 with SMTP id d9443c01a7336-2f1ba15d5f2mr32966585ad.29.1796428641201;
        Fri, 04 Dec 2026 15:57:21 -0800 (PST)
X-Received: by 2002:a17:902:d4c4:b0:2f1:3886:3926 with SMTP id
 d9443c01a7336-2f1ba15d5f2mr32966205ad.29.1796428640708; Fri, 04 Dec 2026
 15:57:20 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261124221758.3230929-7-toddfreed@meta.com> <179591022206.3135.561641643662591036@kernel.org>
In-Reply-To: <179591022206.3135.561641643662591036@kernel.org>
From: Todd Bert Freed <toddfreed@meta.com>
Date: Fri, 4 Dec 2026 15:57:09 -0800
X-Gm-Features: Aa3M54qiVYTZikpMJoJKvkNPBb3H0gcT6x2kmBeK4tmqizstnLtmIQTABq1gxtU
Message-ID: <CADh2yMwV1JVRH9iHsVf5_QZeU48BP9D5H4PbHfArm9vwDHcOWw@mail.gmail.com>
Subject: Re: [PATCH net-next v3 06/12] net/sched: add act_psp for psp
 transport mode
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, davem@davemloft.net, andrew+netdev@lunn.ch,
        bjorn@kernel.org, borisp@nvidia.com, cratiu@nvidia.com,
        daniel.zahka@gmail.com, donald.hunter@gmail.com, dtatulea@nvidia.com,
        edumazet@kernel.org, kuba@kernel.org, jhs@mojatatu.com,
        jiri@resnulli.us, leon@kernel.org, linux-doc@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org,
        linux-rdma@vger.kernel.org, mbloch@nvidia.com, pabeni@redhat.com,
        pctammela@mojatatu.com, saeedm@nvidia.com, horms@kernel.org,
        tariqt@nvidia.com, weiwan@google.com, willemdebruijn.kernel@gmail.com,
        kuniyu@google.com, bpf@vger.kernel.org, ast@fiberby.net,
        qingfang.deng@linux.dev, toke@redhat.com, shuah@kernel.org,
        corbet@lwn.net, skhan@linuxfoundation.org, rdunlap@infradead.org,
        matttbe@kernel.org, dsahern@kernel.org, j.koeppeler@tu-berlin.de,
        hangbin.liu@linux.dev
Content-Type: text/plain; charset="UTF-8"
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA5NSBTYWx0ZWRfX7KB0ksjV7v31
 IKvNd95KwG3zwhLH63Luqc3f3u7LP+bvrY4yxMZppPAodpSETSpVFk50OpbHUr9EthD+Q1WBm7F
 IfyOtojuJsN8grdw3yd1Z4myQSkzYCI=
X-Proofpoint-ORIG-GUID: wTEus1nBNmC9aI2kW3R7j0uHQcIJS-EF
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA5NSBTYWx0ZWRfXzMLU8I+DK5M3
 ExRUGAbKm6Z6nax9BKPSMa1JurBSHmiQ+XAKHkscLAoMSBXqHISaZ5h2tnh5pouu6MMlE7RuTI3
 PQeOJ3k+264fetSpsCcmNaYRSoAG6jnXHyIWEuzauN+zk2ZFnXZS66eIDIclaAl8mWsqP7G11Ke
 hfwQxnsNkPP+q2AmZs8XwWkjBKx8j/ZWjUxQ/g2FmbMGszBE2C+PrJV6+Ap4d427oof+emghiJe
 TCSl1268cjv9bHTCLTOac8jaqAfIkg2SPiZ9m43/JA2Efe1/n9HfSsYKLMB1vhdjyIHKX+8N5rW
 HTfdkzVqVQGGneQjEh5RVQBq4NxAX3XnKQSnUEZXp8+0+REjORJtz/5rOkIme8t6NylCEl0TM0L
 MpLtNANgTfCky5QMxPB5F8gE+QVUjRALVq4jjm/Wa8r9RG5yDZAeSCR0MpOQs5gG6Mab/PqpS0Y
 7VO+JOZas0gRBemvEUg==
X-Proofpoint-GUID: wTEus1nBNmC9aI2kW3R7j0uHQcIJS-EF
X-Authority-Analysis: v=2.4 cv=WuS+otfv c=1 sm=1 tr=0 ts=6b135362 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=tpM8CJlwf7uhpglF1g9U:22
 a=VwQbUJbxAAAA:8 a=VabnemYjAAAA:8 a=ikUNC29xATLVvbRHIlsA:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22 a=gKebqoRLp9LExxC7YDUY:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_05,2026-12-03_04,2025-10-01_01

> [Severity: Medium]
> Can the METADATA_PSP dst and skb->decrypted come apart after
> tcf_psp_act() has paired them here?
>
> The backstop in this comment only works if both stay together, but the
> fragmentation paths copy only one of them.
>
> Suppose act_ct defragmented the packet earlier, so
> tc_skb_cb(skb)->mru is set. A later mirred redirect then goes through
> tcf_dev_queue_xmit() -> sch_frag_xmit_hook() -> sch_fragment().
> ip_do_fragment() and ip6_fragment() build the fragments with
> ip_copy_metadata() / ip6_copy_metadata(). Those copy the dst and the
> skb extensions, but not skb->decrypted.
>
> This action can also reach the same state a second way.
> ip_copy_metadata() copies SKB_EXT_PSP without decrypted too, so a
> fragmented Rx PSP packet can arrive with SKB_EXT_PSP and
> decrypted == 0:

Neither path can be reached once the PSP fixes in net are applied.
"net: don't fragment decrypted skbs" makes ip_do_fragment() and
ip6_fragment() fail with -EMSGSIZE for an skb with skb->decrypted set,
before any fragment is built:

See

https://lore.kernel.org/netdev/20261124010601.3995693-4-toddfreed@meta.com

-Todd
