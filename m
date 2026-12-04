Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.145.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796427959;
	b=K+7dJxXfknxT417GI9a71NzViefTkOJcRTKKiyX4R3YdLOqQBkEDYKT64cAwGCAKqcnG
	 7YhMGH6i59lWRRNmviaeDG32naayO/l2FapYkvjJ6M/Aj/UaSQ/adQEeV0BrfBSPjgYc3
	 AY4OTHtCG47kAaT2ta1oDcETE/oimaOA+ovmHvb6TNYMFSgV6yY9B4xEzf5oqAj9n4+BW
	 hHEGWk3bbs3996Dm8TK6dMBrwraUYN2skwLBQMNrpNW6kmCpBEXXo8sy/iVVE3mfi7P/g
	 KJFhyaUkdcqZH1eeEsQqGU69jN/q4XROneuFERMDc7Ph237f4hYS6aB0zd2T9vQh8EQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796427959;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version;
	bh=AUXe1Kkief63E/7rbRRgZwjRRRy6HX841xDkEmL5XZE=;
	b=DOzOUEzh7Bf7TVA0mxKKYYQ0iDawaO5Sh2rATyHuw3UualWNiSKRdQNwfm5nDadVQFl+
	 shznT7j8zJYItYdwtwUDYcRd85RrDYTtCReCd8SOLWoWJRU8oEDzrwqTWYn25adgddLeQ
	 gl8GuQAhEwvIsT6EcjAxmzjT5kjwgCcPqJrXgj39fpsW0MPqon5wuGcCQhL+h9h4YNO02
	 SgMyLlt82XPez8blL0NAyspIO74r81gbOoHOUVyWjtlCS16qXxqbYR3cmFWxhGscizXLu
	 aiNUiNOChZ/nZomkCdYc2ExGByT6fAtVHGh3jnKmgWKIIcDacUvyyF2FOl/67kT34RA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=HAKYsxLm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.145.42
Received: from mx0a-00082601.pphosted.com (mx0a-00082601.pphosted.com [67.231.145.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F9B8606A322
	for <bpf@vger.kernel.org>; Fri,  4 Dec 2026 23:45:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F9B8606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=HAKYsxLm
Received: from pps.filterd (m0528008.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4NApG7465254
	for <bpf@vger.kernel.org>; Fri, 4 Dec 2026 15:45:58 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pps82601-s2048-2026-q3; bh=AUXe1Kkief6
	3E/7rbRRgZwjRRRy6HX841xDkEmL5XZE=; b=HAKYsxLmOJM79jNzRy4Wwb1Wwyf
	XVCVFh+ntKq9dqbNKtrZEEZqv3YWo2uA1dhPt5UchFWXxYnmmxnAvRHnlE8ugitC
	9FQY1llVjSLqN1n9Yd7ezWQhkTc+f+z8bgVfeSKxa68NlaTHBqQ/qi5eF/6d9zvw
	Swd+IkuktCSQBoNlKA5rDYDChFvj/PYjTW4g4G0JSGviDrBYd4FeG4bXtjmScAjQ
	NDC9mRb99DmAuzJoAe88whiCNHTUfFUEVlNJTFur2nPAwaeKWQyIglXafRWC9UQd
	Z7lVo59Drl/8S8F2uYz5jYUkg9m6EmUzScICCMb0PI2VQJuHgvvnRpkNTaw==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jc3tq9n5d-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <bpf@vger.kernel.org>; Fri, 04 Dec 2026 15:45:58 -0800 (PST)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b421417c3cso1257875a91.0
        for <bpf@vger.kernel.org>; Fri, 04 Dec 2026 15:45:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796427958; cv=none;
        d=google.com; s=arc-20260327;
        b=dPA1qmqgdWroLs5aUWoDyNZnSkXIUT+qBt83faFGTwgbWUkFICzFc2vtu1LSsd550z
         81PJUSe2qVb6kBCJ2JteMNOjNa+5cBqZQv6kG7cyatKtVvEbEm3DYLO7qJUrVXY6nRtd
         0XCcf+vGOx6aJfY1DSYgpVeXZA7crLYSGklK0wW4rd3wIiV9t4c8e2KqnTASljBvDK9n
         GcwH58ZiFZ0T5hGMgtlBopXPIBFb+A5tmRAlJlKcgIHmFHzju/wGG38BGPNimLuJA5eF
         3Jv17qGYUdbzyrXFdkclqDWWJfNq4cRlu8jKfSDcQcqP6ygZNSr9cVPMQjd7RigA+cVc
         gbRA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version;
        bh=AUXe1Kkief63E/7rbRRgZwjRRRy6HX841xDkEmL5XZE=;
        fh=aRZf2vbDF/69JVIIMxUP35QeFExOzag1CiVgEoZovxQ=;
        b=JD48ne6juBWU16b6DdHjrGh6urzLVIQ8AkPnduRPZmlW/2ydEcuqbhb08KTI8XsVlB
         BnF98yW9tCLSGdhpn8FOuFDaHN0TvvNF0Jq0Mg1uCmYkL7gnJsdZRHq4E23jkwU7x0Yc
         0UODtKj7PJ9YCqzxjnU1VJGS7UPBaFmuOHEt9u4xuCcBYyk5A5aa5q0U5pxW7nGkDbI4
         o9cRuSd5nDawHz8j762a4uxRJ0kjui9hTIWXt/m1SMYFDa8wbJJCEewdIQWuHtlJPVL0
         b40801XyiwMp0Ew/yetsvdmR7xDZl63nBx5aH7ZpLdhtyxo+Ujgj9J5kYsDnnKGDnVvp
         zXBg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796427958; x=1797032758;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=AUXe1Kkief63E/7rbRRgZwjRRRy6HX841xDkEmL5XZE=;
        b=M9brt6V5LiEdFR3Oag/bQ+fRqJga/Q+uy2Bf7g2GIVJjooNOcFB1xvkALEC7QEDHsn
         70mqxbuueuTya6dNpsfBuf300QW6tILK1DQoGGR1S1wDjPoevsZRh7XSJ0oPI9CyzDX3
         4WCIXvaDw6BUoSQgK7r59pB1FVvdUf2mOdB7298NFuh8horol0+IIoFHcrHeAO+AiH/W
         pIThroMhZMJEuZqzNHDAIU2872YE4hLFZVpVreDS3vRF2stuQCYmiQMt3bvwKNLZN3QH
         54jpD6C7T9ZmNi7Ba9kSjgB14s2J2RlCnv1WUohGmBrRLqNcN/0xOjBzb4yd4ut+tjL3
         LYqQ==
X-Forwarded-Encrypted: i=1; AL+hErH0Za/W2N/NJlLIjeC3kEzDNTU1YGP/UMVI3i1KqbnEyu9YYoCPeHD86BEMSduvOKhOKqA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFVx9VBFjQ04Q+IlXb4TEqc+ULOo6jlCu/61mevjjRjcAi1icfk
	BVwhBK+GfwEymSxQOhDyvaXWAxVomZaw0MTRi9DX7ncjAdhgscHaC7pCV8gc9JwAZq3bzErmHZg
	zT6BQgabMvcQ1SXAZb3PZSlHHS4o6FBwLtVe8ehCg99CHPnOC22eG36356BLDVBsKvCRHlUo1xK
	+pzILSBTy4YM1OZBAY17NzeoF6hA0=
X-Gm-Gg: AZFdTZcsq4+yZ1MqdgIiC/U3S2j7bkiLWqbdcB4t0s2nmjLNxivi6Zg43XIRqtKSea4
	BXeMRAmqFVYA+2SsOXmyDZlzpXhZJpcyFNefPIbIvuEXnvpvt1jfe1+XXTOYmGKlQSShSD3ikt5
	ZikPjSN6851HsRTKzM3tOwrvkp2db4/NcsKd2AVEEv1GUT2IknJ9b9rmQ20H5b/MuMW9AXN99UX
	6Wkay+7YISc4wXCdDXpCGX+XXXu8Hu4Gd8PtYtDYefwqyJ1WHQ=
X-Received: by 2002:a17:90b:1dc1:b0:3b3:ff70:4d0d with SMTP id 98e67ed59e1d1-3b5e061c180mr2692714a91.14.1796427957695;
        Fri, 04 Dec 2026 15:45:57 -0800 (PST)
X-Received: by 2002:a17:90b:1dc1:b0:3b3:ff70:4d0d with SMTP id
 98e67ed59e1d1-3b5e061c180mr2692689a91.14.1796427957224; Fri, 04 Dec 2026
 15:45:57 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261124221758.3230929-1-toddfreed@meta.com> <20261124221758.3230929-7-toddfreed@meta.com>
 <871p87iojw.fsf@all.your.base.are.belong.to.us>
In-Reply-To: <871p87iojw.fsf@all.your.base.are.belong.to.us>
From: Todd Bert Freed <toddfreed@meta.com>
Date: Fri, 4 Dec 2026 15:45:46 -0800
X-Gm-Features: Aa3M54oRyg23rPAwpKjCMwP9dE8sc_ZTdz2-0zZzfTWYJ05s5tkdWn6pqkqc9zE
Message-ID: <CADh2yMzq1KdtsTUx5HczsnigZnu2ag9mLPRFp2fW80EaH5wKyw@mail.gmail.com>
Subject: Re: [PATCH net-next v3 06/12] net/sched: add act_psp for psp
 transport mode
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
X-Proofpoint-ORIG-GUID: p1c5ZRzG3dwZUOHUIGoFIr98uMwBK20g
X-Authority-Analysis: v=2.4 cv=HovjiETS c=1 sm=1 tr=0 ts=6b1350b6 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=_1IyUuN4QrATX339ibzo:22
 a=o9-aMwXUQpbz1PAJKCMA:9 a=QEXdDO2ut3YA:10 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA5NCBTYWx0ZWRfXx3IoEElX2nXd
 F3d72jVI+OjnKLI7/2HRuruDzAc2WL2dPGtB7sAfebs40uOxpqmkpAhdD/W3+SLPF7VV7OebPBo
 63Q0FVpqpTBOjtSYJ/5PfAnxGXEniKU=
X-Proofpoint-GUID: p1c5ZRzG3dwZUOHUIGoFIr98uMwBK20g
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA5NCBTYWx0ZWRfXwJSCTouocV7J
 ZlpsY5bgEC3Nbk/mx79ho4EjF89dOx+Dk2qFWr+Q1tTNn73ZDnt3X9zkcwOhiMJKN/lJl2ixWry
 nujrMz2Ij7BUiujLIcdQjGS0JYIXHLkgTliJtrG9yau7udGiAuoc4an5voKvbReEpLrwHqS+a01
 jnnP68xDIrJZfv3JedkaDHXTwe7x6p1+HVFRyIu7AYxnfO+ZhCCu9rq+YHoUdQqDB4nl1ENJ3To
 3rPJdG9AhyC+6KLwGS080RIcVyt4LkVTtLxpqFCgv1MhReb5zMASS9sYTtDCktGv+0PLGvZyRpp
 FAHNphW5NenmxRhnhant0qhodr1NVMDrRjcpNyh2I7h/ewbIYOLWZFqdaMntwuO+tPAtXzETYTi
 fz4GUxwNF7yUKju3E/hYSWsWurmE/lvUGPuswDe4KuBbMqRC2HoSV1bIJwgIEHX8vRJuobq555g
 11xVlqJVse0KywMq1Tw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_05,2026-12-03_04,2025-10-01_01

> > +             if (unlikely(skb_is_decrypted(skb) || tcf_psp_sk_offload(skb)))
> > +                     return tcf_psp_drop(p, skb, SKB_DROP_REASON_PSP_OUTPUT);
> > +             if (unlikely(!tcf_psp_set_transport_header(skb)))
> > +                     return tcf_psp_drop(p, skb, SKB_DROP_REASON_PSP_OUTPUT);
> > +             skb_dst_drop(skb);
> > +             skb_dst_set(skb, dst_clone(&params->md->dst));
>
> I'll continue my perf questions! dst_clone() -- potential contention
> point/cacheline ping-pong for multiple cores sharing the assoc?

Yeah, definitely.

I implemented a percpu METADATA_PSP dst, and it shows a substantial perf boost.
Measured this on x86_64 with CX7, with 32 threads sending 64 byte UDP, each
thread matched by its own flower filter:

                                       v3 (shared dst)   percpu dst
  all filters use one encap action        10.6 Mpps       14.0 Mpps
  each filter has its own encap action    14.0 Mpps

perf shows the time in the dst refcount: dst_release() at Tx completion,
and around the action call in tcf_classify().

In v4 I'll have the action keep one METADATA_PSP dst per possible CPU.

Each dst is 256 bytes, and with a lot of cores and a lot of rules, that
can eat up quite a bit of memory.

I'll note that, as is noted in the docs, PSP is primarily intended for
use with hardware offload. With hardware offload (coming in the next
series), and skip_sw, these dsts won't be allocated at all.

But for the sw use case the percpu dst's are the right trade-off.

-Todd
