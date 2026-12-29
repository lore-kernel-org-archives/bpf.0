Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798559779;
	b=FXZ+wpSuIRQKlQwKrJVQCqbvgYSMvGUaeUxkyXXAJa5R/6kCK70l1Yi7d58wHuZAlJU4
	 V4jVaJkZlZ5z5ZBcHNpiIakMt1IwhE42NpVho3iWiWtP/5VS6zgSflGgdu4vrIsGlBUmC
	 QSsehaHgJ3MQoqvDF0f2PR2ZPeS6BrvnOUOiEMeuw5vGlIgc7lIVMFg2NDxcIoRasBQkB
	 L6msufbNeUH26MI66QYwwWeBRCupFs5U6fC+JUgyqPKL/9B5wd9AJW07po6rElzQyyUxB
	 0or1AVWaaWUTwjeOAfC1hWknLv+BLeEB9xYVSZzsSH2g5Yn6R8Z9vxjCJs5/3/Y12QQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798559779;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=WGutxFY7vLXqCTCnYa5rQfeyOE3FxTI8unOp8QiZpfQ=;
	b=d24hGJSXWIscsTsRYcw1JwcRyV/jec4G1hAgczW7fHobRJWZo4HLA87pfEKVGbmobFCL
	 Gml0bL8mFzuM0NV35q/eeuWYVnYTuJLcMy4jcY+7mRXc8f0cY6M73SvBdCp6AYzfFm8Aj
	 TvB+1DPKBG5bkY/xiGVMHsceLlxUXdh9d+uTEBGrS/hOWPOGG00BWAT34oqCtuuwrQzFv
	 6z0IWKUeSA7Tb3f24BCTwyzsmfiQAS0lEYLIVoTG34ORdGJsnVnw0PJln2aDUinXDuLzG
	 eYSyQjZN9X1QQZ0HamM8wj6EhJJy2qu83g+NA0Hz/YqvQMbDBU/q1s4Ey+U+K0pwzaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U+JLCZIq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A0A0606A31F
	for <bpf@vger.kernel.org>; Tue, 29 Dec 2026 15:56:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U+JLCZIq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B587C1F000DB;
	Tue, 29 Dec 2026 15:56:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798559778;
	bh=WGutxFY7vLXqCTCnYa5rQfeyOE3FxTI8unOp8QiZpfQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=U+JLCZIqSTAErn7ysBqHhHK299fw77kPEfPvdBAetH8VlCTGG1ePXiCpVg0ykuG1d
	 3JjsktZLQ7v7+08KEA/yw5ThVAZUA6IuTVz3y/Mb7exvBCJLlJcqJLCg3YjMlMaDMR
	 CwZUwk1ieKwZ6OqA1kn5OaEgDnyAJKh9QbmDlwPFvdZl6HCSf/cMrkbE/BRvHJKPo7
	 Iqoc7pRO1iSG+IGfYEK70Rew1nCEM5Vjj/MztKs5h6ns7bzXc10gCZLuUyJfbbBiil
	 LGDiECBtcsS3PEoo2+yURkdD1Bry/s7xYlVNRpaCcWGKTgGfHlJQL2/O5IM4UONEgY
	 H/oO8PYpUGHTg==
Message-ID: <sashiko-outbox-291748@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf] bpf, x86_32: Mask the shift count for ALU64 shifts
 by register
Reply-To: sashiko-reviews@lists.linux.dev
To: "Utku Erol" <utkuerol71@gmail.com>
Cc: bpf@vger.kernel.org, x86@kernel.org
In-Reply-To: <20261229154853.1022592-1-utkuerol71@gmail.com>
References: <20261229154853.1022592-1-utkuerol71@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 29 Dec 2026 15:56:17 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] bpf: emit_ia32_{lsh,rsh,arsh}_r64() add redundant AND instead of
  test cl, 32
--

commit 34d709b370221defe9b1c34a891674e2c5443fd9
Author: Utku Erol <utkuerol71@gmail.com>

bpf, x86_32: Mask the shift count for ALU64 shifts by register

This commit adds an "and ecx, 63" instruction before the shift sequence in
emit_ia32_lsh_r64(), emit_ia32_arsh_r64(), and emit_ia32_rsh_r64() so that
64-bit register shifts on x86-32 match the interpreter's shift-count maskin=
g.

> diff --git a/arch/x86/net/bpf_jit_comp32.c b/arch/x86/net/bpf_jit_comp32.c
> index 852baf2e4db4d..126d9eb6ff2d9 100644
> --- a/arch/x86/net/bpf_jit_comp32.c
> +++ b/arch/x86/net/bpf_jit_comp32.c
> @@ -751,6 +751,11 @@ static inline void emit_ia32_lsh_r64(const u8 dst[],=
 const u8 src[],
>  		/* mov ecx,src_lo */
>  		EMIT2(0x8B, add_2reg(0xC0, src_lo, IA32_ECX));
> =20
> +	/* The interpreter masks the shift amount; match it so a count */
> +	/* of 64 or more does not take the >=3D 32 path by mistake.      */
> +	/* and ecx,63 */
> +	EMIT3(0x83, add_1reg(0xE0, IA32_ECX), 63);
> +
>  	/* shld dreg_hi,dreg_lo,cl */
>  	EMIT3(0x0F, 0xA5, add_2reg(0xC0, dreg_hi, dreg_lo));
>  	/* shl dreg_lo,cl */

[Severity: Low]
Could this replace the existing cmp ecx, 32 and jb check with test cl, 32 a=
nd
je instead of adding an extra and ecx, 63 instruction?

On x86-32, shld, shrd, shl, shr, and sar already mask cl to 5 bits in
hardware, so only the >=3D 32 check sees upper bits of ecx.  Testing bit 5
with EMIT3(0xF6, add_1reg(0xC0, IA32_ECX), 32) and IA32_JE keeps the same
5 bytes and avoids the extra instruction and ecx dependency before shld/shr=
d.

The same applies to emit_ia32_arsh_r64() and emit_ia32_rsh_r64().  This also
follows the comment in kernel/bpf/core.c:___bpf_prog_run() against adding an
extra mask instruction to JIT shift translations.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229154853.1022=
592-1-utkuerol71@gmail.com?part=3D1
