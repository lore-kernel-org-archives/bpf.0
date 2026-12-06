Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796582804;
	b=0pbFOcNzFqUjiLKdSnVLa9VDutSjPY5AhwKBAefOkHRhGgkeVGMegCLPBMZ3PtZU07R+
	 YmfX5UNxcT07UgCshpmyn50OMu58BZGUe/O/EfY0TYJgiTtji/TMX8SgHibOdHyZYk0/p
	 66ULqEgtRPIldS14xDk5kV12aXaZzHGUNnXVF8haEDR0zubc3AL8IqcLWfzEj5/7ef/5z
	 z6pEpKi+fX1QbNhhhi5YW9MnMdgb+A0IxOQynjLrMA/CO3a/wKpU50lRYvGqo21F+THAm
	 q5tPV0n35Aq6GOFPla86WKHcFxtmzM8o6Ll4+TaBIeMrUF40WhREdYyFe4EOLjneH0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796582804;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=19zGUixmyHRT9hDhxW1hCKQVlhTrn2M8FsitZV4fZ3w=;
	b=02VuXt2ooal51iuO0Ftsf3GlJlFgZ9pi//lWKkeJq9p1VtHVWXpmvUboWL2Eapg3CBdL
	 CVnlxBSSzMsnYfoeCXz/0xsT7K+z/PJPeWFBq2M4E7vIPEMlbX1pab1jl50pavgS7JB+1
	 vDcfTN+jaOKqYAktsU939M4/ozpIdDejn9zkYtUyxWVsA503g546p5hyE0uCKS1zr00bS
	 b534hkyyPEWbK085J6X1WWoRURCZ0gPVvPXjGvqm84+QnaijU/5qJU0FNHhfKFQ/Pg74t
	 NysK3Y5eor3GkI83ovuVIyAiaT+IVqTzpVxvbgLr55q+TVL3+Ci9CfQSzLHpDI+hghw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NnFye0Ky;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4E04606A31F
	for <bpf@vger.kernel.org>; Sun,  6 Dec 2026 18:46:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NnFye0Ky
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BB2E51F0092B;
	Sun,  6 Dec 2026 18:46:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796582803;
	bh=19zGUixmyHRT9hDhxW1hCKQVlhTrn2M8FsitZV4fZ3w=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=NnFye0KyHyUms/k8YhtqimbIBgObD1xHpacILINW4R/joBzajOGoq0oH5zYw6u3Ry
	 lXQyDnrLaPT8a9kQWSmRmM18EgJEcTnjtnrV8YCg0WPhT0r5eXBPNTK9fnPvqoEMGI
	 8BBVbAxAs0IASPS/PBJfo/QRRVONDIdL9oKNkkwE3Vmj5PvIZw+dGoNlw/+1OIY65Y
	 A3GopCebIY1s1++MgARveszpdzAMcVkNXJnfV+OE+NQ+rLkLQdKfoFwXzxa1l0Pz/D
	 YJvURatCqLAPF5WcT5AkNElxH/VVEto6n9mMeiVEYcKbQkCeQfldmVK3txd6SoqJib
	 DpVdITKdYxKCg==
Message-ID: <sashiko-outbox-252723@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v2 3/3] selftests/bpf: Test enum value
 relocations out of the imm range
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yonghong Song" <yonghong.song@linux.dev>, bpf@vger.kernel.org
In-Reply-To: <20261206183107.35661-1-yonghong.song@linux.dev>
References: <20261206183026.35420-1-yonghong.song@linux.dev>
 <20261206183107.35661-1-yonghong.song@linux.dev>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 18:46:43 +0000
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] selftests/bpf: ENUMVAL_PAI_ERR_CASE tests fail when Clang
  emits LD_IMM64
- [Medium] libbpf: insn_imm_fits() accepts negative values for 32-bit
  BPF_ALU mov
- [Low] selftests/bpf: non-standard multi-line comment style in
  core_reloc_types.h
--

commit 0e47040148358328306b984e48e87539dee4f3b0
Author: Yonghong Song <yonghong.song@linux.dev>

selftests/bpf: Test enum value relocations out of the imm range

This commit adds four out-of-range enum value relocation error test cases
to test_core_reloc_enumval_pai, verifying that libbpf poisons relocated
immediates that do not fit in the mov instruction.

> diff --git a/tools/testing/selftests/bpf/prog_tests/core_reloc.c b/tools/=
testing/selftests/bpf/prog_tests/core_reloc.c
> index e22798b1341f4..410d5848e17ed 100644
> --- a/tools/testing/selftests/bpf/prog_tests/core_reloc.c
> +++ b/tools/testing/selftests/bpf/prog_tests/core_reloc.c

[ ... ]

> @@ -976,6 +981,10 @@ static const struct core_reloc_test_case test_cases[=
] =3D {
>  		.anon_val1 =3D -0x10,
>  		.anon_val2 =3D 0x20,
>  	}),
> +	ENUMVAL_PAI_ERR_CASE(___err_too_big),
> +	ENUMVAL_PAI_ERR_CASE(___err_too_small),
> +	ENUMVAL_PAI_ERR_CASE(___err_int),
> +	ENUMVAL_PAI_ERR_CASE(___err_uint),

[Severity: Medium]
Will these error subtests fail under test_progs-no_alu32?

In tools/lib/bpf/relo_core.c, bpf_core_patch_insn() only checks
insn_imm_fits() and poisons out-of-range immediates for BPF_ALU and
BPF_ALU64, while BPF_LD (LD_IMM64) patches all 64 bits directly without
range checks.

test_core_enumval_pai() only gates on
__BPF_FEATURE_ENUM_PRESERVE_ACCESS_INDEX without checking for ALU32
support (such as __BPF_CPU_VERSION__ >=3D 3), so data.skip stays false
under -mcpu=3Dv2.

Because UINT_ENUM_VAL1 (0x80000000) is zero-extended into 64-bit
out->uint_val1, Clang lowers it to LD_IMM64 under -mcpu=3Dv2, so
enumval_pai___err_uint loads cleanly and fails obj_load_should_fail.

Similarly, on a Clang build that includes LLVM PR #232498 without the
separate mov-lowering change in LLVM PR #246702, Clang emits LD_IMM64
for all enumval relocations and all four error cases fail instead of
skipping.

[ ... ]

> diff --git a/tools/testing/selftests/bpf/progs/core_reloc_types.h b/tools=
/testing/selftests/bpf/progs/core_reloc_types.h
> index ff41479f522e8..d1eff8b83be3a 100644
> --- a/tools/testing/selftests/bpf/progs/core_reloc_types.h
> +++ b/tools/testing/selftests/bpf/progs/core_reloc_types.h
> @@ -1404,6 +1404,50 @@ struct core_reloc_enumval___negative {
>  	anon_enum___negative f2;
>  };

[Severity: Low]
This isn't a bug, but in commit "selftests/bpf: Test enum value
relocations within the imm range" earlier in this series, the multi-line
comment above enum named_enum___enum64 starts text on the opening /* line:

tools/testing/selftests/bpf/progs/core_reloc_types.h:
	/* 8-byte target enums, whose relocated values fit in the int enumerators =
of
	 * the local enums
	 */

BPF code uses the modern kernel multi-line comment style with the opening
/* on its own line.

[ ... ]

> +enum named_uint_enum___err_uint {
> +	UINT_ENUM_VAL1___err_uint =3D 0x100000000ULL,
> +	UINT_ENUM_VAL2___err_uint =3D 0xffffffff,
> +};

[Severity: Medium]
Does insn_imm_fits() from commit "libbpf: Poison an ALU relocation whose
value does not fit in the imm" accept negative target values for a 32-bit
BPF_ALU mov?

tools/lib/bpf/relo_core.c:insn_imm_fits() {
	bool zext =3D val =3D=3D (__u32)val;
	bool sext =3D (__s64)val =3D=3D (__s32)val;

	if (insn->imm < 0)
		return zext || sext;
	return BPF_CLASS(insn->code) =3D=3D BPF_ALU ? zext : sext;
}

For a local unsigned 32-bit enumerator with bit 31 set, such as
UINT_ENUM_VAL1 =3D 0x80000000, Clang emits a 32-bit BPF_ALU mov whose
signed immediate insn->imm is negative.

If target BTF (a signed BTF_KIND_ENUM with kflag=3D1 or BTF_KIND_ENUM64)
defines that enumerator as -1, bpf_core_calc_enumval_relo() produces
0xffffffffffffffffULL, where sext is true and zext is false.

Because insn->imm < 0 is checked before BPF_CLASS(insn->code) =3D=3D BPF_AL=
U,
insn_imm_fits() returns true and patches insn->imm =3D -1 instead of
poisoning, which the 32-bit BPF_ALU mov then zero-extends to
0x00000000ffffffff at runtime.

Checking BPF_CLASS(insn->code) =3D=3D BPF_ALU first and returning zext
directly prevents BPF_ALU from accepting negative target values while
still allowing pre-v6.0 BTF (where kflag is 0 and values are always
zero-extended) on BPF_ALU64.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206183026.3542=
0-1-yonghong.song@linux.dev?part=3D3
