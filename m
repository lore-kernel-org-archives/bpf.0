Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796820052;
	b=4x2PLqn9WNo443rF5OXcER5yy11dr5yZ7pMcCdLens0ioywYfl5gnAT3YHGLZ2BGMkRW
	 9rTUw6T83FjwOEhwmOr3XDFz9sgPfGSWOF+g1bexycCzHq0uygpY6BcSrdh2/9+CnU7Yv
	 tHdxUwmCgiQrnxzcFkQTFunptyy1S1PYggq7z7bUh5G3gCQrfg00+68QYDPu+1DsJ7hyI
	 m2aEf2n1p4Y9jdQxVRXasySxKLGk315/uqiKoYJJYJ7IS7jYbLk5MdHkbAD1MjMfL3o22
	 lFh8XL2YwC88yV/44b2TSzSGYwxbrYDDKcJf/pt+UrOTNzboHFOBQ8GgSeLL6jkrqow==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796820052;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=nrIMSHd3yl6j2xY4sw6KZWIg2RL2I5htE+3eVbCWoko=;
	b=gY2JLDSH5zPEiwhoVM8ssnZlJKJx53GotQeFzzxGhXsDusoF7gHhi46TrogOBSOexZyX
	 /jBGwFYVaIGyYxtXaIOroptWK+AonkVyTq/Sz+JEfohJUctFYeKca3x1w8QB7g/hbu+hI
	 QiTa6pfCC8kp9wwJv+Vfg7V4dc2GJrFA5s0GoeqdD4qADgDeza4jKAsjDW3xoXHF82DqC
	 wgDnZXhbZp7BIC1YiyRakripuEIZra0X+QpR+cUv0PQWbyBQXx+7WGCqpbiIbll83oELo
	 Z27G8vbUv4m/yJGDZfRIss8eVNKICQZotdVhCPyRij1Xj7q+zUaRvoBi3sLXblWiYYQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jmL6b7Q2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.53
Received: from mail-yx1-f53.google.com (mail-yx1-f53.google.com [74.125.224.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71FBC606A32D
	for <bpf@vger.kernel.org>; Wed,  9 Dec 2026 12:40:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71FBC606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jmL6b7Q2
Received: by mail-yx1-f53.google.com with SMTP id 956f58d0204a3-67c6a0abc2eso985667d50.0
        for <bpf@vger.kernel.org>; Wed, 09 Dec 2026 04:40:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796820051; cv=none;
        d=google.com; s=arc-20260327;
        b=H2VsUQt6qpZu5wJaLBz0a4s69hX4VRB2o2laHEK802Vl9dyO+9lf18o8iKr7JZfRa5
         wIvVdYo29uf9xlSA+4/ZglSIEooxJmWZ2frkdYB1Kq1i+pedszUQJM/ynMTm6uDXyI4X
         nNNeJGa/Jc8x7AvVygL9X56NKk1JewVA0f1yeUxXNceaiKjw1cUyL0/k01SnyD0QH3eA
         KVCOMmtC7EyqG+lKhSJ1vufew0THMGssjLDidwV6aGewfXZpHag6VCepEU1quQAeN/eo
         Qy1X6QSBrmYBlYC+zFoCOOt56KBQgpAfrEA2ffj5zP9pMh+VmuiMB02y47X/XcX9rtee
         Rc+Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=nrIMSHd3yl6j2xY4sw6KZWIg2RL2I5htE+3eVbCWoko=;
        fh=OmSzay13L941EL/BtnAIFo3crcucakZlysHIKwJM8WU=;
        b=s7yAfBVP7Nq80dQbnWlmDRhqKqyUtUjoqIi2OVCl6tXVOy0Pkj400LdPpvebnqLt8D
         MuzIq6zbVeGaJ9GiKyTESuHmZtcENSYDyeVqjGQEo3+SuxiPc1d+SenyBHNOGTvbmODE
         5aHvhImhQbXbz3LCTbzAdb2S11G0HjwnG+nsPz/Zh2QSXBzX63pOnCECPklM04c/mJ8l
         FRtWreaUTpYhlq8U1Uy6SkPBcu1B2yfJ58Mtp50gQMxcMAaEMZQDoQ/FCFdPwQQV1dLf
         dv4Csc3lWXkj2pQnAKp1YMpQOIvW0Qhvehmu+5DkIwoGZ1V2Uw2zdvFzPUs9PAP6flPW
         2/VQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796820051; x=1797424851; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nrIMSHd3yl6j2xY4sw6KZWIg2RL2I5htE+3eVbCWoko=;
        b=jmL6b7Q2xHVE81NDn8Si+rbIPx4MNwGJdDSj/v4fgu6Zf8sJDTBs5ddpJzVWQm+Q3H
         G4J+h67P/O2yB1XRT5b8D6JlAxv4yr1BlKJDblVVgZ+x1gnAj0fA6EtLRuYf/nSiJsDD
         yuE3r1AigNbibxpZ3PPC+hDbHVQQwcMWqY7EOXPeEwlRhQmMsuP1bNYJ+jquUQfvBk0n
         zs2edwYgjwUv/HcQYnac8MLuKNt70qlh6LPgv6ohANDr9h8BKSjEncKfHvUIjMprywQv
         vacWIYoxrHAHCRdv3qiiOrR0uTP1jpnmhHiMPBgKYitEBCtPlDbSmn9NI66l0HEMEkR+
         saUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796820051; x=1797424851;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nrIMSHd3yl6j2xY4sw6KZWIg2RL2I5htE+3eVbCWoko=;
        b=DZiPFJ7JxQSq000/TGcFR47+y3J0welbrNr+dhsCJVRHEi61aIm+cN2vomaOduii/I
         VrKNltp1a8+oU/8kPoKyRzRKf745OEYkL0V77YVZTLe7YeYcKQld4sV7aUs2z3OE7clf
         SsO5EpHnRlYlPEJdhEMa9MmpL9T2YrDQxC8RVcf8tU1zPbLYi+AW0DbBJMOOd/CCJvFD
         SMKXOMVte54hEltG6R4Hss/Ac+y6WHkBMDxb3jiXWstZCLQqHJQUmAQdZO/M8PYDH4jc
         Z0ptRF3F0WpG4LkMsq/cDVfL0SeDU5/gbsM62+RoXgOVqJc+Nx32sxJei9ZYWlXzKulc
         Oy3A==
X-Forwarded-Encrypted: i=1; AL+hErFSy9Ttekt8utTUtWpnsgPCABfLWxukZXpbjA2wNoBzryBcr0qt+O9NjThHINGo/lXMJfk=@vger.kernel.org
X-Gm-Message-State: APuU4Z8GFvlrNt3UHPVW7DN0IsESvl8A8eTsWA71qCUZlsfV6drK+0cJ
	0WyQrXndTMeYuprHQ6sdKRNbJJ5dsVz8I+l6/Z1noNAdytHZoIioPARJqSzmSKU9in3gh4PFws/
	hPi2MWH93zu1Qpod5NfsGH1vevn3wYRA=
X-Gm-Gg: AZFdTZcsxZPx1kSQx6tl/jcKHG8CSbAlckNZ345vL4VlP0DdkD9iFKO0eYbDCZZuIEz
	yUq6D5bk6DAwITvxlZlb3NGSqn6M1ycddnm/dmNY4QYLVFqG4UK4hkyFFF4COpJzOfe5LuiGzGL
	gQ9Gcd6LhT9bBND4aaNX6TugrAtmllgiyBejssaF1Bj/gnC5Nx8qPbuYgJH50S6GXsZdywrDE7t
	bi7LpG+oVIUTc0PAgMLA34qZulbsw14BvmPaT1Tm1AhztM09dg8oxCP7T2UVzYaEgTHAnj9Oz11
	gHC1pGduX+ctvOuIn03qf8C4PYzYlSPqD8MycLMh6gE2hfbumHKEPAikt1GZXeQ9G9h2GKIhSNU
	tsoeGyUCNDf2N6B39fVN26PyHV62uj9enVsFxqCs0Pz7wSB7mqgDgPihuor9/8sFFgO5wx1Tysz
	uAQFlrjdI6Y6Ft
X-Received: by 2002:a05:690e:1244:b0:67c:55a7:c5f3 with SMTP id
 956f58d0204a3-6802da7663amr779035d50.43.1796820051273; Wed, 09 Dec 2026
 04:40:51 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209022931.120309-1-jiayuan.chen@linux.dev>
In-Reply-To: <20261209022931.120309-1-jiayuan.chen@linux.dev>
From: Yafang Shao <laoar.shao@gmail.com>
Date: Wed, 9 Dec 2026 20:40:14 +0800
X-Gm-Features: Aa3M54o_zi6jwGcjAwr6kG3AT2_xAjt7LOoaZ0bAViyfGDRkXOzHT3gvG2tMRzo
Message-ID: <CALOAHbAVTp24b5_mAvDx5Zc+25LB5GppmAROTMYh2fEm=ggNhA@mail.gmail.com>
Subject: Re: [PATCH bpf-next] bpftool: Fix exit code of "link show" for a
 single link
To: Jiayuan Chen <jiayuan.chen@linux.dev>
Cc: qmo@kernel.org, bpf@vger.kernel.org, Alexei Starovoitov <ast@kernel.org>, 
	Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, 
	Eduard Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>, 
	Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 10:29=E2=80=AFAM Jiayuan Chen <jiayuan.chen@linux.de=
v> wrote:
>
> "bpftool link show id N" and "bpftool link show pinned PATH" print the
> link fine but exit with 255:
>
>   # bpftool link show id 1
>   1: struct_ops  map 4
>   # echo $?
>   255
>
> do_show() ends with "return errno =3D=3D ENOENT ? 0 : -1". That check is
> for the loop over all links, which stops when bpf_link_get_next_id()
> fails with ENOENT. It does not apply to showing a single link, but
> since commit edd7f49bb884 ("bpftool: Show kprobe_multi link info") that
> path jumps to the same exit in order to call kernel_syms_destroy().
>
> Return the result of do_show_link() directly for a single link, and
> call kernel_syms_destroy() there.
>
> Fixes: edd7f49bb884 ("bpftool: Show kprobe_multi link info")
> Signed-off-by: Jiayuan Chen <jiayuan.chen@linux.dev>

Nice catch.

Acked-by: Yafang Shao <laoar.shao@gmail.com>

> ---
>  tools/bpf/bpftool/link.c | 7 ++++---
>  1 file changed, 4 insertions(+), 3 deletions(-)
>
> diff --git a/tools/bpf/bpftool/link.c b/tools/bpf/bpftool/link.c
> index 5cffa2d283b4..546b9e257ce7 100644
> --- a/tools/bpf/bpftool/link.c
> +++ b/tools/bpf/bpftool/link.c
> @@ -1310,8 +1310,10 @@ static int do_show(int argc, char **argv)
>                 fd =3D link_parse_fd(&argc, &argv);
>                 if (fd < 0)
>                         return fd;
> -               do_show_link(fd);
> -               goto out;
> +               err =3D do_show_link(fd);
> +               if (dd.sym_count)
> +                       kernel_syms_destroy(&dd);
> +               return err;
>         }
>
>         if (argc)
> @@ -1350,7 +1352,6 @@ static int do_show(int argc, char **argv)
>         if (show_pinned)
>                 delete_pinned_obj_table(link_table);
>
> -out:
>         if (dd.sym_count)
>                 kernel_syms_destroy(&dd);
>         return errno =3D=3D ENOENT ? 0 : -1;
> --
> 2.43.0
>


--=20
Regards
Yafang
