Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798647346;
	b=zlwEpaQYOxedw0EagttjWySDnTXn3Lg6FvyWZfNokblRDzPCuUaq1AFkLMguf/P+2RnX
	 KtxUyPjaGBrReWhxgDbTC8ToyOkCTgKHgDQ1a3+UigMKRXt2sLaSoBFB8HukIRdUvoRoF
	 dgUE8+YMYLrO6g2HlzI7zlSztVU+Z9ChGfLnkBU0F00dAtO8NC2MUHqkm6S3t7daeTmPk
	 ctrM1bohprIG/4JSK4bjrej2AnYJPqC0ZdQ/h59ZilLzzvt2yb67gpeYNqfVUAyMQUQdL
	 5EPiAw5VfjkEPXLBeFJl+PSvnm8Znn0Fpq8AFma4NShzplepmZ2wYXkOQbsysHzCOyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798647346;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=In15oFnBfIGyfJJqhowAFoP58cw3t+ihDef3lrAv434=;
	b=Cek0EpZ+SmC4AwnZSX/yJbbrZDUC30E/xk0hW7CrbhHkYiwLl++rnHQpO4spsGz+inzB
	 U/KlWPvHdP3zefeb/pVMU1VM2VYUBUSQb5W8/Ij5hXUxXpHsVY5AKTjnHLptw0wZfN2eY
	 ZSRxhcC5J3NoqzOh6ktJJ6ql41w/Rd2CpCnXeg2iHCeMEVmR/cgSgpOEPh4DyGsXwe/Mf
	 yyAwHfXGnVJs0u0sST2rlcHK5BpbH2cjLUgC1RC4yp3CfLgi+vaH/z5xdpgJ02KqSvPLg
	 lqRoCmJV4ke9fWsgziZn3W8lkupBR9XTCvhqr2rFqn6qnKygwlC17ekPvViBsSz5vAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VpfaKzgm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BE5C606A31F
	for <bpf@vger.kernel.org>; Wed, 30 Dec 2026 16:15:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VpfaKzgm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F33531F000D9;
	Wed, 30 Dec 2026 16:15:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798647346;
	bh=In15oFnBfIGyfJJqhowAFoP58cw3t+ihDef3lrAv434=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=VpfaKzgm+lGOTcakD4fe+OwllzBZmX22DJ7oIAfdNqiy7xMOXmUjLuBKy8x3/hX0m
	 pRYlQJK0sW8aG2vmRpMvI1IHgz9y+M259jOjsHTmvuMoAgClYRrzz2dnunlhIhBtNb
	 GaB1KQ0F8hjJsJ7zghLI+12O8y3muhHd1paobrS6qRM1pU1lCGX5Wj3W40Hrw2DHTa
	 3+RSKzEJHeF4Y9I9D1YC9HB20bBDOWaGg58VDQRXAxJtEOifG82/xyLtu9s006HAft
	 qeq8fpxTtHEFEEMcx4aHNsXe7EMwo8sMssL1Xhb56eiEr8LkROOsz8E3LukNQ8b4DG
	 c2v/AHpinVGGw==
Message-ID: <sashiko-outbox-293051@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v3 10/10] selftests/bpf: Add tests for the ring
 buffer record API
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kumar Kartikeya Dwivedi" <memxor@gmail.com>, bpf@vger.kernel.org
In-Reply-To: <044ec57dcd3ac281bbee35a4a9ae6c6731180e6d.1798645332.git.memxor@gmail.com>
References: <cover.1798645332.git.memxor@gmail.com>
 <044ec57dcd3ac281bbee35a4a9ae6c6731180e6d.1798645332.git.memxor@gmail.com>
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
Date: Wed, 30 Dec 2026 16:15:45 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] selftests/bpf: test_ringbuf_rec() fails unconditionally on
  32-bit userspace
--

commit 05e45daa915ecb0f4b2dab5f75910a1eb71aa813
Author: Kumar Kartikeya Dwivedi <memxor@gmail.com>

selftests/bpf: Add tests for the ring buffer record API

This commit adds BPF selftests covering the libbpf ring buffer record API
(ring__next(), ring__release(), ring__rewind(), ring__invalidated(),
ring__new(), ring__free(), and ring_buffer__wait()) for both regular and
overwritable ring buffers.

> diff --git a/tools/testing/selftests/bpf/prog_tests/ringbuf_rec.c b/tools=
/testing/selftests/bpf/prog_tests/ringbuf_rec.c
> new file mode 100644
> index 0000000000000..eef3c66d02583
> --- /dev/null
> +++ b/tools/testing/selftests/bpf/prog_tests/ringbuf_rec.c
> @@ -0,0 +1,509 @@

[ ... ]

> +void test_ringbuf_rec(void)
> +{
> +	page_size =3D getpagesize();
> +
> +	if (test__start_subtest("basic"))
> +		subtest_basic();
> +	if (test__start_subtest("rewind_discard"))
> +		subtest_rewind_discard();
> +	if (test__start_subtest("manager"))
> +		subtest_manager();
> +	if (test__start_subtest("standalone"))
> +		subtest_standalone();
> +	if (test__start_subtest("overwrite_basic"))
> +		subtest_overwrite_basic();
> +	if (test__start_subtest("overwrite_invalidated"))
> +		subtest_overwrite_invalidated();
> +}

[Severity: Low]
Should test_ringbuf_rec() skip on 32-bit userspace builds?

In libbpf, ringbuf_validate_rec_api() returns -EOPNOTSUPP when
sizeof(unsigned long) !=3D sizeof(__u64), and ringbuf_map_ring() leaves
r->overwrite_pos NULL.  All six subtests fail on 32-bit userspace
instead of skipping with test__skip().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1798645332.gi=
t.memxor@gmail.com?part=3D10
