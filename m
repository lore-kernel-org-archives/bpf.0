Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796809244;
	b=YvecPuvkhe9t2QKb1uAjh88lIOX2l1DQq6kNwAQBOG5fvk3JQTn3n5FP+HZ9aZDfFfBM
	 rW4jVdjGEZ1o1x8eax69GwkXB4sIcXgPrSfD01iyMaFTio5/agOTq1zPQkN0pNwCkfZQc
	 TS9Kj/fvzuBNoycgxQlTvNMhRkvzMK5bQVne/qRe68OrfzhGXSH4oSpPsnTsQf8Yp7npv
	 R2YpJdcuXY5X1jYOTFi0HLOIxnGNdqca4yHGXRYmrIrRojGCk7ZU/idmZydR6O5Fz4Qex
	 cwV3u6od9xPBgl4zKzO9Vo58XHZfVOpVnsILRpgc60Rrkvc3F/PMX2i6P+U7DPeIhNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796809244;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=hB0btUjVB49R2jrWazBUb1mHQ76fnDdnH/ZM1c3hRUQ=;
	b=K68HB6ZOSiQxkutMY2ugOhZr54p6cExLPwh7N5QGi9aNF6BIkeR6zC1vdADJyCAJh+ST
	 QsglcCojO6I46vAraEbnLB1unmPd8ihheHzAQlKiV+4gPE7t440CXP8+Cbq/WFD3fL0UA
	 DI62u3ZCaYXAuZo7PFzWOulauM+/YVcRaIB3GUjMBiPhPAKKuAqN2yChc9A7HEM7U3J9Y
	 22k1NG7A1JhHw+eM1xfUXnBX/Wk38CNnvikkBPvs/P6RiJZeuDV7WzZ4BNY19U5/Ly7ns
	 W5nfwNsgjKRNzNfiHazyTIxFzmAZnJfN2CbYL2BNnvj3IqwSlZFY78NYkC1KXyNuRow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iHVQavwv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DA4D606A32F
	for <bpf@vger.kernel.org>; Wed,  9 Dec 2026 09:40:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iHVQavwv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8DEC31F0092B;
	Wed,  9 Dec 2026 09:40:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796809243;
	bh=hB0btUjVB49R2jrWazBUb1mHQ76fnDdnH/ZM1c3hRUQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=iHVQavwv46r1zS/GS4skqEjGWTmUUK7Npkx9tZJwz1wF5mYds89FA5qTa1tbfXd+g
	 2cLv8YFvUcI9DzJ7fBeiw4r8iPQ6BmdwCRQZbgcCI7ukiHCCaoNAyLod9E0D7yX0hq
	 UkRKmi6Dcd91bQUvtECP95PV55qtAxBCbjuVA538azH1GaLFqBafH1HajFZslMFPlr
	 vW7yt9W0JeEIJj1PYQoO8qyotw9UtsPSWztn2k+cgGruUsDOuPN70hoXGlKk3jE9Tq
	 CkITEASTssTx4iLM72tgdGVN4H8FxEkMAaZfTy9H7s/A8Q2yEcya9DXznHLAPCjNCj
	 +/gYKA6C+QEGw==
Message-ID: <sashiko-outbox-258417@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/3] selftests/bpf: Test empty UDP datagram through
 sockmap
Reply-To: sashiko-reviews@lists.linux.dev
To: "Feng Yang" <yangfeng59949@163.com>
Cc: bpf@vger.kernel.org
In-Reply-To: <20261209093013.813650-4-yangfeng59949@163.com>
References: <20261209093013.813650-1-yangfeng59949@163.com>
 <20261209093013.813650-4-yangfeng59949@163.com>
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
Date: Wed, 09 Dec 2026 09:40:43 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] selftests/bpf: double close in
  test_sockmap_udp_empty_datagram_redir()
--

commit 9a0782423ac03c8b2c15f4e18b7b99b1b3e36b7a
Author: Feng Yang <yangfeng@kylinos.cn>

selftests/bpf: Test empty UDP datagram through sockmap

This commit adds two BPF selftests in sockmap_basic.c covering empty UDP
datagrams through a sockmap on ingress and on egress with redirect, along
with a verdict program in test_sockmap_pass_prog.c.

> diff --git a/tools/testing/selftests/bpf/prog_tests/sockmap_basic.c b/too=
ls/testing/selftests/bpf/prog_tests/sockmap_basic.c
> index 1fef6ec2ba7ae..14fdf92d28ae9 100644
> --- a/tools/testing/selftests/bpf/prog_tests/sockmap_basic.c
> +++ b/tools/testing/selftests/bpf/prog_tests/sockmap_basic.c
> @@ -1325,6 +1325,132 @@ static void test_sockmap_multi_channels(int sotyp=
e)

[ ... ]

> +static void test_sockmap_udp_empty_datagram_redir(void)
> +{
> +	int map, err, sent, recvd, zero =3D 0, one =3D 1;
> +	int c0 =3D -1, c1 =3D -1, p0 =3D -1, p1 =3D -1;
> +	struct test_sockmap_pass_prog *skel =3D NULL;
> +	char buf[8] =3D "01234567", rcv[8];
> +
> +	skel =3D test_sockmap_pass_prog__open_and_load();
> +	if (!ASSERT_OK_PTR(skel, "open_and_load"))
> +		return;
> +
> +	err =3D create_socket_pairs(AF_INET, SOCK_DGRAM | SOCK_NONBLOCK,
> +				  &c0, &c1, &p0, &p1);
> +	if (!ASSERT_OK(err, "create_socket_pairs()"))
> +		goto end;

[ ... ]

> +end:
> +	if (c0 >=3D 0)
> +		close(c0);
> +	if (c1 >=3D 0)
> +		close(c1);
> +	if (p0 >=3D 0)
> +		close(p0);
> +	if (p1 >=3D 0)
> +		close(p1);
> +	test_sockmap_pass_prog__destroy(skel);
> +}

[Severity: Low]
Can this double-close c0 and p0 when create_socket_pairs() fails?

If the second create_pair() call inside create_socket_pairs() fails, it
closes *c0 and *p0 without resetting them to -1, so jumping to end calls
close() on both descriptors a second time.  Jumping past the close()
calls on create_socket_pairs() failure would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209093013.8136=
50-1-yangfeng59949@163.com?part=3D3
