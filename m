Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796686027;
	b=pHufLWKX1RUiCQaJiX7ZXNiHa/FrMCGOc37qygPY+T8nM46QGQjzE9XUx93c1A7VVrEF
	 fCXNSMPU/J4+hYTJMf4i1d20ib4t80pWLFPZqMGe8/km3KxR/lUTiSRYhI4cJmrsij8cT
	 6oYOIQg6ldi6ndtBLJXL5hvQjxwDtIoCN9vPSGEn4miiRZ/V7QOooHfolY6I2gFSPftYM
	 ATyjG+nZHQs+0yQgvl/fwYZqeQruDn1Y8koIWUkAL0KW3ZMaGBtxLpZN9phm1PV7zYUFs
	 UmCcBqwpjlPGt+pYltQobpl+OqOBTu/VELWGon4lUgPgEYsEgUHLXrGHuBIJargxx/w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796686027;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=SELXeUMDlvPT4x1d2BkdWmydTKq8Z7FHdaIkRH7FuD8=;
	b=L34CjL0O7JvlOox++HfXs34ICyj8zVsD3kpmUVHomtuq+G5BWXe+snY0L6inqRLkoehu
	 GbuOz9ewc3Txao90HlKBnilTy73B3X7CuWKmq4aMkzmO1hH4n73SKb4gBerXdSnGkZ43x
	 wVzfAvLS2/lyg73ifE2oQ5E1t0VZdFT6/s8tM8HHkjCTb/ZImM9nvJcr9jJaPbIUGcP+h
	 44/85c3I/ENkyX/DZXU7rVGEWF/bhDYeARocv4bVN97uJL65zMPBgS/y7KbtKPJSuCAtt
	 Ek5SWjBfRPFA3mB4vH4td+7UNoLouUZz+Yf6b1XON+VFlPjAxLytOY4GonuRACNkG4g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L9Nfi6QD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADC65606A31D
	for <bpf@vger.kernel.org>; Mon,  7 Dec 2026 23:27:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADC65606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L9Nfi6QD
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4c8fef0a906so145797f8f.1
        for <bpf@vger.kernel.org>; Mon, 07 Dec 2026 15:27:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796686025; cv=none;
        d=google.com; s=arc-20260327;
        b=a0y47O8xJFWFNirdmxhyWB7NQXK14Pk1mnaGvnDCxrTd5sClra/JXm/99aWLk9JRH1
         t59b8YcNmMx5hHRS1HewpiRJ8FP2UfEqkphdGwOzHC5FuSqzAdJzkiOywB+kFk9wUeOV
         DCrUuBjOdP/urfDNkQh5IekONH2AQZfYAEtXluzs1hUAPXgOhzRRhBcrkdVSFovRYdkH
         G+5OUIJfGlH6ooOOo2cZoGdAvW7h3KPGAyz7PnqGpvesoyGnvuusWPTtVZfeTJx10IbU
         a4whgk7daYSPWUcPxXrDRj2HvrS7RQbEdugkgpXQ1mIJcH45R1ASmsu2NzyV3ncX6hsK
         LFEw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=SELXeUMDlvPT4x1d2BkdWmydTKq8Z7FHdaIkRH7FuD8=;
        fh=3yO4f53Win+9QJd9oR+ZsGBTMY8gb03xCpkImDIZIpI=;
        b=KXZMYxAb7d2Awam7gDjYJEupIqF36uf0dc+mLfYaClzYE2jSncw2x3H2Mq6Jb981PB
         8fF+umDkj/41STj3sCgZqi6bAlCfBH7A6Lddev1JQfnhoB/Zm62alsDIlxPPmeAJFEa3
         UtgbY8HYPlEdiIBQRyJXH+h3tAiF8iRrvPASJziKIRiQlzYf0yxmPaTiD+n42WxP0SGO
         cpUpsaXnNbsMrcvhjncanmQX5WMZcIpF8Lo/VmMp4wGgM0URAXSL69mVY5iB/PHfliHl
         otiBFDOFiuxKpoWn+KokcDyXfkXS7NkJd8zka8U8x8d63TRhIWCld20VbHFVJRs/pVW4
         JWFQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796686025; x=1797290825; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SELXeUMDlvPT4x1d2BkdWmydTKq8Z7FHdaIkRH7FuD8=;
        b=L9Nfi6QDLmTVK+T0IzXyD1v7T8fxSMpSmuCOxga5Q2zoeNEZ+VjbwQXCusD8diYeVs
         uR6czwZITZvwt7aFLge8qzK0GhjdOO4cmJmGQsWos3ANJC/Z1ie+ByqtKniNyl71YGMB
         Bt4RAMIE6CeeTTzPnMG0L5uA0HXQzUquUBp/i/IBUUyqsEIFBpLR8Nv8Isa9vkaACxGv
         fM/cnJD6vsslrcvvElWGy+8kJ4F1mdZnIMmmpSNqo3E6fOx0SrcX3caPFxZc6DP/dc2X
         oSxYqpPSN+tjYw3aUJFhgSRwMUAN0EoBcj3yuAVVLLukB43BpjvG/n7xZI4Rw9LMk8hW
         vq9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796686025; x=1797290825;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SELXeUMDlvPT4x1d2BkdWmydTKq8Z7FHdaIkRH7FuD8=;
        b=v+KPoB5ZX4QjJu75KvMyojmAb1cio+47R8pfZd/tlMtPQsB8ATL0yqIrJW2O2YMofo
         l3KIsNjs8DIlGEfOpO8AttVaN+3BJYH4WAVIZXMHeZNnrWU2zP/tce9ltTHy22+U0QYU
         z4TejuylGN3MCkulDqSr06UQAEJxI0h1YgFWIoydEw/OXj6JzsdoRuDiSV4C7t3OolvN
         s98RGp84Ha6OwmdjRA/MME3VQ7397+KLm+1SmyF7/uRXHfLCGigztLXd4M5l/WgCugxZ
         9UWp+jiNKJ3c7672ae5iOZxdKS1kKt8kPjjKLeVn4ehUG+MffM/irqi5G8W0V9uQVlPS
         clqw==
X-Gm-Message-State: AB4q+uFIJre0MgBKVbFADIotJtAXw3cc0L1klF57BS89CPniZWBWkgml
	OH4hzabAgnihw/YPz1If/6Ih5OH3XA3/3Axg8z5c37M65TtVIEqFaAFbpVshq4f5lUHX3XjSB7M
	Rjx6QUqN1MnFM5ZAs4l8Gjc81BcScngQ=
X-Gm-Gg: AZFdTZcEQRVwJ5g+odluLYGZN9WIdE23W7KudN1NAfFz0qpGUFyEhNCR7DMPbTb2tnA
	8qZawHDy+MIOpX74jh5zzPKZTE3NpZAM8zwFoPcaBw5GySlJP9iMMZi26QtfT2q6s64IJ8hATrB
	BS7JC/cp/54DwUV8EeD53VDMyweJitzXB+J7mbZ7EGNAJItAGWNNOdJF7CJ2VxAN8Gzokcss3NG
	e9bRxWsU7ieNCWl9QQN9riMH/UCrIo3AcJqI4ZKb8bNQwHmr7bKEhJ58vx2WOoTfy3OLsiYTO2m
	lO7DJ/+3zrJq39+4oZpOkeVbKpP6AhpuQ9JiNj443bBYkWw+H0+tXakS1LeYAhNTlFYc2bAqpWs
	0yU/uci1yfGK4MnRR0sVu+6uQkEoo6zDnBxQsiNesw8SFZi/hJnX+aqChr8BcfTRmIvDaz5CzFY
	AU9an2Mgcr99ZSPMJrM8meNYkr8P3n58MYRg+cMzrLcyVNC6U9uowWkK8=
X-Received: by 2002:a05:6000:2411:b0:4b4:2ce4:6dc4 with SMTP id
 ffacd0b85a97d-4d1eb030deamr25217345f8f.48.1796686024904; Mon, 07 Dec 2026
 15:27:04 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207162225.83915-1-a.s.protopopov@gmail.com>
 <20261207162225.83915-2-a.s.protopopov@gmail.com> <CAEf4BzYbRSDBWTWbyYA5z47fJHpq-gGbSnvd8v6igi1Tn3ruCQ@mail.gmail.com>
In-Reply-To: <CAEf4BzYbRSDBWTWbyYA5z47fJHpq-gGbSnvd8v6igi1Tn3ruCQ@mail.gmail.com>
From: Andrii Nakryiko <andrii.nakryiko@gmail.com>
Date: Mon, 7 Dec 2026 15:26:52 -0800
X-Gm-Features: Aa3M54o6KDTCE59r-q6HD46r3Cd-vzoPeLeLuEjwcu3Rwau8ZF6mUfi7r0FWX6w
Message-ID: <CAEf4BzbPJ8+vM4iMJNPa3mbXqH2j79uLHogMqUxunPsqaLDFRg@mail.gmail.com>
Subject: Re: [PATCH v3 bpf-next 1/5] bpf: Use the prototype of a module
 function for a vmlinux ID
To: Anton Protopopov <a.s.protopopov@gmail.com>
Cc: bpf@vger.kernel.org, Alexei Starovoitov <ast@kernel.org>, 
	Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, 
	Eduard Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>, 
	Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	John Fastabend <john.fastabend@gmail.com>, Viktor Malik <vmalik@redhat.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 3:19=E2=80=AFPM Andrii Nakryiko
<andrii.nakryiko@gmail.com> wrote:
>
> On Mon, Dec 7, 2026 at 8:10=E2=80=AFAM Anton Protopopov
> <a.s.protopopov@gmail.com> wrote:
> >
> > A program can be loaded with the BTF of a module and the ID of a
> > vmlinux function. It then attaches to the function of the same name
> > in the module, but with the prototype of the vmlinux one. When the
> > two prototypes differ the program reads the arguments as wrong
> > types. And if the module function takes more arguments the
> > trampoline doesn't save them, so the BPF programs can clobber them.
> > libbpf passes such an ID for "mod:func" when vmlinux has a function
> > of that name.
>
> I'm sorry if I'm being slow, but I'm trying to understand why we do
> this workaround in the kernel if it should be userspace specifying
> correct target type? I get the situations with dedup reusing FUNC type
> from vmlinux BTF, if their protos really match. In that case we should
> get module BTF FD + vmlinux type ID, it's still correct, right?
>
> And if user erroneously specified module BTF FD + vmlinux BTF ID
> *while* module's FUNC is unique and actually is in module BTF itself,
> isn't that an error? Why are we trying to fix it up for user?
>
> I must be missing something, sorry, but please elaborate.
>
> >
> > Take the FUNC of the module instead when the module has one of that
> > name. Otherwise the dedup of BTF merged the module function into the
> > vmlinux FUNC of the same prototype and the vmlinux ID is right.
> > Loaders which pass the vmlinux ID keep working and get the prototype
> > of the module function.
> >

It also feels like FUNC shouldn't be deduped across vmlinux vs module,
tbh. It should be deduped to avoid multiple copies within vmlinux or
module BTF, but deduping from module into vmlinux BTF itself seems
wrong. At some point we wanted to attach address to FUNC so we don't
need to parse kallsyms, don't remember where we landed on that, but
with that we definitely will want FUNC from module to be its own
entity from FUNC with the same prototype in vmlinux. And most of dedup
will happen at FUNC_PROTO level, which is the *type* entity, while
FUNC is a bit different, it's declaration of an *item*, not the type.

Either way, kernel doing remapping and guessing of user intent seems
quite weird and unusual...

> > Fixes: 31bf1dbccfb0 ("bpf: Fix attaching fentry/fexit/fmod_ret/lsm to m=
odules")
> > Suggested-by: Alexei Starovoitov <ast@kernel.org>
> > Signed-off-by: Anton Protopopov <a.s.protopopov@gmail.com>
> > ---
> >  include/linux/btf.h  |  1 +
> >  kernel/bpf/btf.c     | 46 ++++++++++++++++++++++++++++++++++++--------
> >  kernel/bpf/syscall.c |  1 +
> >  3 files changed, 40 insertions(+), 8 deletions(-)
>
> [...]
