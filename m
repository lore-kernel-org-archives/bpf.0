Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797634670;
	b=vvc2Qwg6xT6gG1fYD1xuFLPBpRyH/ys8NZuS2Na22UiY9IK9ToPFjpuFO8n8Mf1Tv+qd
	 RoAkeEx/tY2IaHAoGLrNQsQL+HWyvAY9bltpzlvbuVIEINQoBXbQsU8pcgGUjGqXt8Nwg
	 Z/1xHbQrfJEHYikNbaBHCOoqhYgelCNmEwGBVLZxcfDX/4F+85JfhwAFpMWLng9C4pD82
	 vtSc5JYjuA0h6nX1nHwAdymWDVJmZd/STc3dITF3FgvDbLc8z//J3PpPYsSQI8mR0LaoT
	 QR2XGT5vLF+xKnvUrPvI4CQjWCXCoSmXcmEym4Mczp924aWDDqsTSo98FBz7VkAMzyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797634670;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ohE/P/Lk40Xh7ZLF+4SbB+kR5dmbjtJV+hFj1/1BIv8=;
	b=vwLYxbv6h3DNvzTGCX3eCo5ev9tTEJfyJjJ7yFdE8dZnOpRTagivTd9fURnqVuGjGz1s
	 cT81BTM9w++7gz0zHSqGYcin09P3oIy+qmPPR/ZH7qNr9QxdjmU0/RP61O5cQzbaay5wq
	 PYmckJ6fRl8RsCytVlYHIi9davF2RUIAPIvpsNSkjLp6zAkgDctmSQ35n+8bKPZOuyRsV
	 b5DuLsZtkMMBjDoKFD71GM+Kcyt0ghXZHer9nknUmhYpIkR0IuJUw0Ukgg1dg00JyeBlt
	 96aHmANvPwdZudJpzzNUIvxMB1+cQfpLpjjwtkdzeNQ/nwnc86r/QF7clpZ1dskncxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gBE+Upia;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4105B606A68E
	for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 22:57:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gBE+Upia
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0BC141F000DA;
	Fri, 18 Dec 2026 22:57:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797634670;
	bh=ohE/P/Lk40Xh7ZLF+4SbB+kR5dmbjtJV+hFj1/1BIv8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gBE+UpiasRliuWkaYYk3vUf9ltr+dvZ2HhFKVgF5rVTdu1tlQIqHfXrk2F1T1nAO9
	 CgUc9RuUskonLQEhR0S5ETZqRXm/LPAqGRA/9RTMQbppr1rvfGkb7U24jIInhCA9oh
	 YlJ3EVbmxz0h0nG5P4MvHTAV6akkY1zOiK4VGDdc7kwOP/S/Kigob1/AfsvQoubazy
	 zxpkfV108+suaVZch1brXmynQAIgtflj4GfJXeWyoBuRGB3Xgu+ya8x3zptodaK/Ly
	 cqVjDb98lEM3zDGUGnXV6X3GowNTHuV7pH709JCOiX8yx3YJOqDKpWyo/8rVaQHDR8
	 9vNdGaDDpIegA==
Message-ID: <sashiko-outbox-278749@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next 3/3] veth: enable dev_watchdog and recover
 stalled peer NAPI
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jesper Dangaard Brouer" <hawk@kernel.org>
Cc: bpf@vger.kernel.org
In-Reply-To: <20261217225712.4006907-4-hawk@kernel.org>
References: <20261217225712.4006907-1-hawk@kernel.org>
 <20261217225712.4006907-4-hawk@kernel.org>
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
Date: Fri, 18 Dec 2026 22:57:49 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] veth: unconditional dev_watchdog timer on IFF_NO_QUEUE devices
- [Medium] veth: TOCTOU race in veth_tx_timeout() clobbers
  rx_notify_masked
- [Medium] veth: unratelimited netdev_err() in veth_tx_timeout() under
  frozen TXQs
- [Low] veth: missing RCU dereference after rq->napi check in
  veth_tx_timeout()
--

commit 72220b4b2617a9db065261af0653e1399c04689e
Author: Jesper Dangaard Brouer <hawk@kernel.org>

veth: enable dev_watchdog and recover stalled peer NAPI

This commit adds ndo_tx_timeout to veth so dev_watchdog detects stalled
TX queues, logs peer NAPI and queue state, clears a stuck
rx_notify_masked flag to reschedule peer NAPI, and wakes the TX queue.

> diff --git a/drivers/net/veth.c b/drivers/net/veth.c
> index 601019ea1e824..3b56cb692d4ad 100644
> --- a/drivers/net/veth.c
> +++ b/drivers/net/veth.c
> @@ -1407,6 +1407,43 @@ static int veth_set_channels(struct net_device *de=
v,
>  	goto out;
>  }
> =20
> +static void veth_tx_timeout(struct net_device *dev, unsigned int txqueue)
> +{
[ ... ]
> +	rcu_read_lock();
> +	rcv =3D rcu_dereference(priv->peer);
> +	if (rcv && txqueue < rcv->real_num_rx_queues) {
> +		struct veth_priv *rcv_priv =3D netdev_priv(rcv);
> +		struct veth_rq *rq =3D &rcv_priv->rq[txqueue];
> +
> +		if (rcu_access_pointer(rq->napi)) {
> +			masked =3D READ_ONCE(rq->rx_notify_masked);
> +			napi_state =3D READ_ONCE(rq->xdp_napi.state);

[Severity: Low]
Can rcu_access_pointer(rq->napi) allow the loads of rq->rx_notify_masked
and rq->xdp_napi.state to reorder ahead of it on weakly-ordered CPUs?

veth_napi_enable_range() publishes the enabled NAPI with
rcu_assign_pointer(), but rcu_access_pointer() provides no acquire or
address dependency.  During a concurrent peer NAPI re-enable, this can
read stale pre-napi_enable() state and misreport or mis-handle recovery.

Using rcu_dereference(rq->napi) to read napi->state (or adding smp_rmb())
would pair with rcu_assign_pointer().

> +			/* Recover lost NAPI wakeup if rx_notify_masked stuck */
> +			if (!(napi_state & NAPIF_STATE_SCHED)) {
> +				WRITE_ONCE(rq->rx_notify_masked, false);
> +				__veth_xdp_flush(rq);
> +			}
> +		}
> +	}
> +	rcu_read_unlock();

[Severity: Medium]
Does clearing rq->rx_notify_masked after a non-atomic check of
NAPIF_STATE_SCHED race with concurrent NAPI scheduling?

Although dev_watchdog() freezes the local TX queues, peer rq->xdp_napi can
still be scheduled concurrently by veth_ndo_xdp_xmit() or completed by
veth_poll():

CPU0                              CPU1
veth_tx_timeout()
  napi_state =3D READ_ONCE(...)
  !(napi_state & NAPIF_STATE_SCHED)
                                  __veth_xdp_flush()
                                    napi_schedule_prep(&rq->xdp_napi)
                                    rx_notify_masked =3D true
                                    __napi_schedule(&rq->xdp_napi)
  rx_notify_masked =3D false        <-- clobbers mask while scheduled
  __veth_xdp_flush(rq)

The same mismatch happens if veth_tx_timeout() runs between
napi_complete_done() and smp_store_mb(rq->rx_notify_masked, false) in
veth_poll(), letting veth_poll() clear the mask for the newly scheduled
NAPI.

With rx_notify_masked left false while NAPIF_STATE_SCHED is set, every
producer in __veth_xdp_flush() executes napi_schedule_prep() and sets
NAPIF_STATE_MISSED, forcing napi_complete_done() to fail and continuously
reschedule NAPI.

Claiming ownership atomically via napi_schedule_prep(&rq->xdp_napi) under
preempt_disable_nested() instead of speculatively clearing
rx_notify_masked would avoid the first race.

> +
> +	netdev_err(dev,
> +		   "veth backpressure stalled(n:%ld) TXQ(%u) masked:%d state:%#lx xoff=
:%#lx\n",
> +		   atomic_long_read(&txq->trans_timeout), txqueue,
> +		   masked, napi_state, xoff);

[Severity: Medium]
Should this netdev_err() be ratelimited, given that veth_tx_timeout() runs
in timer softirq with all TX queues frozen?

dev_watchdog() already emits an unratelimited netdev_crit() and holds
dev->tx_global_lock across netif_freeze_queues()/netif_unfreeze_queues(),
which iterate all allocated dev->num_tx_queues (up to 4096 per veth).

An unprivileged user in a user/network namespace can create veth pairs
with a queuing qdisc, enable GRO, and switch peer NAPI to threaded mode
via sysfs.  Staggered timeouts across pairs or queues can then flood host
dmesg and cause multi-millisecond timer softirq stalls.

[ ... ]

> @@ -1745,6 +1782,7 @@ static const struct net_device_ops veth_netdev_ops =
=3D {
>  	.ndo_bpf		=3D veth_xdp,
>  	.ndo_xdp_xmit		=3D veth_ndo_xdp_xmit,
>  	.ndo_get_peer_dev	=3D veth_peer_dev,
> +	.ndo_tx_timeout		=3D veth_tx_timeout,
>  };

[Severity: High]
Won't wiring ndo_tx_timeout arm a persistent 5-second dev_watchdog timer
on every active veth, even when IFF_NO_QUEUE prevents TX queues from ever
stopping?

Default veth devices use noqueue_qdisc, where veth_xmit() skips
netif_tx_stop_queue(), yet transition_one_qdisc() still arms a
non-deferrable round_jiffies timer.  On container hosts with thousands of
veths this adds O(N) synchronized timer softirq bursts and idle wakeups.

An unprivileged user in a user/network namespace can also pass
IFLA_NUM_TX_QUEUES=3D4096 so veth_init_queues() leaves real_num_tx_queues at
4096 on idle noqueue_qdisc veths, forcing dev_watchdog() to scan millions
of netdev_queue cachelines every 5 seconds.

Since qdisc_graft() already calls dev_activate() when a queuing qdisc is
attached, gating *need_watchdog_p in transition_one_qdisc() on
new_qdisc->enqueue !=3D NULL would avoid arming the watchdog for
noqueue_qdisc devices.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217225712.4006=
907-1-hawk@kernel.org?part=3D3
