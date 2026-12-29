Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798510601;
	b=ofZQn1aD7ceQDbkRxBUnegk5ufE1wtBooDterinbqp7n0yjaJu6zilGwPmV2PzH4jDiF
	 mJ6pmXNGyLpD815+i3PaM4vRsueYAQhqZvfUcYn3O/DpR2eGbjARToerhhvTE+m9+P9df
	 tYnN1KosGCA5A3AIZoy7ksPhrMY2i5PMyw1IAtfEcEWn7G9McPxsQBa1xUUDxjvmokD/3
	 7vFMAICi7/+NLGlbfqKbJ/W5R1N9bDPTTOBCMwvyMDCdBZtJHtVTKbR3fffl0ySkfoodm
	 Uv9HXwLk59qUR3sHmOzfgqTlXtUP826LNOGqClO5Hy7YRPFVHYTkyBkPPYulvwt4knA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798510601;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ACP4S2io4wl1xxOvidTnc7WZO6fg0Tgi2tQnrfWOPb8=;
	b=t4AYuMojg2QVJnZozIAVYXeyEALsSxI9vnuicKURNTdAZBGjyDIHYYQDWeBPa39i4oPy
	 nwubnE4ppAi867PrsRdI6cmidkO0klds2uVMDbsYUhCTcBmZ5FvDCZhdz6LdOn53N5qXP
	 FBY7DRelAhOZKKAIGAZw0VbxTW7lf6KhaB0Gv5qJ5ytId3WvSdOkb5HzmkBfmvMJJ57o5
	 GsK/+GgjjcNfh+XRznBcxSKYYetf61RQF1ddCGTPXBRw43XtMpxx0qitJq4ile5qgK/k6
	 CuiK0jMKM/SB6oQFZtopxsy5/UmQVXdYYwIPXZsVWnn/tSMgML/sVufTM+GE3oKzzNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b6E3aor0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B361606A31F
	for <bpf@vger.kernel.org>; Tue, 29 Dec 2026 02:16:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b6E3aor0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D00611F000D9;
	Tue, 29 Dec 2026 02:16:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798510601;
	bh=ACP4S2io4wl1xxOvidTnc7WZO6fg0Tgi2tQnrfWOPb8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=b6E3aor0rqEyWTMY9WQAAyF2q2YXbThPteYCw6bcw9KhGZ+vnEH5HUVNlnlxhu+bN
	 Ugeg33ky5Jf9T91qkJ3oKWhMOhqYSoWE1XWMKtZAzR28rZ8EKfL3bUuGO2LZxzRQCP
	 qJRFq/gIFK8LxBIY8vjvo6OEm8L0r1Co94BEWHOP8Jjt7MxYku6Q9mX2hEjix5MtkI
	 JeKnx/9qAHUC1nXQZlQ5AHF2bFbntzwROeowxsCmbIW4tVtcvp+W4LDbT0LjylIM/M
	 CgM2oG2J8Xfkq+DDnFDGu3LiTrFWzZ9zlZuW1VOVbhqhkHRAZsNUvEVf9NIfvO/ymJ
	 H8iOONzDG8fNQ==
Message-ID: <sashiko-outbox-291079@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next 2/2] selftests/bpf: test 1-hop struct hash
 FWD/ENUM64/FUNC_PROTO invariants
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ichimoku Kagenou" <elmokinghamae259@gmail.com>, bpf@vger.kernel.org
Cc: ojeda@kernel.org, gary@garyguo.net
In-Reply-To: <20261229020518.52512-3-elmokinghamae259@gmail.com>
References: <20261229020518.52512-1-elmokinghamae259@gmail.com>
 <20261229020518.52512-3-elmokinghamae259@gmail.com>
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
Date: Tue, 29 Dec 2026 02:16:40 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] selftests/bpf: split_struct_hash_1hop omits variadic FUNC_PROTO
  dedup case
--

commit e1014a522fd665fc15267623093c5c0ca6237df2
Author: Ichimoku Kagenou <elmokinghamae259@gmail.com>

selftests/bpf: test 1-hop struct hash FWD/ENUM64/FUNC_PROTO invariants

This commit adds the split_struct_hash_1hop subtest to btf_dedup_split to
test 1-hop struct member hashing across base and split BTF.

> diff --git a/tools/testing/selftests/bpf/prog_tests/btf_dedup_split.c b/t=
ools/testing/selftests/bpf/prog_tests/btf_dedup_split.c
> index 5e0feaf46d17c..323c6da3f3f4a 100644
> --- a/tools/testing/selftests/bpf/prog_tests/btf_dedup_split.c
> +++ b/tools/testing/selftests/bpf/prog_tests/btf_dedup_split.c
> @@ -743,6 +743,101 @@ static void test_split_funcs(void)
>  	btf__free(btf1);
>  }
> =20
> +static void test_split_struct_hash_1hop(void)
> +{

[ ... ]

> +	/* Distinct variadic FUNC_PROTO (void (*)(int, ...)) must remain in spl=
it BTF */
> +	s_fp_var =3D btf__add_func_proto(btf2, 0);
> +	btf__add_func_param(btf2, "a", s_int);
> +	btf__add_func_param(btf2, NULL, 0);
> +	s_p_fp_var =3D btf__add_ptr(btf2, s_fp_var);
> +	btf__add_struct(btf2, "Some", 8);
> +	btf__add_field(btf2, "__0", s_p_fp_var, 0, 0);
> +
> +	err =3D btf__dedup(btf2, NULL);
> +	if (!ASSERT_OK(err, "btf_dedup"))
> +		goto cleanup;
> +
> +	/* Only the 3 types for the distinct variadic Some (FUNC_PROTO, PTR, ST=
RUCT) remain */
> +	ASSERT_EQ(btf__type_cnt(btf2) - btf__type_cnt(btf1), 3u, "split_type_cn=
t");

[Severity: Low]
Does this test actually verify base-vs-split deduplication equivalence for
variadic FUNC_PROTO as the commit message describes?

btf1 never adds a variadic FUNC_PROTO, so s_fp_var only checks that a
distinct split-only variadic type stays unmerged in btf2.  Adding a matching
variadic FUNC_PROTO in btf1 and btf2 (or updating the commit message to
describe this as a negative test) would align the test with the changelog.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229020518.5251=
2-1-elmokinghamae259@gmail.com?part=3D2
