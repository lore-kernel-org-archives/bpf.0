Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797618154;
	b=uetFcsRAFFzdFDjtkyvSFmhScujNtYEyHOr+iFsIPKR7FlHEl4mJjdDnzkAHxLtyjsny
	 Hn3irT3u6W2T3WoSk25NUNhYUZ3yq/mBZeZsL30a/qzQLSuqDobwl0AJ7d019lvpH1oHI
	 0MSX0/MBgLdBMZm1NdULxHpIVQPcDO6Zjxm1itPZ5QXyRdPS9r6QP63n+RiD+0yxUPt+I
	 92s/lvQebfhHGRZuypBZMKXwQLy4ki4HxLi8J2c9ruecjiZ2c2acjUh6tnXWeAyE039HG
	 R2TPmvgMkX8bTKHJE9neWL6oxoPJEbOqcWDKiz7TaG905Bb1o5TzUotRs+RR4qY39YQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797618154;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=m5D4EZz2fAg5zrjKQ/p8lXuyTddMcJgashmjNhS1VZk=;
	b=gZ3058yrRacdrTx5kM31eMmtFjl1fCqMNmL3AMVDTuHqlINYX7QL0rtzlMFdIZrVSvGL
	 8Ypg6H0G9fYpf5G5d89KTAkSXejacHw+FWzrlT0JbNxgQOSDLy+a6FKtY55akY7m3LjUZ
	 daTwRApMF3nLqXjyP8MtUuj1tQU+SPzUK/r4UeH8FHtbsH0OfjJRcN9WnsZgpA/j4DHeY
	 8v4BsXK/dF5FoA6KDc2lvgpFxUB8qT33z1ytqWO5LQY6CZfxbCIs+ZwtnomeUyuQLWWcG
	 hLkDo2WbhIe50p+15G1UjkSjYqma3sO2uuTq7V06KiHeeuno+Hx18seMsjZdnvjoeAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N19Pk9am;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF770606A32D;
	Fri, 18 Dec 2026 18:22:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N19Pk9am
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 166631F000DB;
	Fri, 18 Dec 2026 18:22:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797618154;
	bh=m5D4EZz2fAg5zrjKQ/p8lXuyTddMcJgashmjNhS1VZk=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=N19Pk9amuCFb9C8do/6ZuTQ1BkCpuEzwTt93kL1WKVM1CEaNkmxSGCfwg4mb2pJNe
	 jVbG1c83vNvEO5zjnrFfySUDPpD+pi72+kbktC8lnhCHDPAiSA8T9DxSqpkwKLhPbJ
	 /Mb9KLG1x0GRZuk8dly2GsYwNliCGt1WQnMGYfQeeZovPDy1HG2GdaaFg3Pq7lUfen
	 Z7ab0/coVEImBKYO5QgqdBRKK9gF/hril506oeFn/8IDjGnaigJCtTqwmVHt3lAFOR
	 Tn3n5b3D8xhZG8lR7nsD4ftEedKMuZQ6fzo0YxrtTO5bIk3FjYPi0pocyxEDwDbodp
	 CSQgr44+HMG9A==
Subject: Re: [PATCH net-next v10 1/4] net: dql: add completion coalescing for
 software interfaces
From: netdev-bot+sashiko@kernel.org
To: simon.schippers@tu-dortmund.de
Cc: netdev@vger.kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, corbet@lwn.net, skhan@linuxfoundation.org,
 rdunlap@infradead.org, akpm@linux-foundation.org, ast@kernel.org,
 daniel@iogearbox.net, hawk@kernel.org, john.fastabend@gmail.com,
 sdf@fomichev.me, j.koeppeler@tu-berlin.de,
 wang.zhan@official-ui-1649037318.cn-north-1.elb.amazonaws.com.cn,
 david.laight.linux@gmail.com, linux-kernel@vger.kernel.org,
 linux-doc@vger.kernel.org, bpf@vger.kernel.org, carges@cloudflare.com,
 mfreemon@cloudflare.com, toke@toke.dk, leitao@debian.org,
 kernel-team@cloudflare.com
Date: Fri, 18 Dec 2026 18:22:32 +0000
Message-ID: <179761815264.3147.4673715442335717704@kernel.org>
In-Reply-To: <20261214164113.34508-2-simon.schippers@tu-dortmund.de>
References: <20261214164113.34508-2-simon.schippers@tu-dortmund.de>
X-sashiko-severity: Medium
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] net: dql: __dql_completed_batched() hold path bounces
  stall_thrs cacheline
- [Low] net: dql: __dql_completed_batched() last_reap store races with
  sysfs

--

> diff --git a/lib/dynamic_queue_limits.c b/lib/dynamic_queue_limits.c
> --- a/lib/dynamic_queue_limits.c
> +++ b/lib/dynamic_queue_limits.c
> @@ -187,6 +188,110 @@ void dql_completed(struct dql *dql, unsigned int count)
>  }
>  EXPORT_SYMBOL(dql_completed);
>  
> +/* local_clock() is in ns.  Shifting by 10 (dividing by 1024) instead of
> + * dividing by NSEC_PER_USEC (1000) is close enough for a coalescing window and
> + * avoids a division, at the cost of a window ~2.4% longer than configured.
> + */
> +#define DQL_COAL_NS_TO_USECS_SHIFT	10
> +
> +/* Slow path of dql_completed_batched(), for a batch of @pending objects that
> + * crossed a step of limit/16 to limit/8 objects or holds more than ->limit
> + * objects
> + */
> +bool __dql_completed_batched(struct dql *dql, unsigned int pending)
> +{
> +	unsigned int usecs = READ_ONCE(dql->coal_usecs);
> +	unsigned long now_j, last_reap;
> +	unsigned short stall_thrs;
> +	unsigned int now, shift;
> +
> +	if (!usecs)
> +		goto flush;
> +
> +	/* Always flush more than ->limit, as the queue may be stopped */
> +	now = local_clock() >> DQL_COAL_NS_TO_USECS_SHIFT;
> +	if (now - dql->coal_last_flush < usecs && pending <= dql->limit)
> +		goto hold;
> +
> +	dql->coal_last_flush = now;
> +flush:
> +	dql->coal_pending = 0;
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
> +	if (!usecs || READ_ONCE(dql->stall_thrs))
> +		shift = 0;
> +	else
> +		shift = fls(dql->limit >> 4);
> +
> +	/* An unchanged shift needs no store, and only storing a non-zero one
> +	 * can undo a reset from sysfs.
> +	 */
> +	if (shift == READ_ONCE(dql->coal_step_shift))
> +		return true;
> +	WRITE_ONCE(dql->coal_step_shift, shift);
> +	if (!shift)
> +		return true;
> +
> +	/* sysfs may have changed a setting and reset the shift since the
> +	 * settings were read, so read them again. Pairs with the smp_mb() in
> +	 * the sysfs setters: either their reset comes after the store above,
> +	 * or the new setting is seen here.
> +	 */
> +	smp_mb();
> +	if (!READ_ONCE(dql->coal_usecs) || READ_ONCE(dql->stall_thrs))
> +		WRITE_ONCE(dql->coal_step_shift, 0);
> +
> +	return true;
> +
> +hold:
> +	/* With stall detection, which sets the shift to 0, keep last_reap
> +	 * current for dql_check_stall(), once per jiffy. After a gap that
> +	 * counts as a stall, flush instead so that it is detected. Without
> +	 * stall detection, leave last_reap to bql_set_stall_thrs(), which
> +	 * sets it when it enables stall detection.
> +	 */
> +	if (!READ_ONCE(dql->coal_step_shift)) {
> +		now_j = jiffies;
> +		stall_thrs = READ_ONCE(dql->last_reap) != now_j ?
> +			     READ_ONCE(dql->stall_thrs) : 0;
> +		if (unlikely(stall_thrs)) {
> +			/* Read last_reap again after stall_thrs. Pairs with the
> +			 * smp_wmb() in bql_set_stall_thrs().
> +			 */
> +			smp_rmb();
> +			last_reap = READ_ONCE(dql->last_reap);
> +			if (time_after_eq(now_j, last_reap + stall_thrs)) {
> +				dql->coal_last_flush = now;
> +				goto flush;
> +			}
> +			/* Enabling stall detection after jiffies was read
> +			 * sets a later last_reap
> +			 */
> +			if (time_after(now_j, last_reap))
> +				dql->last_reap = now_j;
> +		}
> +	}
> +
> +	dql->coal_pending = pending;
> +
> +	return false;
> +}
> +EXPORT_SYMBOL(__dql_completed_batched);
> +
>  void dql_reset(struct dql *dql)
>  {
>  	/* Reset all dynamic values */

[Severity: Low]
The store to dql->last_reap here is a plain unlocked write, while
bql_set_stall_thrs() writes the same field from sysfs without any
lock. The reads above use READ_ONCE(), so should this be WRITE_ONCE()
too? KCSAN will report it otherwise.

There is also a check-then-write window between the second
READ_ONCE(dql->last_reap) and this store. Suppose stall_thrs is already
set, and this CPU reads now_j = T0 and is delayed before the store.
Meanwhile sysfs clears stall_thrs and sets it again at T1 > T0, so
bql_set_stall_thrs() writes last_reap = T1. This store then moves it
back to T0. With stale bits left in dql->history, the next
dql_check_stall() can then count a spurious stall in stall_cnt and
stall_max.

This needs root, or the owning userns, toggling stall_thrs inside that
window, and dql_check_stall() already has a similar plain store on the
flush path, so it is minor. But the commit message says held-back
completions only move last_reap forward, which this does not quite
guarantee. Is that acceptable, or should this path and the setter be
ordered against each other?

[Severity: Medium]
When coal_usecs is set and stall_thrs is 0, does this hold path really
stay off the enqueue cache line as the commit message says?

With stall detection off, nothing updates dql->last_reap: this branch
only writes it when stall_thrs is non-zero, and dql_check_stall()
returns early on !stall_thrs. So once a jiffy has passed,
READ_ONCE(dql->last_reap) != now_j is always true and every held-back
completion goes on to READ_ONCE(dql->stall_thrs), which sits in the
first cache line next to num_queued and is dirtied by dql_queued() on
the producer CPU.

The branch is taken whenever coal_step_shift is 0. Besides stall
detection, that is also the case whenever dql->limit < 16, since
fls(dql->limit >> 4) is then 0. It also happens for up to one window
after coal_usecs is enabled or stall_thrs is cleared, before the next
flush recomputes the shift. For veth, which charges one unit per
packet, a limit below 16 is common at low to moderate rates. In that
case every completion takes the slow path and bounces that line between
the producer and consumer CPUs.

Nothing breaks, but it works against the cache line split this patch
argues for. Would it make sense to keep the stall detection state in
the completion cache line, or otherwise tell a zero shift caused by
stall_thrs apart from one caused by a small limit? Then the hold path
would not have to look at stall_thrs in the common case.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261214164113.34508-1-simon.schippers%40tu-dortmund.de
