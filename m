Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.145.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796240112;
	b=Z/h5R9JsIZQJgcpzZU0wbjI6po+QEKLmp4WQYo3dy8qJB6VC59dauTW5ewXFIMq00p7U
	 6tqVj8/ZMh+XbrA9HSm1nmnl4W5p410EW/t8nhhDqomaKCDuZhy11uu9miItA+6D9UTCa
	 mbFhoW3Ba0OrmtWC7NinWNQj7h1DZSGXAKN3lnQBqiyK+lN795Hd83cwrTJsSw/82xAhG
	 WGwsqCGaroPr/DNvz8Z77EtSEEybvl3mBo4F7UKeTRSRTiiYFm4jRk9TssBL66QoWlvmV
	 Aq02Copzh2BI2Ue/o5MQ9CIRg6SNcHlUx49cRY9aYLLpHeXnbUwXlD8tI7qZBo+TfuA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796240112;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version;
	bh=Iz/LSf0foF/yjl+blJAMIblNHKp3AqfiAWNlZizwm7I=;
	b=joQwi8RFYWV5zO3f7fMg9Z0EhuqUD7M2LbhnV40vaiPBA60LxM3mNj9PSRcVdd0w7kff
	 Ft4dkMKFWodcLsYXqFEMp+VqQWRxe26WIfFma+NiOhj6vrhpcQqO6HXXHtsUS2ungS2a/
	 rJOm84rFK9d2yc4sNwxQNUMy5zKE/XR9M6Z8AThuTsQ0fpckJ24vur8fyAzQbSk4vRJcZ
	 m0iFxGICKQI/OZKMca55hUyXl2516oUCCDZrqLzU1waBd2hJRzWfkmeMRhSA2lqwnT6Hq
	 G8/WSyyhgtD4kclmGc2KrPHtD8vOfZFGyfoSJOT2mo6zuMeqFRPxmvGr+ZVz+bJZU3w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=VoiJ4DgV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.145.42
Received: from mx0a-00082601.pphosted.com (mx0a-00082601.pphosted.com [67.231.145.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BE2A606A32D
	for <bpf@vger.kernel.org>; Wed,  2 Dec 2026 19:35:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2BE2A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=VoiJ4DgV
Received: from pps.filterd (m0528008.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2ItcK82294744
	for <bpf@vger.kernel.org>; Wed, 2 Dec 2026 11:35:11 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pps82601-s2048-2026-q3; bh=Iz/LSf0foF/
	yjl+blJAMIblNHKp3AqfiAWNlZizwm7I=; b=VoiJ4DgVV4C8D8F5pCLWS21FOtB
	e3XuQ/6ikYeiYtZ31zqnCKYOjmkjZokM/QCvy7pWWS6wgTnpl3DC+TM9BOGVZpV3
	L08fPSpReW+ky3trbMVI0pbOzY5P/8zHneBEe09uyNUUFcuhU5tgN1PliEJShkwk
	gVU7WnvkCKmrjxuGfkfzzUxgMlSzX1euqxZ4WYoAy+pohIS3oIwNSXZY9m0bnlUv
	ZbHUa0adVBe3jFLdzS9be8qMzjkvqqBujLapLekI0s/cDPv5zbyV6ntkhcSDEG+9
	zkkAHnUqNzXEflG8bycpKtgzYrXCEzZqbDVckYeS2RhrIbuQPkR1ZAoXOHA==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4ja52fyydj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <bpf@vger.kernel.org>; Wed, 02 Dec 2026 11:35:11 -0800 (PST)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b421417c3cso11697132a91.0
        for <bpf@vger.kernel.org>; Wed, 02 Dec 2026 11:35:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796240111; cv=none;
        d=google.com; s=arc-20260327;
        b=VOt/vsQlVmdEDEKT0MVYBEdHqk/Qd2wxqn6efIt3b64nYUuM4u/GkIbZIJryVRlx9L
         XA/7XSp9PiK+PSjbwGrvT4vXprzr6tbjQMQIMftZiDujfiL+DdxLUBvN4cHVpd8IEVTJ
         ypZyvcpUunJczK6ULFrrEYf9MJnO6ZlgN7bnqpyBw0ePBAYSpMLsFqpYt5A1ZeEp99KW
         3t88fv0wAJkUZIEZKM2jM36E7QKC1JIzejsDlgIuWMGULLXiLO4+cWPn98gzwXAd7s24
         8rWZ6IjhWVGtDLGcA9lXT9iwHpaILNynKf80A5WVS62a+z/k33fWql/u/Jb4Lo+Ldt4H
         MYEg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version;
        bh=Iz/LSf0foF/yjl+blJAMIblNHKp3AqfiAWNlZizwm7I=;
        fh=rJpQKlg5ACW+O2xQLOOXkG/YlrI9OxIEoKY943fLohk=;
        b=PKeRHIgfORfjLiS0B3Gybzed/QHQg0BucfjD/YL7jAJSdCarZAgRp5cfBCKrLDfuIk
         ps7dLV3YCfhWrxEvYKiENKbStzyy+Qhvubhxnwq4+rs98QB1/7QkOjlYBp1LQTn6rUNl
         cSRWC4tHEy67h5iE4d5qbLYeHJ2pKXzUcRZ5zrVctzlexQ+FdUrfjO0S6up3RgV+hAWv
         xlNrK0Oyp6vHr9qw4WF7HUvEjxPGaiTCAf/+qpSxwbXiZFa1jQWzWsomRTgpLyloQE/4
         rJTUp/yVCihjlb30Wy9QdUKrvCT3ZP0nG+7wZv5VRB3fUHpgqOtNqapvgbvgiKAH1tX0
         yQfA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796240111; x=1796844911;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Iz/LSf0foF/yjl+blJAMIblNHKp3AqfiAWNlZizwm7I=;
        b=Nhsjme650RnXdHgJiyE+SenJqPluhDFwtjU5Zy95lTf3NQH4NmSgVjNAdDnX8EALBB
         O1zuVqKNySI9dnvMhhKe/jGuF/Yad3cEkCIwqjo3eUOd7WGPHpWTTIL5orxLVlD7EWQH
         l/sQ/tjCj25lO7Funo1XnG+aKKCaKt7/e1e+PbWpeJhUvCYWt0Tpj7sJPjnII6CZyMbc
         hIv1kCJWO5080XK6MPMiuAo58VbcfqF1F2U1Bazq8bJeKj2zDqdajIDXXzG/CHmUepGt
         qsVM2jhNlzo7JKaifmicWXJHTEpnmSkpxjX9QwCZFHXf5fK7hBv5RU/H1gl4YPO+LJQC
         ZmCw==
X-Forwarded-Encrypted: i=1; AL+hErEuCIE2pcb1ILHIfZOE7AoSeiZwYVZxZtTbOF6eNi+xRxZXmMij+eczUyaUXbb8lMn3BQU=@vger.kernel.org
X-Gm-Message-State: APuU4Z+9T7TXSQPciKBQweCoBBZ85Ie1a0v8e6yGXCOgO685BiXn/6mC
	hFqOFI3e/i1CptU8P4u6SeFxuGiMqi1NG+ehNie8cJie4vEYV79XYHqJqXzPrQ7+PZeti/pckp+
	X75lyclnN5+KaHksg/ulpyLI1Cqx5YR6jUk4vaSjPDAbGbm3u4lptYnqYzZn1quYrSmaPBLpOMU
	Uwr4zaNHLQ1wGzqg7BbpEvmzJ54bc=
X-Gm-Gg: AZFdTZfFN0NDd28ChZGQ+wXzmJzq2YqdMZXQe+QOfnK2jGKG/5QA9fYno2/081FjtvC
	iEBWW+TZhUp649nCEsxMCvO9Z7I/1eYhu1PBqgfdx4dy1rkJ1NG77L8In2xzmoKu9WVSg3YWZKQ
	YHYpE6kkUK7948CkEoeLiAYV4iTlYng3Slg6L6BUkAhnaBvvPVZFdgt2S0RkeIcf5+hYtJdip9b
	kBwcmu3AwapOrjBjA==
X-Received: by 2002:a17:90b:58ef:b0:3b5:532a:eef0 with SMTP id 98e67ed59e1d1-3b5532aefe8mr16463532a91.59.1796240110551;
        Wed, 02 Dec 2026 11:35:10 -0800 (PST)
X-Received: by 2002:a17:90b:58ef:b0:3b5:532a:eef0 with SMTP id
 98e67ed59e1d1-3b5532aefe8mr16463469a91.59.1796240109851; Wed, 02 Dec 2026
 11:35:09 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261124221758.3230929-1-toddfreed@meta.com> <290defad-73c4-48e7-992f-2f34e9520bd9@kernel.org>
In-Reply-To: <290defad-73c4-48e7-992f-2f34e9520bd9@kernel.org>
From: Todd Bert Freed <toddfreed@meta.com>
Date: Wed, 2 Dec 2026 11:34:58 -0800
X-Gm-Features: Aa3M54rd0AhZmIWpxdcIU-fmniBzoAc4OMCUjovqE5NinORmQzO6sxx8n4qEIwU
Message-ID: <CADh2yMwjRdyiJ=EWVa8ayq7bWi2Kij0qVM607S8ur9D9a6TVZA@mail.gmail.com>
Subject: Re: [PATCH net-next v3 00/12] psp: introduce socket-less associations
To: Matthieu Baerts <matttbe@kernel.org>
Cc: Alexandre Cassen <acassen@corp.free.fr>, netdev@vger.kernel.org,
        "David S. Miller" <davem@davemloft.net>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        =?UTF-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>,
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
        Randy Dunlap <rdunlap@infradead.org>, David Ahern <dsahern@kernel.org>,
        =?UTF-8?Q?Jonas_K=C3=B6ppeler?= <j.koeppeler@tu-berlin.de>,
        Hangbin Liu <hangbin.liu@linux.dev>
Content-Type: text/plain; charset="UTF-8"
X-Proofpoint-GUID: lcXprmMGFoc-1Bvueh-zv23m-JlFKm9V
X-Authority-Analysis: v=2.4 cv=CIq/zhrD c=1 sm=1 tr=0 ts=6b1072ef cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=_1IyUuN4QrATX339ibzo:22
 a=VwQbUJbxAAAA:8 a=p1wUJ0lWaTvTWQNEsT8A:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA3NyBTYWx0ZWRfXwatM6a4OkfbT
 aFywKK84q+ugchqTvGesV2BZvV22K+vBQjKna1qg0ZiEQY1RT6phL3lI3bEJTGVxlitlcUwrOfP
 JrG8EjYsn3XZd4b/AMtG4QlI/MXPiz0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA3NyBTYWx0ZWRfX+mBoGuIJuJM7
 koDvbl/Zns0FATwWTNKOkZwtn4pXTyEtE1Qgc+nEaCR4+aPHis28MMPTFbCFcYoPGGXB420r5KY
 54i7sYp/pn5V2L5hzxRxkpG4/dlNcE6s2/j98w0iQVEEq6yjPaB4fV30UvkzKnjWrZnzSjAIF8l
 lq099TdNlZk78mJVlSezlZwfRI/2ZfnzPUl25c106RmgYN0x+RaI23c4z0ZAVlahY++uRR+cJ1V
 1M+Ug7KS/4W0PKhC3npjnUO/Uu/n37pcTHDAEWfxPc779zOTBLrxT48WcILf0/FcESGA7T9r+Zu
 SeLCftGfNwgEv7LYYXCciXYV6UbOxzLDpLBKorDGcIbCYnGHh+7rKEDtdH7qyOFycO+T60iFh5a
 kFA+yB6V9WHQJ+OPChJO2HaPXnzbW6caW7GeQ+Ue7H82K1+AYairTY0mHpt66tArNGvb1P9ZHVT
 Ib3U1bdcQzt47qaJUPw==
X-Proofpoint-ORIG-GUID: lcXprmMGFoc-1Bvueh-zv23m-JlFKm9V
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_05,2026-12-02_07,2025-10-01_01

> FYI, this series is conflicting with the one from Alexandre:
>
> https://lore.kernel.org/netdev/20261122213200.3207385-1-acassen@corp.free.fr/
>
> Especially in include/uapi/linux/pkt_cls.h.
>
> It would be good if you could sync to avoid such conflicts: for the
> moment, the CI cannot validate both series at the same time. The same
> conflict is visible in the IPRoute2 patches.

Thanks for the heads-up. I've applied both, and the two series are
compatible, and can be applied in either order. All of the conflicts
are additive.

Is there some kind of change I can make, that allows both to be
exercised in CI? I don't think so, but please let me know if so.

> Before sending a new version, please ping me to know what to put in
> place there.

Will do. There will be a v4 of this series in the next couple of days.

-Todd
