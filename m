Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796714834;
	b=o/cFwWO8NaK4r+aoMTeGzmlEsENiVW6oqDQdWsADdyLbIYnN7DST9ftrXZ3dAQPFdIUB
	 t2ZmkVJjrEesuLkWZKXW+BeJk/e8ZvOv6vW3TGpQ5zqtMG2JXeaioNqpFGqtwnUCVZECH
	 ZxIUjcq3h1zNVVm8lZhPZzM+vZAwtAu3jUYkgfeK497pGgQH0RfENDaZOzQB1pZHGuLhU
	 KS4JGody5LK6iP3QsZb/rjK/R9s5kia9yahnoajctRiJZFLLZOV8Ch1fM3pfq68un4flU
	 OgvxZU5daMFam1sk6O64mhqrKuVGAGaA8EusJWeG1Ok71Y3/UGI4Js3Uth1Z9iG1frw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796714834;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=vgUycAkdLAAkO9yyflmy91x/pk/Vne+MIpeMbqGBdeI=;
	b=fu3+0Ma/WLQAtDCRZUJDMJfrXxQ0sQoyyzQmm6sNhAE3wnsDJQueNRav/mEC2PzJkZxC
	 CkWmeEkPrO56cXf7WNthUhWHj9Yn6pC0h96lS1hOa9L86WOl2nZgscHEFSL064XgKR+1w
	 f5NHRxOq2tAt0SdNE+LWDgRHiRBLDppeMHh/pWzL8Hv8UURKKBdM+tBr53gH98edauFKU
	 VQA2eCeE2J2y9mA2aru40g3s3MoXOWxz0f6YwXFsvjWeX/sr3H0J60m4Q/ZLBKStzQS04
	 tDjNP9MAHBWZMmvpeUzqxqGXhhJisWUapohwg+xNM54MT2rrrr+QHM1zB+AQ5pWmpzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aAk5C9aT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECB73606A31D
	for <bpf@vger.kernel.org>; Tue,  8 Dec 2026 07:27:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aAk5C9aT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 673E91F0092B;
	Tue,  8 Dec 2026 07:27:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796714833;
	bh=vgUycAkdLAAkO9yyflmy91x/pk/Vne+MIpeMbqGBdeI=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=aAk5C9aTMTrRrZdLEzfmAWxxFCJ2XFyCBNHaDwj1E5D/gh0sVcZGbiv+ZkOilIItD
	 opWTcMtl85xFEVWxBIfioQmQFABFzr+3gR+l6G9FwuFRPMqu07++hIoVymHvS6W0NO
	 Cztx20TtQo4psl2PUjOXMbrTL4Q/GkBxjApmxee5xwwClf+kGwFocGcQqd/B43rqYl
	 BTj3hUEuctfdNGQiJos/Lm0QmvaGWANs+s10LEKZqXcLer9NlXkPRBOI3LPv3N43Gv
	 BNpcRoxLV84NFiziZbx/1b+1/6pEzC4zGHxp2o+4XNr59kDDDfBA9uJIyOipV0HTob
	 sevuHWfXL68Ag==
Message-ID: <sashiko-outbox-255921@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf v2 2/2] selftests/bpf: Test raw_tp test_run ctx
 backing for tail calls
Reply-To: sashiko-reviews@lists.linux.dev
To: "Pragyansh Chaturvedi" <r41k0u@ubuntu.com>, bpf@vger.kernel.org
In-Reply-To: <20261208070905.128385-3-r41k0u@ubuntu.com>
References: <axPUDKyHAFXUXdp_@x1c>
 <20261208070905.128385-3-r41k0u@ubuntu.com>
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
Date: Tue, 08 Dec 2026 07:27:13 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] selftests/bpf: missing __pragma_loop_unroll_full in target()
  ctx loop
- [Low] selftests/bpf: target() skips a[0], leaving bytes 0..7 unchecked
--

commit 9c83973cee61d1718aa8d3111eec56b1be904486
Author: Pragyansh Chaturvedi <r41k0u@ubuntu.com>

selftests/bpf: Test raw_tp test_run ctx backing for tail calls

This commit adds a tailcall_raw_tp_ctx selftest to verify that
BPF_PROG_TEST_RUN backs a raw_tracepoint context with zeros when a caller
tail-calls a target reading beyond the supplied context size.

> diff --git a/tools/testing/selftests/bpf/progs/tailcall_raw_tp_ctx.c b/to=
ols/testing/selftests/bpf/progs/tailcall_raw_tp_ctx.c
> new file mode 100644
> index 0000000000000..d21b91d231ad9
> --- /dev/null
> +++ b/tools/testing/selftests/bpf/progs/tailcall_raw_tp_ctx.c
> @@ -0,0 +1,37 @@
[ ... ]
> +SEC("raw_tracepoint/sched_switch")
> +int target(void *ctx)
> +{
> +	__u64 *a =3D ctx;
> +
> +	/*
> +	 * The test runs the caller with an 8-byte or empty ctx.  Everything
> +	 * past the supplied bytes must read as zero: without the test_run
> +	 * ctx backing, these reads go out of bounds.  The verifier only
> +	 * accepts constant-offset ctx loads, so the loop must unroll.
> +	 */
> +	for (int i =3D 1; i < 12; i++) {
> +		if (a[i])
> +			return 1;
> +	}
> +	return 42;
> +}

[Severity: Medium]
Should this loop use __pragma_loop_unroll_full from bpf_compiler.h?

The test_progs-bpf_gcc flavor compiles BPF programs at -O2 without
-funroll-loops, so GCC-BPF may leave this loop rolled and rewrite the
index as a PTR_TO_CTX pointer comparison against an end pointer.

Because bpf_same_memory_origin() does not handle PTR_TO_CTX,
is_branch_taken() cannot prove the loop exit at offset 96.  The verifier
then peels an extra iteration and rejects target() in
bpf_tracing_ctx_access() with -EACCES.

[Severity: Low]
Does starting the loop at i =3D 1 leave a[0] (bytes 0..7) unchecked during
the empty-ctx run?

test_tailcall_raw_tp_ctx() runs caller with ctx_size_in =3D 0 and asserts
that the empty ctx is backed with zeros, while the comments say target()
reads all 96 bytes.  Starting at i =3D 0 would cover slot 0 as well, since
ctx[0] is already zero in the 8-byte run.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208070905.1283=
85-1-r41k0u@ubuntu.com?part=3D2
