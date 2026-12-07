Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796685608;
	b=r21QIZv+SDv5vXkNVti93s8fBb5/NukvzhOwGrqgvyIhegUsCctLPlE9Zy6SaycBPYPB
	 98qcYA06m5QqsNAWSBNXQsNfck2oRWOgDritqsYL7ZddSLFFuhqB4YuXVx8EEX9WtWkjJ
	 yg4wZN2Cm8Kx5B3p+gkecsZwPUNNq/qED8vyJh4t7dZfzFlPzt330esQ2gFIC1XGvqrof
	 Ev3tiq+ZBuc+KNdHm7Ym0hXDOQmlETF8M9qSoOE2XWtFQ6h2bK5Kjniqw3VRBRnOkSAor
	 4tj9+qRQQz90tFV2D9Dn4c+nAlN9SI1K1SiAKzur9foFwlfeuE+Gd2UgfStn88FUfpg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796685608;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=/N7OoCzbn2L0+tBt/6bAr93RD+9V8jq44ggRQ3IcBD0=;
	b=b76yAwFxh6qb0u97eZ30s1zcPmLPoOvFMJ5R6OSKKTqdmjdsF6JIjR/4cgqx5RjZQ+BC
	 GlYfmjuOr4n4TeYoj3ypkaweEKEJ8hvmkz3UYCEG0iS8E4eNMjBL3HDKHfiJnaJTRyTOg
	 fpO0wAjMZVr5ACobm/MWzvIHT41A4YQrJafe+HjHXR/zeIKElLUGgZX10264W3Rwoc+ac
	 uGMCjdRQlPcbN9Mu7x1f7LMvLEkPIzwYPgeStOMgN8E3DApid2lNAye2l+fn15Lr06AfI
	 HIzm4T7F4CCZkl9CIUJuxnWke495n8z5WvhEyhb16jrxnmy0reG76eECJuoPdoJEOrw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XL+Dod+C;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EE59606A330
	for <bpf@vger.kernel.org>; Mon,  7 Dec 2026 23:20:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2EE59606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XL+Dod+C
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bb64c99d2fso34775465e9.3
        for <bpf@vger.kernel.org>; Mon, 07 Dec 2026 15:20:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796685606; cv=none;
        d=google.com; s=arc-20260327;
        b=OAW5TCqYvc5g5cnAfRcMwOtnSAPWYKLE6Pou8S5826MhEW8xidMXxRXRXIbNbH1T9r
         hxMd2VnMkSGSWNDotdbSW0RE+PNcr7SPtRLdhDH6i3TVXeJfTHYdEaBME+HqMf8maTSW
         gVPxeTjNxN/SgLOj3eyrzVeXYfaTyR9JOtBVtAL1Ssi3e7TlOSUaeDfaPV2a3DDc2sNN
         yxIazJWWgsEeX34GeYbDPTK4/mdbT1CAz/Am1BTcOfooALfvVBJy32gNIA07w/N4cUov
         FzTZJbxDYgaqE4Jj88p3KdghtpNxJbLD5B2QDAIY3MlG9OjGsihU1l1qJcJdu68AE1eZ
         mDpw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=/N7OoCzbn2L0+tBt/6bAr93RD+9V8jq44ggRQ3IcBD0=;
        fh=3yO4f53Win+9QJd9oR+ZsGBTMY8gb03xCpkImDIZIpI=;
        b=owUB9rLdaQy+iCYqA4ru2XPOLhGwsNMsWTfZiVOh7tijki5AyPObXKqPvxxnddWAPb
         5iPuuN6xn9URZWCkrm6ffz5NgfpdLvHps/5o7QleQMUp+CLTwQx3kZ8R9gT6ek4K2Qnu
         UwKI/rDn0WXdknok6OVLv1WDssImrmDV5tVoX8vjUX2WB7QG+6mvFaxVptzGLBQwxA1D
         kalzPSJaF1c9ZCqN1+UeuPJyw++f5Y+sO1V2ODVwhuPCT7MxFjBeX8FUThDn3Kv4hNrQ
         98/rDeJjAyrlNJQVuiR4AjUjCf7WIOA9m1y+zb1TALfIsOpnXE0015EyHpXoLp4geswt
         7qiQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796685606; x=1797290406; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/N7OoCzbn2L0+tBt/6bAr93RD+9V8jq44ggRQ3IcBD0=;
        b=XL+Dod+CcH5A5nx8pUq53NneVfMLkoVCxGWIHWhHdyjoeJlCC2gNbRqNusAAzzaIF1
         DfYIZRH7wxbK2NX94DelSTy1LJqY8nXlIpFnGBxuQvxYUQDevGkfqPpTJDYU4XE6dORg
         kVeenI/Vmh5L9JEEWQFYmZYCQ31KNQUFb4/KfclhzHIeHe379h/kFuyhOJ1+qpmXIPmq
         Sg0NNgtXRIRZb1SiW6bCkO/j6jR9T9dYOL/xtuCAmBnJvKL3aS6PSl/BQlBBWuPD5V+g
         Zt5l9CA4b+3ZAoZG8wMJjgeca08qcNBNiDBLg0jkAk2Dmsxpu4gxFKOgOjLXKjjhjsVk
         85+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796685606; x=1797290406;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/N7OoCzbn2L0+tBt/6bAr93RD+9V8jq44ggRQ3IcBD0=;
        b=l8G03nI6n7j3YRVbncOYtrsgS1YkyBdR3G30z3y4ldD7HVbuxr0ApeyzSBwcKwSH8D
         F4QR1nBIJHVXWPAEHQkAMY7nDHaLWt/Xxs+oJkr11lRdg4foe/PP2bvjrY3MfcaNmDer
         daeNVlM4l4Kb9nPdE1BPAS76gSb3qwBacaHgOhCsz3Jc1mfrWZj0cLlIAuUlct+EWvfs
         BfIsTHzdQ+AxnkwKmxk3HS0UZPixdy2GIFcz1PxOEJVX6LAGBsOhj2c3GDIrJWBlsUrA
         EE5JJHkXZNy+4ZsgWPjSiotjLAcAS+K6KLVR2vJ73F5sJC056Bgqef6NlNNg2a5OkWi2
         k6Kg==
X-Gm-Message-State: APuU4Z+kFdoBLwfLQrN8EGja/zegpPtKOf9J0byRhPSVO52Lvhq8qHqi
	LaancunCJwyQuZ1lGpErelHMu+SzBxLHpz7qaSZDKqEbHEZQ1yQeCGilmoZ+cYr+WZRo9miz522
	bJKIqL3U8EHhl1iEvMfvBXYFBBPHBZ70=
X-Gm-Gg: AZFdTZfdyL+xkqRiSHHxCQ0B+g8QXg1mspWUil/unlV51AkGfzBd6okrUGxEH3Tvg+G
	k6tjECh3bjpVltvXWF/IFg1V6wNNkSD2Er6Pt60SdRb6ifMfL4GPRhyuIfAnc3+9DfL5kQ4UBDX
	+xyEW3q5zotE36V/x9RENurXukM7ezNEX3zydJEXp4O14WajwwPQQA1mbCZLXp0daeF6wkKiR/f
	UUmMettb72Bswkrw2LHGarqIk3XqFbu82yvodLe180E5XprxGe24OYtgi4e5///0oPNJLk+riJq
	rkzo7NdHM1Xb5RxBwOp3O1SKWVULyBegrhiUct02mZMQV7vCOTPJFtgdpjDeKvr70xsFJX/xLmD
	WqIL0D91PJUXGQIfJCeSKPc84A7GoycU+w60KMRdfHnvG68QmtiVXTxfxQrIYH9F/CU2FckUhc/
	f5cNzdv9wKmyeqixpu7gecwjBs2yNGLFEdLJZqzPa/NDmmKHto9dLn1xY=
X-Received: by 2002:a05:600c:8b4b:b0:4b8:4af2:88b3 with SMTP id
 5b1f17b1804b1-4bbeb8bf232mr251781905e9.22.1796685606477; Mon, 07 Dec 2026
 15:20:06 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207162225.83915-1-a.s.protopopov@gmail.com> <20261207162225.83915-4-a.s.protopopov@gmail.com>
In-Reply-To: <20261207162225.83915-4-a.s.protopopov@gmail.com>
From: Andrii Nakryiko <andrii.nakryiko@gmail.com>
Date: Mon, 7 Dec 2026 15:19:53 -0800
X-Gm-Features: Aa3M54rXot9wqOqAys27PymXlfKOMz8V2KTfAZ_RVU-4kAkwJwghZFtGHRpc3Ro
Message-ID: <CAEf4BzakU8U_GnC1JGxx2qNoDsN0Pq4Zi4RFhxn+e9cCVBeLqw@mail.gmail.com>
Subject: Re: [PATCH v3 bpf-next 3/5] libbpf: Look up the functions of a module first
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

On Mon, Dec 7, 2026 at 8:10=E2=80=AFAM Anton Protopopov
<a.s.protopopov@gmail.com> wrote:
>
> For "mod:func" libbpf looks func up in the BTF of the module, and
> that lookup searches the types of vmlinux first. If vmlinux has a
> function of that name too, libbpf takes its ID, and the program
> attaches to the module function with the vmlinux prototype. The
> kernel now takes the function of the module for such an ID, but older
> kernels don't. A glob of a tracing multi program for a module walks
> the types of vmlinux too, and takes both IDs for such a name. The
> kernel now refuses them, as they are one target.
>
> Look up the function of the module first, and take the one of
> vmlinux only if the module has no function of that name. The dedup
> of BTF merges a module function of the same prototype into the
> vmlinux one, which is then the type of the module function.
>
> Fixes: 8f8a024272f3 ("libbpf: support "module: Function" syntax for traci=
ng programs")
> Fixes: f2aa370dfe57 ("libbpf: Add support to create tracing multi link")
> Acked-by: Jiri Olsa <jolsa@kernel.org>
> Signed-off-by: Anton Protopopov <a.s.protopopov@gmail.com>
> ---
>  tools/lib/bpf/libbpf.c | 75 ++++++++++++++++++++++++++++--------------
>  1 file changed, 51 insertions(+), 24 deletions(-)
>
> diff --git a/tools/lib/bpf/libbpf.c b/tools/lib/bpf/libbpf.c
> index 4fc5cbdd5a5b..0384057b54dc 100644
> --- a/tools/lib/bpf/libbpf.c
> +++ b/tools/lib/bpf/libbpf.c
> @@ -11899,7 +11899,14 @@ static int find_btf_by_prefix_kind(const struct =
btf *btf, const char *prefix,
>          */
>         if (ret < 0 || ret >=3D sizeof(btf_type_name))
>                 return -ENAMETOOLONG;
> -       return btf__find_by_name_kind(btf, btf_type_name, kind);
> +       /*
> +        * A function of a module first, then the one of vmlinux, which t=
he

find_btf_by_prefix_kind is generic function that works not just for
FUNC, and yet the comment and change of behavior pretends it happens
only for FUNCs. Which one is it? Do you intend to also change behavior
for BTF_KIND_TYPEDEF, for instance?

> +        * dedup of BTF merges a module function of the same prototype in=
to
> +        */
> +       ret =3D btf__find_by_name_kind_own(btf, btf_type_name, kind);
> +       if (ret > 0 || !btf__base_btf(btf))
> +               return ret;
> +       return btf__find_by_name_kind(btf__base_btf(btf), btf_type_name, =
kind);
>  }
>
>  static inline int find_attach_btf_id(struct btf *btf, const char *name,
> @@ -13917,40 +13924,60 @@ bool btf_type_is_traceable_func(const struct bt=
f *btf, const struct btf_type *t)
>         return true;
>  }
>
> +static int add_func_id_by_glob(const struct btf *btf, __u32 type_id, con=
st char *pattern,
> +                              bool skip_own, __u32 **ids, size_t *cap, s=
ize_t *cnt)
> +{
> +       const struct btf_type *t =3D btf__type_by_id(btf, type_id);
> +       const char *name;
> +
> +       if (btf_kind(t) !=3D BTF_KIND_FUNC)
> +               return 0;

I'd move this condition outside to not even call add_Func_id_by_glob()
for non-FUNC types, but maybe we don't even need this functions, see
below

> +       name =3D btf__name_by_offset(btf, t->name_off);
> +       if (!name || !glob_match(name, pattern))
> +               return 0;
> +       if (!btf_type_is_traceable_func(btf, t))
> +               return 0;
> +       if (skip_own && btf__find_by_name_kind_own(btf, name, BTF_KIND_FU=
NC) > 0)
> +               return 0;
> +
> +       if (libbpf_ensure_mem((void **) ids, cap, sizeof(**ids), *cnt + 1=
))
> +               return -ENOMEM;
> +       (*ids)[(*cnt)++] =3D type_id;
> +       return 0;
> +}
> +
>  static int
>  collect_btf_func_ids_by_glob(const struct btf *btf, const char *pattern,=
 __u32 **ids)
>  {
> -       __u32 type_id, nr_types =3D btf__type_cnt(btf);
> +       const struct btf *base_btf =3D btf__base_btf(btf);
> +       __u32 type_id, start_id, nr_types =3D btf__type_cnt(btf);
>         size_t cap =3D 0, cnt =3D 0;
> +       int err;
>
>         if (!pattern)
>                 return -EINVAL;
>
> -       for (type_id =3D 1; type_id < nr_types; type_id++) {
> -               const struct btf_type *t =3D btf__type_by_id(btf, type_id=
);
> -               const char *name;
> -               int err;
> -
> -               if (btf_kind(t) !=3D BTF_KIND_FUNC)
> -                       continue;
> -               name =3D btf__name_by_offset(btf, t->name_off);
> -               if (!name)
> -                       continue;
> -
> -               if (!glob_match(name, pattern))
> -                       continue;
> -               if (!btf_type_is_traceable_func(btf, t))
> -                       continue;
> -
> -               err =3D libbpf_ensure_mem((void **) ids, &cap, sizeof(**i=
ds), cnt + 1);
> -               if (err) {
> -                       free(*ids);
> -                       return -ENOMEM;
> -               }
> -               (*ids)[cnt++] =3D type_id;
> +       /*
> +        * The functions of a module first, then the ones of vmlinux, whi=
ch the
> +        * dedup of BTF merges module functions of the same prototype int=
o
> +        */
> +       start_id =3D base_btf ? btf__type_cnt(base_btf) : 1;
> +       for (type_id =3D start_id; type_id < nr_types; type_id++) {
> +               err =3D add_func_id_by_glob(btf, type_id, pattern, false,=
 ids, &cap, &cnt);
> +               if (err)
> +                       goto err_out;
> +       }
> +       for (type_id =3D 1; type_id < start_id; type_id++) {
> +               err =3D add_func_id_by_glob(btf, type_id, pattern, true, =
ids, &cap, &cnt);
> +               if (err)
> +                       goto err_out;
>         }

we run both loops anyways, right? does the order of those loop matter?
if not, and we only care about that false/true distinction, why not
keep original loop and just determine false/true based on comparing
type_id with start_id?

pw-bot: cr


>
>         return cnt;
> +
> +err_out:
> +       free(*ids);
> +       return err;
>  }
>
>  static int collect_func_ids_by_glob(const struct bpf_program *prog, cons=
t char *pattern, __u32 **ids)
> --
> 2.43.0
>
>
