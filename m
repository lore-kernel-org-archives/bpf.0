Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797311490;
	b=TPALEh0Z9MxaBTTAkjjAoMWTT/FHdPOjp41msJKGuPgiNq0IauPrBNIqpe+oZNHgJAek
	 PBcmFsSrksg2Tliz0fZCNzD3iciqM2VLBHAKMhJIKqn3xAjfgMqGEdwA2Ffi2d0iB3q2t
	 gRzSv3Dcj0u6nKr8aOR+dsQdf3V1KxS0oR4aQfs0MFDxnDOUTVbVcnpVoGiOSK9fKW0CW
	 l+VyheGHv1m08CCMTiRTgbbGCd+TA1GkBKPVRnrpE5Byy7vGee1xlwtaq2jt5evkrPnux
	 wL0dil/3/5gyeUXLOtrkGynon/xzAOhTOgbWJgvqG6ZVWokFzua1oMlAwHz/wVgL9+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797311490;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=kYiVMkncAO60xVwumG9RPvyiP0QgaxDOzQNnqLTw31E=;
	b=eVvJn6YjxX27YEYar0MDbhQ9PH0Lr1+ouB6oLCnujs9aayH2wZDSHtRd/T2DtPEAVtWZ
	 lLqQ7w2fvkf7u/yO8tCaVr4Les0rP3DXp2Ut2/Gzd+cx2m6n2bNYeNhf7qpOwT7P0iCk2
	 FG/MPvsKpDeRfY8yWerLiJeb3nPAvDXdibBJ0Fzo+wEYOKfk1M6gKemt1YzxrWNaH0JQp
	 fsQnhlfEtpXooyljtZvaRdFvo5YdCJgQfr1ArGNwQdKMgIxWgAc8zQHv85yBB7e3BF/Rf
	 dlAl2/w4vY6TVr1G5tQDQzL9wtRKrgwXS+icWZE+RXuWGuCcwYhW7wj/8zF2Kv2Qh3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=InTa1qn3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 797D4606A31D
	for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 05:11:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=InTa1qn3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4400E1F00936;
	Tue, 15 Dec 2026 05:11:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797311490;
	bh=kYiVMkncAO60xVwumG9RPvyiP0QgaxDOzQNnqLTw31E=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=InTa1qn3i/0rCRPPhzDVq/wuytp9bgBQxRvzOIOvSXiO9Sd9084olwjf2+Sjm8aNS
	 lmhv6WS0eGcmuZhxqr7l4U9RKPgshVLtQbWGaX+Ycyd7a4BsI6RXP7WpVE1oiHIbWA
	 LVzRbIwPa/DA4GdW1q8QGeeFdO/HuGx32PdYvUNEwvDwQz9zRl6gYDVQ05S8K6+VPi
	 iu0hYexJDoYYLQ5LA0/WXaJt7dcZthATFYNAb5Ws4urGmI5d9+DtHgfYnzS7AwGq+P
	 vyFfFlMkRZgVfM3VkDYTNorFe0KtfqSbLUsLa7CvSDZ3Qg1L7HhyHx2B7Lfz5HhCDW
	 ig2i4V9O4EWug==
Message-ID: <sashiko-outbox-269999@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next 2/2] selftests/bpf: Test BTF dedup of a
 recursive typedef
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ahmad Wicaksono" <supersonix03@gmail.com>, bpf@vger.kernel.org
In-Reply-To: <20261215050257.8235-3-supersonix03@gmail.com>
References: <20261215050257.8235-1-supersonix03@gmail.com>
 <20261215050257.8235-3-supersonix03@gmail.com>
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
Date: Tue, 15 Dec 2026 05:11:29 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] selftests/bpf: non-split BTF dedup test placed in
  btf_dedup_split.c
--

commit 93f9b32a057ac7be506894b46a0da53bfe172fa3
Author: Ahmad Wicaksono <supersonix03@gmail.com>

selftests/bpf: Test BTF dedup of a recursive typedef

This commit adds a dedup_typedef_cycle subtest to btf_dedup_split that
runs btf__dedup() on a BTF containing a self-referential typedef cycle
and validates the resulting types.

> diff --git a/tools/testing/selftests/bpf/prog_tests/btf_dedup_split.c b/t=
ools/testing/selftests/bpf/prog_tests/btf_dedup_split.c
> index 5c15a6b7f4fb9..c183ff3752ca7 100644
> --- a/tools/testing/selftests/bpf/prog_tests/btf_dedup_split.c
> +++ b/tools/testing/selftests/bpf/prog_tests/btf_dedup_split.c
> @@ -668,6 +668,59 @@ static void test_split_loc(void)
>  	btf__free(btf1);
>  }
> =20
> +/*
> + * Go can form a type cycle through a typedef, e.g. "type P *P". Struct =
[5]
> + * is checked against struct [4] before the copies of P are deduped: mem=
ber
> + * 'a' records [6] as the hypothetical equivalent of [2], so member 'b'
> + * compares [6] with [8] structurally, following P -> PTR -> P.
> + */
> +static void test_dedup_typedef_cycle(void)
> +{
> +	struct btf *btf;
> +	int err;
> +
> +	btf =3D btf__new_empty();
> +	if (!ASSERT_OK_PTR(btf, "empty_btf"))
> +		return;
> +
> +	btf__add_int(btf, "int", 4, BTF_INT_SIGNED);	/* [1] int */

[Severity: Low]
Should test_dedup_typedef_cycle() live in dedup_tests[] in
tools/testing/selftests/bpf/prog_tests/btf.c instead of btf_dedup_split.c?

Every other subtest in btf_dedup_split.c exercises split BTF, while this
test only deduplicates a standalone BTF created with btf__new_empty().
Standalone BTF dedup cases (including "dedup: recursive typedef") live in
dedup_tests[] in prog_tests/btf.c, so running ./test_progs -t btf/dedup
will miss this test.

Also, the added "int" type is unused by the rest of the test.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215050257.8235=
-1-supersonix03@gmail.com?part=3D2
