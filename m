Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797872112;
	b=WRtdmxn81ibKa3F0o58a+ZMJuz3UYeQk8D+oFxpp0jmK0jg1KV5/5PDUTGqEDk+YAdrB
	 qviVSdwUsvMF3Gpm3riT+tWt4QtZfZkIicTHfEbMGzY0DYsY1ikvSMl21ZNwdsBn4kRFU
	 tOuO1fW4GRLTw2Avn0CY1lFr73tNcEDodo6wt+IecqaKFIrQ4ISl8xxvbjC5n7b2aIlr6
	 HYPk1HWwW1TI0qBbQeGbE8QX2Kj/04IIN2Qi9S8pdqTZlm/2BsFAfClR5IyVBhZewCP5s
	 l019BCo1ULWOJuvDRC4tAyHhcXQejhpyIqPsuT0ajk8TuscSGXpPB0Gl/KVHEAmAlag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797872112;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=BKJMk+lgKBeZNclVRZ8Hew1RXsPYql8hj5zJsHyKkPE=;
	b=4p8yHn1NyiwIur0NV0JCq6guMPtYuelXVwz4eUNWGHhzAwVDTo26T8FCVBGsNwo0Kic4
	 /Thg31SxuB1n4p7jtnqfV0tMTPbZRhUBzt8KGwvh8/O97F/9uI2bDOD5T8REpThsALiXT
	 cM1ovCDzjLlNdfFY56AKFNinAYiGfnYQ9fXYu8h85yIQSHT9AVH7SqAH42/6csYzrheAO
	 rWElznl4VXeulhMl3t8L63yNNOW2nvkPUNbsQCIgrwcrOA/qHgDJBtENvkZpXEeVZDHIq
	 T7flASm//OpP+5amtnerJ3uP7yrB2WkwE/AI992vCtxYbp0g2gxJOC9uVLiuh44Nb0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="V54mbt/c";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEF00606A31A;
	Mon, 21 Dec 2026 16:55:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V54mbt/c
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D3E8D1F000D9;
	Mon, 21 Dec 2026 16:55:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797872112;
	bh=BKJMk+lgKBeZNclVRZ8Hew1RXsPYql8hj5zJsHyKkPE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=V54mbt/cH5FZjYNylh2WPhvsPwT/tzGLff+Dnueuk/bL84pvOUet7j19dKClqXbV+
	 M68N8EBdqyEEplbrmD6fRiwaiGEL5oIMGHmA/1VPySQ6YWRb1+T3UGIIYWtkMiAQKJ
	 zLasbox311+DNPjsx/3xUokp7cgzLy1zp7CVtMiQNYU19uxWuEmpRSb5715wKJs7N/
	 sCU2uDd9adz++sRB0KnsFs92p5GWy1KnmFyztnmVhnWDCJCpR582VcIwaVRYoYmwz9
	 0U3E7aQmfjELybZ6VReFFlK/zFOKStHH6lPawp5K40DQAIFdP0Md9nK3KuLW4MvIOh
	 UGera3nVLKopg==
From: Jesper Dangaard Brouer <hawk@kernel.org>
To: sashiko-reviews@lists.linux.dev
Cc: Jesper Dangaard Brouer <hawk@kernel.org>,
	bpf@vger.kernel.org,
	netdev@vger.kernel.org,
	Jakub Kicinski <kuba@kernel.org>
Subject: Re: [PATCH net-next v2 5/5] veth: enable dev_watchdog and recover stalled peer NAPI
Date: Mon, 21 Dec 2026 17:55:08 +0100
Message-ID: <20261221165508.384884-1-hawk@kernel.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <sashiko-outbox-279477@kernel.org>
References: <sashiko-outbox-279477@kernel.org>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Sashiko review: https://lore.kernel.org/all/sashiko-outbox-279477@kernel.org/

Thanks. v3 will follow when net-next opens again.

On Sat, 19 Dec 2026 13:20:11 +0000, sashiko-bot@kernel.org wrote:
> [Severity: High]
> Should dev_watchdog run unconditionally on default IFF_NO_QUEUE veth
> devices?
>
> veth_setup() sets IFF_NO_QUEUE, so default veths attach noqueue_qdisc
> and veth_xmit() never stops a TXQ.  However, transition_one_qdisc() sets
> *need_watchdog_p = 1 even for noqueue_qdisc, and qdisc_tx_is_noop()
> checks only against &noop_qdisc, so setting .ndo_tx_timeout arms a
> persistent non-deferrable 5-second timer coalesced via round_jiffies()
> on both ends of every carrier-up veth pair.
[...]

Agreed. In v3 I will add a core patch, so dev_activate() only arms the
watchdog when a TX queue has a qdisc with an enqueue function. A
default veth will then run no timer.

> [Severity: Medium]
> Can calling veth_napi_schedule() without checking rq->rx_notify_masked
> race with veth_poll()?
[...]
> If CPU1 then sees !__ptr_ring_empty(), its veth_napi_schedule() fails
> napi_schedule_prep() and returns without restoring rx_notify_masked.
> Every later __veth_xdp_flush() then misses the fast path, runs
> napi_schedule_prep() setting NAPIF_STATE_MISSED, and forces repeated
> NAPI reschedules until a poll finishes with no arriving packets.

The race can happen, but it cannot stall the TXQ. It does not depend
on the NAPIF_STATE_SCHED check that I will drop in v3. In this window
SCHED is already clear. With the flag false, every producer calls
napi_schedule_prep(), and MISSED keeps NAPI polling. The cost is extra
atomics and polls until a poll ends with an empty ring. Then the flag
works as before. The handler only runs after a 5 second stall, so this
is rare. I will keep it as is.

> [Severity: Medium]
> Can unratelimited watchdog logging from userns-creatable veth devices
> flood the host kernel log?
[...]
> Delaying peer NAPI across many veth pairs can flood host dmesg and stall
> CPUs in TIMER_SOFTIRQ on slow consoles; ratelimiting the message (and
> waking txq before logging) would reduce the impact.

The timer fires at most once per 5 seconds per device, and each run
logs one stalled queue. The core NETDEV WATCHDOG line has the same rate,
and it is not rate limited either. If this needs a limit, it belongs in
dev_watchdog() for all drivers. In v3 I will wake the TXQ before
logging.

> [Severity: Low]
> Should veth_napi_schedule() be called with preemption disabled here for
> PREEMPT_RT?

Yes. In v3 I will wrap the call in preempt_disable_nested(), like
__veth_xdp_flush() does since commit ff60ff141a3c ("veth: disable
preemption between the NAPI mark and its wake-up").

> [Severity: Low]
> Does rcu_access_pointer(rq->napi) provide the ordering needed before
> reading rq->rx_notify_masked and rq->xdp_napi.state?

In v2 the handler used the state to decide whether to schedule NAPI,
so a stale value could skip the recovery. In v3 the handler will
always call veth_napi_schedule(), and the values will only go to the
log line. I will still read the state through rcu_dereference(rq->napi),
so the read is ordered after the pointer load.

--Jesper
