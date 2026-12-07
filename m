Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796650512;
	b=qL/7SKJWbKQlplLE5QPcVTLX/7IqxiKYmBCSKFaVEJl0+zkC1Sm91qztHgX+dodke8Fr
	 q7119Hdk9D08imaD4jgI+i72y+CjGI2yKxSJtGkCdVO5W1tcj+GNBdiuWyB9q+/u/LF6r
	 NAji0OQ2DGQ4WFpaG5yLWJuEaoKAKEFdv+ols3tlWIme0BS+YV3WQwHwfS2F3Yfq+eyzV
	 n6i2fUjvp7NnJM8enI95rkWhEr2YXalp8hwVEA+6QGGa6txVvfoq4eS/MH1trUPMa1zaa
	 Eq0mhOErYSsvrZjB5SkNEhi6PTt676F2Nxe02++U1W6ELU7u3FcpQZMvn75YW0maatA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796650512;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=nJSQB2GZ4/PjMk6jicBavqLfHqzeax3kUNVJwgZ42ds=;
	b=1U4vXMeCA4VN25wW4T8twlPW/MR1cU/8VXXqWEhBsxi7AGSBWAxV+ZqXlP7CpOw6uvPu
	 L9E3eVUJFY3Lu1d6B8q6E9Fq6bOx4yaXRq93R79Goi9je4m53nIrwSeVFcxDOyHOoQ3Wc
	 T6dsupRWugeGT/HUi0KgTKEAL3G3f1HxG+XQZTc5RyF35C1TrGGmSBkuyq8Z8YSnzm0yl
	 9dxNMi7pSUxzfRM+HvU9uosullWADFbXabA3a79dGQgLIK9AKQYp307y2tTfTurfxm9lg
	 I7M6/Ugbbg7A1fbmt2V8mebp+Ht6FJLeeacrhzXz3SR0VZksDmLb6niE4zCUSZKh91Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="MHkdA/Ul";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.41
Received: from mail-yx1-f41.google.com (mail-yx1-f41.google.com [74.125.224.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7036606A31D
	for <bpf@vger.kernel.org>; Mon,  7 Dec 2026 13:35:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7036606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MHkdA/Ul
Received: by mail-yx1-f41.google.com with SMTP id 956f58d0204a3-67da3d03263so2929912d50.1
        for <bpf@vger.kernel.org>; Mon, 07 Dec 2026 05:35:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796650511; cv=none;
        d=google.com; s=arc-20260327;
        b=UXOVm8HDVFvgKiQ/Yur0O13/oy8npWBpjExyDRZCaURNKwIVKjlxyJrduM+sWfqsVB
         tsEK2HJNRW1L3C4436tpgICvqA89GSraNJxENz8KyEz6gSsVDZIYRVIlg4D6f2aIgqpG
         ehOYjW7d5cNy+JKISXqjdhNBNeZL/ediR2Bj5tXiNLWSmIEJGYIvMJWNsjDcdx0kWNqD
         p7ldGcuPRXEa9bK563L7EFE4uf3hlOamdcMMDArLGH7VpEIuGlMnrTa+yDaWfVPFrWUM
         M3eQHsmh4/JanUn7g9t0fdJOPVZZkuQZarLCNyw+4e2t4SbzwyL4uo4tk6TLiNbiM0LQ
         /JPQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=nJSQB2GZ4/PjMk6jicBavqLfHqzeax3kUNVJwgZ42ds=;
        fh=nbNmawhfHzr98SK0aqq8AyDpPOS9SIMfxWtRkBbf2k0=;
        b=CWwtRtcqNMjS7mOJyb0L8rkeFFoseBer5xWMJJ5DH0cZhC2CSWYVnIgOF3GW+bmRgh
         x1SAjvsJuWQpgDlmZ3/dLm194Pyg0g9EmqwRzr5m5esQeYDzghAcK/ZMbkVtekDpIYVi
         gVGyJmqszRYWxU6KGnF5yKol7IzSuoh/Douekh9dtdOWiCoS7hylscT62JEzLQ3scHRP
         ct3HP4RPA05l6HXQWNbSrhAhyBWeY3xK1wUdtPCgSe17G9WSdQioryTxXA4iEI1rWTiS
         3i2OlTRvevAYhkcUB21KMWOGe3BR8BrECzXZc7+mSg2E8J92/R+KqgnIIp7KalQasn56
         5STw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796650511; x=1797255311; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nJSQB2GZ4/PjMk6jicBavqLfHqzeax3kUNVJwgZ42ds=;
        b=MHkdA/UlBV0cCEz6qfmQziAhKTat+ApS/45IsCfh/h7sU/Qekd+pBOVlIHjhlXcVhj
         y/HcyX/uNAuVoJ8efcHM3Tdrf8RHFlbksmAvhbw1yxQwBZu5pBpJPVzzqO2ruWI7C+9h
         ic6Uzp4kSBxWS1RYGce0hTmIr4mbTTbbBgKn7oKvn9HpuVek8hB0HQeLsAmIYnzXI5T+
         8Mgx7pkfYfZ8PaMvCijKSOLuKjjPZL17AuTtob/hmVBcCTHhfR5GWaSZw58vvufNrpNk
         7TPYsInbmYsW8fdAbwFxAtrhV3THgt+73bdrHlX1AyHf3I6GkC7PpZ5av56RGnspU+kx
         Sing==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796650511; x=1797255311;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nJSQB2GZ4/PjMk6jicBavqLfHqzeax3kUNVJwgZ42ds=;
        b=GhtIxZqxyfYgKr4FdqIhfmLDzeqhi2MADulKEgCt/+U8uw8SOLncz6FmvejunnxR39
         Wj9Gl4jz65EeMxZZCDIGCm3AvyuSf1ExYIM8gpWzVH98LEvEmTnvFxISFbz71LdO9fUv
         ieQtlf+uiYqFq7xL1oAr0tu2Ck1xrmiYkMoDWzT2f6vRlUVhO2uADFfPp5P23se6NIB+
         RYChXdaiZPuXePNxta+r7cZALFHo3HyroU6/8/Kav+R6MQ+vQ7WMvWYPSdrYHZkQQD0U
         e7ttzxp8wMr2mmnbEw8ydMla9f183zkYYBa5SoR5Avg3CYxIAGKXbz6oXiJHbjDIAaMd
         zMew==
X-Forwarded-Encrypted: i=1; AL+hErEn+9PzaRpMSyzSXdWTa1BGC0EbE+P79NYeWkxy6Q9/b0cnmMG9msNtmgpD5aiqQRtrhDk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHfDGfY0UeyIl9sPnQLcziT5goI2ITBBYPM5P72mJy5UMdhhDCs
	FkdEvj7SAxpRt8XwmrhoAn7lTsM4YV1GI6mota/YPLBvEXudneUwtDC+7gRXp60I94sKEJYMHqO
	SoTkpKXOzx5BBpDFLp2z3FgaNv1yXc5mLYjzLQEY=
X-Gm-Gg: AZFdTZege2Dy9jgPnBQIIegWqt1jWK6fOC4ZlTczyTkPjOPTziwZo/0Q09efpdkFF6f
	Mv4ARThi6u8xqn3EqIc9uNkEHUziSHol4M8vhmNzfrvdO2LIXbw9EWyZDbysrtb/jEdH674c7P3
	6DidAc7CnihoyNBoRyJhEzm0jMVhG3DGOl7mT/0RVXOhZxuvSfOuFzJV1XvlEOn28ZVJ3QtH89O
	Kg5DNCFUrPnbsKM7Ek0WRvwVhazGgVZQv8obWJxZP+SE7wHJ4Rftaf8gyiHFVg5qq8MRPVZbcm5
	NioKDPxmmI0N/icK/FU1eCHuJQfxUgd83X8VxqoQK84MGkEKwZAnq2BVNF7mrEz15IoDou+G1TR
	K0Uv9mdL0jy0f0aP88p7Tr9M1dX1UlP1HcHvisUitC3R7/nqeBMAWAno7PMQ=
X-Received: by 2002:a05:690e:1286:b0:67d:aba0:65be with SMTP id
 956f58d0204a3-67f6ec5e956mr3674674d50.39.1796650510712; Mon, 07 Dec 2026
 05:35:10 -0800 (PST)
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
 <DNCHP7VXXVZU.31FXPPNYLFNJ1@gmail.com> <axP5aOcFUGIWjwzA@krava>
In-Reply-To: <axP5aOcFUGIWjwzA@krava>
From: Anton Protopopov <a.s.protopopov@gmail.com>
Date: Mon, 7 Dec 2026 14:34:58 +0100
X-Gm-Features: Aa3M54rWTZl0F-VFfRWdHE7S_O2Xghn2cl-RGJFKRZ5pfIymTvNv78ew6RHsqSw
Message-ID: <CAGn_itwG8SzoLohWBaLYDoLPDmxYJi6=5-HBSqQc9MY-7WzNig@mail.gmail.com>
Subject: Re: [PATCH v2 bpf-next 0/4] bpf: Refuse the vmlinux prototype for a
 module function
To: Jiri Olsa <olsajiri@gmail.com>
Cc: Alexei Starovoitov <alexei.starovoitov@gmail.com>, bpf@vger.kernel.org, 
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
> On Sat, Dec 05, 2026 at 03:47:28AM +0000, Alexei Starovoitov wrote:
> > On Fri, Dec 04, 2026 at 07:46 AM Anton Protopopov <a.s.protopopov@gmail=
.com> wrote:
> > > And one case which worked before is now refused: a caller which
> > > passes the vmlinux ID while the module has its own FUNC of a
> > > compatible prototype, e.g. one with other parameter names, which
> > > dedup doesn't merge. libbpf with patch 3 picks the module's own ID.
> > > Other loaders have to do the same. Such functions are rare. In a
> >
> > It's more than one case, I think.
> > vmlinux has foo(a, b), the module has foo(a), the prog doesn't read 'b'=
.
> > x86 trampoline does:
> >
> >       nr_regs =3D bpf_jit_place_args(&x86_arg_abi, m, pos_of_slot);
> >
> > It saves 2 regs, the module needs 1. Such prog works today.
> > libbpf passes the vmlinux ID for "mod:foo" since commit 8f8a024272f3.
> > These progs get -EINVAL until their libbpf is updated.
> > What a prog gets with module BTF and the vmlinux ID:
> >
> >   FUNC of the module            today        series   diff below
> >   ----------------------------  -----------  -------  ----------
> >   other names of params         works        -EINVAL  works
> >   fewer args, 'b' is not read   works        -EINVAL  works
> >   other type of an arg          wrong type   -EINVAL  right type
> >   more args                     not saved    -EINVAL  saved
> >
> > > A proper longer-term (to deploy) fix: both cases go away if
> > > btf__dedup() stops merging the FUNCs of a module into the FUNCs of
> > > vmlinux. A FUNC stands for a symbol of one object, so the two aren't
> > > the same type even when they look equal.  Then the kernel can refuse
> > > any vmlinux function ID with the BTF of a module. This needs a change
> > > in btf__dedup() for split BTF and a pahole which picks it up. I'm
> > > looking for comments on whether this follow-up is ok.
> >
> > The 2nd case doesn't go away. It grows to every name that is in both.
> > test_shadow() has:
> >
> >       btf_id[1] =3D btf__find_by_name_kind(mod_btf, symbol_name, BTF_KI=
ND_FUNC);
> >
> > That's the vmlinux ID. With such pahole bpf_testmod has its own FUNC
> > for bpf_fentry_shadow_test() and patch 1 refuses the load.
> >
> > The series finds the FUNC of the module already.
> > Lets use it instead of failing.
> > Old loaders get the right prototype, before and after the follow up.
> > A FUNC that pahole dropped is still not covered.
> > A glob that passes both IDs still gets -EINVAL. That needs patch 3.
> >
> > btf_own_func_id() replaces patches 1 and 2.
> >
> > diff --git a/include/linux/btf.h b/include/linux/btf.h
> > index 6014282..510f587 100644
> > --- a/include/linux/btf.h
> > +++ b/include/linux/btf.h
> > @@ -254,6 +254,7 @@ int btf_check_and_fixup_fields(const struct btf *bt=
f, struct btf_record *rec);
> >  bool btf_type_is_void(const struct btf_type *t);
> >  bool btf_type_is_arena_ptr(const struct btf *btf, const struct btf_typ=
e *t);
> >  s32 btf_find_by_name_kind(const struct btf *btf, const char *name, u8 =
kind);
> > +u32 btf_own_func_id(const struct btf *btf, u32 id);
> >  s32 bpf_find_btf_id(const char *name, u32 kind, struct btf **btf_p);
> >  struct btf *btf_get_module_btf(const struct module *module);
> >  __u32 btf_relocate_id(const struct btf *btf, __u32 id);
> > diff --git a/kernel/bpf/btf.c b/kernel/bpf/btf.c
> > index 3597ba1..6312b7c 100644
> > --- a/kernel/bpf/btf.c
> > +++ b/kernel/bpf/btf.c
> > @@ -664,19 +664,13 @@ static s32 btf_find_by_name_kind_bsearch(const st=
ruct btf *btf, const char *name
> >       return btf_nr_types(btf);
> >  }
> >
> > -s32 btf_find_by_name_kind(const struct btf *btf, const char *name, u8 =
kind)
> > +/* Look up only the types of btf, not of its base */
> > +static s32 btf_find_by_name_kind_own(const struct btf *btf, const char=
 *name, u8 kind)
> >  {
> > -     const struct btf *base_btf =3D btf_base_btf(btf);
> >       const struct btf_type *t;
> >       const char *tname;
> >       s32 id, total;
> >
> > -     if (base_btf) {
> > -             id =3D btf_find_by_name_kind(base_btf, name, kind);
> > -             if (id > 0)
> > -                     return id;
> > -     }
> > -
> >       total =3D btf_nr_types(btf);
> >       if (btf->named_start_id > 0 && name[0]) {
> >               id =3D btf_find_by_name_kind_bsearch(btf, name);
> > @@ -707,6 +701,42 @@ s32 btf_find_by_name_kind(const struct btf *btf, c=
onst char *name, u8 kind)
> >       return -ENOENT;
> >  }
> >
> > +s32 btf_find_by_name_kind(const struct btf *btf, const char *name, u8 =
kind)
> > +{
> > +     const struct btf *base_btf =3D btf_base_btf(btf);
> > +     s32 id;
> > +
> > +     if (base_btf) {
> > +             id =3D btf_find_by_name_kind(base_btf, name, kind);
> > +             if (id > 0)
> > +                     return id;
> > +     }
> > +
> > +     return btf_find_by_name_kind_own(btf, name, kind);
> > +}
> > +
> > +/*
> > + * The address of an attach target is looked up by name in the module.=
 Take
> > + * the FUNC of the module when it has one of that name. Otherwise the =
dedup
> > + * merged it into the FUNC of vmlinux.
> > + */
> > +u32 btf_own_func_id(const struct btf *btf, u32 id)
> > +{
> > +     const struct btf_type *t;
> > +     s32 own_id;
> > +
> > +     if (id >=3D btf->start_id)
> > +             return id;
> > +
> > +     t =3D btf_type_by_id(btf, id);
> > +     if (!btf_type_is_func(t))
> > +             return id;
> > +
> > +     own_id =3D btf_find_by_name_kind_own(btf, btf_name_by_offset(btf,=
 t->name_off),
> > +                                        BTF_KIND_FUNC);
> > +     return own_id > 0 ? own_id : id;
> > +}
> > +
> >  s32 bpf_find_btf_id(const char *name, u32 kind, struct btf **btf_p)
> >  {
> >       struct btf *btf;
> > diff --git a/kernel/bpf/syscall.c b/kernel/bpf/syscall.c
> > index b9cd3d5..2258861 100644
> > --- a/kernel/bpf/syscall.c
> > +++ b/kernel/bpf/syscall.c
> > @@ -3069,6 +3069,7 @@ static struct bpf_prog *bpf_prog_alloc_attr(union=
 bpf_attr *attr, bpfptr_t uattr
> >                                       goto put_token;
> >                               }
> >                       }
> > +                     attach_btf_id =3D btf_own_func_id(attach_btf, att=
ach_btf_id);
> >               } else if (dst_prog->aux->is_entry &&
> >                          dst_prog->aux->func_info[0].type_id !=3D attr-=
>attach_btf_id) {
> >                       /* what an entry calls is a function of its owner=
 */
> > diff --git a/kernel/trace/bpf_trace.c b/kernel/trace/bpf_trace.c
> > index 2031c37..42963a1 100644
> > --- a/kernel/trace/bpf_trace.c
> > +++ b/kernel/trace/bpf_trace.c
> > @@ -3918,6 +3918,11 @@ int bpf_tracing_multi_attach(struct bpf_prog *pr=
og, const union bpf_attr *attr,
> >               }
> >       }
> >
> > +     for (int i =3D 0; i < cnt; i++) {
> > +             ids[i] =3D btf_own_func_id(prog->aux->attach_btf, ids[i])=
;
>
> I like the fix
>
> one nit: the btf_own_func_id name seems a bit misleading to me
> when the module does not have that function we keep the vmlinux id,
> so the result is not always module's own id. Would something like
> btf_remap_func_id fit better?

Yes, thanks, will rename.

>
> thanks,
> jirka
