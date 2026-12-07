Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796681015;
	b=uhHWGfzwaepoXgMXItOz4o60pqd7WAeky0HsjVgguIzfPZajhiPhfFEdyCiOrx3ugMXm
	 2siRF4B0a89KkktetiiSVAFXJpPFOcVOMSW0D5Uetd/rIN6ijU3RzmNxMHjtxSSEhyqTs
	 33T9NrpjjedFYxk0axIAYXpef/Ipx31SWJkPdLA9fHlx28kpj/6nvwpTu5vuGFow9nj7s
	 RoTwisxJXeMlFozlgzfucxIkM7UV0zR66LtHEdeQBRmFCXV8aDX46SIYWFPJXLPW/gr4/
	 6mhejGR264QFx/+cuPKQiQ8wA7uy69xyT9PTwmBGIqm5lO2yxBo4g9IdSgwYGhGWRSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796681015;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=Wc9h2kyEbyUp3Tu4rwsOKONq5IDd/xshlJbkno9Bm1E=;
	b=1azdIjUwqfti6bvzhqPA8QKt5qHbR5KEb2QpFlGJgRIaeNEoN+bLhU/8Qyg4mpR46sVm
	 9kh9xSFg8BGUj9HfEQbYirTCnMAYMCUH/Fv9bV4N0HVmMCkFQykbTUVdTfrsI6Yvp9Pk6
	 ENrqEer10Ftv5oyvuf+KriKi+j1ZxOi1WL2XGmIPpYWife8J42Gw3JQefcrXFek2gH/Ws
	 08kQU76U0CDWQDUPnQHq2AKnPViSfYdnbbyNbJhGnOfoRoQosjwxD2lPRYaDb5OpFDX+w
	 UH9w650/QOJ3F4hgie25p03m1Z9IibsOhie92aWQ08cK8xtT7XZdqDK6bhEsDa0Lmwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dCjrRF6q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5BD6606A31D;
	Mon,  7 Dec 2026 22:03:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dCjrRF6q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5B83D1F00936;
	Mon,  7 Dec 2026 22:03:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796681015;
	bh=Wc9h2kyEbyUp3Tu4rwsOKONq5IDd/xshlJbkno9Bm1E=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=dCjrRF6qeXmWO8b9fZpYLcsHLGdWiG5JzO1e9O4a+j4wAEijNFLzXrGRIHTRGxXaV
	 vfAxC7nXKbGO623uMy4GvlP63fsUnF3MQwRJhmwn6nGOKKcbzOETttDonMfB2BYWDI
	 506Wfv6a77Klg+t0hX43e8AdXbrPZjTBbqmmGaW/5oGcDNZr7TCzxwowFTsWaA1EtW
	 vH/k+YdUQfd0zO8KF159Qp7vjR2RPS3gIqe4VBPiTUP26OqiwhC7MpA0PL09JQM97H
	 VDfm8GHsZXJuSHdgHnJbI1unYvI5oI9UQVmDBIOVy0xpJtnL7gdy94dFHvhqJhZUlN
	 IviZIcPZzKBBQ==
Content-Type: multipart/mixed; boundary="===============0903220833114937656=="
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <56324d76bcad4205c089052a74bf72eefdf9757b004ee27b876d465ec96c658a@mail.kernel.org>
In-Reply-To: <20261207212227.1207691-5-priya13swarn@gmail.com>
References: <20261207212227.1207691-5-priya13swarn@gmail.com>
Subject: Re: [RFC PATCH bpf-next 4/4] selftests/bpf: Test 4-byte spills into the half of a slot closer to FP
From: bot+bpf-ci@kernel.org
To: priya13swarn@gmail.com,bpf@vger.kernel.org
Cc: ast@kernel.org,daniel@iogearbox.net,andrii@kernel.org,eddyz87@gmail.com,memxor@gmail.com,martin.lau@linux.dev,song@kernel.org,yonghong.song@linux.dev,jolsa@kernel.org,emil@etsalapatis.com,ihor.solodrai@linux.dev,john.fastabend@gmail.com,shuah@kernel.org,linux-kselftest@vger.kernel.org,priya13swarn@gmail.com,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Mon,  7 Dec 2026 22:03:33 +0000 (UTC)

--===============0903220833114937656==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> selftests/bpf: Test 4-byte spills into the half of a slot closer to FP

TL;DR: Test issue: in spill32_into_high_half_checkpoint, the stack-indexed
load after the checkpoint may keep both halves live, so the test might pass
even without the dead-half patch.

> diff --git a/tools/testing/selftests/bpf/progs/verifier_spill_fill.c b/tools/testing/selftests/bpf/progs/verifier_spill_fill.c

[ ... ]

> +/* The spill survives a checkpoint where the half farther from FP is dead */
> +SEC("raw_tp")
> +__log_level(2)
> +__success
> +__flag(BPF_F_TEST_STATE_FREQ)
> +__msg("r2 = *(u32 *)(r10 -4) {{.*}}R2=3")
> +__naked void spill32_into_high_half_checkpoint(void)
> +{
> +	asm volatile (
> +	"r6 = 0;"
> +	"*(u64 *)(r10 - 16) = r6;"
> +	"*(u64 *)(r10 - 8) = r6;"
> +	"call %[bpf_get_prandom_u32];"
> +	"w1 = 3;"
> +	"*(u32 *)(r10 - 4) = r1;"
> +	"goto +0;"
> +	"r2 = *(u32 *)(r10 - 4);"
> +	"r0 &= 0xff;"
> +	"if r0 > r2 goto 1f;"
> +	"r1 = r10;"
> +	"r1 += -16;"
> +	"r1 += r0;"
> +	"r0 = *(u8 *)(r1 + 0);"

Does this test reach the new branch in __clean_func_state() that the
previous patch adds?  The comment says the half of fp-8 farther from FP is
dead at the checkpoint, but the variable-offset load after the checkpoint
looks like it keeps both halves alive:

    "r1 = r10;"
    "r1 += -16;"
    "r1 += r0;"
    "r0 = *(u8 *)(r1 + 0);"

In the static liveness pass, arg_track_alu64() handles "r1 += r0" (r0 is
not FP-derived) by setting dst->off_cnt = 0.  record_load_store_access()
then calls record_stack_access() with off_cnt == 0, which calls
mark_stack_read_all().  Every half-slot of the frame becomes FM_MAY_READ
there, so both halves of fp-8 are live at the "goto +0" checkpoint.

With lo_live and hi_live both true, __clean_func_state() skips the
"if (!hi_live || !lo_live)" block, and the 8-byte spill 0x300000000 stays
untouched.  The program would then load with R2=3 whether or not "bpf: Keep
the high 32 bits of a spill whose other half is dead" is applied.  Apart
from "goto +0" and BPF_F_TEST_STATE_FREQ it does the same as
spill32_into_high_half, which has no checkpoint.

By contrast, imprecise_scalar_spill_half_dead reads only r10 - 4 after its
checkpoint and indexes single_byte_buf rather than the stack.

Would it work to drop the stack-indexed load after the fill, since the
__msg("... R2=3") already checks the value?  Alternatively, the load could
index a non-stack object so that only fp-4..fp-1 is read after "goto +0".
Without the dead-half patch, the checkpoint would then turn the slot types
into STACK_MISC/STACK_POISON, R2 would be unknown, and the __msg would
fail.


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/47925814636
--===============0903220833114937656==--
