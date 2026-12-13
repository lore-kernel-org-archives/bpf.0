Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797203578;
	b=VQk8g03W0naa/XtX9QYj7EBefclcX44TWCfERjxpw1F+fL5HxSFwVHoA3x8HUX1qHeBN
	 O9RveOnP1F6Vjawi7gaqhXMOKuQJZ4++LTDOED9/cOaAHleq6yOWTdu6YfKyvyIZYOk3Q
	 g2GEfXNMJhTf3EP4Bm4azBZ5NRombeBblb6B3/T1Sbf1Ymhut3lBUOxCab5OE8e9aDaEJ
	 5//6oU033Sitrjdy6q0/Lz4voL6QizjUBWP9HHVOeRWhW595nRzYH+p3SlvIxd4xMY2f4
	 DzMv+FbImmHirf+I5XZp0TWE/5QarB7RhKRWIkvC7rKTkBw9yTIonwgCSLgXYgCPAMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797203578;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ZyMjvZHDzgurm+zpvHKfaUVWhghWRebEyRtF02oEYsw=;
	b=0ELchixBvpFf3Qh3TsjEXIW7k0h9Pu+T3VGn0++IsxzxRk+D2Fpce3e2DH7HquPLBvRh
	 fyybhKT6dPgt/fkCSQRjJGJGEtGMtYqPX0xyJafBl0KWNMvHyDfNhtCeTriPqbAAhzA71
	 SeybjG78ZgeivKk7KT7Z6abes+NazigUHQ83iM6Xo7ZIPy80/P5sETIUAgv/MOmdrzA+T
	 8wpTG3Br734J1Z32dMxZUYzsCIN6xhhvLXiyKYDGgP+mYQpZG2wj4z72kOnlN8f4f5LTo
	 PMUMw34ILcnX6EmOBjBtauXsqf/vfXD6BW2nOoTShTmNB9QATjJ5pDXZ83IQFDDvx1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="FTbi/b48";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05B57606A31D
	for <bpf@vger.kernel.org>; Sun, 13 Dec 2026 23:12:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FTbi/b48
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6A14C1F00936;
	Sun, 13 Dec 2026 23:12:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797203577;
	bh=ZyMjvZHDzgurm+zpvHKfaUVWhghWRebEyRtF02oEYsw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FTbi/b48PGE3IIV1Ooq8N7t/V/CNWXLuVXVjOHhk4kvTXj6dcI4YrMVVz28A7quln
	 5xnmPQAWgk87OPua2XRDbaAG6N9YFc7fpsj4oj571Y2tA/qx0ojCsCNPLvcS/8LsVY
	 EDH+VsAmu3Nb1c+5TCMosIDFP530wtADkHkXG6+LqwW2SKpcvlHsdDNSTDB/+zNv3e
	 JZB4R1/DArRbe6eUMkZNlagF4jvs2W33LUOjyf5mbWTmyZ5gA+WHn9XSZcxJpo9yow
	 qiSs17ykzW8pzDGaaEFeXFWZQpdUmeOUpMEJh0nsoapLztDNr6wmQVg/3hVU11f9ql
	 Zgo4RCs3EXy7g==
Message-ID: <sashiko-outbox-267416@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/4] kasan: test shared vmalloc shadow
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
In-Reply-To: <20261213-kasan-sparse-shadow-v1-3-9d0de5194925@enzoventuri.com>
References: <20261213-kasan-sparse-shadow-v1-0-9d0de5194925@enzoventuri.com>
 <20261213-kasan-sparse-shadow-v1-3-9d0de5194925@enzoventuri.com>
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
Date: Sun, 13 Dec 2026 23:12:56 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] kasan: direct shadow reads in instrumented kasan_test_c.c
- [Low] kasan: KUNIT_ASSERT exits leak resources in shared shadow tests
- [Low] kasan: unsynchronized remote CPU work in shared shadow test
--

commit ee11e95f5a9a067cc371f60ff06d9a71177dc552
Author: Enzo Venturi <rx@enzoventuri.com>

kasan: test shared vmalloc shadow

This commit adds KUnit tests under Generic KASAN with CONFIG_KASAN_VMALLOC
for shared shadow backing of eligible VM_SPARSE reservations, covering
layout fallbacks, cross-reservation isolation and poisoning, neighbor
survival, and reference release.

> diff --git a/mm/kasan/kasan_test_c.c b/mm/kasan/kasan_test_c.c
> index 3c9ffee8001b8..71cf59cb4192b 100644
> --- a/mm/kasan/kasan_test_c.c
> +++ b/mm/kasan/kasan_test_c.c

[ ... ]

> @@ -2054,6 +2058,419 @@ static void vmalloc_oob(struct kunit *test)

[ ... ]

> +static void expect_shadow_ro(struct kunit *test, unsigned long addr,
> +			     bool expect_ro, unsigned long *pfn)
> +{
> +	bool is_ro =3D !expect_ro;
> +
> +	KUNIT_ASSERT_TRUE(test, shadow_pte_info(addr, &is_ro, pfn));
> +	KUNIT_ASSERT_EQ(test, is_ro, expect_ro);
> +}

[Severity: Low]
Can an assertion failure here leak live test resources?

KUNIT_ASSERT_TRUE() and KUNIT_ASSERT_EQ() abort the test immediately,
skipping cleanup in the callers.  The same applies to the direct
KUNIT_ASSERT_* calls in the four new tests: if one fails while holding
vm_struct reservations, allocated pages, vmalloc buffers, or get_page()
pins (such as page_a in vmalloc_kasan_shared_shadow_poisoning()), those
resources remain leaked.

Registering cleanup with kunit_add_action_or_reset() would avoid leaking
them on failure.

[ ... ]

> +	KUNIT_EXPECT_GE(test, page_ref_count(pfn_to_page(pfn0)),
> +			(int)(nr_interior + 1));
> +	KUNIT_EXPECT_EQ(test, READ_ONCE(*(u8 *)kasan_mem_to_shadow((void *)u_st=
art)), 0);
> +	free_vm_area(area);

[Severity: Medium]
Can this direct shadow read fault or trigger a spurious KASAN report?

kasan_test_c.c is compiled with KASAN instrumentation and READ_ONCE()
does not suppress it, so dereferencing kasan_mem_to_shadow() emits a
shadow-of-shadow check.  The same direct reads appear in
shared_remote_check_work() and vmalloc_kasan_shared_shadow_poisoning().

On architectures that do not map shadow for the shadow region itself
(ARM32, RISC-V 64, and PowerPC Book3S 64), this causes an unhandled
kernel page fault under inline KASAN or a spurious report under outline
KASAN.

Reading shadow bytes through a helper marked __no_sanitize_address would
avoid instrumenting the shadow access.

[ ... ]

> +	/* Remote CPU must observe A poisoned and B live. */
> +	cur_cpu =3D get_cpu();
> +	remote_cpu =3D cpumask_any_but(cpu_online_mask, cur_cpu);
> +	put_cpu();
> +	if (remote_cpu < nr_cpu_ids) {
> +		struct shared_remote_check rc =3D {
> +			.poison_a1 =3D a_first,
> +			.poison_a2 =3D a_last,
> +			.live_b =3D b_first,
> +		};
> +
> +		INIT_WORK_ONSTACK(&rc.work, shared_remote_check_work);
> +		KUNIT_EXPECT_KASAN_FAIL(test,
> +					run_shared_remote_check(remote_cpu, &rc));

[Severity: Low]
Can the remote CPU check end up running on the poisoning CPU itself?

get_cpu() and put_cpu() do not prevent CPU hotplug, and
run_shared_remote_check() calls schedule_work_on() without
cpus_read_lock():

CPU0 (test)                       CPU1 (hotplug)
cur_cpu =3D get_cpu()
remote_cpu =3D 1
put_cpu()
                                  cpu_down(1)
schedule_work_on(1, &rc.work)     <-- CPU1 offline; runs on any CPU

queue_work_on() requires the caller to keep the target CPU online, or
the work executes on a randomly chosen CPU.  In addition, the test task
can migrate between kasan_poison_vmalloc_shared() and get_cpu(), letting
cpumask_any_but() pick the CPU that performed the poisoning.

Holding cpus_read_lock() across CPU selection, schedule_work_on(), and
flush_work(), and recording the poisoning CPU when calling
kasan_poison_vmalloc_shared() would prevent both races.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213-kasan-spar=
se-shadow-v1-0-9d0de5194925@enzoventuri.com?part=3D3
