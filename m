Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796687251;
	b=p74TntbuRwJWDT3P5JYwmOSzy8ZvS2YJwYLMcy/zOP1NV4BzBs4mrp9fvjKDK8jdWgeS
	 2ZLaP3DWWvPuSZGnXo3nKlq5KPuZ/4wGIhdd1Uw4o+NbeW7xNyFT+gVYjsRgw0j9I3dYx
	 UsisuCM+KvCUzvgPTiamba7lXol/UIEAaIsmiAu0HRNsnqrvkbhS8Ff1CjfR8oPTaKs8P
	 FWdkwe3Ly49vl9z+zpwJejui5CNHzMZv51bSWAEqrOL68zMFMgA+Nv3aohsjSU1YucJ4Z
	 JKiqHkPGxUYz3nYNLS0aZ/vF6GLQRGvTRnRuLh6mGE8i30hNm4DdbPUNdtJauglGTHA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796687251;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=VFpOP5o+M3LO+z2ESPvSoW8Nh+stRk4fN/mzUb/1Km4=;
	b=hulE4CfIOvMt6Qd0FUsytmiwoOtqstDFmkw1VeBIPbkuWygdYKe9eXx0mrtVFPORpRXs
	 /f7CETCVrWlTQ4wSna1Rq7mqgOKi5nATTAWlxJspb5VTKZ4iznbEOyN8lNAmaLKVfu4xm
	 uLpNelXY0SKNpTLAIVVIhvj0lhGZ11+bm2ZiYepbK6sWKcEY1sCdy/5CHyGS3gKFRWAoQ
	 KxPeqohdvQjSXSgEFbyZ0ay/PT8qnWn7iHt7ZsUTBytTLB6tXCD/14Igu63x4Z+oFQ45G
	 tX6cntzdSvL0JTg/lopl3SJA+zuuqNG3zq8kf3AdOetToYm56CD/u3EspE9fIxYTntA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dcjTObPN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C27F8606A31D
	for <bpf@vger.kernel.org>; Mon,  7 Dec 2026 23:47:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C27F8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dcjTObPN
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bc08ef4666so323635e9.0
        for <bpf@vger.kernel.org>; Mon, 07 Dec 2026 15:47:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796687249; cv=none;
        d=google.com; s=arc-20260327;
        b=jIMtOlulTr1jeGfMqYeQijLfpZFaRrNKM/Z4SbvPAqPqY8kVG4RnkYAcGwBw0dkQPD
         akvJaa3o5YqZYm3bWr3drTekPUl7k2+SXOZw4CCXj0n63FIUjtvntyjgZ8VULQDwuiUY
         B3Q3e5C0X1ld4YYYGzBWHN4BkyRZkqwGdfWvXrkbl6pp3uvYyhUznSVPK/qoky+V5ZbC
         LAG9KFmTkCqWX3QJpe6a/KeYUDjp9bSW3tKnKuurTWrZXsFxhGbKpa5EBmPMM7VUT/OV
         6vpS4OnMz15taKm+LrMSu/Ic4OaqKW/c4mNTTSXXudOvm5uHahafOIz642frV8BKWAnl
         Iy4A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=VFpOP5o+M3LO+z2ESPvSoW8Nh+stRk4fN/mzUb/1Km4=;
        fh=CUWJQOMMA+4ub7eLe75TO1F2Ahe7PtewyRkPxUn7JOE=;
        b=PZk3kGWauLOrOqUgQbNzw1x+6n48SIOhQbxnsubeOCvsj+UYT7PjNRYp7JQWFrFqqP
         /+iulHo/oykFPhPKeIuYhwHmzDFg8iYPEXh/OEuz5EiBLlZv3mnzK46tDPmarUVhqemO
         JHJT6lo/sU+bHHQtmS4B5Zt1L6FZkfdpp7tCUvuN9HwngHIPHhgltA6bHNqGGV2Va6pA
         CVTFjpd/66EZHGk+5SUoa2KbhUmlsK16qku/YASTVo/LkotthUs98/y95Jk6MjM3pBxB
         dnaQJFzvVUmtMHIVlyC0rwvOsxZ8oc3IXlmeWEuf8aPcZeG2X2uPpqVHU0L5664C6gg/
         twtg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796687249; x=1797292049; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VFpOP5o+M3LO+z2ESPvSoW8Nh+stRk4fN/mzUb/1Km4=;
        b=dcjTObPN7SzxN3bLJE9NXhfAm5ilbh/dxsj/Wz1EBTSh8S3vsxurqpWxK2gs8JK/uW
         W97WODC6vUlG++NHu/3X9T8DqS+MANy/DAOtSH0ZqKgxN0zRTUK/IMEabxbY3T527Lky
         RsHsQE3WYTGFVF7QfvR/zQ3PRufNZcWU04AR699mcpPv4FB4rZ9Y1hLmpK+yk4qvT7w1
         JyIET5mRHJGOrhVrMZMqld5DUEvinmJos5BUOekDGcX1rpdhML61u8PVOLQJWAvmT4Np
         FDm88WX/oLHRUNIyZfOFZ7DbprJkKwi0nvBnPaxblYR9aI0OuNKRa6DW6p49wAgkqSov
         3mng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796687249; x=1797292049;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VFpOP5o+M3LO+z2ESPvSoW8Nh+stRk4fN/mzUb/1Km4=;
        b=Q1BI5gYk3mI/hqLaoZo4IRmBsd/AgPe5kyvaib/gytiDYreoR4PytrkK1NYryr8jVo
         oygk+gXlyPQhgWlGY2V9kqm8nvrXUdgn2xJgNN3udK7eW+XFdl1VNfcXBDEakyOkZwCv
         vOKAVwDIyDEO9Aj0FWaiftIHW5ME00p/lnsC2MgXPJWD9pyPvztNPmiIzCOHyYDmKcCu
         9xQa8/8QGaxIK7m+boPRHRSAQNupN9yWcIuAyCNo3/RVoYGNA2wTGIqut9vX2T908qq0
         aIV/YNhOjy5POPxg93rgICkZYEEV5LIBK0H94VhD0OTgiK9i0T/nNUvrcjfrsjgYXOkJ
         BzWQ==
X-Forwarded-Encrypted: i=1; AL+hErGmzfX5XyikxRa82/wfqQZCkddJLeXSXCKbYuSwhY9tf+ZwfkBgSVIv9vWNHhsg5p/V2jg=@vger.kernel.org
X-Gm-Message-State: APuU4Z+K7qFmbvh1bHySHLFIkZejDEWowWHJJGsqqy1fTdJFiR5eeqzp
	POnxnezcdtautfWOnNlHmNagWa3bVg/4MJbdUNvYNRnYaMrqbzKIS00iX6WYvNIg8xzPCfjtsDm
	vX55bXKajDNq25gNWMaWUeJV1KFPX6OI=
X-Gm-Gg: AZFdTZdQ7Ttys3HiOn+3TEAi/x7S0VePWblSCCLnh+lF4d5WsiPMdtrHvKWtDZelrgl
	U9kaanqpj0sxEMT2QK9yL2kknx9fhSZeUGNm9SbqEhdP6hl4FicqWFrF0L40JWdLP2GnEj81SFz
	Tg67M6wjTXDXWTN1HtRwNYOWsJcttBE5fefX8l30vzI9Lr1TyDsDqT4YLmmwpQbJ7LmBc0Mq4Hd
	VQauYwXcN3mlTg124zIr3BXmk9Fdk5d47i6+BKX8auK4FIWaGLTGU72G2oqLWkCLeniQL0hIplN
	b8AqU7coaRC2/i0gQlyrj1RzIy568hZnfIeL/KTaQRsIFcsJYzYARrbTcSlLqE+U5Kh/L8ezgjX
	+rfMnbQdUJqGnsTwYAWIPpdvTLYT31tE5t3zMd558FZsm+lFIR4CH2yxDDckqH1ZAnOz9gzNLak
	URjQggebEA3oMUkamun+7sRaZSBztQcWZfPQ==
X-Received: by 2002:a05:600c:8114:b0:4ba:4928:8aec with SMTP id
 5b1f17b1804b1-4bc06bc0066mr21719165e9.9.1796687248987; Mon, 07 Dec 2026
 15:47:28 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130-bpf-relax-get-next-id-v5-0-0a5507bc4d6e@toke.dk> <20261130-bpf-relax-get-next-id-v5-2-0a5507bc4d6e@toke.dk>
In-Reply-To: <20261130-bpf-relax-get-next-id-v5-2-0a5507bc4d6e@toke.dk>
From: Andrii Nakryiko <andrii.nakryiko@gmail.com>
Date: Mon, 7 Dec 2026 15:47:16 -0800
X-Gm-Features: Aa3M54oA2q5W2aN_xpqQdECiAf5Qhg6rKS3HxPd7JRhKbnOEqpk6t1tb5Gt1LBU
Message-ID: <CAEf4BzbgofjtFHAfPgKLTJ0mUOv7PScM2bhA8VSKqocaUgXNWg@mail.gmail.com>
Subject: Re: [PATCH bpf-next v5 2/6] libbpf: Add bpf_btf_get_next_id_opts() function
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
> Add opts-based variants of the bpf_btf_get_next_id() function which allow
> passing in a token fd to add to the bpf() syscall. We reuse the
> bpf_get_fd_by_id_opts for this to mirror the kernel API.
>
> Signed-off-by: Toke H=C3=B8iland-J=C3=B8rgensen <toke@toke.dk>
> ---
>  tools/lib/bpf/bpf.c      | 24 ++++++++++++++++++------
>  tools/lib/bpf/bpf.h      |  3 +++
>  tools/lib/bpf/libbpf.map |  1 +
>  3 files changed, 22 insertions(+), 6 deletions(-)
>
> diff --git a/tools/lib/bpf/bpf.c b/tools/lib/bpf/bpf.c
> index ad6b356cc48c..6e5329a5975c 100644
> --- a/tools/lib/bpf/bpf.c
> +++ b/tools/lib/bpf/bpf.c
> @@ -1160,14 +1160,20 @@ int bpf_prog_test_run_opts(int prog_fd, struct bp=
f_test_run_opts *opts)
>         return libbpf_err_errno(ret);
>  }
>
> -static int bpf_obj_get_next_id(__u32 start_id, __u32 *next_id, int cmd)
> +static int bpf_obj_get_next_id(__u32 start_id, __u32 *next_id, int cmd,
> +                              const struct bpf_get_fd_by_id_opts *opts)
>  {
> -       const size_t attr_sz =3D offsetofend(union bpf_attr, open_flags);
> +       const size_t attr_sz =3D offsetofend(union bpf_attr, fd_by_id_tok=
en_fd);
>         union bpf_attr attr;
>         int err;
>
> +       if (!OPTS_VALID(opts, bpf_get_fd_by_id_opts))
> +               return libbpf_err(-EINVAL);
> +
>         memset(&attr, 0, attr_sz);
>         attr.start_id =3D start_id;
> +       attr.fd_by_id_token_fd =3D OPTS_GET(opts, token_fd, 0);
> +       attr.open_flags =3D OPTS_GET(opts, open_flags, 0);
>
>         err =3D sys_bpf(cmd, &attr, attr_sz);
>         if (!err)
> @@ -1178,22 +1184,28 @@ static int bpf_obj_get_next_id(__u32 start_id, __=
u32 *next_id, int cmd)
>
>  int bpf_prog_get_next_id(__u32 start_id, __u32 *next_id)
>  {
> -       return bpf_obj_get_next_id(start_id, next_id, BPF_PROG_GET_NEXT_I=
D);
> +       return bpf_obj_get_next_id(start_id, next_id, BPF_PROG_GET_NEXT_I=
D, NULL);
>  }
>
>  int bpf_map_get_next_id(__u32 start_id, __u32 *next_id)
>  {
> -       return bpf_obj_get_next_id(start_id, next_id, BPF_MAP_GET_NEXT_ID=
);
> +       return bpf_obj_get_next_id(start_id, next_id, BPF_MAP_GET_NEXT_ID=
, NULL);
>  }
>
>  int bpf_btf_get_next_id(__u32 start_id, __u32 *next_id)
>  {
> -       return bpf_obj_get_next_id(start_id, next_id, BPF_BTF_GET_NEXT_ID=
);
> +       return bpf_obj_get_next_id(start_id, next_id, BPF_BTF_GET_NEXT_ID=
, NULL);
> +}
> +
> +int bpf_btf_get_next_id_opts(__u32 start_id, __u32 *next_id,
> +                            const struct bpf_get_fd_by_id_opts *opts)

I'd add prog/map versions of this in the same commit to be consistent
with non-opts. OR. Have generic bpf_get_next_id_opts() and pass
BPF_*_GET_NEXT_ID cmd as extra argument. No particularly strong
preference, but generic at this point is probably a bit cleaner.

pw-bot: cr


> +{
> +       return bpf_obj_get_next_id(start_id, next_id, BPF_BTF_GET_NEXT_ID=
, opts);
>  }
>
>  int bpf_link_get_next_id(__u32 start_id, __u32 *next_id)
>  {
> -       return bpf_obj_get_next_id(start_id, next_id, BPF_LINK_GET_NEXT_I=
D);
> +       return bpf_obj_get_next_id(start_id, next_id, BPF_LINK_GET_NEXT_I=
D, NULL);
>  }
>
>  int bpf_prog_get_fd_by_id_opts(__u32 id,
> diff --git a/tools/lib/bpf/bpf.h b/tools/lib/bpf/bpf.h
> index 2ac143fd1102..1f648872eb10 100644
> --- a/tools/lib/bpf/bpf.h
> +++ b/tools/lib/bpf/bpf.h
> @@ -554,6 +554,9 @@ LIBBPF_API int bpf_link_get_fd_by_id_opts(__u32 id,
>                                 const struct bpf_get_fd_by_id_opts *opts)=
;
>  LIBBPF_API int bpf_obj_get_info_by_fd(int bpf_fd, void *info, __u32 *inf=
o_len);
>
> +LIBBPF_API int bpf_btf_get_next_id_opts(__u32 start_id, __u32 *next_id,
> +                                        const struct bpf_get_fd_by_id_op=
ts *opts);
> +
>  /**
>   * @brief **bpf_prog_get_info_by_fd()** obtains information about the BP=
F
>   * program corresponding to *prog_fd*.
> diff --git a/tools/lib/bpf/libbpf.map b/tools/lib/bpf/libbpf.map
> index a45666f546fa..30f199c9d14e 100644
> --- a/tools/lib/bpf/libbpf.map
> +++ b/tools/lib/bpf/libbpf.map
> @@ -476,6 +476,7 @@ LIBBPF_1.8.0 {
>
>  LIBBPF_1.9.0 {
>         global:
> +               bpf_btf_get_next_id_opts;
>                 bpf_program__load;
>                 bpf_program__load_strategy;
>                 bpf_program__set_load_strategy;
>
> --
> 2.56.1
>
