Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797424415;
	b=UtnL7WLHFsYQ6CLJHEtYO+R6OiqQUt39HEpYYmxnbjqugMYMdQKKz11gCyK+/SDrQyum
	 GOJY1WzHlLfp52vKoGZmKwRYycQ4jLYb47Bn6oceaD9X4YSYVNfxFvQRBo17wPv8awX0n
	 BP+tbPXw4QMATgavQY6rBItwGGMYl9LsUVXVtFt2/EXtEGGN1VNl4W97xy/FzDo7efZcK
	 AonOBnrUmsSWBkP1QC3KBj+ruZKSYK6/nA/lyFtxTf/nN9DyYiSXLyZc0CBk0eawE6aHG
	 dgAeSgxFSMPtyVeZXwwFIuPpBc7zWRcnBnZCYCemNye/0g6DqIo009hezMywSDBX+GQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797424415;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=X+YEFWcQm37qzyrjLBjNLJaniCKbymtN63hl0cC/xYI=;
	b=s46xe36c5NiNAqZZao9XBQi0pubJ0r8XZo5slbJjTJkgEwjiJOqiL0MpzJoDSBhrcMCd
	 KAKM4hyuSFllhehueC+QizxV2/CBwxlkqZkerwrCzuKIBy/aesSPqRER2VuNyFES6ziCG
	 cX6C5fU6c6kTQBXSKrzRRVRs80FJD+EnSieq9aPzynjiv7bnzQQzaL/sRWuRsTfgT4TZE
	 mdB+uh2gwtB5PskJA7/KSN6CQQhreCPoSUwRJIMsI9skCL98MLLChlCDx3JHZeve2ESvK
	 B2KoVrORRyI+y/uU79eGidwqK5bdVTamc8Ij+VKLKVQXT6m7zLRMwBT2/FF1t7vxWnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PqYpxHGj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99C54606A31D
	for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 12:33:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PqYpxHGj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 27A141F00936;
	Wed, 16 Dec 2026 12:33:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797424415;
	bh=X+YEFWcQm37qzyrjLBjNLJaniCKbymtN63hl0cC/xYI=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=PqYpxHGj8PIQhCkk/B0kMKB5Gx6cla+RbuViC7WRwzVjCer2puDYpD1ulOD/m1khs
	 3BkiNGJUqrDde0XIWRwo2uo+aMYZYJfluQ7TWcMY8aUN3mdVDFjey40DvM59+HPmJB
	 JHkFrdsL4VxonTiTIiyIDCX5udE+FWL4pfjOeH/G7EMDwWTZySmCO8w9K03pHrG9zz
	 c/ac4Dp8ia3OFnuGpRTrd8oiH9vuegx3Z4VPZUkAAHqcPPC3OTzf7j9G3Kzjp1jD2n
	 DeDNaM7yNRzxoXh2y2b8U4uzQcnUGwPDiAVUReoxhZob7qkHpLgxzoGdges6UZH0yk
	 zfWNIK6tovxrA==
Message-ID: <sashiko-outbox-273017@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v2 3/4] libbpf: Check enum bpf_features when a
 feature probe fails with -EPERM
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mykyta Yatsenko" <mykyta.yatsenko5@gmail.com>, bpf@vger.kernel.org
In-Reply-To: <20261216-token_narrow-v2-3-fdee7a31c2ae@meta.com>
References: <20261216-token_narrow-v2-0-fdee7a31c2ae@meta.com>
 <20261216-token_narrow-v2-3-fdee7a31c2ae@meta.com>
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
Date: Wed, 16 Dec 2026 12:33:34 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] libbpf: false-positive FEAT_PERCPU_DATA via BTF fallback in
  feat_probe_token()
- [Low] libbpf: concurrent feat_in_kern_enum() calls can clobber cached
  features
--

commit f2cfa3b1cd2a190da82dee98d9097ca731b8256f
Author: Mykyta Yatsenko <yatsenko@meta.com>

libbpf: Check enum bpf_features when a feature probe fails with -EPERM

This commit falls back to checking enum bpf_features in vmlinux BTF when
a post-token feature probe fails with -EPERM under a BPF token, caching
the parsed enum results in a process-wide static array.

> diff --git a/tools/lib/bpf/features.c b/tools/lib/bpf/features.c
> index 658676dd75b0f..9249817cb75f5 100644
> --- a/tools/lib/bpf/features.c
> +++ b/tools/lib/bpf/features.c

[ ... ]

> @@ -829,15 +845,74 @@ static struct kern_feature_desc {
>  	},
>  	[FEAT_PERCPU_DATA] =3D {
>  		"kernel supports percpu data", probe_kern_percpu_data,
> +		.kern_enum =3D "BPF_FEAT_PERCPU_DATA",
>  	},

[Severity: Medium]
Can this cause FEAT_PERCPU_DATA to report a false positive on kernels
without per-CPU JIT support?

BPF_FEAT_PERCPU_DATA is emitted unconditionally in enum bpf_features in
kernel/bpf/verifier.c.  Per-CPU global data, however, requires both
bpf_jit_supports_percpu_insn() in percpu_array_map_direct_value_addr()
and runtime BPF JIT enablement (prog->jit_required in do_misc_fixups()).

With a token that allows BPF_MAP_TYPE_PERCPU_ARRAY but denies
BPF_PROG_TYPE_SOCKET_FILTER, bpf_prog_load() fails with -EPERM before
the verifier checks JIT support.  feat_probe_token() then falls back to
feat_in_kern_enum() and caches FEAT_SUPPORTED.

On a kernel without bpf_jit_supports_percpu_insn() or with
net.core.bpf_jit_enable=3D0, bpf_object__create_maps() then leaves
map->autocreate set and creates and populates the internal .percpu map
even though per-CPU data is unsupported.

[ ... ]

> +/* Check if the kernel lists a feature in enum bpf_features of its BTF */
> +static bool feat_in_kern_enum(enum kern_feature_id feat_id)
> +{
> +	static enum kern_feature_result res[__FEAT_CNT];
> +	const struct btf_type *t;
> +	struct btf *btf;
> +	bool found;
> +	int i;
> +
> +	if (READ_ONCE(res[feat_id]) !=3D FEAT_UNKNOWN)
> +		return READ_ONCE(res[feat_id]) =3D=3D FEAT_SUPPORTED;
> +
> +	btf =3D btf__load_vmlinux_btf();
> +	/* after a temporary error, read the kernel BTF again on the next call =
*/
> +	if (!btf && (errno =3D=3D ENOMEM || errno =3D=3D EMFILE || errno =3D=3D=
 ENFILE))
> +		return false;
> +	t =3D btf_find_feat_enum(btf);
> +	for (i =3D 0; i < __FEAT_CNT; i++) {
> +		found =3D btf_enum_has(btf, t, feature_probes[i].kern_enum);
> +		WRITE_ONCE(res[i], found ? FEAT_SUPPORTED : FEAT_MISSING);
> +	}
> +	btf__free(btf);
> +	return READ_ONCE(res[feat_id]) =3D=3D FEAT_SUPPORTED;
> +}

[Severity: Low]
Can concurrent calls to feat_in_kern_enum() clobber valid cached features
in res[]?

Each bpf_object has its own obj->feat_cache with no global lock, so two
threads loading objects with BPF tokens can enter feat_in_kern_enum()
before res[] is populated:

CPU0                              CPU1
feat_in_kern_enum()               feat_in_kern_enum()
  READ_ONCE(res[id]) =3D=3D UNKNOWN     READ_ONCE(res[id]) =3D=3D UNKNOWN
  btf =3D btf__load_vmlinux_btf()     btf =3D btf__load_vmlinux_btf()
  /* succeeds */                    /* fails with -ESRCH */
  WRITE_ONCE(res[i], SUPPORTED)
                                    WRITE_ONCE(res[i], MISSING) <-- clobbers
  READ_ONCE(res[id]) =3D=3D SUPPORTED
  /* returns false */

When /sys/kernel/btf/vmlinux is absent, the fallback loop in
btf__load_vmlinux_btf() discards btf__parse() errors (including ENOMEM,
EMFILE, and ENFILE) and returns -ESRCH, bypassing the temporary-error
check.

A failing thread then overwrites every res[i] with FEAT_MISSING, so both
the succeeding thread (which re-reads res[feat_id] on return) and all
later queries in the process see the feature as missing.

Also, the entry check performs two separate READ_ONCE(res[feat_id]) loads
instead of reading once into a local variable, and concurrent first-time
callers invoke btf__load_vmlinux_btf() more than once.

Using a compare-exchange from FEAT_UNKNOWN when populating res[i] and
returning the locally computed result for feat_id would prevent a failed
load from downgrading valid entries.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-token_narr=
ow-v2-0-fdee7a31c2ae@meta.com?part=3D3
