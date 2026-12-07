Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796643743;
	b=pzC4aPgJyohlPfulOXxf0C3qkk2WF8rqMBsEyOH8OiPypP4uq70CrsQto3qydmaLUNLS
	 pjQGsIdjTlPJCcZbgWRxI7q3UR2UZl4zoyqlr+7mT7cn2ePEgQ0qA0XnWLe56r73KFKrU
	 15xgljin+Ou+Msg20oYjsg+RQfrgyXuzIvUO1bVQXyZeHjJXuTlHU2vGAxr3wX2hgYfro
	 3bGaVDw8+QQmM9kBXNVRbRso5GULzxzpe6Hy+PPVXVVrpGeEtMBRaFmfP7gRmKKy8vUpW
	 NZTLAJJV43anONQJ6BpT3N+kbPApUhhtTy5R+h2IubdudmzX6wBCZ9eaNjLWiftujDg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796643743;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=++kQtNxGi5R5Eb0VyIZHsH8LYW0rFTXTzQEKTox5YT0=;
	b=uAH5uOAbHSweOqxPfcNqMqhXfNI8EUlzOKXeoTQfl/9IcmaETHOAkbvxhnLjHIQMNKuK
	 z+pHWOLg/1UfogrU2bZ3hverrheSiI0VHQaxdeserbX+U4NA0F7crgS84cuGCIzc2GnD6
	 euA5zCHicec8qVW8yv9N0FERNP4aAbWuidoZpIICmvch6q0eJdYoD0LBW8pNOHJgB0zT9
	 eEjldIP4oYGybJUWFEuZZeX3/EPS3K0xeYPcwYRAEeoRRnTotMecEfZ6sZURPtPQFOqkA
	 1x1NRGRIUR2q+VYbkW5neUrfH/3bNE+cx1pMkszYyG7V2iewinOwX6MJ/4fArOoKfIw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=OzjyfPY7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.169
Received: from mail-oi1-f169.google.com (mail-oi1-f169.google.com [209.85.167.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8822606A31F
	for <bpf@vger.kernel.org>; Mon,  7 Dec 2026 11:42:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8822606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=OzjyfPY7
Received: by mail-oi1-f169.google.com with SMTP id 5614622812f47-4b28d9537bcso2257182b6e.0
        for <bpf@vger.kernel.org>; Mon, 07 Dec 2026 03:42:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796643741; cv=none;
        d=google.com; s=arc-20260327;
        b=RQbv7SC9JjEdcyQjX4Eu+1VkClbWEcKpC+xgKNyLiprgu8X/TtJyITG3SDNbAed3ZS
         UMHGY9mQ+sHkOGZt2hGmasYlvtxUfyC5GcPUjorPQa37qnZzUReHRHDi4hM2GR8XQ3Aq
         vCqdt1w0+8bi0wTgrWiVFKYmBEI5WHzPV6MGDCOuiA+yJdy4UeVjXm0PC6sl0AgKgIFG
         X4h/riyYvzzSTcxr5S098d5DLwa7cidm73K2VzeHW3gWfRpKLczmD6foWa4gKXCnjqDT
         BXkCt6yxqINRJKwnnpk8E4l7UNCIm6My0L5+6mUbz1D3jsYMzxgbQTo+OvGESZ/EAriR
         /suQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=++kQtNxGi5R5Eb0VyIZHsH8LYW0rFTXTzQEKTox5YT0=;
        fh=qxGkc3JM0v00/yBFA57ZvMMFojsISWzfQ3xqjwxyGbQ=;
        b=KkwJAf3tiyxiX6TUoPnYmBow7DM4VEpOoCEN6210frvX1dgBtIBTfj3XZQstdrx58y
         fF0wyKeQR4YlGBhBobxFkPii7ia22SSa9Gc1nTB58NkLUtPXnKPqklvZmjfvZ2jOcsxE
         EOTP1WVqvR+WF9ZF6GC+kZIyBFhm5zLQYNv4+2nMiY6fIeMWKRC0Jjzfk2NwPLMwUxzH
         rQAsnnM1P+Z9swYOf8nwlGLapIIOTaKmHJzltk37/tYmDiUaIyodhC8IYWvOY8iXofGa
         Kqf7rsHPTKm1vvxzFRxzQpgaRMv0npWeoftXoScd4y0c9dQaMWGZ7/295ynjabCcJX3q
         JlNg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796643741; x=1797248541; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=++kQtNxGi5R5Eb0VyIZHsH8LYW0rFTXTzQEKTox5YT0=;
        b=OzjyfPY7RXRLYZxhWhSeGRW8Uk7F3pIf1FvZZhXAnFxgx8rX/uXqoQKzAG+d7qUvxP
         +3mKJ3jc7bEhZddPF4gYJDIvSFupld4Ep4Jc/3qSxf7yy+8wxo3Q6jIgXHqrqARO1QrE
         7vWxVblElXlRrFzMEQjYiReiW0hW4oggF0eCLtlG8aM5pjEHAgXDdZ6P8JpDR1JkJRem
         XGuoW54Lcb9CEJd+tjQqUJzDfVVuXMLJOeMISLQ0PHZzWiC4qX9SsVLn+vU9LjuDEYWh
         kP9KnCAg+INM86S6oYuLiiCqTtlr9clxPVT+BA2ROr4OJsujZjY0BUJkmWCdxYKNJwpd
         tWaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796643741; x=1797248541;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=++kQtNxGi5R5Eb0VyIZHsH8LYW0rFTXTzQEKTox5YT0=;
        b=yup6A8r1ZQGmF7+h4+JcsqzM4AtTxldQBTHSoBUIQaz386Tpq9NrnZ3aCUrRVbeA1S
         oJJZj9oMQ4MjoUmjIAUUNWupRUpYGwkDpPq6UhIqvtjnRx9qonapgvD4sKB69mtOphZK
         F2oDhQ+fTmoZ6ox7N5IkMvHCLc/GoRCsgBP2B5g/p+ePpxtHeNrsyOHnN7d8DhqgqrYq
         K8aO7ydGW+JmbIflhoEOLn0mMPX0LjdCPts3a6fMkJpLtP1lnz/CLNYqpGO4yWgOZRY5
         vli9MBSNm7myoEBbo+1pTIJZSn0WaWjwSLFCI6eLQcoUs/bMm6oKZg5ULjRj2MUUUAX6
         bExw==
X-Forwarded-Encrypted: i=1; AL+hErHnxFmFqxNS083BTZBA/F70SpS9hrPpZYLZ4qaLhGV1HnYaMTpQh9VZZvcnYb9joec6c+g=@vger.kernel.org
X-Gm-Message-State: APuU4Z+7UIzynxrzgV1YAD/xk2ECE+hFTOEaHVz4NFi98X+mGElIJtro
	84767TpxM9D9J7832FDc+wxLlpn7HgAOJmTcTIrriVYKmCFO+1Xmf8j9PK6T+omrtswnyRq/+YA
	XfeFVQda4y6pXPdplPS/WO0u0UontTsTVrzMj+Gm/Fg==
X-Gm-Gg: AZFdTZeYLHi78VYuo9ynN6v1867s/vjFwTwDuop0fTOOED2na2W2sYrDihCOBleQPcf
	zpMFSC9kg9VNsYDqdmxW8zlFNExoDPafxpfUmqXeDI64zzlpSo1DciCJ2R8qjoKwyNoq7GdwJmO
	xrT6Guq+fyMFDD+128KPDtZKRf9PvQ5es4uBEo4zFzwoOmWLziP07jMZ9hN1kEWtFjvE9jfLAWt
	xWA9a+y+6Nl8ZveOtC3aBz/EOSDK03wpVaVW2bxxx6sYSUYFu0BFv+DwwAu9DFKPwO/gCeWrQsm
	KMNj7tz8xJemjiCLwWHPWtqXHBVwerXWGvgIg+gA/KKDh+U5Y8VMfNRZYg13cev6EN3hMVO1Wjn
	Vt/os/Q560Y12n5JBbJVQY+KtFqjBNc8GKTZHcZM=
X-Received: by 2002:a05:6808:2e4f:b0:573:8f51:6f1 with SMTP id
 5614622812f47-57f207efaafmr6174440b6e.23.1796643741358; Mon, 07 Dec 2026
 03:42:21 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207023553.4591-1-cuiyunhui@bytedance.com>
 <20261207023553.4591-3-cuiyunhui@bytedance.com> <sashiko-outbox-253162@kernel.org>
In-Reply-To: <sashiko-outbox-253162@kernel.org>
From: yunhui cui <cuiyunhui@bytedance.com>
Date: Mon, 7 Dec 2026 19:42:09 +0800
X-Gm-Features: Aa3M54rOAyDjEW-tTzVNxe5CUqpq6bBKCJtBgJtlP32aZZa1pCwIooTbktFUn3c
Message-ID: <CAEEQ3wnajTMw0hhVfW74L_YR3uAt9bSUaPzmreL88-sjrVhF1A@mail.gmail.com>
Subject: Re: [External] Re: [PATCH v13 02/10] riscv: add infrastructure for
 preemptible this_cpu operations
To: sashiko-reviews@lists.linux.dev
Cc: pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, 
	dennis@kernel.org, tj@kernel.org, cl@gentwo.org, oleg@redhat.com, 
	ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org, eddyz87@gmail.com, 
	memxor@gmail.com, martin.lau@linux.dev, song@kernel.org, 
	yonghong.song@linux.dev, jolsa@kernel.org, emil@etsalapatis.com, 
	ihor.solodrai@linux.dev, bjorn@kernel.org, pulehui@huawei.com, 
	puranjay@kernel.org, broonie@kernel.org, dave@stgolabs.net, 
	david.laight.linux@gmail.com, jszhang@kernel.org, tglx@kernel.org, 
	conor.dooley@microchip.com, thuth@redhat.com, ajones@ventanamicro.com, 
	ben.dooks@codethink.co.uk, rkrcmar@ventanamicro.com, 
	samuel.holland@sifive.com, zong.li@sifive.com, debug@rivosinc.com, 
	seanwascoding@gmail.com, andybnac@gmail.com, menglong8.dong@gmail.com, 
	cyrilbur@tenstorrent.com, wangruikang@iscas.ac.cn, atishp@rivosinc.com, 
	apatel@ventanamicro.com, arnd@arndb.de, nathan@kernel.org, 
	nick.desaulniers+lkml@gmail.com, morbo@google.com, justinstitt@google.com, 
	qingfang.deng@siflower.com.cn, linux-mm@kvack.org, bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi sashiko,

On Mon, Dec 7, 2026 at 11:05=E2=80=AFAM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] riscv: thread_info reordering spills syscall_work into second
>   cache line
> --
>
> commit 3ffa0e07d317a203c62cf46226a4dea95f6f01cc
> Author: Yunhui Cui <cuiyunhui@bytedance.com>
>
> riscv: add infrastructure for preemptible this_cpu operations
>
> This commit adds per-CPU GPR tracking in thread_info and pt_regs along wi=
th
> exception entry/exit fixup helpers so RISC-V this_cpu operations can rema=
in
> preemptible across CPU migrations.
>
> Link: https://lore.kernel.org/r/20261108213254.67805ef0@pumpkin
> Link: https://lore.kernel.org/r/avG07pmpcLGkq5i-@xhacker
>
> [ ... ]
>
> > diff --git a/arch/riscv/include/asm/thread_info.h b/arch/riscv/include/=
asm/thread_info.h
> > index 523e95c1eedb8..7889ffe8ecc72 100644
> > --- a/arch/riscv/include/asm/thread_info.h
> > +++ b/arch/riscv/include/asm/thread_info.h
> > @@ -61,14 +61,20 @@ struct thread_info {
> >        */
> >       long                    kernel_sp;      /* Kernel stack pointer *=
/
> >       long                    user_sp;        /* User stack pointer */
> > -     unsigned long           syscall_work;   /* SYSCALL_WORK_ flags */
> >  #ifdef CONFIG_SMP
> > +     /*
> > +      * Keep the offset and frequently written GPR state on the same
> > +      * cache line. Match the state width to pt_regs and assembly acce=
sses.
> > +      */
> >       unsigned long           pcpu_offset;
> > +     unsigned long           pcpu_gprs;
> >  #endif
> >  #ifdef CONFIG_SHADOW_CALL_STACK
> > +     /* Keep both pointers on one cache line for shadow-stack checks. =
*/
> >       void                    *scs_base;
> >       void                    *scs_sp;
> >  #endif
> > +     unsigned long           syscall_work;   /* SYSCALL_WORK_ flags */
> >  #ifdef CONFIG_64BIT
> >       /*
> >        * Used in handle_exception() to save a0, a1 and a2 before knowin=
g if we
>

Thanks for pointing out the syscall_work placement.

Yes, syscall_work moves to offset 64 in that configuration and is read
on normal syscall entry and exit. It also shares that cache line with
scheduler state.

The placement keeps pcpu_offset/pcpu_gprs and scs_base/scs_sp together
in the first 64-byte cache line. Without CONFIG_SHADOW_CALL_STACK,
syscall_work remains in that first cache line.

The SCS bounds check uses both pointers to check the stack extent and
end marker. With CONFIG_SCHED_STACK_END_CHECK=3Dy, this check runs on every
scheduling invocation. I kept these related fields together for that path.

I compared A (the current layout) with B (your suggested layout), using
the same base, compiler and configuration, with
CONFIG_SHADOW_CALL_STACK=3Dy and CONFIG_SCHED_STACK_END_CHECK=3Dy.
The only A/B source difference was the field layout.

Both commands below were pinned to CPU 2. The table reports medians of
10 measured runs per layout across two independent boots, excluding
warm-up runs.

Elapsed time in seconds; lower is better. Change is (B/A - 1) * 100:

Command                                                 A (s)
  B        Change
perf bench syscall basic -l 100000000   12.5745   12.5700   -0.036%
perf bench sched pipe -l 1000000         2.6050      2.6100    +0.192%

The observed timing differences between the two layouts were small
in these tests. Given the scheduling-check access pattern and these
measurements, I plan to retain the current layout.

Thanks,
Yunhui

>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207023553.45=
91-1-cuiyunhui@bytedance.com?part=3D2
