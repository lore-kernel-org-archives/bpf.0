Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796753195;
	b=Y6jn9iG2DtE0On/9b1Dq/fW4SXMtayaM10gQLBHeorXQcESbYIkeJZ6OLsasj73dve9H
	 8pSCP02QJqYH3DG46htRsj/BZPI7G7OMSrALmFTDt2gBUECXeX/VKOlmejj1D7Mwa5gTn
	 uFmhNIULn3zQTa/RstAe+QWEXSCWZlYVtmup+5/uYdWGogHTtCsJ+2La7/HgqE6j9yOUx
	 hsZ73GA39zVRf4GuVkEcH6Y+XjiJz+dMTJ9ZeMT20USP+g7+dsaFksdEPSpoWMRlLVAK4
	 rqWS6nCa+42Uqbr+c9mmSRxC9buHYy1ItcP1ADV4+vwRLPiWYJa7nG6IHHvemAR9Yrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796753195;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=uaHhqiDxPS8h3w5AvY1Z0IjqXXG+0PGZ6tEy0Mhi/5Y=;
	b=fiMNRMoSSOkih8Y7Po9fbKmJY23nRY6DZ1NuKHKO4HNc4wwDNwugn/5hS7nO7bHngEZj
	 JsY8QHybzEGGiGpxB4XMvt9LRU0Fz1BHqDWr5s/IHAu/5tQpjhAqxr3/l/R30R/mWBY/F
	 KAOiKGGEAkOfi+T5YlOwcN96yntQUY4ddt2jXcKoXq5PDxxKl3WViCAug8WkB2a1hG3HJ
	 IszBZ5G5hlj64nviMceQy7Bnp0fNiRcvpZE/7oghF7rfJJ+u/ANPvhZhtSf58imebrVL0
	 apX0uxRTRQvhGOd79DuqbFvJqcn3hkm3Q4RJuGasncyFwUFtgZ6F3BY+EHofkmHIjjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hy+Toa7h;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E772D606A31D;
	Tue,  8 Dec 2026 18:06:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hy+Toa7h
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5522E1F0092B;
	Tue,  8 Dec 2026 18:06:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796753194;
	bh=uaHhqiDxPS8h3w5AvY1Z0IjqXXG+0PGZ6tEy0Mhi/5Y=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hy+Toa7hF3r3mVJm3uvGoPVqN/fYu2Juek2Lf1rUMR+gw4wRmEJ5t/czoFkd7EuNu
	 nKLWVmilbc7tfhSQFbCdnfMnfL+E63FtrUsiFmU9begKluigM1+FNtTTWmo/tRKqXn
	 bHdruWMljNFBg1hk5tqo03peKuskNboHbcSHKQ2P0dJcb4uW3zqvlKdY2njy5ekJyJ
	 7YAgz1onZxjUYjic+sKc+p/35tEpe5nYl69wuRg4KlRgEh0bHdj5dfHnT0O9iOcG9o
	 DmCLuWRogHBIC2OG5EynLiAepBCWH85qpF1ZjVGBfA2Uf9+pGvWLQq/AJPs4ME9Puz
	 uktY7Jhzg/a5g==
Message-ID: <sashiko-outbox-257217@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] module: Ignore SHT_NOBITS sections in
 any_section_objs()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Piyus Kedia" <piyus@iiitd.ac.in>, linux-modules@vger.kernel.org, bpf@vger.kernel.org
Cc: "Petr Pavlu" <petr.pavlu@suse.com>
In-Reply-To: <20261208174344.478067-1-piyus@iiitd.ac.in>
References: <20261208174344.478067-1-piyus@iiitd.ac.in>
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
Date: Tue, 08 Dec 2026 18:06:33 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] module: any_section_objs() misses SHT_NULL sections, leaving
  BTF OOB read
--

commit 9079bfd849f13b22b5ad4674d2e6dbb4d9406d21
Author: Piyus Kedia <piyus@iiitd.ac.in>

module: Ignore SHT_NOBITS sections in any_section_objs()

This commit makes any_section_objs() treat SHT_NOBITS sections as missing
so BTF loading does not read from an unvalidated sh_addr and sh_size.

> diff --git a/kernel/module/main.c b/kernel/module/main.c
> index 34e0204ea37c1..3b0e0d191accf 100644
> --- a/kernel/module/main.c
> +++ b/kernel/module/main.c
> @@ -336,6 +336,10 @@ static __maybe_unused void *any_section_objs(const s=
truct load_info *info,
>  {
>  	unsigned int sec =3D find_any_sec(info, name);
> =20
> +	/* A SHT_NOBITS section has no data in the image. */
> +	if (info->sechdrs[sec].sh_type =3D=3D SHT_NOBITS)
> +		sec =3D 0;
> +
>  	/* Section 0 has sh_addr 0 and sh_size 0. */
>  	*num =3D info->sechdrs[sec].sh_size / object_size;
>  	return (void *)info->sechdrs[sec].sh_addr;

[Severity: Medium]
Should this also ignore SHT_NULL sections?

elf_validity_cache_sechdrs() skips validate_section_offset() for both
SHT_NULL and SHT_NOBITS, and rewrite_section_headers() still sets
sh_addr from sh_offset.  A non-zero SHT_NULL .BTF section whose sh_size
exceeds the image still triggers the same vmalloc out-of-bounds read.

Filtering only after find_any_sec() also lets an inactive SHT_NULL or
SHT_NOBITS section shadow a valid later section with the same name.
Skipping both types inside find_any_sec() would handle both issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208174344.4780=
67-1-piyus@iiitd.ac.in?part=3D1
