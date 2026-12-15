Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797333619;
	b=edL+w5TWwLOgn4HIPH5ly4ZmRt20LRSDhf+4XnvnMxX7dy7JQ81gTyfKV/ElV4yUJE+I
	 qZVyfwhq3V025ahqm8ZtC6pETmEFSw+NMdGFS+kSt+BTwxMvwCij71F6YUxAhXLIcD5FX
	 g00hDFTvMzZ0VwYJE8P1pbwkC856kwEgSTVqNJlJ0TyiggCS9uC8xC44siKrfaoLz7L4i
	 GkvQpYqVYDeWITKxNrVPkW4yLu0rrIbhdsnkQc3t5hp1pt7RJJk3zqPP+PHQfVRsDE8jc
	 fwydc/HiCe0pE0oDSSzsZok3pSqiLjSu4q9MucJYCQjCij1TftG4MH3Zc0ygdzGNlsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797333619;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Date:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=uuNcfHZx/jTcFha82nuUAjyMT7tHRxpYAhNJTZEI+1A=;
	b=c67U9hFqSNDfTuwbSxLDklUFtrMbPSwtQwVSbeyHG6dFPNHP2Ps16X8iESejK3jDDHCQ
	 R8JJ2vCzycyZ0/vTb2/xX6+Ov0s6/84whSPALnWIzkIcEISrIEQ5ADTY7kvoAIdgs9M/D
	 lk+lrz/De8h5f4uWQ46/8pnU1KnijQYPhcCXdeCh3o8l9EIv2mSCO3SPQdFYnZS59UzZ2
	 hFpdAGBtrMd9SnIYnos04K++xi0l8sQDEvYAaBgwwdKm8C/pEsT+YkfeIEcDAsdkGlYUf
	 IWvd5/tjrdGbGw0C2sjS4JamZSVvjvJgvtGoDD5snTXCd0cvqW2wXVeSNhWrVJGZi3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nSj3fmIf;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F1CC606A31D
	for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 11:20:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F1CC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nSj3fmIf
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bd882d75dcso5805455e9.0
        for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 03:20:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797333617; x=1797938417; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:date
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=uuNcfHZx/jTcFha82nuUAjyMT7tHRxpYAhNJTZEI+1A=;
        b=nSj3fmIfvYeaso//TK19eFAQZZzHmsinQw5CnlJrV4aGg6T4oZuk4RUEEKMi+QWWgK
         HtyHLLJknqU/tkJAsjgjocpR579w0ASAdpxVwU/YP2L5SGRP5SJy6zhZuOC3WceBMsH6
         6CsKdZ/PrKBTySU6vWBBPuTuifEaJ7h/wN9vbjTacgr5My+g5w1ileBK8rqDEGHqBBt/
         XpiNZS8YErqBEU7y+3UkgESOBanDrljblChqGnd0umlUyKmHymQ9D7/QtHSDCdnHzVMZ
         WxbCRxGA93AM8MDcj7xFIJSw6kDOn+76HX11B9Z34RxjrmFzo0I2ToPw1n0s7sKjD0tV
         oRUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797333617; x=1797938417;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:date
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=uuNcfHZx/jTcFha82nuUAjyMT7tHRxpYAhNJTZEI+1A=;
        b=jgKuk3hXntVxix4ChWzPzFYrIrQnqoTeQ79wrbeAggd+ogTDxGpj4CCjkKPRw64KMf
         hjyPaSaD/rELA+HWBO6cIrBckr/PZ2tfBDfRfyF74jxciJuoypqLyKCkml5XDl/O2GZD
         3MT9tw3GdhQRyS/ewUiS0uRhtwTbBPgelvPFs4NWVUm3cZL2x2dHhsOJcFFDfcyrV6Qw
         r8t7dS1FGqYACTbzK3gD0x810UuW4Qn8YGGrGvjJdxDiHVvOgUdNKpBLxDq6j0A9QajE
         zzCHNdKndnK6k5vA6Lb72rhF2N4JYjx+Iadax5DOpsX1qrsDZybss+0Oa8meKwDbbTTQ
         nTaQ==
X-Forwarded-Encrypted: i=1; AL+hErFgHRfa5lPOK2zXmI0iwaluKbr20DKPfTe/KPsXvcqAzld0SgYV8w0m2Nmorh708cfPCBM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGwFhthxr6ktpzE+Up6xHpNtNx5hV0/T1edjdb1sisU8JyzP/e+
	/ME0CBQ2Xez4DAsC8KPX8nlkX2bwEZlHdi2nXUjLyThCgHV9ejbzgPro
X-Gm-Gg: AZFdTZcbZbonUk0BfMOs2NgaItEHyxdHaKCiDFu7Hat2Y4o3K/nTvMdCYWGjDp2Tx7R
	Vljo885X8WhKAip9rTQXz1LZAk2JsSC0W2KOC8N/7A6DXqBHJxUL4OHgq599ygL34UkrOCsZbuS
	S2I8mRhxfP342bxLL7HLYERuoYmmaMt02W6VTzn3rw20rBxnyjeEffECqHujYshQfDsOOp1Nz84
	dkwoJq/QgCIHmhGhgqo6r/IyXHEdwx2gjG0bLEKmtlkK2FSDyGRjRp3K+9G04zQaaCwbpe9GL2Q
	D4VlQ+NnIN/u+uRFd++6aa36ls3WPUcZGuBlDna553GylGIYAyHkutuyOMGG2y7Yb0kIs+eYXet
	Q0VAaZZK4oBAhpoNi+peA/bBn9W8w1Y+Wu9t0rdJpoIUTBWMEz7sodGVfEqHg4Qky9c5aSSXai1
	kzwza5GLWS6BLRW2Du+wWLclBSwbyjP81yVwCnw+m2Ck1NoDGmcF0N5d6OtYmZt8eZz2fASPXff
	dOBRZoFGUUFhmqeykLQD0QK+gS1z18R2+hZdkYeqPJuQDp+6kLm6kcY9fpyhqgo2oTB+Qasa9Fk
	JeIdjXSODyD9kSdySQ==
X-Received: by 2002:a05:600c:8b0e:b0:4bb:5e8c:13bc with SMTP id 5b1f17b1804b1-4bd8b815fdbmr39313005e9.7.1797333617392;
        Tue, 15 Dec 2026 03:20:17 -0800 (PST)
Received: from krava ([176.74.159.170])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95edc7070sm3132801f8f.42.2026.12.15.03.20.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 03:20:16 -0800 (PST)
From: Jiri Olsa <olsajiri@gmail.com>
X-Google-Original-From: Jiri Olsa <jolsa@kernel.org>
Date: Tue, 15 Dec 2026 12:20:15 +0100
To: Andrii Nakryiko <andrii.nakryiko@gmail.com>
Cc: Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Alan Maguire <alan.maguire@oracle.com>, bpf@vger.kernel.org,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Eduard Zingerman <eddyz87@gmail.com>, Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Quentin Monnet <qmo@kernel.org>, Alan Maguire <almagui@kernel.org>
Subject: Re: [PATCH bpf-next 3/6] libbpf: Add btf__add_loc_param_named
 function
Message-ID: <ayEibzZaBCpRdcpO@krava>
References: <20261214213350.856157-1-jolsa@kernel.org>
 <20261214213350.856157-4-jolsa@kernel.org>
 <CAEf4BzaWmG7O+_cP_=u+iRZExXiS7W1LsZ9ZAxmqgEap7QjOWg@mail.gmail.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAEf4BzaWmG7O+_cP_=u+iRZExXiS7W1LsZ9ZAxmqgEap7QjOWg@mail.gmail.com>

On Mon, Dec 14, 2026 at 02:01:55PM -0800, Andrii Nakryiko wrote:
> On Mon, Dec 14, 2026 at 1:34 PM Jiri Olsa <jolsa@kernel.org> wrote:
> >
> > The BTF_KIND_LOC_PARAM address can have a name, which is the name of
> > the ELF section the address is relative to, but there's no interface
> > to set it, btf__add_loc_param always adds the type without a name.
> >
> > Adding btf__add_loc_param_named function that takes the name as an
> > extra argument. The name is allowed only for the BTF_LOC_PARAM_ADDR
> > location, which is what the kernel accepts.
> >
> > The btf__add_loc_param function stays and adds the type without
> > a name as before.
> >
> > Suggested-by: Alan Maguire <alan.maguire@oracle.com>
> > Signed-off-by: Jiri Olsa <jolsa@kernel.org>
> > ---
> >  tools/lib/bpf/btf.c      | 39 ++++++++++++++++++++++++++++++++++-----
> >  tools/lib/bpf/btf.h      |  3 +++
> >  tools/lib/bpf/libbpf.map |  1 +
> >  3 files changed, 38 insertions(+), 5 deletions(-)
> >
> > diff --git a/tools/lib/bpf/btf.c b/tools/lib/bpf/btf.c
> > index 189d0496db3b..fd7cb55ec0e5 100644
> > --- a/tools/lib/bpf/btf.c
> > +++ b/tools/lib/bpf/btf.c
> > @@ -3414,9 +3414,11 @@ int btf__add_decl_attr(struct btf *btf, const char *value, int ref_type_id,
> >  }
> >
> >  /*
> > - * Append new BTF_KIND_LOC_PARAM with specified size and flags.  Values are
> > - * added via btf__add_loc_param_value().
> > + * Append new BTF_KIND_LOC_PARAM with specified name, size and flags.  Values
> > + * are added via btf__add_loc_param_value().
> >   *
> > + * - *name* - name of the ELF section the address is relative to, allowed
> > + *   only for BTF_LOC_PARAM_ADDR location, can be NULL or empty;
> >   * - *byte_sz* - size of the type, in bytes (1 through 16);
> >   * - *flags* - combination of enum btf_loc_param_flags values
> >   *
> > @@ -3424,15 +3426,20 @@ int btf__add_decl_attr(struct btf *btf, const char *value, int ref_type_id,
> >   *   -  >0, type ID of newly added BTF type;
> >   *   - <0, on error.
> >   */
> > -int btf__add_loc_param(struct btf *btf, __u32 byte_sz, __u32 flags)
> > +int btf__add_loc_param_named(struct btf *btf, const char *name, __u32 byte_sz,
> > +                            __u32 flags)
> 
> 
> maybe btf__add_loc_param_opts() and move flags and name (whatever are
> not always required fields) to opts

ok, will change

thanks,
jirka
