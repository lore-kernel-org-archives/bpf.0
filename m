Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798565373;
	b=H8qlUPgZO3Kp+2WhW0Frf6525jJPB1OlPe3T4n/ti0qPFrYHqo10tgZAmgTrGp6fdFCg
	 5+I+OUY0Sbs1RSfKd9+T8QAhtFL35JK/kOXIIfYvJj9XHMbvke1ebTFOx4kH+p6uXcJN5
	 FY/lR67rrwwWFHm+ylINhrJBJyU2KoaBl4Sdjw6BCenYRVfpkaqvrVPb9dj0jwVqxb3Ux
	 9C011ScqmULsxqhJVIlgtzo3vu3g5znArbCcoQDmv5uOxAJy9fQs2VjvuNSn3FisCzAYq
	 BHD3ZQWuDeHMT5F41rLJh3WzbHAfuk16mkZLYLmppMEJ3ryxHE1FI9uOeou14hzSmjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798565373;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=9eIUbfewooyP2azTTqdV28viOd18ZKcHbffQTJmLIkY=;
	b=JFwhbKbWW63YTBWYXPizMwNTq4rEHwF9Gu5eUSOrXA4xWw+Y6rCdTb4lGEwJg2BESnip
	 Wn0QFFFbiiZ10F3sgld/iIAr6F9vG45DbAjfZ1lDkdP7pAySopiLhX9/vgT1BaCyBLUD2
	 12oSsbhqndDNnCVMaeKTJbOqJ2/s/WZFtHOlkEz2FoNiIKHR5QGbFZDmde9HU3lO5GWfA
	 4YsyxlBM3w1t7xYp7h2fwL64vkVpCiE6o92TYj3ukFbyVS/i6jOP5xih9Pf9h3Hw0Qnvb
	 mNQ+CsHB0vcZFy50/nLPUnQTidlM5AngTelmpC1gv9HykVRTyUz0Haw1i/044JPUpZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IguqwGGC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8D79606A31F;
	Tue, 29 Dec 2026 17:29:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IguqwGGC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C1D511F000D9;
	Tue, 29 Dec 2026 17:29:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798565373;
	bh=9eIUbfewooyP2azTTqdV28viOd18ZKcHbffQTJmLIkY=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=IguqwGGCXuz3Hfo5DY0550/ryuzf2DzQHTryrPaixpnLd//b58m1XdLmVnXdOsa4Q
	 K+5Hpkh4ultkWB/98+eyH+KpQfGWyPz09Atd50XAYMqt7JN3IGs11dIgcF/GT51fI9
	 dJQ7FaRCSGBM80TVTbjAdi35mdLNSk+ScwX8xiFBWNxx3Oi04fwS4pTkD5dvGQDZbG
	 Eu/ZoiFNqqqfg/xqz+7tzWMyMfA1xeAMBxurPpiHJaarEARxhDwtaDnmQRqDkCs/Y2
	 bc4/n4MJ9ZU5XeGbNgkisQmqTkNRUES3gEoLTn2BTnq3ApODn4SfOdlBINOM5qs5NF
	 DCrT9Oi2dBjQA==
Content-Type: multipart/mixed; boundary="===============3120923333643280058=="
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <65de68c273d2973751c5997ba43d78f1cbc40ac2ac7b77607be2bb2d33b1e54f@mail.kernel.org>
In-Reply-To: <20261229164755.1027983-1-utkuerol71@gmail.com>
References: <20261229164755.1027983-1-utkuerol71@gmail.com>
Subject: Re: [PATCH bpf v2] bpf, x86_32: Mask the shift count for ALU64 shifts by register
From: bot+bpf-ci@kernel.org
To: utkuerol71@gmail.com,udknight@gmail.com
Cc: ast@kernel.org,daniel@iogearbox.net,andrii@kernel.org,bpf@vger.kernel.org,x86@kernel.org,linux-kernel@vger.kernel.org,utkuerol71@gmail.com,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Tue, 29 Dec 2026 17:29:31 +0000 (UTC)

--===============3120923333643280058==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> bpf, x86_32: Mask the shift count for ALU64 shifts by register

TL;DR: Nit only: the "if ecx >= 32" block comments in the x86_32 JIT's
lsh/rsh/arsh helpers are stale after the test cl,32 change. They could say
"(ecx & 63) >= 32".

> diff --git a/arch/x86/net/bpf_jit_comp32.c b/arch/x86/net/bpf_jit_comp32.c
> --- a/arch/x86/net/bpf_jit_comp32.c
> +++ b/arch/x86/net/bpf_jit_comp32.c

[ ... ]

> @@ -758,10 +758,10 @@ static inline void emit_ia32_lsh_r64(const u8 dst[], const u8 src[],
>  
>  	/* if ecx >= 32, mov dreg_lo into dreg_hi and clear dreg_lo */
>  
> -	/* cmp ecx,32 */
> -	EMIT3(0x83, add_1reg(0xF8, IA32_ECX), 32);
> -	/* skip the next two instructions (4 bytes) when < 32 */
> -	EMIT2(IA32_JB, 4);
> +	/* test cl,32: bit 5 is set iff the masked count is >= 32 */
> +	EMIT3(0xF6, add_1reg(0xC0, IA32_ECX), 32);
> +	/* skip the next two instructions (4 bytes) when bit 5 is clear */
> +	EMIT2(IA32_JE, 4);

This isn't a bug, but the block comment above this test still says
"if ecx >= 32", while the new test skips the move when bit 5 of cl is
clear.  For ecx == 64, ecx >= 32 holds but the move is skipped, which is
the case this patch fixes.

The same stale comment is left in emit_ia32_arsh_r64() and
emit_ia32_rsh_r64():

	/* if ecx >= 32, mov dreg_hi to dreg_lo and set/clear dreg_hi depending on sign */
	/* if ecx >= 32, mov dreg_hi to dreg_lo and clear dreg_hi */

Should these say "(ecx & 63) >= 32" instead, or be dropped in favor of the
new comment below them?

[ ... ]


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/52571528135
--===============3120923333643280058==--
