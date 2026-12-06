Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796582750;
	b=smFRTFx76a6rfNN2+kOok84XNjPfJKpw9gc6SkGXptuJ6QVwvFnmZuWmmZVnhXV3EsuB
	 SN+qDKsREp8jibeBPDl/XQiproZyUekJDVljfMN+lhLgRnijIvFf/ca6EZlYxelnGESMC
	 ogzyVKIJkyQyIBFwysEdEF9z/zW2O4+r085PsEHDRuWNxh1p5qaE7348w/k2YNNS4Zhp4
	 PjilTauUG5pDl3SD5eQ0k22ghtOoJ6B3t/99jzdLCLdb9UbZY427AqT+92yVSReaMYWWK
	 RMI6UiWh/dyYTjkah/Nqm5+agP+2k/FGxq4wFqNLrJeMV6g7ET86oBgorKdn4pXaclQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796582750;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=qmqBLu4z5gWAj7FBPL5xeitNaS4grY3snge8bdFKWaU=;
	b=d1ipAozk1m9zr0WXvpVDfD2dDGFeozk4bLDju6P07RhQbzAt2BvfvfqOff3FSHgbi2QZ
	 P/hmuwYjN3R2Oyasm47gQn8pAABBOfxKOdyItLiOvxDqSnlfkst4UwuzK4DJjtoQ0l4h6
	 DhqnaWOg56qP8ASkDPNJoKJCrj8EajHlhNlUZPJeUCDIs4oUBRFksQJvE9aVWDuiu/+t6
	 33O3wVThUd70UrialCInHAZ7uOvT8nPLByP0a9esr2NuOKheXZQj4zLG7miNhOnXns11U
	 p5ChpFjNOTED6VIRtb8s4lkrEnqUqu/lNAkMeGUHCD+S/N7Ehrf17vfXGQflTxEPtOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZMabfqTq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71369606A31F
	for <bpf@vger.kernel.org>; Sun,  6 Dec 2026 18:45:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZMabfqTq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E6C091F0092B;
	Sun,  6 Dec 2026 18:45:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796582750;
	bh=qmqBLu4z5gWAj7FBPL5xeitNaS4grY3snge8bdFKWaU=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=ZMabfqTqad/QX1Str2PL6Uuo0CZ1fFAGdcmMt+0ljmB13GWio1I90za/xjZ85vPcC
	 NowoNhcKwSrlFOHBwg/gNtvJdXTtpwGZii2s95gPU/DTVIcVP5Ld/BlFj95FzbRjmX
	 Bl4kpR6DRA0JANROQNYMgTiz4kDUpVGiQN1kLrqWLxJkEdd4HhVm65tUwKqZfATg1H
	 5F60t/no2dGhH21/lJ7Wc//6X74jtJhYpEjd8ysbyBt8eCFMSCBb7oW28eVGs5x22L
	 lFmMm0KaHFDySFlmzTZVmjC7srbZZJxNo8FlkSmYJSj+l6qu+aquirid1kFMtx9A2A
	 gOKHsGUplyDPQ==
Message-ID: <sashiko-outbox-252722@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v2 2/3] selftests/bpf: Test enum value
 relocations within the imm range
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yonghong Song" <yonghong.song@linux.dev>, bpf@vger.kernel.org
In-Reply-To: <20261206183056.35592-1-yonghong.song@linux.dev>
References: <20261206183026.35420-1-yonghong.song@linux.dev>
 <20261206183056.35592-1-yonghong.song@linux.dev>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 18:45:49 +0000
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
- [Medium] libbpf: insn_imm_fits() misvalidates ALU/ALU64 relocations
  when insn->imm < 0
- [Low] selftests/bpf: non-standard multi-line comment style in
  core_reloc_types.h
- [Low] selftests/bpf: long fields in core_reloc_enumval_pai_output
  break 32-bit hosts
--

commit abe3499e5c8c9039fc0150d35f9a169be305857b
Author: Yonghong Song <yonghong.song@linux.dev>

selftests/bpf: Test enum value relocations within the imm range

This commit adds BPF CO-RE selftests for enum value relocations on enums
with the preserve_access_index attribute whose target values fit in the
immediate operand of ALU and ALU64 mov instructions.  It covers existing
target BTF cases along with new 8-byte enum and negative value cases.

[ ... ]

> diff --git a/tools/testing/selftests/bpf/progs/core_reloc_types.h b/tools=
/testing/selftests/bpf/progs/core_reloc_types.h
> index 6d758e74bd586..ff41479f522e8 100644
> --- a/tools/testing/selftests/bpf/progs/core_reloc_types.h
> +++ b/tools/testing/selftests/bpf/progs/core_reloc_types.h
> @@ -1219,6 +1219,17 @@ struct core_reloc_enumval_output {
>  	long uint_val2;
>  };
> =20
> +struct core_reloc_enumval_pai_output {
> +	int named_val1;
> +	int named_val2;
> +	int anon_val1;
> +	int anon_val2;
> +	long uint_val1;
> +	long uint_val2;
> +	long int_val1;
> +	long int_val2;
> +};

[Severity: Low]
Will the long fields here and in test_core_reloc_enumval_pai.c cause
core_reloc/enumval_pai to fail on 32-bit hosts?

BPF compiles long as 8 bytes, while 32-bit userspace compiles it as 4 bytes
and overflows signed 32-bit long for the 0x80000001 and 0xffffffff
initializers in core_reloc.c.

Because run_core_reloc_tests() compares data->out against test_case->output
with raw memcmp(), the layout mismatch breaks the test on 32-bit hosts.
Using long long or int64_t would keep the layout identical.

[ ... ]

> @@ -1355,6 +1372,38 @@ struct core_reloc_enumval___err_missing {
>  	anon_enum___err_missing f2;
>  };
> =20
> +/* 8-byte target enums, whose relocated values fit in the int enumerator=
s of
> + * the local enums
> + */

[Severity: Low]
This isn't a bug, but BPF code uses the modern multi-line comment style with
the opening /* on its own line and the comment text starting on the next
line.

[ ... ]

> diff --git a/tools/testing/selftests/bpf/progs/test_core_reloc_enumval_pa=
i.c b/tools/testing/selftests/bpf/progs/test_core_reloc_enumval_pai.c
> new file mode 100644
> index 0000000000000..5c66826f7a6da
> --- /dev/null
> +++ b/tools/testing/selftests/bpf/progs/test_core_reloc_enumval_pai.c

[ ... ]

> +/* 4-byte enum with values out of the range of int, so it is unsigned */
> +enum named_uint_enum {
> +	UINT_ENUM_VAL1 =3D 0x80000000,
> +	UINT_ENUM_VAL2 =3D 0xfffffff0,
> +} __pai;
> +
> +/* signed enum with negative values only */
> +enum named_int_enum {
> +	INT_ENUM_VAL1 =3D -1,
> +	INT_ENUM_VAL2 =3D -2,
> +} __pai;

[Severity: Medium]
Can insn_imm_fits() from commit "libbpf: Poison an ALU relocation whose
value does not fit in the imm" silently mis-relocate enums like
named_uint_enum and named_int_enum whose local enumerators have bit 31 set?

tools/lib/bpf/relo_core.c:insn_imm_fits() {
    ...
	if (insn->imm < 0)
		return zext || sext;
	return BPF_CLASS(insn->code) =3D=3D BPF_ALU ? zext : sext;
}

For a BPF_ALU instruction with insn->imm < 0 (such as w0 =3D 0x80000000),
zext || sext accepts a negative signed target value like -2 and silently
loads 0xfffffffe instead of poisoning it.  Pre-v6.0 BTF always has kflag 0,
so bpf_core_calc_enumval_relo() already zero-extends it (zext is true).

Similarly, for a BPF_ALU64 instruction with insn->imm < 0 (such as -1),
zext || sext silently accepts a positive unsigned or enum64 target value in
[0x80000000, 0xffffffff] and sign-extends it to a negative value at runtime.

Conversely, for a BPF_ALU64 instruction with insn->imm >=3D 0, a negative
32-bit target value from pre-v6.0 BTF has kflag 0 (zext true, sext false)
and is wrongly poisoned.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206183026.3542=
0-1-yonghong.song@linux.dev?part=3D2
