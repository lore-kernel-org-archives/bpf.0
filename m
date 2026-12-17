Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797548874;
	b=hVN52U4tTBrXGev6ERFkFMie1ADUiqcz1zDtNde+ywth1jMsjVh8suOtzY2d7eGFBs8S
	 YOqDfx8W8YCI4mFS4mCM3gf/ZmfvwnAqhrPKSWL4eDbKFqn1QIf8PJGVQsgGPtAj6/vTe
	 YAyzJm1y9myPYay8mur7Keothbdk2NZ9Ec+/Lc/38KQEJp5Sb00CENwzx+Hgd+HyMijJr
	 w0w84QUTA6bvUNdGXZO6coEQv9kjx4fBn+Glg+yfCkuUVTK9YwYl0u5G6uV88BGr8/Du+
	 B6SNKknAk2GoBHGu7umny6256tSRRRP22G4HI0cyUEvJpqd18QfOpyjhbLzasCT1t8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797548874;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=TiUxxCfxeCxPhBPeSCuEYPjbGmh2RDw+xxx6zsJdJjA=;
	b=G4rhUgxaWiRoHktIWp3fFTi6Qv/rHNQvKkGq2MStbP+JRQLpkKToVsPF+wJz4NlktPjL
	 wyFm1PaR3FHfzc+puKl2UAUslpygN0rNL1EKTfu0LqZ3gNGMCqWlbxyHXpj0r3b2nHiqt
	 6OFicMZaeHmlG7vXJQ+CT3v5JEhcrBc9rUxPHYuzoizbGBB+sXEdIQv3g/htOs/QB7Cyr
	 GUUK6MwMXpSyzBXLBnGiFjCGouk6CoW5a+gX0WJeQt6xQ4q0Q5EcmmhQT2c9t2H5fdNvq
	 OdDLGgQtQLVOtohKfJOPc3sPbZTSKrsA8tjCZNvpPwsW3qwO2d0RPHmgQTtBbz8Nmlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WQAhh08L;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 163CB606A31D
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 23:07:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WQAhh08L
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9F78E1F000D9;
	Thu, 17 Dec 2026 23:07:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797548873;
	bh=TiUxxCfxeCxPhBPeSCuEYPjbGmh2RDw+xxx6zsJdJjA=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=WQAhh08LPTggLlqL9fARtd3EjtTVWPKCnLYkEbFT+8dilmcCX3d21IKBkxTuVUMgC
	 rdcokvA2aS00hgQVIj1lEGiFVbEHMrYPxFpl6Twq7n3Pk6hqTBZG8FyMHGL2dx1nL5
	 QpBnwSK1b3NasqR8FAzUUywWO+4Fkn+wDrxEJz5E29un9BXrG4tVxugpve4D3PjYkZ
	 WZoIcdExT+B+zww5nBBpZ/nr1dIFbV4hFmXOyK9ovA9n+HXgHlyY3mNZHU4a8DrWF9
	 WqtFCvYfWZ2p3kcd9jfDDmZjwix3HEAsFu92nNd7W96uWgv8pnfiV6le5flpMQepPm
	 QrjOm98LagqUA==
Message-ID: <sashiko-outbox-276361@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v3 4/4] bpftool: Show struct_ops attached to a
 cgroup
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiayuan Chen" <jiayuan.chen@linux.dev>, bpf@vger.kernel.org
In-Reply-To: <20261217225220.14115-5-jiayuan.chen@linux.dev>
References: <20261217225220.14115-1-jiayuan.chen@linux.dev>
 <20261217225220.14115-5-jiayuan.chen@linux.dev>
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
Date: Thu, 17 Dec 2026 23:07:53 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] bpftool: cgroup_has_attached_progs() ignores ENOENT for all
  attach types
- [Low] bpftool: missing map type and prefix checks in
  struct_ops_type_name()
--

commit d94bb906041502571eef1109b96dbfeb05027a97
Author: Jiayuan Chen <jiayuan.chen@linux.dev>

bpftool: Show struct_ops attached to a cgroup

This patch adds BPF_STRUCT_OPS to the list of attach types queried by
"bpftool cgroup show" and "bpftool cgroup tree", and shares the
struct_ops type name helper with struct_ops.c.

> diff --git a/tools/bpf/bpftool/cgroup.c b/tools/bpf/bpftool/cgroup.c
> index fee1a260f6d1a..8710eae9a3d9b 100644
> --- a/tools/bpf/bpftool/cgroup.c
> +++ b/tools/bpf/bpftool/cgroup.c

[ ... ]

> @@ -292,7 +341,8 @@ static int cgroup_has_attached_progs(int cgroup_fd)
>  	for (i =3D 0; i < ARRAY_SIZE(cgroup_attach_types); i++) {
>  		int count =3D count_attached_bpf_progs(cgroup_fd, cgroup_attach_types[=
i]);
> =20
> -		if (count < 0 && errno !=3D EINVAL)
> +		/* 7.4 returns ENOENT for BPF_STRUCT_OPS without a type_id */
> +		if (count < 0 && errno !=3D EINVAL && errno !=3D ENOENT)
>  			return -1;
> =20
>  		if (count > 0) {

[Severity: Low]
Should the ENOENT exemption be scoped to BPF_STRUCT_OPS instead of
applying to every attach type?

If a cgroup is removed or offlined after open(), bpf_prog_query() returns
-ENOENT for all attach types.  Ignoring it across the whole loop causes
cgroup_has_attached_progs() to return 0 instead of -1, so do_show()
silently exits 0 with empty output rather than reporting an error.

[ ... ]

> diff --git a/tools/bpf/bpftool/struct_ops.c b/tools/bpf/bpftool/struct_op=
s.c
> index 05b6d1f85d343..974c15d50789e 100644
> --- a/tools/bpf/bpftool/struct_ops.c
> +++ b/tools/bpf/bpftool/struct_ops.c
> @@ -48,23 +48,30 @@ static const struct btf *get_btf_vmlinux(void)
>  	return btf_vmlinux;
>  }
> =20
> -static const char *get_kern_struct_ops_name(const struct bpf_map_info *i=
nfo)
> +const char *struct_ops_type_name(const struct btf *kern_btf,
> +				 const struct bpf_map_info *info)
>  {
> -	const struct btf *kern_btf;
>  	const struct btf_type *t;
>  	const char *st_ops_name;
> =20
> -	kern_btf =3D get_btf_vmlinux();
>  	if (!kern_btf)
>  		return "<btf_vmlinux_not_found>";
> =20
>  	t =3D btf__type_by_id(kern_btf, info->btf_vmlinux_value_type_id);
> +	if (!t) /* the type is in module BTF */
> +		return "<unknown>";
> +
>  	st_ops_name =3D btf__name_by_offset(kern_btf, t->name_off);
>  	st_ops_name +=3D strlen(STRUCT_OPS_VALUE_PREFIX);
> =20
>  	return st_ops_name;
>  }

[Severity: Low]
Can struct_ops_type_name() read past the NUL terminator in the BTF string
table when info->btf_vmlinux_value_type_id is 0?

Unlike callers in struct_ops.c, show_struct_ops_map() does not verify
info.type =3D=3D BPF_MAP_TYPE_STRUCT_OPS, so a map ID recycled by a
non-struct_ops map between query and lookup arrives here with
btf_vmlinux_value_type_id set to 0.

btf__type_by_id(kern_btf, 0) returns the non-NULL btf_void sentinel with
an empty name, so advancing st_ops_name by strlen(STRUCT_OPS_VALUE_PREFIX)
reads 15 bytes past the NUL terminator into unrelated string table data
(or past the end of the string section).

Checking info.type in show_struct_ops_map() and verifying
btf_vmlinux_value_type_id !=3D 0 plus the STRUCT_OPS_VALUE_PREFIX prefix in
struct_ops_type_name() would prevent this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217225220.1411=
5-1-jiayuan.chen@linux.dev?part=3D4
