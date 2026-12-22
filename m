Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797965147;
	b=pmpSLUP25oH2fh3eIz+ljXV8DKqG/dFCGGDes5EEFrA2R2EaELhWM1nIA7DDxiMV/OnQ
	 ekCIly/+FuK3CqdtTkqvcDjzoKtlJB1e1gcTIrdiVfdb2vVVmRmfrIDQF+n2r2pwy1mTS
	 J3xHufsslW08laS5J67olbCocSilHdxJteKZsz9n6A2yE6H5lgZaP8kHmFEL+wXwLH7+g
	 0jji9iHTc4KxiKszdLMMN3NMB9m4L/TN00UjxopKWXmKg5Nncou6fEr85eapON9hJIpRK
	 /Xx74+o8zqwqlbsOHTY5fmwVeWcRkTcgNjoWgXOThcTNjRKh2I02oxGB+SeR/6vBOmQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797965147;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=DP3J2JuBU3T9MAWwBf4HRTTnujfrOzorngfqBIqN4YY=;
	b=sDZnApagT5XfhL/E6XmXDHsPye9SOSSNpDEl9hdjILMC0Tyohq2nM3rqcfxfG10GzsYs
	 7cJVURpJBEcRl7wGaThIepbU77gYNU4DqjlU/ZRazFMaDi7L79hFA1fksrkBgJfr0TLGS
	 b2FTqw4v3l7MSpZTS7hOE7/oop6gWqvISLBtWwn35xnI+Z+ZqtVbkMbdNPPBc4OyLwruh
	 MXWScDlZvdbAh7zqzfFgUeyKT5CZxzu+UacK+ywlUztLO+GYjfaUwwWhxwdPX6hl/BX0F
	 y+kCOk/f7n7rS/iDaabcSeYijUwaGsiNYnY6MM6vR03dc3b5hVhHTDpbiW4VpmVqqkQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=XWnoE1GX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5803D606A333
	for <bpf@vger.kernel.org>; Tue, 22 Dec 2026 18:45:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5803D606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=XWnoE1GX
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4eeeb4fbd5aso673662f8f.0
        for <bpf@vger.kernel.org>; Tue, 22 Dec 2026 10:45:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797965146; cv=none;
        d=google.com; s=arc-20260327;
        b=omcf6b8EOGI6Wrevlqet4+xDTRc1ZOM9Vuv70KeuAR4c8wRNseNV2TfV68XjOQhRcw
         /IxK2jimp4vDGHxEP3a5208YXdNSp6U2Nzq21CYchk4IJdkkE2QMRU6rIy7FdBtdj51C
         dCQeBIhaWr5vxDLyjG7UYjsG84cXRxczpBiV77pzGRvq+0cIXv/D6n199ijiEroYpdOh
         QQTX61pfvJ043lVSLv/Z+aIiVAnd7ZxZ9W5+OVqxcJLmaVSLHIXrAPOoAxE2dEczD/u2
         iApSuX9FWWWSrGPqZlyQ2ef5y3nBfDbDaguM6Yl/lTWkx939vbmsbY0KL93xMKO9Ct/k
         cTeA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=DP3J2JuBU3T9MAWwBf4HRTTnujfrOzorngfqBIqN4YY=;
        fh=CRFhN7iT07L6RDIKhH0gbGNZrUsScxR2o+8ZvTg3tH0=;
        b=mv3db1gJs4CeB3+8jpNJkJ1cfSaR6wfzjtr9ZWWnxR5gND/KpMclTk5cG3P3PXKA01
         KihL23zgmUFiuhm12dR4vWRUdpdjvsz09cnP2NACZzEy/Ny95ernWRnUdLDUAVDPQSRP
         vUXRU/f7sOnCKUtDxfENT019Vf40i8gS96ZDk7V+mTT0C7RL0rI6CtiUahG6zyEFcv5I
         wdTenZP9LX67MeQAi9bc+IhK0kAyXF3tJNgjuVx1Tj0pDa/IKmJmDUK2DzvLYXzv0iKB
         KVGvnH6jtiY9Gl/hJlDqkDH7MVnJCSeh8867weOMzOTJy4bH/v5xcAEyTtXRjEMpX+vC
         HjeA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797965146; x=1798569946; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=DP3J2JuBU3T9MAWwBf4HRTTnujfrOzorngfqBIqN4YY=;
        b=XWnoE1GX6r69tuGqdBba5Ulb2pFiqW0hgjbvDpBEH9Y243N8ixoSWccaFGk+8MkfXm
         xFKRJ7xjm/WvmTwA70SbXE5mPV9MkX4Cm85j58+HReqE3b5G20vaOie8xtfciEt1VU6J
         apflMGO9DpDzBbKkpSKyOjTGDcboc+Y0PP2IkALdCiuKduZG5JEw5GkIaUB9c0MGLkqn
         IBTukfzj9BU78F9EYXoIMA/WHeM2GrbjCpyUYe3AiNwOl1y1J68VcEabZ0+4zQosSve/
         4zTCmwmGw2TMEr6WNyCpDzH3F7CCS7VKvk5LTDsy/oYXmNSEFnsr4P5tm/vWYTm+8bcq
         kTQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797965146; x=1798569946;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DP3J2JuBU3T9MAWwBf4HRTTnujfrOzorngfqBIqN4YY=;
        b=hZorzXu//KGtmhDKkky8d6oK5kO4gM6dxk6Y+zNY8InmlbXGJsOWKwvE370cRQX3y6
         /Zqw4sDszwjIpUH+DeflhTzKXTBdH/fR83zwDZLY1TpGnJUVHZRXiVSg9EihqYcNgxQt
         N7/Urj2Tr3Eqvia4XJyinZubpyqkTXLUe4mwHOiRWzJHqyrEzHnMxywboe0bjAD2twpe
         TiB6p/OYK41jTfiU4RwsgUA/XwhPyNIB3ESopxSt5Lz6wLRpcWEc8ZDFKo5scMBT1gma
         WaPBwDqWeXXLqDPRPmc3agFzOFuKC/LfY02iIyQpOw8uCup6qfaoZIYWNU/tIww2YN9D
         wN6Q==
X-Forwarded-Encrypted: i=1; AL+hErGeY04OrfuHFPdoXKBu+bkPOKxCoQ6EoYPja5YpGPyj9gAnPBi9fiHEyW9oOgn3r5W4X7w=@vger.kernel.org
X-Gm-Message-State: AB4q+uHMGrnqNj/l8VakcJs92f4nN+lozZrBFNwufVPZrqeF7S63i4KL
	QJWV6aa1xrsDcUWEVUBX31h+VaxwQTJwh3fjsEtUyuqwlwXI5Drz1jv4T0jceO6mUWYltV+GHdw
	YDdIzAj0IsYbsmmYUtF9ie4yzO3RwGLbyZTFn4RUm
X-Gm-Gg: AZFdTZcoxPq3wOm+W88mE3AKRVpFx66QAThtvdBHw//OHlQBwY0JQ7P9cZx/DegRFcU
	3PLOGfh7VP0O6pOy0AwnDVZAZIxyOy79CxioZcRjzvD2roQA/k5IIva9fUN9aTQVM4ZqpzpWG2y
	anx9FysF4VSfqH2ZlqL9YxDsmxihu9N2TU7REwpdzV+6ZhwgQztlLmOtZlcojekAxGup1HOJcDt
	7Fy6XVxtYs22FVp1vFIMKzCqsfMtyEUH477BFt5QC09pTvxe+Cw4eYfIKdGeu+swEozwee4UapE
	EThdick7YG4aoednQjCv+jSg/HdFH1Y5UWWSUHkro87rf7EyKQDiTlaF+ZTZi1T58CGLiiX5zv/
	h9ywqtN/JNuQLJEOiDbbCSpQcm/DVz1N5ovHcM/quxIKNemAYL3j1SWtCb82Rrd5Rqf6a2Wq10W
	DoBSkJHqoPuYpnKgzMhCYQqBX+0lI2rJ47DzupSiPz17jbe6+H
X-Received: by 2002:a05:6000:4555:b0:4ce:4963:cbe3 with SMTP id
 ffacd0b85a97d-4effbcc8e12mr4230579f8f.17.1797965144909; Tue, 22 Dec 2026
 10:45:44 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261222001432.2966576-1-weihsu@google.com> <aynQ0gwcyI9qBzrD@google.com>
In-Reply-To: <aynQ0gwcyI9qBzrD@google.com>
From: Wei-chung Hsu <weihsu@google.com>
Date: Tue, 22 Dec 2026 10:45:32 -0800
X-Gm-Features: Aa3M54rKRitjS-pzfuyibAyKIyXeg5f1bEP8hLB3RcnJehEBBbOVOG2Y8bQtUEI
Message-ID: <CAAaw+0W9d4mU3iOVZYCCqcX9-8+3VTNGPLWygC0nrnWES8n6-A@mail.gmail.com>
Subject: Re: [PATCH bpf-next] bpf, arm32: Implement 32- and 64-bit BPF_ATOMIC JIT
To: Kuan-Wei Chiu <visitorckw@gmail.com>
Cc: Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Russell King <linux@armlinux.org.uk>, 
	Puranjay Mohan <puranjay@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, bpf@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 21, 2026 at 5:22=E2=80=AFPM Kuan-Wei Chiu <visitorckw@gmail.com=
> wrote:
>
> Hi Wei-chung,
>
> On Tue, Dec 22, 2026 at 12:14:31AM +0000, Wei-chung Hsu wrote:
> > Implement BPF_STX | BPF_ATOMIC | BPF_W and BPF_STX | BPF_ATOMIC | BPF_D=
W
> > (BPF_ADD, BPF_AND, BPF_OR, BPF_XOR with and without BPF_FETCH, BPF_XCHG=
,
> > and BPF_CMPXCHG) in arch/arm/net/bpf_jit_32.c. Unhandled atomic opcodes
> > (such as BPF_LOAD_ACQ / BPF_STORE_REL) continue to fall through to
> > notyet.
> >
> > Use C atomic32/atomic64 wrapper helpers matching the existing
> > jit_udiv64 / jit_mod64 helper pattern in arch/arm/net/bpf_jit_32.c (and
> > similar to MIPS32's emit_atomic_r64() helper calls). Dispatching via C
> > helpers covers all 32-bit ARM sub-architectures uniformly (ARMv5/ARMv6
> > with CONFIG_GENERIC_ATOMIC64, ARMv6K/ARMv7-A ldrex/strex and
> > ldrexd/strexd, SMP/UP barriers, OABI/EABI, and Thumb-2 interworking)
> > without duplicating sub-arch assembly loops in the JIT.
>
> Hmm, I'm curious how much divergence there would actually be across
> sub-arches if we emitted native instructions directly. IIUC, jit_udiv64
> and MIPS32's emit_atomic_r64() use helpers because those 32 bit
> platforms don't have straightforward native 64 bit instructions for
> those operations.
>
> Regards,
> Kuan-Wei
>
> >
> > Non-fetching atomics (BPF_ADD/AND/OR/XOR without BPF_FETCH) dispatch to
> > atomic_*() / atomic64_*() instead of atomic*_fetch_*() to avoid
> > unnecessary full memory barriers (dmb ish) on counter updates.
> > jit_atomic64_cmpxchg() takes (u64 old, u64 new_val, atomic64_t *ptr) so
> > both 64-bit arguments occupy r0:r1 and r2:r3 and ptr sits at [sp+0]
> > identically under EABI and OABI while keeping sp 8-byte aligned.
> >
> > Tested on ARMv7 (QEMU virt cortex-a15, 4 CPUs) with
> > CONFIG_BPF_JIT_ALWAYS_ON=3Dy:
> > - Verified all 20 32-bit and 64-bit BPF_ATOMIC operations, positive and
> >   negative imm8m offsets (+16, -8), non-imm8m offset (+1032), R0
> >   aliasing, and stacked registers on bpf-next via BPF_PROG_TEST_RUN
> >   (29/29 passed).
> > - Also verified all 148 BPF_ATOMIC vectors in Linux 7.3's test_bpf.ko
> >   (basic ops, side effects, 32-bit src zext preservation, all register
> >   combinations, and all operand magnitudes): 148/148 jited:1 PASS.
> > - Compile-tested arch/arm/net/bpf_jit_32.o with W=3D1 across ARMv7 (ARM=
,
> >   Thumb-2, UP, CONFIG_FRAME_POINTER) and ARMv5 (multi_v5_defconfig with
> >   CONFIG_GENERIC_ATOMIC64=3Dy).
> >
> > Signed-off-by: Wei-chung Hsu <weihsu@google.com>
> > ---
> >  arch/arm/net/bpf_jit_32.c | 245 +++++++++++++++++++++++++++++++++++++-
> >  1 file changed, 244 insertions(+), 1 deletion(-)
> >
> > diff --git a/arch/arm/net/bpf_jit_32.c b/arch/arm/net/bpf_jit_32.c
> > index 16ae9c435..b728cf41c 100644
> > --- a/arch/arm/net/bpf_jit_32.c
> > +++ b/arch/arm/net/bpf_jit_32.c
> > @@ -7,6 +7,7 @@
> >   * Copyright (c) 2011 Mircea Gherzan <mgherzan@gmail.com>
> >   */
> >
> > +#include <linux/atomic.h>
> >  #include <linux/bpf.h>
> >  #include <linux/bitops.h>
> >  #include <linux/compiler.h>
> > @@ -256,6 +257,111 @@ static s64 jit_smod64(s64 dividend, s64 divisor)
> >       return dividend - q * divisor;
> >  }
> >
> > +/* Wrappers for 32-bit and 64-bit eBPF atomic operations */
> > +static void jit_atomic32_add(u32 val, atomic_t *ptr)
> > +{
> > +     atomic_add(val, ptr);
> > +}
> > +
> > +static void jit_atomic32_and(u32 val, atomic_t *ptr)
> > +{
> > +     atomic_and(val, ptr);
> > +}
> > +
> > +static void jit_atomic32_or(u32 val, atomic_t *ptr)
> > +{
> > +     atomic_or(val, ptr);
> > +}
> > +
> > +static void jit_atomic32_xor(u32 val, atomic_t *ptr)
> > +{
> > +     atomic_xor(val, ptr);
> > +}
> > +
> > +static u32 jit_atomic32_fetch_add(u32 val, atomic_t *ptr)
> > +{
> > +     return (u32)atomic_fetch_add(val, ptr);
> > +}
> > +
> > +static u32 jit_atomic32_fetch_and(u32 val, atomic_t *ptr)
> > +{
> > +     return (u32)atomic_fetch_and(val, ptr);
> > +}
> > +
> > +static u32 jit_atomic32_fetch_or(u32 val, atomic_t *ptr)
> > +{
> > +     return (u32)atomic_fetch_or(val, ptr);
> > +}
> > +
> > +static u32 jit_atomic32_fetch_xor(u32 val, atomic_t *ptr)
> > +{
> > +     return (u32)atomic_fetch_xor(val, ptr);
> > +}
> > +
> > +static u32 jit_atomic32_xchg(u32 val, atomic_t *ptr)
> > +{
> > +     return (u32)atomic_xchg(ptr, val);
> > +}
> > +
> > +static u32 jit_atomic32_cmpxchg(u32 old, u32 new_val, atomic_t *ptr)
> > +{
> > +     return (u32)atomic_cmpxchg(ptr, old, new_val);
> > +}
> > +
> > +static void jit_atomic64_add(u64 val, atomic64_t *ptr)
> > +{
> > +     atomic64_add(val, ptr);
> > +}
> > +
> > +static void jit_atomic64_and(u64 val, atomic64_t *ptr)
> > +{
> > +     atomic64_and(val, ptr);
> > +}
> > +
> > +static void jit_atomic64_or(u64 val, atomic64_t *ptr)
> > +{
> > +     atomic64_or(val, ptr);
> > +}
> > +
> > +static void jit_atomic64_xor(u64 val, atomic64_t *ptr)
> > +{
> > +     atomic64_xor(val, ptr);
> > +}
> > +
> > +static u64 jit_atomic64_fetch_add(u64 val, atomic64_t *ptr)
> > +{
> > +     return (u64)atomic64_fetch_add(val, ptr);
> > +}
> > +
> > +static u64 jit_atomic64_fetch_and(u64 val, atomic64_t *ptr)
> > +{
> > +     return (u64)atomic64_fetch_and(val, ptr);
> > +}
> > +
> > +static u64 jit_atomic64_fetch_or(u64 val, atomic64_t *ptr)
> > +{
> > +     return (u64)atomic64_fetch_or(val, ptr);
> > +}
> > +
> > +static u64 jit_atomic64_fetch_xor(u64 val, atomic64_t *ptr)
> > +{
> > +     return (u64)atomic64_fetch_xor(val, ptr);
> > +}
> > +
> > +static u64 jit_atomic64_xchg(u64 val, atomic64_t *ptr)
> > +{
> > +     return (u64)atomic64_xchg(ptr, val);
> > +}
> > +
> > +/*
> > + * Keep both u64 arguments first so old sits in r0:r1, new_val sits in
> > + * r2:r3, and ptr is passed at [sp+0] identically under both EABI and =
OABI.
> > + */
> > +static u64 jit_atomic64_cmpxchg(u64 old, u64 new_val, atomic64_t *ptr)
> > +{
> > +     return (u64)atomic64_cmpxchg(ptr, old, new_val);
> > +}
> > +
> >  static inline void _emit(int cond, u32 inst, struct jit_ctx *ctx)
> >  {
> >       inst |=3D (cond << 28);
> > @@ -1490,6 +1596,140 @@ static inline void emit_push_r64(const s8 src[]=
, struct jit_ctx *ctx)
> >       emit(ARM_PUSH(reg_set), ctx);
> >  }
> >
> > +static int emit_a32_atomic(const s8 dst[], const s8 src[], s16 off, s3=
2 imm,
> > +                        bool is_dw, struct jit_ctx *ctx)
> > +{
> > +     const s8 *tmp =3D bpf2a32[TMP_REG_1];
> > +     const s8 *tmp2 =3D bpf2a32[TMP_REG_2];
> > +     const s8 *rs;
> > +     s8 rd32;
> > +     u32 fn;
> > +
> > +     switch (imm) {
> > +     case BPF_ADD:
> > +             fn =3D is_dw ? (u32)jit_atomic64_add : (u32)jit_atomic32_=
add;
> > +             break;
> > +     case BPF_ADD | BPF_FETCH:
> > +             fn =3D is_dw ? (u32)jit_atomic64_fetch_add :
> > +                          (u32)jit_atomic32_fetch_add;
> > +             break;
> > +     case BPF_AND:
> > +             fn =3D is_dw ? (u32)jit_atomic64_and : (u32)jit_atomic32_=
and;
> > +             break;
> > +     case BPF_AND | BPF_FETCH:
> > +             fn =3D is_dw ? (u32)jit_atomic64_fetch_and :
> > +                          (u32)jit_atomic32_fetch_and;
> > +             break;
> > +     case BPF_OR:
> > +             fn =3D is_dw ? (u32)jit_atomic64_or : (u32)jit_atomic32_o=
r;
> > +             break;
> > +     case BPF_OR | BPF_FETCH:
> > +             fn =3D is_dw ? (u32)jit_atomic64_fetch_or :
> > +                          (u32)jit_atomic32_fetch_or;
> > +             break;
> > +     case BPF_XOR:
> > +             fn =3D is_dw ? (u32)jit_atomic64_xor : (u32)jit_atomic32_=
xor;
> > +             break;
> > +     case BPF_XOR | BPF_FETCH:
> > +             fn =3D is_dw ? (u32)jit_atomic64_fetch_xor :
> > +                          (u32)jit_atomic32_fetch_xor;
> > +             break;
> > +     case BPF_XCHG:
> > +             fn =3D is_dw ? (u32)jit_atomic64_xchg : (u32)jit_atomic32=
_xchg;
> > +             break;
> > +     case BPF_CMPXCHG:
> > +             fn =3D is_dw ? (u32)jit_atomic64_cmpxchg :
> > +                          (u32)jit_atomic32_cmpxchg;
> > +             break;
> > +     default:
> > +             return -EFAULT;
> > +     }
> > +
> > +     rd32 =3D arm_bpf_get_reg32(dst_lo, tmp[1], ctx);
> > +     if (off !=3D 0) {
> > +             int off_imm =3D off > 0 ? imm8m(off) : imm8m(-(s32)off);
> > +
> > +             if (off_imm >=3D 0) {
> > +                     emit(off > 0 ? ARM_ADD_I(tmp[1], rd32, off_imm) :
> > +                                    ARM_SUB_I(tmp[1], rd32, off_imm), =
ctx);
> > +             } else {
> > +                     emit_a32_mov_i(tmp[0], off, ctx);
> > +                     emit(ARM_ADD_R(tmp[1], rd32, tmp[0]), ctx);
> > +             }
> > +     } else if (rd32 !=3D tmp[1]) {
> > +             emit(ARM_MOV_R(tmp[1], rd32), ctx);
> > +     }
> > +
> > +     if (is_dw) {
> > +             rs =3D arm_bpf_get_reg64(src, tmp2, ctx);
> > +             if (rs !=3D tmp2) {
> > +                     emit(ARM_MOV_R(tmp2[1], rs[1]), ctx);
> > +                     emit(ARM_MOV_R(tmp2[0], rs[0]), ctx);
> > +             }
> > +     } else {
> > +             s8 rs32 =3D arm_bpf_get_reg32(src_lo, tmp2[1], ctx);
> > +
> > +             if (rs32 !=3D tmp2[1])
> > +                     emit(ARM_MOV_R(tmp2[1], rs32), ctx);
> > +     }
> > +
> > +     emit(ARM_PUSH(CALLER_MASK), ctx);
> > +
> > +     if (imm =3D=3D BPF_CMPXCHG) {
> > +             if (is_dw) {
> > +                     emit(ARM_MOV_R(ARM_R2, tmp2[1]), ctx);
> > +                     emit(ARM_MOV_R(ARM_R3, tmp2[0]), ctx);
> > +                     /*
> > +                      * tmp[1] (r6) < tmp[0] (r7), so pushing both pla=
ces
> > +                      * ptr at [sp+0] and keeps sp 8-byte aligned acro=
ss
> > +                      * EABI and OABI.
> > +                      */
> > +                     emit(ARM_PUSH(BIT(tmp[1]) | BIT(tmp[0])), ctx);
> > +             } else {
> > +                     emit(ARM_MOV_R(ARM_R1, tmp2[1]), ctx);
> > +                     emit(ARM_MOV_R(ARM_R2, tmp[1]), ctx);
> > +             }
> > +     } else {
> > +             if (is_dw) {
> > +                     emit(ARM_MOV_R(ARM_R0, tmp2[1]), ctx);
> > +                     emit(ARM_MOV_R(ARM_R1, tmp2[0]), ctx);
> > +                     emit(ARM_MOV_R(ARM_R2, tmp[1]), ctx);
> > +             } else {
> > +                     emit(ARM_MOV_R(ARM_R0, tmp2[1]), ctx);
> > +                     emit(ARM_MOV_R(ARM_R1, tmp[1]), ctx);
> > +             }
> > +     }
> > +
> > +     emit_mov_i(ARM_IP, fn, ctx);
> > +     emit_blx_r(ARM_IP, ctx);
> > +     if (is_dw && imm =3D=3D BPF_CMPXCHG)
> > +             emit(ARM_ADD_I(ARM_SP, ARM_SP, 8), ctx);
> > +
> > +     if (imm & BPF_FETCH) {
> > +             emit(ARM_MOV_R(tmp2[1], ARM_R0), ctx);
> > +             if (is_dw)
> > +                     emit(ARM_MOV_R(tmp2[0], ARM_R1), ctx);
> > +             else if (!ctx->prog->aux->verifier_zext)
> > +                     emit(ARM_MOV_I(tmp2[0], 0), ctx);
> > +     }
> > +
> > +     emit(ARM_POP(CALLER_MASK), ctx);
> > +
> > +     if (imm & BPF_FETCH) {
> > +             const s8 *ret_reg =3D (imm =3D=3D BPF_CMPXCHG) ?
> > +                                 bpf2a32[BPF_REG_0] : src;
> > +             if (is_dw) {
> > +                     arm_bpf_put_reg64(ret_reg, tmp2, ctx);
> > +             } else {
> > +                     arm_bpf_put_reg32(ret_reg[1], tmp2[1], ctx);
> > +                     if (!ctx->prog->aux->verifier_zext)
> > +                             arm_bpf_put_reg32(ret_reg[0], tmp2[0], ct=
x);
> > +             }
> > +     }
> > +
> > +     return 0;
> > +}
> > +
> >  static void build_prologue(struct jit_ctx *ctx)
> >  {
> >       const s8 arm_r0 =3D bpf2a32[BPF_REG_0][1];
> > @@ -1866,7 +2106,10 @@ static int build_insn(const struct bpf_insn *ins=
n, struct jit_ctx *ctx)
> >       /* Atomic ops */
> >       case BPF_STX | BPF_ATOMIC | BPF_W:
> >       case BPF_STX | BPF_ATOMIC | BPF_DW:
> > -             goto notyet;
> > +             if (emit_a32_atomic(dst, src, off, imm,
> > +                                 BPF_SIZE(code) =3D=3D BPF_DW, ctx))
> > +                     goto notyet;
> > +             break;
> >       /* STX: *(size *)(dst + off) =3D src */
> >       case BPF_STX | BPF_MEM | BPF_W:
> >       case BPF_STX | BPF_MEM | BPF_H:
> > --
> > 2.98.0.rc2.307.g244b56dba8-goog
> >
> >

Hi Kuan-Wei,

On Mon, Dec 21, 2026 at 5:22 PM Kuan-Wei Chiu <visitorckw@gmail.com> wrote:
> Hmm, I'm curious how much divergence there would actually be across
> sub-arches if we emitted native instructions directly. IIUC, jit_udiv64
> and MIPS32's emit_atomic_r64() use helpers because those 32 bit
> platforms don't have straightforward native 64 bit instructions for
> those operations.

Good question. On 32-bit ARM there are three distinct sub-arch atomic
implementations in arch/arm/include/asm/atomic.h:

- ARMv5 (< v6): no ldrex/strex at all (uses raw_local_irq_save/restore
  for 32-bit and CONFIG_GENERIC_ATOMIC64 hashed spinlocks for 64-bit,
  similar to MIPS32's non-ll/sc fallback emit_atomic_r32()).
- Base ARMv6 (CPU_V6): 32-bit ldrex/strex with mcr p15 barriers, but no
  64-bit ldrexd/strexd (still CONFIG_GENERIC_ATOMIC64).
- ARMv6K / ARMv7+: 32-bit ldrex/strex and 64-bit ldrexd/strexd with
  dmb ish under CONFIG_SMP (or no barrier on UP / SMP_ON_UP).

In addition, arch/arm/net/bpf_jit_32.h currently has no ldrex/strex/
ldrexd/strexd/dmb/mcr encoders, and native 64-bit BPF_CMPXCHG needs
three 64-bit even/odd register pairs live simultaneously (old, new,
loaded) plus the address and strexd status register (8 GPRs), which
exceeds the two scratch pairs (TMP_REG_1/TMP_REG_2) without spilling
registers anyway.

That said, emitting native ldrex/strex inline for 32-bit BPF_W atomics
on ARMv7+ (keeping the C helpers as the fallback for ARMv5, ARMv6, and
64-bit ops, similar to MIPS32's cpu_has_llsc split) is definitely
feasible as a follow-up optimization if profiling warrants it. Starting
with uniform C helpers keeps initial BPF_ATOMIC support compact across
all ARM sub-architectures.

(I will also address the sashiko-bot finding on bpf_insn_maybe_misaligned()
for PTR_TO_MEM atomics in v2.)

Thanks,
Wei-chung
