Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.153.30
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796236210;
	b=J69ANkNToy4OK45/iFTapErrngscSlGhBAO28symqwH2oCNyCKtxIaoJCo1D52SH0AkY
	 toMcV4tdmWSHnBUfI7705E18ysC1HQElaFeNPRxhim6VRMa1IBGcQOIGjSqr3LtONKPDP
	 P+7wfDydXxi6Z4sB3rCsjtinoBvvyN7RKtsR5GVZFmeOXdQEX0gHsSycYPJMfY2KxCiX/
	 9at5enf4unxW3Hh2sQ50IhpiBF1jH+hCSlChDzaJaHeY4Ycej1GjGLRbiuS0bu/BbbBdF
	 NQijWrRO0DoNR14cw1eXHRo0E2TjR5PFmAMjzb7U+6MYvQvHzPtd3NxnhBO4E0oaGrw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796236210;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version;
	bh=GMQzdwE1v373nVidVam4jPoBbT3SWZV629FXl+Iw2sQ=;
	b=mW6fgRTF2h6GdCGKygGwfE2y9j7Eh4IUxgMfH/2alhfruow3ZIis8WYJKEDc95z8YyKi
	 iN2DqAxRLvaF8WKm+nYadTE2e1CLUTukjRlnpM4ci1a/pxKJvAF8ylu48jY4qZcXs7jgl
	 X/wy8IAJxSUZbxVZXXAraywVe3K32zfrlVQFi9xV7nffpchGz8yfQACfZ4bJpmIiHGGQO
	 ILm7VhWc9uEo4va2XSmOHzQJnYpF1MiMTaRc+86v9QqD1eUhGv8FHsm/XMM6E6eJlQlEr
	 UjHkNGqMet/me7aflbj4fcCX03WK1BVqAEUXRsgim6se2vPvKabTcJMr9bpJuXEkPzA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=FmziJgxN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.153.30
Received: from mx0a-00082601.pphosted.com (mx0b-00082601.pphosted.com [67.231.153.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C227606A6BB
	for <bpf@vger.kernel.org>; Wed,  2 Dec 2026 18:30:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C227606A6BB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=FmziJgxN
Received: from pps.filterd (m0089730.ppops.net [127.0.0.1])
	by m0089730.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6B2I6acX838408
	for <bpf@vger.kernel.org>; Wed, 2 Dec 2026 10:30:08 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pps82601-s2048-2026-q3; bh=GMQzdwE1v37
	3nVidVam4jPoBbT3SWZV629FXl+Iw2sQ=; b=FmziJgxNLdiqtTWRfr8wQxHhHUL
	gMX1N/AYm+J9DEUXVZo584pj4bQ69g8dAhs3yYIDXEzey5DgrzwWiLRk8LAIojOK
	Shp8DOhvMccvOW7g50PolwhcSDdNYI2awG0RIVNeC27fvI+8+RpwUAUBRGghYV3H
	2iSuIRYRjC5YyQf0+Y6gGhrU12wQO9Ih9RDWw2QygtHXOQiMc3s56VWi8eXjwCpS
	VfGTnuCiFFnSSiIvqiJbtvkHbt5yahfTEXNK7psY3tJdTAPJIo7gvNSYKyyNgq1E
	75nOjexaNeJRqpxffdD4SZiT5kT762/azMILArhoxsYlS+7aIIvRCxDiuNA==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by m0089730.ppops.net (PPS) with ESMTPS id 4ja13wt6j9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <bpf@vger.kernel.org>; Wed, 02 Dec 2026 10:30:08 -0800 (PST)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b3fc6a0083so11511329a91.0
        for <bpf@vger.kernel.org>; Wed, 02 Dec 2026 10:30:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796236207; cv=none;
        d=google.com; s=arc-20260327;
        b=Igvmh3TLTcEMylkjVzrm10fHPlmLFvjFzyIbk3OSn9KDvcqMyJIf4ugbEezGegNspg
         cADLzPErmvovtyAKmQeDyyAlvdBVaPkIVWJNpYe8jopiAdtz5nhC1abs/rXHoXy6tD68
         UQEXThr3nP5oQ6u6LE8GSe3Iy6t4IOSlJM2SXi3QwGF7zvSbxhbZK+cexUbEXH02AnPK
         Ge5ZKXPHIT+FvMMZomUIV/vSTx2jX6K7fqSuPKf231Bw1nLw1WlfwRs/zPniLktGbgkV
         xxqTu1ga4oPIAjkJmrhSMrooanE4adAH5QLOm01DIk1AVHnGfd9DH4tYuqmEy3wt2EaV
         JNEA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version;
        bh=GMQzdwE1v373nVidVam4jPoBbT3SWZV629FXl+Iw2sQ=;
        fh=ZfskUwvxIi4DP4Qtq4NATxsiRpHADNEI9/M8Odx47YY=;
        b=q/8T1BmQ/ThFlBwNABY5Hze3L5ecqejb3MHG+e7VSB7R4Q0FwXjm3LFnpmQ7A/I1+b
         kH77IHrMddcV1GA0aGy4qLzWIekVxi/2HvgCS9sP3DxfpGp4RoljWHpDO5zZ1bFhkYqz
         F2933h61sDAywdSllolERXfmA725CAAr91QchWVrPao6JSxNd+s00X6U4NWNaetyOtfX
         ycYfvcvkPeI+zRY+aD6nVfwEXqRJAcGGkPuOy5G3aiuGazSnKKpCtP3a4UsUuaTgCwGZ
         XtBncM+EhLDi1rjAMigRnio9U93zO9f8MbvDfoLF6WqSfXOqyGP0pVmaq58N/UI4j+YQ
         ylYQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796236207; x=1796841007;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=GMQzdwE1v373nVidVam4jPoBbT3SWZV629FXl+Iw2sQ=;
        b=lzzsIH6sx//xaVltfzJpIQDbZxcQ/KwfRf7cJaUSI2srH1qPRGFoOt/YNs4dG54U81
         RhuiJFClBphescueht68enZPBfnDjdqbfiBxzqw4djrxst7rVILUsE76hsLOL4Fkxkkj
         y1/qsyJw1wPGEFZ4hlxVz5IIfDDxhYBeBC0dCe+3KSQCSoH6R9EIdIMGNh7k8yg0ykO0
         BrKEsGreun67OsSWVgXB3m9WkX5mIQso8XZc/c9UZGf9uaqJu53G0CACzTdLUhegvVaC
         NR0TRHt4yrtSh1WGAIQMlUVek9KtaYV8eYl9IBDf6Lzm77O5oiB7eJvH35l0g4R6LL0f
         0mwA==
X-Forwarded-Encrypted: i=1; AL+hErFnXJZMBwSEy+9czMBiahUknaYpf5n4wHfBXIXD6Mucd4fC1rw5BTBB0F4A5ahSLI/cXqg=@vger.kernel.org
X-Gm-Message-State: APuU4Z82MF9wUOr2gaEpRWRBAjNPyRyrGUeN0tHVsEIXcGH7lJ2yKFYh
	T2DNeiInh+Fer/6haJKN7uDbNFKxJGSqV4NYIZBd8YA9+pLzM5uStEs9DnEjtnxNAyzZSPYlK7K
	IQrFcah6+Dhp0FK2eQ4cB/UStD+bqg4JPFhvI14HDn8cWRNCDM/ULZRXGC6DI1Xd8jB59LjYQot
	BSUXvQI19sh8DhZ/lzvpPBX25kA9c=
X-Gm-Gg: AZFdTZemjDbhw4PogWkLXmK246GN/EqOdqKA3Xnf9pQ322F1hi4nB0GAfn1MQvOCMHv
	cztFZXhwZEP7lC8/bqdz7Uqgg5Rppsa6RXmANGgUMCxv6IdCoXTrsBEtCgaSLOLCZw/qDpljphy
	ypG9cFLb9R1zO6eXqxeJizcERudQ02zxUpRYodrO512DBoov6x8/xJ0oQ2GijJ6V4P/H1dDufGn
	8znmF4206YffOiL2WSAryW3ZkQLncj5
X-Received: by 2002:a17:90b:388d:b0:3ac:fe93:a731 with SMTP id 98e67ed59e1d1-3b41cb235d6mr39866716a91.56.1796236207220;
        Wed, 02 Dec 2026 10:30:07 -0800 (PST)
X-Received: by 2002:a17:90b:388d:b0:3ac:fe93:a731 with SMTP id
 98e67ed59e1d1-3b41cb235d6mr39866637a91.56.1796236206648; Wed, 02 Dec 2026
 10:30:06 -0800 (PST)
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
Date: Wed, 2 Dec 2026 10:29:54 -0800
X-Gm-Features: Aa3M54oQw4HAXTIy3XzUz6kf4Q3Nx2R7H2uEDtdK8BAaFUz-Jf9zQxH8aY2jX_o
Message-ID: <CADh2yMyEQuGuWDm4rdgciu5jmdhg7YC59Q-yrQqEyuJKVwAd8A@mail.gmail.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA3MyBTYWx0ZWRfXxL2bhiP//yTc
 cwRXc4D0UuRv7752q+Y7LlBTchsbZoXPyme5f+kmt4U6GqvS82D7JZ7v1/61kBGX4zKPT5Ypp84
 r4zlB+II+8tHBoroxCfJLx5R15GzGzTCEwrry9PofJGbNGSlSFwE94vRXAxdalkr+zr4Jy4xdAf
 MeiFy91K786ZU3M971JiN2UQXOy2QoXB9EenV2+JFxGkImxgx2pJ1eI2PxlCq79EW+Ory5GsuXa
 T/EMpeG8xhYw9RagEjLYfjo2nORW3QKKhGZ3t2CQd6w4KKvzWhLelie98hYyAzezYj9QhTJWvsZ
 alg9sR0qkrGC20LYLgaqELXYtOsNKAjsxsVx3Qi9sKQvek278s6p3k1FZxSDbz+arodwKC7HpDP
 kSo1BhSLNhAd4StH+rTDOe2Tq3PZ+YVsCPDxxZS3LRtlu9x2ZWWMdxRONFaYiNb2/HhujgpvjKo
 7wyAhFrQ0jBdz7fGdUg==
X-Proofpoint-GUID: sKmDrqQVMBbowqDuKtWrHmyIo2UuHZd4
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA3MyBTYWx0ZWRfXxrhwA8CYprZB
 vKGX3tjxLSakCS26d24jEn+v17GvRyf7XaxpCcVt11YSvacPgP0k2J39uvqaBGLxSWgm/7ZdfyQ
 JTLQ9+s3T2PEYe46kwXAjjXed/U8EBU=
X-Authority-Analysis: v=2.4 cv=N9K8hG9B c=1 sm=1 tr=0 ts=6b1063b0 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=855S8uPTkML1Oy45N9_h:22
 a=VwQbUJbxAAAA:8 a=RUGQRKH_EixZywuEZssA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: sKmDrqQVMBbowqDuKtWrHmyIo2UuHZd4
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_04,2026-12-02_07,2025-10-01_01

> [Severity: Medium]
> Can a later action in the same rule move this skb to ingress with
> skb->decrypted still set?
>
> The skb then reaches TCP with decrypted set. On a kTLS socket using
> TLS_HW RX offload:
> ...
> Would the record then count as already decrypted and authenticated by
> the NIC, so software decryption and tag verification are skipped? If so,
> plaintext chosen by whoever controls the tc rule would be accepted as
> genuine TLS record data. That plaintext could be a frame built with
> AF_PACKET or rewritten with pedit.
> ...
> A later patch in the series, Documentation/networking/psp.rst, says such
> a packet is "delivered locally with skb->decrypted still set" and calls
> this unsupported. The kernel still doesn't prevent it, and the document
> doesn't cover the kTLS impact. The code is still the same at the end of
> the series.
>
> Reaching this needs all of the following:
>
>   - CAP_NET_ADMIN in the netns.
>   - A PSP association that the netns can access.
>   - PSP hardware.
>   - A kTLS HW RX socket in the same netns.

tl;dr - before this series, if an skb that originated from the network
had skb->decrypted set, then it definitely had been decrypted by the
device.

The new psp encap action sets skb->decrypted on egress, but the skb could
later be redirected to ingress.

Thus, you could now have an skb from the network which traverses
ingress -> egress -> ingress, and is delivered locally with
skb->decrypted set, but which had not, in fact, been decrypted by the
device. I reproduced this with CX7.

Note the previous discussion about egress-to-ingress redirect, here

 * https://lore.kernel.org/netdev/20261118182729.21bcf5f5@kernel.org

In this case, the concern is not about preventing cleartext leaks onto
the network (it can't cause that), but about preventing local delivery
of unauthenticated data.

I am going to address this by adding a new patch which drops packets
redirected from egress to ingress, by mirred or bpf, when a METADATA_PSP
dst is present.

-Todd

pw-bot: cr
