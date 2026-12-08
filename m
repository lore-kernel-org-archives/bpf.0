Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796753948;
	b=ljf7kLwDKgxAbu8LwkPSUv8vtakSDECsV2vBNKLYK3MWCDdcQ3DGRvUDb0OZNU5ESjYk
	 EGXX64s0xpeASgQS50dMB0i/bfRo3X4RVb8ZZEWKR3tcco8LtP7hgqotxm+gias32XLoK
	 ELb/eScx9AyG3cyX2AoELbfP8kAgchrHW6miE3U+FFOE1cayV07KQRA8UVbcyH3dEqGSE
	 YNbAS0wgBaS3LNhzP2ZSCvMR49j+CAHyk2zkLJy2HV4LiuHkDvZIoCmGNs7QY33wk4WKZ
	 4P04nBCumZxpsEJ6CYrK00nEgf/BYqGiPZRLOLpugDUEwFnc3KDX9YcQpkkJGLjIlkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796753948;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=V6CkNeK8ZlCsnQZKscZyxI+AOOcSHyB1XfKvcmnSEHw=;
	b=SAHfyPUpGr2skkClzqTpHIu9LRjcU+rtc4VHjgjWaudrRE+RkeoojGrNpFNFEwUcAfsn
	 u4oIIr9A+B6GZlxpQKDcnhS7kNXi7wn+10YJKQ9uPbMm7Y59dOH/WYWl2tQw12yKnoNEF
	 fKizxZWirDldSCM5Fw93GyK5xdpE4+kRAddsvgDUwtOYdZ1W2iEt2YZ9Z2Ki+C0I1zb7L
	 joz7KWnlYAWlAa3HBICT5+xzK/DnZVgfue8ywvNbt0+JAuBAzmFf/pXauuysHS6C9TRdY
	 lCc7oSzvlO9R9xmmaOjGEfwMVXfvmypLWMY1nDk6H7U3Mf4Lrc+FHVcBtMFzlnfsoIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MOBYR+Wb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A47E606A68A
	for <bpf@vger.kernel.org>; Tue,  8 Dec 2026 18:19:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MOBYR+Wb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4541E1F00A1B;
	Tue,  8 Dec 2026 18:19:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796753948;
	bh=V6CkNeK8ZlCsnQZKscZyxI+AOOcSHyB1XfKvcmnSEHw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MOBYR+WbcaZmlvgrAiMmIzi1xI9Fz5v/SO13SBZhBs9yHsoqvWorrHMmhA/fN9425
	 Dq3GVUbGaDsZimZH8RWPLdAxTeLek90GelqIPI/71QLNDRV2bUBqkTqqN1HYViOe5g
	 EPgRlerTbullsA6JJ19qWHpaqneMhX4xUje5JtZc/mwjLCTme26kvZHKcwv2g+EnUx
	 fBOoRikCkJyB1bXEIzOrT4jpACMbXBYgnDipZz9WipuqpCXMZOUkZmvjj/5TD/IhS9
	 VMNwrnDP/AkLKvYZkZEdG0VMRPUFZpqtK9pzgAXxl4TXUfqqKluZjvkB07OeFjn8Em
	 2cunUUo+njAjA==
Message-ID: <sashiko-outbox-257247@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v7 6/6] selftests/bpf: Add test for attaching
 fentry to a module with bpf_token
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?VG9rZSBIw7hpbGFuZC1Kw7hyZ2Vuc2Vu?= <toke@toke.dk>
Cc: bpf@vger.kernel.org
In-Reply-To: <20261208-bpf-relax-get-next-id-v7-6-92919eb64f08@toke.dk>
References: <20261208-bpf-relax-get-next-id-v7-0-92919eb64f08@toke.dk>
 <20261208-bpf-relax-get-next-id-v7-6-92919eb64f08@toke.dk>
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
Date: Tue, 08 Dec 2026 18:19:07 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] selftests/bpf: missing env.has_testmod skip check in
  serial_test_token()
--

commit a60b6f34eaf2fd59c52f07b2259e55d73e4dcd85
Author: Toke H=C3=B8iland-J=C3=B8rgensen <toke@toke.dk>

selftests/bpf: Add test for attaching fentry to a module with bpf_token

This commit adds the obj_priv_fentry_module subtest to serial_test_token()
and a BPF program priv_module.c that attaches an fentry program to
bpf_testmod_test_read using a bpf_token.

> diff --git a/tools/testing/selftests/bpf/prog_tests/token.c b/tools/testi=
ng/selftests/bpf/prog_tests/token.c
> index 6499db1704bb0..b16b9b4d3d456 100644
> --- a/tools/testing/selftests/bpf/prog_tests/token.c
> +++ b/tools/testing/selftests/bpf/prog_tests/token.c

[ ... ]

> @@ -1195,6 +1224,14 @@ void serial_test_token(void)
>  		};
>  		subtest_userns(&opts, userns_obj_priv_freplace_prog_fail);
>  	}
> +	if (test__start_subtest("obj_priv_fentry_module")) {
> +		struct bpffs_opts opts =3D {
> +			.cmds =3D bit(BPF_BTF_LOAD) | bit(BPF_PROG_LOAD) | bit(BPF_BTF_GET_FD=
_BY_ID) | bit(BPF_BTF_GET_NEXT_ID),
> +			.progs =3D bit(BPF_PROG_TYPE_TRACING),
> +			.attachs =3D ~0ULL,
> +		};
> +		subtest_userns(&opts, userns_obj_priv_fentry_module);
> +	}

[Severity: Medium]
Should this subtest check env.has_testmod and call test__skip() when
bpf_testmod.ko is unavailable?

priv_module.c attaches to bpf_testmod_test_read, so on configurations where
load_bpf_testmod() fails (such as CONFIG_MODULES=3Dn), priv_module__load()
fails and breaks the previously passing token selftest instead of skipping.

Because subtest_userns() runs the callback in a forked child, the
!env.has_testmod check, skip message, and test__skip() call need to happen
here in serial_test_token() before invoking subtest_userns().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-bpf-relax-=
get-next-id-v7-0-92919eb64f08@toke.dk?part=3D6
