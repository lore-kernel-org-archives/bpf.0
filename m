Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797353935;
	b=IwxHSB+4fGO6c1UZeZnKj2ppz7vfiKvVvESqICaPKi2ptUTmPUVgo3IXk7z7a9ThfJU5
	 r/KAVvJKFylM086IX0l+zUg/3Z4Qc4/fopphsbE/uWdrOZaeniszauQ091QQrePJX0Hbp
	 I3BSe7EFVim4XjgqoNDMlYycWiTajfoe+ZmfJ0aDwIFglOzQES7rK7A9DJoJK3xAK0dFn
	 SEVo+z6g53cOFioC6N7iyp2XdVr3Q9uX+CUghBe49UGe6xBoLB6aNrDfK4CKv50bIgUuO
	 lpwTIfs3EBRd1bSoRAWUnhxbxYB7eu1y/kt54AMXHNvb7KngkSwJzQl/SYov1aU9nuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797353935;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=8lpABDWXli0J/CWeN+TCqBhUgKFXr+0FeyC43twSmAs=;
	b=SrCV+tg13xy8b2qAmqp4ufoxQaO96WaKMH4QzkL37snczCMWjlJMdMxduG/VsiSwOLdO
	 z9ayMGzA2F+EWNFXYZ5p23Ugrse7uymzWisPJwuKcxbC2nSLvipLAYdHXeywRfyXwxC6S
	 /7snrXN8HLB1Z31PJvyC9v8M6Dujse/jiluRlOdTGkgEVQHuPiO46zA8Bc3dGAqqzSIaL
	 Nr098gfhsmjggH6LCM7z8PsgC1aVmD7FTaIUTaipdBV0Q6G/hYk+HAlsJ6QhNn5Nr50Z/
	 hBNjcmZeyOTc1wQTnlWjEsqNOOW/mheMtkPZTIsNF6rc+hmeV/BhSu/kd+60hvBT9rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U2L7AWaT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4B6D606A31D
	for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 16:58:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U2L7AWaT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2EB971F00936;
	Tue, 15 Dec 2026 16:58:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797353935;
	bh=8lpABDWXli0J/CWeN+TCqBhUgKFXr+0FeyC43twSmAs=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=U2L7AWaTiB6/b+gwGMpcXuING+5GEnvrWntT060UC8dLZSfvI/yXa6Kk9xwzHiH/R
	 Jz7oVgH1aN62lhv0oyo56CryxQdJdgifhkIlfOS9cI9Mn3f4CXRZymj2eCgzu67KRk
	 mJ4zYe5b+MGZnAOiAVvIHN87/Hb2zugq7vepdhbqwcqxFECLAsOEEmLSKydo0wqEEk
	 ITtNaUKbGodMpBEA1hPaKWcCU0jCbNUsiXIZ+UhuhPtQR3oGdz3AzJs+15aNaHXW6O
	 6mEsMihoaQTPcKmUW20N0kCykp4LNzy6SjsvKg+ITDyXjhp1oxf3eZ9Mze4Jg2NKhQ
	 rIyvWP5R/YeXg==
Message-ID: <sashiko-outbox-271125@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next 2/4] libbpf: Do not probe features that are
 older than BPF tokens
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mykyta Yatsenko" <mykyta.yatsenko5@gmail.com>, bpf@vger.kernel.org
In-Reply-To: <20261215-token_narrow-v1-2-be792d64622b@meta.com>
References: <20261215-token_narrow-v1-0-be792d64622b@meta.com>
 <20261215-token_narrow-v1-2-be792d64622b@meta.com>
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
Date: Tue, 15 Dec 2026 16:58:54 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] libbpf: FEAT_PROG_BIND_MAP skips ARRAY map check and binds
  placeholder fd
- [Low] libbpf: bpf_map_create() and bpf_prog_load() check token_fd
  instead of flag
--

commit fd41b8c50f1fc21663f40963984ffaac0f9d55ea
Author: Mykyta Yatsenko <yatsenko@meta.com>

libbpf: Do not probe features that are older than BPF tokens

This commit skips probing kernel features older than BPF tokens when a
token is present, checking map type support when needed, and allows
bpf_map_create() and bpf_prog_load() to pass names when using a token.

> diff --git a/tools/lib/bpf/bpf.c b/tools/lib/bpf/bpf.c
> index 363e997b327a5..0091514e608ae 100644
> --- a/tools/lib/bpf/bpf.c
> +++ b/tools/lib/bpf/bpf.c
> @@ -277,7 +277,7 @@ int bpf_map_create(enum bpf_map_type map_type,
>  		return libbpf_err(-EINVAL);
> =20
>  	attr.map_type =3D map_type;
> -	if (map_name && feat_supported(NULL, FEAT_PROG_NAME))
> +	if (map_name && (OPTS_GET(opts, token_fd, 0) || feat_supported(NULL, FE=
AT_PROG_NAME)))
>  		libbpf_strlcpy(attr.map_name, map_name, sizeof(attr.map_name));
>  	attr.key_size =3D key_size;
>  	attr.value_size =3D value_size;
> @@ -365,7 +365,7 @@ int bpf_prog_load(enum bpf_prog_type prog_type,
>  	attr.kern_version =3D OPTS_GET(opts, kern_version, 0);
>  	attr.prog_token_fd =3D OPTS_GET(opts, token_fd, 0);
> =20
> -	if (prog_name && feat_supported(NULL, FEAT_PROG_NAME))
> +	if (prog_name && (attr.prog_token_fd || feat_supported(NULL, FEAT_PROG_=
NAME)))
>  		libbpf_strlcpy(attr.prog_name, prog_name, sizeof(attr.prog_name));
>  	attr.license =3D ptr_to_u64(license);

[Severity: Low]
Should these checks test BPF_F_TOKEN_FD in map_flags and prog_flags instead
of a non-zero token_fd?

The kernel checks BPF_F_TOKEN_FD in map_create() and bpf_prog_alloc_attr()
so that fd 0 is a valid token descriptor.  If an unprivileged caller passes
a token on fd 0, this falls back to the tokenless global FEAT_PROG_NAME
probe, caches FEAT_PROG_NAME as missing, and silently drops the name.

> diff --git a/tools/lib/bpf/features.c b/tools/lib/bpf/features.c
> index adb5d2e7fdfa2..639c2c2ef79da 100644
> --- a/tools/lib/bpf/features.c
> +++ b/tools/lib/bpf/features.c

[ ... ]

> @@ -760,12 +766,15 @@ static struct kern_feature_desc {
>  	[FEAT_EXP_ATTACH_TYPE] =3D {
>  		"BPF_PROG_LOAD expected_attach_type attribute",
>  		probe_kern_exp_attach_type,
> +		.pre_token =3D true,
>  	},
>  	[FEAT_PROBE_READ_KERN] =3D {
>  		"bpf_probe_read_kernel() helper", probe_kern_probe_read_kernel,
> +		.pre_token =3D true,
>  	},
>  	[FEAT_PROG_BIND_MAP] =3D {
>  		"BPF_PROG_BIND_MAP support", probe_prog_bind_map,
> +		.pre_token =3D true,
>  	},

[Severity: Low]
Does FEAT_PROG_BIND_MAP also need .map_type =3D BPF_MAP_TYPE_ARRAY?

When loading an object with a .rodata section under a token that denies
BPF_MAP_TYPE_ARRAY, bpf_object__create_maps() skips creating the .rodata
map because FEAT_GLOBAL_DATA fails, leaving map->fd as a placeholder memfd
while obj->has_rodata stays true.

Previously, probe_prog_bind_map() also failed under that token.  Now
kernel_supports(obj, FEAT_PROG_BIND_MAP) returns true, so
bpf_object__bind_rodata() calls bpf_prog_bind_map() on the placeholder
memfd for every loaded program, failing with -EINVAL and logging warnings.

Setting .map_type =3D BPF_MAP_TYPE_ARRAY here (and skipping !map->autocreate
maps in bpf_object__bind_rodata()) would avoid binding uncreated maps.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-token_narr=
ow-v1-0-be792d64622b@meta.com?part=3D2
