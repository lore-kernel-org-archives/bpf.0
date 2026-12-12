Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797065380;
	b=mwQnG286simdQMUOuiCny0Cyj9qRUeYsmeskeS9omgeWrx7Fl9vFR2hB4cBZpOLQgXA5
	 HqIoQHVmNC8AoS1o1B3DZfURKnA5JeAdpR5qURIQAhzs6a+bjhDmGvBEVhz2yt9TPTnoF
	 VKtuTMj7uREFTKtRhPh5KqzOG/mzUftVYAJnPpdpHDf/sHd9aG0/G0OjVIPkcjJMTzgDC
	 ZOlfe46BvExrIVXzwPP9jyUZsJ14qjFUjlI21By8X+zRVNc2xcBEbeAKhgScYcMgFtnjZ
	 9OwrEzLB4oJ4EXjTNqd3E3W3rjyfoRryTLoLSDYXo7L2+zJAy//2pveZHgkjjpByKUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797065380;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=stEouwXTZWdt/bWFW5Rkajy0RQbbOqmvYL5QhUCdFxo=;
	b=VoieyujquUSBPTy8163gYs3LIcxk85O5APKYIfU8lgiuQ2xnsItNYLbMVYZ+B5jGgEFA
	 7SwTh4S1ps227ulIYQUcXdBBUV79gdMd4l03AXpaF6XwaS3n19IASuNaJJnVcC167GoO9
	 9rSouL6w4hLxfPt8NOCCEK5wfk02yEUOp7kRqX+Q0DPkm8EN3T7qLoYPQ77vcgrmpQXLm
	 x8I/8WY806LpS3Q26hvTVjXo+DtXdQAnQgwvO0y2i/QCE+ttHCVCc5FCZGwHr6cSIbFyQ
	 MS6OtBH5MMiCAyepiu7kgCCbt4MLnyYkcNOXtcG/vVzkqydnET/4o6Md86SNEFSpSrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZpTCvTYZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56B40606A31A
	for <bpf@vger.kernel.org>; Sat, 12 Dec 2026 08:49:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZpTCvTYZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 511FF1F00936;
	Sat, 12 Dec 2026 08:49:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797065379;
	bh=stEouwXTZWdt/bWFW5Rkajy0RQbbOqmvYL5QhUCdFxo=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=ZpTCvTYZPCi3+gz3N9K+2N2Yhur1AIOb8C66TzCQBAVwuiCh/9OoouRagcJvS3YOR
	 LbGBtJ7tnKe1WYdthIsjPIiw6DAt6ohU0VRQA8hKMu4NsElvPOuPORBQEQpd0JJ5kJ
	 HADyc0R/V/dzQ3ANUgfyKfoIZhFtIHLkrrq2m52tzo/auwxlKEsoJWQSoD0QXNJWe9
	 VNJ7imDwwCF3bkHGu7Ccpd0qI4ycuZJ2V5J18r3dgh2ZyzxPwMKG8IUkc4tEbOn7qE
	 xenuNP7Pxg/S94lULXbXqVIoNgij6Yon2IoVdZCKnB/Yp75G2zdblH9/C/n9vGsUiG
	 WLeTmwsSQmFBQ==
Message-ID: <sashiko-outbox-265242@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf v3 2/2] selftests/bpf: Cover RHASH batch cursor loss
Reply-To: sashiko-reviews@lists.linux.dev
To: "Tianyi Chen" <hi@tychen.cc>, bpf@vger.kernel.org
In-Reply-To: <bc40dbc571be7e1dcf93b179e5017e1bfc670f32.1797064657.git.hi@tychen.cc>
References: <cover.1797064657.git.hi@tychen.cc>
 <bc40dbc571be7e1dcf93b179e5017e1bfc670f32.1797064657.git.hi@tychen.cc>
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
Date: Sat, 12 Dec 2026 08:49:36 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] selftests/bpf: excessive PASS logging in
  rhash_batch_concurrent_delete()
- [Low] selftests/bpf: missing thread startup sync in
  rhash_batch_concurrent_delete()
--

commit e830df911d93d05a249a55648de77bfcaf292947
Author: Tianyi Chen <hi@tychen.cc>

selftests/bpf: Cover RHASH batch cursor loss

This commit adds BPF selftest subtests for RHASH batch lookup and
lookup-and-delete operations, covering normal completion, missing input
cursors, and concurrent key deletion during batch walks.

> diff --git a/tools/testing/selftests/bpf/prog_tests/rhash.c b/tools/testi=
ng/selftests/bpf/prog_tests/rhash.c
> index 0641bd5b0a9ee..f272838efa805 100644
> --- a/tools/testing/selftests/bpf/prog_tests/rhash.c
> +++ b/tools/testing/selftests/bpf/prog_tests/rhash.c

[ ... ]

> +static void *rhash_batch_update_key(void *arg)
> +{
> +	struct batch_race_ctx *ctx =3D arg;
> +	char value[BATCH_VALUE_SIZE] =3D {};
> +
> +	while (!__atomic_load_n(&ctx->stop, __ATOMIC_RELAXED)) {
> +		ctx->err =3D bpf_map_delete_elem(ctx->fd, &ctx->key);
> +		if (ctx->err)
> +			break;
> +		ctx->err =3D bpf_map_update_elem(ctx->fd, &ctx->key, value,
> +					       BPF_ANY);
> +		if (ctx->err)
> +			break;
> +		ctx->updates++;
> +	}
> +	return NULL;
> +}

[ ... ]

> +	if (!ASSERT_OK(pthread_create(&thread, NULL,
> +				      rhash_batch_update_key, &ctx),
> +		       "thread_create"))
> +		goto out;
> +	/* Only the first key changes; no resize is needed at this load. */
> +	for (attempt =3D 0; attempt < 5000; attempt++) {
> +		count =3D BATCH_ENTRIES;
> +		err =3D bpf_map_lookup_batch(ctx.fd, in, &cursor, keys, values,
> +					   &count, NULL);
> +		if (err =3D=3D -EAGAIN) {
> +			in =3D NULL;
> +			seen =3D 0;
> +			continue;
> +		}
> +		if (!ASSERT_TRUE(!err || err =3D=3D -ENOENT, "batch_result"))
> +			break;
> +		for (i =3D 0; i < count; i++) {
> +			if (!ASSERT_LT(keys[i], BATCH_ENTRIES, "key_range"))
> +				goto stop;
> +			seen |=3D 1ULL << keys[i];
> +		}
> +		if (err =3D=3D -ENOENT) {
> +			if (!ASSERT_EQ(seen & expected, expected,
> +				       "persistent_keys"))
> +				break;
> +			completed++;
> +			in =3D NULL;
> +			seen =3D 0;
> +		} else {
> +			in =3D &cursor;
> +		}
> +	}

[Severity: Low]
Will calling ASSERT_TRUE(), ASSERT_LT(), and ASSERT_EQ() unconditionally
inside this 5000 x 64 nested loop flood the subtest log buffer?

Every passing ASSERT_*() expands to _CHECK() in test_progs.h, which writes
a pass line to stdout.  Because test_progs buffers subtest stdout with
open_memstream(), a single run emits up to ~330,000 lines (~17 MB),
slowing the loop and flooding verbose, JSON, or failure output.

Checking the error condition first and calling ASSERT_*() only on failure
would avoid the log bloat while keeping the failure diagnostics.

> +stop:
> +	__atomic_store_n(&ctx.stop, true, __ATOMIC_RELAXED);
> +	pthread_join(thread, NULL);
> +	ASSERT_OK(ctx.err, "writer_result");
> +	ASSERT_GT(ctx.updates, 0, "concurrent_updates");

[Severity: Low]
Can ASSERT_GT(ctx.updates, 0, "concurrent_updates") fail if the writer
thread is delayed until after ctx.stop is set?

main thread                       rhash_batch_update_key()
pthread_create(...)
for (attempt =3D 0; attempt < 5000; ...)
  bpf_map_lookup_batch(...)
ctx.stop =3D true
                                  while (!ctx->stop)  <-- exits immediately
pthread_join(...)
ASSERT_GT(ctx.updates, 0, ...)  <-- fails (ctx.updates =3D=3D 0)

Because the main thread enters the lookup loop immediately after
pthread_create(), CPU contention (such as parallel test_progs -j runs or
single-vCPU VMs) can delay rhash_batch_update_key() until ctx.stop is
already true, running the lookups without concurrent updates and failing
the assertion.

Synchronizing startup with a pthread_barrier_t or a readiness flag before
starting the lookup loop would ensure concurrent execution and avoid
scheduling-dependent flakes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797064657.gi=
t.hi@tychen.cc?part=3D2
