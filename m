Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796583354;
	b=cLZLJlaIe9HELI26xfqTV3/3UK2GKz21wFTcQ08h//5NpokxLDqm/ITmpjZCVuCFyp/c
	 FzulZeUhepoUtMbAyHvsmIizlJssTy2aDMPpHpiBkN99tGcPwjvcedXxrqKBlEneF/S66
	 vDs9vyHVm7v3FxrOYUfWZdBK9dDUauY7UeEAYrmwuHddoHb6B3czmUgsokXJ8US9jB7TE
	 4CF5NqT60wNoIzpL/Igd5/o/GsoiHLLjgnlOr6P2nr1fI+ryGP49SCywtYoruOKUl8dCS
	 NwxV4ze319at5OMALdPoXz3akvKmC5nhq6myWGPxnpMArpQgcH545ZK4ck2WsrAJe0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796583354;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=J9iL7NVWgjKHvkoJXnbxZzF/kTvEwPs+LDJDRGHryz8=;
	b=uQA+7v/2cJf/eRPIVfcaa2VNexzvcx8HA+dPaSOShRbmO2GMxqYmpfLwOn+FFSGlF9ng
	 qQ8GRIuzWJ2UFjjFK3OYmK2n4CBXuDuUqeM7Py+Ah8TGmFL6favuBch+Cp4SCyTV5YhPN
	 zuw/bXVQ+jXDLW1Aa7MIUDv8ac0xkAjAHPJeLHF/Z9+WHncmfyfQZk3bZXlb/MQuirCX8
	 SN8T+oH5gqp4OUiCtr1LLHUWmcnjTjSse2e/4rO2i1PnYq6xQhXpALmoyExbX1Y/agY3y
	 I5KrZka+XJ3on/SIGr0ID2hDdQCqoTHh/8TrLrMOInCq1dS/alJcCfL1YIYO6H8tofA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IjTSOq5s;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00426606A31F
	for <bpf@vger.kernel.org>; Sun,  6 Dec 2026 18:55:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IjTSOq5s
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AA1D51F00A11;
	Sun,  6 Dec 2026 18:55:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796583353;
	bh=J9iL7NVWgjKHvkoJXnbxZzF/kTvEwPs+LDJDRGHryz8=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=IjTSOq5sgZHb7Kfku/ijZVQVHeDCkuVGEfRHh7lvAwTtktiQJqlPYHCznyIGt9YrL
	 HOG6KRGw04sphwhCT9D1XHmDsO9X+HeKCfqx2ELyYO3leqP39FeObgMejKtQH8r5o3
	 X6/5+98m6sqqEQFPX2aladBKUMOs7WqMd+CldGwyNPALZznNurlPgdFrByUKuqGUDI
	 bE5Sh7AA66E5HmMGJIahsR66mFq1p8ebh5CasAkEjGnTXommwuYbVukNgXg93++29C
	 Y1OTNhG6NbppG1o1YuAPs7RYCzktyEmdHQEW+GIVoUe7mdSVkypBok2I+2mJYGS4A5
	 MJ890pPyn+0dQ==
Message-ID: <sashiko-outbox-252736@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v2 1/3] libbpf: Poison an ALU relocation whose
 value does not fit in the imm
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yonghong Song" <yonghong.song@linux.dev>, bpf@vger.kernel.org
In-Reply-To: <20261206183046.35522-1-yonghong.song@linux.dev>
References: <20261206183026.35420-1-yonghong.song@linux.dev>
 <20261206183046.35522-1-yonghong.song@linux.dev>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 18:55:53 +0000
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] libbpf: insn_imm_fits() accepts negative targets for BPF_ALU
  with bit 31 set
- [Medium] libbpf: insn_imm_fits() uses local imm sign for pre-v6.0 enum
  heuristic
--

commit 9a071a2b570637837cb712dba106c3da7cfad613
Author: Yonghong Song <yonghong.song@linux.dev>

libbpf: Poison an ALU relocation whose value does not fit in the imm

This commit adds range checking in bpf_core_patch_insn() for ALU and
ALU64 CO-RE relocations, poisoning the instruction and warning when the
target value does not fit in the 32-bit immediate.

> diff --git a/tools/lib/bpf/relo_core.c b/tools/lib/bpf/relo_core.c
> index b54227faf670f..b2c863294d56a 100644
> --- a/tools/lib/bpf/relo_core.c
> +++ b/tools/lib/bpf/relo_core.c
> @@ -1031,6 +1031,20 @@ static int insn_bytes_to_bpf_size(__u32 sz)
>  	}
>  }
> =20
> +/*
> + * ALU zero-extends imm, ALU64 sign-extends it. BTF before v6.0 has no s=
ign of
> + * an enum, so accept both forms when bit 31 of the local value is set.
> + */
> +static bool insn_imm_fits(const struct bpf_insn *insn, __u64 val)
> +{
> +	bool zext =3D val =3D=3D (__u32)val;
> +	bool sext =3D (__s64)val =3D=3D (__s32)val;
> +
> +	if (insn->imm < 0)
> +		return zext || sext;
> +	return BPF_CLASS(insn->code) =3D=3D BPF_ALU ? zext : sext;
> +}

[Severity: Medium]
Can insn_imm_fits() accept negative target values for 32-bit BPF_ALU
instructions?

Because struct bpf_insn::imm is signed __s32, an unsigned 32-bit local
immediate with bit 31 set (such as w0 =3D 0x80000000) satisfies
insn->imm < 0.  If a v6.0+ target kernel defines that enumerator as -1,
sext is true and insn_imm_fits() skips poisoning.

BPF_ALU then silently zero-extends the patched immediate to
0x00000000ffffffff at runtime.  Pre-v6.0 BTF only produces zero-extended
values where zext is already true, so restricting this relaxation to
BPF_ALU64 would avoid corrupting BPF_ALU relocations.

[Severity: Medium]
Is checking insn->imm < 0 the right heuristic for pre-v6.0 signless
enums?

If a negative local BPF_ALU64 enumerator (such as r0 =3D -1) relocates to
a positive value in [0x80000000, 0xffffffff] from a v6.0+
BTF_KIND_ENUM64 or unsigned BTF_KIND_ENUM, zext is true and
insn_imm_fits() skips poisoning.

BPF_ALU64 then silently sign-extends the patched immediate to a negative
value at runtime.  This also affects in-kernel CO-RE in
kernel/bpf/relo_core.c, where pre-v6.0 signless BTF never applies.

Conversely, on a pre-v6.0 kernel, a non-negative local BPF_ALU64
enumerator relocating to a negative target value is now falsely poisoned
even though it fits in imm.  Checking target BTF/enum metadata from
bpf_core_calc_enumval_relo() would handle both cases.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206183026.3542=
0-1-yonghong.song@linux.dev?part=3D1
