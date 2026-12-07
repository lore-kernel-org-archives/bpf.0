Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=67.231.145.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796684198;
	b=2X4RqArFfwLpgehjSKzSqn2p+onxd1rx1q8HnL+d2jZwyj8Qj1t+uWfjxLoO8ETZBGzO
	 1UgfioscDSl0xoTanDMUCXbI4ROX9425e7sRUE2pDnG/nbGO117Dc4TCQScT7spsGag8J
	 dphMYRivIQjq7Iz7CbJvNTwDhF9diUGTfgOdLYGYk2FhuypEFmNz7nJarzSQ1duXIQKW6
	 djmsGuWdJx9teOm6XsDpRyr6eMjUBfi87c9Q2RGrKOf8fN2f75P61E/CuCIxO14qP71H3
	 50KT/thfFdVG4DHq6iOYqvnKZ90YaoZhLHoxSQuYgETR+doIKEUguN7ko0s4pIG7pEA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796684198;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version;
	bh=MyG7dbpLYLAgXvMv9uxDhsj+6qFDHHJnijqj6zN0n/8=;
	b=bbceh+5idFfGtRB8Oi3LC9HO3cKOvdwA2lJI7zQwCJMO4/elijEMswF91hIR6jx2qVDX
	 a1DNfjzxZ2JVicQTDit0mCupOzEwzXKqiGt/yCZu9RX6G6BZy7E498q7FUQcS6Pay8mCD
	 0kdZ9FcnS/Ou+VbXDLXvcj14eOFW8cCCuwlAd7TZldaXby++suCJz5VkvMYj8PQxJC7SP
	 rDFpFHRrR3fWAsFLz1mdlzcYXBdpqfgN/qD2JuEl5pkmGv40hG41YDZLxkzWxV/GLBfYf
	 HrGdeeLLfroJ6og1bZlspKe2hpnujSvqsowiQaCzRro+5zXKq7bD2j+ym8yXlVaenPg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=SjFCX9jZ;
	arc=fail smtp.remote-ip=67.231.145.42
Received: from mx0a-00082601.pphosted.com (mx0a-00082601.pphosted.com [67.231.145.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A000606A32D
	for <bpf@vger.kernel.org>; Mon,  7 Dec 2026 22:56:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A000606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=SjFCX9jZ
Received: from pps.filterd (m0109333.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7JVjCp1294987
	for <bpf@vger.kernel.org>; Mon, 7 Dec 2026 14:56:37 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=MyG7dbpLYLAgXvMv9uxDhsj+6qFDHHJnijqj6
	zN0n/8=; b=SjFCX9jZ2P/i/s08BSz7J2dw3y8T4UMDmWVOqf9YHF6UHv2V/yyxe
	i8gsVadm/7IGDSEnyyWQErCUtk1+0boVUbzgO6JD5QGigc2x4QbR0Ik5URhwcL1a
	GF+T6325QczccG3JTMI8M8uCeRn+qVbNE4oPAltNyiz4M4Y9Z54nTfgQcWggLhpt
	kd2X4OjcbayDm5m+TPjlAHqQEnmA35kL6fyh5G4cI8ygannkWTphrKWDME8jq8pL
	6aduhkiWmiZhczkIOwFLPlXXN630jq64UcC6rUO1rOgwTIjmi+fYmgXuaojQo0IA
	oiUobTpsdsSw9G4wilEshWv7SQ0LBuCug==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jdt2uwhgr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <bpf@vger.kernel.org>; Mon, 07 Dec 2026 14:56:37 -0800 (PST)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f053f9631cso55012295ad.1
        for <bpf@vger.kernel.org>; Mon, 07 Dec 2026 14:56:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796684197; cv=none;
        d=google.com; s=arc-20260327;
        b=eq+x1Xog3DrtOwSHoupx5GlDoDFkpZv2mZfMkEkWPv1WZ/9T6TcnVybyM7MFdPEWdD
         z96cgoegBrYLrneU3ESgfgoTkl2hyXr0K8/7csW2EjB2llO28jq/wypP7djp/wZ1W64O
         +rXkat7xsu95mBVd8rec01rredX1POcBWipik+CxNfdFAxGd7akfqu9H0ZPk6KQAI7dv
         2Ne1QLeTbqDf+owFojU31asP94a0GqjCUeFuqOhQsEWBuSMl/2kVWPFMVaqLlGXG3zMI
         LTWtKXvoYzhU+LMuM/Bg9AhZnVDCn2zY9Zl8yOyHPUxpjbo7UK0qSOwhU+yWGJVyldz2
         JPHA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version;
        bh=9NvajS3mzrYj5r45ZJHwQ6W6xVglbtZntqFXOjteU9U=;
        fh=CDFigA6BlIJP9TTlU9h0+OOxBClxE157isdGsiBq2ns=;
        b=hlE1E3AYoklPQSqeeHKXt98/msde95euzBpRp4iGoFlgJsxMSEWGF2qtOObQGxfSBl
         BDRAAkyzM6g5lS9IijfVJVh+odSqdT0r/ynSIgOFBiK600aV2M1nrj6GaF89memrMhb+
         lQz1vtpyI+lS2y4NxWNalWH2Pl65qPpUt9jx0B0DTwVuQZdDSnAwHTRCQsNDfamPiDJw
         xv4yFLlbteRp7EQUF764XeVQ8HUdRYWlFBKeS3t/9R4MsJRopDh0r324EeuSUor8skBT
         ZY4nfDmxOCr+FzG3NQUIURjfLAAgoIlcwSBZwrUSbafuLLkMzyurwI2a+qhbXh85ji7J
         Qr6Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796684197; x=1797288997;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9NvajS3mzrYj5r45ZJHwQ6W6xVglbtZntqFXOjteU9U=;
        b=kaEipdVc47tRbBrvXmLB3fkBkgMcGFbVrZAY1wJZNDV6NFXQ+a0S3yh9GYjDkEQySp
         6/KSpA5KuXNNYTefEm05RsabXhXpcFT4FGHSX8a+g+4TlRDO2ifhIp3slj17MGaKj4V5
         gMYgeZa0S8lgw8kNPyOcxhMme4hVDTedz2kxsGU5rSpZO8bJCZMOmtjL9QKaxs96alQQ
         BEp1bA8XpopOz+AgBjHoaFX9/nkaxVHLbSZPwteWnr93wei6+ywyRDYC1xM/6qYnOLVG
         GXoPHMVWFPgN6jJFqiMuZV/Jn6V9pbezkxDIDI03sv57U+USh6cvx7iUW66q0zZUGHKW
         uhyQ==
X-Forwarded-Encrypted: i=1; AL+hErEAKtMAPN8skaE0f79ri148GOrzdnmqJcy8ZJJT0JtRQ6ixtmqWX7lbA5D9IF2nxtM+7Is=@vger.kernel.org
X-Gm-Message-State: AB4q+uHE/9QYCSTo+VmCDoo7U8hUzk7/4BTgmN0lUAJYVMhq32pESV85
	C5G3DRGOck4Zw5Sg80Q+Xz2t39h5YADA9T0vi+5J5jUcdDS3EGVLh2a3NNyPpv9QADvXAezF0QD
	xfGLk5fqm+45HS5N3fnpfVmnw9ME1qhadVqtIv7laPYaxk2k22t59vNooQZtGxQvyqYr0ZMsnkj
	sIgRoZTI9O7K4RZak29eQDa1nn1ag=
X-Gm-Gg: AZFdTZcslHJ4GGmPiKMaDIfmFsYOY601RerrC5thqSOI6h0f/zz1IKioJ+y7oCao9cP
	z8heViA7gkTMVmKG+ZYEjnTc0wes5Thn6RnZhR4DKlsJczP+Ug5ditkIK/tmb/C70lLIWMv3nYK
	dvIRdgK9HV7kIn3mOSXLb8dCW2jf6ylDZAV1nZ7KZbtQjVyta3zVx8wsY4Ur+ph3r3uj/CQuja1
	oakCFWIVFyPdK2tfUEi7adWy4hirzszHhozMyb6Muoh17A8LYo=
X-Received: by 2002:a17:902:f641:b0:2ef:dbee:373e with SMTP id d9443c01a7336-2f1b9e6802fmr109070085ad.6.1796684196702;
        Mon, 07 Dec 2026 14:56:36 -0800 (PST)
X-Received: by 2002:a17:902:f641:b0:2ef:dbee:373e with SMTP id
 d9443c01a7336-2f1b9e6802fmr109069865ad.6.1796684196292; Mon, 07 Dec 2026
 14:56:36 -0800 (PST)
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
 <CADh2yMwjRdyiJ=EWVa8ayq7bWi2Kij0qVM607S8ur9D9a6TVZA@mail.gmail.com>
 <ec7fb901-625d-41b2-a80c-94e733d4e739@kernel.org> <5a9668b2-2405-4215-a6b3-057b4cd7f9e2@corp.free.fr>
 <3f3aa6ef-60da-4320-ac05-305311fd6dd4@kernel.org>
In-Reply-To: <3f3aa6ef-60da-4320-ac05-305311fd6dd4@kernel.org>
From: Todd Bert Freed <toddfreed@meta.com>
Date: Mon, 7 Dec 2026 14:56:25 -0800
X-Gm-Features: Aa3M54qv8aplSWCNPNLZES5mfAlqe7aIWlzsMpXNJMaYc84lTQ0As3qqcAuZNzU
Message-ID: <CADh2yMzRhwenKYCZKbV3gowpBj_aoFgFnNc1Dm4QwkSPJ59zCQ@mail.gmail.com>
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
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=LoUHWXdc c=1 sm=1 tr=0 ts=6b1739a5 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=tpM8CJlwf7uhpglF1g9U:22
 a=VwQbUJbxAAAA:8 a=VabnemYjAAAA:8 a=-InJXcIRDh0R8VYYLBoA:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22 a=gKebqoRLp9LExxC7YDUY:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA4MSBTYWx0ZWRfX5RR02pmVD+Py
 aE/ZfvDqyrwZiZOcvH/TOmiKNiJ/I8Bd0J5AO4eZQYx/t3yf0IOy2zoB8/OKeY3riPpqThOXFUj
 nTIAx4qwHbliRwQVq+NOH7J7Gi7gSbwGagD2O0iCpO1WSCMBT6900M+p6Z2sTnwUve/FN0FD882
 JqALHtps9Lqwn2twCI6RJw4eEwP1R370phIUGaqCAnbuDh5tMrKvPof0zeH3+a3EYLXZKOzsvgG
 HRCRFy/aN8e4thyWqWYx2+FO5Y1kYIqFFQhLyddNpwkbtTg6rYKMDRVGQuAyrgCPDDZvChp59+V
 aelqzhvtKPs9Qg1qCj+XY0a4LIx7CrLU8mlOUiWDOH1G6SXeYf6VY767AEYmiDVNfqg9Wz3xJW+
 bUBfV7LqTwvY/jZwzr2P2MHyhY2gVWk2Vi4ZWtKrvrNiOUpkK2oSVR3MxVxfMnscdD8S5zKsxKu
 NspJnSn+EmTPBSxye6Q==
X-Proofpoint-ORIG-GUID: RmzR0zSPj3ICSKOr--uKcRfo9UczgOLq
X-Proofpoint-GUID: RmzR0zSPj3ICSKOr--uKcRfo9UczgOLq
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA4MSBTYWx0ZWRfXwYrf0h6GLT3W
 FM5vdyqoT022PKqmB/ACsmVES59B+9Q6VrLl3Q/tjeuUesv0tRZIyo9wmB4ywr4pHitlh7Wk0N8
 MO+6JgY9hm4Jjb6DXyl3YwaTciFDUn0=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01

v4 is posted:

 https://lore.kernel.org/netdev/20261207224731.1740952-1-toddfreed@meta.com

Matthieu, the tc uAPI is the same in v4, so the iproute2 series doesn't
change: the patches you re-applied on Dec 4 are still the ones to use.

Alexandre, please go ahead.

-Todd

On Fri, Dec 4, 2026 at 10:17=E2=80=AFAM Matthieu Baerts <matttbe@kernel.org=
> wrote:
>
> >
> Hi Alexandre,
>
> On 03/12/2026 20:46, Alexandre Cassen wrote:
> > I propose to prioritize Todd series over mine, so I will wait.
>
> Thank you!
>
> I just re-applied Todd's iproute2 patches.
>
> > Todd: push yours and ping me when I can send a new version of mine.
>
> And me as well, so I can update iproute2 in time.
>
> > Matthieu: Does the history on my patchset will be preserved ? (I am
> > terribly scared about Sashiko boy :)). Will I be able to just sent a v4
> > and the rest will reference it ?
>
> Sorry, I'm not sure to understand the question. The mailing list will
> still contain your patches, and the links will be preserved if that's
> what you are worried about.
>
> For Sashiko, I see that you are replying "same as on vX": don't hesitate
> to add something in the body of the commit message (e.g. it's OK to do X
> because Y) if that can be helpful to other devs/reviewers, or in the
> note section (under '---') and addressed to Sashiko.
>
> Cheers,
> Matt
