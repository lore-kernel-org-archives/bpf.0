Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796102750;
	b=L4L8sqUzyLxH7/sabduufJGo1YHhxTivzmsvGqKBWW8ZqndejqitqPh6+1Aqiazx+73G
	 13jSW+9wZ//mF93gL5dx9z+84b2JoPGMXiDoqN6BcTt1ojy2+tKqdD/+Lh3EXeNIgdVHi
	 CLbGYx5lfjPjGa8qstY2VqHHxyb6vhmIyaUHFHw5cH/PGiUCSLAx7xrt2JV95i5qiWsdK
	 JGafxCEk1EAlYkYt+rcQ4CyXhA6Yi5avYIKQY9AZohRGpQhz7WfSk16SGIbR8jW5hi3WE
	 nJzS++0CNSB7mHrbivEOoP3m5QptXrZDhU6bOiuTH9H/BuXF3usE7H1gUTp7UheaU5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796102750;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=fTd5V9S6U4e8uZn+g8eUGbj07wOfZez0MMjqx/K+RYQ=;
	b=w7gUKDPlaea1kMsIQ+S1TBkj9jY5ZcYqWMUgv6MU515XEVto3UZ6QS49BftNmHx5EdzJ
	 vEzWJlea1Y7XE9qLkQEkfe0YAurs9KDsxBoLyzjgtZhc3paHjuFETTKXmlRcbnjLhXYmS
	 AN5E6s8pRUX2SDHDgw/b6Jx5jG+VocR2krlgOKA9gMpGxj9FGTTa4VBPOWiLsDG0rLEpS
	 dP98en0e0nYrF3sWHVQcVItbE7PY7TDXkIT0Vtm8Wm36s6pbAEM4Kd+pAp7g90P72FPFr
	 fA+Tt3blYYmxZIc1TFLLfnBKWBM7mm440HEVq5nzMEUsfsfu/fS0ZN+aHu+mInnHM/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kEtZdgqo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B3E4606A31A
	for <bpf@vger.kernel.org>; Tue,  1 Dec 2026 05:25:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kEtZdgqo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6F6FF1F000C1;
	Tue,  1 Dec 2026 05:25:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796102749;
	bh=fTd5V9S6U4e8uZn+g8eUGbj07wOfZez0MMjqx/K+RYQ=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=kEtZdgqoRVDa4Fy/tXJEXq5/qXcpBIiLjoXH25ZhckzbKgWIQTTZ2X8QhAHaDpbkh
	 LcSEWa73YPnoN5kG3Zpi3IB7J89BGZWeeBHpnieqdliCG5biiGffAj+ZwCsSfCvkBR
	 3Td2YS4muXUEwExAVT3q7x2svisImT0FZGaHeCk3m7oLHsWBSCxE44hMZ7UAOv0DPY
	 CwfYgmJaSpY/2SO00wwQlwMt6ofgmnS9AAN6qhizR6dLkn0dSoE7EMFg+Fwcn1O5r8
	 8/h1rDCwY+tYhakO5Uw0vSuq5dddorWpMvhn+LZ5HivMf6KiUNmtlu9lt3IkLiqBGq
	 uuvYnCOq9bajA==
Content-Type: multipart/mixed; boundary="===============1862228995369778653=="
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <fe3df1eda42befab749701a498b87960af3caa55ffa18fe99db779f68d498de1@mail.kernel.org>
In-Reply-To: <6cfcc9682569a0a297a8b65a8a858d8757cf6c97.1796099738.git.memxor@gmail.com>
References: <6cfcc9682569a0a297a8b65a8a858d8757cf6c97.1796099738.git.memxor@gmail.com>
Subject: Re: [PATCH bpf-next v1 48/73] bpf: Find at a site that a frame holds more than a landing pad releases
From: bot+bpf-ci@kernel.org
To: memxor@gmail.com,bpf@vger.kernel.org
Cc: ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,eddyz87@gmail.com,emil@etsalapatis.com,ihor.solodrai@linux.dev,kkd@meta.com,kernel-team@meta.com,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Tue,  1 Dec 2026 05:25:48 +0000 (UTC)

--===============1862228995369778653==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> bpf: Find at a site that a frame holds more than a landing pad releases

TL;DR: The new early count in visit_refs() may reject programs that loaded
before: at call sites, the hand-over retry that would move a passed reference
into the callee is never tried, so loading fails with "too much is held".

> diff --git a/kernel/bpf/pads.c b/kernel/bpf/pads.c
> --- a/kernel/bpf/pads.c
> +++ b/kernel/bpf/pads.c

[ ... ]

> @@ -1269,8 +1278,9 @@ static int visit_refs(struct bpf_verifier_env *env, struct bpf_pad_plan *plan,
> +	/*
> +	 * Each reference needs a release of its own, also a pointer without a location, which takes
> +	 * a hidden slot. A loop that acquires in each trip and has no exit but this site is
> +	 * rejected here: no state of it reaches an exit, where a leak is found.
> +	 */
> +	for (i = st->frame[st->curframe]->entry_refs, pos = 0; i < st->acquired_refs; i++)
> +		pos += !i || st->refs[i - 1].type != REF_TYPE_RES_LOCK_IRQ;
> +	if (pos > BPF_PAD_MAX_ENTS)
> +		return BPF_CONFLICT_TOO_MUCH;

Can this early count make a program fail to load that loaded before the
patch?

At a BPF_SITE_CALL plan (check_unwound_arrival()->unwind_frame()->
bpf_pad_visit()->visit_refs()), the caller frame's refs[] can include a
pointer P that the caller passed to a static subprog in R1 and kept no copy
of.  The callee releases P on its normal path, but it can unwind before that
release.

Before the patch, a state holding 8 located references plus P filled 8
entries, and P took the no-location branch (plan->no_place = err;
continue;).  settle_plan() then returned BPF_CONFLICT_NO_PLACE, which
conflict_of_ref() treats as a reference conflict, so note_causes() set
env->ref_conflict and sub[s].asks_args |= sub[s].releases_args.
try_more()->hand_over_more() then made the callee own the argument, and on
the next pass the caller held 8 at the call site, which fits.

With the patch, the same first-pass state gives pos = 9 > BPF_PAD_MAX_ENTS,
and visit_refs() returns BPF_CONFLICT_TOO_MUCH before the main loop.
conflict_of_ref() has no case for it:

	switch (plan->conflict) {
	case BPF_CONFLICT_NO_PLACE:
	...
	default:
		return false;

So note_causes() sets neither ref_conflict nor asks_args, try_more() returns
false because of !env->ref_conflict, and the load fails with "too much is
held".  The hand-over that would have brought the frame within the limit is
never tried.  The same applies to the takes_refs and handing back steps of
try_more(), which are also gated on ref_conflict.

The commit message says "If it is more than a landing pad releases, the
verifier cannot generate a pad for that state".  That holds for one pass,
but at a call site the count includes references that the hand-over passes
would move into the callee.

Could the early check skip BPF_SITE_CALL states where the excess is
references that bpf_pad_handed_ref() could hand over, or could
conflict_of_ref() return true for BPF_CONFLICT_TOO_MUCH when plan->no_place
is set?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/46579809730
--===============1862228995369778653==--
