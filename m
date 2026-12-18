Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797616154;
	b=IjuDXaqrBX0TiID9AOah2rnpI96zYv9wPvNVWGKCjVejEDp5ymmZPXU7/z4IdowXTlSl
	 PAr1+yi1HowPO4wRKd8IuySPZ2XR/IG3P2tiNV1irM42JuXz4cWGXeBKuufak0pMWe7zV
	 Lh24iOkRMSo3dPCCj9uuRDE136aRSscMGWNZpPa9p4t2opGuswZGY2NrI+bWOLTmt2NNe
	 44tsYOpldWubLk6p3aoG6xMZL8iJ2CDDMwjVUG9Bgxtka0MeFxd/oIO8DqiQIIHnvTvTr
	 Upz71YkkCT1pN9KDOtaWgzU3sSdnuLYvkLAmkXAowPt9Vk2AFm5KH7UC52Skl+ShLDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797616154;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=zVwRO4jZlicusoL0+ch5889rWlwxSZaLExo4BorxjV0=;
	b=FUkObjo945G/zCEeHrpKVyPPHEM/bzhfHgLGLCRVsPZK0QCuiRhF3sQ6ZxTMRWCstIn9
	 CTncCvqnapaIvW3Ikh985gQ11MNGZf/UXVrrt0NezZoQqCAl3zXXl07MV1xlf67CoZL+B
	 bHVi0+N8R6TwYsWIf+FJLvvTXu7/lV3MViL/I8WQ3dsZeeUVnAtG8KYUxRqGYBqmQWCaL
	 GAq3qLa7gsBbQhIe1VVRumCGP10RGf6KlRs2vQWU/h1HKF3IJX+zR3g2JMQLejVmZLqln
	 ulZj8KiZbhXYpqgp57qns7g8QZNJ9WvqS3y39HI/Lh7ZSCjNIFddiB0Wd3OzcCSRTdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZwstnJso;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFCEB606A32D
	for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 17:49:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZwstnJso
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 45C471F000D9;
	Fri, 18 Dec 2026 17:49:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797616154;
	bh=zVwRO4jZlicusoL0+ch5889rWlwxSZaLExo4BorxjV0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZwstnJsoR4uiQb2iwa4GRnSi+fHqGDYoUDmPv9kRq3yLk1+c+zSdigCl7vxEtvNSK
	 LOl/aO1O4+pvzq1XoDCsEgiIfeH52+Msv/HMI/Iz9jwOsjov6Z1z5mElidI9bdy24D
	 ZshitNifEwrKmRe0Zo0bRQWJSNl/b8xvY078ysi/DDhtAAfgjW17b2cE70u9ivOFkG
	 FCto35s/VPOMY8W68cYAI51TzACdiE2QPbVJvKvmGDnefoBLR93eDFjVMnazntzMi7
	 3KeOkMSWFD80XxvqgzHygkF0Gtxo2gYEp9978NMRXLxdL+1gu7M1ebcKXARehJfpa3
	 cAZ1s+Wegndeg==
Message-ID: <sashiko-outbox-278332@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] selftests/seccomp: Test a traced syscall(-1) on arm32
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kees Cook" <kees@kernel.org>
Cc: bpf@vger.kernel.org
In-Reply-To: <20261217224244.1431528-1-kees@kernel.org>
References: <20261217224244.1431528-1-kees@kernel.org>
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
Date: Fri, 18 Dec 2026 17:49:13 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] selftests/seccomp: expect_ENOSYS() leaves first syscall argument
  unspecified
--

commit fb98b628bf47888cdee00653bc907dab33e594bf
Author: Kees Cook <kees@kernel.org>

selftests/seccomp: Test a traced syscall(-1) on arm32

This commit enables the traced syscall(-1) ENOSYS check on arm32 by
extracting an expect_ENOSYS() helper and splitting the syscall(-101)
case into its own test.

> diff --git a/tools/testing/selftests/seccomp/seccomp_bpf.c b/tools/testin=
g/selftests/seccomp/seccomp_bpf.c
> index 66bb53bad93bc..32f17197f0222 100644
> --- a/tools/testing/selftests/seccomp/seccomp_bpf.c
> +++ b/tools/testing/selftests/seccomp/seccomp_bpf.c
> @@ -2234,27 +2234,38 @@ FIXTURE_TEARDOWN(TRACE_syscall)
>  	teardown_trace_fixture(_metadata, self->tracer);
>  }
> =20
> +static void expect_ENOSYS(struct __test_metadata *_metadata, long nr)
> +{
> +	errno =3D 0;
> +	EXPECT_EQ(-1, syscall(nr));
> +	EXPECT_EQ(errno, ENOSYS);
> +}

[Severity: Low]
Should syscall(nr) pass an explicit first argument here?

On arm32, an unfixed kernel returns the first syscall argument (r0) for
a traced syscall(-1) instead of -ENOSYS.  With no argument after nr,
libc populates r0 from an unspecified r1, so the test depends on
register allocation and would spuriously pass if r1 held -ENOSYS.

Passing a fixed value such as syscall(nr, 0) would deterministically
verify that the kernel returns -ENOSYS rather than its first argument.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217224244.1431=
528-1-kees@kernel.org?part=3D1
