Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796463327;
	b=ZdFCcEwAchxy1OqeNoePIpfvONicUVMNrZMq+vIdo8wTQhcNs78004p8bgByQrpORHW1
	 xQnTRvTlNSHdu1YI+OwHAlzoN6yjP69BU6pk6Af1/2tS1THeTnHOywmaBQ5TMUkeKxtoQ
	 2vSveMsQCa2CrGwzTnYWOZXpeJNpGdAfDC7gRVIRx9Yg3VXOc7gUi8YTrMpRVqfdrF2Ii
	 FdZAcFYiPM77cSRftOPQkThutmR2+VWNM1A1Rg8wKrYREtjDmz3xQ0u3AUcU7p9skckBy
	 Q0aemDW1aoC02hPDZ1IslBHQnAtpfyxEwSPmGjCE0cFdOcyp3YF3xK3pz8W0u/vgmNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796463327;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=bY3p1LC0BdLvR9OaZJsUS4YgzJmYy0HYhEWoNkopP9Q=;
	b=mFhDox+8wg9XuqZO5UygKp6OujR5O9h8OA5Q9BHLL55/eMi8H0gOuV3x159NKiIjxFFo
	 OUzopf2lj4IMGhiSU3gKLQBHqMkbt7Iqu0nCqt/jpU+6KoEO/407XrnCVkgetO5DtpVII
	 soCs5GLkSbiCZciT3ARHVhbHxhzArgx1mJ0hOwR/0F3czMsqkYAwo7FyNexdkwAl6b2MV
	 JBB1ewKN5i1fYx9H1uvZuS+sIfo6snw+oczPCSWnVdAPnV6hNO7JqtwE3ANH8ibFzIO2e
	 dbh5DlLAfEnYhRuASNfNFkuS3P3/nx1c1BDbvmVkN9ulHoBG0itFewUsDzZbc4dfIJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T4SbFpuH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51EC6606A333;
	Sat,  5 Dec 2026 09:35:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T4SbFpuH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2F3891F00A07;
	Sat,  5 Dec 2026 09:35:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796463326;
	bh=bY3p1LC0BdLvR9OaZJsUS4YgzJmYy0HYhEWoNkopP9Q=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=T4SbFpuH6eXDnto0CtyE27rc6tdCl7/Ms4kJNIU9kAlKWo/SbksX8Pgi9dUBK2OY6
	 4kTfbCzQoGEOSDqLyuXtv9uexUQHbz6UHKX/toFjUFiSLKol4ztbglTEZOhUlgxVix
	 p8eJmGwcV7lEjVjOxEq1x4cm6VLQpOm3Bo20ByuWe3IflJ0imxS1hWNHsIVnO3LvDT
	 0fvvlWSDIj9HE7G8M1/HBLKVH2LurfUlNYffR33HD6GSOllLJtBlds0Tb/7vC/LLuh
	 JaueSuuqB7nyNCcfcP1jd6OY0QYXGL0KeRR3BA02FpzKb6INJEO56zwL0H9CxqZLcD
	 FQMtxFcZAYfiQ==
Content-Type: multipart/mixed; boundary="===============5400347892695212052=="
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <b62d856bf14092e5590df629a020b8e5f23031106ba0bb7283cc337a70e075d3@mail.kernel.org>
In-Reply-To: <20261205090934.3813585-2-r41k0u@ubuntu.com>
References: <20261205090934.3813585-2-r41k0u@ubuntu.com>
Subject: Re: [PATCH bpf 2/2] selftests/bpf: Test raw_tp test_run ctx padding for tail calls
From: bot+bpf-ci@kernel.org
To: r41k0u@ubuntu.com,bpf@vger.kernel.org
Cc: ast@kernel.org,daniel@iogearbox.net,andrii@kernel.org,eddyz87@gmail.com,varunrmallya@gmail.com,kc@kcsrk.info,yonghong.song@linux.dev,memxor@gmail.com,ngs@cse.iitm.ac.in,netdev@vger.kernel.org,linux-kselftest@vger.kernel.org,r41k0u@ubuntu.com,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Sat,  5 Dec 2026 09:35:25 +0000 (UTC)

--===============5400347892695212052==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> selftests/bpf: Test raw_tp test_run ctx padding for tail calls

TL;DR: The new selftest uses "#pragma clang loop", which bpf-gcc doesn't
recognise. The -Werror build may then fail for test_progs-bpf_gcc. Suggest
bpf_compiler.h's __pragma_loop_unroll_full instead.

> diff --git a/tools/testing/selftests/bpf/progs/tailcall_raw_tp_ctx.c b/tools/testing/selftests/bpf/progs/tailcall_raw_tp_ctx.c
> new file mode 100644
> index 000000000000..e8380d19892a
> --- /dev/null
> +++ b/tools/testing/selftests/bpf/progs/tailcall_raw_tp_ctx.c
> @@ -0,0 +1,37 @@
> +// SPDX-License-Identifier: GPL-2.0
> +#include <linux/bpf.h>
> +#include <bpf/bpf_helpers.h>

[ ... ]

> +SEC("raw_tracepoint/sched_switch")
> +int target(void *ctx)
> +{
> +	__u64 *a = ctx;
> +
[ ... ]
> +#pragma clang loop unroll(full)
> +	for (int i = 1; i < 12; i++) {
> +		if (a[i])
> +			return 1;
> +	}
> +	return 42;
> +}

Will this build with bpf-gcc?  The selftests also compile every progs/*.c
for test_progs-bpf_gcc, with -Wall -Werror in BPF_CFLAGS, and GCC does not
recognise "#pragma clang loop":

  error: ignoring '#pragma clang loop' [-Werror=unknown-pragmas]

If tailcall_raw_tp_ctx.bpf.o fails to build, tailcall_raw_tp_ctx.skel.h is
missing and prog_tests/tailcalls.c, which now includes it, cannot compile
for that runner.

Even if GCC only warned, the loop would not be forced to unroll, and a
non-unrolled loop would index ctx through a variable pointer, which the
verifier rejects for PTR_TO_CTX.

Commit 52dbd67dff5d ("bpf: Abstract loop unrolling pragmas in BPF
selftests") added bpf_compiler.h for this reason, and progs/test_skb_ctx.c
uses __pragma_loop_unroll_full for a similar loop over ctx fields.

Should this include "bpf_compiler.h" and use __pragma_loop_unroll_full
instead?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/47503569594
--===============5400347892695212052==--
