Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796613233;
	b=xITf4oB73QKRuS92v1KRbHMbHBWI6nQqe22C0ialb7PGFLTjIMVErtNmq2PTfDubHwtH
	 9d1k6BZzYhTdtzKJ7HTj9c3lHGSiu4g+LvzFtSNcTicPDculDKPk1WE2A/09DClRW4rHL
	 uLI6BmE+RMB39o68GH7+EiCMsZt382wqVffNhUfQ/j9dxzWye6p/2R0D+uddqKz3JZ1yQ
	 0n/WvFDna774DQClTXse6DmZN+N27rLYBgimh/jNZg91DW3bsloCSrlI1CEU1GzPVODKP
	 v+gV4sZs7tHpQ67pkg10Sb8Ncoc7zbEK52lhKOKxSMkcQalQQ9Wa5BcCUFOOH0XlbNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796613233;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=wmrxwgwpUs5u6nrYL92vJqfv+Yn33Rym758qRNmrGMA=;
	b=nc3QZuJwh6b9/Cu9560hw0YJs7wb4VWJxmnUlNA0pCGl8pe6zlDwbB1z6yWnI2XAhhIn
	 hVbF6UrLuAV98HsdUKqdrx8BuBkrKL3gAcbcNHu/uJh2zd1eqTv3L3ROakY1AEVKcEfpM
	 cxUNs9sPTNmAyXZHlzQ2c7z+bBJZtI68o7s+2N7p2msn8x8dlLZT6B+Dwqj/YucxGAj9N
	 zupGAnSpICIrpFXT61/WtP0zNcyKWloeUR0nULD2DZY596xbjPPFX/HIEmsGOKMmxGR5R
	 qIVtB6753HDng15wjISNoyP9PPGJpuUKMguyb12vR7R/FK6CbW1kukO4gOfurXYUq2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ixnLCnmn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 818B5606A31F
	for <bpf@vger.kernel.org>; Mon,  7 Dec 2026 03:13:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ixnLCnmn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 750F51F0093B;
	Mon,  7 Dec 2026 03:13:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796613233;
	bh=wmrxwgwpUs5u6nrYL92vJqfv+Yn33Rym758qRNmrGMA=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=ixnLCnmnUByKgwb7dEFajVCL0LW4knHZl/1m5+Ye79TWvgRgyFjSO81UvvExL0zjb
	 N6XDy1hZrNv/b8QXa1zQfQ6M21D4Z9SWZn7NDIEm0B8SD0+BwnOQSpzpzU0YAnK5uZ
	 F7FLSKjHyxsb1cF3RFBDrojERy9c2p/h3zgb3JtBb8nM7705ePQGCWQbwlTtFSPWOK
	 kBU8p2Prb5sHQ4QoTKhF6sOoniRfjat8bRimVN8ay1w4I4MJJnc1LlObvHbXnP5qRb
	 27eYuYfyh8sX6CYpWflUEPDi0oETOdzrz9uE+l95moP/W9zGMO3tzc/ac7+7EhNbte
	 V2/Qs0ZxEg8yg==
Message-ID: <sashiko-outbox-253184@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v13 08/10] riscv: implement preemptible this_cpu cmpxchg
 operations
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yunhui Cui" <cuiyunhui@bytedance.com>, pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, dennis@kernel.org, tj@kernel.org, cl@gentwo.org, oleg@redhat.com, ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org, eddyz87@gmail.com, memxor@gmail.com, martin.lau@linux.dev, song@kernel.org, yonghong.song@linux.dev, jolsa@kernel.org, emil@etsalapatis.com, ihor.solodrai@linux.dev, bjorn@kernel.org, pulehui@huawei.com, puranjay@kernel.org, broonie@kernel.org, dave@stgolabs.net, david.laight.linux@gmail.com, jszhang@kernel.org, tglx@kernel.org, conor.dooley@microchip.com, thuth@redhat.com, ajones@ventanamicro.com, ben.dooks@codethink.co.uk, rkrcmar@ventanamicro.com, samuel.holland@sifive.com, zong.li@sifive.com, debug@rivosinc.com, seanwascoding@gmail.com, andybnac@gmail.com, menglong8.dong@gmail.com, cyrilbur@tenstorrent.com, wangruikang@iscas.ac.cn, atishp@rivosinc.com, apatel@ventanamicro.com, arnd@arndb.de, nathan@kernel.org, nick.desaulniers+lkml@gmail.com, 
 morbo@google.com, justinstitt@google.com, qingfang.deng@siflower.com.cn, linux-mm@kvack.org, bpf@vger.kernel.org
In-Reply-To: <20261207023553.4591-9-cuiyunhui@bytedance.com>
References: <20261207023553.4591-1-cuiyunhui@bytedance.com>
 <20261207023553.4591-9-cuiyunhui@bytedance.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 03:13:50 +0000
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] riscv: duplicate AMOCAS inline asm in __PERCPU_CMPXCHG_CASE
  macros
--

commit 4c273506f60b0e87e8ed2bb084d417d3c01bd061
Author: Yunhui Cui <cuiyunhui@bytedance.com>

riscv: implement preemptible this_cpu cmpxchg operations

This commit implements preemptible this_cpu_cmpxchg operations for RISC-V
using recoverable per-CPU address handling, with amocas when Zacas is
available and an lr/sc loop otherwise.

Link: https://lore.kernel.org/r/20260826010748.zphu3wh2hlm4t4o2@offworld

> diff --git a/arch/riscv/include/asm/percpu.h b/arch/riscv/include/asm/per=
cpu.h
> index 18dcf921814cf..fc8b0c69e13f4 100644
> --- a/arch/riscv/include/asm/percpu.h
> +++ b/arch/riscv/include/asm/percpu.h

[ ... ]

> @@ -289,6 +290,113 @@ __percpu_xchg_case_##sz(void __percpu *pcp, unsigne=
d long val)		\
>  __PERCPU_8_16_XCHG_CASE(8, .b)
>  __PERCPU_8_16_XCHG_CASE(16, .h)
> =20
> +#define __PERCPU_CMPXCHG_CASE(sz, sfx)					\
> +static __always_inline unsigned long					\
> +__percpu_cmpxchg_case_##sz(void __percpu *pcp, unsigned long old,	\
> +			   unsigned long new)				\
> +{									\
> +	__PCPU_OP_CONTEXT();						\
> +	u##sz ret =3D (u##sz)old;						\
> +									\
> +	if (IS_ENABLED(CONFIG_RISCV_ISA_ZACAS) &&			\
> +	    IS_ENABLED(CONFIG_TOOLCHAIN_HAS_ZACAS) &&			\
> +	    riscv_has_extension_unlikely(RISCV_ISA_EXT_ZACAS)) {	\
> +		asm volatile (__PCPU_GPRS_BEGIN(gprs, pcp, off, addr, pcpu_offset)\
> +			".option push\n"				\
> +			".option arch, +zacas\n"			\
> +			"amocas" #sfx " %[ret], %[new], 0(%[addr])\n"	\
> +			".option pop\n"					\
> +			__PCPU_GPRS_END(gprs)				\
> +			: [gprs] "=3Dm" (__ti->pcpu_gprs),		\
> +			  [off] "=3D&r" (__off), [addr] "=3D&r" (__addr),	\
> +			  [ret] "+&r" (ret)				\
> +			: [pcpu_offset] "m" (__ti->pcpu_offset),	\
> +			  [pcp] "r" (pcp), [new] "r" ((u##sz)new)	\
> +			: "memory");					\

[ ... ]

> +#define __PERCPU_8_16_CMPXCHG_CASE(sz, sfx)				\
> +static __always_inline unsigned long					\
> +__percpu_cmpxchg_case_##sz(void __percpu *pcp, unsigned long old,	\
> +			   unsigned long new)				\
> +{									\
> +	u##sz ret =3D (u##sz)old;						\
> +									\
> +	if (IS_ENABLED(CONFIG_RISCV_ISA_ZABHA) &&			\
> +	    IS_ENABLED(CONFIG_RISCV_ISA_ZACAS) &&			\
> +	    IS_ENABLED(CONFIG_TOOLCHAIN_HAS_ZACAS) &&			\
> +	    riscv_has_extension_unlikely(RISCV_ISA_EXT_ZABHA) &&	\
> +	    riscv_has_extension_unlikely(RISCV_ISA_EXT_ZACAS)) {	\
> +		__PCPU_OP_CONTEXT();					\
> +									\
> +		asm volatile (__PCPU_GPRS_BEGIN(gprs, pcp, off, addr, pcpu_offset)\
> +			".option push\n"				\
> +			".option arch, +zacas, +zabha\n"		\
> +			"amocas" #sfx " %[ret], %[new], 0(%[addr])\n"	\
> +			".option pop\n"					\
> +			__PCPU_GPRS_END(gprs)				\
> +			: [gprs] "=3Dm" (__ti->pcpu_gprs),		\
> +			  [off] "=3D&r" (__off), [addr] "=3D&r" (__addr),	\
> +			  [ret] "+&r" (ret)				\
> +			: [pcpu_offset] "m" (__ti->pcpu_offset),	\
> +			  [pcp] "r" (pcp), [new] "r" ((u##sz)new)	\
> +			: "memory");					\

[Severity: Low]
This isn't a bug, but this amocas asm block duplicates the one in
__PERCPU_CMPXCHG_CASE, differing only in the .option arch extension list
(+zacas vs +zacas, +zabha).  Could this be factored into a shared helper
macro like __PERCPU_AMO so the recoverable per-CPU register constraints
only have to be maintained in one place?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207023553.4591=
-1-cuiyunhui@bytedance.com?part=3D8
