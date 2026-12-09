Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796792119;
	b=PM73P9rbvhJJ3H35c5JBpa6RZxQeRIxjuL8bdxDCDZBJV2f2cqGsFcIt6/+z+orJ5qHn
	 OhjxPjqZ2b4Pot5fXwn1a7vyzzAqaEohrjxiaLjZUGK0t9HTc7ypApd0MLr7aPQ3uu5Eb
	 LwQUNaTiLXBaLvrbpSG22zN4OaR0qLKx6dK4CgYqIrniBPIlF9nIRGKLsbyFhqQfd4sUU
	 mcHriJA9WhDV+776+TIR+VU1sTozKtgLQsW73idqj4q10f1oMs3+sgM+C6Zqu1vwm8lmk
	 Q9aWDgCUE35mTnwriUucdLvACjBaOJbysvT43gxqzX8jtkLiTt6ke5Zc0CaQmXx+aTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796792119;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=LcWGoe/NIkevOrGqflQWwVM+O5U5bq76bJ9KgvUCiAQ=;
	b=HNsLAPtjwiXBBOZQnc7mCoeW2oWN6Y4EFNa2pr7aPpd77yjSlo5uKFlwYZL40SzK7Htq
	 zjdXVvNuYZ3IrHehRPWXNjPAcKltVSDSoBNh81KJL8J8/lWaX93kEeI8q2HAi/8sAPJeO
	 CiMqCumYsCrP/x4lffffHrXnfZivcBIUUpuQG0cppfNp37Z1tMt5zVCebWvhGCBoW19rv
	 yRFFNlbwuzkkb1WApOvFAh1CCBE6mFCtvEX/+uHuDQaf1e6H42BagxVoPkKV7cqu4jalV
	 cq5tN4bWhJEix5L2Vof+1PORUUeOanZ1pFX+B0ZNNuXM39yvmEqLYFrUjY754Nu8SWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nGnI6uFc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6F9D606A31D
	for <bpf@vger.kernel.org>; Wed,  9 Dec 2026 04:55:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nGnI6uFc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7396F1F00936;
	Wed,  9 Dec 2026 04:55:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796792118;
	bh=LcWGoe/NIkevOrGqflQWwVM+O5U5bq76bJ9KgvUCiAQ=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=nGnI6uFc4h47pjo1bBxGmLBn1QTbDRbt6Uo17Emm8IhO2wWPNDim7W5wo5lh8ULgB
	 XuJZ9kIsresFFnwWgJvfw/w1aR9aO6P3vuOShvW6mpiVOnimVK1SBW+oJthc/nWAh8
	 QyR4Jdr2/jEf9bGJZQMnk5Tg9FNLjrykUoV7bP1nB1OT2GQiacaXAM+ncyRgeylr2P
	 Vkr+41UW1CQstgV0qcspD/XmVGC5fEU2oGtlh0Fj2ZSeJN/P/Yh7k/w/edZaaK7grr
	 JqhVeyRpfNsCo6Tz+RiEG8GiCuSTsPqsRUgNX0tc0O0isJy96H++6TswKI6WkiQSGg
	 9o+ErpvHxqG6w==
Message-ID: <sashiko-outbox-258056@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next 5/5] selftests/bpf: Test struct_ops programs
 that are called directly
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>, bpf@vger.kernel.org
In-Reply-To: <20261209044212.1251242-6-alexei.starovoitov@gmail.com>
References: <20261209044212.1251242-1-alexei.starovoitov@gmail.com>
 <20261209044212.1251242-6-alexei.starovoitov@gmail.com>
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
Date: Wed, 09 Dec 2026 04:55:18 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] selftests/bpf: unchecked NULL callbacks in direct_ops_reg()
- [Low] selftests/bpf: silent ad hoc arch skip in
  test_struct_ops_direct()
- [Low] selftests/bpf: missing JIT and testmod skip checks in
  test_struct_ops_direct()
--

commit 487cc4687a70e682a8cda67be9913250fb4d35a3
Author: Alexei Starovoitov <ast@kernel.org>

selftests/bpf: Test struct_ops programs that are called directly

This commit adds selftests and bpf_testmod support for direct-call
struct_ops programs, checking register and stack arguments, return
values, run_ctx, and run count statistics.

> diff --git a/tools/testing/selftests/bpf/prog_tests/struct_ops_direct.c b=
/tools/testing/selftests/bpf/prog_tests/struct_ops_direct.c
> new file mode 100644
> index 0000000000000..97106a477889c
> --- /dev/null
> +++ b/tools/testing/selftests/bpf/prog_tests/struct_ops_direct.c
> @@ -0,0 +1,38 @@

[ ... ]

> +void test_struct_ops_direct(void)
> +{
> +	struct struct_ops_direct *skel;
> +	int stats_fd;
> +
> +#if !defined(__x86_64__) && !defined(__aarch64__)
> +	test__skip();
> +	return;
> +#endif

[Severity: Low]
Should unsupported architectures be excluded via DENYLIST.<arch> instead
of an #if guard here?  Per tools/testing/selftests/bpf/README.rst,
DENYLIST.<arch> is the standard mechanism for missing JIT features, and
calling test__skip() without logging a reason produces a silent skip.

> +	RUN_TESTS(struct_ops_direct_fail);
> +
> +	skel =3D struct_ops_direct__open_and_load();
> +	if (!ASSERT_OK_PTR(skel, "open_and_load"))
> +		return;

[Severity: Low]
Should test_struct_ops_direct() check env.has_testmod and
is_jit_enabled() and skip when either is unavailable?

Direct-call struct_ops programs set prog->jit_required in
check_struct_ops_btf_id(), so do_misc_fixups() rejects them with -EINVAL
when net.core.bpf_jit_enable is 0.  Without these checks, the test fails
instead of skipping when bpf_testmod is missing or JIT is disabled.

[ ... ]

> diff --git a/tools/testing/selftests/bpf/test_kmods/bpf_testmod.c b/tools=
/testing/selftests/bpf/test_kmods/bpf_testmod.c
> index 86d25638a7278..111cb2725a06d 100644
> --- a/tools/testing/selftests/bpf/test_kmods/bpf_testmod.c
> +++ b/tools/testing/selftests/bpf/test_kmods/bpf_testmod.c
> @@ -2253,6 +2253,76 @@ struct bpf_struct_ops bpf_testmod_ops3 =3D {

[ ... ]

> +static int direct_ops_reg(void *kdata, struct bpf_link *link)
> +{
> +	struct bpf_testmod_direct_ops *ops =3D kdata;
> +	direct_args_t args =3D (void *)ops->args;
> +	u64 start, junk =3D 0xabababababab0000;
> +	struct bpf_run_ctx ctx;
> +	int x, err =3D 0;
> +	bool odd;
> +
> +	OPTIMIZER_HIDE_VAR(junk);
> +	for (x =3D 2; x <=3D 3; x++) {
> +		rcu_read_lock_dont_migrate();
> +		start =3D bpf_struct_ops_enter(&ctx);
> +		odd =3D args(current, junk | 0xcd81, junk | 0xcd82, junk | 0x8003, x,
> +			   junk | 0x8004, 5, junk | 0xcd86, junk | 0xcd87);
> +		bpf_struct_ops_exit(args, start, &ctx);
> +		rcu_read_unlock_migrate();
> +		if (odd !=3D (x =3D=3D 3) || has_current_bpf_ctx())
> +			err =3D -EINVAL;
> +	}
> +	start =3D bpf_struct_ops_enter_sleepable(&ctx);
> +	ops->sleep();
> +	bpf_struct_ops_exit_sleepable(ops->sleep, start, &ctx);
> +	return err;
> +}
> +
> +static struct bpf_struct_ops bpf_testmod_direct_ops =3D {
> +	.verifier_ops =3D &bpf_testmod_verifier_ops,
> +	.init =3D bpf_testmod_ops_init,
> +	.init_member =3D bpf_testmod_ops_init_member,
> +	.check_member =3D direct_ops_check_member,
> +	.reg =3D direct_ops_reg,
> +	.unreg =3D bpf_dummy_unreg,
> +	.direct_call =3D true,
> +	.cfi_stubs =3D &__bpf_testmod_direct_ops,
> +	.name =3D "bpf_testmod_direct_ops",
> +	.owner =3D THIS_MODULE,
> +};

[Severity: Medium]
Can direct_ops_reg() dereference a NULL ops->args or ops->sleep?

__bpf_struct_ops_map_update_elem() leaves members with prog_fd 0 as NULL
in kdata, and bpf_testmod_direct_ops has no .validate callback to reject
them.  Registering a map with either callback unset causes a kernel NULL
pointer dereference.

Checking ops->args and ops->sleep for NULL (as bpf_dummy_reg() does), or
rejecting NULL members in a .validate callback, would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209044212.1251=
242-1-alexei.starovoitov@gmail.com?part=3D5
