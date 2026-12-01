Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.145.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796146391;
	b=aXQ4jNLY1VHJaA+3ORjr0YxNOk4YtHx5RjOKli92FCF93+xCH+euuvr5DAJ+gsFHJvVj
	 12tex0uzqV1GEWRzWt+wCCiwn4UPr9YNNhmszOP4uBCnHoRyuUSjMPPa7VxYm1lK2aBaN
	 xp/3sGs+JGX5JLEjZINcc5+X3WcVRozK7md3u1fzoP1FtyNlXVHns6tz0W06/rTZCNlE8
	 rN9LYraNcetyZ22Y3BH/p71/BA1VL9tTksW3r1JchvlgGJAwItOyR5fSl2wVXPZVXJMFX
	 x4o1vfluDxCEzp7Pe0aQvezipFNe5VBQ1SzYz57aHJ0czSrc7D2C5d3AMLuvE4LCJ5A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796146391;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version;
	bh=YfDl0USvTEn8qtKtUPJxt6k2S7qK0189k/6iYqGjMro=;
	b=1MJ1XQOLoNl7O1cP2fOuwrC6UpzeN/5L3fZPmza10xLolBWPlMm3+Ijn4B47r7PwVmvA
	 +69OOClan7tIwdYK5C/HxEGtWTts3AcflOx4XN/meAioLPGp6lTHe6j35oVoVRruVG2CZ
	 7vL6dm8XdP0N0XXYXUv4fVe4R7/33gxtSNn3FvVzI6fT0UlK+Lgsx2UqXcpu9lRBtWdwA
	 P32gc71r/o9R8koefF3uff5xNv33+VKstlRn95q2rijairoL1HkvJ859ASKGYOVmvnask
	 fHhT8rP2isv8I3HEiOb5vNjhmTQvytypmy8vuhO6eGnsYKGDJRcWH2i3Ccmylo73oZg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=Hc5RqoEI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.145.42
Received: from mx0a-00082601.pphosted.com (mx0a-00082601.pphosted.com [67.231.145.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 779A2606A322
	for <bpf@vger.kernel.org>; Tue,  1 Dec 2026 17:33:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 779A2606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=Hc5RqoEI
Received: from pps.filterd (m0109333.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1GYfl34026654
	for <bpf@vger.kernel.org>; Tue, 1 Dec 2026 09:33:10 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pps82601-s2048-2026-q3; bh=YfDl0USvTEn
	8qtKtUPJxt6k2S7qK0189k/6iYqGjMro=; b=Hc5RqoEIQAwFyIT+eF9/ZpNHKn7
	ETzYFZA2Rdx5WppG3HZCtj65c2H+k3f27h1HpV6R3jwEfsc2Ucbcyg82Q0gZxzzz
	k07ald8e20YthuOlSQ/z+UEKn1u5vrFP/QOS3wy6EUIh1gfXGREEVbp4CVy1RDPF
	YieCTR7DlTvQc4fAp2YZy6Kgg1CYpMSgrmsmfW2XlxAmOs/j0FUZ6hTowYZ/KLQe
	c/fHDSlV2CJQbEPGNusdmafHVCfi8xQwFsHTsNTtR8M3oyw+ea310oWaFyexk5nX
	t9CU0wt+jv7T3vEi67zFRPpjZJs+i9yPoz/aTK2aNNvYiFPH1ywNKOEs5Dw==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4ja1vkrf3a-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <bpf@vger.kernel.org>; Tue, 01 Dec 2026 09:33:09 -0800 (PST)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8a08903566dso8608454b3a.0
        for <bpf@vger.kernel.org>; Tue, 01 Dec 2026 09:33:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796146389; cv=none;
        d=google.com; s=arc-20260327;
        b=eRySFs7nmVHePy47qaNgcRGmgZMyZUL7dPymCQnVtVWZW6RQJwuPPdeiG8jc18bYk0
         uJqMZR4ZNwHNZ4y/XkN6xixnXaC0GZqEEIWmSFJG84NWr9FDhhR1+ur+ktUYEs70fKpV
         /PMI8C+nPKB2ps8QQY40h49X+FFLY+adPghOei+YGFsQq9BqufeMRrex47OGAp4lKMDj
         pMmqWdK1f5k1WL3jEK5qxyxU4492l30A80vF9RAlkxHE/nQ8NjiYijqTuqrTdDmgZ/Mq
         UEPA7sZUUzm3wrmiY0WTNYfS8nwB+wRbAg7PSJIUgDUw8Oo2Gij2l2M5avB2ut+yJCh5
         vaBw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version;
        bh=YfDl0USvTEn8qtKtUPJxt6k2S7qK0189k/6iYqGjMro=;
        fh=g8akxun23pXUrlPA8FXkde1KCEuNnRzynZZlQM2zGH0=;
        b=nEqqosKmrLrIqfv/Wjn1q0H6P3HNadBNwsd9VG/656JCjpw4h91Q1hba3XS8REZXvh
         bHcF6cvQzUgF4Wq7Ew8Fyh2wT4b9QJBbry/mcAwufs3TBqCsPf1SyUG/MJwM4in/f/Lv
         +y4ezSXvmxfpphw2pufvUheOvrt95HD2KLNWZkPmmBwkAvAXusY5iv72jqLw6w3kJmfQ
         vnAtPmKmfQcRGEzjb2cXc/yhn8f1CuA4GK2dqhuxqgOODQ9q7x65iGHrT8G5rYvb8+TF
         LO9HOx4i5MW/utSiZBtRhbJLohFoDIL2Slox7x20zGa/xXBsy9i++BsyV/CwuvqVbk3p
         862w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796146389; x=1796751189;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=YfDl0USvTEn8qtKtUPJxt6k2S7qK0189k/6iYqGjMro=;
        b=ES9o+jnP+I3wtEj6f0McUjW0ezXiueWCXCi+5oRN/TMb1tvPtINSuLExYPMw9Y/BX8
         3AGaECablNO9eQoXwI1ZkOtYPpBKdko+a27LmzRl1V6KOxhlQkgrJRjzQ8D2FBLfNrz5
         r1l7pD1YebwUn5guQJYm+2Mzrq/5+tdU0kG8QL3BoQpqGmjBnjnrdn6Ml04eCzLZDU5T
         zj013BBp16lIcn0g4WFAmKd8oRCAMUMzHTfD8IrQ1SARnOI0Xg4aXW21uLBMHQcRGYOl
         V0MfDj7Nd+yIdSsvvZv1GsZuVXTWsE3CtEebToJpUnk53ky4nAMeL4rDWp0JgD11Fym/
         iTnQ==
X-Forwarded-Encrypted: i=1; AL+hErGyBI4aqNVA78qHgqHE+vXgZBBD8t3XYF8xDAxoRkAAPA4tuxUT71ugtkmw/TLO53zJuU4=@vger.kernel.org
X-Gm-Message-State: APuU4Z9zr+SXxObTLbbzAQceyecG9eAAacvAaTpy2latl3Rbje2aB6UF
	rVOxZPzd3kqw6reSb9fATsdxGUtEtL+XWZlw5hq+rPWKIZgIRWmZmmgL3noxM85Ja7il4xUu6S9
	+WEg2Z5gsD6pnqp7WgrkQjOm5BhBqrMFnr3xT4epe/GCtDD89XcHDR/M6yb6/PVBcx5YOtlxMSC
	4ySvw+Ih1KQ2D9LpWtin+7cR0sgs4=
X-Gm-Gg: AZFdTZcXmYJgl7uS9pmsk7/3lgTnvDS1wJK7S3gmnXoXl03V/LWqQDA1q9aovPkT68G
	dvAquRpdsLzVH6wTuLqYUTPuvq+5SwXb76TWoYx0MVts90J0t4eoyzMQk3p/YOqZ9fv7k6DJoYt
	uX2mZMFn+2/SfrWrEoBevUEZRMw+4Kl2RQpMMV4SMoj8pnJI+v1fSsrx1gCIF08U9k++lZOSM3Y
	vDC0K6R87CISWtL0XvDGBAKTFDF1vHE
X-Received: by 2002:a05:6a00:3c92:b0:8a0:44b3:1063 with SMTP id d2e1a72fcca58-8c87c57b67dmr25887533b3a.12.1796146388971;
        Tue, 01 Dec 2026 09:33:08 -0800 (PST)
X-Received: by 2002:a05:6a00:3c92:b0:8a0:44b3:1063 with SMTP id
 d2e1a72fcca58-8c87c57b67dmr25887502b3a.12.1796146388466; Tue, 01 Dec 2026
 09:33:08 -0800 (PST)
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
 <87cxrriqcl.fsf@all.your.base.are.belong.to.us>
In-Reply-To: <87cxrriqcl.fsf@all.your.base.are.belong.to.us>
From: Todd Bert Freed <toddfreed@meta.com>
Date: Tue, 1 Dec 2026 09:32:57 -0800
X-Gm-Features: Aa3M54rBP9hqCqQsHgjWwXkusk_Z7mbHHNEFCyADr_EXF3VOXDGT9U5HDvfiQMg
Message-ID: <CADh2yMw_kqHtu_WFWFjT8LZr8_cNa2vC_qHGtbNMyYQfnAfS9A@mail.gmail.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2OSBTYWx0ZWRfX2tf/L/uH2xOg
 9Ov6haGECD1pRioAETmGyw598S1pcwwCfUTXJTA1DDpLhBqqyeAHUvvIYqF2K6XwuXSNLumjIcm
 mS4b3Bsk+QB6gtwmglV2364Tik9jQhs=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2OSBTYWx0ZWRfX86IdexqVkynL
 7jnIRZue7f0bpZchyxpXKtRtBOJjzPr8YMy0zJz5CGphBqXqTIQQgZNG0JKlFdefBADhgbEcHjf
 R5MopCCQ7UaB+MgHkWnMEup5miCPq2HBXa2LCujmjpYax0eGFNVeCrMv/erOrMEHVJ25T6C5cjk
 tunkju5GtNrBO3wjnmTH2jIkhAkOHzIb8/eEFJhj5GJx7hGkZuxrhlT0spI+jXQxXnY2NUpHrxd
 vZfYK9rl9Bu85Fr9Y0h+HIB7l4UnWQcrU1Rxn8ra3NOL4Eg/VK6R0D/p25K2wFLZq/wGvbdTkE/
 kChyGV8rRHB19RAra8rykUZm6CCpr77peNFY/BdzFNmHm5gPliE93vSXXU3zgMkXPutZb4nfFOs
 Wdk1aPFuqGF1eUwx8OgyK3eUvMkmra/a+dqMSEf89C4lCgKHn3id1o6cIMXoII/xOpXzNES/yW/
 5+MXVRCbraJphiMa5bQ==
X-Proofpoint-GUID: su8bO9irHUvnNyJHQvmkSDSwspRxnX22
X-Authority-Analysis: v=2.4 cv=N8O8hG9B c=1 sm=1 tr=0 ts=6b0f04d5 cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=tpM8CJlwf7uhpglF1g9U:22
 a=vlGnPyIAbr8upAzxxF0A:9 a=QEXdDO2ut3YA:10 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-ORIG-GUID: su8bO9irHUvnNyJHQvmkSDSwspRxnX22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01

> > The kernel doesn't enforce key rotation for socket-less Rx the way it
> > does for socket associations. A tc filter which matches a SPI of one
> > generation will also match that SPI if subsequently re-used in another
> > generation. It is up to userspace to deal with this eventuality by
> > removing such rules in time. Userspace may subscribe to rotation
> > notifications for this purpose.
>
> Could you talk about the rationale here? rx-spi-alloc returns the key
> rotations, why not make the generation part of the flower match?

Thanks for taking a look. The reason for doing it this way, is to enable
hardware offload. The device can check the psp spi, psp version
(packet fields), and psp device (it won't be seeing the packet otherwise).

The rotations counter is stored on the psp device object (psd->stats).
The device would not be able to perform a check against that.

-Todd
