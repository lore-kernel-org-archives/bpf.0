Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796102733;
	b=zR+qNyZT8QXjPKKohLsSTcBoC2ZFMISOkLduhxuTSTB/dU6ocJiFNii/bG6vqMadxeNp
	 acQ2S9jmiMSHDzNIGFBxomsVQIwiF+QY/wH0hDNqm6zoSWJ04QH3nklZD/A2RI+MQFAql
	 WLB0vJbStNYk2MXJiN9mCK3WSnaK1OeYkjnpPcfT1vjUTT+5esqBcT8OaYZxVd9XW/2CB
	 aQmNaioP4rq72OxfAnqOx7gOzBq7zfBUs8/EadhMFiduOxxxY8EFg7o3gObO70kJnoOtQ
	 EMObAJ6IE1hwqVfGXWzA5TqUXhrikX4MNhUilt69n4/5F70gD8HV1dc5VKGMYH8IYcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796102733;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=VvNJ5tEYOsbDlsAsmmwFXpoCfdVs4l8xAemLXvoXkAE=;
	b=waDLepXmxurUx0nELBRAHLh6fjAI3NOJ5XW/PJm39ja5uQeX8D6/o5EI06AI4JrUYDyG
	 AkOliCn4ZLx7Db3M7lZWI9eSPC0V9yfo6SHGy+jffosH0bk7kEBcZRvJ59AEbuTbBP6id
	 j/qWw0vVyZiTetCWxa/84tlXeFma4e9JMiSzi+L+YxDEnHrL3yayUznjmTZohVumWUgpj
	 CnGWSbG+TyHgK2Tm1XOd5st4ztOBUxThOEq/h+UKGDRdf+wslG3MyK7YNwH4qUiL6T0es
	 wvsHmakFt6L9+2sQgJEHlD1FTB4yVijqByj4dXqH2n50uNuP+sldn9n17/8M7W3a3/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zg4eTKmw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16D41606A31A
	for <bpf@vger.kernel.org>; Tue,  1 Dec 2026 05:25:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zg4eTKmw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5E51C1F00893;
	Tue,  1 Dec 2026 05:25:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796102732;
	bh=VvNJ5tEYOsbDlsAsmmwFXpoCfdVs4l8xAemLXvoXkAE=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=Zg4eTKmw6J3c5LXndzO83pwPKKt3aPcAMWvLSLkJV/yHO5FSt6SPhpCYfNriSXjmA
	 hfC0+MMmiNYXZTSngSGS+L7cYY2nYWy8sZdSXRtDLTyPYOnQdftFVqcMjll5oOej0s
	 LGVvWZGTxhmoGitcBlVtXzDU2x6uKx35M/R4jtwa1sMaPduOJsMSzkaOQH/8hcEm/5
	 uxKJCOorf8HxP2a5rft+CVUWb7DE+SzhsnxTI2URrVQspY1LSRxbAIa9UsS1fRvnkJ
	 zlpqMOBUk4iXzddGJYhwa/q1n7kn8mvJmj/cF58lPhJOtpgGP8xVE1s3pxJcUjtq2U
	 lKFfTPQnTYZoA==
Content-Type: multipart/mixed; boundary="===============6988554738535653955=="
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <5a040a80d6b891c96407a0ee54947a8acccd509b54de1d184e4aee64d9a4f0f4@mail.kernel.org>
In-Reply-To: <48315625f3762d677648ac0786736eec034c54c2.1796099738.git.memxor@gmail.com>
References: <48315625f3762d677648ac0786736eec034c54c2.1796099738.git.memxor@gmail.com>
Subject: Re: [PATCH bpf-next v1 73/73] sched_ext: Treat a cancelled program as a scheduler error
From: bot+bpf-ci@kernel.org
To: memxor@gmail.com,bpf@vger.kernel.org
Cc: tj@kernel.org,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,eddyz87@gmail.com,emil@etsalapatis.com,ihor.solodrai@linux.dev,kkd@meta.com,kernel-team@meta.com,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Tue,  1 Dec 2026 05:25:31 +0000 (UTC)

--===============6988554738535653955==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> sched_ext: Treat a cancelled program as a scheduler error

TL;DR:
- sched_ext now disables schedulers on bpf_throw() with a usable return value;
  is that intended?
- Comment, changelog and exit message ("see its stderr stream") may be
  inaccurate for bpf_throw()

> diff --git a/kernel/sched/ext/ext.c b/kernel/sched/ext/ext.c
> --- a/kernel/sched/ext/ext.c
> +++ b/kernel/sched/ext/ext.c

[ ... ]

> @@ -9435,6 +9435,25 @@ static int bpf_scx_validate(void *kdata)
>  	return 0;
>  }
>  
> +/*
> + * @prog, an op of a scheduler or an async callback of one, was unwound.
> + * The op returns 0 without having computed it, which would be taken for a
> + * CPU or for success, so this is as fatal to the scheduler as scx_bpf_error().
> + * The rq lock of the op's caller may be held here. scx_error() only
> + * claims the exit and leaves the disabling to irq_work and the helper kthread.
> + */
> +static void bpf_scx_cancelled(const struct bpf_prog *prog)
> +{
> +	struct scx_sched *sch;
> +
> +	guard(rcu)();
> +
> +	sch = scx_prog_sched(prog->aux);
> +	if (sch)
> +		scx_error(sch, "program %s (ops.%s, id %u) was unwound, see its stderr stream",
> +			  prog->aux->name, prog->aux->attach_func_name, prog->aux->id);
> +}

The comment says "The op returns 0 without having computed it", and the
commit message says "The program returns a default value, which is 0 for
a program of a scheduler".  Is that accurate for bpf_throw()?

The documentation of ->cancelled in include/linux/bpf.h says the program
is about to return the value of @cancelled_retval, or the argument of
bpf_throw().  Also, bpf_pad_insns() does this:

    if (!subprog && env->exception_callback_subprog)
            dst = BPF_REG_1;

so after bpf_throw(), or after any cancellation in a scheduler that has an
exception callback, the op returns a value the program chose.
pad_reports() returns true for every pad of subprog 0, including the
bpf_throw() site, so bpf_scx_cancelled() runs for these cases too.

A scheduler that uses bpf_throw() or bpf_assert() with a usable cookie or
a fallback exception callback kept running before this series, and is now
disabled.  Is that intended?  If so, could the comment and changelog say
that sched_ext deliberately treats bpf_throw() as fatal, rather than
giving the unreturned-value rationale?

Also, the exit message says "see its stderr stream", and the commit message
says "The stderr stream of the program says why the kernel cancelled it."
For bpf_throw() nothing is written to the program's BPF_STDERR stream,
since the verifier turns the call into a jump to the landing pad.  The
cookie passed to bpf_throw() is not in the exit message either.

Could the message say that the program may have called bpf_throw(), or
leave out the stream reference when there is nothing to read?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/46579809730
--===============6988554738535653955==--
