Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796174033;
	b=evn1iGg7W+uRERjFMETSC5wTtmSv1UPikcN16oXK/PQWcou+UMu0YbUENfd0K6nQr/UJ
	 7lnq1oyfk/v9At9tJCQ2A6aMFd7sVSR8TAiPDGGDOl2Bhjk/5AJOgNobOvhKWvy1XaxG6
	 N7CloQ8TWGL2p0CxKUQuNi5PGhhP78Ak02B4JWSm1k/1AZCUxj4SsymACewSemRfo6Nl/
	 ivvQLiF70IAtfdiUwSAIIq1BbgurVNt2aYWlj9ZFHBcSxVH6+OIpcKx6/Zzh2KTdXmBUV
	 bJXr6DMze5XrOd9f+GK5W0/eGtWqoqXZTzLvltbR5bJNxgp+TILyyhIUeiefrII0/jA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796174033;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=E847Mpy/7gsJfJLuhefHbwC/kk6QVpQPDnNGHklXqjM=;
	b=CZI5ZhwnJg4MeURLwWPcxlE872BLAyWpW/fSqqvMW2dbUnqr69FfZpWt5nR5s6u2v7Fn
	 9nYwd9veDVLR9bLAi0BuGKgbxYHNzOc2oal/Q8sFAmrjCAL9nXvX08umMO1p0f0cs1cN0
	 UUetIwRJ4lqT6ZkdVkVeswkVVFqnqLaZs8BDeY9i8+WP2iewHogxWk6y4hn1WsV2VrHSH
	 d23614I/lVIMGSc3x25iTLOX5sWZdtinwB3egnZrT3WR+2vDoiUzNcSY1ym1dILa2ZzDr
	 B/J6AIhKGJiiN9QeStr3emfvWgmf7bI7WB//MuqIMzoNfGsJDD3VBjXnz0N95u0cERg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Avt4M6pF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A06DC606A31A
	for <bpf@vger.kernel.org>; Wed,  2 Dec 2026 01:13:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Avt4M6pF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E98A01F000C1;
	Wed,  2 Dec 2026 01:13:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796174033;
	bh=E847Mpy/7gsJfJLuhefHbwC/kk6QVpQPDnNGHklXqjM=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=Avt4M6pFXHcO1FJiyQBmxECFw1oM3+fcoHOckccNEGko4Flg7xTT3Gytb9sKBiEmy
	 SOMIVlskUBcFCf3sm8StSYu0NZR3KU52tJemdqvYpOHiLrFzbXoKM0TFDpdSFpXXmK
	 jHSWN0SrPeHk5Tj38xvDl9Jd2lxnKo2/P3O2nmCyjl9U78YuCu3bNwWzjQTZ9NVrGq
	 8PlqlkdpFrUTqypAbUvIU53pQ93kna/+5otL2W2/qmViT/VjKPPU5daAyS52SPG5Vt
	 KEKa+Yl06vosER/jgm1SatXH7YLtM5cmsDdhniF2M1ZXrDs69YfWm6VAtiUgdEGMqz
	 3bdcSUgVRexXQ==
Content-Type: multipart/mixed; boundary="===============0974472986574286145=="
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <a0639de449fd4f8ca45a82936271218bb746b417c8aeeefa92cdd3258174303f@mail.kernel.org>
In-Reply-To: <20261202001639.2301557-3-alexei.starovoitov@gmail.com>
References: <20261202001639.2301557-3-alexei.starovoitov@gmail.com>
Subject: Re: [PATCH bpf-next 2/6] bpf: Check many main programs in one set of insns
From: bot+bpf-ci@kernel.org
To: alexei.starovoitov@gmail.com,bpf@vger.kernel.org
Cc: daniel@iogearbox.net,andrii@kernel.org,eddyz87@gmail.com,memxor@gmail.com,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Wed,  2 Dec 2026 01:13:51 +0000 (UTC)

--===============0974472986574286145==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> bpf: Check many main programs in one set of insns

TL;DR: bpf_precision_free() may not return all env->mem charges (the seen hash
set, the hops_to_err part), so later main programs could spuriously fail with
"too complex: memory".

> diff --git a/kernel/bpf/precision.c b/kernel/bpf/precision.c
> --- a/kernel/bpf/precision.c
> +++ b/kernel/bpf/precision.c

[ ... ]

> @@ -1780,6 +1780,8 @@ void bpf_precision_free(struct bpf_verifier_env *env)
>
>  	if (!prec)
>  		return;
> +	if (prec->data_deps)
> +		env->mem -= 18 * prec->words * sizeof(long) + 5 * env->prog->len * sizeof(u16);
>  	kvfree(prec->func);
>  	kvfree(prec->loops);
>  	kvfree(prec->hops_to_err);

Does this return all of the memory charged against env->mem for the
precision data?  With do_check_mains() now running do_check_all() once per
main program, any charge left behind stays in env->mem for every later main.

Two charges look like they are not returned.  First, the failing-path hash
set is charged each time it grows in bpf_failing_path_was_here():

	set = kvcalloc(2 * size, sizeof(*set), BPF_VERIFIER_GFP);
	...
	env->mem += size * sizeof(*set);
	kvfree(prec->seen);
	prec->seen = set;

bpf_precision_free() does kvfree(prec->seen) but does not subtract that
charge.  The next main starts with seen == NULL and seen_bits == 0, so the
table is reallocated and charged again.  This is reachable when a pass
fails, find_failing_path() -> run_path_sensitive() -> do_check() ->
flow_add() -> bpf_failing_path_was_here() runs at join points, and a later
pass then succeeds.

Second, when alloc_masks() fails after its charge:

	env->mem += 18 * prec->words * sizeof(long) + 5 * env->prog->len * sizeof(u16);
	err = bpf_check_limits(env);
	masks = err ? NULL : kvcalloc(...);
	if (!masks) {
		env->mem -= 18 * prec->words * sizeof(long);
		return err ?: -ENOMEM;
	}

the 5 * env->prog->len * sizeof(u16) part stays charged while
prec->data_deps is NULL.  A main can still be accepted in that case, since
bpf_partition_for_pessimized() returns the error and do_check_all() takes
the !offload accept path.  The "if (prec->data_deps)" test above then skips
the subtraction even though hops_to_err is freed.

do_check_mains() resets env->max_mem to the load-wide limit before each
main, so the stale bytes count against it.  Could a later entry then fail
in bpf_check_limits() with "BPF program is too complex: ... memory" for
memory that was already freed?  The stale amount grows with the number of
entries, and the commit message targets loads with 32 or more.

Should bpf_precision_free() also subtract the size charged for prec->seen,
and should the hops_to_err part be keyed on prec->hops_to_err rather than
prec->data_deps?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/46780056583
--===============0974472986574286145==--
