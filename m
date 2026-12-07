Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796646319;
	b=CuQUber9yXEf+IM/ND/w5Z5cb7qCgxZrz7otseHUMJRogBn4/urXScSE5iXUT9xeRDMa
	 IE4ghU+DM27yJLWjA0/4w7RMOQOypoqhyV/4JCXqGcWeHhU5D4GPgchVN1PV++71vL3oT
	 r0gh6GzfbPgznvXjzv/RT0liNqpQmXKwwTJ1zBLdYTrgrnxtKTjkYccVMQp5RAdS4+zYM
	 TS/X09KWERa9zBEazxCh0egSET1pPrlV8KltYHQvMo5+FOPDmvuIw4Br2HH/jV/eKUYXi
	 3EH2Gk1d+PurpMtALN6uQIqFDtsPfhC/REPfQjMtG62Uziq/OL8m75jfzVx4hLaiFjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796646319;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=9qaYgZ32jaU5gQxPAabmIshRA8Y73QAomPquh4ffVbQ=;
	b=F6V/3xhM/NMam94iXUhR/wd44ZawmIptS73STXuqFip/DbaOdfMSZULScDbMkxwlYQ0y
	 STPURiVrITcZ8Ph/GLJjmjvWJvQm4/IQwt4lsemRJzanC5mPpg1dKYWBgrBt94WXfq+9W
	 Uk3oqDglB1nNoLNARGynJNgxveWKGctlrWmmrb1F1+7vd7elEWK0M6meQ53Ams6iTlL4e
	 2Rjbcn4U4Ez/+IdbiJs1Y64npLw/XggIm/9QyfOJ+9huEm+mToeUDrs6jHMEf6Vz9f6ry
	 zgkOB72EbIfBoKJC306uf1/5OW+JF5XyX4+vijD6Ew+WHd87B63J49dtlx9lEJrGwzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=csGbbn1s;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7F2C606A31D
	for <bpf@vger.kernel.org>; Mon,  7 Dec 2026 12:25:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=csGbbn1s
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 552F31F00A11;
	Mon,  7 Dec 2026 12:25:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796646319;
	bh=9qaYgZ32jaU5gQxPAabmIshRA8Y73QAomPquh4ffVbQ=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=csGbbn1sADPNArkXzvHRrdh94ACMQSo+wA2mzf+UVwVGvFBCZFeTiQJAUJef2Yq/s
	 tbvl6mrjN8rjSAaWKEZ39ZHwRXhsExUkb70wIfx6oehm3gECevnGQdYkB55CKIM5Dc
	 KITHu+x4kfMPh2jhv9OXYTK8xlHrXaMDL+Ov4B+BCCyweliY5pdL6v9+4kvyYrRgRR
	 xBocekT+QRADdhxVfIZaZrDIigp7DrjihD06NdVnbTa9T87NOoihmWtMUGVQdHLbut
	 HCxCmu1wRGzoFR//fUzyr277BjnX5EJJtog4QioxDgOSMvLY/D6mCjyBM/i5R3+Y6E
	 /PVUSphc13fyA==
Message-ID: <sashiko-outbox-254013@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v2 2/3] libbpf: Load objects with weak typed
 ksyms on kernels without BTF
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?R2V5c2xhbiBHcmVnw7NyaW8=?= <gg@condado.dev>, bpf@vger.kernel.org
In-Reply-To: <20261207-libbpf-weak-typed-ksyms-no-vmlinux-btf-v2-2-92ae7ea3ed1a@condado.dev>
References: <20261207-libbpf-weak-typed-ksyms-no-vmlinux-btf-v2-0-92ae7ea3ed1a@condado.dev>
 <20261207-libbpf-weak-typed-ksyms-no-vmlinux-btf-v2-2-92ae7ea3ed1a@condado.dev>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 12:25:18 +0000
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] libbpf: bpf_object__resolve_externs() masks vmlinux BTF
  errors as -EINVAL
--

commit 431a59db06a014bcb79924d2c6a2697a5df94167
Author: Geyslan Greg=C3=B3rio <gg@condado.dev>

libbpf: Load objects with weak typed ksyms on kernels without BTF

This commit removes typed ksyms from obj_needs_vmlinux_btf() and instead
loads vmlinux BTF inside bpf_object__resolve_ksyms_btf_id(), treating
-ESRCH as unresolved so objects with only weak typed ksyms can load on
kernels without BTF.

> diff --git a/tools/lib/bpf/libbpf.c b/tools/lib/bpf/libbpf.c
> index e3e17bbfa960f..ebf594f5371e5 100644
> --- a/tools/lib/bpf/libbpf.c
> +++ b/tools/lib/bpf/libbpf.c

[ ... ]

> @@ -9970,6 +9960,14 @@ static int bpf_object__resolve_ksyms_btf_id(struct=
 bpf_object *obj)
>  	struct extern_desc *ext;
>  	int i, err;
> =20
> +	/*
> +	 * No kernel BTF: typed ksyms stay unresolved, the caller rejects
> +	 * strong ones.
> +	 */
> +	err =3D bpf_object__load_vmlinux_btf(obj, true);
> +	if (err)
> +		return err =3D=3D -ESRCH ? 0 : err;
> +

[Severity: Medium]
Does bpf_object__resolve_externs() mask the non-ESRCH error returned here
as -EINVAL?

tools/lib/bpf/libbpf.c:bpf_object__resolve_externs() {
    ...
	if (need_vmlinux_btf) {
		err =3D bpf_object__resolve_ksyms_btf_id(obj);
		if (err)
			return -EINVAL;
	}
    ...
}

Previously, bpf_object_prepare() loaded vmlinux BTF for typed ksyms and
propagated errors like -EACCES or -ENOMEM to bpf_object__load().  When no
other consumer needs vmlinux BTF, callers now get -EINVAL instead.  Should
bpf_object__resolve_externs() propagate err directly?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-libbpf-wea=
k-typed-ksyms-no-vmlinux-btf-v2-0-92ae7ea3ed1a@condado.dev?part=3D2
