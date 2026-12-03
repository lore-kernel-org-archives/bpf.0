Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.145.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796256206;
	b=mal/buI5IhKgDBP5DQoYDdhhIM/ZOZCuRDZekFemtz2p/V1ncUumK16ZkSnaovhYReT+
	 WA9cyFTvEJA6LONHPua3nhvYFunpXPulTdwgI0j3V4qVeNpK3zIi/poHhnM46pU65itMe
	 TJ1xswMcLB7HxFFqAgQezGWAP73Edcq4SAX6uKIkuGiGFJxTzMCJ11N1d/pLdcd+FrcP+
	 +y3W3M8AESQ+PoShmkdV1PV7Rue04E9xrdULojfoTA0q9L7YhlLmASxLrr5SFgaCtPWRd
	 mxRxgX1k6P3V1CCcMsB0ETokZ3nNjKaQ8EoDR7ro6C3DIcN0HzIqHGTRevxlLkmcYJQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796256206;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version;
	bh=68+SmsYhUJRSSKK5JOGSWyWjxpP+w8M8bQDu3l5yieA=;
	b=eTh9yMAqjUDiz6jEW8/qJ0v5f7Hzyhv09p7xdY9sUFeFSsm0u0V98JrZ5AlYKxVgJCpp
	 BEIEKeYpGpXY9f3FB60Xx3z/zs31ERxrDTJagOR7L/llWyauaFdYHU5PbjBwyBuDRpR7x
	 /tykaFGvVksp62Kp9MUwMXBnGCW9MaSFNesW4kQipGcjaOWouQqi1NpopQs8RQlejNqFP
	 n2IovE9ZLfYz3CxM9YZDE/K2guMiOQEjsS0AcT4gUEkE9tgN708K3nG34EW5j0M9HKvEP
	 bUBCJhbNjpaPxRXhF1mT33dX80XfgRpWjkv5lK7cTBR3FpgEc5vKF05LFGPe6wNcLtw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b="Z2/tyy4X";
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.145.42
Received: from mx0a-00082601.pphosted.com (mx0a-00082601.pphosted.com [67.231.145.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 540C3606A684
	for <bpf@vger.kernel.org>; Thu,  3 Dec 2026 00:03:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 540C3606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=Z2/tyy4X
Received: from pps.filterd (m0528009.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2LFb0x3363084
	for <bpf@vger.kernel.org>; Wed, 2 Dec 2026 16:03:25 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pps82601-s2048-2026-q3; bh=68+SmsYhUJR
	SSKK5JOGSWyWjxpP+w8M8bQDu3l5yieA=; b=Z2/tyy4Xx7AN+LMdKtL7YJ1bI2v
	iv0yj1RmsJqSb8Q9+tkk5iiPFWa34KimU3R50Ik5lvi7hE7qQZbSzKVLPt+5Vtgv
	JH2QA0o1fFV44x8NANI9LEb0y/AhIe4J82bB0sAdTA4nUX9UofTUDBrJ/32XkoUW
	y4A6KJay3le6bwoF/DXP1rKqjNj+E/LrzWY6oqTRpZwBCR7U873d9wBkYMNUjUHM
	ImcnLgjJkn0g0PvV61Bh/svz9Rr6fy8L5tJOGu9Rb0sniRNhtX3zc709sQ1wbBAE
	qU0vapSp65TJlHo1RcEvszTC/CoVv1zNh/Axx4WLKfSm7tmnu2OqQy2Ztdg==
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com [209.85.128.70])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4ja530hvsq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <bpf@vger.kernel.org>; Wed, 02 Dec 2026 16:03:25 -0800 (PST)
Received: by mail-wm1-f70.google.com with SMTP id 5b1f17b1804b1-4a204ac318aso65181255e9.2
        for <bpf@vger.kernel.org>; Wed, 02 Dec 2026 16:03:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796256203; cv=none;
        d=google.com; s=arc-20260327;
        b=dtswYl5DbnEWumyd9axO77iCvR2HgsjauK1UIjyCcxUU3noImptWjN9Rm3vKtzS8oq
         xdhwINWgQsBGFMEZ6oi1l4mqkmDeolj+fWETFcRuLNdWrceW1o3/p9dkUhWnWyt6P7jP
         6X+fT222DODOBH9BPix7UWKkhZg0asTEYQ/e1s3COMX3lkWe4t4OEUuMjl/WMlv7cjTL
         Skh4hzSSk4NH+3YtsRGPyLDkIWg0BBFyVnghZRPCIFLGGwxSJ1QLtZvtcEq6iBZnJaGm
         2Wmm/tT5y691ssATw9cpfKMFrUsMe280mO8LO0mKfMNqSsj8eD3b1dnO7Md6pMyoed6+
         cFJw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version;
        bh=68+SmsYhUJRSSKK5JOGSWyWjxpP+w8M8bQDu3l5yieA=;
        fh=H8a9nX1JbhGPuQc4xxNM3CMFSUDeX8W3ZvEBlqKcpUM=;
        b=nWqs1yGUFini9Pwfp2aT3bwXCFXlAOmnh8psza6PdTxaor54CmBQGd5BuXZkEzRmAW
         6rDtCGw+FBKJbdsTJTYpKsH9C87dVTVPoAeM8ucBlQB05RdECPU9D5OoBv9rXjKlKdty
         HhEV8GSvhf9TQf90ritzSOp/WXpIkcsShRcWE/L+lWk3sjYLAQLcoEbCDiTxyKvZQCPg
         wumqedDCWH/X8ElXaYGqMiq34TDMnt5bm+jYNhWxciSHhinSfrH5L5aI4QNDAz4iYriA
         IC2GjJaDzB2LSA/0Hrnik4yE+eXoUD/450e2Ug5zYnaB+Y6YdNH50cN0x92O0qjHTInh
         9Pog==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796256203; x=1796861003;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=68+SmsYhUJRSSKK5JOGSWyWjxpP+w8M8bQDu3l5yieA=;
        b=wI90RYUtNkUTv979ov3VmypP1Sj8X5M4J8MY1TmC2A2+4n95Qm5cNHzenM9OZe1t1L
         WynXwu2k4eyYMmi7ztxiWOO3CPQRXLCRlfzEu2VOnHdqxGrXC2s03FksCzQbmcJQe/r/
         V4dXE4TVfD+UUmn1mjfMcIvOyC7YpdMCr4sX4w8sEJg+emb+1KCu4nz7Fwh/uT+0/zMY
         kWJZQyxdOa0phFX5MRsSgpy8GqKzXFZNLKAzlElgG5MwrqEON/MfStuJy+T+v6R1ULcg
         Is3/uGynOR+47G+nmjMvphPkJtLF1w7vV3U0auPhXiQKWbdqFMPt0zE+amNTVwTYTFQL
         /Gog==
X-Forwarded-Encrypted: i=1; AL+hErFv220UkTY7JOE/OxqYhO/6p7ZmeMEUJJJsg0Pa+gD19Mp66pGWahZqJH0YUInwze7eexc=@vger.kernel.org
X-Gm-Message-State: APuU4Z8ynrUu32xk0B2DgzvicLRzp0ZQlVezOrtiBlvHsJMnQlJM5QcY
	GUhEAaxW0MRWFoUGR4tixb6IQ+xAL/T5Fu9c+X/X4p5GuCFIVInMq3sxy/dzqHJjK0O2JfS847L
	6N0TSKTYgKb3pHsotZUmAgPfXUPk19+xfSYqL18xPDf1t/PSA8JUUQiPu8Gzu6O7JRrVNr4xr1u
	B1T85iNmQR0F0xUkbf5yqymzIMI2Y=
X-Gm-Gg: AZFdTZduTP8V2XcCCthC1jsv2RdELnIq6JghpfpV1g1A4cJVuZjlpXmgm9gWGI73frF
	Q4fq5MuxIESXPg0B8S0ggFfGwwxbB+wOPpCnBOQAe1NlBRTHUnYf3y75w+4f21moD3CffqyDe/k
	LfYPIV26rOhKoyjctnWsb9xjwvUsrY3fFg5AiM+xQ5Kh83SPrP7C5dA26KYC213TBn0tlu8X3Lz
	6rwO6uyvVHS5TSx4R2ED3TbEnUq3tti
X-Received: by 2002:a05:600c:1d0a:b0:4bb:840c:72f2 with SMTP id 5b1f17b1804b1-4bb889323a1mr809743625e9.25.1796256203632;
        Wed, 02 Dec 2026 16:03:23 -0800 (PST)
X-Received: by 2002:a05:600c:1d0a:b0:4bb:840c:72f2 with SMTP id
 5b1f17b1804b1-4bb889323a1mr809743375e9.25.1796256203305; Wed, 02 Dec 2026
 16:03:23 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261124221758.3230929-1-toddfreed@meta.com> <20261124221758.3230929-3-toddfreed@meta.com>
 <87h5h3irxp.fsf@all.your.base.are.belong.to.us>
In-Reply-To: <87h5h3irxp.fsf@all.your.base.are.belong.to.us>
From: Todd Bert Freed <toddfreed@meta.com>
Date: Wed, 2 Dec 2026 16:03:10 -0800
X-Gm-Features: Aa3M54oYj7iVFfiuuHNSBlwNLmHRh-NNBUhtXWiafhykcccHIn_N_5X8s-wl1m4
Message-ID: <CADh2yMw2CgaPzcFcM4in5HHD0FPKWBP=gjPjGg4bu5AKrTUZow@mail.gmail.com>
Subject: Re: [PATCH net-next v3 02/12] psp: take the psp nexthdr from the
 packet on encap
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA5NSBTYWx0ZWRfX0fR38PJdQeYu
 SrWlOFGeOreDaxcVJmVdg6kmzJ5lZTaRjQ3IjmUC7Gy84p2aGAiK2E10JFOjmG7Uk8hkQGl96lP
 JzyRMEL/0lWklemgcHRxJcIWMFmMB/DfiNfeHEK1b29M/zmIz4effpVea8XVVjD8WG/BdKgIeip
 V0F1k4KfZPoL3DOtzmoz7Q+DvnCFI0HmUTRk0OQW920FrFg7fzz7PRJN4YwlbJsp2HngtEydDKx
 iJPiUQYC0Sfo8YNJN2RyYuGDwGnqFf+JHu1/KUiYJkv9CcTXI66YhmWNNdM38KrN40oSXYzoJU2
 zaXeezVW5eCEQWXG/qH1vvDfnk9n1DHwjk8gPRFqD7NzlKe2nC2HxZkK4uXKRGSdLYKVi454VV6
 rye7toBa3bzrDDvJBZB9y+z7f2+wtBZv5GkE/OPna7LsBUdLNYeYkbnW6y7ZW7VUIYS69t7S/vb
 jNUuBIyglAPe0KXNaEg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA5NSBTYWx0ZWRfX03qu+MprL8il
 fy3+Q1AORGkUrE8x3DR7pT346Ykdit1zQzEu41uXkDrga4IV1tBIU3Luz7MhAnD+MvAzcEJrW1w
 0YFLZKCp3ezEM1UR8/diN+WB5l7KmAQ=
X-Authority-Analysis: v=2.4 cv=YMwKWhGx c=1 sm=1 tr=0 ts=6b10b1cd cx=c_pps
 a=Q4jRaax7EcWM5fECTC1wcQ==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=U_y8lYiYyhHBU5rMqhb2:22
 a=XEh3hdKRZFx7iLl6bzsA:9 a=QEXdDO2ut3YA:10 a=nJq5_VNI1X7IEIKzvdHs:22
X-Proofpoint-GUID: vx0QlP4AwIW_5rHmNSGytBsMHu6NEkI7
X-Proofpoint-ORIG-GUID: vx0QlP4AwIW_5rHmNSGytBsMHu6NEkI7
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_06,2026-12-02_07,2025-10-01_01

> Wdyt about adding a helper that does source port selection here?
> Then pass that sport to the psp_write_headers (unused argument btw). The
> block in the header writer is then just uh->source = sport.

Yeah, this is a good call. I will also clean up the unused sport argument to
psp_dev_encapsulate(). Coming in v4.

(still looking into the perf questions)

-Todd
