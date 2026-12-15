Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797332989;
	b=dLsxE7lIiJF9/IQxSe8XEnC1Us7uEukwVeFYjll0LTdHPs4eaWIhvo8UnE80q3ZrotwH
	 Pvw7eXuH1pUnb305hSfeMkQDPVDBADk/+TVBJ/ZR2EzjYCH4K3bet4kbre13pFECRHwgw
	 blYfkc90unYhiltff9Q6TUVzR0T+4GZjvCnuZGfM4ZtZ32cP1DlyyCDEuzNv9betgh0Bd
	 MHcGuDQBrwNQZQYXU9SnYnu4Uqyth10WJl+8EjcAVKGJcq6cPxuGgX0b+f6tkaIiItNpX
	 O7JMPiM92y61JuLQp88hx7PF1IMbfhZJisFtSBScyGHG2JihLBrHpqisrUeXyW6K+dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797332989;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=iZSX0Bgl+sZP7QjefRt86IeMOub5gToLQIYoICgcQYE=;
	b=CMcmpJMDeSVLTU4bTqCylp650B1e2qrwFzIHmVK1iwwUDmhgGf6ayg7tQQi1z1BCmLQ2
	 Uh4c8YCY7dhTgpmHPAQPnAENjPoror1ilsFt56z+Fi+p7WGT9EQCiCVz8BFOzX52W36+B
	 +mOSfx/OGiqzuHfzRcPn3IPBo9p4OUGp7U0LQcAXvsMEvOs9tFmJYcUY1tajVQELAOMqP
	 aiga4jvmY7/plYtQESkQTkyOodWt/NgX4Yrkr1z8uwCN4JhKzL4h7avZ7P/jjpudfCjwI
	 f2do4QjDEhZMhoJV217oFX0Jv1Ww7LTxfnmj1CJ2Df4UFyTLzWpgrv2vs/3MsUiFl/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BqRSpvK9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A53A6606A31D
	for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 11:09:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BqRSpvK9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2BC641F00936;
	Tue, 15 Dec 2026 11:09:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797332989;
	bh=iZSX0Bgl+sZP7QjefRt86IeMOub5gToLQIYoICgcQYE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BqRSpvK9MSCpicAPysq66BLWCJq27UjXiBrwnlX5G0NQSqFuKC0oKqYZFAdzfhm6R
	 xIB5JulIoTGQK4RMJLtNK1JSzzLWpfUnSKSbU5wCMpjXNtDqxBRokwf3ipyULyLyv8
	 +m3qRAjk6qrQR9wzbn7JuI4AHn4gyi8Yhy0I5OGlsH8Q6YT9WTfC6H4UKxUbCmlJJ9
	 qpvcYqA1Jiqpx9Va0BDydshTDws2xiTFN57FZpwIykAc9Tj3enlXPxnA73/nFs+hY3
	 QWPBf+JjDEP1ps397Svsuow+wziQEk0LixQgA2dxV/2/1JZTfelh5VVEYbHEKVcZbK
	 sF7yyBU46BXtw==
Message-ID: <sashiko-outbox-270458@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 1/3] io_uring/net: add shared sockaddr filter
 context
Reply-To: sashiko-reviews@lists.linux.dev
To: "Zixin Wang" <w1355457260@gmail.com>
Cc: bpf@vger.kernel.org
In-Reply-To: <20261215-b4-io-uring-sendmsg-bind-v1-1-cfc3b2e4a8c2@gmail.com>
References: <20261215-b4-io-uring-sendmsg-bind-v1-0-cfc3b2e4a8c2@gmail.com>
 <20261215-b4-io-uring-sendmsg-bind-v1-1-cfc3b2e4a8c2@gmail.com>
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
Date: Tue, 15 Dec 2026 11:09:48 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] io_uring/net: io_populate_sockaddr_bpf_ctx() discards const in
  casts
--

commit 32ed0e4dcbf62a5cfe342ced2b0e50705108ae6b
Author: Zixin Wang <w1355457260@gmail.com>

io_uring/net: add shared sockaddr filter context

This commit factors the IORING_OP_CONNECT BPF filter context into a shared
struct io_uring_bpf_sockaddr and moves the population logic into a helper
for reuse by other sockaddr-based opcodes.

> diff --git a/io_uring/net.c b/io_uring/net.c
> index b0d508b772cee..a567ae42ec428 100644
> --- a/io_uring/net.c
> +++ b/io_uring/net.c
> @@ -1756,39 +1756,37 @@ void io_socket_bpf_populate(struct io_uring_bpf_c=
tx *bctx, struct io_kiocb *req)
>  	bctx->socket.protocol =3D sock->protocol;
>  }
> =20
> -void io_connect_bpf_populate(struct io_uring_bpf_ctx *bctx, struct io_ki=
ocb *req)
> +static void io_populate_sockaddr_bpf_ctx(struct io_uring_bpf_sockaddr *s=
ctx,
> +					 const struct sockaddr_storage *ss,
> +					 int addr_len)
>  {
[ ... ]
>  	switch (ss->ss_family) {
>  	case AF_INET: {
>  		struct sockaddr_in *sin =3D (struct sockaddr_in *)ss;
> =20
> -		if (conn->addr_len < (int)sizeof(*sin))
> +		if (addr_len < (int)sizeof(*sin))
>  			break;
> -		bctx->connect.port =3D sin->sin_port;
> -		bctx->connect.v4_addr =3D sin->sin_addr.s_addr;
> +		sctx->port =3D sin->sin_port;
> +		sctx->v4_addr =3D sin->sin_addr.s_addr;
>  		break;
>  	}
>  	case AF_INET6: {
>  		struct sockaddr_in6 *sin6 =3D (struct sockaddr_in6 *)ss;

[Severity: Low]
Should sin and sin6 be const struct sockaddr_in * and const struct
sockaddr_in6 *?  Casting const struct sockaddr_storage *ss to non-const
pointers discards the const qualifier and triggers -Wcast-qual warnings on
W=3D3 builds, and both pointers are only read here.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-b4-io-urin=
g-sendmsg-bind-v1-0-cfc3b2e4a8c2@gmail.com?part=3D1
