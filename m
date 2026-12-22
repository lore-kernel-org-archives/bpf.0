Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797974214;
	b=sJqcUk6nzAKW5GMBTWLvAYqXrBE0wOGS3FOJzcpYrW3cr+HFlfLOT0C4hD1ugP9t82F7
	 wNEFdN41YsXCsTF6xaokfLxHZEDSg3iCLfl/05s9ARcPAu5jmCXW7dgjVqiM9XI6sNDkX
	 2/SsQeO3cbj6x2mURYUWmQ1chJado4F2yLQBqhQonvzV5RpbjWogaY2FfrvZbhZ3fv6w4
	 TS4IEhraZx2Fbu5yBSQPntNLFzseDrj70AUyuXYQM+N5Gb9+3+y3QInF6JhJl9jC4YbKE
	 8z93U63KgQLeB66H8khODowGK4f8V++KssF5Mrz5rvAf3hMcA5jWZXY7c+Abelv3QIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797974214;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=5A/olaJksHtiLEmY06wSntNUWMZAdVILohRspkbbSuk=;
	b=v2x2ofuE342CabGaa4xgaqtntywf22nq/RuMFQEcbEEW2MLvIJDXu4DFQTPrw+wBPukp
	 pieRFS7hPedHmBg3+4/SnQFM1vq8awVYKDlWVHFQDh6Jijg0ejK5GJilCgqdJ9sxMRzsC
	 SfpAxF1/eSiSEizfwlJ9jm7S5DPICrXHIh5t56p5ePPaibrY1h37SIaBY0xLeJ7UtlTMG
	 14BkcycT75MvpP+xaC8CBHR2WD8oxJQ2xl5p7okPdUHaHRpIEscmcq6DnpXQ683ml7swv
	 eCHESj4usHg+fyVSgd/jgj+9830WcY/FdYfFYGKjopwtHT6f8xHzrYjwKPQOCxXp9eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="F/hcR8++";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 389B1606A31A
	for <bpf@vger.kernel.org>; Tue, 22 Dec 2026 21:16:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F/hcR8++
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 025EC1F000D9;
	Tue, 22 Dec 2026 21:16:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797974214;
	bh=5A/olaJksHtiLEmY06wSntNUWMZAdVILohRspkbbSuk=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=F/hcR8++q1VQa31EIlFZT1kNR8xfA/LWZ89/mySI4gUPcheA5nyAzKoMc8+VmsYoQ
	 oBxhEaSxDjQ7sFuvY4nqC9e1nxU25baSZgDTwQOm3kXReiZZejN5ahISzQ0ytmqmdV
	 RBOStazEJro8hzFFm1soMiVeO0G9zlsQOyOQSsJcz7/QWnbln52E/y0C0pg6F7z+jJ
	 Xwx/nHcwZnmvM0en3q8352cxrpDRV4WT7K0WviQDUVfRAdgfnBM4mYSQBkk1b1rDqv
	 njLnRIFyiza9w/q3c1ch5WuaZmon8bNUgd0NxwGNPxtJ8w5myu8G+DzlizYu5nYxS8
	 VD1oTWt1K6hkw==
Message-ID: <sashiko-outbox-285027@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v2 2/2] selftests/bpf: Test xlated dumps of
 signed probe loads
Reply-To: sashiko-reviews@lists.linux.dev
To: "Vinicius Sampaio" <vldsampaio@pm.me>, bpf@vger.kernel.org
In-Reply-To: <20261222210905.43708-3-vldsampaio@pm.me>
References: <20261222210905.43708-1-vldsampaio@pm.me>
 <20261222210905.43708-3-vldsampaio@pm.me>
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
Date: Tue, 22 Dec 2026 21:16:53 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] selftests/bpf: probe_memsx() xlated check fails on riscv64
  and loongarch
--

commit 02ee77366317448c966d5854e96adcaeaf566a7c
Author: Vinicius Sampaio <vldsampaio@pm.me>

selftests/bpf: Test xlated dumps of signed probe loads

This commit adds __xlated checks to the arena signed load test and adds
probe_memsx() to check translated dumps of regular signed probe loads.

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
Will these consecutive __xlated() checks fail on riscv64 and loongarch,
or on x86_64 and arm64 kernels built without CONFIG_BPF_JIT?

In tools/testing/selftests/bpf/test_loader.c, push_disasm_msg() sets
on_next_line between consecutive __xlated() patterns unless separated by
__xlated("..."), so validate_msgs() requires them to match adjacent
lines.

When bpf_arch_uaddress_limit() is non-zero, bpf_do_misc_fixups() in
kernel/bpf/fixups.c inserts address-limit guard instructions around each
BPF_PROBE_MEMSX load.

The weak bpf_arch_uaddress_limit() in kernel/bpf/core.c returns
TASK_SIZE on riscv64 and loongarch, as well as on x86_64 and arm64 when
CONFIG_BPF_JIT is disabled, since those configs select
CONFIG_ARCH_HAS_NON_OVERLAPPING_ADDRESS_SPACE without an override.

On those targets, the three signed loads are separated by guard
instructions in the xlated dump, causing probe_memsx() to fail.
Inserting __xlated("...") between the three load expectations should
keep the test passing across all enabled architectures.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222210905.4370=
8-1-vldsampaio@pm.me?part=3D2
