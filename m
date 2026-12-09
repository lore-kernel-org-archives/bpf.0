Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796857354;
	b=cnhjcghCCTRcjuR0U9bPYrjSk3TKSlZ9i2xSZB1JeSEIBbGhSyNR4oP5tNtJVg/XbwJZ
	 aDDwk/rBya1uuu7EB9lQ6tLny7zzTAVCOqAStj7MsfWbnMLhMw+ZJ/bsG01qqn8rMpXTV
	 sF9adyri9ETRVJyJMwdKMv0tIU6TybpUBFRo8uwmp/7cjeWnynWalXjk2mj3uXGT6y92c
	 oAba642al75AgA6x+qlRb1Fon/8tvmJXd+saRjXJVWpZWu0NXqrOTGaAjWwHE+J+gVjeR
	 DFIlAlNzizAz7eefCtIkqmY6HIKdJJSHuI4OMenSPLa+cZKILQSfRll/jqgKs8T4YGg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796857354;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=aUtsQMznVmHGlHD1VPM6KzqbsTWjib8+ZxAtLftT4YM=;
	b=d66A3AX//9ETYsWHK1LWzfpMa2XUkSasnpoMvEkczM+wa3MEy0a82CK+vSUewWw/XM31
	 v22eUxyB9K4J1DussMjuZH+9DfENggu1Qgt3HC7FrjwnBCJ7WGc2gltPYA203NDUQZ3gP
	 jiOFYaZOYregACV0TwYWg4qjOnSIKYAXyp6DW45VciAEJTCG2gPiuWVeX+68xnaK+0fbL
	 Umsa7inqzx6XwpYgvdryZwDsW89MXhbJF2GvQ1QumR3n8ViP5//tdKz2MCK9907750Mtd
	 aQyOfLmsPqLDC2xMdrAWW0n2R4irbntUBWxqxlKIyezFG2KqVA5f8nQ0E6Wg4JU+Vrw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Asz/kGQV";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DFF8606A31A
	for <bpf@vger.kernel.org>; Wed,  9 Dec 2026 23:02:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DFF8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Asz/kGQV
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bba5e17728so10678405e9.2
        for <bpf@vger.kernel.org>; Wed, 09 Dec 2026 15:02:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796857353; cv=none;
        d=google.com; s=arc-20260327;
        b=IUTKcTc4XSmWagzwMzuXHU2rnt31ZZbSZuLxdw2pb4yiGDUCW5O/J6mO5CLrCR/JCn
         5aB6NKCsZerJul9HFoS51uI8ivGHmqh7APARxFZ9HR8+Bw0eEBmZCPK9FvyjjCsuWQZj
         +zuI3MMqEZ7K8AqXhhR2PMDEZbxNfvIHViwDcvAwDl8FcpjtBU+5goKoC3TsaPfYyv0H
         WeGGwPNR9HWuKoGmUVhU51sku7bgliiAP3XlbmxEtbfKh8GihVHSYPeSKnC8qFOzbr96
         VnFl9hTJsF3YXoSx0Vu5CHYjztFPlyQWYwwF2Wss5DcKHoQk4D/fkIR+sRUqE/Q6P4kx
         tqOA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=aUtsQMznVmHGlHD1VPM6KzqbsTWjib8+ZxAtLftT4YM=;
        fh=LoFS0ky1lqaQcauVPMw4Vy8fP4MUjd0yZkCx00SS9Bc=;
        b=iHdxug0hVUkrPa9QqPGDdPPdANoL23iltJMrpuOFyOIqfdk1xMgTUkNMhofbX1hA0i
         7TQ7QAV43tZOpSL6KTEb4RSUvrUIytK3saXkeoGuZlCf4RNEIq67kOaEC7x1wC07xg0X
         nUq8gnUy54tCTpROD8eizGwgHftbtDE2+V9q/85/HbkaA6SxtIDAlkWFEvDIHV0lq6tc
         zgikuvImabyYAc8RDoRGx/wx39NNELXC0bHGIL9ldXPrp9YsCvds38IwecODNtUM7tni
         qOGD/prjBucqSs8k28DI5s09PXDVL3KJ2EZwWSngFaCijEQEKrJWg0sEdqMfUCfS4rAj
         HMDQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796857353; x=1797462153; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=aUtsQMznVmHGlHD1VPM6KzqbsTWjib8+ZxAtLftT4YM=;
        b=Asz/kGQVkVMfjL8E1oh5ucvdn2uv2h5aNeDnE120wSTMDRaXjWFpELPbTIcDtLsIKL
         4h/MK4/THMWvSJNQQsVhCKqn5jr1r6TUL7Sa5FtUMLmfSqTMnNd5d5WCej7H8JxpJLQP
         FAM5PBAf5mL6q6OIsVDboyyT761PYUqEv1jnG1MwT2Xah7M5aarhjbHsvEkB3jRuzC9k
         cIGCaLcfZjl1fLQRZi1rUAC8mibYIriIfO3HdxH3XzoetHVB2GK0tVXgoIu8LfSftd6I
         b5PbKbnEgg8HBh8LDFpIl70D7SUiRFnCAIOFOOHRuWnnUzH51WCVsCrgp37+5HOIg4va
         1aOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796857353; x=1797462153;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aUtsQMznVmHGlHD1VPM6KzqbsTWjib8+ZxAtLftT4YM=;
        b=kzI1yfcJmYJg5WwEnSA/MajL8Rpm1M89Ku3Ek/tljXqfenjgxBEZVAQN5INOxCAb3q
         y5OQvtJvUwwzmyc57Yi5WQiaOw/ffDExD9ac+Oj0/wl4GgUNvX5AKL280RWrQ6CyT391
         ZQ/tW2DWgFw4a5aF40ex5vWeMWd1Fu/WiKXx7esBw4pxrQxLGrG/VXTJmM5qMhldFC4D
         t0kF86Ttu0fNcR46gcQKnsjfGN1X2ry7BfqiYlwpeRNC17mzApMLhYsIT0KEC+MhnKXj
         Lnu99/X3S4jdnnOU3sx/hf80zemJXPfDSBNEbtOfdDwmHvPcVTIAUT8JXq9RZ2WoHp4L
         YpWA==
X-Forwarded-Encrypted: i=1; AL+hErHXV/4gA4phjinPHMXAX3WBVTwM4BqXXIPEtFFpCGWkCcLghovZRrQ9bHS19IyZpwDh7pI=@vger.kernel.org
X-Gm-Message-State: APuU4Z+S7zXSYF5xZZb1p8OOFlBBIJ/uVkPlPib7Z85eTFUZTetsTrU9
	bAlIN+w9zOdaI9ydNtI/bISn5AQwJCfBg/GWxRPmZHBQmzYvC4+ifhyoWnV5RGMw/Vl6FLDK82u
	PrvF2wv6RsaQ7QXwIb/UzH+dywwov9ac=
X-Gm-Gg: AZFdTZfwuVQoDzTzuS+AyYUoY9pRBBk7vjn8I/MtTgWoUMCkxtbTV7RANHTovdyfNuZ
	Rf3F6lSBwYJobhJ9Ck/Ud07rMFVmpYsCc/gsUOju/bhzfTS6/XJmp8/oUrqz+5ttsS1zNU5HOQX
	mps9vHIf0TD2Ql7hl87y5an6OZ5rZ/GptP+nSi3nc0cNwA1eiFSCGG1sD6el3fGHx/V86vT2v45
	TnBBNKsrzYVtNqjAQNyu6vJO5nHKGDUwLElFmx5kIY7NX4gVSZmROciqwvuCnBW7vWCw8f2LRHx
	p0Jo5qxFlz8p4SBPrRYfI988a6fimS+UCM5+6BjDF2M4tsb59xJMpnXptM2oZ+q5TOA1faqyyJn
	WH+8zTdcgwD4TkRfvE9Y1C/p00722u0Z8dcMzN9EIqOgG80qRNx3aHZ7FTLUh5d9N/6j6US3EbQ
	KpXnHdISERYuyHz7frVg==
X-Received: by 2002:a05:600c:1987:b0:4b2:3c81:d1 with SMTP id
 5b1f17b1804b1-4bc0ed1250cmr77172225e9.5.1796857352523; Wed, 09 Dec 2026
 15:02:32 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207185912.26513-1-yonghong.song@linux.dev>
 <20261207185929.26595-1-yonghong.song@linux.dev> <6c0c25059c67332a1ec89f6423ef76b1bb31c5ee.camel@gmail.com>
 <073ddccc-94fd-47a1-84ad-ae859bfb4463@linux.dev>
In-Reply-To: <073ddccc-94fd-47a1-84ad-ae859bfb4463@linux.dev>
From: Andrii Nakryiko <andrii.nakryiko@gmail.com>
Date: Wed, 9 Dec 2026 15:02:21 -0800
X-Gm-Features: Aa3M54od1pjGO2s2KHYVdIZsh0zbS_SyJoiuUjV_lRY5mFv34K6-tTuD4nZaigg
Message-ID: <CAEf4BzZHKr9fT9XZms0TXq-jEHLfhifNDQfj4FvVOxEF21jpog@mail.gmail.com>
Subject: Re: [PATCH bpf-next v3 1/2] libbpf: Poison an ALU relocation whose
 value does not fit in the imm
To: Yonghong Song <yonghong.song@linux.dev>
Cc: Eduard Zingerman <eddyz87@gmail.com>, bpf@vger.kernel.org, 
	Alexei Starovoitov <ast@kernel.org>, Andrii Nakryiko <andrii@kernel.org>, 
	Daniel Borkmann <daniel@iogearbox.net>, kernel-team@fb.com, 
	Alexei Starovoitov <alexei.starovoitov@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 6:11=E2=80=AFPM Yonghong Song <yonghong.song@linux.d=
ev> wrote:
>
>
>
> On 12/7/26 4:09 PM, Eduard Zingerman wrote:
> > On Mon, 2026-12-07 at 10:59 -0800, Yonghong Song wrote:
> >
> > Hi Yonghong,
> >
> > ...
> >
> >> diff --git a/tools/lib/bpf/relo_core.c b/tools/lib/bpf/relo_core.c
> >> index b54227faf670..b2c863294d56 100644
> >> --- a/tools/lib/bpf/relo_core.c
> >> +++ b/tools/lib/bpf/relo_core.c
> >> @@ -1031,6 +1031,20 @@ static int insn_bytes_to_bpf_size(__u32 sz)
> >>      }
> >>   }
> >>
> >> +/*
> >> + * ALU zero-extends imm, ALU64 sign-extends it. BTF before v6.0 has n=
o sign of
> > I don't think we care about the kernels older than v6.0.
> > Especially given that this is a safety net feature.
>
> This change requires llvm24, but it can still apply to older than
> v6.0 kernel with llvm24. See https://github.com/libbpf/libbpf/blob/master=
/README.md.
>
> >
> >> + * an enum, so accept both forms when bit 31 of the local value is se=
t.
> >> + */
> >> +static bool insn_imm_fits(const struct bpf_insn *insn, __u64 val)
> >> +{
> >> +    bool zext =3D val =3D=3D (__u32)val;
> >> +    bool sext =3D (__s64)val =3D=3D (__s32)val;
> >> +
> >> +    if (insn->imm < 0)
> >> +            return zext || sext;
> > Could you please elaborate a bit on why exact `insn->imm` value
> > matters at all?
>
> The exact value indeed does not matter. The only care is
> whether bit 31 is set or not, and this tries to accommodate
> pre v6.0 kernels.
>
> If we only allow >=3D v6.0 kernel, then this can be simplified.

with this pre-6.0 workaround we can trigger a false warning about
value being out of range, so I think I'd rather not have the
workaround and assume the value fits (and yes, 6.0 is pretty old and
there is not many enums that would trigger this, so it's low risk,
IMO)


let's drop the imm < 0 check, fix the selftests and this should be ready to=
 go

pw-bot: cr

>
> >
> >> +    return BPF_CLASS(insn->code) =3D=3D BPF_ALU ? zext : sext;
> >> +}
> >> +
> >>   /*
> >>    * Patch relocatable BPF instruction.
> >>    *
> > ...
>
