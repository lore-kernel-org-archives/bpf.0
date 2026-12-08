Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796722708;
	b=TQTUdAYuQwL1DHbKHzi1lcwLl66H+bg8agZ3kUSyjzLJ1BHCjNjjCTLeMpnQ7ftzcswb
	 X07iU2hF6UAEWElqkBHN0wLXeS6EjkPya2sw9/eXZkLaFlUKyvXKbg+myMo105MxMZLbL
	 qtOoUR1VHRoqKs3HoHuFope9aZLrpnzrKJVhgiOVXISohzeQuYEQ+WA28glq0ahSsMt6T
	 vPL0Ad5TuO8ndm+pTZy+JFZmTzhRaoeTmx34qLV8lFUQgXW3c8/mpdd1xfBhGKczy24WL
	 p/9GwDWmI8kbQ09fqKpkouh1RHSCnXFILiALeVhPVOI07VeXQIxaqPiEPUAd7KItTOg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796722708;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=6YBTuDATNKC2Ox3wh7nmrGIip+RPC4TOq8k5OmyF4OU=;
	b=I7WJK/egncBHjVHMO9rBNQuF5vv7GrWTu3XgOWA7j9dX0uEgrbWZJ6hSU/rFnugWeizm
	 lMCrjp1he2U5ewa00UOMdN+riUQT/ZuSZEnXbd9TeJr+46DP3vVAjh8dbTUCq30VLZF5U
	 4OzGMeoTJ2eXkwtOlUAI7uNvy7cV2efZMm8DG7bDLEUNQ8VtYbbip/XW9wxorgN37LVMR
	 on1CZU+3wkXOa2i8NJ4o1Txut+7nBHHwueRJOGi2gmWuwso415U7MOam87Jfx2GQZ3mBu
	 E63NKsOCJhLDU16U7pNVcr6K+oKBF36sQKKDXPVpP3TZZgttjDznaRHdxYqhygLC/Uw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h1BswjAO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.177
Received: from mail-yw1-f177.google.com (mail-yw1-f177.google.com [209.85.128.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E4DE606A31D
	for <bpf@vger.kernel.org>; Tue,  8 Dec 2026 09:38:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E4DE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h1BswjAO
Received: by mail-yw1-f177.google.com with SMTP id 00721157ae682-8b10d24345dso35493647b3.3
        for <bpf@vger.kernel.org>; Tue, 08 Dec 2026 01:38:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796722707; cv=none;
        d=google.com; s=arc-20260327;
        b=ZwGhFYg76PFWbTYi2mKcUUAvZJ3d5RDHt9gyQQLV5921bkKDGZVinIfyOzOVmM/rLr
         kU1A1AqumGD1ozu68Nk++SmOu8VmDhkGvbbbO8NVsf1d5+HI+yefS0iTkfzfpPOi5iSP
         D2qhoIc9Tzd7GnhtPr23Qos2Sqy6yEMUvI0qvRUWcXcO+NBhcWkaZPGHQCTwk2CWrV3J
         ZLgTrhg/jskgjdmjChILEyh65eAb5OZlYm+mhR/+rJ/ksPumU4JY9iGn/XqaQs9vhT+P
         UBGacdNXw8fTW6jgfVH51NFuoYKhVv1vbJWp0KP6CkGtprNsg+6fHB/0zJwfXhmJa9F9
         Lz0Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=6YBTuDATNKC2Ox3wh7nmrGIip+RPC4TOq8k5OmyF4OU=;
        fh=uA360uvxR9S0K/Y4Lovo7aIaGlBwzVBnnb2BKWupr/4=;
        b=BtJV6ypoMR/X2DeRgTXAbHdi9Id69uEB23TRugb7TCWkdQS7a0L53DIvtg2CBWl91Z
         4/nUQ0HTy2MgymFWMYlPoHWk/xidbDmD2p2XuFl8pcY8JUioIfmFVJpdbafdMLWbJALd
         OEswU+WpcJni3M5zXeHfnqbVhxBDvXBo9ULw18sIXszP93aVveO9+OzcKx72tMUcq1HN
         o4/Dhg+ZXwUunlEwbqmuyJbk6xvLZCvJX0wIIDjPkx0x+mXALD7C3GmMJkn70/GwL1Yw
         VAbvpm2XKySL6AiL8osplQy7knZyCVKl1SGZwJGup0KLnakETdIwjUh6OaCXVKasnn72
         Xo0Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796722707; x=1797327507; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6YBTuDATNKC2Ox3wh7nmrGIip+RPC4TOq8k5OmyF4OU=;
        b=h1BswjAOYWhvZst22k4XPZKkukiDg00+hSSJbrFncvXcbBG3VFS8RlMs1D+Rh3yTV4
         VAFidut2JCfsrpk9Fn8cBgc6yDoSC/elGSwJDkTiR+RICqWpdaD/T+Top7UzF6v0DgRi
         UjQpJE5YxgYlgY/jZ36lS7M36yiDQiQqkjxcHgYdZrZnP7/25oefvcXB29Bx7WI8eOwj
         /IdSK3i8dKMgIBi6xIXmv4MHpnNRD46prKPCZeP+cJV9O/m42iKmhli5qXJj4hVRfNzW
         PODQ7pSfo5FyBjBk4XE1sZLdxWwkVW8XP1NoaXUt2sfmYkYpYIUvL8VbBeyEgC59CXfj
         hHBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796722707; x=1797327507;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6YBTuDATNKC2Ox3wh7nmrGIip+RPC4TOq8k5OmyF4OU=;
        b=J9rqftc3C7U8XSRYdncc40p9Gkkf8lQATI/R/hQGVsLRFKJzeo6IITWAs/In1ws4vm
         GFaW+vHfTH2IiLargpkJSgWZPTYU+QCevhHG5SPSj5Do+Vmu5Noo70RJFzNGwXMCr1tD
         2XPmsAVOngC8Uos6RPlEQx9TuzYm3A8BxU/a4mXEr2kp7QFvdmriWd+kz7KWLpnaCoUF
         MiVTlXYAT2/hfg8zY1kBtIWIuUHRWEY5/+BT0rL2VH2nIL19U6/U3utCfM+Ab6uZnJPM
         VdGVHfzcTzlP9ubaFNIkKd6THQz/kRRzySwUui/FDG14Zdc3x9PcIy1RB1Ll29mukyEe
         TotA==
X-Gm-Message-State: AB4q+uFVXzejktGlQSA6fGJe1Ry55jMtP6StVzZTNKHTBLMVLQjsfxCm
	pTWQ9asls/xRUSUt2mHrNCgru1p4djV9CkS7U6LzrJz0H3IgSTh+JpuWJ0JYn+btrjTE+CxTH+L
	KnYFCUbjrd0UDqG3Kxc4G7JB4sVivpdo=
X-Gm-Gg: AZFdTZcnFzCrPAtssgMY7LGT6aHvqfuhK42i8ylqeN/3BQ4K0K4iLE/YsgrR5Hvf7uw
	W32ws5fkiV6gH11WMUJVh6Wh1oz21wFjK4qENOMBXGm/kNnqFtCEQNnthgQ0LmeVWaXy2ITLrtv
	pdFd/BTYkdQ1iI7oVtxdMYt16dmfReFk8a/1wGSQsXI7fphqK5kGBwP6/ItRkgwOT8KrPrIddS4
	89+YWvJaVtHdPLCG0hRsKQVY00hno2w5iT8Rcf6aO/ixqnj3PIAYcGoZnt9DSfdEvNNfONXsohc
	yXRX63TeDzGRCHYnQUNFVDers9ajCk60Z/oUBQhq29XL1rLX9R/UVu4Z+co/Z9uxBM0blQERs4Z
	dDCgnMQQgtYEpk/Q9LSOWAetb8oFmkldtcW0t//Y=
X-Received: by 2002:a05:690c:4806:b0:8b4:ccfc:e3a0 with SMTP id
 00721157ae682-8b660d4c7fdmr56820447b3.33.1796722707160; Tue, 08 Dec 2026
 01:38:27 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208093209.291091-1-a.s.protopopov@gmail.com>
 <20261208093209.291091-5-a.s.protopopov@gmail.com> <sashiko-outbox-256089@kernel.org>
In-Reply-To: <sashiko-outbox-256089@kernel.org>
From: Anton Protopopov <a.s.protopopov@gmail.com>
Date: Tue, 8 Dec 2026 10:38:14 +0100
X-Gm-Features: Aa3M54rdtSwcfdJyA7GsLVPqmpTxQtRIwhQ9h1ytJr4hBmWclafJf0SM39RYmn0
Message-ID: <CAGn_itzmp3ieakkSOcCNJNvuD5aatQTzqv216W8nStFzvwz0EQ@mail.gmail.com>
Subject: Re: [PATCH v4 bpf-next 4/5] libbpf: Take only functions of a module
 for a module glob
To: sashiko-reviews@lists.linux.dev
Cc: bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 8, 2026 at 10:33=E2=80=AFAM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] libbpf: libbpf_kallsyms_parse() drops module name on 500-511
>   byte symbols
> --
>
> commit 536542a310edb70f730c69da8405a6ff9671b360
> Author: Anton Protopopov <a.s.protopopov@gmail.com>
>
> libbpf: Take only functions of a module for a module glob
>
> This commit filters vmlinux BTF functions matched by a module tracing
> multi glob against the module's symbols in /proc/kallsyms, updating
> libbpf_kallsyms_parse() to pass the module name to its callback.
>
> > diff --git a/tools/lib/bpf/libbpf.c b/tools/lib/bpf/libbpf.c
> > index 558469f621389..868de3577e1f7 100644
> > --- a/tools/lib/bpf/libbpf.c
> > +++ b/tools/lib/bpf/libbpf.c
> > @@ -9730,12 +9730,13 @@ static int bpf_object__sanitize_maps(struct bpf=
_object *obj)
> >       return 0;
> >  }
> >
> > +/* sym_mod is the name of the module of the symbol, NULL for vmlinux *=
/
> >  typedef int (*kallsyms_cb_t)(unsigned long long sym_addr, char sym_typ=
e,
> > -                          const char *sym_name, void *ctx);
> > +                          const char *sym_name, const char *sym_mod, v=
oid *ctx);
> >
> >  static int libbpf_kallsyms_parse(kallsyms_cb_t cb, void *ctx)
> >  {
> > -     char sym_type, sym_name[500];
> > +     char line[1024], sym_type, sym_name[500], sym_mod[64];
> >       unsigned long long sym_addr;
> >       int ret, err =3D 0;
> >       FILE *f;
> > @@ -9747,28 +9748,30 @@ static int libbpf_kallsyms_parse(kallsyms_cb_t =
cb, void *ctx)
> >               return err;
> >       }
> >
> > -     while (true) {
> > -             ret =3D fscanf(f, "%llx %c %499s%*[^\n]\n",
> > -                          &sym_addr, &sym_type, sym_name);
> > -             if (ret =3D=3D EOF && feof(f))
> > -                     break;
> > -             if (ret !=3D 3) {
> > +     while (fgets(line, sizeof(line), f)) {
> > +             ret =3D sscanf(line, "%llx %c %499s [%63[^]]]",
> > +                          &sym_addr, &sym_type, sym_name, sym_mod);
> > +             if (ret < 3) {
> >                       pr_warn("failed to read kallsyms entry: %d\n", re=
t);
> >                       err =3D -EINVAL;
> >                       break;
> >               }
> >
> > -             err =3D cb(sym_addr, sym_type, sym_name, ctx);
> > +             err =3D cb(sym_addr, sym_type, sym_name, ret =3D=3D 4 ? s=
ym_mod : NULL, ctx);
> >               if (err)
> >                       break;
> >       }
>
> [Severity: Low]
> Can sscanf() drop sym_mod for module symbols between 500 and 511 bytes
> long?

Yeah, but can you find one of such length?

> The kernel allows symbol names up to KSYM_NAME_LEN (512 bytes including
> NUL) in /proc/kallsyms.  For a 500 to 511 byte symbol, %499s stops
> mid-token, so '[' fails to match and sscanf() returns 3, passing NULL
> for sym_mod.
>
> module_syms_cb() then discards the entry, causing
> collect_btf_func_ids_by_glob() to skip that module function when its BTF
> FUNC was deduplicated into vmlinux BTF.  Sizing sym_name to 512 bytes
> and using %511s would cover the full KSYM_NAME_LEN range.
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208093209.29=
1091-1-a.s.protopopov@gmail.com?part=3D4
