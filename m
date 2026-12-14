Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797244331;
	b=sWWbaIykHMKvvnpNJW36j4PRxB+ksarYlvf/RsjPHcQx/t+6FHKmDziYwLUq0gnGO7LD
	 xYvD+ICS2nmq7Pn/pKpML7fraVs2lewipXuF7+dYE4BygnV4pzOVllW1TnHlDWXog73zp
	 OH3JC/A8Gy3JjzP7E3nn/B1ibJGjVbI5RQc0xmjv/Ib9fKReV0UjU0Y1wXKc7mnMF+WaE
	 JbWge8X5zRUc7mtPxZqa2WIpFUC/rrkNVnjfMxGAOjFG8Pq3SxAlH65vVFOoEsUrc6VpY
	 5lWdqPPbF3LpVp0vjYlQTK8iAGE7vyunEwZ3hM/28uyO4HVYPl6AWwNtrVDVkz3ZW3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797244331;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=xzK9KlqmoaxLfw8kZBDHYLxG/JjjvbXnyc6vzpS4J+I=;
	b=ZjPWQ/WkBZT8OZ8jEf9uZJ1QhatWx6EVyfl+PEdgcoS5VH/zL3QiBdTG1tUnqtnsCj6l
	 8F0vn1YsQhnkKoYS3/cbeV/zMshjuJnVNdC45NhOp4/R70dIUz7GVYNxamgCueF8mfymL
	 PgibnyksurCh35ny076UK2aBDCxu6MGz2HjFobz238d8P282RkbMXOsp5jhFhyl13BgcP
	 rPSSNBe1FceCrD3KsP6ZJtU56iDEUzfuYsMzzJNrO9A6/sWppC4qGWIXyRgF65bxkg+pJ
	 NeNNir7Sjvdym41NeiGXXJTkPyKUjCEuOOpAmzqE6syD6vNREG/doWf6kIfNIS/MNGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="cpX/Ckp8";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CED5606A33A
	for <bpf@vger.kernel.org>; Mon, 14 Dec 2026 10:32:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cpX/Ckp8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 10F0E1F01565;
	Mon, 14 Dec 2026 10:32:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797244331;
	bh=xzK9KlqmoaxLfw8kZBDHYLxG/JjjvbXnyc6vzpS4J+I=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cpX/Ckp8XBM/xiY4R78NMEtBB41tb5j1ZiY4RB4kpRfye3ooKAsf8AJMmZpAY0V8Z
	 KjqWQ6CkC5dDh/d9wpMqJfJq6mogHcr4HkuY9mb4W+qUcZwIwrDexKymGrejnFoyl1
	 hWYyNc9M5seKAuMMQVGvCUAPqCVGooSiFabLLbzIX+ctFQ9VZxzoJcPJa9QW+6VCEA
	 V0bATS4rqDUqpuE/70yuhbEDIU9wK4YFxAZJgWJtt8kMmV4q8ScjypTRbJsTbXdMuh
	 3B2KmmtfemhzdWTp7TjnAC0ZexEVA0XLGoonj1wJx7/dYlH43rOvZbURQ+c01UDirW
	 aBjRd1yZuEceQ==
Message-ID: <sashiko-outbox-268308@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v9 1/4] net: dql: add completion coalescing for
 software interfaces
Reply-To: sashiko-reviews@lists.linux.dev
To: "Simon Schippers" <simon.schippers@tu-dortmund.de>
Cc: bpf@vger.kernel.org
In-Reply-To: <20261213103051.48342-2-simon.schippers@tu-dortmund.de>
References: <20261213103051.48342-1-simon.schippers@tu-dortmund.de>
 <20261213103051.48342-2-simon.schippers@tu-dortmund.de>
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
Date: Mon, 14 Dec 2026 10:32:10 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] net: dql: race on last_reap between __dql_completed_batched()
  and stall_thrs
- [Low] net: dql: redundant smp_mb() and stall_thrs re-read on
  steady-state flushes
- [Low] net: dql: unconditional volatile jiffies load on
  __dql_completed_batched() hold
--

commit a7c19c94e79c87cedb0d240aa3ccd0b1a7e588ce
Author: Simon Schippers <simon.schippers@tu-dortmund.de>

net: dql: add completion coalescing for software interfaces

This commit adds dql_completed_batched() and __dql_completed_batched() to
batch single-object completions before calling dql_completed(), along with
the supporting coalescing fields in struct dql.

> diff --git a/lib/dynamic_queue_limits.c b/lib/dynamic_queue_limits.c
> index acef6a35ba3dd..028761e7adef4 100644
> --- a/lib/dynamic_queue_limits.c
> +++ b/lib/dynamic_queue_limits.c
> @@ -187,6 +188,90 @@ void dql_completed(struct dql *dql, unsigned int cou=
nt)

[ ... ]

> +bool __dql_completed_batched(struct dql *dql, unsigned int pending)
> +{

[ ... ]

> +	if (!usecs || READ_ONCE(dql->stall_thrs)) {
> +		WRITE_ONCE(dql->coal_step_shift, 0);
> +		return true;
> +	}
> +
> +	WRITE_ONCE(dql->coal_step_shift, fls(dql->limit >> 4));
> +
> +	/* sysfs may have changed a setting and reset the shift since the
> +	 * settings were read, so read them again. Pairs with the smp_mb() in
> +	 * the sysfs setters: either their reset comes after the store above,
> +	 * or the new setting is seen here.
> +	 */
> +	smp_mb();
> +	if (!READ_ONCE(dql->coal_usecs) || READ_ONCE(dql->stall_thrs))
> +		WRITE_ONCE(dql->coal_step_shift, 0);

[Severity: Low]
Can steady-state flushes skip the coal_step_shift write, smp_mb(), and
stall_thrs re-read when fls(dql->limit >> 4) is unchanged or zero?

Every flush currently issues a full barrier right before completion wrappers
such as netdev_tx_completed_queue() issue their own smp_mb(), and re-reads
dql->stall_thrs from the enqueue cacheline that dql_queued() dirties.
Skipping the store and barrier when the new shift matches the current one or
is zero avoids both without racing against sysfs resets to zero.

[ ... ]

> +hold:
> +	/* With stall detection, which sets the shift to 0, keep last_reap
> +	 * current for dql_check_stall(), once per jiffy. After a gap that
> +	 * counts as a stall, flush instead so that it is detected.
> +	 */
> +	now_j =3D jiffies;
> +	if (!READ_ONCE(dql->coal_step_shift) && dql->last_reap !=3D now_j) {

[Severity: Low]
Can loading jiffies wait until !READ_ONCE(dql->coal_step_shift) is true?

Because jiffies is volatile, the compiler cannot sink the load into the
branch, so every step-crossing hold with coalescing enabled and stall
detection disabled touches the global jiffies cacheline only to discard the
value.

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
Is there a data race on dql->last_reap between this hold path and
bql_set_stall_thrs() when stall detection is enabled?

When coal_step_shift is zero (for example when dql->limit < 16 or after
dql_reset()), this path samples jiffies before reading stall_thrs and writes
dql->last_reap unconditionally even while stall_thrs is zero.  Concurrent
enabling via sysfs writes dql->last_reap without completion locking:

CPU0 (bql_set_stall_thrs)          CPU1 (__dql_completed_batched)
                                   now_j =3D jiffies;  /* T */
/* jiffies advances to T + 1 */
dql->last_reap =3D jiffies; /* T+1 */
smp_wmb();
dql->stall_thrs =3D 4;
/* packet queued at T + 1 */
                                   if (!coal_step_shift &&
                                       last_reap !=3D now_j)
                                     stall_thrs =3D READ_ONCE(...); /* 4 */
                                     /* time_after_eq(T, T+5) is false */
                                     dql->last_reap =3D T; <-- rewinds

At T + 4 (only 3 jiffies after the packet was queued), the next completion
flushes to dql_check_stall(), finds the packet from T + 1 in dql->history,
and falsely reports a stall.

In addition, dql->last_reap is read before READ_ONCE(dql->stall_thrs) with
no smp_rmb() or READ_ONCE() before time_after_eq() to pair with the
smp_wmb() in bql_set_stall_thrs(), so a newly enabled stall_thrs can see a
stale last_reap and trigger a spurious flush.

Checking READ_ONCE(dql->stall_thrs) first, pairing it with smp_rmb() before
reading dql->last_reap and jiffies, and only writing dql->last_reap when
stall_thrs is non-zero and time_after(now_j, last_reap) would avoid both
races.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213103051.4834=
2-1-simon.schippers@tu-dortmund.de?part=3D1
