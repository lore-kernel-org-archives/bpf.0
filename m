Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797425265;
	b=xGOeI7T++Y/7Cc9vHmFu6N28jLrHPsfjBr/FzQZ9sc9vIaioTM445XUHZ7NehwXFVANS
	 WjaK1YDjQAWf3Fu0XKpTUbWnFemZQbCXhltvM2vXZ7pEryKzxeIjDqpGrJmrJck45s1JB
	 R080elMdBwCTMxLmknu2DEEfORA93kaRw5VaxnBzHFFNdGcz23SfO8jNs+Ky4KttDFfWW
	 mQrXpV2daFCwWGhChKXhCbVeu7NMD2GMNcXQC69WSu2puNwrS7vCrBPKBR86poTtYGXmr
	 sEwKz85Eo/9lnQSnuNuDCz4AsNMlNg3KtZ+7hzPtddqwiOiNlQUIje6zFmgjeg+D2Mg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797425265;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=G5C6tJEvJfzJMhUcPOzr7BgKUjHwNYwaYa9hJGVlmnU=;
	b=gVeDYXfsKCj+XHksQ1Oe2t/QwM12oxuo0RZAekAARxbSNh3syDFn25EuyP61DSMUOjYq
	 KYrj/VNxghvZLuTmPXgkt3QLaXJxsLEwuYFOYruRO4tVfYM2DywQ4neXAoMqtggTqiurP
	 mWygAHtry5SIp47Kd14vdXeY3t+leZlXLxYtKHb3W0gyypDgUpNdlssji0B9Uu27kjDHr
	 sMoNOIoMbRvpUPyIMlhhtwvBYxuUbeFteqbSlHZetamfuNVY4TItvUHQUfwASr6b46co9
	 DmTzXlSETwtyWuKkHchx2DUjZlv5WVFie8XJW2hKe0mvd+pCUilNPmHvVrmphjXDdzQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cWOtXYCt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.50
Received: from mail-yx1-f50.google.com (mail-yx1-f50.google.com [74.125.224.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D731C606A31D
	for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 12:47:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D731C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cWOtXYCt
Received: by mail-yx1-f50.google.com with SMTP id 956f58d0204a3-67990a45e02so1966931d50.3
        for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 04:47:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797425264; cv=none;
        d=google.com; s=arc-20260327;
        b=XeGIfOOlkVYRIU0N/QtET7p1Ujh9bgJxqygeJYQisE6aEtjeo5Q9vOPrCDcNkPOpPW
         /vPPPvOyBoU1FufVW79faftAHhcLcTAUivxWDSwm3YALk/Y8mRMOsJPptuFP7ZS6KEsU
         XCFSrdN0mYy4T2x4Q5PC9aSybkEQj2Uei3j9hnsR/PA5g9BFr7/UiXLYZcNov4TXWcRU
         Q0TfjDYrKps7NzMyhBtHwRPRLxZDjD8jHonl3K4BOtC3k6tSVXMIp3XanV9HTfhc5jdn
         gAgvXWkzYYbZ5bPumsAc06OdmHhJGpO3Zs5jXTk/W9Cxb6sC7LJj20eh26DRf50kTkY+
         s85Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=G5C6tJEvJfzJMhUcPOzr7BgKUjHwNYwaYa9hJGVlmnU=;
        fh=dhmSKs7KO2d8iUhYPYvvxJROwfpVRudkmSho+CZoeXU=;
        b=jFGELuAvtQUsGewNzLsm+imMI1DhU6YkMRsbxmog0PJd37z87WIdZnvs5l/M05+jdO
         GdERWVkI5s7KYrgP/bqljVJuC1IQEUjGS29Oi921hiZsM2l/qoT5nw2LmH6CYBalB2EO
         wy82ieOGkvgFe0+AMVZhRvak0mVH90ahcRDTns6eu6fURM1ZhjD14SIUywrjoNWQMl34
         6cfrwCYw9NpSrBLeMKbMH6YWSUeqkCLMK/XNFKc1R7jr6iDUZbRgRtI4FAB83QcW34nR
         rEtF5u2U6dQLD6W5Z9AV7hBYb/Ck/IE6T7puIYgX6mJ6Pwh+mI5GlzK6F+hbUbm8dvcs
         aJAA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797425264; x=1798030064; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=G5C6tJEvJfzJMhUcPOzr7BgKUjHwNYwaYa9hJGVlmnU=;
        b=cWOtXYCtlKofL0hFpml6JON1N5kCpbU8A+xzDuIpQKbkHI1ODr0ukGUlBP7hw4LujW
         XOGcUbe42l7PVFGe+4NxldUhydOI8PYahbOmFYJ2Ho59Bl1PwbACmaAGWtLDYQrmfqYk
         BMPqgZ0qu4vD7DPCzt/UJxgf5l/8EyGZKGm2dbCOUz79dVcFek6J81HAOmncNmvO7vyM
         cO9UbjtgadACux+y0RkMRSLBrnIrw15LcTk+HtS7rJFoijEPTJ6IynaDTE0FZK/nBZEI
         6obHo1IaY3xzofLpgUl0XO1/8T0lddvUNyH0eq1fDExM3uymSgCs6uDUBFL9bTIHjahh
         6hWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797425264; x=1798030064;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=G5C6tJEvJfzJMhUcPOzr7BgKUjHwNYwaYa9hJGVlmnU=;
        b=SPJ1fxQ4uoz/BU33pFBDwfVjP7t9DwF5jSWHEW7nAIOPEoDs/s2UmzK/AHyMzjp7kN
         1VZOFsq3ayOmD7jJtfAbNPTuoAzJQTPGnUsLtbvzwccd0ND88eGC7lfNDLiwLWSOnMl6
         FgxxnvkF79CnKQ4WOfoFhykjAWT7UrPzdDW95lFH1hWvN20gCelgdqa54nGc9cwjJVBW
         S2Vy4oALKiT7qIB1iGvPyc/WZ0tY4SqjeYe0g58TyIDAq4JmTOGmx3RttHfum+BG7lJM
         hLrbPjTr+ZKZCJ9jo9/0P4b6FATzgaz6dEwt52XZUFCeiM+3Hw+JHnCXV8Qq1OW/Y7RL
         kTtg==
X-Gm-Message-State: AB4q+uFMaJ/rE5mZpJy2SBi93rzZUqwUjJoFyTTeRbr1NH4A8gJE7Erc
	TG9x+25S4/1dMTS4OeDstV1PY4FQmBd/zxcHYmtTN/Tw3Sz5kvaRF1EAVPdfuWtSHoNClzTg1Ym
	dGI2vDPGYRlpi9M/8439WfBeG/4ttt/s=
X-Gm-Gg: AZFdTZc0vue0X0in/5qNgdTdVFEmRkhCvZiy3tPCDlg7UVKDWY8Js50tAbRxLOLgd0B
	tkb1gcbU4BUg4khIwxIbts//R6csDpxyBmp8H8Jp6ZzVzKSM+/GAClOVLafVfn+DeRr/hzOQ1AS
	IUeA0HZHTLQVr/k6LbSuNA9g07cu7C3yylqWRstZV91KzlK2gKGDDbh25tAVtKy/QgL6AfLM6p8
	p4dp2vBBiaEVWnKuXmiEN+rmE/Rpta8HW17IvB2HAFP/eNxXihexLCFJ3dOtHAtT+8AFz06qzMY
	V31udKKH+f1iLhZxXh79tuT1fJ+rCCRTO8eU0X47xalkf//Kvza0vb+6cVm8f7dOkx5SDJpswSw
	Fq6MLu/tSfRqhoUw/LJBdkC8z0I2XLFjG+uGHV9+vH1yc2DHtgplasZaQeZc=
X-Received: by 2002:a05:690e:804:10b0:67d:ba05:de0a with SMTP id
 956f58d0204a3-680a4588448mr742639d50.109.1797425263769; Wed, 16 Dec 2026
 04:47:43 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216120606.15089-1-a.s.protopopov@gmail.com> <eb7f45b30555d93b4922ee2233eb3a8bb2946216e2cab610c4f3effe5594051b@mail.kernel.org>
In-Reply-To: <eb7f45b30555d93b4922ee2233eb3a8bb2946216e2cab610c4f3effe5594051b@mail.kernel.org>
From: Anton Protopopov <a.s.protopopov@gmail.com>
Date: Wed, 16 Dec 2026 13:47:32 +0100
X-Gm-Features: Aa3M54rIOtLKvFvgwcKmuSGI9Y9i8-Gsk2HV8DUAo1SG0uyxK0ljpWgy1GVEKhA
Message-ID: <CAGn_itx3YVT34f8=YHNg2FmSKW1SjDoYvwVweT5M-kWW2SpfYQ@mail.gmail.com>
Subject: Re: [PATCH bpf-next 1/2] libbpf: Do not merge FUNCs of split BTF into
 base BTF
To: bot+bpf-ci@kernel.org
Cc: bpf@vger.kernel.org, ast@kernel.org, daniel@iogearbox.net, 
	andrii@kernel.org, eddyz87@gmail.com, memxor@gmail.com, martin.lau@linux.dev, 
	song@kernel.org, yonghong.song@linux.dev, jolsa@kernel.org, 
	emil@etsalapatis.com, ihor.solodrai@linux.dev, john.fastabend@gmail.com, 
	alan.maguire@oracle.com, martin.lau@kernel.org, mason@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 1:36=E2=80=AFPM <bot+bpf-ci@kernel.org> wrote:
>
> > libbpf: Do not merge FUNCs of split BTF into base BTF
>
> TL;DR:
> - Possible incomplete fix: libbpf attach lookup may still pass the vmlinu=
x
>   FUNC id, so fmod_ret on module functions may still fail as "not modifia=
ble"
> - Fix may also depend on pahole rebuilt against this libbpf
>
> > diff --git a/tools/lib/bpf/btf.c b/tools/lib/bpf/btf.c
> > --- a/tools/lib/bpf/btf.c
> > +++ b/tools/lib/bpf/btf.c
>
> [ ... ]
>
> > @@ -4939,12 +4942,17 @@ static int btf_dedup_prep(struct btf_dedup *d)
> >               case BTF_KIND_LOCSEC:
> >                       /* VAR DATASEC and LOCSEC are never hash/deduplic=
ated */
> >                       continue;
> > +             case BTF_KIND_FUNC:
> > +                     /* A FUNC of split BTF can't resolve to one which=
 isn't hashed */
> > +                     if (!d->merge_base_funcs)
> > +                             continue;
> > +                     h =3D btf_hash_common(t);
> > +                     break;
>
> The commit message says a module FUNC that duplicates a vmlinux FUNC is
> never modifiable, and that keeping the FUNC in split BTF fixes this.  Doe=
s
> the attach path still pass the vmlinux FUNC id?
>
> In libbpf, find_kernel_btf_id() loads the module BTF as split over vmlinu=
x
> and calls find_attach_btf_id(mod->btf, ...), which reaches
> btf__find_by_name_kind():
>
>     __s32 btf__find_by_name_kind(const struct btf *btf, const char *type_=
name, __u32 kind)
>     {
>             return btf_find_by_name_kind(btf, 1, type_name, kind);
>     }
>
> With start_id 1 below btf->start_id, btf_find_by_name_kind() searches
> base_btf first, so it returns the vmlinux FUNC id.  libbpf then passes
> attach_btf_obj_fd =3D module fd together with that base id.
>
> On the kernel side, bpf_check_attach_target() calls btf_find_func_tag_val=
ue(btf,
> btf_id, "bpf_fmodret_retval:") for BPF_MODIFY_RETURN, which only matches =
tags
> whose type is the id it was given:
>
>     if (t->type =3D=3D func_id && btf_type_is_decl_tag(t))
>             return name + len;
>
> fmodret_tag() in resolve_btfids tags only the split FUNCs.  With this pat=
ch
> the split FUNC is no longer remapped to the base id, so the tag points at=
 the
> split id while libbpf passes the base id.  Wouldn't btf_find_func_tag_val=
ue()
> return NULL and SEC("fmod_ret/<mod>:<func>") still fail with "<func>() is=
 not
> modifiable"?
>
> Neither this commit nor the following selftest commit changes the libbpf
> attach lookup or exercises the attach path.  Is a change such as preferri=
ng
> btf__find_by_name_kind_own() for module BTF needed as well?
>
> There is also a build-side question.  In scripts/gen-btf.sh, gen_btf_data=
()
> runs pahole -J --btf_base before resolve_btfids, and pahole dedups the sp=
lit
> BTF with the libbpf it was built against.  If that libbpf lacks this chan=
ge,
> the module FUNC is already merged into the vmlinux one before fmodret_tag=
()
> runs.  Does the fix depend on a pahole rebuilt against this libbpf, and i=
f so,
> should the commit message say so?

Right, the attach side is fixed by a separate series (v4 of "bpf: Use
the prototype of a module function for a vmlinux ID"): libbpf looks up
the FUNC of the module first, and the kernel maps a vmlinux FUNC ID to
the module's own FUNC of that name. And yes, it takes effect once
pahole is built with this libbpf.

The v4 was marked as "changes requested" without any comments, I will
resend it shortly.

>
> ---
> AI reviewed your patch. Please fix the bug or email reply why it's not a =
bug.
> See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/READM=
E.md
>
> CI run summary: https://github.com/kernel-patches/bpf/actions/runs/497929=
02469
