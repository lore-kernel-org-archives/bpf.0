Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797421756;
	b=JmRo7G0H8jhTSOLIUvblzU3a0w/5PMZGsnR49QfbD8RlKryPREB3+hShmXDgV/nFsvlJ
	 3T+TbBdBbEvKap74NRfCu6RH0n/dEzvOa8q0zxpFbLzGxfB326PnW5d6vK8AkvS7wQqWs
	 Uh1n5fTSaGIIwiaDSCuw6kmSOy/1jCWNCgguFM9JW1wrY33ytjNgRjmJlJsGUWjXfDF9/
	 WIhPg1zGbRW3lT28nDpgJqmTwMFzI7853ilPzQLIBxju5i3kOgocuhnZ7cSCNRGHbEXhc
	 YfIM01oJzFpuyehniF5dDi8Pt2g0rk38YhnR9MOQPD7MV+uicsnoNVPg4VihIkQ3yrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797421756;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=9iQIwWLrGCuQI9xvUixiQU0qRs9eXcf6xUH0YQ7+LHg=;
	b=oBLV4oGm6UpntXZfoC8rduOz6KSRSxauuQ2TJmLd7e9l8JfgtxdEMzinbdtHKbtQ7bsZ
	 F1YeRvExtX/DvRyFNz/NhNCQsr1Gp95XuRDjneDCHIm9W/KDrSvY37xhFLYeYBM+exCIk
	 ZkXOJtuFsOuhT2W4FRhpA4IKuq9/mEbLIcly2ofxsjJ4C/i6SE6M0lEpbSmX9mf9r/nBE
	 07boy6QHUAcTvjTiZ+1NMJbFo+kfXDSBbHJWrUewYptReLzgXSX89P7S1E/I7P8TWU63z
	 3JnP+wxjbkrPnJlwhDuw6Urx7qV3UegrUuOVMPr4hNjAwecWQJ/36/QVDiq8bYzaQ6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KHDfr4Z3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5604606A33A
	for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 11:49:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KHDfr4Z3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6EBF91F00936;
	Wed, 16 Dec 2026 11:49:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797421755;
	bh=9iQIwWLrGCuQI9xvUixiQU0qRs9eXcf6xUH0YQ7+LHg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KHDfr4Z3t6HXCdfoOi3+LqxHlm0TuXwcGu8xYT++y/dJo5Oot0wig9G5uHbvOl72F
	 6iEmQlq/B3/p990PLsmkRrcbar5g+P/TaFRbld6I0mUcIsTBTV3H9feZtmLnUlIjMX
	 fIM/oUnw6AKG1urNBEixMDNTUTBf0+gCyaikFi3bj2ES3tmwstAVadYZdMTcJ4nBQ3
	 FUmZoIj8aVEeByvX50O8aazRVk6ryijaZiRBFC3NpwjflIO10RZoe/Ngy07EGzPG+Y
	 PXiix9iVrEQfuhE3radwgTNB32sjt7RiqMy7sXRCMOvkCxejnF6C5AHlaFZrTG1reP
	 vaOiJ2fCwSFyg==
Message-ID: <sashiko-outbox-272932@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCHv2 bpf-next 3/6] libbpf: Add btf__add_loc_param_opts
 function
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiri Olsa" <jolsa@kernel.org>
Cc: bpf@vger.kernel.org
In-Reply-To: <20261216114153.1076562-4-jolsa@kernel.org>
References: <20261216114153.1076562-1-jolsa@kernel.org>
 <20261216114153.1076562-4-jolsa@kernel.org>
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
Date: Wed, 16 Dec 2026 11:49:15 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] libbpf: btf__add_loc_param_opts() sets name_off rejected by
  kernel
--

commit 5988212d9cb08858db35078b4062bd045352ad83
Author: Jiri Olsa <jolsa@kernel.org>

libbpf: Add btf__add_loc_param_opts function

This commit adds btf__add_loc_param_opts() and struct btf_loc_param_opts
to set an optional ELF section name on BTF_LOC_PARAM_ADDR entries, while
keeping btf__add_loc_param() unchanged.

> diff --git a/tools/lib/bpf/btf.c b/tools/lib/bpf/btf.c
> index 189d0496db3b1..b94d9ef8853ef 100644
> --- a/tools/lib/bpf/btf.c
> +++ b/tools/lib/bpf/btf.c
> @@ -3414,25 +3414,41 @@ int btf__add_decl_attr(struct btf *btf, const cha=
r *value, int ref_type_id,
[ ... ]
> -int btf__add_loc_param(struct btf *btf, __u32 byte_sz, __u32 flags)
> +int btf__add_loc_param_opts(struct btf *btf, __u32 byte_sz,
> +			    const struct btf_loc_param_opts *opts)
>  {
[ ... ]
> +	/* only the address can have a name */
> +	if (!str_is_empty(name) && !(flags & BTF_LOC_PARAM_ADDR))
> +		return libbpf_err(-EINVAL);
> =20
>  	err =3D btf_ensure_modifiable(btf);
>  	if (err)
>  		return libbpf_err(err);
> @@ -3442,7 +3458,13 @@ int btf__add_loc_param(struct btf *btf, __u32 byte=
_sz, __u32 flags)
>  	if (!t)
>  		return libbpf_err(-ENOMEM);
> =20
> -	t->name_off =3D 0;
> +	if (!str_is_empty(name)) {
> +		name_off =3D btf__add_str(btf, name);
> +		if (name_off < 0)
> +			return libbpf_err(name_off);
> +	}
> +
> +	t->name_off =3D name_off;

[Severity: Medium]
Does the kernel accept a non-zero t->name_off on BTF_KIND_LOC_PARAM?

btf_loc_param_check_meta() currently rejects any non-zero t->name_off
before checking p->flags:

kernel/bpf/btf.c:btf_loc_param_check_meta() {
    ...
	if (t->name_off) {
		btf_verifier_log_type(env, t, "Invalid name");
		return -EINVAL;
	}
    ...
}

Any BTF built with a non-empty opts->name will fail kernel BTF
verification with -EINVAL, and Documentation/bpf/btf.rst still requires
name_off to be 0 for BTF_KIND_LOC_PARAM.  This also contradicts the
commit message statement that the kernel accepts a name for
BTF_LOC_PARAM_ADDR.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216114153.1076=
562-4-jolsa@kernel.org?part=3D1
