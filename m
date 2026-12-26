Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798326442;
	b=snoxkllSNpqOAdZAmcly8pCXc522MLuNzzR4ANVMNo2v37z6oekWvrT+F4WsOrmDsHug
	 6IA/m0EjJAyAOzXXhCi/zxYqIbvsc9ZBsQZpGWSM03+JffSWWiTE3zMQJ2L8zKgIWB3Sb
	 f0XCu8PpGc7Szsh+m5sM4ejUP9G0Awa3Zy0+S+xDTE1ThorWeS7IzooeAAL6xeyJ+VIVo
	 r/wosKEpDnn9fYLSwiig4u2OPTMbK5ZEGTxNXgvZNAfL2/cW6n0+MOkg/PoxNxfLD8dFM
	 R6FKQXNF0/bbvCdsepnRIijB6FiXEiPk6OzTWXqKCtkksXoJoA7iNhYKgiCb/quOCBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798326442;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=TIxvS4ngk+HNlK9IgiB4RM1+PfR1D6B+sCMi2mq9CzU=;
	b=TR5foXZAe0wlFpoWGyqCVNAzu+uWoaoY6H6CV8cbLhDWUNWbVI5TyXGbpMuzfPXwUfzz
	 osK+UoqV361rf7cVi+a/ZX5IchRnh1kyocjfslUc7OEL0DSVmen7vG6PGX/5W9w6ERZD2
	 tpG4i53kLEPyDyg8w+vUFFIU4MEPp9lXn8Esx8yZ/jGS4bhE756V76eNSM9WFD1xHPIK2
	 SEYlJqoLqKeE2rFmLWMMiR4cgQRZ0iKpmv7RZ74MRo5UfIqLKKn4BHwDAgQ85R7bYwEd5
	 liJQiUfUvZeZ7nSWRW1SwX4EQmOjl5O/iG/BZRI2/8458jpaS6h9sSm+pnGcGlY3CoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sebastiandrazsky.com;
	spf=pass smtp.mailfrom=sebastiandrazsky.com;
	dkim=pass header.d=sebastiandrazsky.com header.i=@sebastiandrazsky.com header.a=rsa-sha256 header.s=google header.b=PoD5Q8Rw;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3795F606A320
	for <bpf@vger.kernel.org>; Sat, 26 Dec 2026 23:07:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3795F606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=sebastiandrazsky.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sebastiandrazsky.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sebastiandrazsky.com header.i=@sebastiandrazsky.com header.a=rsa-sha256 header.s=google header.b=PoD5Q8Rw
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4f154008758so1390152f8f.0
        for <bpf@vger.kernel.org>; Sat, 26 Dec 2026 15:07:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sebastiandrazsky.com; s=google; t=1798326441; x=1798931241; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TIxvS4ngk+HNlK9IgiB4RM1+PfR1D6B+sCMi2mq9CzU=;
        b=PoD5Q8RwHDoS4zIYZBZX+LzcY6HFy3bCJ2QtxFat4xiQalCJVaZRJP7ZeKcX0GSUXE
         8rnuueWS5zsAPLLBfBVfSdlKUNtJgF65u01/ikn9r2y0+vtCdX/cGHb9rQsr4E0Q3nFj
         32H7mf8H9XUIrB5iGu6DY+X9sFim8l3FNLjZl3zuyhKaIyhOn1NhCDDVWEJe4PRfJiPu
         TzrIdmcGXODasirInajAiK8oPb6NotlKBvkzkSJJHWBz7c58neiS7ZTzQAqFqmxrKtrU
         NfcryB1AEG4m6EpVY1WBp8coW3laFSAcCMiNKQllejZ2wKEHMsF24VO+xxfqYzlJ22N+
         8Oag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798326441; x=1798931241;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TIxvS4ngk+HNlK9IgiB4RM1+PfR1D6B+sCMi2mq9CzU=;
        b=cfCcO7dcdNPcPFQ368VFiO0cUB9KAdhTVxmVmvgZmBLenxRMGCtrdzBqg6KJhMFO/c
         lh+0SOT5hvMwjGqTBecVDeq43M0xq+8revkl+m+oSN8xdojUslRzXCI5fXvSypavaVAV
         Ibt9JeNlGvQrO6YnyZPwoNIikI6cQKgj5aJidQQgMkIBnfOVTq/FrBv16ut0PyF3BaQY
         1sK2lzaKvALyrV+bC0RvDWCXkRCMa7LCpMereEYNFPXYt+NeNvCKHdMcTQkIxiPoDhrO
         qrc66pnxwQF8eKyF/pl5zaiDYpbijMADrrQf9lKUhSpG3RmKIJUU9NElJ8KqesJrCRiI
         j3bw==
X-Gm-Message-State: AB4q+uFlZ/SPYg6lb7L0iKmTkk2wSD2bgMjyX2xEwEZym4fNgysDFsav
	ayUklKWFMLF6m/gR3C4P58+Uvo/8ItMqQd3NEy6lyiYNGE6BL2w87+duX3mIF4qcIqAHbIst82w
	CJCGGauq4U9g=
X-Gm-Gg: AZFdTZffIWS15HfgZjheKmZ5xnHiTWybYWmcBJ9c2b6up8NjzXzzb2wCAdBCuCOotM/
	eyMrZL0GZPOul0JtSHdXUS4DAEewNsvAFCNx47HWjM+MvqoNiYu2S+dwBDkcNu4x78nHuh2h7T7
	eMRoCNYDoGKJs/57hHq6FJG8bfo8HVb5AA4PykDR2YuQk+zPkeOdAsh8M/ywTCtFshFyZOdsjXx
	LFLU3d9tZ2D4FAAxdu4HSe0ak4G7FnmwBIm7vBFphxtPYx9Hytm5l7jnFy8+prDCfnB9rQnCl3q
	uKknTq3P9zlXJ5n5ssDwHsJXLBFZB1+z8xEPi6yX6oDZN56H/jsmw06pL0PES+qR0rMAyuRDDVZ
	u9PhVnNXPE6lDEd+3ev3AW9wNHOJlR41JVtoe7EwZ//TFnW4t+GfEw8JBwADL3jM9P3LK48b7WY
	cR1bk2JZAsb2wXu0fqXrU4XUH26+RkauoHIUsTkwDDBZkE8yLKeZo3kbzTy+ATo50JvfdMrDE/3
	8mOiYGm30zVAAbuwfWLohEnFJgl4LPOW1iuzxwbKS1Ukq4j3jK4WjETfHeYkMwp8FTDsK8EKKav
	SE5B8NToj/XTdb0k8L9FLlZX1FJxD0A5byE0SJNLAOr9EKu0XOmnq/kvQLyWHMD5PiMLDHy09AV
	h8l5XTRqdaP3TdX/M5ZFZJ+YKO4atuiHomDQoCpis3JuWmGluQKFa6TEUCJyzq2qe8sTeGcsHdj
	poWJC/z0vaPWRmKmg7EptVXMmPyzViqXzX6Rqh3ijCEp+Fr79Ku+rv5PBHQgJtQTHiGdB7uNO7A
	EOaCrJfo0hrmmWfYFjKpxuj4Pfj5L48lIFJ6y6tMjTwqJ0I
X-Received: by 2002:a05:6000:2381:b0:492:7efe:3fc4 with SMTP id ffacd0b85a97d-4f00dc014d8mr24725848f8f.21.1798326440641;
        Sat, 26 Dec 2026 15:07:20 -0800 (PST)
Received: from localhost.localdomain (h082218055176.host.wavenet.at. [82.218.55.176])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f01653ea71sm31792301f8f.13.2026.12.26.15.07.18
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 26 Dec 2026 15:07:19 -0800 (PST)
From: Sebastian Drazsky <sebastian@sebastiandrazsky.com>
To: sashiko-reviews@lists.linux.dev
Cc: bpf@vger.kernel.org
Subject: Re: [PATCH bpf-next v2 11/15] bpf: Track the length of the packet in the equations
Date: Sun, 27 Dec 2026 00:07:17 +0100
Message-ID: <20261226230717.41959-1-sebastian@sebastiandrazsky.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <sashiko-outbox-288985@kernel.org>
References: <20261226132126.95296-1-sebastian@sebastiandrazsky.com> <20261226132126.95296-12-sebastian@sebastiandrazsky.com> <sashiko-outbox-288985@kernel.org>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Sat, 26 Dec 2026, sashiko-bot@kernel.org wrote:
> Can a packet pointer on 64-bit LoongArch still wrap 2^64 within
> MAX_PKT_PTR_OFF (MAX_PACKET_OFF = 64 KB)?

Yes, with 4K pages, KFENCE, no KASAN and 1536 of the 65535 values that
CONFIG_KFENCE_NUM_OBJECTS can have. In my answer to the review of v1 I had
counted 1280, only for data at the start of a page. With the default of 255
the last object is 2 MB below the end, and with larger pages 64K cannot
wrap.

I also wrote there that the series relies on nothing beyond the limit that
the verifier has today. That was wrong. The limit is the same, but the
series takes more from such a jump: bounds of numbers, such as
data_end - data, or x after a jump on data + x.

So in v3 the limit for these bounds will be 8K on LoongArch with KFENCE and
4K pages. At least 12 KB are behind the last object there. With this limit
on x86, 819 of the small selftests pass and 67 are skipped, most of them
loops that only data_end stops. LoongArch skips the same ones. The code
compiles for LoongArch, but I did not run anything there.

> Can pkt_len_has_number() and forget_pkt_len_after_trip() cause quadratic
> scans and inflate env->cost on peeled loop backedges?

In the worst case yes, but the tables have a limit, and the functions mostly
return before the scan. They cost nothing in 4136 loads of bcc, cilium,
sched_ext and tetragon, and 0.0004% of the cost in the tests of the series.
I tried one pass with marks, and only packet pointers in the second
function. That costs a little more in the tests, because it always goes
through all registers. A program made to hit this, with 45 packet pointers,
is refused anyway and pays 4.1% of its cost for it. With the marks its cost
is 2.2% lower, but the kernel runs 558.0 million instructions instead of
553.8 million. So I leave it.
