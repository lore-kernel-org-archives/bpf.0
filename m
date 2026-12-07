Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796638981;
	b=hAQ+TWmbeMvYBK5emsMf1oTQgussNNd1Kh8fmV2f5C5AuVctPuYbsirLPfPyXOfVhOCx
	 KXUGZm9z15iOcvTjYZckWFLhXOgnyOKfzNP9Gg7QEWHqQ2C7LfZ/dmJkkGYmHqRjD6+l5
	 8m0TTtjxdrRS4jTLFWyGoCFI0NBYcVCB9Eb0yOHpTUiTpXOxuNRaaIxCaquSOspPSFHGW
	 6fWAp3kPdMYELPwMhgtv2ahaZzF4A9vSKlwiC/+dNJYz1lQkMM950XIabNfbZknuTcnwQ
	 t1A8Ic764LEKRvGt7am3pbnZAAfp1d2U6PJhPxv3M1RUlK2XtVNCEcZNAao5ozKXURg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796638981;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=ew9eebeS/Z24jZPEPxVSCbwwiz9peh2FP3w90wuVbpA=;
	b=HBQPaMpK4Op164pDfWZzckSPZJkDY1YvjaPmBPD4HcfsQ+tGYM5DNLo3IrURP/YmW+Xk
	 qVuEJc8Sl38YZB92CQHeIAgq6ysq63dVJ4iWas5kR/33nfNrrU2VOqGmpUGjrveunbyE7
	 ht0PnP2WnyItEnVrtYmBxKp8V8idCloQxDGlk5yKVdoofOrJ0sCWGC1E8jXm0nq0Seinz
	 WFWq2iZhkNB+K1CJGLDt7IrVUsbVDLOtOlQpW1J20hiuBtT7JCqu4PcbXYM89iAMXKPP5
	 8bSFEsRkBnrLRpgQw6w/nwCByo6Xu4Q30NfrK2gJM1qNlVUIsZvE6WfHTSBjy9BvDKg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pqfpsUvG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.169
Received: from mail-yw1-f169.google.com (mail-yw1-f169.google.com [209.85.128.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EC82606A322
	for <bpf@vger.kernel.org>; Mon,  7 Dec 2026 10:23:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7EC82606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pqfpsUvG
Received: by mail-yw1-f169.google.com with SMTP id 00721157ae682-8b0ca1ebc8bso24497357b3.2
        for <bpf@vger.kernel.org>; Mon, 07 Dec 2026 02:23:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796638979; cv=none;
        d=google.com; s=arc-20260327;
        b=Oo5mSYyuIEwpBC451aOFMs407nkPMhUxJncUzKd7QT5t0dQNcXgEiAC6pmIzNBCAXn
         3JgBcFn6BrAANMLz65GLcwuU+N5FYvgox40lvUX/IKDY0kG1QsG/TltzanGbnLypQW8W
         8qJSqeAfmQy4Xp1vt3BTnkk+nvW/ixRuyg2zu9N4UPyBk+y07oE5n2pUtlCOouaFq4yV
         6SoLDkEcVsuVQoPaSzJT5+jNGsTeLjrvvInrZl0i6iwfl4d1xT0skW9g2Ob8jxjLeZQ1
         T+P/FJJZoPyfH6VYVG2v8VJM9vDOnM7VcH1WA9D8H/pgKqhqHoMk17jbctrZyvngpgQU
         je2A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ew9eebeS/Z24jZPEPxVSCbwwiz9peh2FP3w90wuVbpA=;
        fh=WSSJPQbZr2ntTXWFTuywEDiY+iYZOo4N+ggu1a7rGRQ=;
        b=f0iTX1E7etXCOX2i+pZc/bK86piVNR6my8j7GK3DTowcbvjnumWBEkikKNxfWm7+Tx
         ANwg6C/f0CHh4QeePBs8L6plKx6nkBMyXEtOGq01lIHoYCUC/nmIN0ZJdA3M/zNOlTgd
         v42OoB2EJ5SRVsfaCdBFrzJnpoJwcnqGYXcIqR85bPeS4oVT734bUW03momX+h4B/lwQ
         aWHvPbS/Lg4Db2gXi40ZsKDiw3tCsZ662WEWOrdw2ZU+qClgMcl+BhvT1II3ML3aP0Qc
         TqMQGgAaPYQkrufdwdaCxK8YiLM7/a/I5EZFd6Dn56RxSKU8bAkce6tYcJgoxpxuLi35
         tRJQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796638979; x=1797243779; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ew9eebeS/Z24jZPEPxVSCbwwiz9peh2FP3w90wuVbpA=;
        b=pqfpsUvGytcM0Ejhuy9fGN7o2ivxjbSd4Gd7YI1WkJU/gde8eXfFeHXozPZrjwGk56
         tMBzyDj/P9eUSXXgEl4JEgZQagarvZvsixuGo6kwW3wg1yM1pDK7DZqguPP9xZSFi0xv
         MUK73WHda4YBAK8QLdhF/tbezhmc9bR7fCYgxNbbb9TEGnRseYUywqycU9rI1WvgkZgH
         6Awsg0UcA+7AUmtWfmN4IXJVPPXQUMGHuInFFWcDZcSyVIWgr2IO7apralfHx4lOxHRK
         JHKogRJ4klaJpWG2QFSdw3rz7VB9+1B29tSG1S83DsyjctrhA7S5wRzHmKYoPDiuyzJM
         uheA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796638979; x=1797243779;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ew9eebeS/Z24jZPEPxVSCbwwiz9peh2FP3w90wuVbpA=;
        b=CoVa7cOpyPKOA05unM9AoDh3RpAqK9LETEQ5LOD0TNc2enyPm9cDlpYCdnkZJzfakU
         7YisInrmBH341kXB9gL60Rq5d3TUlieOLTNSX0PW1/WvD3U8buhrtVKceal1A3rOf92Y
         EJo5Hvn5KoIUkNIsb7a8thKMF3wOnVna6feqV8wi+ge8OfT0NDRqrE1SbZbdBHJ14bM2
         MXdcFGvN+piS1C2AD7Tr3YuV7uNITS8GjHg7ksln1K0QaLelyu+IgurPwa2wvE340aki
         FDptJo7A0GKnfU+/dWYd8TvMF8ExJgARxn517y875A92PFna1gy91fUA9W5rz1Jo77LQ
         4YIA==
X-Gm-Message-State: AB4q+uHLK5NBd6imU6iDWX82f9WcMCVFZslQsJNKf+Y8jEjnBA9oAOe3
	R91I4l93a2cG0XcXSlLhDdEmARgutb6U+WaLZMwISzcIz7O4H6Zdsocb1IkFf2NQQMHCxuh3V2i
	iTMBfXLPOrPN0/889inKr/OwAp0oiirY=
X-Gm-Gg: AZFdTZfwzZCxV+/oTchwmGPpJBpiRxkZQ6mazJI5t4Og8cjgRJoo1kTs/IHVr1DEjyB
	K3xdQcX1FHs3UX12C0XlaTkIXG064qXLozwuSXKgDcaNMMqKsDaQBdjhulddmOyCfIQ1EPG0JM9
	CLA/1jiEBkqVMowYeGrGskuDf7hRsVzTtlaLN4LvTvj2bDW73Tz4xYXnbS8zQF1W4VBPLBY2p9Q
	jFsGdzAL5cHrkVwVs1NdiLlvSHUgBNpgLjw62FbzuV1QQPsW34J71azoQ/dTPkOAVDJrY2OcV55
	kKKJszfxdLw0Gm+X0H0VLd9yD0uBMtwGEqBBavpvXufu8U51SPsEjqUPRINdfCrNJWE2ZI0H3PC
	VLfRaXn0RE6z/jZz1hZ7nbynJox0Sr9sgJ97lIw==
X-Received: by 2002:a05:690c:e3ca:b0:8b4:fc74:a00 with SMTP id
 00721157ae682-8b660d480bamr50342207b3.27.1796638979374; Mon, 07 Dec 2026
 02:22:59 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204154705.1411391-1-a.s.protopopov@gmail.com>
 <20261204154705.1411391-4-a.s.protopopov@gmail.com> <axP5cT1OKBxMTb5x@krava>
In-Reply-To: <axP5cT1OKBxMTb5x@krava>
From: Anton Protopopov <a.s.protopopov@gmail.com>
Date: Mon, 7 Dec 2026 11:22:48 +0100
X-Gm-Features: Aa3M54qX4lIPE9XZaw_EMCC6cl2IQWquxitqA-YwYbtbe63mLAfmnMvof0xIaoU
Message-ID: <CAGn_ityzzt_7U=b4EwmPM8QWArJaNjk_4-te60M3N5OHViC-Cw@mail.gmail.com>
Subject: Re: [PATCH v2 bpf-next 3/4] libbpf: Look up the functions of a module first
To: Jiri Olsa <olsajiri@gmail.com>
Cc: bpf@vger.kernel.org, Alexei Starovoitov <ast@kernel.org>, 
	Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, 
	Eduard Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>, 
	Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Emil Tsalapatis <emil@etsalapatis.com>, 
	Ihor Solodrai <ihor.solodrai@linux.dev>, John Fastabend <john.fastabend@gmail.com>, 
	Viktor Malik <vmalik@redhat.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 5, 2026 at 12:45=E2=80=AFPM Jiri Olsa <olsajiri@gmail.com> wrot=
e:
>
> On Fri, Dec 04, 2026 at 03:47:02PM +0000, Anton Protopopov wrote:
> > For "mod:func" libbpf looks func up in the BTF of the module, and
> > that lookup searches the types of vmlinux first. If vmlinux has a
> > function of that name too, libbpf takes its ID, and the program
> > attaches to the module function with the vmlinux prototype. The
> > kernel now refuses this when the module has a function of its own of
> > that name. A glob of a tracing multi program for a module walks the
> > types of vmlinux too, and takes both IDs for such a name.
> >
> > Look up the function of the module first, and take the one of
> > vmlinux only if the module has no function of that name. The dedup
> > of BTF merges a module function of the same prototype into the
> > vmlinux one, which is then the type of the module function.
>
> nice, as Alexei noted, this change is still needed because of the
> duplicate ids check in the multi link attach, one nit below
>
> Acked-by: Jiri Olsa <jolsa@kernel.org>

Thanks for taking a look!

>
> thanks,
> jirka
>
>
> >
> > Fixes: 8f8a024272f3 ("libbpf: support "module: Function" syntax for tra=
cing programs")
> > Fixes: f2aa370dfe57 ("libbpf: Add support to create tracing multi link"=
)
> > Signed-off-by: Anton Protopopov <a.s.protopopov@gmail.com>
> > ---
> >  tools/lib/bpf/libbpf.c | 75 ++++++++++++++++++++++++++++--------------
> >  1 file changed, 51 insertions(+), 24 deletions(-)
> >
> > diff --git a/tools/lib/bpf/libbpf.c b/tools/lib/bpf/libbpf.c
> > index 8ed4786e0e51..72330598a0f8 100644
> > --- a/tools/lib/bpf/libbpf.c
> > +++ b/tools/lib/bpf/libbpf.c
> > @@ -11869,7 +11869,14 @@ static int find_btf_by_prefix_kind(const struc=
t btf *btf, const char *prefix,
> >        */
> >       if (ret < 0 || ret >=3D sizeof(btf_type_name))
> >               return -ENAMETOOLONG;
> > -     return btf__find_by_name_kind(btf, btf_type_name, kind);
> > +     /*
> > +      * A function of a module first, then the one of vmlinux, which t=
he
> > +      * dedup of BTF merges a module function of the same prototype in=
to
> > +      */
> > +     ret =3D btf__find_by_name_kind_own(btf, btf_type_name, kind);
> > +     if (ret > 0 || !btf__base_btf(btf))
> > +             return ret;
> > +     return btf__find_by_name_kind(btf__base_btf(btf), btf_type_name, =
kind);
> >  }
> >
> >  static inline int find_attach_btf_id(struct btf *btf, const char *name=
,
> > @@ -13887,40 +13894,60 @@ bool btf_type_is_traceable_func(const struct =
btf *btf, const struct btf_type *t)
> >       return true;
> >  }
> >
> > +static int add_func_id_by_glob(const struct btf *btf, __u32 type_id, c=
onst char *pattern,
> > +                            bool skip_own, __u32 **ids, size_t *cap, s=
ize_t *cnt)
> > +{
> > +     const struct btf_type *t =3D btf__type_by_id(btf, type_id);
> > +     const char *name;
> > +
> > +     if (btf_kind(t) !=3D BTF_KIND_FUNC)
> > +             return 0;
> > +     name =3D btf__name_by_offset(btf, t->name_off);
> > +     if (!name || !glob_match(name, pattern))
> > +             return 0;
> > +     if (!btf_type_is_traceable_func(btf, t))
> > +             return 0;
> > +     if (skip_own && btf__find_by_name_kind_own(btf, name, BTF_KIND_FU=
NC) > 0)
> > +             return 0;
> > +
> > +     if (libbpf_ensure_mem((void **) ids, cap, sizeof(**ids), *cnt + 1=
))
> > +             return -ENOMEM;
> > +     (*ids)[(*cnt)++] =3D type_id;
> > +     return 0;
> > +}
> > +
> >  static int
> >  collect_btf_func_ids_by_glob(const struct btf *btf, const char *patter=
n, __u32 **ids)
> >  {
> > -     __u32 type_id, nr_types =3D btf__type_cnt(btf);
> > +     const struct btf *base_btf =3D btf__base_btf(btf);
> > +     __u32 type_id, start_id, nr_types =3D btf__type_cnt(btf);
> >       size_t cap =3D 0, cnt =3D 0;
> > +     int err;
> >
> >       if (!pattern)
> >               return -EINVAL;
> >
> > -     for (type_id =3D 1; type_id < nr_types; type_id++) {
> > -             const struct btf_type *t =3D btf__type_by_id(btf, type_id=
);
> > -             const char *name;
> > -             int err;
> > -
> > -             if (btf_kind(t) !=3D BTF_KIND_FUNC)
> > -                     continue;
> > -             name =3D btf__name_by_offset(btf, t->name_off);
> > -             if (!name)
> > -                     continue;
> > -
> > -             if (!glob_match(name, pattern))
> > -                     continue;
> > -             if (!btf_type_is_traceable_func(btf, t))
> > -                     continue;
> > -
> > -             err =3D libbpf_ensure_mem((void **) ids, &cap, sizeof(**i=
ds), cnt + 1);
> > -             if (err) {
> > -                     free(*ids);
> > -                     return -ENOMEM;
> > -             }
> > -             (*ids)[cnt++] =3D type_id;
> > +     /*
> > +      * The functions of a module first, then the ones of vmlinux, whi=
ch the
> > +      * dedup of BTF merges module functions of the same prototype int=
o
> > +      */
> > +     start_id =3D base_btf ? btf__type_cnt(base_btf) : 1;
> > +     for (type_id =3D start_id; type_id < nr_types; type_id++) {
> > +             err =3D add_func_id_by_glob(btf, type_id, pattern, false,=
 ids, &cap, &cnt);
>
> nit, add_func_id_by_glob fails only with -ENOMEM, so we can drop
> err and return -ENOMEM directly on the error path

TBH, I prefer to propagate error, especially after we added fmodret stuff :=
-)

>
> > +             if (err)
> > +                     goto err_out;
> > +     }
> > +     for (type_id =3D 1; type_id < start_id; type_id++) {
> > +             err =3D add_func_id_by_glob(btf, type_id, pattern, true, =
ids, &cap, &cnt);
> > +             if (err)
> > +                     goto err_out;
> >       }
> >
> >       return cnt;
> > +
> > +err_out:
> > +     free(*ids);
> > +     return err;
> >  }
> >
> >  static int collect_func_ids_by_glob(const struct bpf_program *prog, co=
nst char *pattern, __u32 **ids)
> > --
> > 2.43.0
> >
