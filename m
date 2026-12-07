Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.153.30
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796681147;
	b=bap+tuIEJbWMenmyuAhhCAlef8QwR7QOpP99PMPvFrWhnQQd8gt0V7wxxMp1h1at5gm8
	 I6foAVgqFW1s1NxBIoj8hBQzLjNEgM1ugG/GI1oqPltX0fFiO9BPVjl7mcHKHAqBhuuo5
	 C3Ndna1Lht+De/otrt9vXBpkXRIn3CjpxhgJlD/IEFKMzGpLnhDoYnE+7w8rexdLIXvB3
	 v8lCtbDL9wc3vpyIn/903XeMEKZY82ECbYZuFkFCJ/wGF1+DU2TPhuhiaahhe/jyCHTCI
	 0fQ0IYidRp+DkpTOJ/EZfl5oN5vJSHG9Og8TAG6nSpI1fc4mDAGO/rUBC4MKC7R8XcQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796681147;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version;
	bh=5L9CVMNWhkcW6cyiA05vGa0OZEP6AxKmgKyflZ9Rd/o=;
	b=bjoQB3D/sFcFVMvI49E48BPZ92fBLa1OjXfUEtjSPcQKETAgdM6QTPgcUohhZZ0nktib
	 n93lZBnLm5lYdfjXRf/xipJYDPjhldDpYdqwEyMr8DtWAFF4LWgoydTTIi5Amtyqn86FH
	 3MpIpsHnLy8nq57CMqUn5U1U9RPvvqUDVU7PNxncXh2UkzCV1ztntk+oXAiWIUIG56tNJ
	 b6v374KioABP3lZCfoRi8Rs9JKX0Sos4BDGlpCW04GCpfZv6GjOsbKWUF3PJf2SL2BiPp
	 bjdw1XG0k3a9H3tHD+exCrovy6ti0tkGyBTweLvxuygxjAHhQ/6tzu5kNtEUa+mBDKg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=ebCOLfhH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.153.30
Received: from mx0b-00082601.pphosted.com (mx0b-00082601.pphosted.com [67.231.153.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F4164606A68A
	for <bpf@vger.kernel.org>; Mon,  7 Dec 2026 22:05:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F4164606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=ebCOLfhH
Received: from pps.filterd (m0109332.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7JWMge817264
	for <bpf@vger.kernel.org>; Mon, 7 Dec 2026 14:05:46 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pps82601-s2048-2026-q3; bh=5L9CVMNWhkc
	W6cyiA05vGa0OZEP6AxKmgKyflZ9Rd/o=; b=ebCOLfhHCm87IV1THy3eXIlTzzB
	kYFcgafNhp0QI3kLt7fbQt59vHf5X37e8K73b8i6DMgey31KGedO/KsqP9LAqxh1
	FMBNfxEg+1/rLHA+iA7xxu+/pOtYAay6koVwccIK5GYPqzrRKiO/iBHa3qputY10
	eVA+XO/GX7Nfcc4WfHAhuppcO3TVne1RI1K8amHCbNlc3dfdl+6yci5yYFpV3s+J
	m3sMApFf9cSDIg62JB3K2tGKtjvvN9WcLgwP9j1xBqecFMSoFCt+RR/BfqUGSBWf
	kHqiD81bDW5ZP4ux5X6y7kxxIYR7GUabIppT6/1CagTEBlplYXAB+ZU1R6A==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4je00vb76v-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <bpf@vger.kernel.org>; Mon, 07 Dec 2026 14:05:45 -0800 (PST)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8e0f756c8d0so218456b3a.0
        for <bpf@vger.kernel.org>; Mon, 07 Dec 2026 14:05:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796681145; cv=none;
        d=google.com; s=arc-20260327;
        b=goMoFXe7WhnMVIWchySz8xBv9L2uIFuP4QoyM6HZrkPU9Y1L7xk4CzvKS4jRTwHUfy
         CEElu323tG6zrxdDRzPkLGlNKsAGXgv2JcudnZUrgoyFOc4cTGsFjFOiOzQq0IAQDpW9
         +jwgBh4jtrFven4UzkPhoxgY4tqe3DrptgueoAzpcDlJQhhmY4yfsLfmxO4rr+6vBJ6j
         OcmNYR7HCeMIgvwTvp4x/nPpP/vgZHMf2ip3D/G0vD5RMGIIQrn7zy+JqkZXAm7/pD4y
         tXFHNnehbxSzvbiKK//jXF7f5AJ7c76Ys0dPHpcoPFE1tX/dWJD7gp8pWGmkLXTHHEtd
         gkpA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version;
        bh=5L9CVMNWhkcW6cyiA05vGa0OZEP6AxKmgKyflZ9Rd/o=;
        fh=YoVLQLaLiKHHkhZuO4Fm/Dlpvu4u4HroXlxy9or06pY=;
        b=O072KAuK42E9JTTsfzNraCFV2kvcQhheFKMcEy6KzMJC+c79giZTO/qycPVHZzHvs9
         emo0cofxwzVQeDcHFTozQ/YxogVlbwl4olc0w/oPcfE8uaPd5i/xA22jL9xEhpxqBIEz
         vIOCEn9gJrAB0S2m82IMAkbjWqXAHFAd7RxcZEfIj9QtDZn/ZxE4+YxueJYg/x6jIvPF
         W4xBDFMl6cEF3U37Hy9dU37VEDF332WBqMygFHeslxF1r14Kq78tFA832bzfdlBLF87C
         oFyiuRj5oimE4eC1DvZAPsurL4NcGfx+iwtfAkDoJ/DaZT6GRIvRu1lCJ6D+MVghMMgc
         XehA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796681145; x=1797285945;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=5L9CVMNWhkcW6cyiA05vGa0OZEP6AxKmgKyflZ9Rd/o=;
        b=vXJLzxnz2tdAT3Iq0a4dqPJxkwQYaTZlmgisraueMOhr1/ilcaucPRwFxPeugst/UG
         WAwj8jqhb1SQxAsVkUoEA0EM4+m7GyqQY9eE4OYbctkFpFbK4AVrFwKgM6GSfdH9Ta+m
         w8tSTv/7xReNcDfHuE6HsY+Wv1/FsC+MYlQpivTGRkQd3RpgXQDMYutGDpd4NSqQJS1h
         RernPYgU9EZT2jY1B0cS13tUXbmZYR1V4XKffm2Iyg6419BwK5VfqTedDUm3cdRmtfV2
         DtYA74IUVIqlkSuvgDQKLfdZwYKo9Oj2SKUrivMIZ0lOFNuSHicgQZyTPxPF5w78tBWM
         oIcw==
X-Forwarded-Encrypted: i=1; AL+hErH2dq4NTodRT26Q5u/8Y7qkchOeQ/X3E3fVXjXA7QYuDc352t1dbZD4wP4mhiUgMIBmQqo=@vger.kernel.org
X-Gm-Message-State: APuU4Z/0RjOekC6LR/Vel5gXHEFTaWeCLXb235dsZhjC2g4evFFV/DZq
	SNox65Ka6HVwh3DkD1M5/SFlAkXmidfIlJoOcIU2ivhvuXG4j18GQhtn7UQC2noucORW+XySx/o
	fTjeMjpI6sUSvGM/9cBM0lFodoeGZs8QbPmV8Y24qWVB2dueK4VI+xNDXDpuoJ/getQlq0RU7vA
	cesu/qN3veKxvUDNSdnRq2354dBBY=
X-Gm-Gg: AZFdTZdLW9LFc6RKuSzl+d4pqSQEiDaWNBVE3fTcyIzdHByhGDyZFwCYtcdaonzzG1d
	Le6Ze+T4yvXJwKXXA+I6yxYZgFSN7wY4rOK0dLIRJNkDE2o4DDqnmW3UTT6GZV9X9I5/AuUKfRE
	ZI+qa9EN48mRu8t+l7OHFkPkTo+FJ0Oclyz9CDXLa50ozq0LLVWQGde0bX762rR+eVmql5Z11DN
	3PsUOXm81bvTHm8jN2WLm23PeQaIgsHG0wWrubjcmBL6i020TA=
X-Received: by 2002:a05:6a00:4008:b0:8e3:d69:e297 with SMTP id d2e1a72fcca58-8e39c2839a8mr458905b3a.21.1796681144629;
        Mon, 07 Dec 2026 14:05:44 -0800 (PST)
X-Received: by 2002:a05:6a00:4008:b0:8e3:d69:e297 with SMTP id
 d2e1a72fcca58-8e39c2839a8mr458858b3a.21.1796681144172; Mon, 07 Dec 2026
 14:05:44 -0800 (PST)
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
 <875wxjipfb.fsf@all.your.base.are.belong.to.us> <CADh2yMw+9qsgjmhsZNdpHTgtGW6VVhVc6rWo-APtjrCoQXL2LA@mail.gmail.com>
In-Reply-To: <CADh2yMw+9qsgjmhsZNdpHTgtGW6VVhVc6rWo-APtjrCoQXL2LA@mail.gmail.com>
From: Todd Bert Freed <toddfreed@meta.com>
Date: Mon, 7 Dec 2026 14:05:32 -0800
X-Gm-Features: Aa3M54qjNSBjwYrDrToexW7uTg1Ql2cdfpmk-p3gxFdK-tkj5iECmeOMTxb7P78
Message-ID: <CADh2yMw6tQq2F8etkCkA=N7zk-mq3tNf3=U1=unpKMtrC9WmXw@mail.gmail.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA3NyBTYWx0ZWRfXzKtBCp6nx8cp
 u4oSyVQTo3qqbRNKptUfqvgfvjho2NGqHcJt1QJxSnCBDHCDnbbfwvCQXAsHLD6lAwVPAek2MIC
 8lasmIWwUnADyb+lOTBb2d2+2kbBK4j+ulrmTik8y4JBQqVxGWna3raP+aAQe52+u3aynM8DmD8
 rbswxWH2A/d/SLg9VbN8R9kWpJBHvPZPWx91DVOWiZZMhXgvnb0s5EqiS/J2iMG2tTtOB+b9Nz5
 h1sm1YBh4EdjF58ermYVUVcGAJeLkNEfp8uAPxQ68FsZPPAjA5TMyFA/38Fu3QyrIiGs2GyIQlP
 MAOBCA03mcKUhhq90TyyOxWioZwlm58VGqjNIRTnZFhVdh+YP3GR5z5yYLRT0XfI+uTTwr/TcA/
 GGZhQJDyN0rD05sDOHn8cAkpo9qehI11fRn96bd/bJlMbKxZme0hKHcbNZ+Du8uYWUXJFjJm1cG
 iP2siMp3bTNaiGcunug==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA3NyBTYWx0ZWRfX9Bba7PHIm4d2
 y9hXu3YuwD3xaQ2JYvJNl/kztR+txCttwnIYSj0Y8/CtsSS2i/+1kJ8WB4wc8tTYBWyCxNXoH3A
 /L0AFlz0OhuW095CyVpQM/6ISdmuqmQ=
X-Authority-Analysis: v=2.4 cv=ILuXmQvG c=1 sm=1 tr=0 ts=6b172db9 cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=xtH7KyWI9dI7BmFOsl-x:22
 a=Yz_4nxPbKrU9WxbhdRwA:9 a=QEXdDO2ut3YA:10 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-GUID: np_WZwAOkQ9xmBlQAKtv-D8OT3ltnAFH
X-Proofpoint-ORIG-GUID: np_WZwAOkQ9xmBlQAKtv-D8OT3ltnAFH
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01

> I suppose we could add another bit, psp_decrypted, so that kTLS
> does not need to look at the dst on these paths. What do you
> think?

I decided to go ahead with this. In addition to keeping the psp metadata-dst
check out of the ktls path, it also simplifies the "once marked decrypted, make
sure the packet goes via tx on the psp device's netdev" checks.

The bit is skb->psp_md

-Todd
