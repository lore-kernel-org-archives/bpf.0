Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796687254;
	b=oCzcZirXRWoNjIGQrTXaWQQIO0dY2X2S4lB5noFhLrIfGUjywdnW+w6vZYNuH0i9t5G5
	 4wwj6NpzV2YqJ/B4bR4MTM6T+F5+E6Rgpg4BaXt989AhNDYevQb/BHjs372wvzzDTwXZ/
	 cWaeJeEMrRseBbftz0ada0AhTEp1XQ0eKIJ8/MAXoHAlN+ubDdP+W3RkGC9pSOA898rw7
	 sYP/3347Qeave7gdU8VXmKM4UCnXcNMCUN88t+v0LKJ7ZKS2DlbzjRnQmRCpOyA1RUUi6
	 HiM4ImA32yE1eUHBWzodXsPAmC64qPXwtDE2HknNB48+Ahca1WKM5sQ84mSnGCA7OIQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796687254;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=7QXAFcwXxOLFkuno410S8s5xHFMKq9AvpAzEUpZjfI8=;
	b=CdclC+tkbM6V53d9nFDhlVW4NW2kJWYoSSDSzAcwwsmQTfEXYeVmx5A4UO+lJ8pQWO8w
	 9DXM9/aiAe2OLCGrkWDn6ZQjbwM6ivR90DEN3cZPJIG8buHB1z/OrUSXqNJgxh5uxNRSp
	 AXGHX3i8aiIunDYSnIejAzeDWpOBjjdYy2fUyfmX507S2pUB0M1UFeSXMTqWJpGVgl7K1
	 klDwxCSzsKOm++p0GNpAtvjVTjQ0DDsHycTDSlhw7TXA8yQJpCH3bOhNYtkARvdSZr8Gp
	 s4cN2UCjRqdVkWZCL+/APq1sWFrvNqwhVzOvaTrTSLcHuhuoEBzesZ0022uSrEsQaEg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vE3zQp0i;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C82E606A31D
	for <bpf@vger.kernel.org>; Mon,  7 Dec 2026 23:47:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C82E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vE3zQp0i
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so33068915e9.2
        for <bpf@vger.kernel.org>; Mon, 07 Dec 2026 15:47:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796687253; cv=none;
        d=google.com; s=arc-20260327;
        b=UgosK16vc9ykjO6kyas52KBkrSUiKwZEvNmLfFLHgOgn6kQycIU9kKG77G74t5X59e
         sUn9zzEOh3f4vCRXEZydpNufSoVrP8Wgy7ZkXzuK4eGveuxw6/eOGX+NCHgg18QURMKI
         pzV1PW2ZS1N1yjtNQmXzx34BTBOQ/TvYVR4lS2sinpwsY3u8pKcP2Al0JAUCLLq982zK
         maumO/cCPGEnGXY4xWf1GjPXqu1EXel37GIH4SO3zx4+yywEIB3LiMdaNx7cPohJQmCz
         OIQ/AgFM2J/O1OIXjOpCBN+lNIQ/wBIDFeDzfmWKFsRNne50ugF60fvvd6d39keYGNE5
         KRrA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=7QXAFcwXxOLFkuno410S8s5xHFMKq9AvpAzEUpZjfI8=;
        fh=F6xIGapivLaerp5grYfO9GZYAWLatwM1ZS9BngIypa4=;
        b=YED9yrQwCJnRFdg+/QEMfVVrfKbu1p7/P0FzGzcrJpqWzakFXwK2gevz6kc4i48JJH
         rZOw/kEvJnJuVwUB9cUE1mDc3PeF8Z0kB1IjYUupBBkLmsGn3nL2Xvbaq07SazAbWrKB
         fJTXyKlYtQG1W2jY1VB0FQtp2OgKGBKy5IzsCzS6XthWLkqUGtNFGMN1NniAOhbazmWZ
         OaRTg1UOyjvPK7q0Ah7aw3wXkuWkFhEzp8LsNPWzAiNK8tlsDy3D2Ay7aY+reEy3C6Su
         Z3zyIFd51n+P0wW0glT3mziMArwoySlbEFBv/UQJKGIk7O662NxHgjiR9kNbGm36x0uj
         OUzg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796687253; x=1797292053; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7QXAFcwXxOLFkuno410S8s5xHFMKq9AvpAzEUpZjfI8=;
        b=vE3zQp0iGXY/SEx3949BUu8x7MjAdm2GTS3WgsYYF2SqvvccZl0eOPZv4kAqvSc47W
         aShVlSHI/uO11ab06T4zDzXxWYLroaJuSjVbdl7ic8OJltU3WsELJcjujv/K6k4AcmSq
         MJO/5gJcMzrxfaLr4BKuqfUttPPqvYORNrG8ul98SlQMmZRnC1j9Y7ckL5Uns2oaJt84
         WZHRWXSxOoK/5pYpL0RHbJJGsSRs5ZdNYIevNno+GD+sT+44ACJXO2yVgXaqx8PM3xM4
         rQAZPA2r0/FltRe5Lgcqrdx4hffYTmm6nmGhgk5RY0uhJZ3PjrKQPjgAD+XLrHG3qtP5
         Y9rg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796687253; x=1797292053;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7QXAFcwXxOLFkuno410S8s5xHFMKq9AvpAzEUpZjfI8=;
        b=De2T+nYudqabMyGyslsJR3oWc2Hg7SYK9ztabbhM2RTWGUDsR1Sr0KJheWjvkaXdhe
         HGAwTna3RlRsfErC5h0bckXguSyJaLuy0qM6pIhPztXoWUp6LPfQbnMe7YDdX+xqPUI+
         7FN7tP5K3RDpv0F/j66/TuiKDfAdKepkNnePNsc1qExBOghJfuN2iQSal2ay9w7Y+auF
         WXs3b4hKuFLtz7AA5imYqtDs7o0fOFV6b4I6fUWZZzjqF92F49kER9K7SoKrTWS4U4VB
         L8hMIeQh9dmpzz5DlTFpg8Z0mZE24RyI8nvKWNBM1UjkUIHJAQEEAqEtkVAhfqRoTZkf
         1FNQ==
X-Forwarded-Encrypted: i=1; AL+hErG8I2Q9SZgq6bumaTe1mHPoo7eiHCC7wmhhkZhJ2AAH7RPTZJXHjbKfTR/vuKLoYPNlU4s=@vger.kernel.org
X-Gm-Message-State: AB4q+uHhox72v0Ts8JWBVJw9H01+ilxWXV8oPnk52GUX+Zo/4vDpf5Rq
	sgJDjXZQerGylTPIi0rNsc4x0DKwncjZ65ZOjMI7wW6cRpvpFovmxB5G+chBBfjK8PMJSc0TOb3
	SlPy8QS1dRTdyCNXG6Coe37Fxiip9weE=
X-Gm-Gg: AZFdTZcpIjn2m5okm0xM2OoYNSrISQjUJ0hhXy/4dG6g6fl1FWCWIiaHtr+FLaLSJi/
	MqzIfBOURXr/++CyH/9T1f983GhFbYMS4HGzdX4dUh/zFjOFkNma1Gx9fvGpFBXK0RMoJVOEu4i
	o04SoJEe4BFfmDmFU7kKhFSy5q4SA2UGCzdRlLYiysZkiAry29zIwr9stUuyGq6G73L34S343hI
	rKCqlVrJjHll/vSJ7NcidYfixnkytbTNiter0/IK05240D9BC+dJW+fVTaScsQWcEMqycd5242q
	b4N8Yv0A5JOTeqpFrk5JN+LJHKTPNOOCb8Kwj/LjUfdtC6T8j3wXfuavDl3FAhPNSPPeFDHM6Bc
	RtChMOFBh/RLL3IUuI3yef4fxXzpoVsdhj+b3RGX2a+3BfDFX/84wohrtdsyJNvAsejK8YKXjH+
	wrQh3UzURF4FF7rLgX3SnAakQOx1Ap/5SwOQ==
X-Received: by 2002:a05:6000:25c3:b0:48e:7508:bc20 with SMTP id
 ffacd0b85a97d-4d1e291c3b1mr26159233f8f.2.1796687252677; Mon, 07 Dec 2026
 15:47:32 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130-bpf-relax-get-next-id-v5-0-0a5507bc4d6e@toke.dk> <20261130-bpf-relax-get-next-id-v5-3-0a5507bc4d6e@toke.dk>
In-Reply-To: <20261130-bpf-relax-get-next-id-v5-3-0a5507bc4d6e@toke.dk>
From: Andrii Nakryiko <andrii.nakryiko@gmail.com>
Date: Mon, 7 Dec 2026 15:47:21 -0800
X-Gm-Features: Aa3M54qgRq8kWGDNA2vsSg34dWu2j-YiGrFi-jLO5N855POkaJhN5Pq-FJequeA
Message-ID: <CAEf4Bzbtp4zWOUevXkMP+OfWt-BAax1z4d-2cWo4p+zTtKDMNA@mail.gmail.com>
Subject: Re: [PATCH bpf-next v5 3/6] libbpf: Move bpf_object_prepare_token()
 to object creation
To: =?UTF-8?B?VG9rZSBIw7hpbGFuZC1Kw7hyZ2Vuc2Vu?= <toke@toke.dk>
Cc: Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	John Fastabend <john.fastabend@gmail.com>, bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 3:58=E2=80=AFAM Toke H=C3=B8iland-J=C3=B8rgensen <t=
oke@toke.dk> wrote:
>
> Move the automatic acquisition of a bpf_token from object prepare time
> to object creation time. This ensures that the token is available for

not a big fan of this, tbh. open phase shouldn't try to get privileges
and stuff. token isn't needed during open, it's only either prepare
step or setting target that needs permissions, so maybe let's make
bpf_object_prepare_token() lazily load and set token on bpf_object,
whichever happens first?


> any probing done before loading the object, in particular for BTF access
> in bpf_program__set_attach_target().
>
> To avoid the move re-instating the token fd into a generated loader,
> clear the token fd in bpf_object__gen_loader(), and remove the now
> redundant check for obj->gen_loader in bpf_object_prepare_token().
>
> Signed-off-by: Toke H=C3=B8iland-J=C3=B8rgensen <toke@toke.dk>
> ---
>  tools/lib/bpf/libbpf.c | 10 ++++++----
>  1 file changed, 6 insertions(+), 4 deletions(-)
>
> diff --git a/tools/lib/bpf/libbpf.c b/tools/lib/bpf/libbpf.c
> index 61a388868373..3967572ed75c 100644
> --- a/tools/lib/bpf/libbpf.c
> +++ b/tools/lib/bpf/libbpf.c
> @@ -5270,9 +5270,6 @@ static int bpf_object_prepare_token(struct bpf_obje=
ct *obj)
>         bool mandatory;
>         enum libbpf_print_level level;
>
> -       if (obj->gen_loader)
> -               return 0;
> -
>         /* token is explicitly prevented */
>         if (obj->token_path && obj->token_path[0] =3D=3D '\0') {
>                 pr_debug("object '%s': token is prevented, skipping...\n"=
, obj->name);
> @@ -9284,6 +9281,7 @@ static struct bpf_object *bpf_object_open(const cha=
r *path, const void *obj_buf,
>         err =3D err ? : bpf_object__init_maps(obj, opts);
>         err =3D err ? : bpf_object_init_progs(obj, opts);
>         err =3D err ? : bpf_object__collect_relos(obj);
> +       err =3D err ? : bpf_object_prepare_token(obj);
>         if (err)
>                 goto out;
>
> @@ -9876,7 +9874,6 @@ static int bpf_object_prepare(struct bpf_object *ob=
j, const char *target_btf_pat
>         }
>
>         err =3D bpf_object_check_gen_loader(obj);
> -       err =3D err ? : bpf_object_prepare_token(obj);
>         err =3D err ? : bpf_object__probe_loading(obj);
>         err =3D err ? : bpf_object__load_vmlinux_btf(obj, false);
>         err =3D err ? : bpf_object__resolve_externs(obj, obj->kconfig);
> @@ -10546,6 +10543,11 @@ int bpf_object__gen_loader(struct bpf_object *ob=
j, struct gen_loader_opts *opts)
>         gen->opts =3D opts;
>         gen->swapped_endian =3D !is_native_endianness(obj);
>         obj->gen_loader =3D gen;
> +       if (obj->token_fd) {
> +               close(obj->token_fd);
> +               obj->token_fd =3D 0;
> +               obj->feat_cache->token_fd =3D 0;
> +       }
>         return 0;
>  }
>
>
> --
> 2.56.1
>
