Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.230.129
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797542217;
	b=iZ92ot/Mv8hxFnktQmhr/FLGxar966RQhEW5Gq9aM+Ql+h7pOJxxrOtall1x43MgTaKM
	 firya8X7p+yQQJ4z6bsEDiIy0ozvs7LbyfFXHa4bjG4NPjSKXtn7/uY6YtMiq9gw7RIE5
	 ogto0OZarfoegYWQigG37okjAAywkFEUbeFgmfxoh6hoxSTurCu4R0Uu92+XYT/Y4yt8Y
	 0++WvTSzMxIY0s8IsHeWm4MgADO4mwzxL9hJE8n7K3L0FXgtPvb8+9LUuuRDL7OpEC8Hb
	 Nel/Q0P4VF8tzQ14n2LLlMILfBzwguYgGII/lAXqhw4XrDuyW0CAfi7tD5QtXO+FdCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797542217;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=jl8UsGRtd2R7m573z2uUmOf2+tG/QaP9oTPweKNZgkY=;
	b=gAxpvoAwYpFT7+hgINmDm2XpVH/+qJUr/pkpyGSum3MNXU/KI9MtqQ4vxgVqveoKgW6x
	 9T/d9Be2D55fjzFEmPqblVLCP+6zRb7MR8m7kdKY89UTosd5c4/G0RoxqodzQzeNfvTiq
	 gVJh9+erEp0/2oFUbntsziB6QaxeME/DD7fitPl0nr/vt7Jyu4Jrzlz7v9D3U4muKoydW
	 h4HU/Npvmh9dMIu8OfmNDOWTCDNjYVlsWEIolyakj22T2mvVpbPmCQKFXwG9dBaHjXYyC
	 MhDLim1tz2AzIK0w7oHPrpt8s27v2HN6qYG5nAJ4waGFy7NefPL/dcTdnOZCQZnWiMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="ZGwUet/S";
	arc=none smtp.remote-ip=74.125.230.129
Received: from mail-qv2-f1.google.com (mail-qv2-f1.google.com [74.125.230.129])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5950B606A329
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 21:16:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5950B606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZGwUet/S
Received: by mail-qv2-f1.google.com with SMTP id 6a1803df08f44-91b85af9aa7so9267026d6.0
        for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 13:16:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797542216; x=1798147016; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jl8UsGRtd2R7m573z2uUmOf2+tG/QaP9oTPweKNZgkY=;
        b=ZGwUet/SpgW2VMNQurJVAn7fXaKZ83leDQ/l/ql9jPzZklGC2Xn9IJi1vs0DJeIh1I
         5S0C5Xc4clHHOBqHBxP2F2X8vHZ7U9dlk3XI7Xjh6VPvj6FydGvYNoA1kJrvj7QOorFV
         K0+RqTNlRhPEZYmR/1Y18zXsByJiAjbsacdTTPUw6eu8q+Tl0QkaRJSEy1iefNOskYW0
         fEgEusjUPlKwNZUMG3iSnbg4L6maMt/JVfB9myAHBSaxUtS4kSZ8+Rbn4CJN9zfFboA0
         5nA6BDCBg9o6+AGL2u2UFPS2TNSvw8WIIwqn3KRqIMDGhSc75vkR49HNwZfnqYKWgY1/
         Ug6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797542216; x=1798147016;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jl8UsGRtd2R7m573z2uUmOf2+tG/QaP9oTPweKNZgkY=;
        b=gpJaR/q7AKAo449wLlwv75t6gicWLPKe7jt+O7LzNLNyLCBvNE5+37P70DA+pBm0zM
         Mg+2LIAaWHHSVM7nF2WCnTT8praKfAY4gpgcxILDVDM5SGhzYEQLTJK+rKGmoeP0s5Gr
         2gnHAoxYK6PjDvHvXUvJplxMp/y2VdRtbC7RXKZuYzAu8goIkZ4MtsWVFeNHMwT+DFM7
         zbNKBX30kfRjRSEBCsoRXnZVkKONFsGDJ7/MnL68/fa7/bwPjPKAEFdv/qRLy50Y2LtP
         0zLT8Gt5nPLwREHrN4fKidHSDEdryHy665LczWrTYSYSG7kNdCqyWyT2G3L7GgCy+Axt
         A+HQ==
X-Gm-Message-State: AB4q+uGWbJdmkjzv0qQT187c7xYJMScDJMTLB3zScTjR8XJTk5nAm5eh
	qxywy5XLS7py6Kfi6QKsiJNCuG6PW+bm5HJRDHxG3swkNHIBG3o5PCmg3iGw8jL9vUE=
X-Gm-Gg: AZFdTZeMzjV3q/ofoB8FFLzy3DjQR66ZfHBDta75GpWKHOfwXLgHNH1ZLRvqrz6jZya
	/tqdqKFRuyJtdomrQaGVeiDDGp+tRESVQI3AsgS1LGcFFIvb3F+Zt2D8l8BEoUuzZRgyXFAbyhC
	z2TnqdEfkKC6pdTLjOr+7hPJJwgMyRcbGngBII717F63esuNoTGQQRbFykgYsH7dSiN27Ta5J43
	TvNaE2yxbmFFY+0KshVgHVhCLN/ypDX4HigwJwoAbLP6BDRcKiC5P/peD9eyT/d9t67SngF3Ncw
	2cxFEj2HMwX98sWjWRYlc71tkBxKy6OGfeiDoV4ECtY/JzsI90FZXQUsD0NLdq6b3680cHeZtXF
	kO0MqXW/nXrPomFTldMLHuSkeRzzB+2sKzVyvuXjm3fGO24IjwucBK/0oC6A7aZvhLtYMDfzASq
	0lVxxhBpQ9UKEP2VgV/fI7aIT5ICy5I1VjdZPmR2+t5nZIurcTX2O+JXFKIFyc7q4bWVRsAvCS4
	6M+SBi8TQiVepqpLqBI6ar/+hSTnQg6ZaYy9hBlAw2sgkrOUsIljdnljRoQnNvq5zC34lGIe0dY
	nIevkT+M7LF6qzwNXxjl/u++C3k39Yfvc+V8/TYQD4011VkSEtpj7z6yicnIRt7Lnpx3X+P9+U7
	Yl0km1lZIDaID0WNort8c5ZwkH3asdR59WX83n075lV6iUsg7FTa5Ixs6XTdV4kqm0pAYkrnVs/
	gNlQ==
X-Received: by 2002:a05:6214:448c:b0:921:57fb:4bb4 with SMTP id 6a1803df08f44-9245338e506mr62351376d6.14.1797542216295;
        Thu, 17 Dec 2026 13:16:56 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:a::])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924357d190fsm53594166d6.9.2026.12.17.13.16.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 13:16:55 -0800 (PST)
From: Kumar Kartikeya Dwivedi <memxor@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: bpf@vger.kernel.org
Subject: Re: [PATCH bpf-next v1 07/36] bpf, arm64: Return to the landing pad of a call that faulted in arena
Date: Thu, 17 Dec 2026 22:16:55 +0100
Message-ID: <20261217211655.3274108-11-memxor@gmail.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <sashiko-outbox-275797@kernel.org>
References: <cover.1797527075.git.memxor@gmail.com> <8eadf527e098f0b2602291fca5fee9fa2fd9b84d.1797527075.git.memxor@gmail.com> <sashiko-outbox-275797@kernel.org>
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

On Thu Dec 17, 2026 at 6:40 PM CET, sashiko-bot wrote:
> [...]
> Can assembling pacia1716 here fail when inline asm defaults to armv8-a?

No. pacia1716 is in the hint space, and clang's integrated assembler
takes it at armv8-a. GNU as gets -Wa,-march=armv8.4-a or newer from
arch/arm64/Makefile. bpf_unwind_leave() in include/linux/bpf_unwind.h
already uses the instruction this way.

> [...]
> Can both WRITE_ONCE() calls here trigger false-positive KASAN splats?

No. The words are x30 in the registers that the fault saved and the
frame record of a function that is still running. KASAN_STACK poisons
the redzones around local variables, not frame records, and the kprobes
and ftrace code of arm64 writes the same words with checked stores. The
tracer scenarios run without a KASAN report on a kernel with
CONFIG_KASAN_STACK.

> [...]
