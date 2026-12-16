Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797461058;
	b=c0h9vv+7/N+u7X08Uci2RCbhoJh3RMHrMijPNOsKk/t0xjPO0J+smMNl+ABgcWSST8X0
	 TKKvwCIbc2wjnvQp33gay9Qk5v9e0UXLg9K8ePcEdSgj7joC1QRWTqTroSxpNIjUiFw2G
	 hyN7gM4Eq1mo0WNNQzLvKTFYGrca3xLIbTbyc6M59ZVzj9nRtMZyTmF7/CdvjdKb1bTDb
	 S9WyusrE4SaRdeQr88L2CSRmKPrI+fTaDvRYBaBtLTEZNK/5LhWKpt4VmNtx72bdSNntw
	 oGxYngz8vvR7oBs5cl73OdCZuzrsp5GkSB5HcQLerSyLlPOicXS4DbohBwS4zhpmkAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797461058;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ZKRG+Wk6I4twbf2Q3o+/e+G0zAjClcebA3aqMqJ+yDg=;
	b=23YCzelknkf2IHU8xPrjFGat7GqYZUGKBUpLD1O6kywj5MnGNymKsIYCOzdERQgXnhVA
	 5SazUOS3IgCRlRqAUGqRVuPRVWU6jEzrurPErH2BUabrEFusXv7slZDMKiX0HPdagXC6r
	 cFzxLGMjvhhZLVDDEIRoPWW92af0iHIZk62RU3OmOfQhZ1AM4lTQBXTQdy/beN/LvSyZV
	 ofQd7bTIHUemT833uLWQJIeAlwOTxb+XFpVduIP7CKjyJcYiuykqiOq/bi0cRrhdMgVrY
	 6OP/GlNPncRtGs5WTCIcLB/Q1gymvVjLkAggMmlfmKHaNPUV+KjAk5ZViqGspdP4haQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ohWl8UIM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62D0A606A31D
	for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 22:44:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ohWl8UIM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EDD7F1F00936;
	Wed, 16 Dec 2026 22:44:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797461058;
	bh=ZKRG+Wk6I4twbf2Q3o+/e+G0zAjClcebA3aqMqJ+yDg=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=ohWl8UIMwIAR83W55M77WP2yA1576ptGzHbLoGC9mjulZyRApzfczmWMzustumSDJ
	 uBRLZ8FnJGWNst9L6HNIFeBcI047jsvpmP5mpNtYrOhXxqPhIt56VLDADDF4ZD1jvU
	 EUVL1JlzDTWULtyxtcnjnuwYMITKV8kP/C+5dFVjHsLV+ls6X06tGkmmLIk+yNEi8k
	 MgV++LzV6uWsA0yYqW/xyXdt8/coCZbiZi0W4j3mLJL95ICJj4MKYADi2NWxIHagP+
	 Yv1LS3KXSYLslSUFExGxeXfqqBQeAsUDsMlLIk1/GDJpe8m2rEN9TRgHnbBWFHZiJl
	 dQ/InvAOR9vZw==
Message-ID: <sashiko-outbox-274128@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v2 3/3] selftests/bpf: Link an outer map ahead
 of its inner map
Reply-To: sashiko-reviews@lists.linux.dev
To: "Vineet Gupta" <vineet.gupta@linux.dev>, bpf@vger.kernel.org
In-Reply-To: <20261216223623.1795514-4-vineet.gupta@linux.dev>
References: <20261216223623.1795514-1-vineet.gupta@linux.dev>
 <20261216223623.1795514-4-vineet.gupta@linux.dev>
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
Date: Wed, 16 Dec 2026 22:44:17 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] selftests/bpf: pointer-to-int-cast in ASSERT_EQ() in
  test_linked_maps()
--

commit cd50f8e4a0cfb48bde3f76de4a3e45a7c948dc3a
Author: Vineet Gupta <vineet.gupta@linux.dev>

selftests/bpf: Link an outer map ahead of its inner map

This commit adds an outer array-of-maps to linked_maps1.c referencing
map2 from linked_maps2.c, and updates test_linked_maps() to verify that
the outer map appears before map2 and that slot 0 holds map2.

> diff --git a/tools/testing/selftests/bpf/prog_tests/linked_maps.c b/tools=
/testing/selftests/bpf/prog_tests/linked_maps.c
> index 85dcaaaf27750..76de0a597891d 100644
> --- a/tools/testing/selftests/bpf/prog_tests/linked_maps.c
> +++ b/tools/testing/selftests/bpf/prog_tests/linked_maps.c
> @@ -7,13 +7,30 @@
> =20
>  void test_linked_maps(void)
>  {
> -	int err;
> +	struct bpf_map_info info =3D {};
> +	__u32 len =3D sizeof(info), id;
> +	int err, key =3D 0;
>  	struct linked_maps *skel;
> +	struct bpf_map *map;
> =20
>  	skel =3D linked_maps__open_and_load();
>  	if (!ASSERT_OK_PTR(skel, "skel_open"))
>  		return;
> =20
> +	bpf_object__for_each_map(map, skel->obj)
> +		if (map =3D=3D skel->maps.outer_map || map =3D=3D skel->maps.map2)
> +			break;
> +	if (!ASSERT_EQ(map, skel->maps.outer_map, "outer_map_first"))
> +		goto cleanup;

[Severity: Medium]
Does passing struct bpf_map * pointers directly to ASSERT_EQ() break
32-bit GCC builds?

ASSERT_EQ() in test_progs.h casts both operands to long long for %lld
formatting. On 32-bit architectures, GCC emits -Wpointer-to-int-cast,
which fails the build because BPF selftests compile with -Wall -Werror.

Using ASSERT_TRUE(map =3D=3D skel->maps.outer_map, "outer_map_first") avoids
the pointer-to-integer cast.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216223623.1795=
514-1-vineet.gupta@linux.dev?part=3D3
