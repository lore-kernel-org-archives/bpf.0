Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796627414;
	b=Ye5d4aakPa4l4bkDnnpWYFtoyGbIi46jIHUpanloc6poeQGThpv6wgTxHB6PK0F18Awc
	 AZXenL92c3L/hpbKRMFDx2BnbsrL5qC7is3F3oOEGT097zlPXZfmxYfpX4lh9Xo/xFph+
	 pWtC6/8S+rLHtJO5Q1kD49riw5JW5hIY69Gg02TSpjE7R/KYKljUxFcoUWx4P+zNlwwOD
	 5EFe8uULJg9BqQ4QMSUXvOEl5IeJIPymUXYtqw++go5Wx+I4rvw1GDSONCZj6aoSojlOO
	 cG+BBG2jTBhmbqNYGKeFfEpU+DJu0tEoDhrPeF6clio+oYpqPMDqgTE6b530B1eF1Jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796627414;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=ki1hOU/dxT/zMpKSh9qT5KwWXDaYdSIGQZW7v45nLpw=;
	b=elXM3g7GBH11oZHYldBE7Hu/6joBJ/MDglMiCyYWORyxWKQACd7W8fo0trKIvkpwTiP4
	 dZkbChR3FjkQHH1zTba+qBwrZVPQN9i4Yu2PqQopVy6Usi5OVOlY59BB+e4cItmvrWlye
	 WjhYiJDSmHkYpM+FWKKsddbAwiu1/NaxcyptC3uQhbI0A2cKkQ8EEYOL62ASSgfU9oMs5
	 yeTDm28DlyzfMr0kt/mC180CemPxG0Wxi+ixjpVXvZIVbVqgyxHVf3pv9+t6fsN4JzM0C
	 mKekSbG2pJ1Nc9jwEIOvAuYAmvU0ES35i/XtDslt6Z/u+jgE+1wHYhWPA42ZB7UDEcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QZMPo853;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E47CA606A31F
	for <bpf@vger.kernel.org>; Mon,  7 Dec 2026 07:10:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QZMPo853
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 57B781F00A12;
	Mon,  7 Dec 2026 07:10:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796627413;
	bh=ki1hOU/dxT/zMpKSh9qT5KwWXDaYdSIGQZW7v45nLpw=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=QZMPo853ZjpvAD2nRERkHgGBH/U8CsgQhjn1Zz3Gr+tfa7nMPoGwK5BfFzNreu712
	 RQiuX49AV6ew9h1/F+3QRrdlmxE0UgOcGwMjnwh9yKGjM50JT7p5n+wgS6osflFbsI
	 81mLhJy07XB6ueKYJ4ACWdGWE6DPILq8pcO6d80NmaB7dOgGgnV5XflInHH/YwMFqi
	 Dv3kuZMLTQfa+Tu/EWiN8k1kKjjogTmf8lvNDZMAAwZa7NdC302vg72i91E/07jUCw
	 KD1cQ57YR97Py7bDS7dYpfBajgcTcLvsXzOSk+TA+YSC1JxU1Tx0UGRTznpb4iuc9b
	 h8HaeAxlKGY2g==
Message-ID: <sashiko-outbox-253449@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next 2/2] selftests/bpf: Test 32-bit results whose
 range is not computed
Reply-To: sashiko-reviews@lists.linux.dev
To: "Swarn Priya" <priya13swarn@gmail.com>, bpf@vger.kernel.org
In-Reply-To: <20261207065554.1051065-3-priya13swarn@gmail.com>
References: <20261207065554.1051065-1-priya13swarn@gmail.com>
 <20261207065554.1051065-3-priya13swarn@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 07:10:12 +0000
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
- [Low] selftests/bpf: weak w7 =3D=3D 0 check in
  not_known_shift32_lower_half()
--

commit 96dedcfd3c574c64ce34cf618c6772038926e0ec
Author: Swarn Priya <priya13swarn@gmail.com>

selftests/bpf: Test 32-bit results whose range is not computed

This commit adds BPF selftests verifying that 32-bit shifts and signed
division/modulo with a range including 32 zero-extend the upper 32 bits
while leaving the lower 32 bits of such a shift unknown.

> diff --git a/tools/testing/selftests/bpf/progs/verifier_alu_range.c b/too=
ls/testing/selftests/bpf/progs/verifier_alu_range.c
> index 649739cc93157..e000bf2b121de 100644
> --- a/tools/testing/selftests/bpf/progs/verifier_alu_range.c
> +++ b/tools/testing/selftests/bpf/progs/verifier_alu_range.c

[ ... ]

> +BAD("not known: the lower half of a 32-bit shift by 31 or 32 is not know=
n")
> +__naked void not_known_shift32_lower_half(void)
> +{
> +	ALU(31, 1, 128, 127, "w7 <<=3D w6;" UNLESS("w7 =3D=3D 0"));
> +}

[Severity: Low]
Does the w7 =3D=3D 0 check actually catch the verifier computing bounds for=
 a
32-bit left shift by 32?

With w7 in [128, 255], odd values shifted left by 31 already produce
0x80000000, so w7 =3D=3D 0 is unprovable for shift count 31 alone.

If is_safe_to_compute_dst_reg_range() fell through to
scalar32_min_max_lsh() for count 32, tnum_lshift(subreg, 31) would
falsely zero bits 0..30 while leaving bit 31 unknown, so this test would
still pass.

Testing "w7 >>=3D w6;" UNLESS("w7 =3D=3D 0") or masking out bit 31 before t=
he
check would catch unsound bound computation for count 32 as well.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207065554.1051=
065-1-priya13swarn@gmail.com?part=3D2
