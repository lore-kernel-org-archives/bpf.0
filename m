Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797285730;
	b=JeHm4tKz0fD1n6lK+tNCSc0OMb0vmERhIicPtkEQZm4vjHqgem8A3qeR2hysnOJVG/Zq
	 4lPzxaEa6g1H3nhjCDEK+1nMrd5wE6kzY6zh2D6B9qQqdMfRu33RwG7yvCN27Sv7wejcF
	 VJTJSOeQ8wbocibtzPb6T5sq4XdjFLrYSusTiND1mblWBJ+tVZG1NbeblrF/MGHpicJjO
	 aF6YvNbYnRvJkuaIQ96aTEes6B6HPVDVyEukm4K3531PfVplZ8lc+bo9jZ5rXUAtDBnuY
	 rE1DeStd9mCUI3nXhES9+otjL2Np9wzoyIfuggeGvkOB8wwcXnu4uc0baPIjqFdOnNQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797285730;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=2FVYUt4geM5ULVeWTvPcy/FvVAj0IwuMDk/L0vlagX4=;
	b=sg83mrXIUCbJwF2qoZS5+w4IJDMR9HXWYBGiIH4ApMz/1oKXvMdPFjW0mQN0j6Ph37fY
	 zc/FyrQT/Z3d/PvlvbJyCAe+cXI0tuOeHt0KQq3Fe68Twz6oC8ZHBfbwblWmjYGsmcT1+
	 sBkVacezVkDP7w8jiEFArAaLky6JIjun3G0Dz8JBH/c+pcumjh27b6MEaia3vWoHI94+V
	 pBe9KjLupYU+LVyNYLVlkX4Lcp4CDqkO3IHxif0RP+ma6AiEsGf8/G5FGeURuXe7t9VeD
	 Aoiq64ltA7Uwbmdpo4ameG9jaE+gSo5j1ofWBvnrDK+hgr3jLkMLZyA8Si4oQjW3J/Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TP5MQngr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CB12606A31D
	for <bpf@vger.kernel.org>; Mon, 14 Dec 2026 22:02:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1CB12606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TP5MQngr
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4c84abcb7bdso45922f8f.1
        for <bpf@vger.kernel.org>; Mon, 14 Dec 2026 14:02:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797285728; cv=none;
        d=google.com; s=arc-20260327;
        b=aiUKtbO8g01lpYzyRxP9f8TZdeeOLf2ETQc9kJHXF8ASw/T4RHd7qmMeQTrDq0rLpH
         nmGiC0z+5vzFErCQtPp1NtfNhGLJmSWehl/GIl/IAp1QnIGgZ8UnzMn89WSTQ6lEHwFi
         M+2nwBY+hsiyFBY8uZfBwVjilYdV0TOLzF49dCPHxmvnq6kbHNV4rzJhypYW2x6fNLXN
         0Ee/qzNWl+iZPn8FzfaI6iONDA6X8DmSmVMbACyquERKIQePohqT49jLd9/WhDMSOHdE
         N0IdhbkyZeSv5YNyPpyx/PEwPq//15FYCgsp8xoA8Rj5nd52ryShQ0oo7E5UJOM8AJk2
         Gmcw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=2FVYUt4geM5ULVeWTvPcy/FvVAj0IwuMDk/L0vlagX4=;
        fh=l9oN2PQzRJCOHuomEZPK946HMCuGgPPrSy2n4S0nCW8=;
        b=NzmCN/rlU1CZWjd/bTOfzu6DJ9vzy1RjinIhVSn2m8iOgFik9L1RLmFJwfljk9KXmI
         TSk9OJcUXj1qmQwUpb14pPvW8McI/O09oXifK66w58S6k9OZLTkSqqNDFOP8+9wqO1kn
         aX/emq2xHnUsntfiQVcX7Ej93IQKI+OLYaLtA8d2n9hCTZ1CilroR7nEOVBwDruWc0IG
         Tn+VAc7ud6fslGGjJ4a8cIfG0p6pgLQkdp2fU5jeqhvkWpqy2PSEkagwV3SkTuNoEF+o
         7Gfmb9Tj/AFmBklN9+dwYsPuMKncbv/6TZiXDnvaZdVv2ZksP6KV1hKzEDbgDHCCxEhi
         Dshw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797285728; x=1797890528; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2FVYUt4geM5ULVeWTvPcy/FvVAj0IwuMDk/L0vlagX4=;
        b=TP5MQngrgsQfkjIr9hbBqzxBePTZaCtKLL8QRVk7qB5b0hjXNsvusp36ijNN4UbzQ6
         uBKq6cUULQHa/OWLuVQzI+2IocGVdXMfwcZXO9UEX8SCtRQb5m0l8zWZVwnAGzlXD7Ec
         q+L2KjSRHR0yKldjGICUDjNDROF2kmPRtyA3AbjqRO+u46vtTtyh75pl0IjuaO1jYbwm
         jEg1fOjgkLM9LHhpglfU8jZY7C62Z/0wLJPZ5yfthnjn+kCzJLsQVDYm7KdvwdQqwQgF
         FbE5qinfwO5/MZ88/6GcnUOsYiqfE4kS9r0jiCCXiA0QvJ26O4fnE0M9fueDjNThRU2V
         h4cw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797285728; x=1797890528;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2FVYUt4geM5ULVeWTvPcy/FvVAj0IwuMDk/L0vlagX4=;
        b=hPx2uWspJIjwdc5/FNmW7hYTfMxG7m+iwjSJuwwNAa6PyqmL5T4wM6TlJnmCM+ljYE
         ULLibntdAHl/cB5UwvTZoEKW7OkL6yEEqNC/AHwIyEHkTI3B5MFGAUsbX1E0/qdMGwZV
         Alg14eSux6Ua3VB50WhWouuM0LQp3VGoCJUEQQW3DJcWQR/cQathiPnVt3sGSnZLd4aX
         14DXHtT9ekKaZnyyLs8InC1O0qw0LwTre64G0VpmpvZyDpfEZ1VJTwIb4hXoUo+953AQ
         4/XV7AX2tvDASOTT+Vq91lGlGggkJcLH6A5km78sNwJXxCnTm59CelzSMxiaTBg6rFA9
         6KiA==
X-Forwarded-Encrypted: i=1; AL+hErFquGZ+ObAtc8h1NNdMzAAZVi33oaPQJMc7c5sOZys7tUERg50GtLT47e+2HHzLYMVOIpQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEM30eqWZbyU1QecjH9rVFqhoB5NF1YPhvWYO51+Odn0AITbX0r
	KbR0yo4GQJEpZbmwPTwUnvZfrFhyfer4mkMXIHxOQHPHe4gndcBF74/Z2E0sUKRgkz2e/9mURgz
	mwLxWcR0AlCvSrV57g5qZfqAGsW5AEN8=
X-Gm-Gg: AZFdTZe5h/MdixbuzGa0rvoMDby3/Wn88dfk1ZXTyQCplt0+l9Zhk/YDR7rkNq/SS1C
	GuvJXVLAWOPbyXaGDqQj+2CDNHsy3o88U3iKC5Ry8tGUvN3PxnoIqToJLOvcSd2lY0WC8jmigd2
	tRSbWVPUREJONs2cJ02Vi2NUdepa9UpcRXBq1dHZ2o/YyErmVH5Bw+FdOFh8bYplWBLth47iPt1
	qvdzcVHuxqYhPGNnWN9hUmC5BOuuTdExiyscbqmXApTm2BkNKB7scFRVa2+jwnZPJ2VmMtFjBTh
	ldWbh9fOE5gDEt+k8NCXSu2rrlDBcIHjKhsk9oUQQ9vCdOVmcYRk3YiiXW0p8DLVH16b0aQVoDJ
	9RI/s4DvQRPtBFXAy87CF4C0Psb8vTi5nOFtgCnIjxkuQVcy/2dJE+fKyBL/Wj+aNZJ7RbyNS9M
	frJx18C6oF9o8vCC0Z6Z7JTGgszTu7m3EQRDHvIXOeZK3QSubha+3SXQc=
X-Received: by 2002:a05:6000:2003:b0:4b7:70aa:4553 with SMTP id
 ffacd0b85a97d-4e5587fcb20mr13003929f8f.38.1797285728209; Mon, 14 Dec 2026
 14:02:08 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214213350.856157-1-jolsa@kernel.org> <20261214213350.856157-4-jolsa@kernel.org>
In-Reply-To: <20261214213350.856157-4-jolsa@kernel.org>
From: Andrii Nakryiko <andrii.nakryiko@gmail.com>
Date: Mon, 14 Dec 2026 14:01:55 -0800
X-Gm-Features: Aa3M54rRWWoHQW9Iydmub5YrszJaMkxZOXaMHubr3QMIpUQP8KI_Sg4QLDCjarM
Message-ID: <CAEf4BzaWmG7O+_cP_=u+iRZExXiS7W1LsZ9ZAxmqgEap7QjOWg@mail.gmail.com>
Subject: Re: [PATCH bpf-next 3/6] libbpf: Add btf__add_loc_param_named function
To: Jiri Olsa <jolsa@kernel.org>
Cc: Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Alan Maguire <alan.maguire@oracle.com>, bpf@vger.kernel.org, 
	Martin KaFai Lau <martin.lau@linux.dev>, Eduard Zingerman <eddyz87@gmail.com>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Quentin Monnet <qmo@kernel.org>, 
	Alan Maguire <almagui@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 1:34=E2=80=AFPM Jiri Olsa <jolsa@kernel.org> wrote:
>
> The BTF_KIND_LOC_PARAM address can have a name, which is the name of
> the ELF section the address is relative to, but there's no interface
> to set it, btf__add_loc_param always adds the type without a name.
>
> Adding btf__add_loc_param_named function that takes the name as an
> extra argument. The name is allowed only for the BTF_LOC_PARAM_ADDR
> location, which is what the kernel accepts.
>
> The btf__add_loc_param function stays and adds the type without
> a name as before.
>
> Suggested-by: Alan Maguire <alan.maguire@oracle.com>
> Signed-off-by: Jiri Olsa <jolsa@kernel.org>
> ---
>  tools/lib/bpf/btf.c      | 39 ++++++++++++++++++++++++++++++++++-----
>  tools/lib/bpf/btf.h      |  3 +++
>  tools/lib/bpf/libbpf.map |  1 +
>  3 files changed, 38 insertions(+), 5 deletions(-)
>
> diff --git a/tools/lib/bpf/btf.c b/tools/lib/bpf/btf.c
> index 189d0496db3b..fd7cb55ec0e5 100644
> --- a/tools/lib/bpf/btf.c
> +++ b/tools/lib/bpf/btf.c
> @@ -3414,9 +3414,11 @@ int btf__add_decl_attr(struct btf *btf, const char=
 *value, int ref_type_id,
>  }
>
>  /*
> - * Append new BTF_KIND_LOC_PARAM with specified size and flags.  Values =
are
> - * added via btf__add_loc_param_value().
> + * Append new BTF_KIND_LOC_PARAM with specified name, size and flags.  V=
alues
> + * are added via btf__add_loc_param_value().
>   *
> + * - *name* - name of the ELF section the address is relative to, allowe=
d
> + *   only for BTF_LOC_PARAM_ADDR location, can be NULL or empty;
>   * - *byte_sz* - size of the type, in bytes (1 through 16);
>   * - *flags* - combination of enum btf_loc_param_flags values
>   *
> @@ -3424,15 +3426,20 @@ int btf__add_decl_attr(struct btf *btf, const cha=
r *value, int ref_type_id,
>   *   -  >0, type ID of newly added BTF type;
>   *   - <0, on error.
>   */
> -int btf__add_loc_param(struct btf *btf, __u32 byte_sz, __u32 flags)
> +int btf__add_loc_param_named(struct btf *btf, const char *name, __u32 by=
te_sz,
> +                            __u32 flags)


maybe btf__add_loc_param_opts() and move flags and name (whatever are
not always required fields) to opts

pw-bot: cr

>  {
>         struct btf_loc_param *p;
>         struct btf_type *t;
> -       int sz, err;
> +       int sz, err, name_off =3D 0;
>
>         if (!byte_sz || byte_sz > 16)
>                 return libbpf_err(-EINVAL);
>
> +       /* only the address can have a name */
> +       if (!str_is_empty(name) && !(flags & BTF_LOC_PARAM_ADDR))
> +               return libbpf_err(-EINVAL);
> +
>         err =3D btf_ensure_modifiable(btf);
>         if (err)
>                 return libbpf_err(err);
> @@ -3442,7 +3449,13 @@ int btf__add_loc_param(struct btf *btf, __u32 byte=
_sz, __u32 flags)
>         if (!t)
>                 return libbpf_err(-ENOMEM);
>
> -       t->name_off =3D 0;
> +       if (!str_is_empty(name)) {
> +               name_off =3D btf__add_str(btf, name);
> +               if (name_off < 0)
> +                       return libbpf_err(name_off);
> +       }
> +
> +       t->name_off =3D name_off;
>         t->info =3D btf_type_info(BTF_KIND_LOC_PARAM, 0, 0);
>         t->size =3D byte_sz;
>
> @@ -3452,6 +3465,22 @@ int btf__add_loc_param(struct btf *btf, __u32 byte=
_sz, __u32 flags)
>         return btf_commit_type(btf, sz);
>  }
>
> +/*
> + * Append new BTF_KIND_LOC_PARAM with specified size and flags.  Values =
are
> + * added via btf__add_loc_param_value().
> + *
> + * - *byte_sz* - size of the type, in bytes (1 through 16);
> + * - *flags* - combination of enum btf_loc_param_flags values
> + *
> + * Returns:
> + *   -  >0, type ID of newly added BTF type;
> + *   - <0, on error.
> + */
> +int btf__add_loc_param(struct btf *btf, __u32 byte_sz, __u32 flags)
> +{
> +       return btf__add_loc_param_named(btf, NULL, byte_sz, flags);
> +}
> +
>  /*
>   * Append *value* to existing BTF_KIND_LOC_PARAM.
>   *
> diff --git a/tools/lib/bpf/btf.h b/tools/lib/bpf/btf.h
> index d74c92056f0f..62c8cdc0402c 100644
> --- a/tools/lib/bpf/btf.h
> +++ b/tools/lib/bpf/btf.h
> @@ -277,6 +277,9 @@ LIBBPF_API int btf__add_decl_attr(struct btf *btf, co=
nst char *value, int ref_ty
>  /* location construction APIs */
>  LIBBPF_API int btf__add_loc_param(struct btf *btf, __u32 size, __u32 fla=
gs);
>
> +LIBBPF_API int btf__add_loc_param_named(struct btf *btf, const char *nam=
e,
> +                                       __u32 size, __u32 flags);
> +
>  LIBBPF_API int btf__add_loc_param_value(struct btf *btf, __u32 value);
>
>  LIBBPF_API int btf__add_loc_proto(struct btf *btf);
> diff --git a/tools/lib/bpf/libbpf.map b/tools/lib/bpf/libbpf.map
> index 2f257707db6c..08f150476d23 100644
> --- a/tools/lib/bpf/libbpf.map
> +++ b/tools/lib/bpf/libbpf.map
> @@ -480,4 +480,5 @@ LIBBPF_1.9.0 {
>                 bpf_program__load;
>                 bpf_program__load_strategy;
>                 bpf_program__set_load_strategy;
> +               btf__add_loc_param_named;
>  } LIBBPF_1.8.0;
> --
> 2.56.1
>
