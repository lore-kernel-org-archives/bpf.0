Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797364671;
	b=hwTvoN6KeI6fqC+ylIqzxZudcEygeRh7r62Sn9wV+gB8LsTGG/5ygJR4zeeNtiASAUfo
	 GVhVjXlh8OCU1ERC5+vndmvZhCtt6A1uboTx84WBdkllFCwmpXzo1sPOT62KFBQTu5/LD
	 XLBQ6JEOExyjLubmCL1nqqkkIba+dFS2PkdUKNt3PxsaiEzYszGAU+3dHKToXDond4eZ3
	 D1ySevL0gc/Wji6FYUhSixkW2YcP0E05jvK6h/WyMWt6I9gHvn8d/7KXQdU7SR0s2wDLE
	 zOyAI2qR7UnMm2y3giWOck6dxpmqby5pE23PsJiFKk2uPWWy/nngvaa+RXt663QOcpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797364671;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=+qcZfoDeFMSmLqlNV3uLKn38bVAad7TbQ5y91BcfTsk=;
	b=CLVszTSeyVVYBeSlgeSciVH7NxPbXhHBeTp/EFvQZmb5pqmVtu1JNQJA/WZS5bK699oH
	 GJbOiXWdLz146UnjHcFFiS7GfV0kjkNEiWvnNXwtcvDg5avemMKTOcTr9w+SE9geSC+Ks
	 Q6zn92UBOWFQS5dG95qFGatQtQ8OxhuGT2Yv2I1pTX37ycqAJb3awFXr802dugi7JEw3M
	 Z9W3akg/aDDl7YwfzTZ24rfOv/pEMX8tH+fDl2z5wmUcb73D9c45Aakr9vb1scTuApi0J
	 JVLHeoHAFuiQyeE44IGi/wHZwoDDnKN45X4O9/IHNyra9aBp4hGZv3uMFDF+BZ/RD7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EgXwfMIl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35044606A31D
	for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 19:57:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EgXwfMIl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F027F1F00936;
	Tue, 15 Dec 2026 19:57:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797364671;
	bh=+qcZfoDeFMSmLqlNV3uLKn38bVAad7TbQ5y91BcfTsk=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=EgXwfMIlxrRGGZ/JjgX9H9emX2R+7c30GrOjZxT+Xm2lsr6UGxDVfwtMbvCA2tmia
	 ELLF9jtGx8+HCbmsuv5aBk2Hwg8ytwI0y3XbbsGlbCfBSO51lGnaV4wF/nJi3g7+JS
	 n86NxHpwN4dSry3ythI7S2rmftwvCXq7YmiJjtkDGVRt8GGUyyrQ+KjmDjq8TEYsWa
	 o2JZR4Zp/YDcM0BOiK6mbN/MWaDq/Jhrp3FPuxY+dQU6E6VJ4dR1TrGp1KdXMiIv6b
	 rbDtbM+WGx7C6SWrzaraB9ZUpXukpG3nNZiFLiHP0ZREX2rexR+vi8nvB2Z1vKg8TU
	 U9imZEh6uZe2A==
Message-ID: <sashiko-outbox-271409@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next] libbpf: Fix double munmap() of vmlinux BTF on
 a parse error
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mykyta Yatsenko" <mykyta.yatsenko5@gmail.com>, bpf@vger.kernel.org
In-Reply-To: <20261215-btf_mmap_munmap-v1-1-a0cfc7d929a6@meta.com>
References: <20261215-btf_mmap_munmap-v1-1-a0cfc7d929a6@meta.com>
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
Date: Tue, 15 Dec 2026 19:57:50 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] libbpf: btf_new() clearing raw_data breaks pre-7.1 stable
  backports
--

commit bf9f13ab8b272ae5f72576d15b20eeedbb41b898
Author: Mykyta Yatsenko <yatsenko@meta.com>

libbpf: Fix double munmap() of vmlinux BTF on a parse error

This commit clears btf->raw_data and btf->raw_data_is_mmap on error in
btf_new() so btf__free() skips munmap() and leaves unmapping to the
caller.

> diff --git a/tools/lib/bpf/btf.c b/tools/lib/bpf/btf.c
> index 189d0496db3b1..bd0c69eb0a500 100644
> --- a/tools/lib/bpf/btf.c
> +++ b/tools/lib/bpf/btf.c
> @@ -1409,6 +1409,11 @@ static struct btf *btf_new(const void *data, __u32=
 size, struct btf *base_btf, b
> =20
>  done:
>  	if (err) {
> +		/* the caller unmaps mmap()-ed data on error */
> +		if (is_mmap) {
> +			btf->raw_data =3D NULL;
> +			btf->raw_data_is_mmap =3D false;
> +		}
>  		btf__free(btf);
>  		return ERR_PTR(err);
>  	}

[Severity: Medium]
Will clearing btf->raw_data here break stable backports?

With Fixes: 3c0421c93ce4 ("libbpf: Use mmap to parse vmlinux BTF from
sysfs"), this patch will be backported to kernels prior to commit
087f3964f4b3 ("libbpf: Support layout section handling in BTF"), such as
v6.18.y, where it applies and compiles cleanly.

On those trees, btf_is_modifiable() checks (void *)btf->hdr !=3D
btf->raw_data.  Setting btf->raw_data to NULL while btf->hdr still
points to the mmap()-ed buffer makes btf__free() call free(btf->hdr)
and free(btf->types_data) on mmap()-ed memory on any parse error.

Having btf_new() take ownership of the mapping unconditionally (calling
munmap() if calloc() fails) and dropping the munmap() on error in
btf_parse_raw_mmap() would work safely on both mainline and older stable
trees.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-btf_mmap_m=
unmap-v1-1-a0cfc7d929a6@meta.com?part=3D1
