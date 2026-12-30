Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798662122;
	b=O4eFiCzqMZdKQKRcJsUp+s8qsz0muFif4jiweqj/bofQ6pYXPBH3qjq496Ds+QmlImTE
	 lRjOyTJPahK7RO6g/A2W/aMEcy+zC0eh/x+jkRlI40opbaIixoltrW8oOSmdMJbEobtuq
	 /aR5bCL7Pkz+znfN+sK9iG/rddkOB2BW3uC34A0I7X09+UwRor2riwAcARdPLgZHZY8kN
	 2NE0e0g6SbxGsijlMIPvbcE8CNnY0Gw9eCTbVXZ2m6DOC48aep4VDPzWu0Ehpf2qbHvP4
	 21RnERhJeDqKBc+eiVFyec9PHtc3dZDREhSk1VMpJ9QBX4Vpk/bUgnM+CGe6OwK+02w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798662122;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=h6VPsd9ua9anKhLtE47bmEb+P1T5FjikfJ9L8UOsu2I=;
	b=Ay5ggaMEkKgozdluK9iGwk+xJ8/Q1I54MRe2ghsCYqjPuUybKFBYEDFoM0fyes+sLBk+
	 tqoYz6ouPrVIyOnvH1ITA0Hb5MqP7wVzq2S5ruHUIkgWTqhfJ8fxLTu97FTHkb+oAYA+z
	 DLOc74dzfFtj0Q3fSqn+GSoj7oKD+cGDCdT+tsa38JTQqk+5qV1F7zoITGCM1z8QlTHis
	 5xwRTvBvJpB2QcgdGH+QXWKScz77ESkPYrEuq28epxyYD8d13TSsLKiOjIcERDYv/Enmh
	 6qePLwOZnt7RXDfSJndwUK0Lc5sEiUySYumrdmkNSD0IIpx57QQVDEotzt3QQt2UeqA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YXVmb6Dg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89B68606A683
	for <bpf@vger.kernel.org>; Wed, 30 Dec 2026 20:22:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89B68606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YXVmb6Dg
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c559930c761so961914266b.2
        for <bpf@vger.kernel.org>; Wed, 30 Dec 2026 12:22:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798662121; cv=none;
        d=google.com; s=arc-20260327;
        b=D4P71s0GLXX/5Gib4Rx4F3EDzlGO0WgjTSD+BVgwB7dDrfDxwx7raIKVtzcyWM4CCC
         iF5UjZR4ZbdNYX1iMDoVKV+oGexjJnh4nKxg8RswecVuc3j3ZliDkJw2grzy85yYMp4u
         mXC8LxwxzyOT73y5AO1REf/JJ5i7ZwhZsgWEv23Pfu/7IS0IisVm9HDIJVTsMt3a2hyd
         TMUOaD0MBSDSNw0zk4FwiRFJLmeIM/EvzMKExZe9dDtOKCBhqPIvBJVWQ8m8eM4+hCm1
         htinUu8oclmyxKWGrq8wgTgddV+1B3HLxzCZgmtSZlfSGEAJElgVvPH3/hReo6wn6eMV
         4boA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=h6VPsd9ua9anKhLtE47bmEb+P1T5FjikfJ9L8UOsu2I=;
        fh=bG3L2/XMf0lbr1R1zf3GMnta9+8FNqsB1b8fgw1qgqg=;
        b=jXBTN6OaLzbJBbOczILO6G8jI6vEx15JD20Zj+uA8Gc6trkLodbZfOG5tEKqeMsJWr
         cvSqnNQhz+/tEYr5U0CNPcbjxq3Zw7ChX16Gj7Lhwg3aK2u8s9u9H8dGHWsKMtAAshZq
         ceqAxAzXTCE6K2fZTtUyTjBi5n7PcOXZkcN93i7bsTLSfcc0eLoncT9xMjrTNaBEnL7k
         o6YlgDKOkWp8AwyNeaUT8/NMdN5ZuaHMrVuDMwBPH5/srWe0tFOPXjHV0PWClQ8kBJqc
         7CN6OKp+VB/h50vbqRyUxf42r9hia+/Zl4QeDo2F5b+C41N/BNXmfkQZ1fZoHyIrTh9y
         UnEQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798662121; x=1799266921; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=h6VPsd9ua9anKhLtE47bmEb+P1T5FjikfJ9L8UOsu2I=;
        b=YXVmb6DgwLFpuF70tdq7oJEfFIUpma3rOftszQLBV8aDR/4idOxSXMgG9uSi9YxT8k
         r4mhUddDiIZIGEX3zz+TVWRuydcOK7UBNdN2NexvNnjZSI5pl3QG+guB4qS6RsQsq9mX
         v1UlWeVdJOfhBkbo0ebdtZmqdKgxyVQqPjOSvDZwY7mrHERLVC9HYQTEC7eszKadQ5nF
         UuI5ZVFFz21l7WDdJGExtEg+8f1xIk5vY2anGQzvyQB9vr1U0qPNCFcpMu/nfs9eO61l
         NT5+uj0unsaYGHYRlaGc2KsDZ/SXEKrR8UCGzwlYhvopbSAOHTKRbzbQdSNg3RHqaiRY
         EtVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798662121; x=1799266921;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=h6VPsd9ua9anKhLtE47bmEb+P1T5FjikfJ9L8UOsu2I=;
        b=cp9+dzWrTpuYRTSzuv+35FcMtvIyp4BDF4z6tVGzqv/6DVAQmFmGuJIbgNhw+UVvqH
         Rd9ktOo8W89OMLSJE21daHm8FizxAO/9g4WQY/K7NNGu8MhuNPDELvKCRypcxUvIKSRr
         yW/woXrMuRLz+JhNEcHBCEJcVRvc+K650mEC8zF5zEORXX/OQfDEMaLtNIYjCrKr72a3
         IUy/xThwknssQy9RlEOV2jU4qjRpFwUr5XUbKFrlFLQ0gpGMzXrEL1EsYCGMnACuBlqV
         cJisuEu/FUTInTy21rkl3MmUOo7jjpvbXbnT+cecmMpou13YYIxiDmbCBrVTywduXwtF
         IVAw==
X-Forwarded-Encrypted: i=1; AL+hErGKUJ/Kg4Skd5Uo4+oCGy0482CHekutVUBLvHpdkWBz7Sw1Pj5sqHzyy53XDhuu0P3riNQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGYs0zoipMtoRi0B8/Cok2OjfKDrvOhb1RlfoBKEyQH/1fsg5DI
	StE28ekKsUgzQDovlwDHUH7s/T3JWROKy//8lUaTuWaWGJtyGSzkUDjAotdN6S2vjp/iHxaCpps
	WfuSTfc5awG3pMB51FjxIlBtvKU4CI7E=
X-Gm-Gg: AZFdTZeSN+GqCuxr2tM4jc+zch7gQjEjDcJJWMq1hK94PZknb4u7tcHAUlqgE3hTsLK
	qAR6i6ITwi3CmgDY07otlJ+gl12P7eLGtjHbT7qQTrO3vM9QDn1Tfu5joZcLDtBGdcuH1QM1o3V
	A6uPDjWPw4h3/lII58oaI64cejuyiE0B0Qv8tGlf464TU2yxRKNfCMJZ5DGlx7MXBvM5weD0+cN
	O2pnunBS/F3dacRh+bgnF5CVJmF+Y2/HtZZL5F2dc9xlMRCQjyJqSEfcwJZKLXZ8p+9GnFBeoEk
	oVL9IRnKfCvlDF1MGpmTw74iWCUo77NfQW04xcRa68ItXlIwC3jcSQRyy67QjLNvW5lxlG9jPSI
	1cjWlisx/l+LSpAw5QHVkAb8KZ8Q+NbZZiq6KyYqJJrc3KdrU28pFoe9Bnw==
X-Received: by 2002:a17:907:7b91:b0:c52:58d6:d69d with SMTP id
 a640c23a62f3a-c59ea937367mr1580471566b.39.1798662120640; Wed, 30 Dec 2026
 12:22:00 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261228120155.58498-1-pepe.schlehofer@gmail.com> <20261228120155.58498-3-pepe.schlehofer@gmail.com>
In-Reply-To: <20261228120155.58498-3-pepe.schlehofer@gmail.com>
From: Nicholas Dudar <main.kalliope@gmail.com>
Date: Wed, 30 Dec 2026 15:21:48 -0500
X-Gm-Features: Aa3M54pqomoVTEjQuPaMynsqzi_53YsB8sAbwIxRGrb1_q0t173a14m98o04ARs
Message-ID: <CAJZwKki9zPOJOxJPaf9pa0aoHb-fgrG-WK6hST7dNzm+A_+3_A@mail.gmail.com>
Subject: Re: [PATCH bpf 2/3] bpf, mips: Do not use gp as a temporary register
 in the 32-bit JIT
To: Josef Schlehofer <pepe.schlehofer@gmail.com>
Cc: Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Johan Almbladh <johan.almbladh@anyfinetworks.com>, 
	Paul Burton <paulburton@kernel.org>, Thomas Bogendoerfer <tsbogend@alpha.franken.de>, 
	Eduard Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>, 
	Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	"Maciej W . Rozycki" <macro@orcam.me.uk>, bpf@vger.kernel.org, linux-mips@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Mon, 28 Dec 2026 13:01:54 +0100, Josef Schlehofer wrote:
> The 32-bit JIT uses the gp register for one half of BPF_REG_AX and
> restores it only in the epilogue. But the kernel keeps the pointer to the
> current thread_info in gp.
[...]
> Use the ra register instead. The JIT already saves and restores ra when a
> program changes it, and nothing needs BPF_REG_AX after a call.

I tested this patch on its own, on the bpf tree at 204d9a62039b, with
./test_progs -t jit_insns under QEMU 10.0.13 (-M malta -cpu 24Kf), on
32-bit little-endian and big-endian kernels with
CONFIG_BPF_JIT_ALWAYS_ON.

Without it (7.4.0-g204d9a62039b), both guests stop in jit_insns/alu_reg.
The last console lines are:

  batch_flush:PASS:alu64_mod_x magnitudes 0 nsec
  load_prog:PASS:alu64_sdiv_x magnitudes: load 512 cases 0 nsec

With the stalling subtests skipped, they stop again at the start of
jit_insns_blinded.

With it (7.4.0-g5dcb88ff3df8), nothing is skipped and both guests run to
the end:

  #204/5   jit_insns/alu_reg:OK
  #204/8   jit_insns/alu_reg_pairs:OK
  #204/9   jit_insns/alu_edges:OK
  #204/14  jit_insns/xadd_chain:OK
  #205/3   jit_insns_blinded/alu_edges:OK
  #205/6   jit_insns_blinded/xadd_chain:OK

The same 11 jit_insns subtests fail with and without the patch (arena,
calls, tail calls, atomics, sign-extending loads), so the test as a
whole still reports FAIL.

Patches 1/3 and 3/3 only affect CPUs older than MIPS32, so the tag is
for this patch only.

Claude Mythos 5.2 assisted with this test.

Tested-by: Nicholas Dudar <main.kalliope@gmail.com> # QEMU Malta, 32-bit
