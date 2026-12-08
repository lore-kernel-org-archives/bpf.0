Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796766156;
	b=4RZFewVSOXSFU0Gs8oqpkMmO5XtfO3qp/a1A5kWf1rwf3aGT81MLtmbvyTw+Btf+6hLn
	 bVz0kvU5re3HosHk2aHaz0GBuv2MuHbP4swc8Z3oEqseWVxBgnySZxKzZ0gBOLFGoiv2C
	 VN8jnWnzkKOq5D9I2B1fww8qsb4TtRETXxefzZrD4aje/LU5/V9+lr/daH0+dI5WS4M8x
	 d8fq2CFGPI7n1+378HjSWG2Dw/un53F21J7en0zWy8ReQdgDWwveyc/VQ3qAe643fIw3r
	 Aw8uI7Tw+J1MDkrSKOiWhccYmBD8y9XOvkbC83vNdmdi5QKoTBtnRp+nw2GQXDTF92g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796766156;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=H18mS1DrbPUMz9HzwW9t6kbme1RtA4ZSVMwbFvp30sw=;
	b=qlW5jNBePxaRDNVt13in8+mReE3tqHx/FQP+1wyksSWDhd9phFYEm51akWSPAcCgu9SD
	 j9hWAngCVugpvIQpogiJxKljKQBcWqRpH8juSG5y+eebUPFFmK6F74+DgwjP3IFWYubgd
	 PrqfJok4FRc0MBVjX6pis+15/K1RKJZtizZuhbfUPzWoDArClhDemIOIwVO5iV7jgbAyy
	 VhS88JmlldJw8ro3Fq292uk2FdbXQepbENbHkaViEunNLBl0etni11cBB6BUl+n/oYa0x
	 Vy7A7pAqUjVY/phdogycHy18zDLScN/0nJP+pv+MnOXeO8zbCluBYd/QIPmPITsNWtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iwcjqPOK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1B92606A31D
	for <bpf@vger.kernel.org>; Tue,  8 Dec 2026 21:42:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iwcjqPOK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 697221F0092B;
	Tue,  8 Dec 2026 21:42:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796766156;
	bh=H18mS1DrbPUMz9HzwW9t6kbme1RtA4ZSVMwbFvp30sw=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=iwcjqPOKUQw5rWlNqNWVFHonhIx6BAS3dlMiwa0EkD8QdnPyaYfJDmkKv/sM57KSW
	 BhiK7wCp/hyaU7S+8EwnKNixYx+LkD147pUcHf9U5or1F25jKefvnVAg+1L29Bzckk
	 jOqBatRfnzs6YUffuhF8eK6xHd8qaV9NgbHGs6EN4PeXY1x8JWcTnG4b/7JRnNl5G9
	 n6WQoGizRoUC3S3PYNQS6qAbT4ONWr2tWa5IxtrDVazQy0fr/qnTjz1Is0z63Lgkxv
	 u1oEImbj5YwZE8xgGRYTnJui0ecOMXUmrntr/PzxqDF4FTPWi++LSJgu47fAWqWJac
	 znbMCyBEzMH0A==
Message-ID: <sashiko-outbox-257543@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next 5/5] selftests/bpf: Cover BPF map create
 strategies and manual creation
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andrey Grodzovsky" <andrey.grodzovsky@crowdstrike.com>, bpf@vger.kernel.org
In-Reply-To: <20261208212621.1900721-6-andrey.grodzovsky@crowdstrike.com>
References: <20261208212621.1900721-1-andrey.grodzovsky@crowdstrike.com>
 <20261208212621.1900721-6-andrey.grodzovsky@crowdstrike.com>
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
Date: Tue, 08 Dec 2026 21:42:35 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] libbpf: bpf_object__pin_maps() leaks auto-pinned MANUAL map
  on conflict
- [Low] libbpf: bpf_map__created() stays true after reused map fd close
--

commit 7c198796139305369ebeba18e4c906d75d7c4010
Author: Andrey Grodzovsky <andrey.grodzovsky@crowdstrike.com>

selftests/bpf: Cover BPF map create strategies and manual creation

This commit adds BPF selftests covering map create strategies and manual map
creation introduced earlier in the series.

> diff --git a/tools/lib/bpf/libbpf.c b/tools/lib/bpf/libbpf.c
> index 4fc5cbdd5a5b3..db6b789960742 100644
> --- a/tools/lib/bpf/libbpf.c
> +++ b/tools/lib/bpf/libbpf.c

[ ... ]

> @@ -5210,22 +5211,64 @@ static int bpf_get_map_info_from_fdinfo(int fd, s=
truct bpf_map_info *info)
>  	return 0;
>  }
> =20
> -static bool map_is_created(const struct bpf_map *map)
> +bool bpf_map__created(const struct bpf_map *map)
>  {
> -	return map->obj->state >=3D OBJ_PREPARED || map->reused;
> +	return map->created || map->reused;
>  }

[Severity: Low]
Can bpf_map__created() stay true after a reused map's fd is closed?

Error unwind in map_create_impl() and bpf_object__create_maps(), as well as
bpf_object_unload(), close map->fd with zclose() and clear map->created, but
leave map->reused set.  If auto-pinning fails on a reused map in
map_create_impl(), bpf_map__fd() returns -1 while bpf_map__created() is tru=
e.

Map helpers such as bpf_map__lookup_elem() then pass the !bpf_map__created()
check in validate_map_op() and issue BPF syscalls on fd -1, failing with
-EBADF instead of -ENOENT.  Checking map->fd >=3D 0 in bpf_map__created() or
clearing map->reused when closing map->fd would keep them consistent.

[ ... ]

> @@ -10664,6 +10872,13 @@ int bpf_object__pin_maps(struct bpf_object *obj,=
 const char *path)
>  			continue;
>  		}
> =20
> +		/* The caller asks for the map to be pinned, so it has to exist. */
> +		if (!bpf_map__created(map)) {
> +			err =3D bpf_map__create(map);
> +			if (err)
> +				goto err_unpin_maps;
> +		}
> +
>  		err =3D bpf_map__pin(map, pin_path);
>  		if (err)
>  			goto err_unpin_maps;

[Severity: Medium]
Does this leak a pinned map on bpffs when a manual map already has a
different pin_path?

If an uncreated manual map has map->pin_path set (for example via
bpf_map__set_pin_path()) and bpf_object__pin_maps() gets a different path,
bpf_map__create() creates and auto-pins it at map->pin_path in
map_create_impl(), before bpf_map__pin() fails with -EINVAL on the conflict.

The err_unpin_maps loop starts at bpf_object__prev_map(obj, map) and skips =
the
failing map itself, leaving the newly created map pinned on bpffs after
bpf_object__pin_maps() returns an error and keeping its kernel memory alive
past bpf_object__close().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208212621.1900=
721-1-andrey.grodzovsky@crowdstrike.com?part=3D5
