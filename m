Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797902552;
	b=fLOeUIl7rzvkY63aaVhNBLhTEuztVMaoffkPZvzKQ55AeivT+VIvxdpcgOZ7YuFYUNKl
	 GOFexA1nUTFm0hF2iUiEt4NV1vYpbBRll+p8DDjpOHAUarr8v7v3R9p+UH49Z3eKkrY3r
	 EwYANOI0WxmKjdQTnUBuXovtZ5OWeHp8+bK4kNvLyaYeGLpSAd3LPUsLXaiAQ/or10uGa
	 w3L5OZLzm56oymOXnDLO0aeazHDm4wGulpYOFleVwARKHx5LLS3vGjCCxDeLLYijEkojX
	 iqMQ8ViGnJJFENanHugTD/YUprXeZaC1Jkye08oYqvB9ebXcPp0RmOSWxZNAip9KvqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797902552;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=Bmpho7QmvdWcJgGbEsv992Z0X2Wk5qqkvYt0lswXmWQ=;
	b=jemIMlTCSxsPJUTzqxYiQuQcroNSXDwgEyRWkv0xnO3pOwp3cUvorPaLp3711O7ka6jN
	 rlupGhtVdRim45v4gV+pKhvDEw7MHaG6Ib+zw2wrs436y+DWVgIM+zR7hsyNaGxy+VPrC
	 jLv7EFf25H17+p8mqvJGHSxum5pOwBf0t724LKE7VIA9YAi6Dh8mBARBms13UbAKBb0Jd
	 +UTzMVQXGgZui/3a8KDc8Z/0q173UeOqPHE//+oP4yNiuPd8XJLvD+EW1smfVfge+Zm9I
	 O/wzqWt+BBXaHuKFwdyE6JekM6p820XbFGk3HywVE35+P37ex5/qoLzAvqcIJPyuu8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=le91IIEA;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42003606A31A
	for <bpf@vger.kernel.org>; Tue, 22 Dec 2026 01:22:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42003606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=le91IIEA
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f715bcb8fcso2082725ad.0
        for <bpf@vger.kernel.org>; Mon, 21 Dec 2026 17:22:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797902551; x=1798507351; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Bmpho7QmvdWcJgGbEsv992Z0X2Wk5qqkvYt0lswXmWQ=;
        b=le91IIEAoMO525oO2as8RAWFJR9peoscR0aj85+i5WQ1akH+UQGuVaVd6ULIiR4VGB
         kH5bhGAxrJ9irNlBiF1uaV5MaOiFa8aMbJ86xYmU7qyetm7LvH/YcjTUD4EewHFmOlPB
         20afFZSevxmOH7pyC3Lz7j/9Tor5m3FfrlUWwEp8PUq+ldtA9vPS2V6J6sGApehAJCUZ
         krP1YhtcwMwjEUXJAaItcSBzubvsVtPDyuQyD2/s056WmQNw/Co2VwoEALKubSKIp+yV
         JUBe8mgzwYOCBP4a+m00qf2nNTP0Qg3+az/WLNYIweK9qc+cCA4SAMaCpdOi2ji7XvdL
         Qmrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797902551; x=1798507351;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Bmpho7QmvdWcJgGbEsv992Z0X2Wk5qqkvYt0lswXmWQ=;
        b=YXtcjpZ7XtmXEwta7uuEwAjVric5lSLJYLIaTqgTG3HOf2Vrw35Ip2DN0vUYWQqu53
         HtIreSNDRCf4P7aJRDS2gOZUP0nQXr4G0sN6sgma2eTtHiSNl3WT6PNKgqMNmcJbPORM
         qqUHQ+irQDRdcmKmcOwIrMmVyRXvGgu6y2iHNcLEnq8h4Ohs7T3FLQn02jgV5nUNXc4E
         xIb+gvnbtfX1W96zEL5zT39AbdPThwqHJhT9lRlk6dnHQzHSQ30J2ymFWWqNkB775hTB
         bMfNyCkIx2R6FDjBU0svjrZ+mIQsNB/YQCMkgRVWdEyCzyY+aiaJ6D87vqIE0YXDOvAW
         aXxw==
X-Forwarded-Encrypted: i=1; AL+hErF6y44J2isg2sd/shmoGgb0lSANIRP39o7sbXZzm65XqbE1fIIcjlIQ/oVIil4c+OIk6dM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFoywZDIHt4ycB7wGfnkAwG6ILymadowF0GDG3jWCG4bbbFX4fP
	Kzn335R7MCMgtGnTA13uOBR63Va79Xc1RVfbq2iJjpEoP8Ib5hqQ6wQX
X-Gm-Gg: AZFdTZdeqesFTyvRuWxWlDt/SBbXcY1kljkVfzUIzgEd2JozCwkasoyX0waHwcXVto5
	7vpliop966lki33Emr1q0wLNVIAmGB5JsrTDgdhCMN7oanjFEfOdOvbFArFTOfhrcJmKyohBys0
	vtQu6pzRjxqO0FhcDZXWM8fue3hyueui9Wj0+FjOfxSeoboZPR+vu4kl3xke4yCmL1mZKT8hbiU
	YQ3/6GFXE/fkLsZoFDUAEiDYzE47waA+ep+zdq6T079d8rp1U7Al5bbFWedQ7MKr4hiM7YJTjqG
	N03kt4DuVQePYphCVTY+2P9fRWYFipT/mW0EJrKzN7Uf2ZPvhn3wzylAcqjA70lzvRgXSrwJYQ/
	fznkSbjU4BJAoKfGqFP4avkL/QIspvQ19T8/A5AlapLPgoFSXJAc2Xlbap/YhTqIQhR+8OySMBA
	8CjH9xry2dvX4nwSmg2O9dvXOUWToBsTUmRsYbU4sJQZERJN7p2CG1JbDISgkOBFlCDwHhmdFoB
	nzaNA6LAZQ5UOfPlLKZNvtVfU4HJxPYG7UE2tfhMVqPsYqke92fJstymXqKhXG68eZNL5Mj1QnY
	4WCFrGJNCGiSRu+xisfIZ9ywZw70kUyKyJg/ZfoW1PimAcQKOayE7HFKscGMT37sng0B1xLUaNL
	stieYBPIj
X-Received: by 2002:a17:903:2285:b0:2f7:2bd5:6df5 with SMTP id d9443c01a7336-2f772360a33mr3327765ad.47.1797902551386;
        Mon, 21 Dec 2026 17:22:31 -0800 (PST)
Received: from google.com ([2a00:79e0:2039:4:19dc:e9ae:5de2:97b])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a50f4acsm55240415ad.44.2026.12.21.17.22.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 17:22:30 -0800 (PST)
Date: Tue, 22 Dec 2026 09:22:26 +0800
From: Kuan-Wei Chiu <visitorckw@gmail.com>
To: Wei-chung Hsu <weihsu@google.com>
Cc: Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Russell King <linux@armlinux.org.uk>,
	Puranjay Mohan <puranjay@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>, bpf@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH bpf-next] bpf, arm32: Implement 32- and 64-bit BPF_ATOMIC
 JIT
Message-ID: <aynQ0gwcyI9qBzrD@google.com>
References: <20261222001432.2966576-1-weihsu@google.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261222001432.2966576-1-weihsu@google.com>

Hi Wei-chung,

On Tue, Dec 22, 2026 at 12:14:31AM +0000, Wei-chung Hsu wrote:
> Implement BPF_STX | BPF_ATOMIC | BPF_W and BPF_STX | BPF_ATOMIC | BPF_DW
> (BPF_ADD, BPF_AND, BPF_OR, BPF_XOR with and without BPF_FETCH, BPF_XCHG,
> and BPF_CMPXCHG) in arch/arm/net/bpf_jit_32.c. Unhandled atomic opcodes
> (such as BPF_LOAD_ACQ / BPF_STORE_REL) continue to fall through to
> notyet.
> 
> Use C atomic32/atomic64 wrapper helpers matching the existing
> jit_udiv64 / jit_mod64 helper pattern in arch/arm/net/bpf_jit_32.c (and
> similar to MIPS32's emit_atomic_r64() helper calls). Dispatching via C
> helpers covers all 32-bit ARM sub-architectures uniformly (ARMv5/ARMv6
> with CONFIG_GENERIC_ATOMIC64, ARMv6K/ARMv7-A ldrex/strex and
> ldrexd/strexd, SMP/UP barriers, OABI/EABI, and Thumb-2 interworking)
> without duplicating sub-arch assembly loops in the JIT.

Hmm, I'm curious how much divergence there would actually be across
sub-arches if we emitted native instructions directly. IIUC, jit_udiv64
and MIPS32's emit_atomic_r64() use helpers because those 32 bit
platforms don't have straightforward native 64 bit instructions for
those operations.

Regards,
Kuan-Wei

> 
> Non-fetching atomics (BPF_ADD/AND/OR/XOR without BPF_FETCH) dispatch to
> atomic_*() / atomic64_*() instead of atomic*_fetch_*() to avoid
> unnecessary full memory barriers (dmb ish) on counter updates.
> jit_atomic64_cmpxchg() takes (u64 old, u64 new_val, atomic64_t *ptr) so
> both 64-bit arguments occupy r0:r1 and r2:r3 and ptr sits at [sp+0]
> identically under EABI and OABI while keeping sp 8-byte aligned.
> 
> Tested on ARMv7 (QEMU virt cortex-a15, 4 CPUs) with
> CONFIG_BPF_JIT_ALWAYS_ON=y:
> - Verified all 20 32-bit and 64-bit BPF_ATOMIC operations, positive and
>   negative imm8m offsets (+16, -8), non-imm8m offset (+1032), R0
>   aliasing, and stacked registers on bpf-next via BPF_PROG_TEST_RUN
>   (29/29 passed).
> - Also verified all 148 BPF_ATOMIC vectors in Linux 7.3's test_bpf.ko
>   (basic ops, side effects, 32-bit src zext preservation, all register
>   combinations, and all operand magnitudes): 148/148 jited:1 PASS.
> - Compile-tested arch/arm/net/bpf_jit_32.o with W=1 across ARMv7 (ARM,
>   Thumb-2, UP, CONFIG_FRAME_POINTER) and ARMv5 (multi_v5_defconfig with
>   CONFIG_GENERIC_ATOMIC64=y).
> 
> Signed-off-by: Wei-chung Hsu <weihsu@google.com>
> ---
>  arch/arm/net/bpf_jit_32.c | 245 +++++++++++++++++++++++++++++++++++++-
>  1 file changed, 244 insertions(+), 1 deletion(-)
> 
> diff --git a/arch/arm/net/bpf_jit_32.c b/arch/arm/net/bpf_jit_32.c
> index 16ae9c435..b728cf41c 100644
> --- a/arch/arm/net/bpf_jit_32.c
> +++ b/arch/arm/net/bpf_jit_32.c
> @@ -7,6 +7,7 @@
>   * Copyright (c) 2011 Mircea Gherzan <mgherzan@gmail.com>
>   */
>  
> +#include <linux/atomic.h>
>  #include <linux/bpf.h>
>  #include <linux/bitops.h>
>  #include <linux/compiler.h>
> @@ -256,6 +257,111 @@ static s64 jit_smod64(s64 dividend, s64 divisor)
>  	return dividend - q * divisor;
>  }
>  
> +/* Wrappers for 32-bit and 64-bit eBPF atomic operations */
> +static void jit_atomic32_add(u32 val, atomic_t *ptr)
> +{
> +	atomic_add(val, ptr);
> +}
> +
> +static void jit_atomic32_and(u32 val, atomic_t *ptr)
> +{
> +	atomic_and(val, ptr);
> +}
> +
> +static void jit_atomic32_or(u32 val, atomic_t *ptr)
> +{
> +	atomic_or(val, ptr);
> +}
> +
> +static void jit_atomic32_xor(u32 val, atomic_t *ptr)
> +{
> +	atomic_xor(val, ptr);
> +}
> +
> +static u32 jit_atomic32_fetch_add(u32 val, atomic_t *ptr)
> +{
> +	return (u32)atomic_fetch_add(val, ptr);
> +}
> +
> +static u32 jit_atomic32_fetch_and(u32 val, atomic_t *ptr)
> +{
> +	return (u32)atomic_fetch_and(val, ptr);
> +}
> +
> +static u32 jit_atomic32_fetch_or(u32 val, atomic_t *ptr)
> +{
> +	return (u32)atomic_fetch_or(val, ptr);
> +}
> +
> +static u32 jit_atomic32_fetch_xor(u32 val, atomic_t *ptr)
> +{
> +	return (u32)atomic_fetch_xor(val, ptr);
> +}
> +
> +static u32 jit_atomic32_xchg(u32 val, atomic_t *ptr)
> +{
> +	return (u32)atomic_xchg(ptr, val);
> +}
> +
> +static u32 jit_atomic32_cmpxchg(u32 old, u32 new_val, atomic_t *ptr)
> +{
> +	return (u32)atomic_cmpxchg(ptr, old, new_val);
> +}
> +
> +static void jit_atomic64_add(u64 val, atomic64_t *ptr)
> +{
> +	atomic64_add(val, ptr);
> +}
> +
> +static void jit_atomic64_and(u64 val, atomic64_t *ptr)
> +{
> +	atomic64_and(val, ptr);
> +}
> +
> +static void jit_atomic64_or(u64 val, atomic64_t *ptr)
> +{
> +	atomic64_or(val, ptr);
> +}
> +
> +static void jit_atomic64_xor(u64 val, atomic64_t *ptr)
> +{
> +	atomic64_xor(val, ptr);
> +}
> +
> +static u64 jit_atomic64_fetch_add(u64 val, atomic64_t *ptr)
> +{
> +	return (u64)atomic64_fetch_add(val, ptr);
> +}
> +
> +static u64 jit_atomic64_fetch_and(u64 val, atomic64_t *ptr)
> +{
> +	return (u64)atomic64_fetch_and(val, ptr);
> +}
> +
> +static u64 jit_atomic64_fetch_or(u64 val, atomic64_t *ptr)
> +{
> +	return (u64)atomic64_fetch_or(val, ptr);
> +}
> +
> +static u64 jit_atomic64_fetch_xor(u64 val, atomic64_t *ptr)
> +{
> +	return (u64)atomic64_fetch_xor(val, ptr);
> +}
> +
> +static u64 jit_atomic64_xchg(u64 val, atomic64_t *ptr)
> +{
> +	return (u64)atomic64_xchg(ptr, val);
> +}
> +
> +/*
> + * Keep both u64 arguments first so old sits in r0:r1, new_val sits in
> + * r2:r3, and ptr is passed at [sp+0] identically under both EABI and OABI.
> + */
> +static u64 jit_atomic64_cmpxchg(u64 old, u64 new_val, atomic64_t *ptr)
> +{
> +	return (u64)atomic64_cmpxchg(ptr, old, new_val);
> +}
> +
>  static inline void _emit(int cond, u32 inst, struct jit_ctx *ctx)
>  {
>  	inst |= (cond << 28);
> @@ -1490,6 +1596,140 @@ static inline void emit_push_r64(const s8 src[], struct jit_ctx *ctx)
>  	emit(ARM_PUSH(reg_set), ctx);
>  }
>  
> +static int emit_a32_atomic(const s8 dst[], const s8 src[], s16 off, s32 imm,
> +			   bool is_dw, struct jit_ctx *ctx)
> +{
> +	const s8 *tmp = bpf2a32[TMP_REG_1];
> +	const s8 *tmp2 = bpf2a32[TMP_REG_2];
> +	const s8 *rs;
> +	s8 rd32;
> +	u32 fn;
> +
> +	switch (imm) {
> +	case BPF_ADD:
> +		fn = is_dw ? (u32)jit_atomic64_add : (u32)jit_atomic32_add;
> +		break;
> +	case BPF_ADD | BPF_FETCH:
> +		fn = is_dw ? (u32)jit_atomic64_fetch_add :
> +			     (u32)jit_atomic32_fetch_add;
> +		break;
> +	case BPF_AND:
> +		fn = is_dw ? (u32)jit_atomic64_and : (u32)jit_atomic32_and;
> +		break;
> +	case BPF_AND | BPF_FETCH:
> +		fn = is_dw ? (u32)jit_atomic64_fetch_and :
> +			     (u32)jit_atomic32_fetch_and;
> +		break;
> +	case BPF_OR:
> +		fn = is_dw ? (u32)jit_atomic64_or : (u32)jit_atomic32_or;
> +		break;
> +	case BPF_OR | BPF_FETCH:
> +		fn = is_dw ? (u32)jit_atomic64_fetch_or :
> +			     (u32)jit_atomic32_fetch_or;
> +		break;
> +	case BPF_XOR:
> +		fn = is_dw ? (u32)jit_atomic64_xor : (u32)jit_atomic32_xor;
> +		break;
> +	case BPF_XOR | BPF_FETCH:
> +		fn = is_dw ? (u32)jit_atomic64_fetch_xor :
> +			     (u32)jit_atomic32_fetch_xor;
> +		break;
> +	case BPF_XCHG:
> +		fn = is_dw ? (u32)jit_atomic64_xchg : (u32)jit_atomic32_xchg;
> +		break;
> +	case BPF_CMPXCHG:
> +		fn = is_dw ? (u32)jit_atomic64_cmpxchg :
> +			     (u32)jit_atomic32_cmpxchg;
> +		break;
> +	default:
> +		return -EFAULT;
> +	}
> +
> +	rd32 = arm_bpf_get_reg32(dst_lo, tmp[1], ctx);
> +	if (off != 0) {
> +		int off_imm = off > 0 ? imm8m(off) : imm8m(-(s32)off);
> +
> +		if (off_imm >= 0) {
> +			emit(off > 0 ? ARM_ADD_I(tmp[1], rd32, off_imm) :
> +				       ARM_SUB_I(tmp[1], rd32, off_imm), ctx);
> +		} else {
> +			emit_a32_mov_i(tmp[0], off, ctx);
> +			emit(ARM_ADD_R(tmp[1], rd32, tmp[0]), ctx);
> +		}
> +	} else if (rd32 != tmp[1]) {
> +		emit(ARM_MOV_R(tmp[1], rd32), ctx);
> +	}
> +
> +	if (is_dw) {
> +		rs = arm_bpf_get_reg64(src, tmp2, ctx);
> +		if (rs != tmp2) {
> +			emit(ARM_MOV_R(tmp2[1], rs[1]), ctx);
> +			emit(ARM_MOV_R(tmp2[0], rs[0]), ctx);
> +		}
> +	} else {
> +		s8 rs32 = arm_bpf_get_reg32(src_lo, tmp2[1], ctx);
> +
> +		if (rs32 != tmp2[1])
> +			emit(ARM_MOV_R(tmp2[1], rs32), ctx);
> +	}
> +
> +	emit(ARM_PUSH(CALLER_MASK), ctx);
> +
> +	if (imm == BPF_CMPXCHG) {
> +		if (is_dw) {
> +			emit(ARM_MOV_R(ARM_R2, tmp2[1]), ctx);
> +			emit(ARM_MOV_R(ARM_R3, tmp2[0]), ctx);
> +			/*
> +			 * tmp[1] (r6) < tmp[0] (r7), so pushing both places
> +			 * ptr at [sp+0] and keeps sp 8-byte aligned across
> +			 * EABI and OABI.
> +			 */
> +			emit(ARM_PUSH(BIT(tmp[1]) | BIT(tmp[0])), ctx);
> +		} else {
> +			emit(ARM_MOV_R(ARM_R1, tmp2[1]), ctx);
> +			emit(ARM_MOV_R(ARM_R2, tmp[1]), ctx);
> +		}
> +	} else {
> +		if (is_dw) {
> +			emit(ARM_MOV_R(ARM_R0, tmp2[1]), ctx);
> +			emit(ARM_MOV_R(ARM_R1, tmp2[0]), ctx);
> +			emit(ARM_MOV_R(ARM_R2, tmp[1]), ctx);
> +		} else {
> +			emit(ARM_MOV_R(ARM_R0, tmp2[1]), ctx);
> +			emit(ARM_MOV_R(ARM_R1, tmp[1]), ctx);
> +		}
> +	}
> +
> +	emit_mov_i(ARM_IP, fn, ctx);
> +	emit_blx_r(ARM_IP, ctx);
> +	if (is_dw && imm == BPF_CMPXCHG)
> +		emit(ARM_ADD_I(ARM_SP, ARM_SP, 8), ctx);
> +
> +	if (imm & BPF_FETCH) {
> +		emit(ARM_MOV_R(tmp2[1], ARM_R0), ctx);
> +		if (is_dw)
> +			emit(ARM_MOV_R(tmp2[0], ARM_R1), ctx);
> +		else if (!ctx->prog->aux->verifier_zext)
> +			emit(ARM_MOV_I(tmp2[0], 0), ctx);
> +	}
> +
> +	emit(ARM_POP(CALLER_MASK), ctx);
> +
> +	if (imm & BPF_FETCH) {
> +		const s8 *ret_reg = (imm == BPF_CMPXCHG) ?
> +				    bpf2a32[BPF_REG_0] : src;
> +		if (is_dw) {
> +			arm_bpf_put_reg64(ret_reg, tmp2, ctx);
> +		} else {
> +			arm_bpf_put_reg32(ret_reg[1], tmp2[1], ctx);
> +			if (!ctx->prog->aux->verifier_zext)
> +				arm_bpf_put_reg32(ret_reg[0], tmp2[0], ctx);
> +		}
> +	}
> +
> +	return 0;
> +}
> +
>  static void build_prologue(struct jit_ctx *ctx)
>  {
>  	const s8 arm_r0 = bpf2a32[BPF_REG_0][1];
> @@ -1866,7 +2106,10 @@ static int build_insn(const struct bpf_insn *insn, struct jit_ctx *ctx)
>  	/* Atomic ops */
>  	case BPF_STX | BPF_ATOMIC | BPF_W:
>  	case BPF_STX | BPF_ATOMIC | BPF_DW:
> -		goto notyet;
> +		if (emit_a32_atomic(dst, src, off, imm,
> +				    BPF_SIZE(code) == BPF_DW, ctx))
> +			goto notyet;
> +		break;
>  	/* STX: *(size *)(dst + off) = src */
>  	case BPF_STX | BPF_MEM | BPF_W:
>  	case BPF_STX | BPF_MEM | BPF_H:
> -- 
> 2.98.0.rc2.307.g244b56dba8-goog
> 
> 
