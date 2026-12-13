Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797203493;
	b=Mseey6PMPZZ1a9AwNaTf27jUKGsmL7tiCoX7VH9WtqXd6dU45DCBUw68fXp1IIu3qk1B
	 UixRHA2wiVOgLwttQXNC8Y4OOtzykmg9p/ypSVHDroUGJsNxhYPom6xFloYCdIFCtdc8i
	 NpgZkUIjjw8OJT+C1X1MuLmbFCRR7hbjXApWkGfSGS66zR3rNv3cRFD0i/qdGjIUdRuBk
	 0XQ9IrxrmApFA7g2GoE6PgCJ0SOMCIl/BDtikZmrPLbjvaZvsJzBalCqOpJgCCt5LpH4x
	 LmOv4GspMao/Hhn93zYhzA+M4IQkeX+ZnMdC+SpLJSM0GOXYAYto6kgWAQbP2Rpk9Mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797203493;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=0senv43UGxk9fyOPA4lGENBs3X9YKGG3c40nxrRkwVY=;
	b=Skn8zRN0iVcxGvFVR/gndkDvBpD7kmF43jN4didhi/RxuSu94nYJSp5Ut1bpjIeA5g8r
	 TgApSXf8DYth9kA28K2gmsfY21I30JCB6sziZaUdLFMbi0X734plisW1ZHWZeb/ZR2TmA
	 3uVKORIosmgsthc4MY/7ub2UHfJk9Vyka6+13NkxhBrmCHkQAF8IjWg1KoN1UFOKUzApt
	 NusBKfspwfP+1AJU7DWgAuH1bdf59svr5iQKp6MzP+fTrTiE574YqeN+m1dQHnu3GWFFn
	 wBcyQAfN96Pg/zUnX71BF8Y982FYJ5wqg+2b8vcZOso5ZvfKXZvE4LS8F8x2rsvk1Hw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="YUnXC5/y";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34E53606A31D
	for <bpf@vger.kernel.org>; Sun, 13 Dec 2026 23:11:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YUnXC5/y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B3CFF1F00936;
	Sun, 13 Dec 2026 23:11:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797203492;
	bh=0senv43UGxk9fyOPA4lGENBs3X9YKGG3c40nxrRkwVY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YUnXC5/yqq/cb73auQ2o5Ai90JegEutBvGI6ozEcpSJbU4GqhjhV6+YnOLZ6nflJ6
	 LsfC4TCVq1O5ppE4kjUz2LP42uj65v7rpHON7Kl07dCSHztJpnjw1DnhNuIh8sLQCz
	 M/Y0ChcOId6q4Rq24lD59pRw7FA+0XxLQ6LnqrNcz5zCZvVdSTd2ilyVFHZSEXKjjh
	 IVfUvezk4SHzxNaAvESLz/ArAb6tWv6RnILejpoHxW0BWMzPc8d4C31SR/5CM3hPe9
	 /+WcomjjXZ63sxrt9oELq1Xld1rkozjidUnJcAYTexohg7wkEqbF8HAUgQQcXnjBN3
	 XsBWR3tIruPHw==
Message-ID: <sashiko-outbox-267413@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/4] selftests/bpf: test arenas with shared KASAN shadow
Reply-To: sashiko-reviews@lists.linux.dev
To: "Enzo Venturi" <rx@enzoventuri.com>, "Andrey Ryabinin" <ryabinin.a.a@gmail.com>, "Alexander
 Potapenko" <glider@google.com>, "Andrey Konovalov" <andreyknvl@gmail.com>, "Dmitry
 Vyukov" <dvyukov@google.com>, "Vincenzo Frascino" <vincenzo.frascino@arm.com>, "Andrew
 Morton" <akpm@linux-foundation.org>, "Jonathan Corbet" <corbet@lwn.net>, "Randy
 Dunlap" <rdunlap@infradead.org>, "Uladzislau Rezki" <urezki@gmail.com>, "Alexei
 Starovoitov" <ast@kernel.org>, "Daniel Borkmann" <daniel@iogearbox.net>, "Andrii
 Nakryiko" <andrii@kernel.org>, "Eduard Zingerman" <eddyz87@gmail.com>, "Kumar
 Kartikeya Dwivedi" <memxor@gmail.com>, "Martin KaFai Lau" <martin.lau@linux.dev>, "Song
 Liu" <song@kernel.org>, "Yonghong Song" <yonghong.song@linux.dev>, "Jiri
 Olsa" <jolsa@kernel.org>, "Emil Tsalapatis" <emil@etsalapatis.com>, "Ihor
 Solodrai" <ihor.solodrai@linux.dev>, "Shuah Khan" <shuah@kernel.org>
Cc: kasan-dev@googlegroups.com, linux-mm@kvack.org, bpf@vger.kernel.org
In-Reply-To: <20261213-kasan-sparse-shadow-v1-4-9d0de5194925@enzoventuri.com>
References: <20261213-kasan-sparse-shadow-v1-0-9d0de5194925@enzoventuri.com>
 <20261213-kasan-sparse-shadow-v1-4-9d0de5194925@enzoventuri.com>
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
Date: Sun, 13 Dec 2026 23:11:31 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] selftests/bpf: test_basic_lifecycle() does not cover KASAN
  boundary shadow
- [Low] selftests/bpf: ad hoc arch #if skip in
  test_kfunc_shared_shadow()
- [Low] selftests/bpf: silent test__skip() calls in arena_shadow.c
  without reasons
--

commit 9bf76eb2e01473ff4457c9d6ce5b20bf330ce1bb
Author: Enzo Venturi <rx@enzoventuri.com>

selftests/bpf: test arenas with shared KASAN shadow

This commit adds a serial BPF selftest exercising concurrent BPF arenas
and kfunc accesses on arena pages under shared KASAN shadow backing.

> diff --git a/tools/testing/selftests/bpf/prog_tests/arena_shadow.c b/tool=
s/testing/selftests/bpf/prog_tests/arena_shadow.c
> new file mode 100644
> index 0000000000000..0f526ebf4b06f
> --- /dev/null
> +++ b/tools/testing/selftests/bpf/prog_tests/arena_shadow.c

[ ... ]

> +/*
> + * Verify two concurrent BPF arenas with user mmap and page accesses spa=
nning
> + * both boundary pages and multiple shared-shadow interior buckets.
> + */
> +static void test_basic_lifecycle(void)

[ ... ]

> +		maps[i] =3D mmap(NULL, map_sz, PROT_READ | PROT_WRITE,
> +			       MAP_SHARED, fds[i], 0);
> +		if (!ASSERT_NEQ(maps[i], MAP_FAILED, "arena_mmap"))
> +			goto cleanup;
> +
> +		for (j =3D 0; j < ARRAY_SIZE(offsets); j++) {
> +			__u64 *p =3D (__u64 *)((char *)maps[i] +
> +					     offsets[j] * PAGE_SIZE);
> +			__u64 val =3D 0x1000ULL + ((__u64)i << 16) + offsets[j];
> +
> +			WRITE_ONCE(*p, val);
> +			ASSERT_EQ(READ_ONCE(*p), val, "arena_rw");
> +		}
> +	}

[Severity: Medium]
Does test_basic_lifecycle() actually exercise KASAN boundary shadow pages
or shared-shadow interior buckets as the comment and commit message claim?

The loop only reads and writes userspace pointers in maps[i].  KASAN does
not instrument userspace addresses, and arena_vm_fault() only installs
PTEs without dereferencing kaddr, so these accesses never trigger KASAN
shadow checks on arena->kern_vm.

In addition, bpf_arena_get_kern_vm_start() offsets the usable 4 GiB range
by GUARD_SZ / 2 (32 KiB on 4 KiB-page kernels), placing all mappable pages
inside the shared-shadow interior.  With map_extra unset and mmap(NULL,
...), the 128 pages also land at an arbitrary offset, not at boundaries.

Separately, maps[0] is never re-read after writing maps[1], so cross-arena
isolation is not checked.  Either extend the subtest or update the comment
and commit message to match what is tested.

[ ... ]

> +static void test_kfunc_shared_shadow(void)
> +{
> +	struct bpf_test_run_opts opts =3D { .sz =3D sizeof(opts) };
> +	struct arena_shadow *skel;
> +	int err;
> +
> +#if !defined(__x86_64__) && !defined(__aarch64__)
> +	test__skip();
> +	return;
> +#endif

[ ... ]

> +	err =3D arena_shadow__load(skel);
> +	if (err =3D=3D -EOPNOTSUPP) {
> +		test__skip();
> +		goto out;
> +	}

[Severity: Low]
Can test_kfunc_shared_shadow() drop the hardcoded architecture #if guard
and probe JIT support at runtime or use DENYLIST.<arch> instead?

check_kfunc_args() in kernel/bpf/verifier.c already returns -ENOTSUPP when
!bpf_jit_supports_arena_args(), whereas this load check only handles
-EOPNOTSUPP.  With the compile-time allowlist, the subtest stays skipped
on other architectures even after their JITs add support.

[ ... ]

> +	if (skel->bss->skip)
> +		test__skip();

[Severity: Low]
Should each test__skip() call in arena_shadow.c print a reason first?

test__skip() only marks the subtest skipped without logging anything, so
silent skips in test_basic_lifecycle() and across the four skip paths in
test_kfunc_shared_shadow() hide which prerequisite was missing.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213-kasan-spar=
se-shadow-v1-0-9d0de5194925@enzoventuri.com?part=3D4
