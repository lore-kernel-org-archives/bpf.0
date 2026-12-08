Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796766604;
	b=InipqCjCAQbQRU0jo5YpzvNUppxijrFrV+pbdlfeoFh5Nwtm76/W6kIBfASfb28B1SO0
	 ThsUnOgZVBQi+OK9GcnBRWg0hs5v9Dwy0v5m/IgtuVFmEhQ96ULd9mZ2zvzh8/PbG9Fq4
	 AiA0pRlx7ai66tcvMYuOVlS+nRZkQ6fMxiFiU88ZmbDTd0Nn9SXS8kiptQwhJ3ed3RoWq
	 0Mvfhx5Ak99dDbBpEjoEnhEmhahM9taAdYn8cB2HCb+KbCaMuYOQGgLvRFc763N7saEvt
	 c1vaDI1wOdth7r2Vpju2IuaRvN4PshflunfovVkJSU6lI/N/24FwZWdacK94w4tsTFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796766604;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=EZ76PgM8rm9KmMfWiU9fMu5XpKIdfwzQNPoKIpU9+08=;
	b=LdUsLn0FFcJfNnALIU74IjtaSKf4TckDUcggL8cn6l3zHf6f8mmzbwtg/xhT/8kWEsxq
	 His1jvDU3uwjgP6n9Y6fabJOCbjepqNejkxxBZprj2qevvaRAnYlVasWZL4NfJCgevjx3
	 Op5o7NT4NtWTWLd4wSq64Dx3ZZ3L+s7wahiBSBG6lbf+tUKu9roZGi9W+cRa0v57zCnyc
	 1dfVGFIH5uOcoHNaFYcWseokF6porBaHhQH6LPoMJzHW97x2QPIXO5RPdF2h6zZ2L6116
	 B9MSfss9HAi78bpiVITAhLsumoSKT9xI7WXHBqeVrcopqMuFzAWErmNg0bjm3RZYNFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EOa6of5F;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B980606A31D
	for <bpf@vger.kernel.org>; Tue,  8 Dec 2026 21:50:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EOa6of5F
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2F3E31F0092B;
	Tue,  8 Dec 2026 21:50:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796766604;
	bh=EZ76PgM8rm9KmMfWiU9fMu5XpKIdfwzQNPoKIpU9+08=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=EOa6of5FHF9wn8+dK8xuKsA7bD/VLo6p+nhESWHygIrsos3ujkx0P5IPOwQrAoknY
	 DkZ89n9H4xst6OhMnwX8CUd9P4IUBqvBv+p3HyvtFUNZOZE9+mKv2Vv/WbYlOIuRi2
	 0Xx9nSyFhIJYTiNKKUrBg6PJgmvk6CG0Xsl2m78GOahV/oa3f3KiohDixGPXrDVlOq
	 Isni7t3mAyAEUyNX2L6x7+slJdKUC/ZQxBi8KBxg4tXbxGe8T6ToiFTgsFYr5FoEMS
	 feamuzrP1idvfUeogcvCyp2rCQ+SJQJCko9R6Alc9RFZoxpognOPFANW3j2UZz1weQ
	 ii7cu6TE4+kTQ==
Message-ID: <sashiko-outbox-257555@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next 4/5] libbpf: BPF maps manual creation
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andrey Grodzovsky" <andrey.grodzovsky@crowdstrike.com>, bpf@vger.kernel.org
In-Reply-To: <20261208212621.1900721-5-andrey.grodzovsky@crowdstrike.com>
References: <20261208212621.1900721-1-andrey.grodzovsky@crowdstrike.com>
 <20261208212621.1900721-5-andrey.grodzovsky@crowdstrike.com>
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
Date: Tue, 08 Dec 2026 21:50:03 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] libbpf: bypass libbpf_err() in bpf_map__create() and
  bpf_map__pin()
- [Medium] libbpf: leaked bpffs pin on error in bpf_object__pin_maps()
- [Medium] libbpf: bpf_map__created() stays true after closing reused
  map FD
- [Medium] libbpf: map_create_impl() runs reuse/auto-pin on
  already-reused MANUAL maps
- [Low] libbpf: bpf_program__clone() creates MANUAL maps before
  validation
--

commit 8ed3c094822e6bfeff27e93df819d676299fa20a
Author: Slava Imameev <slava.imameev@crowdstrike.com>

libbpf: BPF maps manual creation

This patch adds BPF_MAP_CREATE_STRATEGY_MANUAL for BPF maps so libbpf defers
creating them until a referencing program is loaded, bpf_map__create() is
called, or bpf_object__pin_maps() pins them.

> diff --git a/tools/lib/bpf/libbpf.c b/tools/lib/bpf/libbpf.c
> index 513213908f4c2..db6b789960742 100644
> --- a/tools/lib/bpf/libbpf.c
> +++ b/tools/lib/bpf/libbpf.c

[ ... ]

> @@ -6010,6 +6035,67 @@ map_create_impl(struct bpf_map *map)
>  	return libbpf_err(err);
>  }

[Severity: Medium]
Can bpf_map__created() stay true after map_create_impl() closes a reused
map's fd on failure?

On the err_out path, map_create_impl() calls zclose(map->fd) (and
bpf_object__create_maps() and bpf_object_unload() similarly clear created
without clearing reused), leaving map->fd at -1 while map->reused remains
true.  Because bpf_map__created() returns map->created || map->reused, a
manual map reused with bpf_map__reuse_fd() that later fails in
map_create_impl() still reports as created while bpf_map__fd() returns -1.
Subsequent bpf_map__create() calls then return -EBADF instead of 0, and
bpf_object__pin_maps() skips creation and fails in bpf_map__pin() with
-EINVAL.

Checking (map->created || map->reused) && map->fd >=3D 0 in bpf_map__create=
d()
preserves map->reused for bpf_object_unpin() while ensuring closed maps do
not report as created.

> +int bpf_map__create(struct bpf_map *map)
> +{

[ ... ]

> +	return map_create_impl(map);
> +}

[Severity: Medium]
Should bpf_map__create() and bpf_map__pin() wrap their calls to
map_create_impl() and map_pin_impl() in libbpf_err() instead of calling
libbpf_err() inside those static helpers?

Public libbpf API functions are expected to apply libbpf_err() on their own
return statements while internal helpers return plain negative error codes.
Leaving libbpf_err() inside map_pin_impl() also clobbers thread-local errno
during internal control flow, for example when map_create_impl() recovers
from -EEXIST on its auto-pin retry path and still succeeds.

[ ... ]

> @@ -10748,6 +10872,13 @@ int bpf_object__pin_maps(struct bpf_object *obj,=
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
Can this leak a bpffs pin when bpf_object__pin_maps() fails with a path
mismatch?

When bpf_object__pin_maps(obj, dir) is called on an uncreated manual map
that already has a different map->pin_path (such as from LIBBPF_PIN_BY_NAME
or bpf_map__set_pin_path()), bpf_map__create() runs first and
map_create_impl() auto-pins the map at map->pin_path.  bpf_map__pin() then
rejects the mismatch with -EINVAL and jumps to err_unpin_maps, whose loop
starts at bpf_object__prev_map(obj, map) and skips the current map, leaving
the new pin file behind on bpffs.

Checking pin_path against map->pin_path before calling bpf_map__create()
would avoid creating and auto-pinning the map on a conflicting path.

[ ... ]

> @@ -11322,6 +11453,40 @@ __u32 bpf_program__line_info_cnt(const struct bp=
f_program *prog)
>  	return prog->line_info_cnt;
>  }

[ ... ]

> +static int bpf_program_create_maps(struct bpf_program *prog)
> +{
> +	struct bpf_object *obj =3D prog->obj;
> +	int i, err;
> +
> +	for (i =3D 0; i < prog->nr_reloc; i++) {
> +		struct reloc_desc *relo =3D &prog->reloc_desc[i];
> +		struct bpf_map *map;
> +
> +		if (relo->type !=3D RELO_LD64 && relo->type !=3D RELO_DATA)
> +			continue;
> +
> +		map =3D &obj->maps[relo->map_idx];
> +		if (map->create_strategy !=3D BPF_MAP_CREATE_STRATEGY_MANUAL)
> +			continue;
> +
> +		err =3D map_create_impl(map);
> +		if (err) {
> +			pr_warn("prog '%s': failed to create map '%s': %s\n",
> +				prog->name, map->name, errstr(err));
> +			return err;
> +		}
> +	}
> +
> +	return 0;
> +}

[Severity: Medium]
What happens here when a manual map was already reused via
bpf_map__reuse_fd()?

bpf_map__reuse_fd() sets map->reused =3D true while leaving map->created =3D
false, and map_create_impl() only short-circuits on if (map->created).  If
such a map is pinned after bpf_object__prepare() and a referencing program
is then loaded (or bpf_map__create() is called), map_create_impl() still
calls bpf_object__reuse_map(map).

For a reused BPF_MAP_TYPE_DEVMAP or BPF_MAP_TYPE_DEVMAP_HASH,
bpf_map__reuse_fd() copies BPF_F_RDONLY_PROG from the kernel into
map->def.map_flags, whereas map_is_reuse_compat() clears BPF_F_RDONLY_PROG
from map_info.map_flags before comparing, so bpf_object__reuse_map() always
fails with -EINVAL and map_create_impl() closes map->fd.  For other map
types, bpf_object__reuse_map() can silently replace the explicitly reused
fd if another map exists at map->pin_path, and if the map was explicitly
unpinned with bpf_map__unpin(), map_create_impl() unexpectedly re-pins it.

[ ... ]

> @@ -11340,6 +11505,10 @@ int bpf_program__clone(struct bpf_program *prog,=
 const struct bpf_prog_load_opts
>  	if (obj->state < OBJ_PREPARED)
>  		return libbpf_err(-EINVAL);
> =20
> +	err =3D bpf_program_create_maps(prog);
> +	if (err)
> +		return libbpf_err(err);

[Severity: Low]
Should bpf_program_create_maps() run after bpf_program__clone() finishes
validating its inputs?

Calling it here creates (and auto-pins, or permanently poisons on failure)
the program's manual maps before opts validation checks the func_info and
line_info triples and returns -EINVAL.  Unlike bpf_program__load(),
bpf_program__clone() also does not reject disabled programs or subprograms,
which still retain their reloc_desc after bpf_object__prepare(), so calling
it on one creates any manual maps it references even though the program was
never relocated.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208212621.1900=
721-1-andrey.grodzovsky@crowdstrike.com?part=3D4
