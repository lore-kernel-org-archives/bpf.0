Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796739350;
	b=BUixhIOF9rUhxtdOqd8ihcPn14WviBh0iyldFpzMLn2AFtQgxGtAfgWdP7EA5y/kMeFS
	 wHbVvlH0nDNZldpHxs8C5/bcdyEQPEMW+vUftgoTsINR4czNtCQDECGhgWofuDQaIpf/N
	 DwU3zvvepjN70WPkZv+bgohby0Mld4tJ7YkDmp+5JskNvtOdLs7tiKQ4I4TrdQnsOJ+DE
	 I0qyExqy1QLNoUfsQVvhgwhaQWabogQdphYQFs9mnX57Cf6ADZchWatvumVr/cvazrv0k
	 u+UNnE52Vlp4TtFEsj+VM8BGNcMdBO7ASyo6UsqqkLO7Ei7/ziQT7DE+jk41uCFHXrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796739350;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=EZroK6zct/XwO9TCBfWFi3xFug07EW4lMdETefixOpY=;
	b=VjBZI7Y9xqGlNaUDuxccZjsZSOBGgXbzQi60N6K6dlYsaia3i2jjpmHkNrjseVpj5PvX
	 Foc9HafcOgOCCYChLhY3ZF2ix+KQWz8ONHKCjnMjGgCA9/uXkKg0G/gIgqkokjKiX1zHW
	 SJK0n/QnB/2CLVQ4iep2Egdtr3jw0fQXE0PVL2FZiIE/3Ipw2PQRm+MMVH6ZVruV1w5lg
	 vbqtJwqAW827VkJ1gRSGskgz+7uE2dhaqCm6ebY7++WUIiriJGY19AtWBZPqmsLrae5vN
	 Jj+3fPVcXEHKFzO/Fsylj70yRkn89IgX1bHoRn+MmVgs3FANqjQyyNHKkpXrwtR+8kA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JYgIpadM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18140606A68F
	for <bpf@vger.kernel.org>; Tue,  8 Dec 2026 14:15:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JYgIpadM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D74061F0092B;
	Tue,  8 Dec 2026 14:15:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796739350;
	bh=EZroK6zct/XwO9TCBfWFi3xFug07EW4lMdETefixOpY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JYgIpadMlOJtOHBgjAhQjrId25wfKgDx0wDNlLJKW6CwDPwXQNf7AEKMuUQej7BTr
	 bHmZwX1MnL+ZiR/aN7PA+3Jot3eyt07MWQ3DarZwFL0oIn/TQOXl1ah9PayUBqwDdU
	 6VV1Ao9S8PXvEl0PwoN0YcHi05xJpbX0Rdx0jxvW4TjC1QbOX3OdxU9YXzTQNNTrPC
	 sYVAfa+jMhoqZi0A2/rAI1b4MKlEsI/909TFu3k6gJ1wNTTF+0yLV8haugDSPCmcnf
	 YVGA6eQaFqv7LThSlgCMVLn3QpoBLuGZ9doDNmlT4usHt7TbICJS0PfobokExBIrxe
	 0IsqqT2sN4uNw==
Message-ID: <sashiko-outbox-256718@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v6 3/6] libbpf: Call bpf_object_prepare_token()
 when setting attach target
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?VG9rZSBIw7hpbGFuZC1Kw7hyZ2Vuc2Vu?= <toke@toke.dk>
Cc: bpf@vger.kernel.org
In-Reply-To: <20261208-bpf-relax-get-next-id-v6-3-e021465980af@toke.dk>
References: <20261208-bpf-relax-get-next-id-v6-0-e021465980af@toke.dk>
 <20261208-bpf-relax-get-next-id-v6-3-e021465980af@toke.dk>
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
Date: Tue, 08 Dec 2026 14:15:49 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] libbpf: missing libbpf_err() wrapper in
  bpf_program__set_attach_target()
- [Low] libbpf: prepare token before arg check in
  bpf_program__set_attach_target()
- [Low] libbpf: bpf_object_prepare_token() does not cache negative token
  probe
--

commit 3f3dbae0999dc448b8664c2c8712bdcab55e35a7
Author: Toke H=C3=B8iland-J=C3=B8rgensen <toke@toke.dk>

libbpf: Call bpf_object_prepare_token() when setting attach target

This commit makes bpf_object_prepare_token() skip re-creating a token when
obj->token_fd is already set, invokes it from
bpf_program__set_attach_target(), and clears any acquired token fd in
bpf_object__gen_loader().

> diff --git a/tools/lib/bpf/libbpf.c b/tools/lib/bpf/libbpf.c
> index 4fc5cbdd5a5b3..7f300bf10661c 100644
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
Does this still repeat the token probe when no BPF token is available?

When obj->token_path is NULL and /sys/fs/bpf has no token delegation,
bpf_object_prepare_token() returns 0 with obj->token_fd still 0.  Each
bpf_program__set_attach_target() call and the later bpf_object_prepare()
then re-run open(), bpf_token_create(), close(), and the debug log.

Tracking a boolean on struct bpf_object (similar to btf_modules_loaded)
would cache the negative probe.

[ ... ]

> @@ -16092,6 +16097,10 @@ int bpf_program__set_attach_target(struct bpf_pr=
ogram *prog,
>  		return 0;
>  	}
> =20
> +	err =3D bpf_object_prepare_token(prog->obj);
> +	if (err)
> +		return err;
> +
>  	if (attach_prog_fd) {
>  		btf_id =3D libbpf_find_prog_btf_id(attach_func_name,
>  						 attach_prog_fd, prog->obj->token_fd);

[Severity: Medium]
Should this return libbpf_err(err) instead of raw err?

bpf_program__set_attach_target() is a public LIBBPF_API entry point, and
bpf_object_prepare_token() calls __pr() and close() on its failure paths
(such as failing to open a mandatory bpf_token_path), which can clobber
errno for callers that inspect it.

[Severity: Low]
Can bpf_object_prepare_token() be moved after the !attach_func_name check
for attach_prog_fd =3D=3D 0?

With attach_prog_fd =3D=3D 0 and attach_func_name =3D=3D NULL, this now ope=
ns the
token and allocates obj->feat_cache before the else branch rejects the
call with -EINVAL, or returns a token error instead of -EINVAL if a
mandatory token path fails.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-bpf-relax-=
get-next-id-v6-0-e021465980af@toke.dk?part=3D3
