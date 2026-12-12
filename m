Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797111131;
	b=3kma7xPhicoQ+6yb1eE552QQAY44DMU/I1Ue3SAyW9gmPWQ57sbWjBAXnRFPzrM4hUvY
	 ZgTKqPonsUh79agp0ir7vVGGZaXw98hieZHYzeZOcwiZ2FHJzjxEDMrfU3Wkzytij7dom
	 WB5Lflj84jtQv19DP9N9DvPPoJIJL36bDFN/TdbGUVPOHPqB0khtRB7Dyx7L5jsCz/Pto
	 Sf5vFmM4CRLcm2ApwEkkrCcBxehekwhYD4s4f7kYHxKi2Ee0X442So/obbnXBUk//8NsE
	 4+X1HTDrOXm5qExYetzZmb0MFTqPAl2zpIkLD7Nz/t6SI4QxZ3JlU6Ixwa9lwelwYFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797111131;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=51A+/95mkCqUjffaZsOMNRR0IFDXvP1MGT2G+JoZK7A=;
	b=cfxDg4MNCL2UGdA5Qriz0B1H42rZr7R1iw7rsxXsdlt9+q1gicIf73GDjgw9b3hGSdKF
	 N3Xaw74VvBaYwaWWy84vZOzU/qKcDqArGqiof0dd8DohmYDvT2JBv7k7B7ixspkdp4Ctt
	 MBhDchm9W9oSQujFzsVAaAENYLd454Ag9rpZTHYIGq9lbzsS91BK52hk245KfrD//TKxK
	 ExIRgpNlBYH6WVAWpRN3+9bnm5BXP3DxcmNRe5AOZa5bPJ5mnlfIhGce2uWuKLnJ7/2oU
	 o7eD/v48RZjYXQ6qmAgjRr7cCPMij78E+PBLmDyq0KmY1tzVhWi2MoEvmR7bTSgpQ+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NQ7YAjJF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45144606A31A;
	Sat, 12 Dec 2026 21:32:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NQ7YAjJF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B258F1F00936;
	Sat, 12 Dec 2026 21:32:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797111130;
	bh=51A+/95mkCqUjffaZsOMNRR0IFDXvP1MGT2G+JoZK7A=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=NQ7YAjJFpa6c+NKvQhiLkdl5Nj9DyTtPUEGp3InrYpPpCwLqLDxJZ1r0UUgTeb49J
	 nOqx71Nf3KxP8GM+UiSlgFaM1YUvQKOteGUoGfeqyNF5AMhDfGTB/ioJTD0BmGFLe2
	 f55oBPwLUHcXhS6CMgQvp0gKDyR7Fanne7GOBcyL52uAWRpQa/TjGnyIFiSMVHXf31
	 qT/5Q9Rhd9cggLKyk/hwgb9YtzLpe75lN0ZZY7zs8mTAVCP8lpPfVPep8OjzvqwSo/
	 yyNcEQaUNKUHrORdjy4xirpUhy87scfSr89GjEEYh8PXWa1McsdEf/Lg/aAuQ/XoG3
	 LKpeoI0olnvQQ==
Subject: Re: [PATCH net-next v8 1/4] net: dql: add completion coalescing for
 software interfaces
From: netdev-bot+sashiko@kernel.org
To: simon.schippers@tu-dortmund.de
Cc: netdev@vger.kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, corbet@lwn.net, skhan@linuxfoundation.org,
 rdunlap@infradead.org, akpm@linux-foundation.org, ast@kernel.org,
 daniel@iogearbox.net, hawk@kernel.org, john.fastabend@gmail.com,
 sdf@fomichev.me, j.koeppeler@tu-berlin.de, linux-kernel@vger.kernel.org,
 linux-doc@vger.kernel.org, bpf@vger.kernel.org
Date: Sat, 12 Dec 2026 21:32:09 +0000
Message-ID: <179711112920.3136.7253013997088099027@kernel.org>
In-Reply-To: <20261208190531.72492-2-simon.schippers@tu-dortmund.de>
References: <20261208190531.72492-2-simon.schippers@tu-dortmund.de>
X-sashiko-severity: Low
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

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] The flush path of __dql_completed_batched()
  (lib/dynamic_queue_limits.c) can leave coal_step_shift non-zero after…

--

net: dql: add completion coalescing for software interfaces

This adds dql_completed_batched() for software interfaces such as veth
and tun, which complete packets one at a time. Completions build up in
coal_pending and are passed to dql_completed() once the per-queue
coal_usecs window has elapsed or more than limit objects are pending.
When stall detection is enabled, the step shift is forced to 0 so that
last_reap stays current.

> diff --git a/lib/dynamic_queue_limits.c b/lib/dynamic_queue_limits.c
> index acef6a35ba3dd..78107b4c7866b 100644
> --- a/lib/dynamic_queue_limits.c
> +++ b/lib/dynamic_queue_limits.c

[ ... ]

> @@ -187,6 +188,79 @@ void dql_completed(struct dql *dql, unsigned int count)

[ ... ]

> +bool __dql_completed_batched(struct dql *dql, unsigned int pending)
> +{

[ ... ]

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

[Severity: Low]
Can this read-then-write of coal_step_shift overwrite the reset done by
the sysfs stall_thrs writer?

The comment says that setting stall_thrs in sysfs also sets the shift to
0. That reset comes later in the series, in "net: bql: provide support
for dql coalescing for software interfaces", in bql_set_stall_thrs().
That change makes the comment accurate:

    dql->stall_thrs = value;
    ...
    if (value)
        WRITE_ONCE(dql->coal_step_shift, 0);

The race itself is still there at the end of the series. Nothing orders
that store against the flush here, so this interleaving looks possible:

CPU0 (veth NAPI, flush in __dql_completed_batched())
    READ_ONCE(dql->stall_thrs) returns 0

CPU1 (sysfs, bql_set_stall_thrs())
    dql->last_reap = jiffies;
    dql->stall_thrs = X;
    WRITE_ONCE(dql->coal_step_shift, 0);

CPU0
    WRITE_ONCE(dql->coal_step_shift, fls(dql->limit >> 4));

Until the next flush, this leaves stall_thrs non-zero while the shift is
also non-zero.

In that state, completions inside a step stay on the inline fast path
of dql_completed_batched() and never touch last_reap. When a step is
crossed inside the window, the hold path also skips both the last_reap
refresh and the stall-gap flush, because of this check:

    now_j = jiffies;
    if (!READ_ONCE(dql->coal_step_shift) && dql->last_reap != now_j) {

Take a slow trickle after a burst, with the limit still large. The next
flush could then come several stall_thrs periods later. Would
dql_check_stall() then compare against the stale last_reap from the
sysfs write? It would then increment stall_cnt, update stall_max and
fire trace_dql_stall_detected, even though completions kept arriving
the whole time.

The commit message gives this false stall as the reason for using a
step of 1 under stall detection. Since the next flush sets the shift
back to 0, the effect seems limited to one spurious stall report.

> +
> +	return true;
> +

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261208190531.72492-1-simon.schippers%40tu-dortmund.de
