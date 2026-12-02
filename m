Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.153.30
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796238987;
	b=BPcMdDYRF1xEPO9pZyeyk4/BzZolppqZtZIpkWODN6NLPhhBDBFzkLwTLI5VOFVA++H9
	 XW9Pe2su18mXE8XFZZKFCunUQ8D7Tb3YgBYqjzRsdib8eEnw4m5xbSX8vgF9DUSO0Cvnw
	 UGAbCIbA8T9RrEwL5MtsTAt0HCuKKhbSUYCFnhdbeiq6U6U0+i0goI+BE7Dq8cKXPHt9t
	 OdvXlobBS+if4KC21mc+NH2ai/vzCu25DUBj1SjvouoVXGU1lci0QOq0+7XjG4Cpvwymu
	 w9oBjuHaeRSJvxbwmpMC8GNvL8sanjoX5oD7BcUy4oHNoM2G6MNQVc+LjncjwwQZcGQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796238987;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version;
	bh=iFM3oeIY4P1tp6nUp6LHwzcrfOfZfLPsHDATFibfrn8=;
	b=dhBCmXVvV9f0PSJ60PWEu9RLQtJUtzC/np2A8+lVFekqoJUQd7aO60BPe5nFYtEzzhAz
	 khNF+jbn32BStSTuP+aT8sDurXCR1bTBrAS15jFPmq7qvO698WebIsbQlFdFWXPdFuW00
	 9Z4FMByYIo70q4lZa9intFAFcU3A0EBGGXREUdkb7fPX9rN+M1tmWD13O/+n20ekrBAcr
	 pCeggh0jw2fNje4UnOlO6AUyshz47+CZEKXdH8ynQnomykBxMSAjpk2Y5HkJ7zXiNYT/2
	 4vNqmhKGvGwlIWhAr2GgurzuZ3cmi3mtcyKPcG8lpZ57/Dlq85BvjhnVUCXUZaV/1Gw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=FvtYGbaX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.153.30
Received: from mx0a-00082601.pphosted.com (mx0b-00082601.pphosted.com [67.231.153.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07C9A606A32C
	for <bpf@vger.kernel.org>; Wed,  2 Dec 2026 19:16:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07C9A606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=FvtYGbaX
Received: from pps.filterd (m0001303.ppops.net [127.0.0.1])
	by m0001303.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6B2Ita2V358671
	for <bpf@vger.kernel.org>; Wed, 2 Dec 2026 11:16:26 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pps82601-s2048-2026-q3; bh=iFM3oeIY4P1
	tp6nUp6LHwzcrfOfZfLPsHDATFibfrn8=; b=FvtYGbaXM7JPfTMCPI988OmpPh/
	6U5BbR01w52gNwzrR4jtpfJchvpLxt2ILasOOp6D4inBl6HD71RQf+sgMVDr/Xtr
	PXwCTG0IwfyokPO77HkD1POQNJ49kruRQm+496/sB6RJNf3tYbINwL1vNKNR4I50
	oMkxPGA33lgnwYHBRByBPT8zZ+AutSkOpmBSncfUY7pbZnwNN53de4omjdaxd7xO
	SLnmEl+YWc7kTzETtSbwazNjgIVGTBF14ASITSlsPrGdBdTlQYGqTTf1DfO3mCNA
	M5xZBZgHdc2cpVlaCK1g1FZpn+/4yeFsj8clTFijO1/2stU5hRKRT5lNHlQ==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by m0001303.ppops.net (PPS) with ESMTPS id 4j9s4v5j68-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <bpf@vger.kernel.org>; Wed, 02 Dec 2026 11:16:25 -0800 (PST)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8a06750c74fso10126039b3a.0
        for <bpf@vger.kernel.org>; Wed, 02 Dec 2026 11:16:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796238985; cv=none;
        d=google.com; s=arc-20260327;
        b=RhmPRsK0uDw3n2ey80+AkFVstAzDpdoR0CRreaOCr27ug89tW9eAopKIppQQAlTNee
         DhJkwYaQANOFDxNFsQVWomBo5dGz0mbnZQNPbcUPtN/pQeVTh7YuGy+PmoUexZMW4/CF
         svafMGr/IkKrX4GHasbBxVrV2t3I8UGPdIaP8JV2vv+tXal0QJX/0nGLtGuNxncW0DyI
         md+C7eB/YN8hgoIcWS1BjFpZRil7uqmSftOSH90FDFsHdiagxBEqz44mdsVhLRzvZ9rT
         1fTjR9YDJVp/9NAmFMSAty4iPBtiEBr+pYynh5Y4WggTPcsIATPoYVTW9SpTYVgM1GKZ
         hJaA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version;
        bh=iFM3oeIY4P1tp6nUp6LHwzcrfOfZfLPsHDATFibfrn8=;
        fh=Y3Htb7IeO/Rf3W9fWIerQYLNd2/vr684LXCBXOjLbkY=;
        b=K50tvBuWVqXyKZdS6SBSeKn5d6p16fQ+xjW0zlMdVvgnkKQqUmx/q4fup2zxM8fr7P
         cHViWkAirqZmqbaubdu2ytsWbOS/hb6XYtqWTDTE0IU8lbWvWuvgxlVMDBsldIbkt6eX
         OtPobOVr04CPyyYEMj38qH3K3mHL/vieBBsnlZh17og9vIAxzLJ5Yiqxdp8RVWWRRBJ4
         UmwD1iQTKNASJTikGAI2iKyZSgqDg9wEqpH5uXHc1HNCyfDmRdNfawA4D500zSK7OPL3
         Ch343KgzvRVhz54hmalaOil+bAO/FsN+c4RdM5dmDACT78vb6ewxFpllny014XqUz1PG
         pYEw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796238985; x=1796843785;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=iFM3oeIY4P1tp6nUp6LHwzcrfOfZfLPsHDATFibfrn8=;
        b=UOAUJdu/4yfwees3RNi0DQMII8uAONh9ggwJf2RC4Lmvgn/62E0KHsTCJNWXv0P01s
         Q64IR0Lrf9fzQ3kSMMSOlVTnj4MTLACDuBFh7w/if4ISKRoJZ6c9C3/0nKDlgkLP0sk+
         ekGJOmgtiY07vsGDvqMa9BCEq9tL7YoYLeQN/XE8DaSqeoMF7om9WRoAAvD/RgLFSMvA
         HjSK1YrUc8LHtQHPj2TPfZfa5qe68gayJ4M8q7SzzL6oLt7/apKsqCE9R8rtIjVF37BH
         fpR4Hpbu/XTKtK1+sfn5f52sa39wmsZXsMysIuxqSxK7QCIJLKUp30a0WzkCdyFLKKEi
         GzOA==
X-Forwarded-Encrypted: i=1; AL+hErGWU5pglmYArkyysR9JFvi7aSJBkSHQe90udHOnVPJptYfLJj5p2lF34IM7+xAASqweXHE=@vger.kernel.org
X-Gm-Message-State: APuU4Z8hfVOmsyAr4RtyG4R+rxKna1taWlhLsfW4TLOTC+niOpJHkNDM
	FM+7yt9RgNElwf25kjOOYUKLdNr02IyElESEX9Braz7wmJuJpOg977f5Ivv+sYoDso0lTgMD7ql
	oQRmxdxbS867heSZj/ggJkX84E4iTzaXvvJTww5DPsLGbvadkVda0o1+GDZkBSa3RLViPsQek7v
	Ubs5UZmxz88ui6G8HJPcg4bziYiUM=
X-Gm-Gg: AZFdTZfG259gw0+ma1wW0JXpZD+acsP89uvf9QKNVZkbQwHlDY7NFYrPswZVecjHWQi
	IRZCb2bVEIEIZfUK/kYsU3AB1zLZ6GBKdlL5kgD0Apb1+SD0tnNG8sK9gc2azjo2B5FC0WeiUIr
	32uspH2BrGxowuEDVh6ROro2t4IzKXrPOfIkeFlhyQmicLvsHaS0SnA5+BUNLFiOorHWO+WqavB
	2+1iRkp+uAE9FPX91WPGjvYNS1aJd5/
X-Received: by 2002:a05:6a20:ce49:b0:3f9:9897:4ac with SMTP id adf61e73a8af0-4014d964b2amr39415903637.60.1796238984968;
        Wed, 02 Dec 2026 11:16:24 -0800 (PST)
X-Received: by 2002:a05:6a20:ce49:b0:3f9:9897:4ac with SMTP id
 adf61e73a8af0-4014d964b2amr39415881637.60.1796238984466; Wed, 02 Dec 2026
 11:16:24 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261124221758.3230929-1-toddfreed@meta.com> <20261124221758.3230929-5-toddfreed@meta.com>
 <87cxrriqcl.fsf@all.your.base.are.belong.to.us> <CADh2yMw_kqHtu_WFWFjT8LZr8_cNa2vC_qHGtbNMyYQfnAfS9A@mail.gmail.com>
 <87qzg0olzj.fsf@all.your.base.are.belong.to.us>
In-Reply-To: <87qzg0olzj.fsf@all.your.base.are.belong.to.us>
From: Todd Bert Freed <toddfreed@meta.com>
Date: Wed, 2 Dec 2026 11:16:12 -0800
X-Gm-Features: Aa3M54r5u5UHk9a2X0-zwb039Bq18dboqISzthpaiIHkijEuM1DiLMAUoNkLwIg
Message-ID: <CADh2yMzHgbR5SoOKs+xJ2kgw_9MB5aFhJnhWrF+idaEK+LY0Wg@mail.gmail.com>
Subject: Re: [PATCH net-next v3 04/12] psp: add support for socket-less psp associations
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
X-Proofpoint-ORIG-GUID: eP0rv02lbOQFmfcantwFSNv_QDHejPS4
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA3NiBTYWx0ZWRfX5oVAgOp3zT0E
 Uu6RrB6xcd0EvnWkDCX+nCXcmMKZncKP6PZILTN8at+XraR12YrQKlvaOqPfjiQ9NnPqpuplAd/
 rv9KOM3H6lOz5HKTli1WjyZfnrZc+c+vzUERx31IuSI1qnoexb+DO+IA1jHI4nYaqCjTq4C6DfC
 4fniRje97hWCbCCxTHNtwD6ybZDB8fg8uuybppjekL+a4cYwQJ4wHzulc0r06NGhB6SoNEN16ph
 iOL4VgtqJQjHyw80Y+p7ALq3BcxsDcOOhFF94Er85/xmTBrP9jenfhtcLmzK0L1QxVfKaZPxsKY
 Ro7e66+HOKYstqQgEZ4b4NzhhnyAe9D3aO1kflHTHq9JMU2tjT8WZ4W9Yu3ouTl8NL1J3dnddHM
 RYzzFlPqvC8nKSHGPOki/bb+GQ6KWp0kHSLwuwPvaWj2Kn2dPsyRxYnVRmFDdwkfhN5k+BYl1xc
 J9B8wPCJDRBZKGvCW0g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA3NiBTYWx0ZWRfX7Oz/yApdIgQI
 Z0C1xwBdH2JD8kYjJKjQLmsJ6+a4BZx7Zi13mpJkb2a98OUIsPug49Z794WrkaAPKz2+HDPaD6P
 C0Pa9RszacToSxi7VqchUwXMZm2ehj0=
X-Authority-Analysis: v=2.4 cv=c+w+0h9l c=1 sm=1 tr=0 ts=6b106e89 cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=_78whYxrdx1mplLwxq1U:22
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=k5Gl4aezDf-GuBWZa-sA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: eP0rv02lbOQFmfcantwFSNv_QDHejPS4
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_05,2026-12-02_07,2025-10-01_01

> I was thinking of the generation as part of the rule's lifetime. Could
> flower remember the generation returned by rx-spi-alloc and still
> program just the SPI match on the PSP device?
>
> The rule would stay valid through the first rotation. On the second
> rotation, could the PSP core and the driver make sure the old rule is
> inactive in hardware before the device can hand out that SPI again? That
> would keep the generation check out of the packet path and avoid the
> window where userspace is reacting to a rotation but the stale rule can
> already match a new owner's packets.
>
> Is there a hardware or ordering constraint that makes that difficult?

We had some previous discussion on this topic in v1,

https://lore.kernel.org/netdev/CADh2yMx8MPjcH7Bpj72rNNd_tT=6uSC5Ow9JyGjTMjFgs499Pw@mail.gmail.com

Originally I had rx-spi-alloc allocate an rx assoc object, similar to
tx assoc. In that model, the rx assoc would contain psp spi, version,
device, and generation. A psp decap rule would make reference to
an rx assoc object, from which it would source those fields, instead
of flower matches. And that would allow the kernel to take action
on key rotation events and deactivate or delete rules which had
become stale.

I do think that's doable. Daniel suggested to keep that complexity
out of the kernel and make it the job of userspace to delete rules
before two rotations take place. That has some merit, too. At the
end of the day userspace is controlling the key rotation cadence.

Either approach is going to work for me.

-Todd
