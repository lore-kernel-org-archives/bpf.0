Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796753906;
	b=xl3U880Uoius9HgddxypAX1mjdPSpEczTlC4HBjZNaBFNXMe/6kXjzz449qNYn9GSjP6
	 OJ+7sG2BrYT3O6WWZZaz1YCbqrIL0ca3qghC5Os5iNpBUjGIqCue5DIhnEnOhO4WXTFOw
	 4s0aR1aHeOfoNB2hbyNRH0hnqHuSbbdImgQwjmqJYSEf4OjEYnHuIIw4LAW+LULelzhmz
	 PQgVLxoSkr9dN2pbF+IXt0+TkCFHL6GqcUN2NDvmvMi5NDNOumhs/5/8JfkV+0QjHpgrT
	 nDQ7kA1YaqndPicgTvNJr6xEvAdLb8a+9ebCptjpBfn7mZVSY8gSmS7hMLAknx6UvZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796753906;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=0xGFLP4a319LoUADEBGHkquvl9xipyrJrrArs4hiLSQ=;
	b=mgsBVBbYGnidg0zNnKTAKE+7vjBS+mbSE4VniidXzsX8b9wNig03ayLbp/e4YCPtZhkO
	 Omh4k+cARGhhBJyRD3qugKV81PKzW0ndIpnAY8iD6NeT5rJUi/g9aDT0SvzHalAB8ARe9
	 MnXKODfe94Mqm/fNJyIpFWgj+1xJPHH0xzf8A/4i4Qnq02HN2v9u5LK12OTzJsE9iFKhk
	 GuyN9z0caYzg2kZBcv81J1WWdXH7ITxVtne6oRgnIWv032oPZoUE673NBfzbAhBdSPzOo
	 ilwi1/bnbIffAoS2uOO32UXZ7Z1qBkmwW5GkrPrwlyybjKkwen+kow2ToGM5xkxZN5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nBPX1qDI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C88CC606A31D
	for <bpf@vger.kernel.org>; Tue,  8 Dec 2026 18:18:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nBPX1qDI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 92EE11F0092B;
	Tue,  8 Dec 2026 18:18:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796753906;
	bh=0xGFLP4a319LoUADEBGHkquvl9xipyrJrrArs4hiLSQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nBPX1qDISLzPBfEY2T/+iU8RwKVykkociOLtfbjWLNhGDvOrY5+xyUklJqjLthmsx
	 VrWzwzEpUKnwUnnSCW7bOuZSw66HKx0UijxfPxG2XDxUDY+0fxDzACW6JvGwU7H1JC
	 qTEAMrgggPlyBadLtcjrWzV3E5de8j4oARfRikTYL7ilsSK5klRyEq9lms97DsaURU
	 Udln2Vb93uC3vrC9TxiKT7nPMI9nanYv/tpLnZAYuwa0omIRwOpqnBR4WLcnEwkZGR
	 CaA59E7jHmGModfiGFtGHWLGG2DuR2s09vuXxBfO8FuVVuqLnS3A8CE7buHBbykXqV
	 BmAAmYmkH1AGA==
Message-ID: <sashiko-outbox-257245@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v7 3/6] libbpf: Call bpf_object_prepare_token()
 when setting attach target
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?VG9rZSBIw7hpbGFuZC1Kw7hyZ2Vuc2Vu?= <toke@toke.dk>
Cc: bpf@vger.kernel.org
In-Reply-To: <20261208-bpf-relax-get-next-id-v7-3-92919eb64f08@toke.dk>
References: <20261208-bpf-relax-get-next-id-v7-0-92919eb64f08@toke.dk>
 <20261208-bpf-relax-get-next-id-v7-3-92919eb64f08@toke.dk>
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
Date: Tue, 08 Dec 2026 18:18:26 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] libbpf: prepare token before NULL check in
  bpf_program__set_attach_target()
- [Low] libbpf: bpf_object_prepare_token() repeats syscalls when no
  token is delegated
--

commit a0d429c0c18b87defb9a32f33e7fce2cf9342b83
Author: Toke H=C3=B8iland-J=C3=B8rgensen <toke@toke.dk>

libbpf: Call bpf_object_prepare_token() when setting attach target

This commit makes bpf_object_prepare_token() return early when a token
is already open, calls it from bpf_program__set_attach_target(), and
clears any opened token fd in bpf_object__gen_loader().

> diff --git a/tools/lib/bpf/libbpf.c b/tools/lib/bpf/libbpf.c
> index 4fc5cbdd5a5b3..761f57151c503 100644
> --- a/tools/lib/bpf/libbpf.c
> +++ b/tools/lib/bpf/libbpf.c
> @@ -5335,7 +5335,7 @@ static int bpf_object_prepare_token(struct bpf_obje=
ct *obj)
>  	bool mandatory;
>  	enum libbpf_print_level level;
> =20
> -	if (obj->gen_loader)
> +	if (obj->token_fd || obj->gen_loader)
>  		return 0;
> =20
>  	/* token is explicitly prevented */

[Severity: Low]
Should bpf_object_prepare_token() also cache negative results instead of
checking only obj->token_fd?

On hosts without BPF token delegation, obj->token_fd stays 0 after the
first probe.  Each bpf_program__set_attach_target() call on the same
object and the later bpf_object_prepare() call then repeat open(),
bpf_token_create(), close(), and the debug log.

Tracking whether token preparation has already run with a boolean flag on
struct bpf_object would avoid the repeated probes.

[ ... ]

> @@ -16092,6 +16097,10 @@ int bpf_program__set_attach_target(struct bpf_pr=
ogram *prog,
>  		return 0;
>  	}
> =20
> +	err =3D bpf_object_prepare_token(prog->obj);
> +	if (err)
> +		return libbpf_err(err);
> +
>  	if (attach_prog_fd) {
>  		btf_id =3D libbpf_find_prog_btf_id(attach_func_name,
>  						 attach_prog_fd, prog->obj->token_fd);

[Severity: Low]
Can bpf_program__set_attach_target(prog, 0, NULL) now run
bpf_object_prepare_token() before returning -EINVAL?

The NULL check for attach_func_name sits in the else branch below, so an
invalid (0, NULL) call opens obj->token_fd and allocates obj->feat_cache
before failing, or returns a token error instead of -EINVAL when a
mandatory token path is inaccessible.

Since the (attach_prog_fd && !attach_func_name) case already returned
above, checking if (!attach_func_name) before bpf_object_prepare_token()
would reject invalid arguments without side effects.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-bpf-relax-=
get-next-id-v7-0-92919eb64f08@toke.dk?part=3D3
