Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.145.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796334274;
	b=SLmi5L/8p66OnPl/XPs/ZDH0Tk9XV4X3sXlxTGX+n5N6nbRTK6N352486XRvb4q34q4l
	 wZi2hJ4G7xmNeZtPi6iR4oeFEhiDjlixPJ0+ePqv8o9vG1RsmVJLJsiJrqltMmvRs+5bo
	 1/M09d8fmFxcg3Tgv6/PcFiV9endeKiIzhjU37TQav10PII/DhmQcwc+uiYkLQJ1vPum7
	 6FHi99GF1aq4rPIwCmgaqynJC+QpllQzho5HnGDUyvB+/OLLYac3ooXKrp00ZgpcAynFP
	 RU4J9jhGGdXHOKIUpIu4pSGnI4cnOudvaVbY1AV9WqJtcgfAhV+A0re8j4L6zD5FcYg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796334274;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version;
	bh=ziWskGks2TyHbwHz9ox/lf3PIaCoKkO63qHBnlDcwt4=;
	b=WLEi6Xa8p0/pWHopS5A3WnTG1kAcu3xLcX1XYRtTxDffL9jbSrleNys+3DD+RRTVytyG
	 0eLMFrrZnF/X49r4bxCp3BnbPm26YPxzteF+Fc3gOZ2bn2sAXldvtIsreicv1ivUbj67b
	 bnq8gWWNlSGajPBtr4eOKUG1dqOIc4CzRFJdEbn5VU4ZqokeIhGsYZDvmNTgi0qjvdBFP
	 I8aVU+iRXJQi9pN006IZydM5CLV1ngNjYy8orbagmpTqUMn+nk+4/B0UPZv1OR3Gb3WjA
	 1+h7gloXiEFXj9DEaaA7cat6FQpvC7Fr+IGx51hwsF8ebCNg3gPUDh0ZIKT7bsmObSQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=i9lB9qIq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.145.42
Received: from mx0a-00082601.pphosted.com (mx0a-00082601.pphosted.com [67.231.145.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DF47606A322
	for <bpf@vger.kernel.org>; Thu,  3 Dec 2026 21:44:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DF47606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=i9lB9qIq
Received: from pps.filterd (m0109334.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3LB15K3769385
	for <bpf@vger.kernel.org>; Thu, 3 Dec 2026 13:44:33 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pps82601-s2048-2026-q3; bh=ziWskGks2Ty
	HbwHz9ox/lf3PIaCoKkO63qHBnlDcwt4=; b=i9lB9qIqNS0DE3MQwT4P8FjhnMf
	ampBynH9tM/lbvt8Z5pvCmihCAHZZGvW8BiYROHd5MjyUFJxUpM8mkSTRVUt+3T1
	KTe7eaz4e73pMS4fJiKf6rwy2e6KcXk7MfRyqcAVQug0GvEfRv2QXhZdy4mV9Hzn
	ALQWJGOYCmBcGEZpyMOs0VvUGgT7y2w9UbwtgK8+63fkeu5x3En/uLmdQoSOHlb+
	e1qI0hLmW9vFLXy3AGh8IDQynhyBgwlKZVMMR5l8OcPNHmu94GFa6wkqi8+BLs7G
	0Ct/3pL6AxzLK6/zHM2cF7mFZEJpWLHy5E8ENudJjbHOrv2ZX+XUQN9NPfQ==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jbg47g8kn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <bpf@vger.kernel.org>; Thu, 03 Dec 2026 13:44:33 -0800 (PST)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b5c5797c3eso232863a91.1
        for <bpf@vger.kernel.org>; Thu, 03 Dec 2026 13:44:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796334272; cv=none;
        d=google.com; s=arc-20260327;
        b=PSYL0gDLWcFmkrSfCL2vUIPfLnVSyObenrq0ag1iIRzHNkSd0Z/xvxdhq7j6y9G/e8
         sZKrPhOF9qTvnEfDb8TlupkhfMFV7B3aP2CuF+BAIurIpXrkb77ms5lwVoAtBEz1AilU
         bQUHbJGLIUY6wFbK6456N+hwr1PtUQOVgzMbyVPaMKXkVmSbNYEgnx3j18Bw7bN1snr9
         DAbvDbZBwAKy543X6Th5+5gc8/tFf8tYhel8Ok00o+4eroq7U+d32G4YfPxwgNAdlAjV
         ZT8lcjZGwrhNGc5DzW+NeGdR5Sd80BGLkq21Sul9T3SBwbsKi/fe8jyP33Uppo1i4QV9
         870Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version;
        bh=ziWskGks2TyHbwHz9ox/lf3PIaCoKkO63qHBnlDcwt4=;
        fh=9+FkaJrYyO9NdGPi9WZjHyPSMBsABXrcjyCOx5KjOPU=;
        b=liFVObfUWp+PE7iAfXko9W4hzjBcuRhNWSj8LP/agl7BvjOs8KdcRp1c2gCnOk6IMV
         Y6kTP9N2c4MCslS4O4ifNFPoP/wWuzJTxCL1KAu4ykdkFvJhK+CSBNzdKsa/dFKS1Def
         L2vr/wKdikJS/OtBkNSuj2KThaqFi7YHrWE1xn5Ri49jmyva3EeALSRda/NSsbnhWIy7
         C2eiVIHKRsG5AbcMeYO5If/1SnKZnzzoDmVwNAzK2ga57HTZfR29EHMaT9iIllrFlgC8
         eQlBvvyfIq+ycj18ddIatOwztEZcWNdmxgS26CxG0id+nNV36ApJyB3+odMO/1UdgdKm
         tQ4Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796334272; x=1796939072;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ziWskGks2TyHbwHz9ox/lf3PIaCoKkO63qHBnlDcwt4=;
        b=fdmyHi9N/KVsbbgwcveE/HdN3hI98jRgPv8xVIMvAvQ6jFhPWJhGTPrG1mT+e/k1G1
         d5yllAlW1POfIy0ca/AqXnVKFvc0n/5F2GKE7gZEWl0RAKMF+QZ+uIBQXwP4X52Sp1Zz
         J7aHb50SVd0DsNqGLC7wfSfyuVE6LLRAS+9tYRknB96qZ+bfGXcfScNiToeiscP3+Bsv
         FcKKK6fIrJflf4jocfJAZW5OqdUgnhw6AKrGbOjUt4fNe9Cb/nF9YWQcEO7kBj4jJ9TU
         UD0GpreS0PW35LrNMEOrKVXyCkXAewYIoxMwXPfyzMvfsxl851pi5ONmCeecq5gHOxYr
         JyOw==
X-Forwarded-Encrypted: i=1; AL+hErGgSWpVQlzpcZIeM2YxjhwKkki5r3uCD7DYOMaE+LSSH2tAgKa8TP+8hUWsKHcVqkKto90=@vger.kernel.org
X-Gm-Message-State: APuU4Z8W5YOGfazjy2TOf734vzao2ljlJ/CoE/RUPfcO3uLTSKXW49lB
	7FwIBOm53FUaSvzhN/7xpkGiJFrF0DgGGf/n4duL6ujuEY+9nl7LNnI0S5ya2We2JY9TZdH30IA
	jgtezUniYHNyW8e+Hd6Sy74W3m9u2z/LBgKoNScxa3kbRQUWniVJ9Rwl9MASOfL7/9MK2fXz/V2
	0Tpmk7mnG6QluNakJHInxTLXBnxy0=
X-Gm-Gg: AZFdTZcr4vxCSHUPoZQrag/euVRMNceugvxFlpiupqNCZ0hGEIVnZEJnycqCb8CILAx
	hBuSwjA5x89zonXB+X0yf3OlWpc+TY0hr8OtGVi1i4uQ2f1bDwEsCBjxIw5eiEf0jXww6IEmzrh
	jjozqrAfgIw8Hrr/gw9Fx1Q3PYrvkm5hYQs9sEIld85IjH+84H8w6RJA51qDMhnSIxle0sBmUaN
	922pH2YJ/VmXHjDLMiMEdmUlWxeoABR
X-Received: by 2002:a17:90b:3d4d:b0:3b3:b704:119c with SMTP id 98e67ed59e1d1-3b41c938935mr42426167a91.37.1796334272455;
        Thu, 03 Dec 2026 13:44:32 -0800 (PST)
X-Received: by 2002:a17:90b:3d4d:b0:3b3:b704:119c with SMTP id
 98e67ed59e1d1-3b41c938935mr42426127a91.37.1796334271948; Thu, 03 Dec 2026
 13:44:31 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261124221758.3230929-1-toddfreed@meta.com> <20261124221758.3230929-6-toddfreed@meta.com>
 <875wxjipfb.fsf@all.your.base.are.belong.to.us>
In-Reply-To: <875wxjipfb.fsf@all.your.base.are.belong.to.us>
From: Todd Bert Freed <toddfreed@meta.com>
Date: Thu, 3 Dec 2026 13:44:21 -0800
X-Gm-Features: Aa3M54q_7NYNZjhoK3Q3i5z86TUPqpjUSp6HJZPLIxvRxfXl-GrrdddLQt_JfUU
Message-ID: <CADh2yMw+9qsgjmhsZNdpHTgtGW6VVhVc6rWo-APtjrCoQXL2LA@mail.gmail.com>
Subject: Re: [PATCH net-next v3 05/12] net: add METADATA_PSP dst to carry a
 psp association on an skb
To: =?UTF-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>
Cc: netdev@vger.kernel.org, "David S. Miller" <davem@davemloft.net>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        Boris Pismenny <borisp@nvidia.com>, Cosmin Ratiu <cratiu@nvidia.com>,
        Daniel Zahka <daniel.zahka@gmail.com>,
        Donald Hunter <donald.hunter@gmail.com>,
        Dragos Tatulea <dtatulea@nvidia.com>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Jamal Hadi Salim <jhs@mojatatu.com>, Jiri Pirko <jiri@resnulli.us>,
        Leon Romanovsky <leon@kernel.org>, linux-doc@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org,
        linux-rdma@vger.kernel.org, Mark Bloch <mbloch@nvidia.com>,
        Paolo Abeni <pabeni@redhat.com>,
        Pedro Tammela <pctammela@mojatatu.com>,
        Saeed Mahameed <saeedm@nvidia.com>, Simon Horman <horms@kernel.org>,
        Tariq Toukan <tariqt@nvidia.com>, Wei Wang <weiwan@google.com>,
        Willem de Bruijn <willemdebruijn.kernel@gmail.com>,
        Kuniyuki Iwashima <kuniyu@google.com>, bpf@vger.kernel.org,
        =?UTF-8?B?QXNiasO4cm4gU2xvdGggVMO4bm5lc2Vu?= <ast@fiberby.net>,
        Qingfang Deng <qingfang.deng@linux.dev>,
        =?UTF-8?B?VG9rZSBIw7hpbGFuZC1Kw7hyZ2Vuc2Vu?= <toke@redhat.com>,
        Shuah Khan <shuah@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
        Shuah Khan <skhan@linuxfoundation.org>,
        Randy Dunlap <rdunlap@infradead.org>,
        Matthieu Baerts <matttbe@kernel.org>, David Ahern <dsahern@kernel.org>,
        =?UTF-8?Q?Jonas_K=C3=B6ppeler?= <j.koeppeler@tu-berlin.de>,
        Hangbin Liu <hangbin.liu@linux.dev>
Content-Type: text/plain; charset="UTF-8"
X-Authority-Analysis: v=2.4 cv=JMCuIMKb c=1 sm=1 tr=0 ts=6b11e2c1 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=crHB47gyY4rKiduisYu9:22
 a=90P11HVAEgPWT-inH5gA:9 a=QEXdDO2ut3YA:10 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-GUID: OEhh3-bWhyRbOZM0P1F_snh3_6yxgVTT
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA4NiBTYWx0ZWRfXxeurlgAN7Hwo
 DcgjNpvL/E30s14QAenfVbfWgItzdO3fp++UBQolRdwuacowLN6Kxqg332kTyxtJi3fj/lFrzMV
 V2mNsiJ8uIMsZ9G/yTv/xk/YoTD+1uo=
X-Proofpoint-ORIG-GUID: OEhh3-bWhyRbOZM0P1F_snh3_6yxgVTT
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA4NiBTYWx0ZWRfX703/2m/rEbnv
 s9sOn7tSiQLRRyskguCKjNxe+1321FyMauk1RtcV1A4jA6kbzDxtqhdsGxUwp58Q3b6jRx1cH/Z
 VOpfBlQ6C8S9kBwJSCxCMT6N4AZGJuk2gZvBkVIH6Os/V9ZEzPkIFkmzraEXpoMEuygrUnMahZm
 Z/5/hGO94fH/B5jjZ9glJsvga8CCiufj8DWY1e1prrycHPxFn23kbgoev/GFqCbe1D+3v/OXS2/
 Hq+AuC07EVHbyfXftTG9txxsdg8ji0o/ZZiyOebUjaiuz3y4ewBx+7GUwQ/d2/pYUB1vpLDfoHt
 50eFv3taCu5M1XKmAQuDdCXt6YzBj60DARzoRK7GVPw104B/MXOvi8CKncWvgskdlASZIna9fsW
 8TU7MgnDM8jBxWbulcCfLJFpgW6IZMGbdZ+xdsJOz4nQMe/9v8+elC45eq5N58XM2mj8TQkke6l
 GmFBJUG9F2FuySCFT5g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_05,2026-12-03_04,2025-10-01_01

> Performance thoughts. These two functions (__dev_queue_xmit and
> sk_validate_xmit_skb) are in the hotpath. The static key is globally for
> all netdevs. My worry is that packets that doesn't care about PSP has to
> touch more cachelines during ptr chasing. Cheaper, less instrusive
> (flag?) per-skb check possible? (Or proof that it doesn't matter! ;-))

Good idea. There is already a per-skb flag for this. Whenever a
METADATA_PSP dst is attached, skb->decrypted is also set. In v4
I will have the lookup test skb->decrypted before looking at the dst.
And skb->decrypted is in the same cacheline as mac_header, which
__dev_queue_xmit() always writes, so that check is cheap.

In sk_validate_xmit_skb(), only packets of a socket with its own device
offload (kTLS, PSP), or packets marked decrypted, look at their dst.

I measured this on x86_64 (AMD EPYC 9D64) with CX7. One thread
sending 64 byte non-PSP UDP packets, using perf stat on the
sending CPU. To turn the static key on, I created a psp encap action
which no filter uses, so it never runs. For the key off, I created a gact
action instead. Alternating between the two, avg instructions per
packet,

  without the series                  6768
  with v4  series, static key off     6765
  with v4  series, static key on      6771

I suppose we could add another bit, psp_decrypted, so that kTLS
does not need to look at the dst on these paths. What do you
think?

-Todd
