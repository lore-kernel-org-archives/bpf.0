Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797419515;
	b=KDDNxlxyV6OXB1xlbxS0FqZtlp8B09yJrYgM/tt0lXHi9/j+41d7NHyAA0AWW8iiWLtw
	 fDCBVdsDAbsLXrMkYhX51K4bLlRfshkB3YHYR5pmbB6nQiAyBEb/RFvG0hvLoJfHf+bc/
	 eWxmgmT7hdoYhmJd9S3zai3ETRP6fGUD6cxwhvoUIIP6Ae9xNBCK5gHyP8ivhiQvhxTuL
	 wYLG+0LEANvJi/6kP/EimfgKcNNU99Na79UPVIfv/TmRyhODeljck+QrloyBAW17R3Aah
	 o0ZLAXYg4SzlkR+wKRjqVrCcUGp0NF6uUaiTEORXwh81b0L87eJsJXfu85C86ytLN0w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797419515;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=qFoORtY584uKgiJurBUpkqxEGWD9t/t/e3xQlcwBrYU=;
	b=DSpujwpTKzaKpBzIT1cu0WzwQGxDyC2XiwR1znmDz2jvESPvMxUWUf7k+jjsiiwbzIY2
	 oZwDfqZ6KeZfRK3pgBAi4U7kezbw6xvd8ZWhskSThVbeKMRuImSjr3Xgv2+4S+CkclPiI
	 WnfHPlYm6UrJFsTfbxMxLI8pgvVSB+qUvPGC6UwWZDiz4dSfVgs13EjXxbquCT6KClORF
	 vGeEgaQ/0UPOU1kFUoi91842RW9qaDT7YD90rbwBgMk9UR7Z1H4GyzKqKS9GhjUD7diCz
	 tEUdmo74Ug+hUUCdlh/VT6dZfrne5MBG0/QRgkqZY1JgfszHTaXl64tWM/Rzuv6MpsA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=QlVERZeB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.44
Received: from mail-oa1-f44.google.com (mail-oa1-f44.google.com [209.85.160.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C89F8606A31D
	for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 11:11:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C89F8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=QlVERZeB
Received: by mail-oa1-f44.google.com with SMTP id 586e51a60fabf-48eee44b908so1028002fac.1
        for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 03:11:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797419514; cv=none;
        d=google.com; s=arc-20260327;
        b=rEp9GGGXCOHbHisAnyLFnnGjvASGooC/pgSADTUZOUrT2V0a0y4amgrHSOWfMyNLVp
         H0OcUattBik20Cx1csRSq6F7WKqss8lCG7xBL/u0Ds9uLPB4+6RVLS2ztUfmd5IIz+//
         1d+H+YcRbPyLKRmy3FFfe+Vy+TzBt6e9QQUR+PQ3oqyaCS92DjJ5Bp62yfx+DJvSoVcq
         owErjqrMk+CVsE3gcHGDcxQ6e/I+L05fgwf1ebwRDKOeemQ5DXHbHa4VcGfY0CSsi9sy
         rKfi3IVJNh3X0h0Vy2BBy2sVoOlSVf+fAcF7Y15Ify4K80ZW4LxFlLhhGCT2/evtg+nX
         LcSQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=qFoORtY584uKgiJurBUpkqxEGWD9t/t/e3xQlcwBrYU=;
        fh=OWwnEYHAhl57b587jTZjIIacVnTYUJNH0k1afXMpycE=;
        b=T1atUeBKWdj/qTGVZbuK2I5mOGNVOag3xCuUqf8nPWdLZgnuFRtxAetBm4wEQUgj4z
         E3YymGBrMl+cfOIiEEe2jHYUEPt0Wfxj0HmaMKd7DdeOVcYDVWM7/xzHMH/QsJ14LQrf
         q0GhrCYfz9dp7gR5liHKfFEGQ4IlBTDwzaa1nNtpo+x1G4XFtn4ibuEx1iGwff9l8Zdj
         Wn9f2/Xcubo2ZF6ukFE1ndoD2JdTShDaVnsVOQQG0fL1AwsW7OsCXxTOEsv3DG7ruVWj
         foYWjOUnD1exag7tKWz0yadj0okTcbjrdR6DzQ0XJkqBgjI7YNjgEfGnB13Aw7W5UiaP
         ejHg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797419514; x=1798024314; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qFoORtY584uKgiJurBUpkqxEGWD9t/t/e3xQlcwBrYU=;
        b=QlVERZeB/mLNOMZWMRuq+L8QrMSItcyfgUa2/QqQOjHomOqUuwL0St8bUGEbxLDFmw
         SwR3y+w/V2YS4it/71iXZjUqPs7GaAfgTXDqaK5DWPYVm5oihbQlAfVv5BZEHicsz+jD
         2l1/jL036vCu69GWcIOPUw0Kju/cbxE6KvNZScCujHAIaLTJ/i7jAE2UTvbQjLRvtPj6
         QiK5oBwKSUYdd1Af5S3KOTwCtTLPpNW72FIn7JV/j7vk/Y5K/WOI6Ggb9RwrIDPRXmR7
         38MkvKo5Ivjqs6MnwmEowQgO98zSVFbRQYFEyC8gF0lTi4GTCIs3bEmA+8pLNO07dRUm
         n3rA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797419514; x=1798024314;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qFoORtY584uKgiJurBUpkqxEGWD9t/t/e3xQlcwBrYU=;
        b=xQmERyIQC2RvhlaWUFIBHcJ+E40hNWFUnOpn92MMbcrH6C3epMhFSCBPgA/wJQ8AGN
         NwScUoPjp+L/bW2MRSowJbO0ZjqgNGtCxSEoirtKPLZe0IgH0Xf+lhMicrwQzUU+OqV5
         qqcJTEdGcRzvGJ7riFTXKOzkgpzyYyK8cOe9hZNHUBx99BrcrDGFaPN1uAncCcssQLKv
         FpXcuMuAm3Dq6uMzFMiQxE3LK2Bb4qZZ+o7qPmKBbkox04gFI5lW+G9+TWqW+Ql3o6pN
         YecOgcPqhe43uOhA9JMZcnOpp/PAEGgkP/2eT3TEwpr1tCKcgz3hx5dN1O+cccwi6Es6
         5SsQ==
X-Forwarded-Encrypted: i=1; AL+hErGp2TtraeKa4BCs+R6O/aBS3FZnzgtZTViG6XCVYVgXOQTFfed1KbRPy26rsFXscao5I5Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uF1J25gy+/cQ45eGSb32Fm2Ahbvyh4hMBZEnDnMdaF3Vyk0AsSK
	Xx7IAZaEiyAXVT6DSlldZYyGRF6WEiDWGimz8ZpKmdF4MIng2dbAWYvZyCnkiqHjJ9Q6B8ebbf5
	LAqV8doIgyD9wKrnzAqMsyfMur30wEnu4gWdY/dGWNw==
X-Gm-Gg: AZFdTZc5u9HfVrXdVYbnqflGdWkGfCL4WqBuyt93/k2QDuEnRXyaTCfohfkYJUphg5a
	p3TzpsxlB90hFy0JYVgFR4yyGH/WzI4JEVCoGuN/sUaqjaAd4Xs2zwhGAxb7a6DqPqJGGLWSrv6
	lGzcmlXCedsaGFpndMSnOoAX4hzEyn5dP8d06uvOIUoSvBj5qrl6jOyts1WfzXS/2uyjwAt/RUH
	jRCoOp2TJDkE/XgZGmfiPtf0aYZwUqD9i6w3pQ5pkctYq+36FceEfw+NPQuDCTQQ29rp6mBT1+T
	F6h6XqWDLn+5Fp3vkH51aUJy7UCnaLe44YmJ8sBCZTzszc+M5yrYl897AF/C9KnrNtwr9KdmvB3
	N3KiBeQKccKgrNUTN1u6nmW7dbcBNGpBm5rVsbXLFBTH6Tas4oKc8L+Kp2L4NKuV7
X-Received: by 2002:a05:6820:a008:b0:6f5:467a:aedb with SMTP id
 006d021491bc7-71f57554d37mr1582985eaf.6.1797419513447; Wed, 16 Dec 2026
 03:11:53 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207023553.4591-9-cuiyunhui@bytedance.com>
 <20261208034923.62248-1-cuiyunhui@bytedance.com> <20261208090837.37fbdabf@pumpkin>
In-Reply-To: <20261208090837.37fbdabf@pumpkin>
From: yunhui cui <cuiyunhui@bytedance.com>
Date: Wed, 16 Dec 2026 19:11:41 +0800
X-Gm-Features: Aa3M54qLKpMXhQ9BQ0mzv7mYQJWsrKgvVgJhUuXiNVDxFYvcWX4TP2MCs-otgPs
Message-ID: <CAEEQ3w=_5+BzuHK94doGyxK_DPgQyPbs2mXK_=eXetzJrAN3Sg@mail.gmail.com>
Subject: Re: [External] Re: [PATCH] riscv: clean up AMOCAS handling in
 this_cpu cmpxchg
To: David Laight <david.laight.linux@gmail.com>
Cc: pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, 
	dennis@kernel.org, tj@kernel.org, cl@gentwo.org, oleg@redhat.com, 
	ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org, eddyz87@gmail.com, 
	memxor@gmail.com, martin.lau@linux.dev, song@kernel.org, 
	yonghong.song@linux.dev, jolsa@kernel.org, emil@etsalapatis.com, 
	ihor.solodrai@linux.dev, bjorn@kernel.org, pulehui@huawei.com, 
	puranjay@kernel.org, broonie@kernel.org, dave@stgolabs.net, 
	jszhang@kernel.org, tglx@kernel.org, conor.dooley@microchip.com, 
	thuth@redhat.com, ajones@ventanamicro.com, ben.dooks@codethink.co.uk, 
	rkrcmar@ventanamicro.com, samuel.holland@sifive.com, zong.li@sifive.com, 
	debug@rivosinc.com, seanwascoding@gmail.com, andybnac@gmail.com, 
	menglong8.dong@gmail.com, cyrilbur@tenstorrent.com, wangruikang@iscas.ac.cn, 
	atishp@rivosinc.com, apatel@ventanamicro.com, arnd@arndb.de, 
	nathan@kernel.org, nick.desaulniers+lkml@gmail.com, morbo@google.com, 
	justinstitt@google.com, qingfang.deng@siflower.com.cn, 
	linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org, 
	linux-mm@kvack.org, bpf@vger.kernel.org, linux-arch@vger.kernel.org, 
	llvm@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi David,

On Tue, Dec 8, 2026 at 5:08=E2=80=AFPM David Laight
<david.laight.linux@gmail.com> wrote:
>
> On Tue,  8 Dec 2026 11:49:23 +0800
> Yunhui Cui <cuiyunhui@bytedance.com> wrote:
>
> > The native-width and subword AMOCAS paths duplicate the per-CPU address
> > handling and operand constraints. This is a cleanup suggested in review=
,
> > with no functional change.
> >
> > Factor out the shared assembly while preserving the expected-value
> > input/output constraint and helper interfaces.
> >
> > Link: https://sashiko.dev/#/patchset/20261207023553.4591-1-cuiyunhui%40=
bytedance.com?part=3D8
> > Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
> > ---
> > Please fold this cleanup into [PATCH v13 8/10] "riscv: implement
> > preemptible this_cpu cmpxchg operations".
> >
> >  arch/riscv/include/asm/percpu.h | 51 ++++++++++++++++-----------------
> >  1 file changed, 24 insertions(+), 27 deletions(-)
> >
> > diff --git a/arch/riscv/include/asm/percpu.h b/arch/riscv/include/asm/p=
ercpu.h
> > index 275abdd1c5a76..1bb2d7e5d992d 100644
> > --- a/arch/riscv/include/asm/percpu.h
> > +++ b/arch/riscv/include/asm/percpu.h
> > @@ -290,30 +290,38 @@ __percpu_xchg_case_##sz(void __percpu *pcp, unsig=
ned long val)          \
> >  __PERCPU_8_16_XCHG_CASE(8, .b)
> >  __PERCPU_8_16_XCHG_CASE(16, .h)
> >
> > +#define __PERCPU_AMOCAS(sfx, isa, ret_arg, pcp_arg, new_arg)         \
> > +do {                                                                 \
> > +     __PCPU_OP_CONTEXT();                                            \
> > +                                                                     \
> > +     asm volatile (__PCPU_GPRS_BEGIN(gprs, pcp, off, addr,           \
> > +                                     pcpu_offset)                    \
> > +             ".option push\n"                                        \
> > +             ".option arch, +" isa "\n"                              \
> > +             "amocas" #sfx " %[ret], %[new], 0(%[addr])\n"           \
> > +             ".option pop\n"                                         \
> > +             __PCPU_GPRS_END(gprs)                                   \
> > +             : [gprs] "=3Dm" (__ti->pcpu_gprs),                       =
 \
> > +               [off] "=3D&r" (__off), [addr] "=3D&r" (__addr),        =
   \
> > +               [ret] "+&r" (ret_arg)                                 \
> > +             : [pcpu_offset] "m" (__ti->pcpu_offset),                \
> > +               [pcp] "r" (pcp_arg), [new] "r" (new_arg)              \
> > +             : "memory");                                            \
> > +} while (0)
> > +
>
> Don't believe everything the AI bots suggest :-)
>

Thanks for the suggestion. The duplication noted by Sashiko is real,
and you're right that the current helper hides the operand constraints
from the call sites.

> This adds back hidden arguments.
> Something like:
> #define AMOCAS(sfx, ...) \
>         ".option push\n"        \
>         ".option arch +zacas +zabha\n"  \
>         "amocas" #sfx ", " #__VA_ARGS__ "\n"    \
>         ".option pop\n"
> with the define below then having:
>         AMOCAS(sfx, %[ret], %[new], 0(%[addr]))
> would factor out most of the repeated mess.
>
> Although for grepability passing amocas_sfx through instead of
> pasting on the suffix wouldn't do any harm.
> In which case the name of the define could be more generic.
>

The helper is used only internally, defines its own context and
temporary variables, and takes explicit data arguments. Keeping the
common constraints in one place also keeps the call sites concise.
Does that sound reasonable to you?

Thanks,
Yunhui

> The ".option arch" is there to stop the assembler rejecting the opcode.
> It can't matter if all the possible extensions are always requested
> provided the same version of the assembler adds them all.
>
> David
>
> >  #define __PERCPU_CMPXCHG_CASE(sz, sfx)                                =
       \
> >  static __always_inline unsigned long                                 \
> >  __percpu_cmpxchg_case_##sz(void __percpu *pcp, unsigned long old,    \
> >                          unsigned long new)                           \
> >  {                                                                    \
> > -     __PCPU_OP_CONTEXT();                                            \
> >       u##sz ret =3D (u##sz)old;                                        =
 \
> >                                                                       \
> >       if (IS_ENABLED(CONFIG_RISCV_ISA_ZACAS) &&                       \
> >           IS_ENABLED(CONFIG_TOOLCHAIN_HAS_ZACAS) &&                   \
> >           riscv_has_extension_unlikely(RISCV_ISA_EXT_ZACAS)) {        \
> > -             asm volatile (__PCPU_GPRS_BEGIN(gprs, pcp, off, addr, pcp=
u_offset)\
> > -                     ".option push\n"                                \
> > -                     ".option arch, +zacas\n"                        \
> > -                     "amocas" #sfx " %[ret], %[new], 0(%[addr])\n"   \
> > -                     ".option pop\n"                                 \
> > -                     __PCPU_GPRS_END(gprs)                           \
> > -                     : [gprs] "=3Dm" (__ti->pcpu_gprs),               =
 \
> > -                       [off] "=3D&r" (__off), [addr] "=3D&r" (__addr),=
   \
> > -                       [ret] "+&r" (ret)                             \
> > -                     : [pcpu_offset] "m" (__ti->pcpu_offset),        \
> > -                       [pcp] "r" (pcp), [new] "r" ((u##sz)new)       \
> > -                     : "memory");                                    \
> > +             __PERCPU_AMOCAS(sfx, "zacas", ret, pcp, (u##sz)new);    \
> >       } else {                                                        \
> > +             __PCPU_OP_CONTEXT();                                    \
> >               const long cmp =3D (long)(s##sz)(u##sz)old;              =
 \
> >               unsigned long rc;                                       \
> >                                                                       \
> > @@ -357,20 +365,8 @@ __percpu_cmpxchg_case_##sz(void __percpu *pcp, uns=
igned long old,        \
> >           IS_ENABLED(CONFIG_TOOLCHAIN_HAS_ZACAS) &&                   \
> >           riscv_has_extension_unlikely(RISCV_ISA_EXT_ZABHA) &&        \
> >           riscv_has_extension_unlikely(RISCV_ISA_EXT_ZACAS)) {        \
> > -             __PCPU_OP_CONTEXT();                                    \
> > -                                                                     \
> > -             asm volatile (__PCPU_GPRS_BEGIN(gprs, pcp, off, addr, pcp=
u_offset)\
> > -                     ".option push\n"                                \
> > -                     ".option arch, +zacas, +zabha\n"                \
> > -                     "amocas" #sfx " %[ret], %[new], 0(%[addr])\n"   \
> > -                     ".option pop\n"                                 \
> > -                     __PCPU_GPRS_END(gprs)                           \
> > -                     : [gprs] "=3Dm" (__ti->pcpu_gprs),               =
 \
> > -                       [off] "=3D&r" (__off), [addr] "=3D&r" (__addr),=
   \
> > -                       [ret] "+&r" (ret)                             \
> > -                     : [pcpu_offset] "m" (__ti->pcpu_offset),        \
> > -                       [pcp] "r" (pcp), [new] "r" ((u##sz)new)       \
> > -                     : "memory");                                    \
> > +             __PERCPU_AMOCAS(sfx, "zacas, +zabha", ret, pcp,         \
> > +                             (u##sz)new);                            \
> >       } else {                                                        \
> >               __PCPU_8_16_LRSC_CONTEXT(sz, pcp, unsigned long);       \
> >               const unsigned long old_field =3D                        =
 \
> > @@ -532,6 +528,7 @@ __percpu_cmpxchg128_case(void __percpu *pcp, u128 o=
ld, u128 new)
> >  #undef __PERCPU_8_16_OP_CASE
> >  #undef __PERCPU_XCHG_AMO_CASE
> >  #undef __PERCPU_8_16_XCHG_CASE
> > +#undef __PERCPU_AMOCAS
> >  #undef __PERCPU_CMPXCHG_CASE
> >  #undef __PERCPU_8_16_CMPXCHG_CASE
> >  #undef __PCPU_8_16_LRSC_CONTEXT
> >
> > base-commit: 3e9715c757358569d1fadd1231c04667139d0055
>
