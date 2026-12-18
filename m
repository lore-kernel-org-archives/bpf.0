Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797618158;
	b=AyN0NFl3u3KMyflOhvWz83YGv0d5J+eXtmjog4C2qlY/9WF9YahyCqfbBdY+6URjELOd
	 Plln4bEkAygvT+OLfiuCCaIohbWoX99UNjWxsj5QpwixZ+l64k0bthSMmebT8WuTchEnt
	 2AbszW4o+X5dodhjVW67prYpED1mFXTAC2s0Y1gWF70IEYA0cdQ2XGHSy3RwPNLS5GmcP
	 MQJ1CtBOELvT4/4LjgYwe4S4B7rDX4cSkfP8ueEEII8rs/r4VRTFPFoDNtpKO/XsUIAlx
	 xAyqU4duN01lK7A/qJ72UpZiowYp/cH+v5dM0zgU82a3k3CIFCCzUmS1dvAb41rncYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797618158;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=C6iTdEAp6XHRkVK9LjO3qPVC/mRQCS4it+Sk7Rpf4l4=;
	b=LiPwA6RAhJDoqUoOO+7ww5CKuA3VMbVAk/eRjOKev53yWHBCdSfG44vle+FX6Eg+fQoJ
	 7kCaip7M6QxgK71W8yRYxTI4mKLolux0AM0jAw4XnsgoeBXu2Z+q09Q1TnJKNGRJ9+Fk0
	 Tbfx+U19/gWM5PMfrmbBNn803N7gsi+VUqmxtOfMbM3Ago3++JtNRDct2dJVXrk4jhY8e
	 UCweZA2xP0cePLJ+irC2KpWrdz09FxiQ5sslwzTSUUI4izHaSlNOTZogIu26fnjfTrytu
	 wlqQfmTx1+gSMJH97T8YrIaQ9Wvk7LBTbMjCqC2On5ah0/7xPaL7JvPG0QsaelLC6ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LiJkxgAC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAEEA606A33B;
	Fri, 18 Dec 2026 18:22:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LiJkxgAC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1CC0F1F000DA;
	Fri, 18 Dec 2026 18:22:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797618158;
	bh=C6iTdEAp6XHRkVK9LjO3qPVC/mRQCS4it+Sk7Rpf4l4=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=LiJkxgACovK0NhMo6kNyMFzOxaqMw9sc6UDR8JMKR23bYgbJJcW2vorikULGCTRK2
	 4XZ+SkrkdrgqYxwBAWX/Lz9km71xBC07iEaNw5P7nbUuLOaOJ139e71pAvpSXJ2ypr
	 /6m9mYEFxaAZZIF4ylyfEymoF/dRzmp4sGBwOm2WEkCfDrJEeLFb4E6LJeVYatmqtI
	 YAihYiCS3iCz7KWFIwgoGUaO8kbLMAPmxavxbUjGW0uDdgQKDkcMyX5JPQK4b5TjxN
	 ZVLQt+CLWFt4uyKLyWmnXBo2HGZ/ZuMQxHxTz95A3FGRfOzeYWAE4E4jNUDwtEV6GI
	 AA6yHXZAScZVQ==
Subject: Re: [PATCH net-next v10 4/4] veth: implement Byte Queue Limits (BQL)
 for latency reduction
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
Date: Fri, 18 Dec 2026 18:22:36 +0000
Message-ID: <179761815663.3147.15445759560157447104@kernel.org>
In-Reply-To: <20261214164113.34508-5-simon.schippers@tu-dortmund.de>
References: <20261214164113.34508-5-simon.schippers@tu-dortmund.de>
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

Critical: 0 · High: 0 · Medium: 2 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The commit message says held-back drained charges "stay in
  inflight until a later poll applies them", but nothing guarantees a…
- [Medium] veth: byte_queue_limits sysfs and BQL APIs overloaded with
  packet counts

--

veth: implement Byte Queue Limits (BQL) for latency reduction

This adds BQL to veth. It charges one unit per packet in veth_xdp_rx()
under the ptr_ring producer_lock, and completes the charges from
veth_xdp_rcv() through the coalescing netdev_tx_completed_queue_batched()
path. At teardown, veth_napi_del_range() drains the ring and reports the
charges of the drained skbs before it wakes the peer txq.

> diff --git a/drivers/net/veth.c b/drivers/net/veth.c
> index 601019ea1e824..ecbfe6ca8f59d 100644
> --- a/drivers/net/veth.c
> +++ b/drivers/net/veth.c

[ ... ]

> @@ -1153,13 +1207,24 @@ static void veth_napi_del_range(struct net_device *dev, int start, int end)
>  
>  	for (i = start; i < end; i++) {
>  		struct veth_rq *rq = &priv->rq[i];
> +		struct netdev_queue *txq;
> +		unsigned int n_bql;
>  
>  		rq->rx_notify_masked = false;
> +
> +		/* Drain leftover frames, counting the BQL-charged skbs */
> +		n_bql = veth_ptr_ring_drain(&rq->xdp_ring);
>  		ptr_ring_cleanup(&rq->xdp_ring, veth_ptr_free);
>  
> +		if (!peer || i >= peer->num_tx_queues)
> +			continue;
> +
> +		txq = netdev_get_tx_queue(peer, i);
> +		if (n_bql)
> +			netdev_tx_completed_queue_batched(txq, n_bql, n_bql);

[Severity: Medium]
Does putting packet counts under byte_queue_limits risk making a
mixed-unit ABI permanent?

As far as I can tell, veth would be the only in-tree BQL user that
passes packet counts instead of bytes to netdev_tx_sent_queue() and
netdev_tx_completed_queue_batched(). Both take an argument named
bytes. The completions in veth_xdp_rcv() and veth_napi_del_range()
use the same per-packet unit.

With dev->bql = true in veth_setup(), netdev_uses_bql() exposes the
normal byte_queue_limits directory on every veth txq. Nothing in
dql_attrs tells userspace which unit is in use. This has two effects:

  - Generic tooling that scans
    /sys/class/net/*/queues/tx-*/byte_queue_limits/ will report
    inflight and limit as bytes.

  - A tool that writes typical byte-scale bounds, such as
    limit_min=1500 or a limit_max of a few KB, would set a packet
    limit far above the 256 entries of VETH_RING_SIZE on veth. That
    silently turns off the latency regulation this patch is meant to
    add.

The ABI note is only added under the limit entry in
sysfs-class-net-queues. The separate inflight, limit_max and
limit_min entries still say bytes and do not refer to that note.

Inside the kernel, try_bulk_dequeue_skb() computes
qdisc_avail_bulklimit(txq) - skb->len and then keeps subtracting
nskb->len. So it mixes packet units from dql_avail() with skb lengths
in bytes. The commit message says this never dequeues more than the
limit allows, and that holds because skb->len is at least ETH_HLEN.
But it also suppresses bulk dequeue unless dql_avail(), counted in
packets, exceeds the length in bytes of the first skb. That is rarely
the case.

Once merged, packet counts under byte_queue_limits become ABI for
veth. Has this been agreed with the netdev maintainers? Could veth
account skb->len instead and let the limit adapt? If packet units are
really needed, could the unit be exposed somewhere userspace can read
it, with the inflight, limit_max and limit_min entries updated too?

[Severity: Medium]
Is a later poll actually guaranteed to apply these held-back charges? The
commit message says:

  Coalescing may hold them back, but only while at most limit are pending,
  so BQL cannot have stopped the txq. They then stay in inflight until a
  later poll applies them.

In dql_completed_batched(), the fast path only adds the count to
coal_pending and does not call dql_completed():

include/linux/dynamic_queue_limits.h:dql_completed_batched() {
    ...
	if (likely((old >> shift) == (pending >> shift) &&
		   pending <= dql->limit)) {
		dql->coal_pending = pending;
		return false;
	}
    ...
}

__dql_completed_batched() can also hold the count back if the coalescing
window has not elapsed yet. In both cases num_completed does not move.

The only other completion site is veth_xdp_rcv(), and that runs only from
NAPI poll. After veth_napi_del_range(), NAPI can stay off for good:

  veth_set_features() turns GRO off without XDP -> veth_napi_del()
  XDP is detached with GRO off -> veth_disable_xdp() -> veth_napi_del()
  rx channels shrink -> veth_disable_range_safe(dev, new_rx_count,
                        old_rx_count)
  the device simply stays down

After an rx channel shrink, veth_xmit() on the peer finds rq == NULL for
that queue, so use_napi and do_bql stay false and nothing completes on
that txq again.

In these cases, would byte_queue_limits/inflight (num_queued -
num_completed) keep showing up to limit phantom in-flight packets
indefinitely?

The same seems to apply to coal_pending that regular polls held back
before teardown. It also applies when BQL use stops because the qdisc is
replaced with noqueue.

If NAPI comes back later, the stale pending count would still reduce
dql_avail() until the first flush.

As the commit message says, there is no stall, since pending <= limit
means these charges did not set STACK_XOFF. But should the commit message
be adjusted, or should the teardown path flush coal_pending without going
through the coalescing window?

> +
>  		/* veth_poll() can no longer wake a txq stopped on a full ring */
> -		if (peer && i < peer->num_tx_queues)
> -			netif_wake_subqueue(peer, i);
> +		netif_wake_subqueue(peer, i);
>  	}

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261214164113.34508-1-simon.schippers%40tu-dortmund.de
