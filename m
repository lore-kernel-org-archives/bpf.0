Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796766545;
	b=OVAF+7UBJGwncojxIBCUVaWlqgaBimX6L4LJm5F+qGYstPzSGkTjcEbbOg4I93phuTMi
	 nlD7/Rqb7DwanJB5zST9pkAAQc7JOfxbsyGXvg/gC00pNvalFMhDZjrxfSfkY5IcDS+4f
	 s+lDFQbc0M1e+rH8MlpOVN7uJny3da9AjzcbtWs3A6SBM88eawOp0OKjVxEbdVQ3JbkZR
	 OCkhBK2W0RK11Vvz9cjpt6t0BhtexlcqK5xB6eEZu5jZ5HQTl0uMtAO4rZmrGqY3iuqdq
	 KUxTGkwIGsgXa6ILg56Q0F0aW2+2L34C3JPgvaey5ngsd2xmLLztTr5UpxworKnIEHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796766545;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=1eFE9NqJrnKPBAafwxzu1zIrANV9r332XHXi6k+bN3Y=;
	b=yVmy6nQSyEe/9Rez1SjG1YFsGwCnqfJCOm/x1UxrNaiedfRF1GCoaSAxKpJq711IhCDt
	 Rhl+CDFSpveObKuIwr+CL6oItOysOOXzGDl6gpV+o8+uMq5Cu/aKnPeVlfLaeXiO9wyf8
	 s1qRBFwQhD1RtO2gevJFIRCfa6Pd89NF8+p1escjK5eO2PpRx1HUpeKg9UQu4XYKRZ474
	 xQdsVCHcXupSXexlo9cBG7MK07lSgua6hk7wri/sSwseqkAfPor1P9zXUhmudbxE61ao5
	 ndq6wAL1USWQfsknlY157LThjhv+HSpJozTVZE+qWLhz8yNUlZ1QfHH4f3ewVagUbPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Sp03JyFK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C29D606A31D
	for <bpf@vger.kernel.org>; Tue,  8 Dec 2026 21:49:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Sp03JyFK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B43111F0092B;
	Tue,  8 Dec 2026 21:49:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796766544;
	bh=1eFE9NqJrnKPBAafwxzu1zIrANV9r332XHXi6k+bN3Y=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=Sp03JyFKobG4AdRly2xgoMM+h5Q2CcalCi6ueBJZ/QL55yiSrfjQe0+a7NsTCbmTS
	 ftoRQA0Bfrqsb+/GdwXlY0Cb8sGUyUWW0f8gwHb/PF3cfA2DBMjhhHgUrYwyLvk50y
	 PSrNgRZ61dDi7e5HRnMauvP/wj2g0TKtZWO9r5/tTMIPQp5e6sl4wZ8Y79ebf8r7fb
	 NyGhzG3cMymEQbc6dOzhNLXpfsxifE3YmSFSW94TFw5GMFZD2fVyR0878CplFaQRG1
	 Msqh4bvcNUlpbF1Bm9D57iLP0KVo5hgkk7Qc8QiLsB4xnyVwsvWqpW6MxYBlWrgWZs
	 2QzQIYvJdZXWg==
Message-ID: <sashiko-outbox-257554@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next 2/5] libbpf: BPF map create strategy enum
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andrey Grodzovsky" <andrey.grodzovsky@crowdstrike.com>, bpf@vger.kernel.org
In-Reply-To: <20261208212621.1900721-3-andrey.grodzovsky@crowdstrike.com>
References: <20261208212621.1900721-1-andrey.grodzovsky@crowdstrike.com>
 <20261208212621.1900721-3-andrey.grodzovsky@crowdstrike.com>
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
Date: Tue, 08 Dec 2026 21:49:02 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] libbpf: bpf_map__created() stays true for reused maps after
  fd close
- [Medium] libbpf: map setters allow mutating unloaded or disabled
  mmaped maps
- [Low] libbpf: static helper map_create_impl() calls libbpf_err() on
  error returns
--

commit 1acdf7ae918a58b05331fff4ba9bbd6c800e74e7
Author: Andrey Grodzovsky <andrey.grodzovsky@crowdstrike.com>

libbpf: BPF map create strategy enum

This commit replaces bpf_map's boolean autocreate field with a
bpf_map_create_strategy enum and adds bpf_map__set_create_strategy(),
bpf_map__create_strategy(), and bpf_map__created().  It also extracts
single-map creation into map_create_impl() and tracks creation per map
with a created flag.

> diff --git a/tools/lib/bpf/libbpf.c b/tools/lib/bpf/libbpf.c
> index 70f74d0b64597..ea0765801cbb1 100644
> --- a/tools/lib/bpf/libbpf.c
> +++ b/tools/lib/bpf/libbpf.c

[ ... ]

> @@ -5210,22 +5211,41 @@ static int bpf_get_map_info_from_fdinfo(int fd, s=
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

[Severity: Medium]
Can bpf_map__created() still return true after a reused map's fd is
closed?

When prepare or load fails, cleanup closes map->fd and clears map->created
but leaves map->reused set.  Afterward bpf_map__fd() returns -1 while
bpf_map__created() returns true, so validate_map_op() skips its -ENOENT
check and returns -EINVAL with a warning instead.

Because bpf_object_unpin() checks map->reused to avoid unlinking existing
pinned maps, checking (map->created || map->reused) && map->fd >=3D 0 in
bpf_map__created() would keep both behaviors consistent.

[ ... ]

> @@ -5316,7 +5336,7 @@ struct bpf_map *bpf_map__inner_map(struct bpf_map *=
map)
> =20
>  int bpf_map__set_max_entries(struct bpf_map *map, __u32 max_entries)
>  {
> -	if (map_is_created(map))
> +	if (bpf_map__created(map))
>  		return libbpf_err(-EBUSY);
> =20
>  	map->def.max_entries =3D max_entries;

[Severity: Medium]
Can bpf_map__set_max_entries() and bpf_map__set_type() now mutate a map
that still has an active map->mmaped mapping?

In map_create_impl(), a BPF_MAP_TYPE_ARENA map is mmaped into map->mmaped
and obj->arena_data is freed before map->created is set.  If auto-pinning
or a later prepare/load step fails, cleanup clears map->created without
unmapping map->mmaped, so bpf_map__created() returns false.

Changing max_entries or type afterward makes bpf_map__destroy() pass a
wrong length from bpf_map_mmap_sz() to munmap(), which can unmap adjacent
memory or leak part of the mapping.

The same guard relaxation across the eight setters also allows mutating
disabled or unloaded maps (including mmaped internal maps) after prepare
or load instead of returning -EBUSY (or -EINVAL for
bpf_map__set_exclusive_program()).

[ ... ]

> @@ -5858,13 +5878,119 @@ static int map_set_def_max_entries(struct bpf_ma=
p *map)
>  	return 0;
>  }
> =20
> +static int
> +map_create_impl(struct bpf_map *map)
> +{
> +	struct bpf_object *obj =3D map->obj;
> +	int err;
> +	bool retried;
> +
> +	if (map->created)
> +		return 0;
> +
> +	/*
> +	 * A failed creation closes the map's fd (see err_out below), after
> +	 * which the map cannot be created anymore.
> +	 */
> +	if (map->fd < 0)
> +		return libbpf_err(-EBADF);

[ ... ]

> +err_out:
> +	zclose(map->fd);
> +	return libbpf_err(err);
> +}

[Severity: Low]
Should map_create_impl() return -EBADF and err directly instead of calling
libbpf_err()?

map_create_impl() is a static helper, whereas libbpf reserves libbpf_err()
for public LIBBPF_API entry points.  Wrapping errors here sets errno
before caller cleanup in bpf_object__create_maps() finishes, while
bpf_object__prepare() and bpf_object__load() already wrap their returns.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208212621.1900=
721-1-andrey.grodzovsky@crowdstrike.com?part=3D2
