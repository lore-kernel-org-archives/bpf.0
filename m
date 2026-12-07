Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796673942;
	b=rs5/H4tulGmHKnwFwNIYBPJNLRLDC6MwQpg+iJ3hrjGn0DGmiFlwhY4wQIywp5qcrOZr
	 0ItLX5Fkxzwu6wXk1l640C0sSEECXVNQTnfBlF0pSb0byRBha3kDF+a4VBdxkIIutTe+t
	 94M5HxxwONoOirZTK+DHnbretRnfvHLsNpsyH58DfNCBE/+nmgjQlqqrTRBtNzpdSU4hD
	 5657q2o2dLFPeKZ/KaKyFiA9K9oqOJL4ojZWvGI9q2JjWKamRRd7A5iyTkFPPXfUTn1D6
	 2eeh18HUGXaBPF2r1LbsgLuzWReh4FCK3FIOpnp7WHMZFDUizIaqKTxj0ry9W+aM6QQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796673942;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=6LE9kOY+0wCQWS/8s6cEFwX1GqLij0T11aYtxayW0tY=;
	b=iZDLRXM76QQyJt8h1VS/j6+WpZQc3DyPUZYgSce/Ys6z1Y3SSH7gOQFdJomhPgiyjI2O
	 nLy+hsvWQh1TfLdiDJxyksH1qbF6UPsnETiqtMND5T5Z5fwKAoZPnZuP9SmO5KY4agLPQ
	 xQBgIrUcYzZG2i8F2VJvFKPuGqx47E2kKs5Fda9HAVNdT0YG80tW8q6//MYhAhzpeA6M0
	 Fyy/FNfw3dBQtqk8BJA06eU2GPQna5trF8ykmh0MbhfTuwpzeAnKzO6Dawj1TrcU4pw4H
	 b++HVWTV2YSa9MHVHnlJFkKshz6vE68T7RAwUrU7qjzFsBRAsY0Sx+0aYhC7/b0GSwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jsak7R0R;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC97F606A681
	for <bpf@vger.kernel.org>; Mon,  7 Dec 2026 20:05:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jsak7R0R
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 882E21F0093B;
	Mon,  7 Dec 2026 20:05:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796673942;
	bh=6LE9kOY+0wCQWS/8s6cEFwX1GqLij0T11aYtxayW0tY=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=Jsak7R0RoK/WLaL0vJS5xkW1hgzOvb8ruF2dFeFtS8LyA/IV2r1i5Jbd2eEzyKD3m
	 kLpYkK8oli8vdCyx0AhLbn9ufTCmdQSbJEz+EEVhYor0F1+A56rJiPsN68+BrsCRc5
	 tUol3OhAVBfsBi25imZw//DjHD5NzMXudO6bliP4fbKpXCdmEV0Ak7UDpRnBISHYKQ
	 82EezZap1bybAGtUVpxI5Pl17R5v1FdJgR2ypVKaEyvRIf6UPIjyn/pRSKTaiuWczX
	 9pi6xRqd+QZ8gc0GgRvjpuAALJqfKMS2eyb23u5saZMskRZKODHA9Qo40AANFm5Q2+
	 BfCu3ALdrdDFQ==
Message-ID: <sashiko-outbox-254971@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v3 2/2] selftests/bpf: Test enum value
 relocations of an ALU imm
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yonghong Song" <yonghong.song@linux.dev>, bpf@vger.kernel.org
In-Reply-To: <20261207185940.26668-1-yonghong.song@linux.dev>
References: <20261207185912.26513-1-yonghong.song@linux.dev>
 <20261207185940.26668-1-yonghong.song@linux.dev>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 20:05:42 +0000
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
- [Low] selftests/bpf: test_enumval_imm() ignores prog_fd and poisoning
  checks
--

commit 1a92d823638941ac24df919e7c3956239ea66ddf
Author: Yonghong Song <yonghong.song@linux.dev>

selftests/bpf: Test enum value relocations of an ALU imm

This commit adds the enumval_imm subtest to core_reloc_raw to exercise
CO-RE enum value relocations of 32-bit and 64-bit mov immediates against
vmlinux BTF enumerators.

> diff --git a/tools/testing/selftests/bpf/prog_tests/core_reloc_raw.c b/to=
ols/testing/selftests/bpf/prog_tests/core_reloc_raw.c
> index 51f42b02a267f..aad90e9dff0f0 100644
> --- a/tools/testing/selftests/bpf/prog_tests/core_reloc_raw.c
> +++ b/tools/testing/selftests/bpf/prog_tests/core_reloc_raw.c
> @@ -309,9 +309,52 @@ static void test_bad_local_id(void)

[ ... ]

> +static void test_enumval_imm(void)
> +{

[ ... ]

> +		prog_fd =3D load_core_relo_insns(btf__fd(btf), insns, ARRAY_SIZE(insns=
), NULL, 0,
> +					       enum_id, str_off, 0, true);
> +		ASSERT_HAS_SUBSTR(log, tests[i].fits ? "patched insn #0" : "value out =
of range",
> +				  tests[i].name);
> +		close(prog_fd);

[Severity: Low]
Should test_enumval_imm() also check prog_fd and instruction poisoning,
as test_early_core_relo() does in the same file?

For out-of-range cases, bpf_core_patch_insn() logs "value out of range"
and calls bpf_core_poison_insn() so the program fails verification.
Without checking prog_fd < 0 and "substituting insn #0", a regression
that skips poisoning or returns a hard error instead would still pass.

Similarly, without checking prog_fd >=3D 0 when tests[i].fits is true, a
fitting case that fails to load after patching insn #0 would go
unnoticed.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207185912.2651=
3-1-yonghong.song@linux.dev?part=3D2
