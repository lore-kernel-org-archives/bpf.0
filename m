Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.153.30
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796680938;
	b=Smov9uvw+lnT99J+9/wWrOz3Hs0YgySoOXGxbTw5Y6i5phcBB74fmUpA12VrMUJ1+ekc
	 KLDr5oNHQLbnIC7s74acRA+AMkspo9wv9hJSVRxSpyIKfnYr4N5rGCk9x7neoGZZ2cS2M
	 6dnG1YP1gIxRueyuI+OVi2zaiuWdSANX9P9fx1QHdJt4kIXJVS6Y8EWwgcIiKD3WaAWWO
	 5HIkBoJag5dL9812C73ZJcdlBddOfI+msKXv0dbf+auFarqvafRItLSbB4IeK2ljfTwnf
	 Kd4TtoDbG12SVK5jhvRIBykw1cCthO+VappyzRDtIyPlY21LEfgGpDr7o7X/buc6i5g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796680938;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version;
	bh=ZT4EQiIdGiMWn9Ask1MZVjbfKDsCGAmHtl8lXYKGZI4=;
	b=Saa1YeiAgOn5/68PHE7n8hHdZjRerHD8XviRNHEgxnI1ARCZwovENIpD51TzSuknW0ep
	 x163d/4+2AOAZWhQgZWp4daxyoa9Vtme9S1ovknkx/ibLBr4t92JGerqwu2dS1nvONLie
	 UuiN4qj1U2AC1MgNOfhzLZbcF/RIoc/i/UwnRELumbX/lnkIfVA7qeWmWHcEEy9+ffjRl
	 ANms1SP75MIK+jEGz1XnRd6VXC8tdz7pisx/0SPYheJ8qIkLh0e5fcg4JegU7nRNtEeA+
	 2rRbzPnZLLrwND9iognxU1DgwE6UB1lvl0T67PfI53kmQ+76SvL7EQuUCUdVGBPfJ9A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=EMd+lKvR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.153.30
Received: from mx0b-00082601.pphosted.com (mx0b-00082601.pphosted.com [67.231.153.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38D91606A334
	for <bpf@vger.kernel.org>; Mon,  7 Dec 2026 22:02:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38D91606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=EMd+lKvR
Received: from pps.filterd (m0528004.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7JVsSa892866
	for <bpf@vger.kernel.org>; Mon, 7 Dec 2026 14:02:17 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pps82601-s2048-2026-q3; bh=ZT4EQiIdGiM
	Wn9Ask1MZVjbfKDsCGAmHtl8lXYKGZI4=; b=EMd+lKvRZVm17UFfQvxRg1/W9kn
	/joItHbLq7r1YN9SoIRN0GMjs5arbetIHPf1TC1TYkG/IcjY/VJJp5ggLzArSLpq
	sYOIXQ1wlipB9zU3udd6sOieFVQDl1nMcNOaleaLM9/4ylmd6SBg2ogum85M2maC
	Wz/CmhuTkyvuQwWE/527UyJCWlPmlUMfEzsghOt87eAnMj+2BWjoe3FcayAKxyzn
	ilVkW6yQi+aHhMlzBrQfiAwF/1Q3eynt49VxzcWKNY+SkW47tbfkOWiqxLDE+Z5d
	UNfDmiAVrW7hR7lYDdZmmZCw9jFCWf7ij/As00oUUgLU3GsHEK3ByDD3+uA==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jd54hhg56-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <bpf@vger.kernel.org>; Mon, 07 Dec 2026 14:02:17 -0800 (PST)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b7f8421792so999440a91.2
        for <bpf@vger.kernel.org>; Mon, 07 Dec 2026 14:02:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796680936; cv=none;
        d=google.com; s=arc-20260327;
        b=mgkt5ts52++s3qb3rD3gIU2WyXaeaUbMWjR93bkw18ADbY9KRAYhdjn73yv4LeGSF+
         GuXBsXQt/0LjIBm13UfMMTFynLninn2Hubsnh3vKK+ENDr8cOwvOpqcJUdx+atuUcGVW
         yOCBlKSvSo7lz8OjUbDREKr0WCqpQMtJuJpFKoyIIbkkAA00xWd0LyzDcmlRyj5os7oK
         ox1FdH5lyaVYvb+WCPPor8RPeFC4ugvkjkD284SaObX3vLDREoFtRme9sq02+xlzTXvE
         R+rC40hR5yakyQ20MrZJnCC1acUkOSZh620+B5nZMgjg8U4msmiYkDfo/895ySuCLOG/
         Uk8A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version;
        bh=ZT4EQiIdGiMWn9Ask1MZVjbfKDsCGAmHtl8lXYKGZI4=;
        fh=oKZunS9nRNW2TSy45suRoovn4YV1ai+ZncCPeyr90S4=;
        b=Yhf2Y/UWG8XW8sAxePxMvgxduzsElqS5aAVfaLMSHyk9L711uDhwzec3dCbvCU/CMK
         NeYrpJeT18j2WO4bp+DhqyCB//n7fEqjd0p6F1ayTA5FbYHC/uwjmdhSLvVi99HucqDr
         7HPZSNkqi/BFFTZhRp/EQsWP3WRVKwYcc/0yqAdxiqrdFXOh3loW4Ce8Fw/eAV9ejLzp
         /UmR3O4OZ7jIFSjMhLoHcg7ttF5qhlzovF8I8g49QLNz7C3j3Yy5SwbqPbhJbmUMgmqN
         tH49z8IX26PDviaTStGMGMFD5y+SN/HF+qp96osE4rkPAccnpMIlTZD/dqbmQDMksfdL
         /U9A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796680936; x=1797285736;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ZT4EQiIdGiMWn9Ask1MZVjbfKDsCGAmHtl8lXYKGZI4=;
        b=BKa17m7sXon2KoJI6PfaxW0EPasMjywCJ5G9Mh8lHUmaMwsVt8bME+yFDsGYgdvZv0
         acEvqveAnJoRKrX8T8zYa6g4fbe7JOm1ZANGbmYI8pTcV+CL9MeyCEMMZyngAto8LtfI
         N84tfvg4QVQm9jP6oIqW8/W5LuuVImhnMP+t52AMhOeaF9ozvG58QKbNs95lgcYChqCH
         K27HeHSa25MCgbUMhkve6L5b3q84jBVVCOIh7P57v761KL1B8aiQxIeEPnY6bx1B5MfG
         DLipJLp4vC/av305LfgQ0A2ytly/vIT3asIgkVuTI3Vi6V39NiXv+9adM9C3F8XNL3YA
         Jauw==
X-Forwarded-Encrypted: i=1; AL+hErHbljr9gKukKdJkbILHd3RKmfufuPXj2jlJRg0kdrYa1BISXqkc3600qXSturAjpfSl9Dw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGsj/h/hmzhgs2csUvWNQwYEEFw05rCwHUc6nnzHkd2y7xBsZRl
	VfAU17Lq2G5nke57Pe6Xe4pug8Rnbl9CNrkHaV44yuMzDCGC+zThrMEdZSbj88vlUW+Q8LIdnO0
	wwW7/neBdhfgzBfsV8uvxmpdH8Rhu8Xfo5NznmlMIt9i/YCkQLXHhawYPjbR/iWWFZPDLsFg69n
	QVALqt+F2FvzXPhNTbOTZCy5SzlDE=
X-Gm-Gg: AZFdTZfgnYyt862naiXicHS1FQXNrxubEKR8hqexqmw0Ef6eqXFD1DiQoHFcmNqlc6x
	FFwfo/4qdO8BDn0PgFRnq7jb1A3BEJAt9UIDoi5kzCQvFxy5pL3rYvlyA1xL4cqQfJjivmvUqmu
	rgLkReLHAd6g+NdBvTWYnuyLSXHoARzxc/AIyGHUET7C9RKSeQkRQKwbno+R6LLAZO0Af+Eqc+E
	9Xnhv8evfwQE4k5biGMcNRmRnXR9MdO++ip2z5Bnz58ZgkHmeo=
X-Received: by 2002:a17:90b:1652:b0:3b3:8094:3221 with SMTP id 98e67ed59e1d1-3b5e064b515mr9733562a91.59.1796680935968;
        Mon, 07 Dec 2026 14:02:15 -0800 (PST)
X-Received: by 2002:a17:90b:1652:b0:3b3:8094:3221 with SMTP id
 98e67ed59e1d1-3b5e064b515mr9733503a91.59.1796680935375; Mon, 07 Dec 2026
 14:02:15 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261124221758.3230929-13-toddfreed@meta.com> <179591023298.3135.1979599296882627953@kernel.org>
In-Reply-To: <179591023298.3135.1979599296882627953@kernel.org>
From: Todd Bert Freed <toddfreed@meta.com>
Date: Mon, 7 Dec 2026 14:02:04 -0800
X-Gm-Features: Aa3M54pL0_x4mokwdpjgRX-mpXKU9sNEVf5PEFml3x6kkPaoBFRQN4zp9z2x6xs
Message-ID: <CADh2yMzPvRT6BTAs1PbRwMExXujPZU1jLVf=C9UGeuL55JEBkA@mail.gmail.com>
Subject: Re: [PATCH net-next v3 12/12] Documentation: networking: psp:
 document socket-less associations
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA3NyBTYWx0ZWRfX43+N8MzU8rkm
 1IZfoMyhN62wcnft5SXTcYt5WJwloARDlkcPawZn7qfa2wcMbLbEvSIOPZwtenuxhv5Y74mZbF0
 4fD7hApwkmi1gAbe0PnMPEax+Z/RAgo=
X-Authority-Analysis: v=2.4 cv=b/YncdGx c=1 sm=1 tr=0 ts=6b172ce9 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=GbPsI2Ihf5RTnMjR_gZv:22
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=cNNLaiVbheLQIbeXvW4A:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA3NyBTYWx0ZWRfXyy3E8sLN3IGd
 Gj3peOeiYpxrGUUlAaQrW67wAn3LQvfEyJ7l6nVAh+RCHujCOQjCmkCMTJ09Gdhh7+TtdUFJUta
 4dcrd9MU7CQPdNyHyoxfqb2uYuhoqOBNA2aCdS5sVKVSljKPe1KhFMzq8lnIesmdtzC7p8mQVGa
 I7/wP6p6AKD6OQ4fiTITi0k60dzUti5Uf6O4kncWOOCudgwD4MHG2zvPE3+An7gUWUvLqsZ2mZ7
 cHFLOJRCkXY0xBQJA1WNxPkW6EJC3uJFmo0ZpZKo2z8aecukeP30rIGzski7EUuXJAlL96gO3ek
 LnyHm3vIK+/eLdEo4BYctjXC3LL1HgFTFynqYsw45+211LQObimwCjOEFBLoP18N3GaVbT/JSyO
 bgAHL5oD5kU7x3Z6AcQmwMKfJgfcAzssz9jMQROH/qC7ywnA1NSMdWQ7KHmSOXMOAxmS92V+MLP
 FiB5+ripZFLswgllzGQ==
X-Proofpoint-ORIG-GUID: V_h0ZkhvaNB8OYttZ8V8HH0vrj6o9QkT
X-Proofpoint-GUID: V_h0ZkhvaNB8OYttZ8V8HH0vrj6o9QkT
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01

> [Severity: Medium]
>
> This text says a stale decap rule can match another owner's traffic, and it
> leaves the cleanup to userspace. Is that isolation model safe when the SPI
> space is shared with rx-assoc, which does not need privilege?
> ...
> So the following can happen before the rule owner has handled
> key-rotate-ntf:
>
>   admin:            rx-spi-alloc -> SPI X, installs psp decap rule for X
>   any CAP_NET_ADMIN holder over the device:
>                     key-rotate, key-rotate
>   other process (possibly other netns, no privilege):
>                     rx-assoc -> SPI X
>   its peer:         sends PSP traffic to SPI X
>   stale rule:       strips SKB_EXT_PSP and skb->decrypted
>
> Once the victim socket has a Tx key, would __psp_sk_rx_policy_check() drop
> those stripped packets with SKB_DROP_REASON_PSP_INPUT and blackhole the
> connection?
>
> If the stale rule also redirects or forwards, could the victim's decrypted
> plaintext end up somewhere else?

Yes, if userspace leaves the decap rule in place across two rotations.
Note that key-rotate is an admin command, so this scenario is triggered
by actions of the privileged user, not the unprivileged rx-assoc that follows.

> Could the kernel tie a decap match to a key generation, or keep
> socket-less SPIs from colliding with rx-assoc SPIs? Either would avoid
> depending on userspace reacting to key-rotate-ntf in time.

v1 had rx-spi-alloc create Rx association objects, so that the kernel
could act on key rotations. Previous discussions of this approach,

With Daniel,
https://lore.kernel.org/netdev/CADh2yMx8MPjcH7Bpj72rNNd_tT=6uSC5Ow9JyGjTMjFgs499Pw@mail.gmail.com

With Bjorn,
https://lore.kernel.org/netdev/87qzg0olzj.fsf@all.your.base.are.belong.to.us

v4's psp.rst spells out the key rotation and SPI allocation more clearly,
including the expectations of userspace for timely removal of decap rules.

-Todd
