Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796813036;
	b=ucGDScjghXo46LjnwozKpz5fIf5PC122yf+L5brOxJgFSQI1v2cZh+n6r7kzKxPOh4UK
	 6GlqP3kDkehsaEK8C6ztfervcERXTyxzRsESEbZ7P92TJbNns8OaJ/Y+SYB/0RmVH33Gp
	 4oOLKQTzFjZ0Gvgc9bcHSDyjB2RJc28J6WxpYnLsCL8dKdaWWwSRQN8BnOQuLNsakLSxP
	 PpIk+rjwHjf0J4UgOi1tf4yI7kFFV90x66zo68XGtXJUgHhxzA9xG9Z47jeWw8sMIEvqD
	 vLri8J/ylOo9PDBnYXCZceaLrqVRmMweEyCdyOjRAm5ysKPI3c+2B5nMkAr3KMhy+0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796813036;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=y1nuxEjUxkYlFa1ltHMafuS8t+1k1vc4sSti1Llzk4g=;
	b=GeGDZxUZ4yQ8GgL7dKd1ddhp891oo+HdnPypxCVbwm6J7kAwqQnD3obHqIa2xn43pTai
	 OZWfvJnQTA2bxrdmmnFpga3mHohsuycZgRrnUzwOS+USK4u3GxO1poPcLdvUfe9JCHlXl
	 jcTs/zccKWqzxfjkyfb+Y6vzeqrIRO5xTa1sDAqugbMSRq6qiqQ4yzrmx85Og20sCM0zG
	 HWRpXdpUbYmvrsXLd+sMO6caUQktwdwkz4kDyYS9kj3mYt5CstXXwz7t0tjdQ7GHtJELp
	 HQCn/IVrDk7iFNRMz9rJ50OAQ9uDSlMK5VJlcswtAR9RpqE/28FcXkNYQugBmUJ0jcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EF0ugmCR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27AA5606A330
	for <bpf@vger.kernel.org>; Wed,  9 Dec 2026 10:43:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EF0ugmCR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CBBEC1F0092B;
	Wed,  9 Dec 2026 10:43:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796813035;
	bh=y1nuxEjUxkYlFa1ltHMafuS8t+1k1vc4sSti1Llzk4g=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=EF0ugmCRq1blBzzpjhms4DF6CoAu84mn5SrBQjr+HPBwEfUldEUQ5GGZxq2fxr3BM
	 YpYTehRul4mJNKZQsJxFCg/kmAce0EKXGhb2EqssDTFRXAG9KaRiS82C55evRqO4JL
	 5NqFQ2sZXufWFLcRWQb3C+1H2SMjZ4j2JLei2QR3QFzSz3FqfhjroJj2ZPQ+VZ9pn9
	 FCS6ztf9p7IdwuK32Xd7M2BjkFQXEh9nFhvtGfHIqBfbsBp7Kk+DiUvlXpsH6nJ5s5
	 M948PgTuk93FRUCRkXroYhC82LU/jmXq6dI0/gVW9Y0jR/sWVHf+ZDkvRmlJ/8L2mt
	 I6qGXI2S77Swg==
Message-ID: <sashiko-outbox-258538@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next 4/4] selftests/bpf: Test the BPF program
 iterator
Reply-To: sashiko-reviews@lists.linux.dev
To: "Martynas Pumputis" <martynas@pumputis.org>, bpf@vger.kernel.org
In-Reply-To: <20261209103133.599935-5-martynas@pumputis.org>
References: <20261209103133.599935-1-martynas@pumputis.org>
 <20261209103133.599935-5-martynas@pumputis.org>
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
Date: Wed, 09 Dec 2026 10:43:55 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] selftests/bpf: non-atomic 64-bit store to async_result in
  walk_in_wq()
--

commit a32cca4729d786a89dcbf74096a2f58a253fe500
Author: Martynas Pumputis <martynas@pumputis.org>

selftests/bpf: Test the BPF program iterator

This commit adds BPF selftests for the BPF program iterator, covering
program traversal, calling bpf_sys_bpf() during iteration, capability
checks, bpf_wq callbacks, and verifier failure cases.

> diff --git a/tools/testing/selftests/bpf/progs/iters_bpf_prog.c b/tools/t=
esting/selftests/bpf/progs/iters_bpf_prog.c
> new file mode 100644
> index 0000000000000..4aba0440f4656
> --- /dev/null
> +++ b/tools/testing/selftests/bpf/progs/iters_bpf_prog.c
> @@ -0,0 +1,109 @@

[ ... ]

> +/*
> + * The callback publishes new()'s return value in the low 32 bits and the
> + * number of programs walked in the high 32 bits with a single store, so
> + * userspace needs no ordering between two variables. A release store is
> + * not available with -mcpu=3Dv2. ~0 means the callback has not run yet.
> + */
> +__u64 async_result =3D ~0ULL;
> +
> +static int walk_in_wq(void *map, int *key, void *value)
> +{
> +	struct bpf_iter_bpf_prog it;
> +	__u32 nr =3D 0;
> +	int ret;
> +
> +	ret =3D bpf_iter_bpf_prog_new(&it);
> +	while (bpf_iter_bpf_prog_next(&it))
> +		nr++;
> +	bpf_iter_bpf_prog_destroy(&it);
> +	async_result =3D (__u64)nr << 32 | (__u32)ret;
> +	return 0;
> +}

[Severity: Low]
Can this plain 64-bit store to async_result tear against the concurrent
__atomic_load_n() in subtest_bpf_prog_iters()?

Because async_result is neither volatile nor written atomically, the
compiler is allowed to split the 64-bit assignment of two 32-bit values
into two 32-bit stores.  Even with a single BPF_DW store in BPF bytecode,
32-bit BPF JITs such as emit_str_r() in arch/arm/net/bpf_jit_32.c lower
BPF_DW into two 32-bit stores.

Because the ~0ULL sentinel has 0xffffffff in its low 32 bits, which
matches (__u32)-EPERM, a torn store where the upper 32 bits become visible
first produces a false pass if bpf_iter_bpf_prog_new() returns an
unexpected value with nr =3D=3D 0:

kworker (walk_in_wq)              userspace (subtest_bpf_prog_iters)
async_result =3D (0ULL << 32) | ret
  store high 32 bits (0)
                                  __atomic_load_n(&async_result, ...)
                                    reads 0x00000000ffffffffULL
                                    !=3D ~0ULL, exits poll loop
                                    (int)(__u32)res =3D=3D -EPERM <-- false=
 pass
  store low 32 bits (ret)

In the opposite order, userspace observes a torn upper half (0xffffffff).
Writing with __atomic_store_n(&async_result, ..., __ATOMIC_RELAXED) or
WRITE_ONCE() prevents compiler store-splitting while remaining compatible
with -mcpu=3Dv2, and publishing a 32-bit value or using a sentinel that does
not collide with -EPERM avoids 64-bit tearing on 32-bit JITs as well.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209103133.5999=
35-1-martynas@pumputis.org?part=3D4
