Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797587582;
	b=KWqGvxL62ruQEtFrhW9idEfyg7wXhzS+7Ud/7FpNDEL7afxxgRwpghmltsZLe7yDqeRM
	 Bl1VVTQkP/hwo2W90VjrsRYMnJQJZyvEm254lYeMndGnFEZuEoaEdiS2uRnIole50xGcn
	 wFUo9O5/b0EteGAvU/oniXP4n51KUbqFa+dYej62+TULzVrbr2rx4xrrVp33D2a81gBvC
	 Sf6Ohwwp2pB1WA3N445ILbkV+SoKOvc7Bhq+Kc+1KCpcB4Mugh5+0yD5Xfxz8iK1ECWHG
	 dCOF+11UjB0UQcZe+TgVmQiT+z1L8ruK6o3TISj/zosD5x1Qqv7uGqO3S0bCLCdyfUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797587582;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=NZ6Wr04G6sFDB4/aQ/JhZdXCaK8rZG+CTQUuqRZAna4=;
	b=R/cgwiYbwSGx+uy5Z9ZRMo2Zpmz3kVfVnow74nTQbcGvFST62CmztwU7RLbLYRL6eKzo
	 iBR/RjrWnwqC+lHGfgJFQ+/EuiZhAJPn6m7Jzj0uNRfIWcrqfbOmbFIcasfQAF7K+9NoL
	 Ckvg/s6QlQlEhAf8/vUv9P+GpF6T0tQBt48uijcTo56qaJ7P/kKL3VGCra2HFKCMsKyAj
	 mEoVGy/9BnE55nUhiHNMfsVpOk8e2CELCArw2f0I6k9znbUfgtIr7asYF81x1Ux0Lq/oI
	 MVtbQ9NhP7A3jf3lwS05zAOoFk3HHnPv7CkalLFXblph0brd7YO9DpvQfUQJdw1bAnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="A/xhlO7F";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCB83606A32F
	for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 09:53:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A/xhlO7F
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A6BF51F000DA;
	Fri, 18 Dec 2026 09:53:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797587582;
	bh=NZ6Wr04G6sFDB4/aQ/JhZdXCaK8rZG+CTQUuqRZAna4=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=A/xhlO7Fa7/0EoWSobItA7KwelyI0zpHMUkFyrvkfrlovDMS+pCNAZQmrnLv1PaQ3
	 pVbsSt8AETQzH3kmSRTt4edNGLrM59J0IrDM+YiO/fBzyEEI5h898aLgP7krpUCX1R
	 4ZyxjjV1L6nc9/JBv5h61NFQORQkZizrxmqlU1cpq5V3qyc3hSzjtBHcGR9ymW4xtV
	 knlpmZFbyOEGYL4x5QAMx+TyLbY4HE/6YPHDIbCiKJ7px7kttS3FAZ5pnClT1QfGR7
	 scoEKRcofjTnzD++LP6FyK9ttCIImLfp6vL/fro7fPmb0xTTrQFhvGhKiU9omyteiZ
	 vptTihpBTvVIg==
Message-ID: <sashiko-outbox-277239@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH bpf-next 2/4] selftests/bpf: Test xlated dumps of
 signed probe loads
Reply-To: sashiko-reviews@lists.linux.dev
To: "Vinicius Sampaio" <vldsampaio@pm.me>, bpf@vger.kernel.org
In-Reply-To: <20261218094419.1352408-3-vldsampaio@pm.me>
References: <20261218094419.1352408-1-vldsampaio@pm.me>
 <20261218094419.1352408-3-vldsampaio@pm.me>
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
Date: Fri, 18 Dec 2026 09:53:02 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] selftests/bpf: probe_memsx() __xlated() fails on riscv64 and
  loongarch
--

commit e52caa74db0e1519796808b9299c9dcbe3f9d502
Author: Vinicius Sampaio <vldsampaio@pm.me>

selftests/bpf: Test xlated dumps of signed probe loads

This commit adds __xlated() checks to the arena LDSX disassembly test and
adds a new probe_memsx() test to verify that translated dumps expose
BPF_MEMSX for signed probe loads.

> diff --git a/tools/testing/selftests/bpf/progs/verifier_ldsx.c b/tools/te=
sting/selftests/bpf/progs/verifier_ldsx.c
> index acf4f0471e4c0..e398a8076dc5e 100644
> --- a/tools/testing/selftests/bpf/progs/verifier_ldsx.c
> +++ b/tools/testing/selftests/bpf/progs/verifier_ldsx.c

[ ... ]

> @@ -453,9 +461,40 @@ __naked void arena_ldsx_s32(void *ctx)
>  	);
>  }
> =20
> +SEC("socket")
> +__description("Signed probe loads disasm")
> +__success
> +__arch_x86_64
> +__arch_arm64
> +__arch_riscv64
> +__arch_s390x
> +__arch_loongarch
> +__xlated(": r1 =3D *(s32 *)(r0 +0)")
> +__xlated(": r2 =3D *(s16 *)(r0 +0)")
> +__xlated(": r3 =3D *(s8 *)(r0 +0)")
> +__naked void probe_memsx(void)

[Severity: Medium]
Will these consecutive __xlated() checks fail on riscv64 and loongarch?

Without __xlated("...") separators, validate_msgs() in test_loader.c requir=
es
each __xlated() pattern to match on immediately adjacent lines.  However,
bpf_do_misc_fixups() expands every BPF_PROBE_MEMSX load with five guard
instructions whenever bpf_arch_uaddress_limit() returns non-zero.

Because riscv64 and loongarch select ARCH_HAS_NON_OVERLAPPING_ADDRESS_SPACE
without overriding bpf_arch_uaddress_limit(), the weak fallback returns
TASK_SIZE and places the three loads six instructions apart, failing the
test.

Adding __xlated("...") between the three __xlated() assertions allows the
guard instructions between the loads.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218094419.1352=
408-1-vldsampaio@pm.me?part=3D2
