Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797973133;
	b=vpvL2TaWxesp5Wq0gE9kLFH4itC/FBq6rwYIk0PdvuJv6wDbYb9ahsX6+heGbmrJcsgE
	 LuVkD3fIg+D1Y5mNMo/9JNCpAQh5ZjszvSo+hDv9Fod6qQ+4XJVqCKBsomeqvrdNwCp/3
	 3y/uxvH5X2R6vGjeEJGgo9yYHul2YYS5nkr8ARqVVsY5zllRmYdZu+xP3A8PZbN1bST3Q
	 PI39QJotu6zDUVmD5fq2MopTGZmBpkd118TYsGG5d/oiZaFi72cBg9etQSpwOmakAO5Ih
	 z7l/US+VTpW1Dwc44VnfzF3iBx1Lo1BjZK+3i3B395909cV+Yk+TVMsoyenxrf8RogQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797973133;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=wOX89abaI9ShWE3JetmOKuSxOVl9TcM8YL8+TmwiRkU=;
	b=tXw9byaSWh6uJ/jG9LemvXVdUN62ZH7bXKDLS2C0OxLEblXzEXlg13WiycMECN25JKTZ
	 uP7JH6ECpH8lcKy7hvGTcNcXcs0vsInGX2PLD/6WgZytSOa8oThStyPyaYz/NOJr20bWB
	 6IAuXEZ20MIbXtx24d8VcJ0sZip8wtHH2dhlUelLXFY/donxeYvkSv4ix2KIvzbkUNVCk
	 6nA9YA0tluS6Z/FaS1BH7mA97wyYs9jH+Y5yZERk33zCsRnRhHtBK1Sp0mlKRGMSTkLKJ
	 4xtgXgG74uef8K2MREp+gMTg89GdOMGPsNxSB2UDuzp7Gl53CWVzuoBPM0BNyUhkeTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dTPFzntm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0FAA606A333;
	Tue, 22 Dec 2026 20:58:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dTPFzntm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A5BC61F000D9;
	Tue, 22 Dec 2026 20:58:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797973133;
	bh=wOX89abaI9ShWE3JetmOKuSxOVl9TcM8YL8+TmwiRkU=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=dTPFzntmR07Af6QM/aAQU5nF65xy2xoM6845RqXndYVsLqz85wBc0s8SdTi1T6epc
	 4O8XGUYtf4LOXLffO9RsDVEnTVjOUvvtH1rmppxBXsatksvLUlYVcmt48kUI+pMsOf
	 5ux023I32BRdA5+GHPeGtwqC6bsJog4+Jamj8wd/hXkhFlOohGLmIPdjbBr6hJgFMd
	 ZBptQW08EYxX7wHGfaqfzVVEeokx18wtcRJ7Hj/QudgBLneU1xWsmE7gwQs/MLKYSb
	 ekaXXlQXrDmBLh5yo65XTFvTjn8FzqYcogIrO02EHLqFOmCT1ys1g+DTRleqyVdXQ6
	 4nWEd9nBEQS3w==
Content-Type: multipart/mixed; boundary="===============1046511804571981957=="
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <c99f41b52f1586afd7bfde2c13ddf09fdad20a3e151ff548471a56b004555241@mail.kernel.org>
In-Reply-To: <20261222001419.2966196-1-weihsu@google.com>
References: <20261222001419.2966196-1-weihsu@google.com>
Subject: Re: [PATCH] ARM: Enable 64-bit freelist cmpxchg for lockless SLUB
From: bot+bpf-ci@kernel.org
To: weihsu@google.com,linux@armlinux.org.uk,vbabka@kernel.org
Cc: harry@kernel.org,cl@gentwo.org,rientjes@google.com,roman.gushchin@linux.dev,hao.li@linux.dev,akpm@linux-foundation.org,linux-arm-kernel@lists.infradead.org,linux-mm@kvack.org,bpf@vger.kernel.org,linux-kernel@vger.kernel.org,weihsu@google.com,stable@vger.kernel.org,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Tue, 22 Dec 2026 20:58:51 +0000 (UTC)

--===============1046511804571981957==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> ARM: Enable 64-bit freelist cmpxchg for lockless SLUB

TL;DR: Nit only: the ARMv6K/AEABI condition is duplicated in cmpxchg.h and the
Kconfig select. The review suggests using !CONFIG_GENERIC_ATOMIC64 for both.
It says this isn't a bug.

> diff --git a/arch/arm/include/asm/cmpxchg.h b/arch/arm/include/asm/cmpxchg.h
> --- a/arch/arm/include/asm/cmpxchg.h
> +++ b/arch/arm/include/asm/cmpxchg.h

[ ... ]

> @@ -280,6 +280,10 @@ static inline unsigned long long __cmpxchg64(unsigned long long *ptr,
>  
>  #define arch_cmpxchg64_local(ptr, o, n) arch_cmpxchg64_relaxed((ptr), (o), (n))
>  
> +#if defined(CONFIG_CPU_32v6K) && !defined(CONFIG_CPU_V6) && defined(CONFIG_AEABI)
> +#define system_has_cmpxchg64()		1
> +#endif

This isn't a bug, but the commit message describes this condition as the
inverse of CONFIG_GENERIC_ATOMIC64, and the same condition is now written
out here and in the Kconfig select.

Could both the #if here and the select in arch/arm/Kconfig use
!CONFIG_GENERIC_ATOMIC64 instead?  asm/atomic.h already gates the ldrexd
atomic64 code with '#ifndef CONFIG_GENERIC_ATOMIC64'.


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/51162830483
--===============1046511804571981957==--
