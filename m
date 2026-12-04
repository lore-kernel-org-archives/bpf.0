Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796424875;
	b=WZeiXmL6d3JAmjPY6idpdv8mSePjbbteWFHljrWTlfsFiSHpa5wQ/Mw3iMM6NKEfOVQq
	 xLNafEVZAp2++PChHU+OLmfLb9oOc/1tXSvfz3cimJJ/t4XeT8CDFGqIoAHETMCgdWUp6
	 2KAIlr6RRXJkqcFUT2zu1J/grVpwFY4uNag3MCoJCZRRhIySW5tENajRQpgdM2RtUAZDE
	 3tW6CLs6eou2btPJR6FOjlVNeXMeVFg9vWxYFGseoxf88E6kBbqCDQoYa2uSXlJZ/4UJg
	 wE4xVjjI+j+8PoXcYD0r43eGHGg2tQ7Hd+/d7nwea6Mh8fNfyld8Wh8fkmzt1KUaohg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796424875;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=9hajRK8nMyJcLkvI2e4A/bQrI6/qvlb/S5qd6HhJ1VI=;
	b=rl9BUJHc/7yVn8BcsTwslDI7FiHe8Xq56oIJB/RRG9nsNvQRIoykf3eUxYoLVJFmdMRy
	 wInFqbQ1GKaObN0WTiJFjuv27X59Gi9UUqkPTM3jTeXX43w0aU4pK4VCwW/dh7QfXCtI4
	 fEczHizbGvLqG1OHWfte+njFCzrno3P/da7ZiigbfwGsd+7LvsmP6ZAZerGyPsOnXGOdv
	 z/aOW41lh4DKd7sKSqLcotJ4dze1MUUbALTD9oyAsMyoohgx2SAKh7IYI+6i1Ju0OXWV6
	 OB4gdPm9rBwHt0P+3abEB1sZ6eUtlKkwFAfezooF6NR27PB6WECldI88N0R910yRvng==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iE17r6Tb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67B68606A32F
	for <bpf@vger.kernel.org>; Fri,  4 Dec 2026 22:54:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67B68606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iE17r6Tb
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bb6ba3b244so11825135e9.3
        for <bpf@vger.kernel.org>; Fri, 04 Dec 2026 14:54:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796424874; cv=none;
        d=google.com; s=arc-20260327;
        b=K2s/csgwbCwrHJbpKKB1de8+UMMIPt19ZWThKfuGdIupvHeLCj90ollFrPgmNTdf3j
         M63lvSKGq6Q30UC5zMItCo7/0VoVvjfG7VlIumqpEPWGQ8jZFoSeuJ5YpBqBkepCFqul
         rweDHxS9HrXBOMUXfmmX4wCbD+9E9iWQixZ+Xl67fEaid1l+cdPX+cFQOzUAPmTjw9Gx
         U9rNVA7E5RVnZolSSbVMw0pTlnUcGUSzKpNmvbdj85Hds0ufePAWjGQtYejVRtyd0axr
         1lO73MOVm6A10Xu8TAnp9GxK19dsVsoh1XkIIEbwa2v/kesrYj5fOJuz7VBi8/bPZZvc
         ZQdA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=9hajRK8nMyJcLkvI2e4A/bQrI6/qvlb/S5qd6HhJ1VI=;
        fh=B+4RzZXQRHAWUpvgkujt59OMC2PyHR3QMaYioksO8t0=;
        b=UaJd5cR1+s11VsrmhPWhESm9JLeD51Q5dP6EMH99HBWwkf8pncVS3z+tPmRDztNieL
         4AtacMgKp7xNUu4uxH5NcV57rQdLuTxtH57KP8RgwiQlCQMyoFIG1ZPGDq6W27zVZXlW
         TB7XY+P4k3BUoyiNqBA1gGLJaAwIqxqrtKpD3VMMOMO3iNT0p9pfDG66TXlApIDU4hrA
         b1S4x24HdoYQOkR9kwXIQwK80EGFYWQUtoxK8E1HX8M1a98VrlzO9ra0qdr81AAzbKx+
         J9exvqakp2QFvCd/A5XFkET5bbDxAS+O3muqWGsgSdRmcChx37PxjniQdIoIAEomZ3ZO
         bvHw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796424874; x=1797029674; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9hajRK8nMyJcLkvI2e4A/bQrI6/qvlb/S5qd6HhJ1VI=;
        b=iE17r6Tb9iyQVRfsDbR+pi1py/do3BttQ/5vJQnysRAOLo2JXGcppY7XFx7pVfXb8R
         xwgSwjtHcu5kxWqzPVinNcw0MbIro3TY6ovTO7rR4gArRBoBOHhIqF704TL2H8IDiNnO
         oDBSAecj/lLo2XYlRleFQBJxWbr/ErKMfnZywmort87nq9Un3L5HjecYKt7wyYpooMCk
         ZG8I4IBTKBjUuJuSjRp0fiAai3A9Nefa7lubAv8FJxCmPSVLSdlXqX4uZf1HJ9NU1euF
         3cIKBBONNbCRLTKbGQBKXz3KmcexmsPzFRUd269NaCtBg3Me8fUmDFehVHG0p5BwPnhS
         bthg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796424874; x=1797029674;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9hajRK8nMyJcLkvI2e4A/bQrI6/qvlb/S5qd6HhJ1VI=;
        b=fP2dDb0f9HEQ47qRu3b/t+0Nv9ZmmXD3O2f/Nt4UOgRGMAmx5NAAWnf4Suw1Uolid/
         DEM4y4GYgpNMgAf3/B/9b8B6kQ34RzJSiFMzO7wtIv4GnYwU0RlbCkrUjS3MmjR+9kr3
         u+HrMKtk6pnvi2a0RixiJmMjrP/XOcIRGDDmZAN47Z7pfXceCRYGHLPSpdEtSs4Qo8aK
         niOydmi8qmQTb9btuBnlqeeDLJamJZI1oalLRbKqM1ObCeFNPTBEpbRIHZe9SFTQ06D7
         mdmxtFVg9no3UQS7MyzdFVxzCZFZpf+ZOfsz61ux3+Md4A6Wm10i53NmMdk2jc1tofVs
         0Y6w==
X-Gm-Message-State: APuU4Z+qnzEaXmR2qEgA+iQhoAvuKnNoRlnW+rA6Mif3ImpymrGcB0Ss
	aOfB/+RW3aFW5bLec2axL9Jx7xO2e6rGNQcxNj+1iAJ8F1tpylgKQNkhRawfydNykTuS405j5ay
	aZjCVq/khkFyAnArYaRAqfyDnzd0gwIE=
X-Gm-Gg: AZFdTZdguIgGNvtEbt7Yl57kn9HZFCRvU0FdBh/WgqJtBe56OCN/oyNOm+bMRHO4VVe
	JCr+KvuI7J5h80HB7ryfmCXIZp91I6LK9WAxESNBvVPXV50+Dh2gd2f3YuvxHuIRH33KmXB3azu
	O2xorleFfHmssJ32rlR4Md7pNSC8z+VysWJFMnet5JA2MGE/AaMuM2Awzd6l7cqLguntS1DXOkA
	c/AWneDJ8M3aGrVNKwvjj+hRfi4pmQO6dVGKoOCq4mcsoxySvPFN5SaMYqZ7Ramb8HaWDnL4Uts
	Kdk/TxIsSkTYBJYSMsxpHcIKGRKFWKuHtStqQrrIcyt9pe8eDt39PXzWrVJdyVvuPLprRwqnJOC
	9xxUbIzVdGxK2KOc9TWKr5jZksf3toYL7v6z93qLm2lGSJwSo/i1nnDP5ezpa6zoTD0WZcn+8W1
	YRvvrU+JLYJvxracVacFb28dYov3CAN57kINVn7URlmWwHRXKkAdpkCsc=
X-Received: by 2002:a05:600c:8b13:b0:4bb:68b9:f615 with SMTP id
 5b1f17b1804b1-4bbeb8c9438mr67558195e9.17.1796424873590; Fri, 04 Dec 2026
 14:54:33 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204065906.1256-1-denghaowen59@gmail.com> <20261204065906.1256-2-denghaowen59@gmail.com>
In-Reply-To: <20261204065906.1256-2-denghaowen59@gmail.com>
From: Andrii Nakryiko <andrii.nakryiko@gmail.com>
Date: Fri, 4 Dec 2026 15:54:21 -0700
X-Gm-Features: Aa3M54oWOCGG39BsW2oHalmQtUyHMjcjIjxV6Km4ua9v5tXWi4ccIAc_43VWO0E
Message-ID: <CAEf4BzaYgGrBnLxRGnjeCK-gEUb7X1Tg8NpHpB4=9P+SrUSUrw@mail.gmail.com>
Subject: Re: [PATCH bpf-next v2 1/2] libbpf: Fix integer matching in CO-RE relocations
To: Haowen Deng <denghaowen59@gmail.com>
Cc: bpf@vger.kernel.org, linux-kselftest@vger.kernel.org, ast@kernel.org, 
	daniel@iogearbox.net, andrii@kernel.org, eddyz87@gmail.com, memxor@gmail.com, 
	martin.lau@linux.dev, song@kernel.org, yonghong.song@linux.dev, 
	jolsa@kernel.org, emil@etsalapatis.com, ihor.solodrai@linux.dev, 
	corbet@lwn.net, skhan@linuxfoundation.org, rdunlap@infradead.org, 
	deso@posteo.net
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 10:59=E2=80=AFPM Haowen Deng <denghaowen59@gmail.com=
> wrote:
>
> Clang and GCC can give the same integer type different BTF names. For
> example, an unsigned short parameter can appear as "short unsigned int"
> in GCC BTF and "unsigned short" in Clang BTF. Matching the names before
> checking the integer representation rejects these equivalent types.
>
> Plain char has another mismatch: the kernel builds with -funsigned-char
> while BPF programs can encode plain char as signed in their BTF. This
> prevents CO-RE from matching types that contain char members, such as
> task_struct::comm.
>
> Require equal size for integer types. Then accept matching signedness
> regardless of the integer names, or matching names regardless of
> signedness. This lets plain char match across compiler flags. It also
> lets bool match u8 and long match long long when their sizes match.
>
> Codex assisted with preparing the implementation from the review and
> running the CO-RE regression tests.
>
> Fixes: ec6209c8d42f ("bpf, libbpf: Add type match support")
> Closes: https://github.com/libbpf/libbpf/issues/995
> Closes: https://github.com/libbpf/libbpf/issues/996
> Suggested-by: Alexei Starovoitov <ast@kernel.org>
> Signed-off-by: Haowen Deng <denghaowen59@gmail.com>
> ---
>  Documentation/bpf/llvm_reloc.rst |  3 ++-
>  tools/lib/bpf/relo_core.c        | 24 ++++++++++++++++++------
>  2 files changed, 20 insertions(+), 7 deletions(-)
>
> diff --git a/Documentation/bpf/llvm_reloc.rst b/Documentation/bpf/llvm_re=
loc.rst
> index 44188e219..c420980b8 100644
> --- a/Documentation/bpf/llvm_reloc.rst
> +++ b/Documentation/bpf/llvm_reloc.rst
> @@ -323,7 +323,8 @@ Notes:
>  * The ``BPF_CORE_TYPE_MATCHES`` queries matching relation, defined as
>    follows:
>
> -  * for integers: types match if size and signedness match;
> +  * for integers: types match if size and signedness match, ``char`` mat=
ches
> +    ``char`` of any signedness;
>    * for arrays & pointers: target types are recursively matched;
>    * for structs & unions:
>
> diff --git a/tools/lib/bpf/relo_core.c b/tools/lib/bpf/relo_core.c
> index b54227faf..497fb28e9 100644
> --- a/tools/lib/bpf/relo_core.c
> +++ b/tools/lib/bpf/relo_core.c
> @@ -1551,6 +1551,7 @@ static int bpf_core_composites_match(const struct b=
tf *local_btf, const struct b
>   * Then, depending on type:
>   * - integers:
>   *   - match if size and signedness match
> + *   - char matches char of any signedness
>   * - arrays & pointers:
>   *   - target types are recursively matched
>   * - structs & unions:
> @@ -1585,16 +1586,21 @@ int __bpf_core_types_match(const struct btf *loca=
l_btf, __u32 local_id, const st
>         if (!local_t || !targ_t)
>                 return -EINVAL;
>
> -       /* While the name check happens after typedefs are skipped, root-=
level
> +       local_k =3D btf_kind(local_t);
> +       targ_k =3D btf_kind(targ_t);
> +
> +       /*
> +        * Integer type names can differ by compiler. Compare their size
> +        * and signedness below.
> +        *

I'd rather move entire case BTF_KIND_INT logic here instead of have
this foreshadowing comment, tbh. see below, but given how special INT
handling is going to be, I think it deserves to scream at as before
the common bpf_core_names_match()

> +        * While the name check happens after typedefs are skipped, root-=
level
>          * typedefs would still be name-matched as that's the contract wi=
th
>          * callers.
>          */
> -       if (!bpf_core_names_match(local_btf, local_t->name_off, targ_btf,=
 targ_t->name_off))
> +       if (local_k !=3D BTF_KIND_INT &&
> +           !bpf_core_names_match(local_btf, local_t->name_off, targ_btf,=
 targ_t->name_off))
>                 return 0;
>
> -       local_k =3D btf_kind(local_t);
> -       targ_k =3D btf_kind(targ_t);
> -
>         switch (local_k) {
>         case BTF_KIND_UNKN:
>                 return local_k =3D=3D targ_k;
> @@ -1653,7 +1659,13 @@ int __bpf_core_types_match(const struct btf *local=
_btf, __u32 local_id, const st
>                 local_sgn =3D btf_int_encoding(local_t) & BTF_INT_SIGNED;
>                 targ_sgn =3D btf_int_encoding(targ_t) & BTF_INT_SIGNED;
>
> -               return local_t->size =3D=3D targ_t->size && local_sgn =3D=
=3D targ_sgn;
> +               if (local_t->size !=3D targ_t->size)
> +                       return 0;
> +
> +               /* signedness of plain char depends on compiler flags */

this comments explains exactly nothing...

the idea here is to match "char" regardless of whether it is signed or
not, right? what about "unsigned char" vs "signed char" vs "char"?
we'll still not match some of them depending on compiler? should we
just special-case "char" or "* char" explicitly?

pw-bot: cr

> +               return local_sgn =3D=3D targ_sgn ||
> +                      bpf_core_names_match(local_btf, local_t->name_off,
> +                                           targ_btf, targ_t->name_off);
>         }
>         case BTF_KIND_PTR:
>                 if (local_k !=3D targ_k)
> --
> 2.43.0
>
