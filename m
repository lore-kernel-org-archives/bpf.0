Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797883303;
	b=1H8g73V7TVBu1xLCaQEQRbaPKaP2deO+WJix94gGkP+n9VOjiN97vtWBTFdiD1pf89tH
	 vfZ9jOdRrPlxWAJ1vWDVdXQc53fsrZ+b/crc6j29puu3KCHovxJEVz76S/EQngHvZl/bm
	 vg2AQoAIqPWu61p+Yx0ziA8WIOyiaF4oBeMx1QO+PePVNAPZ4RSNBSfi2qLh290lCWmwV
	 a9yiTYXcugevOAltepShJvkJb53WBcTAWloTE98DPuLOqeWwJgsyGtrC/vwZXyPcESxW3
	 RqhscbFTvmYm0wd23wF8p9OXteo7KUohmAEhlTWju9eZEp/39iRcopTxnAR8jfwEang==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797883303;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=uyK5n0gbCAqTvHetm9T7LhlP259M/zLqBvATs5Oqy+w=;
	b=kCxldi4P2ZEZEGo5pYfVF7VtMNJLagjB4njytYfQVOf5yQSnJCjiIZqEW0q8DDMTRkfK
	 oUa0uu5np5pBpzeg7FHq52Xt+8krXfHRAEp/RKa7SxP32gRVrpWobigMsThUqbh1bl5vk
	 tTei3/Gz10OXIKaaKv4lelXDn0Unt2vX9tdFQIUhh6Y+h73YDVMkBfh4XE/gKoMT1im6k
	 vaUpVpRDAzDSX0fypqNwwA5buWm3rYEyU/1KGpw+e90HqgHJXVePT2dvroM6wGNqQi/d+
	 QNkMEr3h1D0hs4Mkryu/UbOlmzJQpUvp37kvOVbdBIyYQXlXRho9tOX33YdR7eNEBKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FLs7VHwY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 401FE606A31A
	for <bpf@vger.kernel.org>; Mon, 21 Dec 2026 20:01:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FLs7VHwY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BD02D1F000D9;
	Mon, 21 Dec 2026 20:01:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797883302;
	bh=uyK5n0gbCAqTvHetm9T7LhlP259M/zLqBvATs5Oqy+w=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FLs7VHwY8czA2vzT6CyqEBnoamo/KLcHAd7EUFL9nPJaEqwvTGMm6RvuVeMZWilqJ
	 z8PNiNVtTQxlTgs/BsV4EH4fSiqRIuR393bn2ToxRx/A8XnNRpIof+Nppzkeq/ELf1
	 TAyz8uv+/mZWk+zskTSq789lQ3N/DrCdKYNwoEoUEsCyC/SRrZ/TmBHqJa05Zu6v5k
	 /SBbT096rivH9d/hpicpVpezGyeGVknQt7OCOHhAlfyG2XepJya+jUIeu6vPKBaq8c
	 YxCWPi6ah7B9iuNGhFL4aG38PZ50NlE1bZueBsbAxYJHqs/e6+8O6EEXPiQEdL2NmR
	 UwEYWXuwppi7w==
Message-ID: <sashiko-outbox-283121@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH AUTOSEL 7.3] selftests/bpf: Test stack arguments across
 may_goto
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sasha Levin" <sashal@kernel.org>
Cc: bpf@vger.kernel.org
In-Reply-To: <20261221171316.1184659-1124-sashal@kernel.org>
References: <20261221171316.1184659-1-sashal@kernel.org>
 <20261221171316.1184659-1124-sashal@kernel.org>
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
Date: Mon, 21 Dec 2026 20:01:42 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] selftests/bpf: naked 8-arg subprogs break verifier_stack_arg
  BTF loading
--

commit dfc40d4d4413993ca4028d241727f5df5f95cbf7
Author: Alexei Starovoitov <ast@kernel.org>

selftests/bpf: Test stack arguments across may_goto

This commit adds three BPF verifier selftests in verifier_stack_arg.c that
pass arguments 6-8 on the stack across may_goto loops in the callee and
caller.

Link: https://patch.msgid.link/20261027190314.1440199-20-alexei.starovoitov=
@gmail.com

> diff --git a/tools/testing/selftests/bpf/progs/verifier_stack_arg.c b/too=
ls/testing/selftests/bpf/progs/verifier_stack_arg.c
> index 14152dae2a8f0..b89eb1de93c91 100644
> --- a/tools/testing/selftests/bpf/progs/verifier_stack_arg.c
> +++ b/tools/testing/selftests/bpf/progs/verifier_stack_arg.c
> @@ -432,6 +432,125 @@ __naked void stack_arg_sequential_calls(void)
>  	);
>  }
> =20
> +/*
> + * A JIT passes the first stack arguments in registers. may_goto is not =
a call: they must be
> + * the same after it, also when it looks at the clock. That is once in 6=
5535 iterations.
> + */
> +__naked __noinline __used
> +static long loops_then_reads_8args(long a, long b, long c, long d, long =
e, long f, long g, long h)

[Severity: Medium]
Does adding __naked subprogs with parameters here break BTF loading for
verifier_stack_arg.bpf.o in this tree?

Clang drops parameter names (leaving name_off as 0) in BTF_KIND_FUNC_PROTO
entries for __naked subprogs like loops_then_reads_8args(),
spins_then_reads_8args(), and reads_8args().

In this tree, run_subtest() in tools/testing/selftests/bpf/test_loader.c
only repairs anonymous __naked parameters when __btf_func_path() is set,
per commit 5b31de88920b ("selftests/bpf: Add BTF fixup for __naked subprog
parameter names").

Without that fixup, btf_func_check() rejects the shared .BTF section with
-EINVAL, and bpf_object__sanitize_and_load_btf() ignores the error because
kernel_needs_btf() is false.  bpf_object_load_prog() then omits func_info,
so btf_check_subprog_call() fails before setting sub->stack_arg_cnt.

As a result, check_stack_arg_read() rejects incoming r11 loads with
-EACCES, breaking both the three new tests and the existing stack-argument
subprog tests in verifier_stack_arg.c.

Either the upstream prerequisite handling anonymous BTF_KIND_FUNC
parameters should be backported as well, or these __naked tests should be
moved to a separate file using __btf_func_path(), like
verifier_stack_arg_order.c.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221171316.1184=
659-1124-sashal@kernel.org?part=3D1
