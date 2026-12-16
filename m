Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797426851;
	b=HDnnL5tGkv9C39FfTLCN1/VrHYF22xBUVWMhcMpKs/mvcTbGCI+ccJJnRIl/YXuFrdWL
	 eunPPoPrKiKoYDfAT6IJtF/3/HwCM2OBsgfZ+F51Twoec6mxIBGl+qbB16t/ThzxT15Pt
	 EfCkweTmEF6bd9GrlmDmlFSEq79n6Alqj63XgkxZlFfpNazCzb0gZqh0J//BMk/potpB4
	 SIjttEsAE7LZ2sfXJsc6HruhvNfVm+P3h3aJBiB8xKBtJqs2R5kUINg6BRZVfxP50XK6B
	 1r8GK/n/qLykxCFCwAtuY1bk+3UAobSo+FHd9Gy6ynW8u9o7m7n+Mn69YCQ4C102Mow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797426851;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=L2FdiRLEcLjQkrOEUN1GPEZ5xmH2TzghiA+ldKglS4o=;
	b=snizGBBrM3NTwWS2DNCUwyi3UAG8mawsYXXfYBhRgU8/o/h0qN6KfN9GJe4e6/z3M/iP
	 ewf9j92VwXOzvToi+nGybHD+0sQ+Vu8V7BhcmwOsJQvHy1y7UVQ+Lksyi2TmkQgDbZWNf
	 YeQFTSWTs121KIyl2jImq8lJ3co9Ca9zdiNgIwlxFBQCQEdIZhYD5DVIDstctMpUuYWlF
	 VRMi59g/OkURLm+EiYgzszfAj01et6ze1ZGS/ivMuYH2zqoW/pDkX2OmTlJp5JI5klF9+
	 uJaqaUhwony2HKLUGx0dRE0fAUFwdYjJnd95dGOpEjysvX9AI6Q6jT1xZJvX1IgJbTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HjGIzrfI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38F9E606A31D
	for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 13:14:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HjGIzrfI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B9DB61F00936;
	Wed, 16 Dec 2026 13:14:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797426850;
	bh=L2FdiRLEcLjQkrOEUN1GPEZ5xmH2TzghiA+ldKglS4o=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=HjGIzrfI88brM09xO8zhzCZYBqSrpr4CR+3YCOm+vTu0B+ylM94tKZa1/h1v0AeH9
	 tOvp4YYkHT6pajtI8J7Tp9mlu2alHNpYkB53hfChuujb80J6P8UiNr8kzxq5Sxccrq
	 kzLKs8AlTtR95/8Mqv0Y0dhmpJtRxjM7mFMax467GWhtqOqGw/nXqqIzXR34dUDGcj
	 ulQM3Po4ftvymxaa+JB1W+WWyr7osKBbMHI9c8DqgdDOprFeUHXw6cBRKjYjfKDtlA
	 KqigQAARhQaf2ITKOmyEsC57wcfEy2ie0gboI+xp/6NcPZH4JT/4zcA7ZEsIAgdBv0
	 l9MDpCkekKxEg==
Message-ID: <sashiko-outbox-273055@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v5 4/5] libbpf: Take only functions of a module
 for a module glob
Reply-To: sashiko-reviews@lists.linux.dev
To: "Anton Protopopov" <a.s.protopopov@gmail.com>, bpf@vger.kernel.org
In-Reply-To: <20261216131642.27619-5-a.s.protopopov@gmail.com>
References: <20261216131642.27619-1-a.s.protopopov@gmail.com>
 <20261216131642.27619-5-a.s.protopopov@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 13:14:10 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] libbpf: libbpf_kallsyms_parse() truncates long symbols and drops
  sym_mod
--

commit d4f30f09ed67b6f45842344c8c55c53df91bc4c6
Author: Anton Protopopov <a.s.protopopov@gmail.com>

libbpf: Take only functions of a module for a module glob

This commit updates libbpf_kallsyms_parse() to pass each symbol's module na=
me
to its callback and filters vmlinux BTF functions in
collect_btf_func_ids_by_glob() so a module glob only keeps functions present
in that module's /proc/kallsyms symbols.

> diff --git a/tools/lib/bpf/libbpf.c b/tools/lib/bpf/libbpf.c
> index 84f51ed00fd56..28e6eaeff5e3c 100644
> --- a/tools/lib/bpf/libbpf.c
> +++ b/tools/lib/bpf/libbpf.c

[ ... ]

>  static int libbpf_kallsyms_parse(kallsyms_cb_t cb, void *ctx)
>  {
> -	char sym_type, sym_name[500];
> +	char line[1024], sym_type, sym_name[500], sym_mod[64];
>  	unsigned long long sym_addr;
>  	int ret, err =3D 0;
>  	FILE *f;
> @@ -9758,28 +9759,30 @@ static int libbpf_kallsyms_parse(kallsyms_cb_t cb=
, void *ctx)
>  		return err;
>  	}
> =20
> -	while (true) {
> -		ret =3D fscanf(f, "%llx %c %499s%*[^\n]\n",
> -			     &sym_addr, &sym_type, sym_name);
> -		if (ret =3D=3D EOF && feof(f))
> -			break;
> -		if (ret !=3D 3) {
> +	while (fgets(line, sizeof(line), f)) {
> +		ret =3D sscanf(line, "%llx %c %499s [%63[^]]]",
> +			     &sym_addr, &sym_type, sym_name, sym_mod);
> +		if (ret < 3) {
>  			pr_warn("failed to read kallsyms entry: %d\n", ret);
>  			err =3D -EINVAL;
>  			break;
>  		}
> =20
> -		err =3D cb(sym_addr, sym_type, sym_name, ctx);
> +		err =3D cb(sym_addr, sym_type, sym_name, ret =3D=3D 4 ? sym_mod : NULL=
, ctx);

[Severity: Low]
Can this truncate long symbol names and drop sym_mod as NULL?

KSYM_NAME_LEN is 512, so /proc/kallsyms entries can have symbol names up to
511 characters.  With sym_name[500] and %499s, sscanf() stops mid-symbol for
a 500-to-511-character name, fails to match '[' against the remaining
characters, and returns 3 instead of 4.

libbpf_kallsyms_parse() then passes sym_mod as NULL, causing module_syms_cb=
()
to skip the symbol and collect_btf_func_ids_by_glob() to omit it from a
module glob.  Sizing sym_name to 512 bytes and scanning with %511s would
match KSYM_NAME_LEN.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216131642.2761=
9-1-a.s.protopopov@gmail.com?part=3D4
