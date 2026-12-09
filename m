Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796857857;
	b=BpNmMJK4NkgtnW2IzlDghtEdRds8Aslo/fpb5QKAdZMRT4nd0voyGVdkFzPM6fxSsivg
	 JNmkFL4lBQQWv0o/S6DSRjI9xYrQpqDI8LKJYRd208BSi73/ZmqL5uGKGAkyf0HAVtvfA
	 mdr0KrypkeMK0YO7jdCZ9YDdUP/99GIGFYSpbkLlLrSWNK6n5RbORycj+TUJTPrBQaRB+
	 WeOhhuvkjkMnX4hXiMQZZTAqrXz6EXLeXbpE0qTRrPrqln7dF3zpVvdmq125VuVnCu8Bv
	 IsBbm+nOuYde+4eQiVvz7CepoN7GA4wAmkUO44LfDvL+LgWl5SsbJJCp2g6F4hBPRtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796857857;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=yzYsSGU41Noly5SIYFWgRxmV8ygm7UpU/MAFj3o+l2Q=;
	b=UteqY6um9/oCpzg+1yXVea1QIIMgDVi01pdPDElNVgA9GymiHJ7REIMJbh5H1gR8taf8
	 CXy34NSaTxuQ3QHhA3KXOGp4K7hJYW40S/VJ7MuCkCYtXTQPqbuJ9CyOeAsPJ6imx65+V
	 iyq5q7ZqejB7WlA/hef/oY44rVA2SlLS1iI314PPYuezVGEtmCBn8vLxVrbDjYZhj7oJT
	 lOgB4e98a8/Nhv7Wj1/TqiYVJUVGuN5uFskEzKAYjPCcpBAy5L4wHJLfm8oHiOUS8rlqS
	 I+ITe2GHMCCsvjRsc7x7H2G84OkPZXAHstwE2/A5tFoi4N9V80FOgtAkoO8M3fVzfXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=etwC2GSB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18B2C606A31A
	for <bpf@vger.kernel.org>; Wed,  9 Dec 2026 23:10:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=etwC2GSB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BD1A21F0092B;
	Wed,  9 Dec 2026 23:10:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796857856;
	bh=yzYsSGU41Noly5SIYFWgRxmV8ygm7UpU/MAFj3o+l2Q=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=etwC2GSBGvZV3fNd2rmM8Dvty5JJqatbmk5dvLqL4FioYJmQuxdeBzdQTip2wt9SB
	 QXTDyFdWmP49i+rD+BzhFfP8LtRdwJ3QMlTxTyJ4mWVYSRq+Q713xaxJM/5ZOzHe7H
	 k1eyK5ajjx9eFqKZMqiHiTjSf8heHrVs4frQxp0EC1vtEeUhXl4CTOLa4zefkHWofS
	 W343JmtmtaSWlToXmgI91a1Q0/g7Ltt+2PLHGeKSVlMWZ/FWnTvpbfFmqnksnw210l
	 6QpkHkUqjGgQiRpSUm6ikjOsOYe3Hl+Aml3ORDEI38n0so8m+rNPmk8A74SAgc8DW/
	 kiMhwHbNB55+g==
Message-ID: <sashiko-outbox-259854@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v2 5/5] selftests/bpf: Test struct_ops programs
 that are called directly
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>, bpf@vger.kernel.org
In-Reply-To: <20261209225807.3515667-6-alexei.starovoitov@gmail.com>
References: <20261209225807.3515667-1-alexei.starovoitov@gmail.com>
 <20261209225807.3515667-6-alexei.starovoitov@gmail.com>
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
Date: Wed, 09 Dec 2026 23:10:56 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] selftests/bpf: missing JIT and testmod skip checks in
  test_struct_ops_direct()
- [Low] selftests/bpf: ad hoc arch skip and silent test__skip() in
  struct_ops_direct
--

commit 17d6cfc03109c898cccb18dc609aac277d0cd0de
Author: Alexei Starovoitov <ast@kernel.org>

selftests/bpf: Test struct_ops programs that are called directly

This commit adds a bpf_testmod direct-call struct_ops test along with
positive and negative BPF selftests covering register and stack arguments,
return values, run_ctx, and runtime statistics.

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
Should unsupported architectures be tracked in DENYLIST.<arch> instead of
this compile-time #if guard?  Per tools/testing/selftests/bpf/README.rst,
missing JIT features use DENYLIST.<arch>; an inline #if leaves the test
skipped even after another architecture adds bpf_jit_arg_abi().

Also, test__skip() here skips silently without printing a reason string
stating what prerequisite is missing.

> +	RUN_TESTS(struct_ops_direct_fail);
> +
> +	skel =3D struct_ops_direct__open_and_load();
> +	if (!ASSERT_OK_PTR(skel, "open_and_load"))
> +		return;

[Severity: Low]
Does test_struct_ops_direct() need to skip when env.has_testmod is false
or BPF JIT is disabled?

Direct-call struct_ops programs require JIT support and set
prog->jit_required in check_struct_ops_btf_id().  On x86_64 or arm64 with
CONFIG_BPF_JIT=3Dn or net.core.bpf_jit_enable=3D0 (without
CONFIG_BPF_JIT_ALWAYS_ON), this test fails instead of skipping.

It also fails when bpf_testmod.ko cannot be loaded and env.has_testmod is
false.  Checking !env.has_testmod and !is_jit_enabled() and skipping with
a reason string would avoid spurious failures.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209225807.3515=
667-1-alexei.starovoitov@gmail.com?part=3D5
