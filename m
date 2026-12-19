Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797686412;
	b=jSJIaZNJ+g9JZ69plCBBFVUI4yab8zjumiNjhpZ1HpkBhDJiwAq6MaR4JDY++wwlzwri
	 0fzCnlFMg3o14axHdsVQmmvN88fvvJJqwLN4L8TBOqJ5M/XU3PaFv3SXXz/iqEI+yS1OK
	 0XLb5D8IiiLWAdQ1MtBzsjsaOw1oBrmYlbniAMiZd3+nVUBQzci8VLT/iqslGVa5P4XJ1
	 iHmNC01HKlSKOc4+aoQ8QlHCA7RoUN/FrVSer/2DRFcspMOQzEdX8vNki3HwAiDCbl4IL
	 0ukzWOJjsMPtAh5O3rdNJCJdvCPccVIXirWUYVyFUQzPAi7yxTBw9m/IBl/uww4UFvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797686412;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=9ODI8pGPGZeWCYr7Xu2ksLEIXKzcRF9xhhcb0Dh4b6U=;
	b=sCwOF4ZxBeJ3xwlvYluxJd+CYsQ4HXtTipld+jXiQ1AhAkXEdEk1PJukJvdlWZO0Ambh
	 fVX031xFlDIyBYMKI4c5Eq4H4ilXoaZfrlhvyVvwaRq/sWGPPeJsK3Po3oidB52QhNSDD
	 A8kAqwdGqCwuhbcl/y745a81O4QfuyY5Mf4vMw6lh/oS5KKnKH2TABmMDkM0WB/1IIz0T
	 dXk3W966CgFNQHsWofo2s/o7XThB+Itfe2f/ycXJVJlP+m79R4GggKNkuXxzCjD0iCLHk
	 HIcX7ldTxwFLHSWTGiUCT8A+TxfTjRhhNOVwaHFPVNy8Yj/s4aU2QFE7HkaXEEIK2AQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="QpbYxzI/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 779D0606A68C
	for <bpf@vger.kernel.org>; Sat, 19 Dec 2026 13:20:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QpbYxzI/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 40E621F000D9;
	Sat, 19 Dec 2026 13:20:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797686412;
	bh=9ODI8pGPGZeWCYr7Xu2ksLEIXKzcRF9xhhcb0Dh4b6U=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QpbYxzI/UkGhxQIZJkcUj4ni0aEMPiFBmwf1F8n1ugZE35u2Pj9yA8HqCKimvNAc1
	 nFulLsEw8Y6CaBhSaltKnk70uf0HVFURb8plpo0u6+sN35gPHqEELlLpy7ZrP6ZdzU
	 g/Pymo0V275fwHXl9Q6DGrBN6NsdFmGLMiYQiRYoZO/N0yDNyNMfawfRzHXDjMnZCe
	 9bmcNW1/wwiSluK0WghQS1c4wW+dtb2eEt4nEBNXTmDR2cjZRy5iLBjM3va98V7ZwB
	 DC3dz6a0XzukslFMQmQoNLA6GUOBkM8LiC9O29RfiGl3DgcWoq0a4pOtFjRMQ49X6M
	 DpbcwRyQUrAFg==
Message-ID: <sashiko-outbox-279477@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v2 5/5] veth: enable dev_watchdog and recover
 stalled peer NAPI
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jesper Dangaard Brouer" <hawk@kernel.org>
Cc: bpf@vger.kernel.org
In-Reply-To: <20261218131918.595978-6-hawk@kernel.org>
References: <20261218131918.595978-1-hawk@kernel.org>
 <20261218131918.595978-6-hawk@kernel.org>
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
Date: Sat, 19 Dec 2026 13:20:11 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] veth: unconditional dev_watchdog timer on default IFF_NO_QUEUE
  devices
- [Medium] veth: veth_tx_timeout() races with veth_poll() clearing
  rx_notify_masked
- [Medium] veth: unratelimited watchdog logging from userns-creatable
  veth devices
- [Low] veth: veth_tx_timeout() calls veth_napi_schedule() without
  preempt_disable
- [Low] veth: missing RCU dereference after rq->napi check in
  veth_tx_timeout()
--

commit 09249538b648b88f7aee15823f4b2d52da2e743a
Author: Jesper Dangaard Brouer <hawk@kernel.org>

veth: enable dev_watchdog and recover stalled peer NAPI

This commit adds ndo_tx_timeout to veth so dev_watchdog can detect
stalled TX queues, reschedule an idle peer NAPI, log diagnostic state,
and wake the TX queue.

> diff --git a/drivers/net/veth.c b/drivers/net/veth.c
> index 482100bce2374..d9706a191f523 100644
> --- a/drivers/net/veth.c
> +++ b/drivers/net/veth.c
> @@ -1415,6 +1415,41 @@ static int veth_set_channels(struct net_device *de=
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
Does rcu_access_pointer(rq->napi) provide the ordering needed before
reading rq->rx_notify_masked and rq->xdp_napi.state?

veth_napi_enable_range() enables rq->xdp_napi and publishes it with
rcu_assign_pointer(priv->rq[i].napi, &priv->rq[i].xdp_napi).
rcu_access_pointer() has no acquire barrier and discards the pointer,
leaving no address dependency into the loads that follow.

On weakly-ordered architectures, concurrent peer NAPI enablement can
therefore let those loads observe stale pre-napi_enable() state, logging
misleading diagnostics and skipping recovery.  Pairing the publisher with
rcu_dereference(rq->napi) for napi->state (and smp_load_acquire() or
smp_rmb() for rq->rx_notify_masked) avoids this.

> +			/* Recover lost NAPI wakeup if rx_notify_masked stuck */
> +			if (!(napi_state & NAPIF_STATE_SCHED))
> +				veth_napi_schedule(rq);

[Severity: Medium]
Can calling veth_napi_schedule() without checking rq->rx_notify_masked
race with veth_poll()?

Normal producers in __veth_xdp_flush() check !READ_ONCE(rq->rx_notify_maske=
d)
before scheduling NAPI, which keeps them out of the window between
napi_complete_done() and smp_store_mb(rq->rx_notify_masked, false) in
veth_poll().  Because veth_tx_timeout() ignores rx_notify_masked:

CPU0                              CPU1
veth_tx_timeout()                 veth_poll()
                                    napi_complete_done()
                                      /* clears NAPIF_STATE_SCHED */
  !(napi_state & NAPIF_STATE_SCHED)
  veth_napi_schedule(rq)
    napi_schedule_prep()
    rq->rx_notify_masked =3D true
    __napi_schedule()
                                    smp_store_mb(rq->rx_notify_masked,
                                                 false)
                                      <-- clobbers rx_notify_masked

If CPU1 then sees !__ptr_ring_empty(), its veth_napi_schedule() fails
napi_schedule_prep() and returns without restoring rx_notify_masked.
Every later __veth_xdp_flush() then misses the fast path, runs
napi_schedule_prep() setting NAPIF_STATE_MISSED, and forces repeated
NAPI reschedules until a poll finishes with no arriving packets.

[Severity: Low]
Should veth_napi_schedule() be called with preemption disabled here for
PREEMPT_RT?

veth_tx_timeout() runs in TIMER_SOFTIRQ under dev->tx_global_lock and
rcu_read_lock(), all of which remain preemptible on PREEMPT_RT.  Commit
ff60ff141a3c ("veth: disable preemption between the NAPI mark and its
wake-up") wrapped __veth_xdp_flush() with preempt_disable_nested() so a
producer cannot be preempted between napi_schedule_prep() and
__napi_schedule() and stall a peer's threaded NAPI kthread without
priority inheritance.

Wrapping this call with preempt_disable_nested() / preempt_enable_nested(),
or moving the guard into veth_napi_schedule(), would keep the same
guarantee here.

> +		}
> +	}
> +	rcu_read_unlock();
> +
> +	netdev_err(dev,
> +		   "veth backpressure stalled(n:%ld) TXQ(%u) masked:%d state:%#lx xoff=
:%#lx\n",
> +		   atomic_long_read(&txq->trans_timeout), txqueue,
> +		   masked, napi_state, xoff);
> +
> +	netif_tx_wake_queue(txq);
> +}

[Severity: Medium]
Can unratelimited watchdog logging from userns-creatable veth devices
flood the host kernel log?

Each timeout emits an unratelimited netdev_crit() in dev_watchdog() and
this unratelimited netdev_err() inside TIMER_SOFTIRQ while holding
dev->tx_global_lock and freezing all dev->num_tx_queues (up to 4096) in
netif_freeze_queues().

Unlike other drivers with ndo_tx_timeout, veth can be created by an
unprivileged user in a user namespace, who can attach a queuing qdisc,
enable GRO, and switch peer NAPI to threaded kthreads via sysfs
(threaded_store() checks only ns_capable(net->user_ns, CAP_NET_ADMIN)).
Delaying peer NAPI across many veth pairs can flood host dmesg and stall
CPUs in TIMER_SOFTIRQ on slow consoles; ratelimiting the message (and
waking txq before logging) would reduce the impact.

[ ... ]

> @@ -1753,6 +1788,7 @@ static const struct net_device_ops veth_netdev_ops =
=3D {
>  	.ndo_bpf		=3D veth_xdp,
>  	.ndo_xdp_xmit		=3D veth_ndo_xdp_xmit,
>  	.ndo_get_peer_dev	=3D veth_peer_dev,
> +	.ndo_tx_timeout		=3D veth_tx_timeout,
>  };

[Severity: High]
Should dev_watchdog run unconditionally on default IFF_NO_QUEUE veth
devices?

veth_setup() sets IFF_NO_QUEUE, so default veths attach noqueue_qdisc
and veth_xmit() never stops a TXQ.  However, transition_one_qdisc() sets
*need_watchdog_p =3D 1 even for noqueue_qdisc, and qdisc_tx_is_noop()
checks only against &noop_qdisc, so setting .ndo_tx_timeout arms a
persistent non-deferrable 5-second timer coalesced via round_jiffies()
on both ends of every carrier-up veth pair.

On container hosts with thousands of veths, this wakes idle CPUs every
5 seconds and causes synchronized TIMER_SOFTIRQ bursts contending on
dev->tx_global_lock and watchdog_lock.  An unprivileged user namespace
can also pass IFLA_NUM_TX_QUEUES=3D4096 so veth_init_queues() leaves
real_num_tx_queues at 4096, amplifying the per-device scan in
dev_watchdog().

Since qdisc_graft() already calls dev_activate() when a real queuing
qdisc is attached, skipping watchdog activation when all TX queues have
noqueue qdiscs (enqueue =3D=3D NULL) would avoid this overhead.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218131918.5959=
78-1-hawk@kernel.org?part=3D5
