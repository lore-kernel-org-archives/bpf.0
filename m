Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796038932;
	b=usHHlH2Bjz0fWLs/TPi/cOvSrxopBfBf/Qvr2CFi/2cMKoDCQcPWxDiXVoFGDZTwmZ9N
	 4aX5QFIWJR04PvXc0AFnED/C/kh29+ZAb5emcsEAZWmRVkKhjfJUNgv8bxX6Q2c14Sxq1
	 MeFRp3LKgC9os39FBYSQ10Zn6FWFhhtPnxgjlnaUfFVKkxjCBwtjp3GqQtrh23ImvcOX+
	 IKk1eXlLlxZpSl9f4Tht3VPMNdrA5g3pbiJux/mZ5S3rli8hEppBaMDteSjmsDOEE1Wrm
	 mV1Yi135IZiLvq7U2ibwKv3M42uA9v9ntAAO3xRcsFvubKalKrP0m41sA5JCNgMXFHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796038932;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=n69s32HNF6yfsyHiXLfbAcKPqdvo0oWEnoTIvItouks=;
	b=Gcgmvv+d3bp3LF4W4w8KICJ+3uh1DhPyWHEOnntgOAqWqYehR1oxwby1mcRjwGNjjsAP
	 Uj6YI7DiVNtv/wNr6H3NAJyAg1jKxM/ZEiHEJ60Pna7N+szRrYYO1qeSSTKsnyrHveP3B
	 hpfv78K8Mx3PsakBGLIb0mLM/psz8iNRImLrxb68X1lsdigAx9YzwPe1+PM9oPqvprC/K
	 RjgRTGTsbskgKrDJZFCnEY577lOl0ZmgCeiDh0mfEKiF4HbVBWfcRjw14vRufxmQiowHH
	 iEmaXXVjzGFfcAOr/7Zb2PWoMARxQ4GaR843FHxdmrRXl+/DMpdSHe5UuBgxPSQxQbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bOLIB7uT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F893606A31C
	for <bpf@vger.kernel.org>; Mon, 30 Nov 2026 11:42:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bOLIB7uT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 811741F0089B;
	Mon, 30 Nov 2026 11:42:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796038931;
	bh=n69s32HNF6yfsyHiXLfbAcKPqdvo0oWEnoTIvItouks=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bOLIB7uTkg+b84dcHSB2YwBFf00iTWVlE9Zajl0o/klsm0iQmXVmg3jY8lGNBYKb4
	 Z6jHCBvx2b8Gn7g0Q4lOkw30Ikh0SKBU10DWOylYDWFThnstGFl/shurjX0EjXy/uU
	 Jyr+DWn0lRfy0EvOx9Qq5V/y4z2C1UflofHhQVH6waqKbXM9LvU59Xg0wM1N4/G5JE
	 ppfv+xifk1lEQXiAaQdX6z41ZnBHng3PF7dsCaqNa4akNgbL46BKGHEjBS5wyVeYBp
	 q+Iyk4D8RrqHY/9p05iNVxrJupwcGxnS9SH9Sr+evWqYlrrML4K0KrvSjiRg/kxc85
	 nkoFkbAULZgkw==
Message-ID: <sashiko-outbox-240966@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v4 3/6] libbpf: Move bpf_object_prepare_token()
 to object creation
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?VG9rZSBIw7hpbGFuZC1Kw7hyZ2Vuc2Vu?= <toke@toke.dk>
Cc: bpf@vger.kernel.org
In-Reply-To: <20261130-bpf-relax-get-next-id-v4-3-807e2b53cc22@toke.dk>
References: <20261130-bpf-relax-get-next-id-v4-0-807e2b53cc22@toke.dk>
 <20261130-bpf-relax-get-next-id-v4-3-807e2b53cc22@toke.dk>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 30 Nov 2026 11:42:11 +0000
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
- [Low] libbpf: dead gen_loader check in bpf_object_prepare_token()
--

commit 14d82bd3ff8081f528338c6f245edde3057b4e9d
Author: Toke H=C3=B8iland-J=C3=B8rgensen <toke@toke.dk>

libbpf: Move bpf_object_prepare_token() to object creation

This commit moves bpf_object_prepare_token() from bpf_object_prepare() to
bpf_object_open() and closes any acquired token fd in
bpf_object__gen_loader().

> diff --git a/tools/lib/bpf/libbpf.c b/tools/lib/bpf/libbpf.c
> index 61a3888683737..2aa3d3e33cc2d 100644
> --- a/tools/lib/bpf/libbpf.c
> +++ b/tools/lib/bpf/libbpf.c
> @@ -9284,6 +9284,7 @@ static struct bpf_object *bpf_object_open(const cha=
r *path, const void *obj_buf,
>  	err =3D err ? : bpf_object__init_maps(obj, opts);
>  	err =3D err ? : bpf_object_init_progs(obj, opts);
>  	err =3D err ? : bpf_object__collect_relos(obj);
> +	err =3D err ? : bpf_object_prepare_token(obj);
>  	if (err)
>  		goto out;
> =20
> @@ -9876,7 +9877,6 @@ static int bpf_object_prepare(struct bpf_object *ob=
j, const char *target_btf_pat
>  	}
> =20
>  	err =3D bpf_object_check_gen_loader(obj);
> -	err =3D err ? : bpf_object_prepare_token(obj);
>  	err =3D err ? : bpf_object__probe_loading(obj);
>  	err =3D err ? : bpf_object__load_vmlinux_btf(obj, false);
>  	err =3D err ? : bpf_object__resolve_externs(obj, obj->kconfig);
> @@ -10546,6 +10546,11 @@ int bpf_object__gen_loader(struct bpf_object *ob=
j, struct gen_loader_opts *opts)
>  	gen->opts =3D opts;
>  	gen->swapped_endian =3D !is_native_endianness(obj);
>  	obj->gen_loader =3D gen;
> +	if (obj->token_fd) {
> +		close(obj->token_fd);
> +		obj->token_fd =3D 0;
> +		obj->feat_cache->token_fd =3D 0;
> +	}
>  	return 0;
>  }

[Severity: Low]
Does moving bpf_object_prepare_token() into bpf_object_open() make the
obj->gen_loader check at the start of bpf_object_prepare_token() dead
code?

tools/lib/bpf/libbpf.c:bpf_object_prepare_token() {
	...
	if (obj->gen_loader)
		return 0;
	...
}

Commit d92defe04ad5 ("libbpf: Skip BPF token preparation when generating
loader") added that check so offline loader generation would not probe
the host bpffs.  Because bpf_object_prepare_token() now runs during
bpf_object_open() before the caller can invoke bpf_object__gen_loader(),
obj->gen_loader is always NULL there, and bpf_object_open() will fail
before reaching bpf_object__gen_loader() if LIBBPF_BPF_TOKEN_PATH is set
to a path where token creation fails on the build host.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261130-bpf-relax-=
get-next-id-v4-0-807e2b53cc22@toke.dk?part=3D3
