Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797530593;
	b=MJExkjjFMlBpS3kwRKrU03qcbIGZdcjYhCPRBJTXQU5xZKYwBX/WyOJjNlBPRZ09teYj
	 p6Q3tNKcrD3UGXigPTubv5OQOiHB4MmHZTxRyFBUb5AE9rJGryFVapE2HtsfDCTgThccz
	 hfrfeeo8GpbYo58MQrgu6dVN78KWtGiAO2/QwbqV23zWKZ7oKJ3OB8Y4KPNgQ8p3vQJEV
	 jnNjCqPqEbrlUa2emXSSlMZqHcBggd+rEEdBoVbnaEL21qdTFMurVznQOaNDJemw30VSL
	 1DrK50xfuG6pK2IBhP2JQS5tSvmD1UsjJu7AbAKK7ksOwpr97275dQKtZ2o+p3oFdCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797530593;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=3uesvLv97QgBWPPh0urlCUWny+iLW0E5Z8yHLluOQR4=;
	b=NGrFC5rx44Qy3PPqD6uk/uNGh/K13x8u4uA4wn4j6WFnfSZIYi/jdyhkylLYpv59QpF7
	 3LFHnQRo5whIVifFd+zAlZhN7GlAyga9tP2zZRRfZSGcOtvfvi+JGz3NkSnkxvH7ZnlyJ
	 fmBbbLCP6p64vjZFd2VPtF+cexd1QHnIxy+TKv4MVMg2z5bFaI4pYyjr9SIZQaRBoQ5SX
	 r75pt76QAxKXh9uH+BZR2in2q/DuaVPF72mUt1ef47YEPYOsFmbSsJfi7rSvMZzhzqba+
	 UHyBMhZmHVv5w5KeTTsn/VWHmrsTIbsph8N2WbGZJGQOYBwO1ELTpS9W4gBjVbz59CA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FhjWtoD3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4163606A31D
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 18:03:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FhjWtoD3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 889E31F000D9;
	Thu, 17 Dec 2026 18:03:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797530593;
	bh=3uesvLv97QgBWPPh0urlCUWny+iLW0E5Z8yHLluOQR4=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=FhjWtoD3nIHqXIaV66wFMks6HTIDKqqDFT/0dtvBAYtxFGnpm+KQE1527jOUfC6U5
	 EaVazrnogVwzhSlHh7OYBh0IK81gWEL8I+ePcZaR1/9knZTQmmKUDu0l+TXPUBjfnj
	 DO33uWePdBA6ApbfEjKMh/pxcEHG+3PxG3pFkaFzvbM9nKnrcVtJInIYFUgXi/uluJ
	 /mDtMHoxGh6CS0WW0yweZe906PKW9WsA/Jx7MY5UejHB0CqiF3iBKgA+Ap7anJqcVa
	 jnWjnAEYw21wmBEusnj/HsdadhzcQGllIoxbQHrFBI+LdqceEsW6vUzejw913qaXV0
	 zFsl35gjAC9lQ==
Content-Type: multipart/mixed; boundary="===============5276586781766602735=="
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <0c85d0948a8a945881b9bd59637a8c40520e5681eae5591c144d27868848e081@mail.kernel.org>
In-Reply-To: <5a5588668a48590181da57de7a5b3221ef45b204.1797527075.git.memxor@gmail.com>
References: <5a5588668a48590181da57de7a5b3221ef45b204.1797527075.git.memxor@gmail.com>
Subject: Re: [PATCH bpf-next v1 09/36] selftests/bpf: Check that a kfunc fault in arena cancels the program
From: bot+bpf-ci@kernel.org
To: memxor@gmail.com,bpf@vger.kernel.org
Cc: ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,eddyz87@gmail.com,emil@etsalapatis.com,ihor.solodrai@linux.dev,kkd@meta.com,kernel-team@meta.com,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Thu, 17 Dec 2026 18:03:11 +0000 (UTC)

--===============5276586781766602735==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> selftests/bpf: Check that a kfunc fault in arena cancels the program

TL;DR: Test issue: in arena_kfunc_trace.c, run_traced() and run_kept_address()
sit outside the arch #if, so they may be unused on s390x and other
architectures and break the selftests build under -Werror.

> diff --git a/tools/testing/selftests/bpf/prog_tests/arena_kfunc_trace.c b/tools/testing/selftests/bpf/prog_tests/arena_kfunc_trace.c
> new file mode 100644
> --- /dev/null
> +++ b/tools/testing/selftests/bpf/prog_tests/arena_kfunc_trace.c

[ ... ]

> +static void run_traced(struct arena_kfunc_trace *skel, struct bpf_program *prog,
> +		       struct bpf_program **tracers, int page)
> +{

[ ... ]

> +static void run_kept_address(struct arena_kfunc_trace *skel, int page)
> +{

[ ... ]

> +void serial_test_arena_kfunc_trace(void)
> +{
> +#if defined(__x86_64__) || defined(__aarch64__)
> +	struct arena_kfunc_trace *skel;

Can this break the test_progs build on other architectures?  run_traced()
and run_kept_address() are non-inline static functions defined outside the
#if, but their only callers are inside the
#if defined(__x86_64__) || defined(__aarch64__) block.

On s390x, riscv64, ppc64le or loongarch both functions are unused, and
test_progs is built with -Wall -Werror:

    COMMON_CFLAGS = -g $(OPT_FLAGS) -rdynamic -std=gnu11 \
          -Wall -Werror -fno-omit-frame-pointer ...

so this should fail with:

    'run_traced' defined but not used [-Werror=unused-function]

and the same for run_kept_address().  BPF CI builds selftests on s390x.

Other arch-gated tests put the guard around the helpers and provide a stub
in the #else branch, for example prog_tests/callx_rodata_lskel.c:

    #if defined(__x86_64__) || defined(__aarch64__) || ...
    static void run(int prog_fd, int expected, const char *name)
    ...
    #else
    static void __test_callx_rodata_lskel(void)
    {
    	test__skip();
    }
    #endif

Should the #if be moved so it also covers run_traced() and
run_kept_address(), or should they be marked __maybe_unused?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/50113659715
--===============5276586781766602735==--
