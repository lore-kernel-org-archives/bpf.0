Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796716562;
	b=bwuIN94vLxBPVwAq3IalNL0OIzThRzkxGHOE2UulIB2bgNooBcxCRTHT8Ma4rbfUCbP0
	 IfgnwRledtXgB7rytkaJnxqLXLEWMuT8Dr1VpO4UazzumLypYB7FePztU0p78+X9nhO1Z
	 ZlQjA+bfrOnvzemwqygFk/mLwmow7/+uMrk+3k7/KJe3ls/Lz+cNzGZQYogNtaovWlwpF
	 ivJPdZxSp4Pyw1SW2+bz3vQ7noh1LJgEf/Kt2lkQo8U90YOjgKmI61SFZZ9HPfPriWyCV
	 Vj894F0gwxPr2n3b+CNkvU9LL7nJHxG332ZtXbnsHq5NLRpcYQsEe4m4p0XFRa2TCOA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796716562;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=70CQmdKX3/w+PiSNjP5eKCzNCtrwGm+FBMlKwd9T938=;
	b=RJeCE31/gPN1/0XSjKBw7ViZthxCmFlIf8GEKGXOX9218zmq4Ct72fKGkgT44WH+xTjO
	 3SlQMMv9HR/5nevqNECsJNP/ALZyBCULandlNF6rN/sNaPYDRjSWavuGdJ4mBjk9zzitY
	 n4If0/qLLxrMR7hbQSIgu+LnZPcNv0QQb7B1aUIFbMHmiGjOxbIL0S9srgvUk9Oxn5YXL
	 FDXjVW9CGzVH12dGLTNRzYRC4vPhAuFXUCMXlgBUKJ1HSkH5aa4JgWJOF59OahcSQ5AH3
	 y4BR+FSF9JpdYsDs4dMqe+6FwZM9pYz/nC3ULlaEI0SKvjlQ3U4NYqbKrM57skZDHYw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="BPJQ/xUc";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.181
Received: from mail-yw1-f181.google.com (mail-yw1-f181.google.com [209.85.128.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3715E606A32D
	for <bpf@vger.kernel.org>; Tue,  8 Dec 2026 07:56:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3715E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BPJQ/xUc
Received: by mail-yw1-f181.google.com with SMTP id 00721157ae682-8b4fb5d96b3so9031727b3.1
        for <bpf@vger.kernel.org>; Mon, 07 Dec 2026 23:56:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796716561; cv=none;
        d=google.com; s=arc-20260327;
        b=qevvSlK37raHf82S7KVP0zSocNjyyN8o++EgBoGzOv4/wKQT/nurzVSo7bvQlLPwTP
         Y2DYxj/vosf70f3i7FaszoBuzHls0jvzbdlwoiMOaTsGr3HElCEAO8wK1WSJ+TfQhWB3
         TJQbVRXitiOTWSqMfsrqXnNR1xI4N+xKn0NzbdCNtUsJO7WUvOkdKDuNvv1Nv7lOBZtX
         G8rzN6Gtz6xaB+Kylt22HaLpU8RLiILg183inDkZLIQ4A25AqImX1nv6QRuPinlA4xmc
         fMyfj3+ykQLz1WoOI5YUsscAQaH/NKP8wZBklMUql4sfVhsxPr1rMwnyL4so5EeRjSP7
         7MFA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=70CQmdKX3/w+PiSNjP5eKCzNCtrwGm+FBMlKwd9T938=;
        fh=Pmc9U/sZ99MO6RuNDqcgcXepoFtd4og09sZpl4n7Tuo=;
        b=UnbQrtcQYcsQ4CJ+kZ3wKmeMjAB0uWkjGr4whh2VZICsdxCb17VbVgO0fl6bsRq+ah
         tNsO+KXQPYQvZey04YccXMeiLgoAtStPYi2ecdmiU4eabZyfn/fU7oZWVduOp62MwSol
         okOIaC2mO1J8Wcq6pBXFAARJMwXGGftnBXr1fJYDT9aXggbd6zytc6FXWCCVkGxDASVa
         CwTZ/94bVaLnO+fPn7n7VWpiAaWoZ6UhFWRKzBwUSMR08pLOS5D3HDm4TzsjIn4haTw6
         F51y/kyEFWeoi0bkgfrH0Ie5W2jQCdgF4mzjDG5VR7sK3vqVLaC5JCRobz8DB8h2C+Sd
         w3kA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796716561; x=1797321361; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=70CQmdKX3/w+PiSNjP5eKCzNCtrwGm+FBMlKwd9T938=;
        b=BPJQ/xUcBqSzoHRHkcsxMFt+05YLUKdl5RiIMdRXXEPHOXMs5xjvp8fkPG4ssU6ciG
         kL7++dQM2H/Dvr08fEPi34Pt7zBsLYQ1wFDCdnVENPEakQGOSB/LztKybTD23G8K97AS
         VgYmyDeoELyAYissW5avVT355ELV4hhQJMQnsFN+Uig3JAFuUXktsf0JcYPe1QevEZZE
         Ycm34YH5ZwZZm5k3rgWttKM5lVLQ2JuSweJicJX2gkVW10qkzKsLJYpMa98i48a3QA9R
         FV9jmZ8bAQZF9Vs/BltWUdlX4HMcVl5OkggZ7A2Ug73iKiD7V/Xr7DUkEQYIIQAm5LoB
         c7JA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796716561; x=1797321361;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=70CQmdKX3/w+PiSNjP5eKCzNCtrwGm+FBMlKwd9T938=;
        b=wbr2qtcGvw9NzpI4c2yZuGhXloEUV6ZFsYZrtaPq4WyU0Zgb4CIMX3aAeonwMizvJb
         AJyN30ezfH5oMAvXAZYyyl723A3X5bD3xY8TL/jGBcva3GiUvJpELTRaLZ06G2zKgYM+
         GoMEroiePXETSrGqwow8o37uAfyuV6TSHZ4NZPwrD14DZ3UkCJmIrQ8ck9c1K5RatZ1k
         +oM8rzREZ8/vuo4ufVDt6tL06mqpTHGxowXxtLlJLIaIsA0iNoW53MYm4qCd8pgMnhqF
         Ke30eIIvS+7U17dZg6CLLv5H4fZ9pDmI2ySdfIqRmVFqBtaP3FcoVqhe95dkdRQCfRuM
         P0og==
X-Gm-Message-State: AB4q+uHOF2J7GmxNynCl3Vnn8m7MqpZ3tAYqehPfbBBAXMEQicoyam8D
	C0DfB99daYmQVkcxf6IYhiyJDMskE5mxJaifCiKpGGX2qcQOXs0GOY0CCVd2uk001CcIXX/TdzA
	kCL00pyBM5TBYbiZRC/7COSevqUSqu5Q=
X-Gm-Gg: AZFdTZeWVteEAYRmOfEZBR4cVN2kDwgC3HEJAlEeddwGXT3q1o6cimWs2NVckAna8in
	pguxeIBp1DRK6k0gqEp+O3T/Qq3N3oBZ4hCsb1lxphQkUufTngPrrhvhERbp7hqlHrlaaXC+71D
	xhOKzIxGTGB8JCYcgxWYezcx5iICJ+78S4WnFRwRsR8PtNLJRR6ZuP0mQMnBBi1oL4QC+9eOlbA
	EhBqYnxIj3i0NtPn2oFUtNXuv2ZC+NdyJ0i4sycMqj/RyGc0BE6x65t3tORKo0USHtYg1Eo8iEl
	1T3IhTb9AO3ZFnbF73KDiJnCl7B2KYjlU7TAJBSQBV8hGivw/siF+UVvMbupK/WPWhYwyC9FJ4r
	7PeJnkA/WIbRJXsIVhPf7akEYfS5C7zWPrLOh0w==
X-Received: by 2002:a05:690c:6d10:b0:8ae:b617:712d with SMTP id
 00721157ae682-8b724c803c1mr9690347b3.13.1796716561012; Mon, 07 Dec 2026
 23:56:01 -0800 (PST)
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
From: Anton Protopopov <a.s.protopopov@gmail.com>
Date: Tue, 8 Dec 2026 08:55:49 +0100
X-Gm-Features: Aa3M54qbLcGDtaGF9CN7rCWQk_Sf1lOjbQX4TermTbXGkscpQqQ7TP-edD4cseI
Message-ID: <CAGn_itywDOF=Tvfjg_5sb7JkmFPgpRtbrUaW1ShJZDqO5g_EuA@mail.gmail.com>
Subject: Re: [PATCH v3 bpf-next 1/5] bpf: Use the prototype of a module
 function for a vmlinux ID
To: Andrii Nakryiko <andrii.nakryiko@gmail.com>
Cc: bpf@vger.kernel.org, Alexei Starovoitov <ast@kernel.org>, 
	Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, 
	Eduard Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>, 
	Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	John Fastabend <john.fastabend@gmail.com>, Viktor Malik <vmalik@redhat.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 8, 2026 at 12:20=E2=80=AFAM Andrii Nakryiko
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

Right. That case doesn't change. The module has no FUNC of that name,
so the vmlinux ID stays.

> And if user erroneously specified module BTF FD + vmlinux BTF ID
> *while* module's FUNC is unique and actually is in module BTF itself,
> isn't that an error? Why are we trying to fix it up for user?

It is an error, and v1 and v2 refused it. But libbpf itself makes this
pair for "mod:func" since 8f8a024272f3, because its lookup searches
the types of vmlinux first. So every binary with a libbpf from the
last years passes the vmlinux ID when vmlinux has a function of that
name.

As Alexei pointed out in v2, refusing breaks programs which work
today. For example, a module FUNC which differs only in parameter
names, or one which takes fewer arguments when the program doesn't
read the extra one. Those would get -EINVAL until they are rebuilt
with a new libbpf.

At the same time the kernel can't just take the ID as it is. It looks
up the address by name in the module and takes the prototype from the
ID. If they don't match, the program reads arguments as wrong types,
and if the module function takes more arguments the trampoline doesn't
save them. So the kernel either refuses the pair or fixes it. Fixing
it is one lookup in the module BTF, and old loaders then get the right
prototype.

(Patch 3 makes libbpf pass the module's own ID, so new loaders don't
depend on the remap.)

> I must be missing something, sorry, but please elaborate.
>
> >
> > Take the FUNC of the module instead when the module has one of that
> > name. Otherwise the dedup of BTF merged the module function into the
> > vmlinux FUNC of the same prototype and the vmlinux ID is right.
> > Loaders which pass the vmlinux ID keep working and get the prototype
> > of the module function.
> >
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
