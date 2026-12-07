Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796640719;
	b=gtlD/97CPadMm1jC2Ie1JUJFr61dc40BVPKLFfMtFSeHqHl8GnZJbieYObbrf69KJrr2
	 LrEWO03Xph0jzT1eUPT+IOoj95RbeDCwDwh8t7WoJpklnRIpfuWqrYBHOdZCo00H2zYa1
	 JKIwzTmaJB5C5Iu2F8Lsk8cxBIeWo8CD6qdhq/oqeki0WA+7WIf25lVcnR6Ni4SOdrBA6
	 wSW57SBHiFYKUZimb3FeGlDDPhXFQqSW2IF228swNHuE0a6szK/wKcvIBO6lr1WSLhkIT
	 NbmLCqcf5XsxmkggclY43jWjTPVkwZwgS5Zb2iYkIoHuo06w6E4wyExjxisscWoh9mQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796640719;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=ne+TjuIWNVkpJLVL9Tm9XsRN0aumOV3AonY0/+Zq4F4=;
	b=Ub5B6O72q5Tf4tR7NVgmz7zsAW+A2mxcrwwRbihCVIVACyHjrjvYbR53Um4Zdi4ZG68z
	 1gH2KLFTMF6J4DXtN7QNULEYn/7+fA9SlvEqCqYoXrSWrEcMW8DO3tOSHtwpsokeGlVsv
	 AqlXMy6H7MByZ4BJhO8WPDKub7I/m7OaNdVfgViPUq0AOh9uvBNO2Skj3azdYb54LejVt
	 iO26RbKDLjTI/kLLpn8ZANE315rAXLn3hxzDGUvUuVb7gblidWiCX+WAPM9uDRLq5XKho
	 sibSVRy8Wa/eE3aXXDiW09HuKYwaIWSXT0QftZ3/ZBncHsPK4/c8k5pmDoRJGu/EjDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.221.171
Received: from mail-vk1-f171.google.com (mail-vk1-f171.google.com [209.85.221.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 533FC606A31F
	for <bpf@vger.kernel.org>; Mon,  7 Dec 2026 10:51:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 533FC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-vk1-f171.google.com with SMTP id 71dfb90a1353d-5f0102a9f51so1657124e0c.3
        for <bpf@vger.kernel.org>; Mon, 07 Dec 2026 02:51:59 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796640718; x=1797245518;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ne+TjuIWNVkpJLVL9Tm9XsRN0aumOV3AonY0/+Zq4F4=;
        b=zSR7MKXiC2QevVSCKMn3JCzNOxmK4400qbSIpypdWgeo9w9Rz1p00EBxFA1p2Ncywl
         /z10ECdNFt0sryB4tGuEtuGcScbvwOgcWY1iZMjgPBLMa50FDK9BIE8EwTpalOWpdJDQ
         waqECTWwDNFL1ASQea4lIfsdgSuMwQRxrWC/1EoX7gpxTaySp670fTxbcasJjph82O5o
         6HN/bmjml3gjb04BnhOVaspLaYGVSUuMH0yOH2zb24xok84vyG35KSTPRoNAIG9A2X+m
         a1VNqKsk9paJLQlkkdlSZaEmTHBAus4k7yPq1XfmJZf+LI9HUA3Z8By0yoCwxCeUa/JR
         CvCw==
X-Forwarded-Encrypted: i=1; AL+hErH1ea9esD0jTJjDOiXLCwhzEvAbbRb+nLEJiEY46gEj1rMOH8ptcTBe/kd3MD8fW7fLjWs=@vger.kernel.org
X-Gm-Message-State: AB4q+uGSWCuJxWxu/fMZpU08HdVFV+rhg/UUjtmxIc6Ew0msTssc0Gsd
	CyvNgX5S0kDfYJJWa9k6yzVeo4GDkpiZA+YNwz+5HX3wJINQ3/TmndpWw8P/4YY2
X-Gm-Gg: AZFdTZfkL1FfGwYlzWfu3FH+R+m9UPJSH38gFPKY+a8eyFtGOk/jRFCiFriBUHSOJte
	inUyzdKc9DN6rHEP96cCEAAPKs+V001qc37iXZBL0Gm4UdNS0sayPpd32bndEFkKpMXMoy2WZmG
	1Fl5Nb1v+KrmHdBy2PjmD5305n6qyX6NAgpaT6Zrg/y2nUHCwJs6S15PTHHEqpTZWZKnJmxeB2D
	anKbwOy0vTJPYyH+s2t7kiLGLCLuOvFsFGijglETQ7IU4VmfZ5fp68XX5a751IYm3x25zoNz/eb
	a4hNRmLCorPhHhz3yYx91QMDxb4/SBlgtLOtsH2UJmJ5ybhPuy6AAad7Mi3GP6Gfqajh2U47OKH
	704C6xKF4XLUldOsKUNWCJJX7ccnqKbzt2P+PmSQSazoPjamMdTj8kUCCBlb7a8G9DxjbB9wD6r
	nBNXhjNwDFjP1asCM2coZN1tKVLdbmCiZ45MCCZKtSsVqdDEZKdGt+oNBqDeHgdvWgaZU9X9v6B
	nYjqmo1wJ+jiAOQC/xPCpP2KaURe9sUi0++QSSEsdGDTji0qw/3nyfM4/B5/3t6USKWHkfyN86i
	FarnVOqYNwSoFIVwejtiZzDkfZSfM4Xqw03pD3nupqareWD3+Y4d4YTvsJsVxxPdzg==
X-Received: by 2002:a05:6122:3121:b0:5ec:b6d7:9c86 with SMTP id 71dfb90a1353d-5f01d153c9fmr9489338e0c.18.1796640718275;
        Mon, 07 Dec 2026 02:51:58 -0800 (PST)
Received: from mail-ua1-f50.google.com (mail-ua1-f50.google.com. [209.85.222.50])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f01d3bf678sm5925015e0c.9.2026.12.07.02.51.57
        for <bpf@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 02:51:58 -0800 (PST)
Received: by mail-ua1-f50.google.com with SMTP id a1e0cc1a2514c-99e1408dc59so1390542241.0
        for <bpf@vger.kernel.org>; Mon, 07 Dec 2026 02:51:57 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGDmfb7lgVO+civrcJ9RYzxMFtNf/8NAnAh1Wb4oLD7vRCOIBP5MLZ2Keu8cNcRC6bESxk=@vger.kernel.org
X-Received: by 2002:a05:6122:4697:b0:5f0:d6f:75a with SMTP id
 71dfb90a1353d-5f01cdfb8d8mr8966818e0c.2.1796640717555; Mon, 07 Dec 2026
 02:51:57 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261116035907.4215-1-yangtiezhu@loongson.cn> <cd9c378d-fd48-facb-2190-9e7773f162c9@loongson.cn>
 <DNASQAL4SCCB.2FSZNY7167QWD@gmail.com> <143195c4-835b-3237-332a-21b0c1fb077f@loongson.cn>
 <DNCJ2HIRGUSU.19RJQE3WO4QTZ@gmail.com>
In-Reply-To: <DNCJ2HIRGUSU.19RJQE3WO4QTZ@gmail.com>
From: Geert Uytterhoeven <geert@linux-m68k.org>
Date: Mon, 7 Dec 2026 11:51:46 +0100
X-Gmail-Original-Message-ID: <CAMuHMdVcjiX=Ne7d64tVxXpaiC0wmJFFydV44m6LqjfoWOZ2nA@mail.gmail.com>
X-Gm-Features: Aa3M54o32lDIPv5r0nNfAZbqkxL4zHiipSW7B88aKTAonGRJ-O-KkkG1PW6AFVg
Message-ID: <CAMuHMdVcjiX=Ne7d64tVxXpaiC0wmJFFydV44m6LqjfoWOZ2nA@mail.gmail.com>
Subject: Re: [PATCH bpf-next v3 0/4] selftests/bpf: Handle unexpected failures
 on unsupported hardware
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>
Cc: Tiezhu Yang <yangtiezhu@loongson.cn>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, bpf@vger.kernel.org, loongarch@lists.linux.dev, 
	linux-kernel@vger.kernel.org, linux-riscv <linux-riscv@lists.infradead.org>
Content-Type: text/plain; charset="UTF-8"

Hi Alexei,

On Sat, 5 Dec 2026 at 05:51, Alexei Starovoitov
<alexei.starovoitov@gmail.com> wrote:
> On Wed, Dec 02, 2026 at 09:08 PM Tiezhu Yang <yangtiezhu@loongson.cn> wrote:
> > CONFIG_HAVE_EFFICIENT_UNALIGNED_ACCESS is not always set on arm,
> > loongarch, m68k and riscv:
>
> selftests/bpf/config.riscv64 has
> CONFIG_RISCV_EFFICIENT_UNALIGNED_ACCESS=y
> x86_64, aarch64, s390x and ppc64el select it always.
> So every config.<arch> of the selftests has it.

arch/riscv/Kconfig:

    config RISCV_EFFICIENT_UNALIGNED_ACCESS
         bool "Assume the system supports fast unaligned memory accesses"
         depends on NONPORTABLE

selftests/bpf/config.riscv64 indeed has:

    CONFIG_NONPORTABLE=y
    CONFIG_RISCV_EFFICIENT_UNALIGNED_ACCESS=y

hence it is not guaranteed to run on all RISC-V system...

Gr{oetje,eeting}s,

                        Geert

-- 
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                -- Linus Torvalds
