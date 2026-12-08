Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796716668;
	b=lFNsfwGLzR5K3o1/56iPrXp9bvNqhTiApPTwmjIbonjfLKLgqP86CaKe5ORf4O2nDfte
	 rVb6SffABWUaTcERguwbrgq9CNytsCyMxqZZFebNOCaaBe+3AQR3Fausa3GylyavuoQ28
	 jcj2h1+LuDqvPE2gBhDco9dpKmklqhM30zYtsg6QY6OKqlvPGHJaK0FxGQACiMhwo1tFO
	 OeklVa+aKxOmB+opJOlR/w+BzraMsbdAJ7mL3H1nOLJ7eMNxYcqM2lXnNEKBxlaWcNSb7
	 sVotwiR1nSLy6ONaUm75SFEweCcTef6r9cRpCRimn+5suJ1IUp5NRqU9qz3wUiM8T8A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796716668;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=H1ynRzznCo1ZqRmIiOC9H0V30diB7Atx0nj9aOYvUIU=;
	b=G/8QesblIE4lqanx7k4E7SJ/d3m9QWj2mA/rGu9F+NrZRmmHJnMTU8AGSFLx1p9YmfWj
	 +FlWhERxZkUKlUFMF2o8Wr2XY4dRC2VMjlX3XKbG2Y4xTtibX6l0zZ3fo0e2oSQGQ1m9y
	 6JqxcxROgOztcurHd+netqO+pjts12K5sMbGowhFstUsKA3SdRg6FDFKekKKrO6RLVs++
	 OtEZfq7coCxqGjoegiCLrnPuNSzXtkBEj3qUSIegQpX93LHPDbL8A0jhRsT0Jy6xnGVa6
	 dp/W6ugw2ILhpJ+BAsT7ij4lzMR2fHf5LQXUX/nzk652I/qdfJjGYx5p2Xm4YkHiqfA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zabxPsox;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.172
Received: from mail-yw1-f172.google.com (mail-yw1-f172.google.com [209.85.128.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB3CA606A31D
	for <bpf@vger.kernel.org>; Tue,  8 Dec 2026 07:57:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB3CA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zabxPsox
Received: by mail-yw1-f172.google.com with SMTP id 00721157ae682-8b4e04eda5aso26719577b3.1
        for <bpf@vger.kernel.org>; Mon, 07 Dec 2026 23:57:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796716667; cv=none;
        d=google.com; s=arc-20260327;
        b=f2D2GtJahPJhEhJ7THZ4Uf6RNHCLMrlXemMf76LVV79c2ZBel9NPsmgLn1bJq1YPhL
         g8zU9givR/iCZyvoakIslanduTKE/kYdQyolLR/02qC7MWXecvSNh0dvcRC54fkSzT12
         9rNfDlewLuty6vf+4Lf1mRWVSZeTkhaNCssnIGkTrtc63bQ2uaKi6oitKjOCXS/VR3x3
         X4+1OaBbg8ZYI0z9Z5xysG82ypwFJd312a+GtCcg75UD+5ulvZ+kH7pDY5SpwQrFS5T2
         yr8c8fL5OYs3oyAEIH0+w57ATeQAqKBc5q9TiC2N80D+Kd6FGWo+zTSWv2m2FFd/wMAa
         c1NQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=H1ynRzznCo1ZqRmIiOC9H0V30diB7Atx0nj9aOYvUIU=;
        fh=Pmc9U/sZ99MO6RuNDqcgcXepoFtd4og09sZpl4n7Tuo=;
        b=rdvuD7u0YntzU3XURCTp+UBoCOy3xhVgHoNSjQy3/DOMuk6jvAgoa+sgDoo4skAEas
         wkQ4mpfXPznnqeVL+1SMtSxOfcXRSUk2vz4P1sUNCXZ70XYBb8+KmR5okiyDDEYmOyNo
         tXU6SYTNa0htwsz7akcfzsmXTbtuAmOChekGmo68Lw6GXYR+P7wDMWF5ymf1a5Y1vLl6
         IC36AuFTE00byGBRPu3BgWwskDEvhCxfuNj8M2rfj9XLUmIOanDwn1ToYfpA/bKdeYyT
         HNf1FvGdIVeyPxLwDmbSAkghxgquaKLHNwG0R/8POKQtwn7TmDb9N8Obh3srZgf6GnqU
         6j3Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796716667; x=1797321467; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=H1ynRzznCo1ZqRmIiOC9H0V30diB7Atx0nj9aOYvUIU=;
        b=zabxPsoxxIgSByqLSRi/UG/WBIBwr9wJdhaoOUmV6SkuGEB4eKY7+bdHkY6aLsSysg
         8VaHVqF3NzEv6Lb+s+Q9d7RhchN6SIutbrrfArY8zjYV4s9amDvzR5q03Q87HsfZGPlz
         Gxf8uognTQdFipALSkDABLYWLDcyAwCnhzd23kuqfHZauCkcn+Cuwo520Q9gWa4fwL2Z
         vi4DO6tFGyBuLMtT2UZVWi2G0IBBrdRf1AeQmKFl65cRfb7vLbIzGbRdU14C4OO8CvUC
         6kRtm161HKtniM9rSjC3enPxhjC0yp9zPb0z7kwaDXWU7ZAs6fJlX6PS1ICLm3KRCpDb
         8cpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796716667; x=1797321467;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=H1ynRzznCo1ZqRmIiOC9H0V30diB7Atx0nj9aOYvUIU=;
        b=UY0B7wCfkPkwtGDidXcsUmrenCb4r+ZmObd8J8+4E5gv7c3ml5EhWxgojDRi2on09d
         aBYhClz8b6LkIZLL3XxXM9mVpqy9jNIFr1psuKHAJ1+SKuVBnDnkfzmM1l+U8P75hUim
         PMTLr1JAjrxmtz7QANesM00/aBXaCKq5uBqyoVWxlOLvbDsn0niRVSzX4/oUe9KMb8Kz
         NbIbtCZ5RHPcBWK5hp8NGC1uK7HFoIDQPnI5nGhpgY73Wl/cGL7wuI5ZjjiEADcklHe5
         Zw3im3kmH3boyOrfxH03MLagTj1e5cEowfAG0U1gPnTWeBOigbKMO/dCX06RPqKNg6hx
         ATOg==
X-Gm-Message-State: AB4q+uFv7PaRl5bjBfNvITKx9HUOwmUOgZ8/dtWVl0BqG6iQbonmUSqv
	OWE2UP7RdRkv/IzENkMmDDg8u1l/7tgJJnwmLeSc8LKsC7BFyhWDf35mUEs/q6Z2FDPq4VrKUG4
	zGNRa2M9CrfZtwkuabs8CaML8j1wvJnQ=
X-Gm-Gg: AZFdTZdbMEWsvZ5eclBEQe+h+NKoEPMcYj4bEsUIhOKBJtHpKEgncBpOkZPbDPbuV7H
	eukjkRduarXBOyzzRuEamAIoB+QHZ/EpAWHw+cwqMvlhHzaeaXwZ0aYxiPhCxgNYngDy4dhk41K
	S1eFg6Formxi8Nn+H7KWVsWKU7M/WSqqW9xJKmRH1rk/cdVSVbLdoePSwAXa7GPjzbNIlRPojoF
	ibHbCi1XKjTW0NnSzcnIcz4BXRIrmGghQ1fp4fh9rdZ+A7nKelDJ2wt56DY4FY92lZsbMz7V91i
	2pomCgdf7gi9/oefQbIvIqTGi557jX5hrVEt3p6tQ4jY2Mj05pOv6NBk571IoJqasAtxnBZzZNl
	DQ+h1kIIrHyE1DL35ycc8unu3Se4mO6LPL9XPfg==
X-Received: by 2002:a05:690c:6b89:b0:8b4:ccfc:e397 with SMTP id
 00721157ae682-8b660661e2fmr62236997b3.11.1796716666785; Mon, 07 Dec 2026
 23:57:46 -0800 (PST)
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
 <CAEf4BzbPJ8+vM4iMJNPa3mbXqH2j79uLHogMqUxunPsqaLDFRg@mail.gmail.com>
In-Reply-To: <CAEf4BzbPJ8+vM4iMJNPa3mbXqH2j79uLHogMqUxunPsqaLDFRg@mail.gmail.com>
From: Anton Protopopov <a.s.protopopov@gmail.com>
Date: Tue, 8 Dec 2026 08:57:35 +0100
X-Gm-Features: Aa3M54pfVlrxU2yR63EPe-wNs8t6vEwPI6nlmzFJnKrVWlh_-m0EK3GDH-wGdsw
Message-ID: <CAGn_itwt9hgKKPahFj6j+iEmBokRp6zGHHHwHHH1AwYwFdbdmQ@mail.gmail.com>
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

On Tue, Dec 8, 2026 at 12:27=E2=80=AFAM Andrii Nakryiko
<andrii.nakryiko@gmail.com> wrote:
>
> On Mon, Dec 7, 2026 at 3:19=E2=80=AFPM Andrii Nakryiko
> <andrii.nakryiko@gmail.com> wrote:
> >
> > On Mon, Dec 7, 2026 at 8:10=E2=80=AFAM Anton Protopopov
> > <a.s.protopopov@gmail.com> wrote:
> > >
> > > A program can be loaded with the BTF of a module and the ID of a
> > > vmlinux function. It then attaches to the function of the same name
> > > in the module, but with the prototype of the vmlinux one. When the
> > > two prototypes differ the program reads the arguments as wrong
> > > types. And if the module function takes more arguments the
> > > trampoline doesn't save them, so the BPF programs can clobber them.
> > > libbpf passes such an ID for "mod:func" when vmlinux has a function
> > > of that name.
> >
> > I'm sorry if I'm being slow, but I'm trying to understand why we do
> > this workaround in the kernel if it should be userspace specifying
> > correct target type? I get the situations with dedup reusing FUNC type
> > from vmlinux BTF, if their protos really match. In that case we should
> > get module BTF FD + vmlinux type ID, it's still correct, right?
> >
> > And if user erroneously specified module BTF FD + vmlinux BTF ID
> > *while* module's FUNC is unique and actually is in module BTF itself,
> > isn't that an error? Why are we trying to fix it up for user?
> >
> > I must be missing something, sorry, but please elaborate.
> >
> > >
> > > Take the FUNC of the module instead when the module has one of that
> > > name. Otherwise the dedup of BTF merged the module function into the
> > > vmlinux FUNC of the same prototype and the vmlinux ID is right.
> > > Loaders which pass the vmlinux ID keep working and get the prototype
> > > of the module function.
> > >
>
> It also feels like FUNC shouldn't be deduped across vmlinux vs module,
> tbh. It should be deduped to avoid multiple copies within vmlinux or
> module BTF, but deduping from module into vmlinux BTF itself seems
> wrong. At some point we wanted to attach address to FUNC so we don't
> need to parse kallsyms, don't remember where we landed on that, but
> with that we definitely will want FUNC from module to be its own
> entity from FUNC with the same prototype in vmlinux. And most of dedup
> will happen at FUNC_PROTO level, which is the *type* entity, while
> FUNC is a bit different, it's declaration of an *item*, not the type.
>
> Either way, kernel doing remapping and guessing of user intent seems
> quite weird and unusual...


More-or-less, it was (and kinda is, see below) the original plan, but
"not deduping" isn't a one-time fix, as this has to go through pahole,
and there still will be old loaders (old libbpf) / or old kernels
(with new libbpf). (See the v1, and "remap part" comes from Alexei in
v2.)

Once this "remapping" way is done, libbpf, pahole, and resolve_btfids
can be patched to 1) not dedup module vs. vmlinux functions 2) record
removed module functions (for vmlinux we do not care). Then, once
everything is in place, kernel can be patched to be more strict.

(This would be so much simpler if pahole lived in kernel...)


>
> > > Fixes: 31bf1dbccfb0 ("bpf: Fix attaching fentry/fexit/fmod_ret/lsm to=
 modules")
> > > Suggested-by: Alexei Starovoitov <ast@kernel.org>
> > > Signed-off-by: Anton Protopopov <a.s.protopopov@gmail.com>
> > > ---
> > >  include/linux/btf.h  |  1 +
> > >  kernel/bpf/btf.c     | 46 ++++++++++++++++++++++++++++++++++++------=
--
> > >  kernel/bpf/syscall.c |  1 +
> > >  3 files changed, 40 insertions(+), 8 deletions(-)
> >
> > [...]
