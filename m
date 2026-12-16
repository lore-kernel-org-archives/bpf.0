Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797381523;
	b=QzpSq+3xDGlt/LGXEqJC7+N3wCSx6UjM553Ng/WHla8B+KTUNdDOiOEL7i3M8/pWYN+K
	 Vhnatd/9N9mL/uaGpFP77hnQZjxh/9eRtaBlkg701VMz3DXysurpQB2QG19guVcTaDY4y
	 c3D3OSSJI6UngvY+5IUsg2h8xkSW511nXOhZYRwbBejJdbtUlfXWiELfcg9g3dU+0Hoxs
	 MnhutESJnDW9Wrop6OQ13EeqSvrhdqk8J9gj8wqyr+rKWrDGl8UOsVf2PtwWbTOoCe+Ju
	 BFPSXt0m9GuLnZ2wHLXp9hWIi0iOh6QUhajKbmFeeJTm64lrTWpyTrIeltHjsrOO9sA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797381523;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=5NLgXE00WpNP8uNowuFpsA6sMTQ2BQ31wx9GIrLbUhU=;
	b=JFe0pCrF8u0Xm63AeCZmpHeFDw0LD3bz1zGNdxasftr89ufwUJkQ72j3aYTPDfX4vR2x
	 8FmWITng/GTsw+EGJLEwVSkiEyf5jATlnI67oa2vhB0Oy2PytAl3fQkaHp+Bzj/A4Qldj
	 s889ffndpfbOMVsBgJPPW24Fck60vEpL73pmfYn9kU0+viTFN2CQFyKC/WR7YibefumFc
	 pa7wl1YDRUjqkaPKhyV4qWJZhxjMly+lH0NnK7LMEOA7zGEkUWb2Cgdl0Wuegpsrux9U6
	 C5bWkATDr2WJf7ctOeKARmIASjx5UdGZxEDAt7msq5FxK91fAqCTXORG7erHfAgxtZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k0ALExut;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6057606A326
	for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 00:38:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k0ALExut
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9D5851F01562;
	Wed, 16 Dec 2026 00:38:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797381522;
	bh=5NLgXE00WpNP8uNowuFpsA6sMTQ2BQ31wx9GIrLbUhU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=k0ALExutAxqYuFAO9V7wwszO5/bRfHC0e5WX4YsDMvHVrZCPPOz7S5/3sVV8EqPHK
	 sp0eJO9iKS8qEQAK6tDBahlqc9LEG/ef3B0nmjWT/ae1bo8F3QGjp6Jlzh1mtIOqZ5
	 MkerhjkwAGoehU6LBr/oYZwHZfPaVboTpq0l3GCRrqTZlPkrJ2B74mOaGA38aBIqjn
	 mqfUxUgh50C2WaCSop8fkv7p8oYfk18coquwCjXzs4TTb+Vi6RO/3gw3sfVBpV6zin
	 GaSfxQyj9HR12zPrhY2YxE0xqG9qTvemuDfjpGy/4xh2kBvn7qkTxw2JFhsBaTAKvN
	 2k45pS9n3nkEA==
Message-ID: <sashiko-outbox-271718@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf 3/3] selftests/bpf: Test btf__relocate() with
 non-split BTF and split base
Reply-To: sashiko-reviews@lists.linux.dev
To: "John Earle" <John.Earle@Blackchamber.io>
Cc: bpf@vger.kernel.org
In-Reply-To: <20261215-btf-relocate-split-base-v1-3-5d742a416c02@Blackchamber.io>
References: <20261215-btf-relocate-split-base-v1-0-5d742a416c02@Blackchamber.io>
 <20261215-btf-relocate-split-base-v1-3-5d742a416c02@Blackchamber.io>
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
Date: Wed, 16 Dec 2026 00:38:42 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] selftests/bpf: new multi-line comments violate BPF comment style
--

commit 6870ed01246f563372b1f8ca32c703ab988a17dc
Author: John Earle <John.Earle@Blackchamber.io>

selftests/bpf: Test btf__relocate() with non-split BTF and split base

This commit adds two btf_distill selftest subtests verifying that
btf__relocate() returns -EINVAL for non-split BTF and for a base BTF that is
itself split.

> diff --git a/tools/testing/selftests/bpf/prog_tests/btf_distill.c b/tools=
/testing/selftests/bpf/prog_tests/btf_distill.c
> index f0900b47fd487..b0e66d6bd9520 100644
> --- a/tools/testing/selftests/bpf/prog_tests/btf_distill.c
> +++ b/tools/testing/selftests/bpf/prog_tests/btf_distill.c
> @@ -775,6 +775,76 @@ static void test_distilled_loc(void)
>  	btf__free(btf1);
>  }
> =20
> +/* btf__relocate() takes split BTF; non-split BTF has no distilled base =
and
> + * must be rejected.
> + */
> +static void test_relocate_non_split_err(void)

[ ... ]

> +/* Relocation against base BTF that is itself split must be rejected. The
> + * long name in the split base's own base puts the split base's name off=
sets
> + * beyond its own string section.
> + */
> +static void test_distilled_base_split_base_err(void)

[Severity: Low]
BPF code uses the kernel multi-line comment style with the opening /* on
its own line and the comment text starting on the next line.  Should the
multi-line comments above test_relocate_non_split_err() and
test_distilled_base_split_base_err() follow that style?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-btf-reloca=
te-split-base-v1-0-5d742a416c02@Blackchamber.io?part=3D3
