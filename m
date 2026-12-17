Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.230.202
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797531991;
	b=Yew66adjMHHjgqjJVCq+KWjdyiXm97DqFT7E1/FiQ0WqGWZrOTVzWwgQ1TuimQxgjNIk
	 /IRvbesIcWxyFH2YrRCq+7T8h7KdaiSP+WOiwQyfbmvcqCNt70J11fxEL6vt45UgDJr8b
	 HINLHhwHq1v+aoTCVdWlttGrviTCBps05QiGneAZVviU3cNKnIHLepuk8tgF7IWyCyi4t
	 lI2tpRZTsyjdS5cHtznHKS6zUoiXC3Nvo44xr743n4YoCSkjzQL5Bz2otHdyQ8VTpT/+W
	 oRWvgc+nAdPEGJOLJr1dEc0plzs7WWrAZb/fK0PT+vLDwK6F/cWuBDpGjc186Ctlgkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797531991;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=ZAHsSteCRfO+7aHNIfJb6r+aBa1+Ja/MamxsYhADz+s=;
	b=Yz0LSaT0rUZhqZiZkXrW5J8/fOJP1yTyHz5vhw3SKRCmULwfU+xsb3fedF7ofIa+RkuQ
	 MD3lg5Fa3tBC3ttsmib0w9MawaLorTFcXFtVMpB1BomVFEfg+FQzGjkzdIkVhvyJwq5xV
	 nOLknMknGP2IEPMVyyA7XIkr0mj+44gVBqKLCdilXp20Y4JifPcOBQN+E7KfhGT1QWHI3
	 XvRKX5L8BdaLplf0dDhyiFGmMdNugT6gwP+Pb2JMIInr/fADGRL48J8L6FUmk6QRjO58Z
	 TEZ0IC2e2QMqk/wHY0JSxxecmTlCyveYDw1fq+HqmkssDi+RJ/AMdSdV6c2MeWcW02g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LKtE3Tbv;
	arc=none smtp.remote-ip=74.125.230.202
Received: from mail-qk2-f10.google.com (mail-qk2-f10.google.com [74.125.230.202])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12B21606A331
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 18:26:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12B21606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LKtE3Tbv
Received: by mail-qk2-f10.google.com with SMTP id af79cd13be357-94d596d59d9so61913285a.0
        for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 10:26:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797531990; x=1798136790; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZAHsSteCRfO+7aHNIfJb6r+aBa1+Ja/MamxsYhADz+s=;
        b=LKtE3TbvVnN0aYLGbX37qPk79rsKQFaX1//EZugobbTmO9wQlsJFW9mFoK0I8yX12c
         NjUOrXURky4FAclWRZLzirGUhzzknJKvrVkcmM3N1zItu+Wdyr7fhp0cdfBTcTjy9FpA
         YBOjYk7p4Lcy6ccmJLz3UHoP3yrWBcANjHOV/blgPvwulYTjrMeBykFuPKcCM090OG7U
         q1/CT7uITK4H91dbw6E5aiyJGExlyBbarJkFD4R0nChBGkJ57eIAwIg2t+eBH0YHubxl
         +Iy01WmftgKapvHL+4xalNl/TxQ3UxShgzG453sNoz9Yg1ZHFI5GJ9DM6n1JFEiK1tS4
         6a1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797531990; x=1798136790;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZAHsSteCRfO+7aHNIfJb6r+aBa1+Ja/MamxsYhADz+s=;
        b=juM5cPLFM6DyTLxlzQFcZavlaoiQMGI3hEXrcQYYw9Hj1GrsYjg37x33wxzdML9ae6
         G5zqjCSLyNXNFUgcQ2/x3qPEqRj+cwyuC2Y5VdJZBuBQMvBAY6U5PHN7dd2X3jGU4Wn8
         p90Tlzft8mS08BU/TJLl/528s6+19mWAGqLVS9SLZNgDrfipiIQF1YiLqf/W58tc2Tlh
         MUtZb8WF59e2LEpW2Brph2UEI18FxkXBpIEO4OZPTfK412sItJSarOwRljXt7MXpNDbN
         tIDPzzfR9Xw3RhLc5o41LZ7A/ECigy2fiBFLMXc8JWQnlWJUgcOiOKRIzwhP/KrTlS0E
         xoCg==
X-Gm-Message-State: AB4q+uGFKL/UEVWFqgMIJ9cD/ue7TA0Zj2Nr+DYaJv9AjwcIxjKZmmy6
	SnRexsuqjTSxByBcgMa3Mxup0edYaZFnOOFo9Aj56wpkUu0LeFdltOcRmeaVvMs0Q9s=
X-Gm-Gg: AZFdTZfT2cY1FuAUTjjgmN82E8cpT7l2v8z8ZO3vX6pwC87NKaHi7hxN5r/YVA9seMp
	fXgVQWLySwBrX9tMyivkTP6lATuFFBikfLhlfhNgvkTeiLdY4kO0q1bZ/zYdpSz9opnztOoO+st
	2mB4weMpHD/gFZmxS+iJ64AwAK1V5ygkBgDPaAWyAwZ7zISE/gxfyJvJBBo33qF8zcejbeFHgNL
	HIsJTHXNaJw2vZNMm6hsUXpXKhBrMhpAGKpmAxwJum0BttkwPbW3X2VK5zL9r83zYs+PatLw6ZY
	bidKm2ygdxU2mPX8PV7pECJ99H0B/pi7nCmzByXHjrYaKUgO43vhSH+Pn2BQ755sA/60w7tvj5i
	BViAYWcF+3tk74zCM7utofkgpY1/Iv2wR8qN2qjYxX6gUKpUFTGTFwxssEyd/biTENtcE2AVWqK
	pKR4WNFTkMjYL7J7JNE0Tjp00JsUbFrrkJEYCQ0vPrZqip2kdJyag3+ZRYyvlhuMnH/i0rxQzS6
	2IfUF6r3CGRLDXTYJLOTYof/hSdL3DYuBzwA4NYD9rpkUz4CqJmkMPqFWbj5NnHDkL6HoCL6zca
	+xEjHCCmbZcDsF6r861M5nnR79tgbwmX/aR/keYkCbFVJGEfIN1QW0bgpSlU41GfXpA1RbyLSS6
	rxvDyg56WJnW8ueOGt1PD/X+pKNd6bllxTEuKHW7f/1dU2hS8UF3mpRtweQ==
X-Received: by 2002:a05:620a:a19a:20b0:94e:5de3:c8ec with SMTP id af79cd13be357-94f1394328bmr359271785a.71.1797531989909;
        Thu, 17 Dec 2026 10:26:29 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:72::])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3e554883sm470144685a.18.2026.12.17.10.26.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:26:29 -0800 (PST)
From: Kumar Kartikeya Dwivedi <memxor@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: bpf@vger.kernel.org
Subject: Re: [PATCH bpf-next v1 34/36] selftests/bpf: Test typed arena casts and registration
Date: Thu, 17 Dec 2026 19:26:28 +0100
Message-ID: <20261217182628.306128-8-memxor@gmail.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <sashiko-outbox-275823@kernel.org>
References: <cover.1797527075.git.memxor@gmail.com> <c06c0ee3942d8e6833abe05cd67680b59a529e41.1797527076.git.memxor@gmail.com> <sashiko-outbox-275823@kernel.org>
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

On Thu Dec 17, 2026 at 6:50 PM CET, sashiko-bot wrote:
> [...]
> Does calling typed_arena_setup() from verifier.c break permissive
> BPF_STRICT_BUILD=0 builds?

Yes, test_progs does not link when prog_tests/typed_arena.c fails to
compile. In v2 the declaration is weak, and the verifier test skips when
the function is missing.

> [...]
> Will verifier_typed_arena fail its __xlated checks when
> /proc/sys/net/core/bpf_jit_harden is set to 2?

Yes. v2 runs it with run_not_blinded(), as verifier_patch_list does.

> [...]
> Will these __xlated patterns fail once compiled with a clang that defines
> __BPF_FEATURE_ARENA_TYPE_CAST?

No. With a clang that has the builtin, test_progs, no_alu32 and cpuv4
all pass: the cast is r1 = arena_type_cast(r1, ...) followed by the
64-bit load, which LLVM does not narrow. The patterns do depend on the
register that the compiler picks, and can match any register if a later
clang picks another.

> [...]
> Should cast_arena_pointer() and cast_plain_copies_arena_pointer() be annotated
> with __skip_without_arena?

No. A clang without the arena address space cannot build the arena
selftests at all, since vmlinux.h and bpf_arena_common.h then declare
the arena kfuncs differently. For objects built by GCC, v2 skips the
whole test in typed_arena_setup().

> [...]
