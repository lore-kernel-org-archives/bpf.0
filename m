Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797506762;
	b=UGFLkMfIe+0ciR/0IgxBpwF3fZQvKBfJT24rJ65CiM8Buqn880TfDahnAz0kmuO3k4c+
	 uha+2KN758JGgYlBJ9bPkMKdh6R57Sfbe1kqzuHIFnVaRVVtENYESIX7pfTzgzogklPMH
	 t84lY3MNpWCPVKnsy6fOj3EREMT7REh2K4GutwzLtbVzSM+yJcF18MdRT+6jdtzNCatE2
	 /g0Ji7n06AyXhkSUMA21QFvQ7ihjRzja2ZK+PyPw76KGbkguITLY0C6KuYZuUDom7svc7
	 +k0oXUBxASEyjgu2WzbaR64RfmC2IpbnbYrsqWNW37CnlT78OLW+KE8Y/K2zMBvdAgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797506762;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=VRSm3RBS8H40m5hO9FtvO+Wm6LAJVXjNT7Q/IItJtxE=;
	b=Pi+i4nBXv+EhbEwdlW7Ibyof0UOxTSK8mwds/+cRKdRenDrNxUKCFEOCzU7rkgZLlK+D
	 uZNC9HW26qGR63llqT37b01Ku4g5x+feIVh6gw1/z4Cq/wi7i8+9JVP2N9V/8rMJNGudE
	 Ot+B9OI8JhEhJP15zhIbRK1lYCyYxAU9mNgYhtWPDrZyc4Q9FBjhS3c12IuqF+Rv75Tlv
	 KcnWDoF5pbq87gK51NNBzRtwChZIF+zKfk+TPT4joKIUwC5hI6ytZveUFLxUTSy7PVuPR
	 2gzd8t9Ce8oY2+I49BZ9O34DU28z01KhNycyYzE8EQM17Bqo5A1LnM559oQJV3JNM/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AG+xo7ua;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9608E606A329;
	Thu, 17 Dec 2026 11:26:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AG+xo7ua
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 996DF1F00936;
	Thu, 17 Dec 2026 11:26:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797506762;
	bh=VRSm3RBS8H40m5hO9FtvO+Wm6LAJVXjNT7Q/IItJtxE=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=AG+xo7uajCvVuj0Kezqeyj4mIJFu5i3det9vrNBcuYDg0NKvJMthabuvpvw3doSQv
	 Ag/torXhFQ8Xly8hUghpEbtbat2UkhSlIo4yj+AGttEZpuvZjMgIkCWxVs/KgNVWrZ
	 HsT/kskSgDL/a6C4ploNv+jI74m0rew6mBuKB+Db9kmNJ+Zn1ItuPAsvFZRKKOAd+Y
	 i+nlKJ5eH5XOj9T5eUm6TKfc6SJtQ/0O2ydsMYocE0BkvcuR/DYy3LLjt8+4r5tYe9
	 0cgy9rX6HSXa1vh68V9hAmDajrj3ELVntveVq/qnNxNBgbvhF8LaJ7+BssCI65adRT
	 Y2FgHvBMNjAPA==
Subject: Re: [PATCH net-next v9 3/4] net: bql: provide support for dql
 coalescing for software interfaces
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
Date: Thu, 17 Dec 2026 11:26:00 +0000
Message-ID: <179750676013.3147.2859470604409895664@kernel.org>
In-Reply-To: <20261213103051.48342-4-simon.schippers@tu-dortmund.de>
References: <20261213103051.48342-4-simon.schippers@tu-dortmund.de>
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

- [Low] The new ABI entry for byte_queue_limits/coal_usecs
  (Documentation/ABI/testing/sysfs-class-net-queues) says the queue…
- [Low] The ABI entry for byte_queue_limits/coal_usecs leaves out two
  things the implementation does.

--

net: bql: provide support for dql coalescing for software interfaces

This commit exposes DQL completion coalescing to BQL. It adds
netdev_tx_completed_queue_batched() for software interfaces that complete
one packet at a time, plus netif_set_bql_coalesce_usecs() so a driver can
opt in before registration. A per-queue byte_queue_limits/coal_usecs
attribute is created for such devices, and byte_queue_limits/limit becomes
read-only on them.

> diff --git a/Documentation/ABI/testing/sysfs-class-net-queues b/Documentation/ABI/testing/sysfs-class-net-queues
> index 84aa25e0d14d1..de0732fd9102f 100644
> --- a/Documentation/ABI/testing/sysfs-class-net-queues
> +++ b/Documentation/ABI/testing/sysfs-class-net-queues

[ ... ]

> @@ -97,6 +99,24 @@ Description:
>  		queued on this network device transmit queue. Default value is
>  		0.
>  
> +What:		/sys/class/net/<iface>/queues/tx-<queue>/byte_queue_limits/coal_usecs
> +Date:		December 2026
> +KernelVersion:	7.5
> +Contact:	netdev@vger.kernel.org
> +Description:
> +		Completion coalescing window for this transmit queue, in
> +		microseconds. While it is non-zero, completions reported to BQL
> +		are accumulated and the queue limit is only recalculated once
> +		the window has elapsed or the accumulated count exceeds limit.

[Severity: Low]
Is this description accurate? The window is only evaluated when a
completion arrives. Nothing re-checks it if completions stop, because there
is no timer.

The inline fast path in dql_completed_batched() holds a completion without
reading the clock:

	if (likely((old >> shift) == (pending >> shift) &&
		   pending <= dql->limit)) {
		dql->coal_pending = pending;
		return false;
	}

Only __dql_completed_batched() reads the clock. It runs only when a
completion crosses a step boundary (limit/16 to limit/8) or pending exceeds
limit. Even then it holds the batch if the window has not elapsed:

	now = local_clock() >> DQL_COAL_NS_TO_USECS_SHIFT;
	if (now - dql->coal_last_flush < usecs && pending <= dql->limit)
		goto hold;

Suppose traffic stops while less than one step is pending. Those
completions then seem to stay in coal_pending for as long as the link is
idle. Inflight stays non-zero, and the limit is not recalculated until new
traffic crosses the next step.

A stopped queue is still woken through the pending > limit flush, so this
does not hang. The stall_thrs case, where the shift is forced to 0, is
already mentioned below.

The header comment on dql_completed_batched(), added in "net: dql: add
completion coalescing for software interfaces", makes the same claim that
objects are passed on "once ->coal_usecs has elapsed".

Could the ABI text, and that comment, say that the window is only checked
on later completions?

> +		This is meant for software interfaces without a hardware
> +		completion interrupt, whose completion routine therefore runs
> +		once per packet. Writing 0 disables coalescing and restores a
> +		limit recalculation on every completion. Only present if the
> +		driver supports completion coalescing, which also sets the
> +		default window. Held-back completions still count in inflight.
> +		While stall_thrs is set, every completion checks the window,
> +		which reads the clock and makes completions slower.
> +

[Severity: Low]
This entry leaves out two things the implementation does.

First, it gives no valid range. bql_set_coal_usecs() rejects values above
DQL_COAL_MAX_USECS (65535) with -EINVAL:

	if (value > DQL_COAL_MAX_USECS)
		return -EINVAL;

The kernel-doc for netif_set_bql_coalesce_usecs() documents this bound for
drivers, but the user-facing ABI text does not.

Second, the hold path in __dql_completed_batched() has a third flush
trigger, beyond the two listed here (window elapsed, count exceeds limit):

	if (unlikely(stall_thrs) &&
	    time_after_eq(now_j, dql->last_reap + stall_thrs)) {
		dql->coal_last_flush = now;
		goto flush;
	}

Could the entry mention the maximum value, and the stall_thrs gap flush?

>  What:		/sys/class/net/<iface>/queues/tx-<queue>/byte_queue_limits/stall_thrs
>  Date:		Jan 2024
>  KernelVersion:	6.9

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261213103051.48342-1-simon.schippers%40tu-dortmund.de
