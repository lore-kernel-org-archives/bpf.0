Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796722382;
	b=pRTEhHIV0mROb0cdqXwjThXtjQPjtDFHVTb4qiuU65rGNyQKr4glfQfBGiIfTY4jzp6Z
	 JX0npu6DOqtDh6EF/rsVupPgIDMaQs5MnbPSV4fDFjBzDHmS+pCYmnYoRZf4oZ7d0LviI
	 OLnhRV19zBjWLq9NisuDhhT1b76WC3q9kUSBnj/MRY2oVKp46zmJ1ESMdaUuAqiWk0Pkp
	 KkccUD9/+s3JBx0F/exb4o1151DJH0moW5ujGqUuBwLACozFBenF3NxzlDeuxfCZpfRlQ
	 aefy/nZfXHqACPMLPEUL1MakZqGb2/xSHQ3fz40b08hy691S0UUn2Oo98a4baFeE5Tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796722382;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=5CVAuN3cQqzTiQ0eN/Ji61qt8dREn89CB609L+nUlME=;
	b=EC/cceyvPedYms+ryZQU06mPv5ISrFGuwpJXfEwMacLbghmlMxNiOg2NboQ8zXimyd9k
	 zK80gHzb1zFV4dNbvNnDqWL68i9Ii6BG2RGZHc+nERay/i5Q9toHeh9EFDo0fKmI6bx6b
	 c2IHroebQvxqTVy/Um5iraX6jEAT+C1iJNNlr8UBDOYio28czsat/qUalcI7qJ8lu1VUC
	 Flhn2eoKaJr5g7cN0a7CVzUw6bwekrvG3gm+dz3/J2ThjvcgKFEfmy0ZGVu4sx9HP4a0V
	 VVowyKtVsZV6i/DX84p1OgPU9TstD5p0Uv6fZBqftbL1VW3xuOdw1z9z1Olq5tkbKQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oPwi+Alp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 108FE606A334
	for <bpf@vger.kernel.org>; Tue,  8 Dec 2026 09:33:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oPwi+Alp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CF3871F00936;
	Tue,  8 Dec 2026 09:33:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796722381;
	bh=5CVAuN3cQqzTiQ0eN/Ji61qt8dREn89CB609L+nUlME=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=oPwi+AlpAR6G8gaYbSnOR+Osp7/aCAaZNpDCcr9YAxDF9m/Y2weEnjSu0zyJgIAGE
	 uMGw+eg/tz2ihemuBT2I9rvBox+GGCLdMqt0Vx6p6rWyJcZpx1mv9k2tK7gl4TWTA7
	 sOsOI1m/13KldOEF5ZafOGZpbVVNiANmOwvScgLpTRiLsIbpkVhDlJSH5ApcMxBcpE
	 R7e1Q5nospQCwLo1cKjrkqMvxd1/JwIwDQnIARgQfEuuCiM9I2uaQBqUyxbj8TUQrp
	 5YT76RRet8I82Vj+I1OxTTZ0jJ+FN1xER3QhdIohYRgBN9d9W8Ecn3GJBzivD2ePuI
	 Qa8hy3V2TPG0g==
Message-ID: <sashiko-outbox-256089@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 bpf-next 4/5] libbpf: Take only functions of a module
 for a module glob
Reply-To: sashiko-reviews@lists.linux.dev
To: "Anton Protopopov" <a.s.protopopov@gmail.com>, bpf@vger.kernel.org
In-Reply-To: <20261208093209.291091-5-a.s.protopopov@gmail.com>
References: <20261208093209.291091-1-a.s.protopopov@gmail.com>
 <20261208093209.291091-5-a.s.protopopov@gmail.com>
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
Date: Tue, 08 Dec 2026 09:33:01 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] libbpf: libbpf_kallsyms_parse() drops module name on 500-511
  byte symbols
--

commit 536542a310edb70f730c69da8405a6ff9671b360
Author: Anton Protopopov <a.s.protopopov@gmail.com>

libbpf: Take only functions of a module for a module glob

This commit filters vmlinux BTF functions matched by a module tracing
multi glob against the module's symbols in /proc/kallsyms, updating
libbpf_kallsyms_parse() to pass the module name to its callback.

> diff --git a/tools/lib/bpf/libbpf.c b/tools/lib/bpf/libbpf.c
> index 558469f621389..868de3577e1f7 100644
> --- a/tools/lib/bpf/libbpf.c
> +++ b/tools/lib/bpf/libbpf.c
> @@ -9730,12 +9730,13 @@ static int bpf_object__sanitize_maps(struct bpf_o=
bject *obj)
>  	return 0;
>  }
> =20
> +/* sym_mod is the name of the module of the symbol, NULL for vmlinux */
>  typedef int (*kallsyms_cb_t)(unsigned long long sym_addr, char sym_type,
> -			     const char *sym_name, void *ctx);
> +			     const char *sym_name, const char *sym_mod, void *ctx);
> =20
>  static int libbpf_kallsyms_parse(kallsyms_cb_t cb, void *ctx)
>  {
> -	char sym_type, sym_name[500];
> +	char line[1024], sym_type, sym_name[500], sym_mod[64];
>  	unsigned long long sym_addr;
>  	int ret, err =3D 0;
>  	FILE *f;
> @@ -9747,28 +9748,30 @@ static int libbpf_kallsyms_parse(kallsyms_cb_t cb=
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
>  		if (err)
>  			break;
>  	}

[Severity: Low]
Can sscanf() drop sym_mod for module symbols between 500 and 511 bytes
long?

The kernel allows symbol names up to KSYM_NAME_LEN (512 bytes including
NUL) in /proc/kallsyms.  For a 500 to 511 byte symbol, %499s stops
mid-token, so '[' fails to match and sscanf() returns 3, passing NULL
for sym_mod.

module_syms_cb() then discards the entry, causing
collect_btf_func_ids_by_glob() to skip that module function when its BTF
FUNC was deduplicated into vmlinux BTF.  Sizing sym_name to 512 bytes
and using %511s would cover the full KSYM_NAME_LEN range.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208093209.2910=
91-1-a.s.protopopov@gmail.com?part=3D4
