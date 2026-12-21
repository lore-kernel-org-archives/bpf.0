Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797897260;
	b=RN3b7cT7RalfCVFnvD1C3IhfdvhUXXWzCFMXvy/vK+9QHivDBxXEwv81l7m4UUz/6e8M
	 ww2x6mBrkD4HNSOTcw7TCVipyq+J2vPtpu11iu758ZL5cFMDpHBqmUFEyo946sWRLk1mb
	 NxLdQoYiqvhXRMfvqnx4L9+3qO1N9O9BnkNB/NvDdr3ntiLes1bOvB47XU1BdeUioe9Yj
	 nPjKmHGjafQWPiR97zP1Fww3OgqRC0xz8OEKe8kSl3plxUCSaFGq/goEb0KdtMyGw+J/W
	 5jKczkRYVwM/SRJSdWeg3RBNHhv8KgLfVVD9M2uJHoflJRmAHq9DZky98oTlKsB98vQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797897260;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Vl9m3bdakVJNRDaQ1u6n4ul4DEu99GScLKTI2Bigp4Y=;
	b=NxngFX06IfJZKRB38tDC3DaKHjMzWCdEsEESbLltDY0us3U217+6XZZqc4p4X2qTHdz8
	 OqRRLnMIxMGRlMT4wDrlfn1pr+QCjftviX4kD5JI6CdZPvy7pTP1TjIyjfKJTs2IJHeOf
	 LtUMez6K7WcV3cbR4XrzxweQacvRoKS7cOmrZK4fV7+GjIE6Uyzktw3bNSlse9zG8yitB
	 vKeVGOVDn20xtlodb1350UkpyLcImwbfCLXhhkF9bNUY3/xIuOif65mgsayY3RQZRoubG
	 ipTgzrDw8xN8qoDL1Rm78/vB14WrJn74aS2BcXBUTe/3p1K1Icy+oQ0pnOYfigqi2QA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="ALOL/FA0";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AA4E606A31A;
	Mon, 21 Dec 2026 23:54:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ALOL/FA0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 253201F000DA;
	Mon, 21 Dec 2026 23:54:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797897260;
	bh=Vl9m3bdakVJNRDaQ1u6n4ul4DEu99GScLKTI2Bigp4Y=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=ALOL/FA0WJlfcTnKwvMfFfOUeD5AmJhYmTxo5ABmsh73j7LzV2i/2tafIK4QZSG22
	 dWSpFCKFRtlcHGlk0cEkhkpTj5IuHCRfSwZIMoMG9vC7pbCbe0pMfyQco4vz9kvLHP
	 SqL01KURK0OgPzw15FfILz1OPgqp5p6Ly9StCYObgzTSMu9Hib4+Mlz7vbFi1RB3cP
	 kqKsCVjBlVOknTkDbFCn4pe5kZdfg8RM8mKqIL9aGuFZGyeDFjIMdMd9SZNB3D/ufG
	 Wpb/N0/UjZfNlhaIwF0n+Y4zBvtYXzmtXHgH0k3Obc99qBJ6X9WwKwwVnKCA13F+98
	 AKIvHsAUlESWQ==
Subject: Re: [PATCH net-next 3/3] veth: enable dev_watchdog and recover
 stalled peer NAPI
From: netdev-bot+sashiko@kernel.org
To: hawk@kernel.org
Cc: netdev@vger.kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, horms@kernel.org,
 tianyi.gao@linux.dev, jhs@mojatatu.com, jiri@resnulli.us, willemb@google.com,
 ast@kernel.org, daniel@iogearbox.net, john.fastabend@gmail.com,
 sdf@fomichev.me, bpf@vger.kernel.org, kernel-team@cloudflare.com,
 simon.schippers@tu-dortmund.de, j.koeppeler@tu-berlin.de,
 toshiaki.makita1@gmail.com, mkroemeke@cloudflare.com, matt@readmodwrite.com,
 alex.austin@amd.com, andy.moreton@amd.com, linux-net-drivers@amd.com
Date: Mon, 21 Dec 2026 23:54:18 +0000
Message-ID: <179789725872.3133.201329563282013466@kernel.org>
In-Reply-To: <20261217225712.4006907-4-hawk@kernel.org>
References: <20261217225712.4006907-4-hawk@kernel.org>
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] veth: unratelimited netdev_err() in veth_tx_timeout() under
  frozen TXQs

--

> diff --git a/drivers/net/veth.c b/drivers/net/veth.c
> --- a/drivers/net/veth.c
> +++ b/drivers/net/veth.c
> @@ -1472,6 +1472,43 @@ static int veth_set_channels(struct net_device *dev,
>  	goto out;
>  }
>  
> +static void veth_tx_timeout(struct net_device *dev, unsigned int txqueue)
> +{
> +	struct netdev_queue *txq = netdev_get_tx_queue(dev, txqueue);
> +	struct veth_priv *priv = netdev_priv(dev);
> +	unsigned long napi_state = 0;
> +	struct net_device *rcv;
> +	bool masked = false;
> +	unsigned long xoff;
> +
> +	xoff = READ_ONCE(txq->state) & QUEUE_STATE_ANY_XOFF;
> +
> +	rcu_read_lock();
> +	rcv = rcu_dereference(priv->peer);
> +	if (rcv && txqueue < rcv->real_num_rx_queues) {
> +		struct veth_priv *rcv_priv = netdev_priv(rcv);
> +		struct veth_rq *rq = &rcv_priv->rq[txqueue];
> +
> +		if (rcu_access_pointer(rq->napi)) {
> +			masked = READ_ONCE(rq->rx_notify_masked);
> +			napi_state = READ_ONCE(rq->xdp_napi.state);
> +			/* Recover lost NAPI wakeup if rx_notify_masked stuck */
> +			if (!(napi_state & NAPIF_STATE_SCHED)) {
> +				WRITE_ONCE(rq->rx_notify_masked, false);
> +				__veth_xdp_flush(rq);
> +			}
> +		}
> +	}
> +	rcu_read_unlock();
> +
> +	netdev_err(dev,
> +		   "veth backpressure stalled(n:%ld) TXQ(%u) masked:%d state:%#lx xoff:%#lx\n",
> +		   atomic_long_read(&txq->trans_timeout), txqueue,
> +		   masked, napi_state, xoff);
> +
> +	netif_tx_wake_queue(txq);
> +}
> +
>  static int veth_open(struct net_device *dev)
>  {
>  	struct veth_priv *priv = netdev_priv(dev);

[Severity: Medium]
veth_tx_timeout() logs with a plain netdev_err() every time it runs.
It is called from dev_watchdog() in timer softirq context. At that
point dev->tx_global_lock is held and netif_freeze_queues() has frozen
every one of dev->num_tx_queues. dev_watchdog() has also just printed
its own unratelimited netdev_crit() line.

For veth, num_tx_queues is num_possible_cpus() capped at 4096, so on
large hosts the freeze and unfreeze loops are already not free. A slow
console stretches the window in which every TXQ on the device stays
frozen.

The difference from hardware drivers is that an unprivileged user can
create veth pairs inside a user namespace. The same user can attach a
queuing qdisc and switch the peer to threaded NAPI. A stalled peer
NAPI, or one that is just slow because of CPU contention or cgroup
throttling, then produces two unratelimited lines per device on every
watchdog period. With many veth pairs, or several stalled queues on one
device handled one per dev_watchdog() run, a container can flood the
host log this way.

veth_xmit() already uses net_crit_ratelimited() for its error case.
The per-queue trans_timeout counter in sysfs also records every
occurrence, so the log line is not the only diagnostic.

Could this message be ratelimited, for example through
net_ratelimited_function()? Another option is to dump the full state
once and rely on trans_timeout for the count. Is there a reason you
want every occurrence in the log?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261217225712.4006907-1-hawk%40kernel.org
