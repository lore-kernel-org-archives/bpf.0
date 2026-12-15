Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797345964;
	b=0bB5Bpt7c5MKphm42vORmlKUBIP+OvC3K+ou/PHJEXul8bJ0AejyTvBnOSImGNOj1fnH
	 bL/nJK6nALp7IFkusXyoQPu3J19q8/VGm98b825uxCAzpgOuMD0BBWK0rS/GFzN3KX+2s
	 DRYer7FP/oLi1ZRn6/V03BZ6N7fY+uea4iv166xKcUN1rdG4S48mWDps1qhw17NjEWTK7
	 C5ATe5N7JOP+Zm7eqXdNYcU7Oi7TsshFf/rgNlmQ2U08SDFMLI4mwU57XNkNqaU0cX7B/
	 GcyOtDb/FbvHZmsopvuVojq8plJo6HlE0OV4d655hJCNfPwqfmh+frqtqQ6qruoVKFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797345964;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=ko13as3n1KR7E7ewiBorMJnvldWju63eVXtwiTTNaR4=;
	b=TU+4A03DA1isoLww80A/COU4/gd91JHAwrNDyfRDld54gBaL3E6R5MirPO/KB6P9IS5g
	 AcLU4JNPvmYJpBrn4UzleePXYwtCBeSdu4oHgEb/h9F0cUQjMZUnmK++7OYTGeYz1jyjt
	 EaKCyEb3thNwNkQfbMn1CXn0bujmdRcWo8zbfNkb5IGkauCMqX3NIuHry4C4BZGNv6a9v
	 Esi44M5e0O45ky27H0YolGT3mVeqCEwjG+yB6kRyPURWNEORacSaXWap73xccrM0QTi6U
	 1nqMkYlNabYgpNpbZPsrSg2SVlMc1WJIKaFLRzQTbilcePuHw9g1Q7mHTt/F2AGwMgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PqxDRMQh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78F66606A31D;
	Tue, 15 Dec 2026 14:46:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PqxDRMQh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A4FCC1F01564;
	Tue, 15 Dec 2026 14:46:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797345964;
	bh=ko13as3n1KR7E7ewiBorMJnvldWju63eVXtwiTTNaR4=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=PqxDRMQhC0aO/3sWfA1n1JEgzReN4iw2IKT83lKYmEMGjhq2brwb118QcRgQdxxJk
	 47gb0ETeMA9z9+2OxkNsuXf2mdDbcnRsfIulexJ8DzhqhWBVWKOnr+okzWv4J+LQJ9
	 ecbpYeJcUZQYyaSXojlCB5Ugh+Gs4jHIxafIgT+r2b989Wlt71ZrCcPr3kxNUhTBhn
	 ctBekkDK0lRZOed0Q7vyBkjJpdF/jRC1YE5WaM3SSqUcnTslzsgWE8sjSvE5uBa5BG
	 Gj0j5P15W7MvlcIhjEq8vTrK1wKn7wwaTGvEtbgMRJPxvSXxqnXfKkZoRCSzTe5ZXx
	 ydFBqgv8k0WsQ==
Content-Type: multipart/mixed; boundary="===============0174466778042222261=="
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <e37ddc17e9605396bb9edbe4091cf53eebd4a3caf33ccf3289a65853b20a8162@mail.kernel.org>
In-Reply-To: <20261215-clean_bpf_samples-v1-4-2095cdeda6a4@bootlin.com>
References: <20261215-clean_bpf_samples-v1-4-2095cdeda6a4@bootlin.com>
Subject: Re: [PATCH bpf-next 4/6] samples/bpf: drop the trace_event sample
From: bot+bpf-ci@kernel.org
To: alexis.lothore@bootlin.com,ast@kernel.org,daniel@iogearbox.net,andrii@kernel.org,eddyz87@gmail.com,memxor@gmail.com,martin.lau@linux.dev,song@kernel.org,yonghong.song@linux.dev,jolsa@kernel.org,emil@etsalapatis.com,ihor.solodrai@linux.dev,danieltimlee@gmail.com,shuah@kernel.org
Cc: ebpf@linuxfoundation.org,bastien.curutchet@bootlin.com,thomas.petazzoni@bootlin.com,bpf@vger.kernel.org,linux-kselftest@vger.kernel.org,linux-kernel@vger.kernel.org,alexis.lothore@bootlin.com,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Tue, 15 Dec 2026 14:46:01 +0000 (UTC)

--===============0174466778042222261==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> samples/bpf: drop the trace_event sample

TL;DR:
- Commit message claims selftests cover the removed sample, but perf_event
  ctx->addr (PEBS) seems to have no selftest coverage
- The cited iters.c comm check doesn't appear to verify "test_progs"

> samples/bpf: drop the trace_event sample
>
> The trace_event sample attaches a perf_event program on various perf
> events:
> - HW CPU cycles
> - SW CPU clock
> - HW cache L1D
> - HW cache branch misses
> - retired instructions
> - intel lock loads
>
> The BPF part then retrieves some info about the execution context, like
> task name, user and kernel stacks and perf event value. Those info are
> passed to userspace through some maps (hash map and stack map).
>
> The bpf features exercized by this sample are already covered in
> selftests:
> - the selftests contain many perf event programs attached on a variety
>   of perf events
> - bpf_get_current_comm is used in various selftests, iters.c checks that
>   we are reading the beginning of "test_progs" in the returned comm name
> - bpf_get_stackid are exercized in various selftests, like
>   perf_event_stackmap
> - bpf_perf_prog_read_value has a basic test in perf_event_helpers.c
> - hashmap manipulations are the base of many selftests
>
> Drop the overlapping sample.

Is the claim that the features are already covered in selftests accurate for
the perf_event context field addr?

The removed bpf_prog1() reads it:

    if (ctx->addr != 0)
        bpf_trace_printk(addr_fmt, sizeof(addr_fmt), ctx->addr);

and trace_event_user.c sets up an Intel PEBS event for it (.config =
0x21d0, .sample_type = PERF_SAMPLE_ADDR, .precise_ip = 2).

The kernel handles this field in pe_prog_is_valid_access() via
case bpf_ctx_range(struct bpf_perf_event_data, addr): and in
pe_prog_convert_ctx_access() via case offsetof(struct bpf_perf_event_data,
addr):.

A git grep for "bpf_perf_event_data, addr", "ctx->addr" and
PERF_SAMPLE_ADDR under tools/testing/selftests/bpf finds nothing, and the
verifier ctx tests (verifier/perf_event_sample_period.c,
verifier_unpriv_perf.c) cover only sample_period.  The perf tool's
sample_filter.bpf.c reads kctx->data->addr through CO-RE and does not use
this ctx rewrite.

After this patch, does anything in the tree still load a perf_event program
that reads ctx->addr?  Should the changelog point to real coverage for it,
or say that this coverage is being dropped?

Also, does iters.c check the comm as described?

    "bpf_get_current_comm is used in various selftests, iters.c checks that
     we are reading the beginning of "test_progs" in the returned comm name"

The relevant program is iter_subprog_check_stacksafe(), a verifier
stacksafe() test with no __retval, so it is not executed under RUN_TESTS()
and its result is never read by prog_tests/iters.c.  Its nest_2() helper
also returns true as soon as any one of the first four characters matches:

    static __noinline bool nest_2(char *str)
    {
        if (str[0] == 't')
            return true;
        if (str[1] == 'e')
            return true;
        ...

so it would not verify the "test_progs" prefix even if it ran.  Could this
reference be fixed or removed?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/49561798332
--===============0174466778042222261==--
