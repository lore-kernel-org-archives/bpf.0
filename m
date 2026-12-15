Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797353696;
	b=0pegdFuCB1aeqvdYKjm46LGAAuNXXYljaL8bcIML3ZjgtY2jjmgBDnRz7D2jyQaR+Yq8
	 P3CNNWj6HiHkq5cob+5776uAX3Hf/nu1J1/goQjOO3GJorAKfdAT2spubGBtpErDp0SNl
	 ytxhQDexiOxV9pCqhjScpFGtUZvbYZ01aX4FCL7cxYdFyKnfRTl8e+9c4WvFdvogJ/cJr
	 s8zu83A38npFKqL0Mnji8NBfB+rswzg6N/UeJ73s5RhIC0vTCSE1zDUDFnmG7UPwiaL//
	 gVEEhSq+0IKEnQ5p4ckb/vlofkFc5rWqSBs6F2e/1cU4EShlALYsX4fl5TUDpsWIimA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797353696;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=SPlG+7ChpKGh8IpGEiTPjHVn1veKGAS/hfhAPNsrgJE=;
	b=ehzM/EypWh7/QWRn/NdiwQlZp73Ugfe/eHA/8iFI4u2B+xAaZT3SCldN4OUGNX2QgyCJ
	 tZicjDv/udwSFeUeJLRNkCzQfKdSa+r7lCMPt0bt3VpR3VRPQISB9fyhT1IWO7T9Mxlkr
	 uStcxDEOTEtA8j0m6FB12wWcO5kyaaacQWtBrlCoWbv7cSeStB+lD2tvrb+EnkWh70L0/
	 CayYWVcJBnrCgaVp7Z/pp7VGMg+FcguEZSihz9RsfoTyLfCRiBqpdw2Oy+KE4vh1WSkd5
	 4MHS9Q4yFaZkaiqzFMnXDDkl7eciXbHcuBi0eFLC3vJkhUFxkBKTASMjywsqygvr76w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j3ZN5exE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4F22606A31D
	for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 16:54:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j3ZN5exE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8C8011F00936;
	Tue, 15 Dec 2026 16:54:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797353696;
	bh=SPlG+7ChpKGh8IpGEiTPjHVn1veKGAS/hfhAPNsrgJE=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=j3ZN5exE8rgojeftUwklgWUuCSx2cfOMWXdRlrwXF4mE4CqFveC71sC8y2q3cSfUy
	 /cAL0b2oVGi5NZ+rk3Jm/LI0nVYBYq3KbgbRbhfJ+7ZMYtuXQXMqrJx2oAVCjchiLE
	 y1wWyOyacNw0CQeFBYpsnVziee5JZUzfERTpZZUeWyfrayUuDdf0PE6ERsaWwxX+yp
	 bsGTNzdtJ6UnhJJe0YZA76mEbjLmuCPBq5ZeEABolZOOrvP0jNjvwN8GlXX4SsbKdG
	 pugvhnVoSkvIaZsVKToxpYWewcE+f5AySTLyz/vluHCvCeehykteZfEGRHYPINGNHu
	 5SKNg71FPtBdw==
Message-ID: <sashiko-outbox-271124@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next 3/4] libbpf: Check enum bpf_features when a
 feature probe fails with -EPERM
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mykyta Yatsenko" <mykyta.yatsenko5@gmail.com>, bpf@vger.kernel.org
In-Reply-To: <20261215-token_narrow-v1-3-be792d64622b@meta.com>
References: <20261215-token_narrow-v1-0-be792d64622b@meta.com>
 <20261215-token_narrow-v1-3-be792d64622b@meta.com>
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
Date: Tue, 15 Dec 2026 16:54:56 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] libbpf: probe_kern_percpu_data() warns on EPERM and re-probes
  PERCPU_ARRAY
- [Low] libbpf: concurrent feat_in_kern_enum() calls can clobber cached
  features
--

commit 9e61d6a92ba62afaf0d0a8df1c56c1a3a4e2c0d8
Author: Mykyta Yatsenko <yatsenko@meta.com>

libbpf: Check enum bpf_features when a feature probe fails with -EPERM

This patch falls back to checking enum bpf_features in vmlinux BTF when
post-token feature probes fail with -EPERM under a BPF token, caching the
BTF lookup results in a process-wide array.

> diff --git a/tools/lib/bpf/features.c b/tools/lib/bpf/features.c
> index 639c2c2ef79da..a0a36dd3847e1 100644
> --- a/tools/lib/bpf/features.c
> +++ b/tools/lib/bpf/features.c

[ ... ]

> @@ -829,15 +842,71 @@ static struct kern_feature_desc {
>  	},
>  	[FEAT_PERCPU_DATA] =3D {
>  		"kernel supports percpu data", probe_kern_percpu_data,
> +		.kern_enum =3D "BPF_FEAT_PERCPU_DATA", .map_type =3D BPF_MAP_TYPE_PERC=
PU_ARRAY,
>  	},

[Severity: Low]
Does probe_kern_percpu_data() still warn on -EPERM and cause
feat_probe_token() to re-probe BPF_MAP_TYPE_PERCPU_ARRAY?

Unlike probe_kern_fd_array_cnt() and probe_ldimm64_full_range_off(),
probe_kern_percpu_data() does not guard pr_warn() against -EPERM when map
creation fails:

tools/lib/bpf/features.c:probe_kern_percpu_data() {
	...
	if (map < 0) {
		pr_warn("Error in %s(): %s. Couldn't create simple percpu_array map.\n",
			__func__, errstr(map));
		return map;
	}
	...
}

Because it returns -EPERM for both map creation and bpf_prog_load(),
feat_probe_token() cannot tell which one the token denied.  When
PERCPU_ARRAY is denied, it still loads vmlinux BTF and calls
probe_token_map(), repeating the syscall and causing extra warnings.

Conversely, when PERCPU_ARRAY is allowed and only SOCKET_FILTER is
denied, probe_token_map() creates and closes a second PERCPU_ARRAY map
even though probe_kern_percpu_data() already verified it.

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
> +	t =3D btf_find_feat_enum(btf);
> +	for (i =3D 0; i < __FEAT_CNT; i++) {
> +		found =3D btf_enum_has(btf, t, feature_probes[i].kern_enum);
> +		WRITE_ONCE(res[i], found ? FEAT_SUPPORTED : FEAT_MISSING);
> +	}
> +	btf__free(btf);
> +	return READ_ONCE(res[feat_id]) =3D=3D FEAT_SUPPORTED;
> +}

[Severity: Low]
Can concurrent callers of feat_in_kern_enum() clobber the cached results
in res[]?

Each bpf_object has its own obj->feat_cache without a global lock, so two
threads loading separate objects with BPF tokens can enter
feat_in_kern_enum() together before res[] is populated:

Thread 1                            Thread 2
feat_in_kern_enum()                 feat_in_kern_enum()
  READ_ONCE(res[id]) =3D=3D FEAT_UNKNOWN
                                      READ_ONCE(res[id]) =3D=3D FEAT_UNKNOWN
  btf =3D btf__load_vmlinux_btf()
  WRITE_ONCE(res[i], FEAT_SUPPORTED)
                                      btf =3D btf__load_vmlinux_btf() -> NU=
LL
                                      WRITE_ONCE(res[i], FEAT_MISSING)
                                        <-- clobbers cached results
  READ_ONCE(res[id]) -> FEAT_MISSING

Because feat_in_kern_enum() does not bail out when btf__load_vmlinux_btf()
fails (for example on transient ENOMEM or EMFILE), Thread 2 unconditionally
overwrites every entry with FEAT_MISSING, permanently breaking later
feature checks in the process.

Concurrent first-time callers can also load vmlinux BTF more than once and
create a data race on res[] with non-atomic READ_ONCE()/WRITE_ONCE()
accesses.  Serializing the one-time initialization and avoiding caching on
a NULL BTF load would prevent both issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-token_narr=
ow-v1-0-be792d64622b@meta.com?part=3D3
