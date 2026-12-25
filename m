Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798229292;
	b=G9oXKYa8/uK3yZQjatbpwP/lL6W8PcSChEl5xPXLdt4EguGhb8GMRXza5ZbpoM9pIvzi
	 8YPKdGxf7vzAN9Uxu2ykI49p2wgGKeXLxOXgFJzKZm5EYg44OIVW/Fa6WgqQabIu3sqnl
	 hjviZsRIl7lSBBea9XxlHrLUgaP99ouu4YglbDakfwiIqf5E4xtaJ5lXHQg4tXx+N4iqk
	 0komzgIZsFgU7B3fHpXDI/45UgsGwhcNQJ9+E2jZUiju4acg1J0UclKr2x4xw2grOniQ9
	 s1trlGzjr3QXvIO/Xa7PdArQZWiDBfaQogfjt5XCApLcOjXhee+eBDfUKZ/CKAy2hbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798229292;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=K7qsW8RGZFelwd/kUJcUeCgXOYX1jpbM5h/SbedtSjQ=;
	b=y1GZdS+RXiC+C8ohE5CgQlOzakcgt5yBS7XbERjSPNhN1971/aTZgVY5NkiT+UKcegEu
	 YIHfdLEqN1kbEJxW9BMQXMq0yN7G/RWlGbshtRA7TvrMWKN0eseV0JgyNtcUGBvI1mG9R
	 rsrL/LB12hSd0c0zOnhtnRg2XI9uU+5Wluzu8nk9d2eyGUAcpROo2VohayVWPZoGFvn7e
	 /D90zombo2/qLOQq/KfqGKOOJbNGD63O+n4pv/Ac8nZI1AAuLG6aJwE0lCchuWU+oxqG3
	 mXd8xBwARcw2A/X54whoIM7u+wnkxz+iYTWicqoIae7FtLtrq6nT8wE6PdUqDHfOqoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MKU2hoC6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3062A606A31A
	for <bpf@vger.kernel.org>; Fri, 25 Dec 2026 20:08:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MKU2hoC6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E4C261F000D9;
	Fri, 25 Dec 2026 20:08:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798229292;
	bh=K7qsW8RGZFelwd/kUJcUeCgXOYX1jpbM5h/SbedtSjQ=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=MKU2hoC6uE3CdWKZLLNIhgctmZp7z56dqn4xYszYeZ7Ifj8UcaI+ECCfTZj1YjUoz
	 689yOHAPFZwklvcfqGMrQJwkWl4TZhtDBiIpZ4fSmSk5FIrgq8A3nhe7KjccsjPhsE
	 8V5V27f5JDu0ldGOI6ZcCKCq4+J2n2CuKk8VuJkHW5ox43074lYPlinORReqw1oSPH
	 QsGmDtuTIzhfGc2wuH41GLBq/p04J/cQw/JA6esfK6EOI9FU8X3K+xemPPP0saEo7R
	 vW4xAEq6h3oa4xsLgK2y31mlKkzpMSmXxC1CB1NQlLg9um4CuVD2XJDxrnm0Ux4A52
	 HGORU+Lcip2mg==
Message-ID: <sashiko-outbox-288427@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next 2/2] selftests/bpf: Test jump tables in linked
 objects
Reply-To: sashiko-reviews@lists.linux.dev
To: "Swarn Priya" <priya13swarn@gmail.com>, bpf@vger.kernel.org
In-Reply-To: <20261225194432.406225-3-priya13swarn@gmail.com>
References: <20261225194432.406225-1-priya13swarn@gmail.com>
 <20261225194432.406225-3-priya13swarn@gmail.com>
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
Date: Fri, 25 Dec 2026 20:08:11 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] selftests/bpf: test_linked_gotox() fails on JITs without
  gotox support
--

commit 715843c9a2cc38c877d9c6f9edb1c8f07fc8049c
Author: Swarn Priya <priya13swarn@gmail.com>

selftests/bpf: Test jump tables in linked objects

This commit adds a BPF selftest that links two objects containing switch
statements compiled into jump tables and verifies each case at runtime.

> diff --git a/tools/testing/selftests/bpf/prog_tests/linked_gotox.c b/tool=
s/testing/selftests/bpf/prog_tests/linked_gotox.c
> new file mode 100644
> index 0000000000000..09f8460201171
> --- /dev/null
> +++ b/tools/testing/selftests/bpf/prog_tests/linked_gotox.c

[ ... ]

> +void test_linked_gotox(void)
> +{
> +	struct jt_ctx ctx =3D { .y =3D 0x1234 };
> +	struct linked_gotox *skel;
> +
> +	skel =3D linked_gotox__open_and_load();
> +	if (!ASSERT_OK_PTR(skel, "skel_open_and_load"))
> +		return;
> +
> +	if (skel->data->skip) {
> +		test__skip();
> +		goto out;
> +	}

[Severity: Medium]
Does test_linked_gotox() fail on architectures whose BPF JIT does not
support indirect jumps?

With clang 22 and later, test_progs-cpuv4 builds with -mcpu=3Dv4 on all
architectures, so __BPF_FEATURE_GOTOX is defined and skip is 0 even on
hosts without gotox JIT support.

During load, claim_used_maps() sets jit_required for programs using
BPF_MAP_TYPE_INSN_ARRAY. On architectures other than x86_64, arm64,
powerpc64, and riscv64 (including s390x), or when BPF JIT is disabled,
__bpf_prog_select_runtime() returns -ENOTSUPP and ASSERT_OK_PTR() fails.

Should this skip when loading returns -ENOTSUPP, and add linked_gotox to
DENYLIST.s390x?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225194432.4062=
25-1-priya13swarn@gmail.com?part=3D2
