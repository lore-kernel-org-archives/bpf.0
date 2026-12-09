Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796843194;
	b=frWkJQt2zoglv767ORt5PM/6dqW7KcdSBNLiIaJ4ju2BQ5a4fG+D+AQqxTeVOmkmC/e0
	 SmGsWq9qZ1K6+LxptTOiTfSx60sBhDlMEz8fWdQhJScsWPHKF+5xal1XcjxSr2hEqt3dU
	 bpWF76sUal1mL+aoHacSx9HVPTKnwXV+8n5b7E1E90qRvdcdsdPFZvAgIt0Bnv7tCtj5g
	 d3NGJ/4iYY+Be9QUt57epL91xmgrOi1ZYoBTi2UZNZKrMT/A2R0Sz9SE9UCFrh20M5xIu
	 B5BlIxFNbsFdU02urluLK6T6ao1WQM0hWCS9LqlHJHZVrdgNITAmS+E4UsJgMxGylxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796843194;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=DaTHjiUcjQwU5GilfHolpHhsjIen6AHyTMzWVCqfW0s=;
	b=w0dL5HWwNv/UxSuoaGs2fLIWnUN+sUJVnN9VOTDziQVLZBknVvtLBlhQh8sGvCizZ4hb
	 TSYcRcMWPh+NLVE4Mp19va2p/LHaMmWTiy4BJgfTgErjGCD8iqnuyk3XByykHfb2vyZ+I
	 o9Gwc6s2i3M/fUvqMjJEbUdOaLcjKLjGd4+2m9+xXL9XuvEDz0+JqfnR0E7fKkYBsz57U
	 CpqB3Wssim1V2EZlLMOEYPa+lKgbFjerWm7NjnauEmgC46mNPozmFAnWfZTtL19gJg9dJ
	 nIws1bfP1M87VjhdRTFKZE9yj4tqQJ8DM9t37V2S7UDMNTaAp/FFAvD4IJj4JG9y99A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O3oir7Hy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 973E4606A31A
	for <bpf@vger.kernel.org>; Wed,  9 Dec 2026 19:06:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O3oir7Hy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EEE2F1F0092B;
	Wed,  9 Dec 2026 19:06:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796843194;
	bh=DaTHjiUcjQwU5GilfHolpHhsjIen6AHyTMzWVCqfW0s=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=O3oir7HyaC0h8d/la0DZEkwqNJI/MYSRvzz+PPdRQSROV/M7Zintsf/0OetP0D0gA
	 KM2zPBAVDXh9f478bZXxqijEf6iUMbsf3idgEme5WBZzmpwOBihktG9j090c6otJVw
	 1a4ro8Mh2FxyOPi5+6ABYm2AqjK19pKVKQlJCgkYCQXSBVnXgnXpIA3dyjH01jfz19
	 JYPju2DxA1v2R60Sml78JZE4aMDakyyciE/nkykkur+Dp+BzWt1BpaqAjCPAO8biQs
	 fysia9Uxlr89IPmPiUiEKAQn76pSF1LsO7w2vreYYDyvG1HIjvzoy5nZ0Wy39JWjMk
	 9nPhGiQnvkWYw==
Message-ID: <sashiko-outbox-259422@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v8 1/4] net: dql: add completion coalescing for
 software interfaces
Reply-To: sashiko-reviews@lists.linux.dev
To: "Simon Schippers" <simon.schippers@tu-dortmund.de>
Cc: bpf@vger.kernel.org
In-Reply-To: <20261208190531.72492-2-simon.schippers@tu-dortmund.de>
References: <20261208190531.72492-1-simon.schippers@tu-dortmund.de>
 <20261208190531.72492-2-simon.schippers@tu-dortmund.de>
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
Date: Wed, 09 Dec 2026 19:06:33 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] net: dql: race in __dql_completed_batched() clobbers
  coal_step_shift reset
- [Medium] net: dql: lost-update race on coal_step_shift in
  __dql_completed_batched()
--

commit 5ea6674d121a3b4798f77b898197b655930f9b91
Author: Simon Schippers <simon.schippers@tu-dortmund.de>

net: dql: add completion coalescing for software interfaces

This commit adds dql_completed_batched() to batch per-packet completions
for software interfaces before passing them to dql_completed(), and
rearranges struct dql to place the new coalescing fields in the completion
cache line.

> diff --git a/lib/dynamic_queue_limits.c b/lib/dynamic_queue_limits.c
> index acef6a35ba3dd..78107b4c7866b 100644
> --- a/lib/dynamic_queue_limits.c
> +++ b/lib/dynamic_queue_limits.c

[ ... ]

> @@ -187,6 +188,79 @@ void dql_completed(struct dql *dql, unsigned int cou=
nt)

[ ... ]

> +bool __dql_completed_batched(struct dql *dql, unsigned int pending)
> +{
> +	unsigned int usecs =3D READ_ONCE(dql->coal_usecs);
> +	unsigned long now_j;
> +	unsigned int now;
> +
> +	if (!usecs)
> +		goto flush;
> +
> +	/* Always flush more than ->limit, as the queue may be stopped */
> +	now =3D local_clock() >> DQL_COAL_NS_TO_USECS_SHIFT;
> +	if (now - dql->coal_last_flush < usecs && pending <=3D dql->limit)
> +		goto hold;
> +
> +	dql->coal_last_flush =3D now;
> +flush:
> +	dql->coal_pending =3D 0;
> +
> +	/* dql_completed() reads ->num_queued, which is not reached through the
> +	 * completed objects. Pairs with the write barrier with which the
> +	 * producer publishes an object after dql_queued().
> +	 */
> +	smp_rmb();
> +	dql_completed(dql, pending);
> +
> +	/* Check the window once per step of limit/16 to limit/8 objects,
> +	 * which is often enough relative to the limit. Without a window the
> +	 * step is 1, so that every object is flushed. With stall detection it
> +	 * is 1 as well, so that every object takes this slow path and keeps
> +	 * ->last_reap current. Each then reads the clock, so stall detection
> +	 * makes completions slower. Setting stall_thrs, or coal_usecs to 0,
> +	 * in sysfs also sets the shift to 0.
> +	 */
> +	if (usecs && !READ_ONCE(dql->stall_thrs))
> +		WRITE_ONCE(dql->coal_step_shift, fls(dql->limit >> 4));
> +	else
> +		WRITE_ONCE(dql->coal_step_shift, 0);

[Severity: Medium]
Can this overwrite a concurrent coal_step_shift reset from sysfs?

usecs is loaded once at entry before local_clock() and dql_completed(),
and even with a fresh read there is no ordering between checking
coal_usecs/stall_thrs and storing coal_step_shift:

CPU0 (completion)                 CPU1 (sysfs)
__dql_completed_batched()
  usecs =3D READ_ONCE(coal_usecs)
  ...
  dql_completed(dql, pending)
                                  bql_set_coal_usecs(0)
                                    WRITE_ONCE(coal_usecs, 0)
                                    WRITE_ONCE(coal_step_shift, 0)
  if (usecs && !stall_thrs)
    WRITE_ONCE(coal_step_shift,
               fls(limit >> 4))   <-- clobbers reset

With coal_step_shift left non-zero after disabling coalescing, the inline
fast path in dql_completed_batched() keeps holding completions in
coal_pending (leaving inflight inflated) until a step boundary is crossed.

Writing coal_step_shift first, issuing smp_mb(), and re-reading coal_usecs
and stall_thrs to clear coal_step_shift if needed (paired with smp_mb() in
the sysfs setters) would close the window.

> +	return true;
> +
> +hold:
> +	/* With stall detection, which sets the shift to 0, keep last_reap
> +	 * current for dql_check_stall(), once per jiffy. After a gap that
> +	 * counts as a stall, flush instead so that it is detected.
> +	 */
> +	now_j =3D jiffies;
> +	if (!READ_ONCE(dql->coal_step_shift) && dql->last_reap !=3D now_j) {
> +		unsigned short stall_thrs =3D READ_ONCE(dql->stall_thrs);
> +
> +		if (unlikely(stall_thrs) &&
> +		    time_after_eq(now_j, dql->last_reap + stall_thrs)) {
> +			dql->coal_last_flush =3D now;
> +			goto flush;
> +		}
> +		dql->last_reap =3D now_j;
> +	}

[Severity: Medium]
Does gating this block on !READ_ONCE(dql->coal_step_shift) break stall
tracking when bql_set_stall_thrs() loses the coal_step_shift race above?

If bql_set_stall_thrs() sets a non-zero stall_thrs and clears
coal_step_shift between the stall_thrs read and coal_step_shift store in
__dql_completed_batched(), coal_step_shift remains non-zero.

dql_completed_batched() then stays on the inline fast path for up to
(1 << coal_step_shift) - 1 completions, and even slow-path holds skip both
updating last_reap and flushing on a stall gap, allowing last_reap to go
stale and causing spurious stall reports in dql_check_stall().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208190531.7249=
2-1-simon.schippers@tu-dortmund.de?part=3D1
