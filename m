Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796038681;
	b=U+ZpX6laQw8NDbkV2+6aFyUp09ARIpHD8amVXKty+4+gczwk+ywbVV0wyFIASZmKYjeE
	 goWLripmYnEWtkOek6MgXitXl2TGkNcSP4IYxffMAQwLNJ2OUtXudP/RcfARFRaPRbo1i
	 nZHYq+FYhLTmUhR/1ZwARES6bX9njM2WyiPsle2IzXKCjP6N75aOh1odyv7VYgsPWAHKU
	 5zP0u62hGFsMQs0MDnM+QMDGUwH0dmTaA0PumvYoyTtpz5GtdudDli6kWVFKH4zUipxNX
	 CZph4uY950RhW9lBO6g6hqFQBBSHqiLucTo59uSt/nexs2AYXOPz7GvIrlHjHBsIe9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796038681;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=Hc3JtPizKukRDpSyinIYIIE7wc3YU1jwKZXqagIkHu8=;
	b=BbvWnM9880hVaFX/mXdeLfq6dS54wg+LcZ8kR99giIBFIzoQWQBQSOiJPk53Mh1+Y7Su
	 iyKXwYWTruM8Kimj3ty2av8jjLx8BFdK6l8hHWnvmS03mh1c751jtfhHsfz/VV27nBT5M
	 +NXWhQA/L45YenmdyZj523NXBe2MvDfvjrq5Tf05F1BSJy+Rn3U1/WTz7YCBYM3hmUrJO
	 1uO13dBzsMmNEdOfofuir2Eh1oqB/dhmheTLxFxEf31oqzKzwy+zuFA+bAvMZmVwNtaUf
	 UqdmLww/p1BuRko6OjYhvRCBdzG/yG0uJlkA+I6+2ERDttrE0B7lh4TerFUg/zWxnwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BgVXj0Iu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEEC8606A325
	for <bpf@vger.kernel.org>; Mon, 30 Nov 2026 11:38:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BgVXj0Iu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 73E9D1F000C1;
	Mon, 30 Nov 2026 11:38:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796038681;
	bh=Hc3JtPizKukRDpSyinIYIIE7wc3YU1jwKZXqagIkHu8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BgVXj0IuAL8aoK4t5yCQF3IEtn8+4c3kU67HBKWblWoaU+l3XdyknJkLYYoGZI12Y
	 Z8AW4pwKEgBLwqcQM+QNnxM/ulPXQw/teOiP2+nTbbUkRbl5ToaWPpZnvC5TdBKuML
	 +rRRF9bNd0F8NCt/TSF1/tmcXOkqz3amHqRh3Sfz8fupekit37goBc034gFU0x1zeL
	 tc0+eY6Y/OAd2s3KQFKhMD4e/3W0WZaNOdBmB1vj4EueJ/Pr66/S0re26P+Elh3pJc
	 roe5wkZ49EkBki9f1E2Pvnt0TlbQKviM+GWM6r+IdR3rWxU34XqNEjaRhn5vhlos6c
	 CuVtxctZY84Ig==
Message-ID: <sashiko-outbox-240964@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v4 4/6] libbpf: Pass in token_fd when iterating
 kernel BTF objects
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?VG9rZSBIw7hpbGFuZC1Kw7hyZ2Vuc2Vu?= <toke@toke.dk>
Cc: bpf@vger.kernel.org
In-Reply-To: <20261130-bpf-relax-get-next-id-v4-4-807e2b53cc22@toke.dk>
References: <20261130-bpf-relax-get-next-id-v4-0-807e2b53cc22@toke.dk>
 <20261130-bpf-relax-get-next-id-v4-4-807e2b53cc22@toke.dk>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 30 Nov 2026 11:38:00 +0000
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
- [Low] libbpf: commit message mismatch with EINVAL handling in
  load_module_btfs()
--

commit 5b2c115a6b84d1a2dda07a4ba224595597f8f78d
Author: Toke H=C3=B8iland-J=C3=B8rgensen <toke@toke.dk>

libbpf: Pass in token_fd when iterating kernel BTF objects

This commit passes obj->token_fd to bpf_btf_get_next_id_opts() and
bpf_btf_get_fd_by_id_opts() when iterating and loading kernel module BTFs
in load_module_btfs().

> diff --git a/tools/lib/bpf/libbpf.c b/tools/lib/bpf/libbpf.c
> index 2aa3d3e33cc2d..ce748b8bde96e 100644
> --- a/tools/lib/bpf/libbpf.c
> +++ b/tools/lib/bpf/libbpf.c
> @@ -6020,6 +6020,9 @@ static bool is_btf_mod_allowed(const struct bpf_obj=
ect *obj, const char *name)
> =20
>  static int load_module_btfs(struct bpf_object *obj)
>  {
> +	DECLARE_LIBBPF_OPTS(bpf_get_fd_by_id_opts, opts,
> +			    .open_flags =3D obj->token_fd ? BPF_F_TOKEN_FD : 0,
> +			    .token_fd =3D obj->token_fd);
>  	struct bpf_btf_info info;
>  	struct module_btf *mod_btf;
>  	struct btf *btf;
> @@ -6044,10 +6047,10 @@ static int load_module_btfs(struct bpf_object *ob=
j)
>  		return 0;
> =20
>  	while (true) {
> -		err =3D bpf_btf_get_next_id(id, &id);
> +		err =3D bpf_btf_get_next_id_opts(id, &id, &opts);
>  		if (err && errno =3D=3D ENOENT)
>  			return 0;
> -		if (err && errno =3D=3D EPERM) {
> +		if (err && (errno =3D=3D EPERM || (errno =3D=3D EINVAL && opts.token_f=
d))) {
>  			pr_debug("skipping module BTFs loading, missing privileges\n");
>  			return 0;
>  		}
> @@ -6057,10 +6060,14 @@ static int load_module_btfs(struct bpf_object *ob=
j)
>  			return err;
>  		}
> =20
> -		fd =3D bpf_btf_get_fd_by_id(id);
> +		fd =3D bpf_btf_get_fd_by_id_opts(id, &opts);
>  		if (fd < 0) {
>  			if (errno =3D=3D ENOENT)
>  				continue; /* expected race: BTF was unloaded */
> +			if (errno =3D=3D EPERM) {
> +				pr_debug("skipping module BTFs loading, missing privileges\n");
> +				return 0;
> +			}

[Severity: Low]
Does the commit message match how load_module_btfs() handles EINVAL?

The changelog states that on EINVAL from older kernels, load_module_btfs()
resets any tokens and tries again, but the code instead treats
(errno =3D=3D EINVAL && opts.token_fd) the same as EPERM, logs a debug mess=
age
about missing privileges, and returns 0 without retrying.  The changelog
also does not mention the new EPERM check after
bpf_btf_get_fd_by_id_opts().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261130-bpf-relax-=
get-next-id-v4-0-807e2b53cc22@toke.dk?part=3D4
