Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796766187;
	b=YFacR82HQxNwAY8efaFkjTMhfchNggWcDjbV3Sxhse9hfpLU4HIEvKncEVvPThDEaGVi
	 jDPJfl4EAhsavI+y8xRtPly87MJDbf0x9f4QB0aYZkcCjon0rnG3MD8r45XWttp893qc/
	 LKQgGNWBUhAxjuhZ0E5kF3vKrYh76jzgVv+653FwN91bEOqWEhLNRfffYGpiIKlMHyaBY
	 Xcf9f3dkFzRdFchKCgf+h7W4Qd/3G0vosIICT3tYy7jZAKYAEgmWQujUPe8t0DTaM5buk
	 bjABwQY+AfjaSnV3PeUEdh0wO7kO7r1SK0pMK4Jopeyoo58qnnTbcfS1+0gLx1Ttvew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796766187;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=YOBrZMgR6q96JAn1TqZwQbhQoBZQD2zbJN07o7m3Gso=;
	b=cfAzK6PpqOgmogYCe5sg/c4Oc8Xt5kh8mVD015x6rFqsH/wsFmfKCaPyp4ccUenAAXdC
	 wks8msROLnLVmjR9o5tpUwWJ3oCACZCuhrqLc5ZUzVvhxd4ab+qrrWHEt+Cw6kvqVfs8b
	 Tt0BnBfORIlLGa3PIhiTPBwnvGBAS8Je1cNYzn43dpD/jeIB5csQavHfBOzTVScNA4Ier
	 hYo7QVVfvbFZzk5chDtrdKaSfYPYcMTSX5p/bZjGURcl+1EP1iObdipu+JljN7HRuraMa
	 A5CHniBvERP7E7F926rlc2WopWsYO6UbMXs48cF0COc0qYbGiJ/4lUEO93+76e3JjIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ev9oWnV8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A8C2606A32D
	for <bpf@vger.kernel.org>; Tue,  8 Dec 2026 21:43:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ev9oWnV8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E7CB51F0092B;
	Tue,  8 Dec 2026 21:43:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796766187;
	bh=YOBrZMgR6q96JAn1TqZwQbhQoBZQD2zbJN07o7m3Gso=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=Ev9oWnV8GRErpcqAhptg5BbMfLzOk7Y22IUmQHfMyyQZDscOy0PIFdkAl66/z6hoo
	 fMdssuzQVZqOixjx+aF7VpPYKyaYlFsE/NksjZQDS42zfhBU0oV0M4w0pYWLjpGnbp
	 HxHO5suQ3PpoAhzauTTTs0qCHayH2yWAE/CAQQ+RUe3f38+Vtf7FyWhI9WKTzLbr/a
	 C2BZIHLUwF+nO7Bqf3o2zzMxEXKRtgkp2xZ+PQXzY+DoSDGBARJtrkm+7d4AcV0j/+
	 9UmAZy5sx74k9IeRjQiNurw3U1uegzREx2VwFv2GX6QQawo702+LvDC9pbWkOYymAO
	 q6Hdkg1Q98seg==
Message-ID: <sashiko-outbox-257545@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next 3/5] libbpf: Populate map-in-map slots after
 all maps are created
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andrey Grodzovsky" <andrey.grodzovsky@crowdstrike.com>, bpf@vger.kernel.org
In-Reply-To: <20261208212621.1900721-4-andrey.grodzovsky@crowdstrike.com>
References: <20261208212621.1900721-1-andrey.grodzovsky@crowdstrike.com>
 <20261208212621.1900721-4-andrey.grodzovsky@crowdstrike.com>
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
Date: Tue, 08 Dec 2026 21:43:06 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] libbpf: auto-pinned map-in-map published before static slots
  are populated
- [Low] libbpf: bpf_object_unload() leaves map->reused set after closing
  map FD
--

commit 5df0952d28adfe85df3b1ddba1303e9e951958b1
Author: Andrey Grodzovsky <andrey.grodzovsky@crowdstrike.com>

libbpf: Populate map-in-map slots after all maps are created

This commit moves static map-in-map slot population out of map_create_impl()
into a separate bpf_object_init_map_in_map_slots() pass after
bpf_object__create_maps() finishes, so outer maps can reference inner maps
that appear later in .maps.

> diff --git a/tools/lib/bpf/libbpf.c b/tools/lib/bpf/libbpf.c
> index ea0765801cbb1..513213908f4c2 100644
> --- a/tools/lib/bpf/libbpf.c
> +++ b/tools/lib/bpf/libbpf.c

[ ... ]

> @@ -5956,11 +5986,6 @@ map_create_impl(struct bpf_map *map)
>  				relocate_arena_ptrs(obj, map);
>  			}
>  		}
> -		if (map->init_slots_sz && map->def.type !=3D BPF_MAP_TYPE_PROG_ARRAY) {
> -			err =3D init_map_in_map_slots(obj, map);
> -			if (err < 0)
> -				goto err_out;
> -		}
>  	}
> =20
>  	if (map->pin_path && !map->pinned) {

[Severity: Medium]
Can removing init_map_in_map_slots() here publish an auto-pinned outer
map-in-map to bpffs before its static slots are populated?

Previously, map_create_impl() populated static slots before calling
bpf_map__pin().  Now bpf_object__create_maps() pins the empty outer map
before bpf_object_init_map_in_map_slots() runs, so a concurrent loader
sharing the pin path can reuse it and skip slot population:

Process A                            Process B
bpf_object__create_maps()
  map_create_impl(outer)
    bpf_map__pin(outer)
                                     bpf_object__create_maps()
                                       bpf_object__reuse_map(outer)
                                         outer->reused =3D true
                                     bpf_object_init_map_in_map_slots()
                                       skip (reused) <-- slots empty
  map_create_impl(next) -> err
  bpf_object_unpin()

Process B loads and runs against an unpopulated outer map, and if Process A
fails on a later map or slot update and rolls back, Process B is left
permanently holding an unlinked, empty map.  Deferring auto-pinning of outer
maps with static slots until after bpf_object_init_map_in_map_slots() would
preserve the previous guarantee.

> @@ -10354,6 +10379,7 @@ static int bpf_object_prepare(struct bpf_object *=
obj, const char *target_btf_pat
>  	err =3D err ? : bpf_object__relocate(obj, obj->btf_custom_path ? : targ=
et_btf_path);
>  	err =3D err ? : bpf_object__sanitize_and_load_btf(obj);
>  	err =3D err ? : bpf_object__create_maps(obj);
> +	err =3D err ? : bpf_object_init_map_in_map_slots(obj);
>  	err =3D err ? : bpf_object_prepare_progs(obj);
> =20
>  	if (err) {

[Severity: Low]
Does bpf_object_unload() on this error path leave map->reused set after
closing map->fd?

tools/lib/bpf/libbpf.c:bpf_object_unload() {
    ...
	for (i =3D 0; i < obj->nr_maps; i++) {
		zclose(obj->maps[i].fd);
		obj->maps[i].created =3D false;
    ...
}

Because bpf_map__created() returns map->created || map->reused (added in
commit "libbpf: BPF map create strategy enum"), reused maps still report
created after a failed prepare or load even though their fd is -1, so
validate_map_op() passes through to syscalls that fail with -EBADF instead
of returning -ENOENT.  Resetting obj->maps[i].reused =3D false in
bpf_object_unload() would keep bpf_map__created() consistent with the
closed fd.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208212621.1900=
721-1-andrey.grodzovsky@crowdstrike.com?part=3D3
