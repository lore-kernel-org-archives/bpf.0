Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796739416;
	b=gSUYLIEm3uH12YO2EYOF2Kp8FbQ4vM3Pc5hFCA5z1i9iOhHYx/eN0wiccmSS364MCsxl
	 PrF0Et4xO/K+pMkiCuWga31GP6Z8JRixCCpf0N/jKG7VlGm8aT4FzfET/FmW+BOCqb+jg
	 9fi0BfN7EXp9llO1dR40z2fVY9YDDANl8ypYr7+HYaq41uwA8OW1bP2I0/S395ln411/m
	 PAjw150vIGMy1dTUz2jpTy++JQ9RCZcDGlwU5nGbF2694RtPQubTmW+ktuWMRTSwtC9n9
	 eEoezOtflOgnS4IucUH4IkzWAdoAkvyp25TAczwm6aWY/P+WWuZFJXv5mzrYE2K0OpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796739416;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/IBwb2hrGs/JSKmrf6i9apaDcyLFgEXK+4jTGEhWheE=;
	b=sspN8hunplIraRPE3Hc4Pg6mRdmJN4KRLxyUyUIJGQVBBpcLFF0AfSHGuxKhHgpNuvVh
	 GGhWN+4xIOlFxqNvGB0bUIAXgWJFZObY4DuWdmDgLFzgUBCNPH1yQKQaV75A7D8otS4Zy
	 2AOxxe/yWFvLcbCwQILooZYrVzaHSktQsLMe22/wHhcVQLMDPwILyFCOBD2uSTmFjB6+c
	 nPIDVbpy7+ZBO6o12tTzNMB9IixNE1A+KlWAIdZB6mY3HTbFnvcnymGyBGCGHSjAkDptl
	 S4BLjn9hSDtGvi0h6Iv3qmhu0F9jMEmRWXACsBDb7bjsUUG9sTQMj9zAeVzY0/0EIdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T92owvdJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E84E4606A687
	for <bpf@vger.kernel.org>; Tue,  8 Dec 2026 14:16:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T92owvdJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7B8571F0092B;
	Tue,  8 Dec 2026 14:16:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796739415;
	bh=/IBwb2hrGs/JSKmrf6i9apaDcyLFgEXK+4jTGEhWheE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=T92owvdJEGjrMlDIkfWylwrXTX4A+TnENHa+k1ICaoLnCXYkbdaHFhvAkP6NyueZM
	 bJUpm5nH98UM4yXxqOjfrSIkxZNv53Vw/UfdOoAEUG6YqCgV8GLFGdqwQsbzP//ejA
	 qVyHFkWseuFU0Z0GysCfGo9S3tk2s3nuUlCFCKkPJCV0jIJxrYdpfphYbwrbXrshdC
	 J/+tT8TdaI3gHp2xpqT7DJ6uF3C2VShTrUE5s4fJRyTY9MXPhza85kjH0aaIv0/hX5
	 d2JJsXhGYYyTDNtgBk4VregK/Y5UhbRkcKFUVmSe/o9kbZk4gXDoqaHjN37Uj/2Q0J
	 eG413mCzVokSw==
Message-ID: <sashiko-outbox-256719@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v6 6/6] selftests/bpf: Add test for attaching
 fentry to a module with bpf_token
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?VG9rZSBIw7hpbGFuZC1Kw7hyZ2Vuc2Vu?= <toke@toke.dk>
Cc: bpf@vger.kernel.org
In-Reply-To: <20261208-bpf-relax-get-next-id-v6-6-e021465980af@toke.dk>
References: <20261208-bpf-relax-get-next-id-v6-0-e021465980af@toke.dk>
 <20261208-bpf-relax-get-next-id-v6-6-e021465980af@toke.dk>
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
Date: Tue, 08 Dec 2026 14:16:55 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] selftests/bpf: missing env.has_testmod skip check in
  serial_test_token()
--

commit 1752fc092c49e2a303ebe13a72b45c8953d4c993
Author: Toke H=C3=B8iland-J=C3=B8rgensen <toke@toke.dk>

selftests/bpf: Add test for attaching fentry to a module with bpf_token

This commit adds the obj_priv_fentry_module subtest to serial_test_token()
and a companion BPF program that attaches fentry to
bpf_testmod_test_read() using a BPF token.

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
Should this subtest check env.has_testmod and call test__skip() before
calling subtest_userns()?

priv_module.c attaches fentry to bpf_testmod_test_read, which requires
bpf_testmod.ko.  When load_bpf_testmod() fails (for example, with
CONFIG_MODULES=3Dn), env.has_testmod is false and priv_module__load() fails
instead of skipping, breaking the token selftest suite.

Because subtest_userns() forks a child process and test__skip() updates
env.subtest_state in the caller's address space, the env.has_testmod
check, skip message, and test__skip() call need to happen in
serial_test_token() before subtest_userns().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-bpf-relax-=
get-next-id-v6-0-e021465980af@toke.dk?part=3D6
