Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798443211;
	b=JC4UH9jJtqiGja9ZHHKmki8vbjmOkI8p+Z9qzY2z5Ax87BrCjzJJ30VQ5ogOFt6+hQTy
	 rjWNjZH4rqVQqKwKIWa7KfZXt2dNRh0vEnR04H3KvlG6NdNM5+Qms6p9mgLsZaLClJfSx
	 SlOjAQQVDYJbhRx4e6lCotxDwpjM2Sh1bweFMmxuK2lgOujWzIqy/+1uQ7nSLK3XAjmPT
	 yKzUf/M15eD7dWFYYLKawlZ8uRRONYALNMPYhnXORkB0R5MpOIDxVL7RRkmx/aCCjM52J
	 XUUbwK+0WwCeTJd2tBezIlvWoV6UOBRI9LRgdqvtmpNq0bMypomCbh12B8OJ+aZDJNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798443211;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=8eCVPjacsUVhx08t+UTyGBt/CmAZSXi5SjLtEF2Nedg=;
	b=zu7bqp/FBV6kd2AlZ0o0yn4qziqG+h8EAcm9thCh4XZEt1GqIYTro6Q0KgkS3cnPaNT2
	 B0I4RewddHUlKdLz5nqv5gba5D3UIbmiHwD5STyIpMuoUPRGu6IrHn8saTpTS2qIWiPdO
	 xUHDIzvhTfiiOL1V4xrNh210O8g6FJ7eta1PcAkiB0ZVxi0GDOB6bkAkTE1k+DLEdPREA
	 1oDE5IbRGAu56jClBBTZ1SSJ3YyP1Gwd56bL4hk4HPVc9rJKzOZo7mhABjEVyWaal7x2+
	 csKu4c2drCpb7W/W4mO7n7NntDRrEMoyiTs8CGHJ7nzaZFcLcf1Y6K8hhU/yq1HI2bQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Om+GLlOQ;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30BBA606A683
	for <bpf@vger.kernel.org>; Mon, 28 Dec 2026 07:33:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30BBA606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Om+GLlOQ
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4f1416dd8a2so2106135f8f.3
        for <bpf@vger.kernel.org>; Sun, 27 Dec 2026 23:33:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798443209; x=1799048009; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8eCVPjacsUVhx08t+UTyGBt/CmAZSXi5SjLtEF2Nedg=;
        b=Om+GLlOQJS9ab4ERmafqBdICyJAkBQ73zLCE8yX03rBni22fpbeMFM4hpvewggKn6o
         KzGx25r2HjMQqodF5ludiztgSmqQ0mhS+wa6WPqCir9eHaMkKxmJAQm+yyOCd95WUnP0
         Lb3sTHrtyqgFhSxEDmc8UkG0o8mepcM41Hp5/kQnoMPK7bhNAUjzCvBsS7znPLGYQ/hW
         OSSqvmjU5E1p7e/jIL43Fui7RdYpHaO1vuNZ9/CmFdU755KK5fSUiPiPlNym3DIvLN6X
         a/uxegnbRF8qCeAMFZv8VpWTmzhFyqMTlV+25cEkT+GYmxz5ab6X+F28f/UMeIMF/tvx
         UmjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798443209; x=1799048009;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8eCVPjacsUVhx08t+UTyGBt/CmAZSXi5SjLtEF2Nedg=;
        b=QoB+Iboy3IzgY0CX8h2ahhHTan469WK2rbI1Wdsz4ypnSodVyzT6rPkQjEUkMr2HPl
         49ZuMjCbWW6hvKE5a1oiV2hPws4fQyC/5KDXwNjp/uG8VXB2PTkpp/V1gZPBEBfu+P7n
         H1n1TWG7u9ZorPy4O1MQ5rSfadNQCtVlyEBC6YiCZQQodJt7dJtQgmx8cURmPGa8AzPx
         ZuR9GhEOxWqHUqQv+X3IS0L83OlExlr1Y/6Vgzk85CC7N6CG4sDMKEx3x8hyO4K4NImA
         DBFB2Evc6ZgcyOGqlk8i600EUyDNcVJLHp2C2OklPpvR78O+nCVdJXWisrRb88fcfurK
         J0rg==
X-Forwarded-Encrypted: i=1; AL+hErF/WB7rsFG36dK9xnxhTxNLL46xJaRRxvro2kHei8/EI5JaCweIinm2wVsD6VIHuK4lm9I=@vger.kernel.org
X-Gm-Message-State: AB4q+uE/49wl6QUg0ZyFbbG7uvouJwV2BXmRz92kTrMu8bd+kkrX9kRi
	nYNO4NxJvs7F5qaZCG5Rg/TRn1kC18pTqI8GRwo2Decrsm8GSs5kZ6QM
X-Gm-Gg: AZFdTZeaZmvr0lpzTdAcGIVFbu4Wf67J4aOvAeCO2eSofjkSZ46OGxAeFbmVkweb2Ik
	gG3B8ZGE58yf715z99lkwRSLB/TIwsHFQHd6PAmTiPorFNDPvpJtOLwEbrMnSGRfGZqkJKEliLz
	Ef8qzlaraiqNGsQC4TkpV6N+ARgyFi53OejgvyXkdfcWN3r3gNJIQ6KSQWhAdvfEaMGVpskflz/
	TwCyWoIw/A3he5uKsMmt8U/9n0q1HonUGiHp6MiLxaFpcilDcvCL41pEBJH6dVV4TgNcW1n+7nA
	PkCFbRLHO/C1UR+CHC1pjy2EHnr+XGZZAjhgpydIoQ7jf7oebNfy9pz5G3Jf9MqmzZFNI8+7QdP
	ODjMM2z1oM3Unq2RnG5Jlu+lmJzYQGb/nUtG0GIRwP1xNb9tGK0ZgYirpAo2KKr86UUnOiklBlJ
	E624mOoVyYNF9311+jNVJrbVFTEE88Pcmfq/1XTTxeok8nO33e7FXl7dZ+Ijqy+52KefMSvklWE
	Nuywynz9BOJyVSbPkUvAGjg21KvLUaAAkgmV2rVLRM2RrrIcvqPOzLc+4nf58o9hxF3uZxR/PLq
	tQeusPXsQg6+2qPlpsN/CS3Hn8bj1EhbmU+KYuD1kavWC/9kgqxQ14SYUcvXDJgT9RhbqtVMQJy
	ZnFuD85ZJV2dRmSIFjp7QUuv1nkIVjE89+zE18rqSr0cfARTJAEsRe4NWNZNHn9ZY7eZuIfJxCe
	kcwWJaxUxkC9bqnUXT1+P7aQlqM3tv4AHmkgJ7cbrj2W9KMNzdSAdKw15zfOwZUqRrB0qomAC4A
	D8XKuqtA8bmG7ToDjlgW+I=
X-Received: by 2002:a5d:5d82:0:b0:4ef:9595:62bb with SMTP id ffacd0b85a97d-4f00def14f7mr31730108f8f.32.1798443209388;
        Sun, 27 Dec 2026 23:33:29 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-a031-d5f9-01fd-ca52.ipv6.o2.cz. [2a00:1028:8388:a84e:a031:d5f9:1fd:ca52])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f135d086desm36545219f8f.32.2026.12.27.23.33.28
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 27 Dec 2026 23:33:29 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: Sasha Levin <sashal@kernel.org>
Cc: stable@vger.kernel.org,
	patches@lists.linux.dev,
	Nicholas Dudar <main.kalliope@gmail.com>,
	Johan Almbladh <johan.almbladh@anyfinetworks.com>,
	Alexei Starovoitov <ast@kernel.org>,
	daniel@iogearbox.net,
	andrii@kernel.org,
	paulburton@kernel.org,
	tsbogend@alpha.franken.de,
	bpf@vger.kernel.org,
	linux-mips@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH AUTOSEL 7.3-6.1] bpf, mips: Add JIT support for unconditional BSWAP
Date: Mon, 28 Dec 2026 08:33:27 +0100
Message-ID: <20261228073327.52639-1-pepe.schlehofer@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261221171316.1184659-170-sashal@kernel.org>
References: <20261221171316.1184659-1-sashal@kernel.org> <20261221171316.1184659-170-sashal@kernel.org>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Mon, Dec 21, 2026 at 11:51:25AM -0500, Sasha Levin wrote:
> [ Upstream commit 89d8e19811f2b18c273fe4056d193e82afaa6e1a ]

Hi Sasha,

could you please queue these five commits for 6.6 and newer, in this
order, before this patch and "bpf, mips: Add JIT support for JMP32_JA"?

a2710072ddec ("bpf, mips: Factor out div/mod emission helpers")
668508db5ecb ("MIPS: uasm: Add signed div/mod and sign-extension emitters")
47c26a8570d1 ("bpf, mips: Add support for BPF_SDIV and BPF_SMOD")
86187bd3cd5a ("bpf, mips: Factor register moves into helpers")
07ebb8c386d3 ("bpf, mips: Add support for BPF_MOVSX in the JITs")

The MIPS JIT silently emits unsigned operations for SDIV/SMOD and
plain moves for MOVSX, producing wrong results.

All seven patches apply cleanly to 6.6.166, 6.12.123, 6.18.71 and 7.3.11.

I ran test_bpf with the JIT enabled on 6.6.159, 6.12.122, 6.18.68 and
7.3.10 in QEMU (Malta, 32-bit BE and 64-bit LE). Without these five
commits, 11 to 19 tests returned wrong results. With all seven, none did.

On 6.6, I used lib/test_bpf.c from 6.12 with the missing macros added.
Three MEMSX tests still fail due to the lack of interpreter fallback
for unsupported instructions on 6.6.

Thanks,
Josef
