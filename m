Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797505685;
	b=Zdw32mHxjvhqGm+CAzZj76wrcQeijoPneXagRiWSUqbNcoxouVw3a3v+lQ1zhIHwXIuO
	 Uuge+q9WF5DvKxmDhXJ0CXapFzNqyqcqejrcmBN7bK+pieYpuvVbeBoLs3A6unghAz9Mn
	 xdP5HMMA9LAxHOG3x9GtCOhFAOiewHzCCdwh9Fm/WCqOcQcKpCgo3b1MKbS37H7lFKpAK
	 BkSLa7sKwBVWKZU+MIfqfHV/NI0JWI1FCjw6YwiFa2OGwSy2SxsGfesmn7LSOFtIlBq+p
	 ROxcgVSdGpQI0+Y6lnYUjz4HmLCKic2YpEHLqzmIVJv/+Cc9QFoEqy3CqZlIxhyEUGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797505685;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=l5M3j4IU/rFmZijaHjaOZzhFqbAMF84LJz/xTfZXpqU=;
	b=a1AtoQ4j5zPPqI6ucat3LgvMSKK/Hq+Q2mK2VARcWtyvK1bSIB+UgLX4nr1mgpv/LEfk
	 zGorFpT01Utra2QphRRCjWhvP4NxTAgW6tWozE6zM8L7P3oXEtcruX1iz5OQO8L9iHGE4
	 n4gCPfv8UVidpUI9umGiLDqozvqSsc/rnNuIm5Od+amB40tklpHZk9NuGY/LuRj+DPpuI
	 o7BoB4fyR6RIvs6JZTN9rV23Ka0sHIzJMC+W8aFvOfeKGpn/vLCbFxIq9KXccVhAlhkyN
	 qMpRl2cIAHgx7TciyDkEK+isUxKhHeMN/sjJlE66m4XefDb2VRVvjUS2LVm8q18FKOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NlSoCauu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEB38606A31D
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 11:08:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NlSoCauu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 525851F00936;
	Thu, 17 Dec 2026 11:08:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797505685;
	bh=l5M3j4IU/rFmZijaHjaOZzhFqbAMF84LJz/xTfZXpqU=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=NlSoCauupFAzhBnW7seQTuU+IoJImASB2Yn1GAj7hXbX3dM7UVHlXYk+a3/TJKfps
	 bGrh36aH/2kds/Yv3pm8nwrcQ+L23JF+Yuu40FnRZHRl4T5ahQ8faoXA+Rd22lGS2o
	 Y1ctgxUOSOaKHnUEjFM81rRyUiDnreAYBIXiVoCLv2MVGDX7JiDk3Jk8lKkeAZGobM
	 jT8w0rHEL0Ez9vl4bvZYOuhA0254wSn0GSOSWEus0OyA/ug8i8YTqDEaGkPkxM8Dlk
	 F1aXEFzbkiKb5s/A48bFVfO7yVgk4jdI1IQHJkybo1q8EVt2R2cMmiBwtYa4WnEwKE
	 1Cj1ER+rwC4OA==
Message-ID: <sashiko-outbox-275101@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v3 2/3] libbpf: Find fd_array_cnt and per-CPU
 data with a narrow BPF token
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mykyta Yatsenko" <mykyta.yatsenko5@gmail.com>, bpf@vger.kernel.org
In-Reply-To: <20261217-token_narrow-v3-2-1a0032f1df47@meta.com>
References: <20261217-token_narrow-v3-0-1a0032f1df47@meta.com>
 <20261217-token_narrow-v3-2-1a0032f1df47@meta.com>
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
Date: Thu, 17 Dec 2026 11:08:04 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] libbpf: false positive FEAT_FD_ARRAY_CNT on security_bpf()
  -EPERM
- [Low] libbpf: probe_percpu_datasec() fails on narrow token without
  BTF_LOAD
--

commit 3765bcffcdfc61c50e54479e43edf01cbcad1265
Author: Mykyta Yatsenko <yatsenko@meta.com>

libbpf: Find fd_array_cnt and per-CPU data with a narrow BPF token

This commit updates the fd_array_cnt and per-CPU data feature probes in
libbpf to handle -EPERM from bpf_prog_load() when using a BPF token that
does not allow BPF_PROG_TYPE_SOCKET_FILTER.

> diff --git a/tools/lib/bpf/features.c b/tools/lib/bpf/features.c
> index 0367fe520a74a..f94a493c01c76 100644
> --- a/tools/lib/bpf/features.c
> +++ b/tools/lib/bpf/features.c
> @@ -111,6 +111,9 @@ static int probe_kern_fd_array_cnt(int token_fd)
>  	prog_opts.fd_array =3D &map;
>  	ret =3D bpf_prog_load(BPF_PROG_TYPE_SOCKET_FILTER, NULL, "GPL", insns, =
insn_cnt, &prog_opts);
>  	close(map);
> +	/* the kernel rejects an unknown attribute before it checks the token */
> +	if (token_fd && ret =3D=3D -EPERM)
> +		return 1;
>  	return probe_fd(ret);
>  }

[Severity: Medium]
Can security_bpf() return -EPERM here before CHECK_ATTR(BPF_PROG_LOAD)
runs?

On kernels before commit 4d3ae294f900 ("bpf: Add fd_array_cnt attribute
for prog_load"), fd_array_cnt sits in union bpf_attr's tail padding, so
bpf_check_uarg_tail_zero() passes.  __sys_bpf() then calls security_bpf()
before bpf_prog_load() runs CHECK_ATTR(BPF_PROG_LOAD).

If an LSM hook denies BPF_PROG_TYPE_SOCKET_FILTER with -EPERM while
allowing the object's actual program type, FEAT_FD_ARRAY_CNT is falsely
cached as supported.  bpf_object__bind_arena() then sets a non-zero
fd_array_cnt on allowed program loads, causing them to fail with -EINVAL.

[ ... ]

> @@ -696,6 +699,32 @@ static int probe_bpf_syscall_common_attrs(int token_=
fd)
>  	return probe_sys_bpf_ext();
>  }
> =20
> +/* PERCPU_ARRAY takes DATASEC as the value only in a kernel with per-CPU=
 data */
> +static int probe_percpu_datasec(int token_fd)
> +{
> +	static const char strs[] =3D "\0.percpu";
> +	__u32 types[] =3D {
> +		/* .percpu DATASEC with no variables */
> +		BTF_TYPE_ENC(1, BTF_INFO_ENC(BTF_KIND_DATASEC, 0, 0), 8),
> +	};
> +	LIBBPF_OPTS(bpf_map_create_opts, opts,
> +		.token_fd =3D token_fd,
> +		.map_flags =3D token_fd ? BPF_F_TOKEN_FD : 0,
> +		.btf_value_type_id =3D 1,
> +	);
> +	int btf_fd, map;
> +
> +	btf_fd =3D libbpf__load_raw_btf((char *)types, sizeof(types),
> +				      strs, sizeof(strs), token_fd);
> +	if (btf_fd < 0)
> +		return 0;

[Severity: Low]
What happens if the narrow BPF token does not delegate BPF_BTF_LOAD?

libbpf__load_raw_btf() fails with -EPERM in bpf_btf_load(), causing
probe_percpu_datasec() to return 0 and cache FEAT_PERCPU_DATA as missing.
bpf_object__create_maps() then disables autocreate on .percpu maps, even
though neither libbpf nor the kernel requires BTF for them.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-token_narr=
ow-v3-0-1a0032f1df47@meta.com?part=3D2
