Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798507539;
	b=UQwUYiTne8AXyP3HXXOSRD2JjmK//Fd9qjkeKLiPeOScy55eXPI7RDJn1GzFfdicPWfX
	 bMGSPf99KCUUMAT0PYPYXraHvGkE5bwBZXfyLa/WRhA73m3UvR+EGJmQYToB8FhwpN/AD
	 mIt5RQ1ffzj4UO1CoUXcre2JUCqfkzWTelDQx+zmNj8eyIf5XuXCEKVTAfJg7voFQbg2e
	 Fd1HNKLoL89SL+RBPC7PZv/GQRlQo3+81FxLKVDXVcQDpRb7XigJyElxo96piObe/1vmB
	 hgf7WZJQfw8zUYo6gLCnxVEZFb3ZsIe/F7op3YxMt+W+I6B2LKnzBokJh1Pz6KKB+9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798507539;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=l0KplT93TF84XvUGudcPzwZv0P/OvueOIbj1Nn0UWpI=;
	b=xyn0Yz/HsI7L4o8I/zzazuTADpew/tAWsPWu+mHCMFJ5QFujzsasNTJEjl1iNxqvxJSc
	 4ob9k3AMOgje+Idf2IXw/Mv+2ICzbUkz2+craGyZ/FeIbQWWeWJ/uNlqw5parGvE0gVYc
	 TJm71YsGFO3NfuhoZf5W/bD8c7k1gpTeg5Fnj1bRA5OhnjDz5P/pMLZuAAJUHbnpbR8OH
	 aVW0Zp+X4bC10MMKOV6HPGxjpdplHrviginQvoTsqsc09RgrpfGsoK1k3om8hXQRoVJaZ
	 SQE4l1G9ZfryyXDinRi24CP0NStTjDi9hyhNN5jDtIjt8IB8/WBFo0fNPMVnwOc56MA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RGUXjkA4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD63C606A31F;
	Tue, 29 Dec 2026 01:25:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RGUXjkA4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 46A171F000DA;
	Tue, 29 Dec 2026 01:25:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798507539;
	bh=l0KplT93TF84XvUGudcPzwZv0P/OvueOIbj1Nn0UWpI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RGUXjkA4QnAQAk884BX2AaQwlVAeEJpb4uTYpjBQ+j8LOApWMa3idJeNtN//CBZEq
	 PwjIO+5+8VdU4N9KPxqOTwDS79LuXsl6i9k8h3mFGqRH5wQydykVhPzjmKNeICR6CU
	 W4Ygz8BGYCxu9ih8fYiq7hd704f+vBHf53DuhXw3CGuDsmj299p0RKebrdfWPOB+7r
	 5iHlsYG+BfFapzDV0gO7eCts+mecGjDvPKVEbKPj3rGPFtQcQo9xBbF6ywa7EPy/i4
	 wCSeayj84eTBUdPUSUy2vsWpC6fK8SlRjTa8603ZIr3zKDuPmhXmHUiLKUFqPg5Bhd
	 g9XEWZVET2bLQ==
Message-ID: <sashiko-outbox-291034@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf 2/2] selftests/bpf: Test RCU grace periods during
 BPF_PROG_TEST_RUN
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?SmlueXVhbiAoTHVrZSkgTHU=?= <t@luke.archi>, bpf@vger.kernel.org
Cc: linux-rt-devel@lists.linux.dev, linux-kernel@vger.kernel.org
In-Reply-To: <20261229011511.24743-3-t@luke.archi>
References: <20261229011511.24743-1-t@luke.archi>
 <20261229011511.24743-3-t@luke.archi>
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
Date: Tue, 29 Dec 2026 01:25:38 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Low] selftests/bpf: multi-line comments violate BPF style in
  prog_run_rcu.c
- [Low] selftests/bpf: silent test__skip() without reason in
  test_prog_run_rcu()
- [Low] selftests/bpf: fixed cpu_set_t fails sched_getaffinity() over
  1024 CPUs
- [Low] selftests/bpf: test_prog_run_rcu() should use serial_test_
  prefix
--

commit a43644cb2b7ef39c6e6c522b27d082fa0631c6f5
Author: Jinyuan (Luke) Lu <t@luke.archi>

selftests/bpf: Test RCU grace periods during BPF_PROG_TEST_RUN

This commit adds a BPF selftest that runs two BPF_PROG_TEST_RUN loops on
the same CPU and checks that 20 RCU grace periods finish within 5 seconds.

> diff --git a/tools/testing/selftests/bpf/prog_tests/prog_run_rcu.c b/tool=
s/testing/selftests/bpf/prog_tests/prog_run_rcu.c
> new file mode 100644
> index 0000000000000..a444f90ed03ee
> --- /dev/null
> +++ b/tools/testing/selftests/bpf/prog_tests/prog_run_rcu.c
> @@ -0,0 +1,125 @@

[ ... ]

> +/* Repeats until a signal arrives. The alarm is for the case that the pa=
rent
> + * is stuck waiting for RCU.
> + */

[Severity: Low]
BPF code uses the modern multi-line comment style with the opening /* on
its own line.  Both this comment and the one above test_prog_run_rcu()
start text on the same line as /*.

[ ... ]

> +void test_prog_run_rcu(void)

[Severity: Low]
Should this be serial_test_prog_run_rcu() so test_progs -j runs it in the
serial phase?

This test pins two runners to one CPU in bpf_prog_test_run_opts() while
enforcing a 5-second budget on 20 global kern_sync_rcu() grace periods.
Under test_progs -j on a small VM, parallel workers can delay those waits
past the budget or suffer from the saturated CPU.

[ ... ]

> +	cpu_set_t cpus;
> +	__u64 start;
> +
> +	/* membarrier() does not wait for RCU on one CPU or with nohz_full. */
> +	if (!ASSERT_OK(sched_getaffinity(0, sizeof(cpus), &cpus), "getaffinity"=
))
> +		return;

[Severity: Low]
Will sched_getaffinity() fail with EINVAL on systems with more than 1024
possible CPUs?

sys_sched_getaffinity() rejects masks smaller than nr_cpu_ids bits with
-EINVAL, and the loop below also assumes CPU_SETSIZE as the upper bound.
Allocating the mask with CPU_ALLOC() and CPU_ALLOC_SIZE() using
libbpf_num_possible_cpus() avoids failing the test on large systems.

> +	err =3D kern_sync_rcu();
> +	if (CPU_COUNT(&cpus) < 2 || (err && (errno =3D=3D EINVAL || errno =3D=
=3D ENOSYS))) {
> +		test__skip();
> +		return;
> +	}

[Severity: Low]
Should this log which prerequisite was missing before calling
test__skip()?

test__skip() does not print a message on its own, and this check collapses
three different reasons (fewer than 2 CPUs, EINVAL under nohz_full, and
ENOSYS without CONFIG_MEMBARRIER) into a silent skip.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229011511.2474=
3-1-t@luke.archi?part=3D2
