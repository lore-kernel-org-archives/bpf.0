Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797111136;
	b=UcZhOpq/wnf4mD3+lXNOnPiAskoyFPR5gYPrT4AJDbti5oURX/c6f0SywzWxvo+Sp9i1
	 mZQooXFDHPIHtCqIHZahZjr0eW4hxqLzsFtIFkXATcfMF0C90BYR6Ya0r7osfIMrY5G3S
	 h6/4Y0SPId6iaKI3Zcn82N9NJOxKfTZl/oHp320BW1rfmbKmIPjV1Wt80f5iUDsQ1l4+c
	 9JUL/5q0a6ayMAzsqMrUj1Su73VxjKuaEaTleKGV0w5MDSn9GGLdBy+uuqvNYD6GJrft8
	 /fuvncQXG5DBgfFHqShs5lM4bJSrQHISehXNhEN+1Edl2nfC9sZuGiIW8FC2E1pC9Zg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797111136;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Rd4NDh8wjbJ3zplFEYI7ystxYcBJENTxoAvi1WphQDA=;
	b=yjVbzSRHv+NffduDepfwTbUjsfQAId9yLzq+hnxRpQ6lOYIKqnSDy8JIo5mSXN10ixxe
	 aK587/Z37MEPwG8rqXAun2WqJTapP7bkobjzFTbYC5oMHWM5CETnnH9OlWBUocddHlISw
	 BLDVMlx5Lm3b3wsEMzgMs4yWHZHi91ghcgs5SafpiWkusRHZEPJdIuWOFbpQMXxepctR4
	 hbr+ocOabDdFniSCvlkMw4sOHeTJDbatnsbKAkNPzgq58nDeeoW3NpGo3BF+abeTI7tjS
	 IdZuZaugCR94PP4qEiItdd1rFP1Rwy+GrIDALtqxYbya5LteTuAtqq4uxVvruEcNitQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i3UWHHrb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DC44606A68D;
	Sat, 12 Dec 2026 21:32:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i3UWHHrb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 173CD1F00936;
	Sat, 12 Dec 2026 21:32:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797111136;
	bh=Rd4NDh8wjbJ3zplFEYI7ystxYcBJENTxoAvi1WphQDA=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=i3UWHHrbBdJhzwAjlR0JVSDCVMB2S5mkmJ+u35RPkdeZ5AakVzytG27DcufzY9gQ7
	 p5GinxBf8ZRl/t/INDusiRzwAhqAHnLVYoSjy/fvz9+UojLati/QMoYUWm0Abaed33
	 7wl/vGRAQTI9/Yekz9Si0P3djCV5w83G25kO9pqO9yg5wo+vsM7KFTWKCY6Ofi0mIj
	 OAaavpcICvzEhJUrksugmuHkcBoc8lbeDw4iePalXTzySOPTZqr3rCu3xmilwHfDnh
	 cywc4lfqpW8nmJ/Kk1nUuwqasvkLZWSUt4u1HJLBIemtTxbnbzGaYzczk2pFi9CYm9
	 i9X/IjKNnBIcQ==
Subject: Re: [PATCH net-next v8 4/4] veth: implement Byte Queue Limits (BQL)
 for latency reduction
From: netdev-bot+sashiko@kernel.org
To: simon.schippers@tu-dortmund.de
Cc: netdev@vger.kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, corbet@lwn.net, skhan@linuxfoundation.org,
 rdunlap@infradead.org, akpm@linux-foundation.org, ast@kernel.org,
 daniel@iogearbox.net, hawk@kernel.org, john.fastabend@gmail.com,
 sdf@fomichev.me, j.koeppeler@tu-berlin.de, linux-kernel@vger.kernel.org,
 linux-doc@vger.kernel.org, bpf@vger.kernel.org
Date: Sat, 12 Dec 2026 21:32:14 +0000
Message-ID: <179711113464.3136.18392065760909847114@kernel.org>
In-Reply-To: <20261208190531.72492-5-simon.schippers@tu-dortmund.de>
References: <20261208190531.72492-5-simon.schippers@tu-dortmund.de>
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

- [Low] The BQL sysfs ABI describes byte_queue_limits/limit, limit_min,
  limit_max and inflight as byte counts.

--

veth: implement Byte Queue Limits (BQL) for latency reduction

This commit adds BQL to veth so that the qdisc gets backpressure before
the 256-entry ptr_ring fills up. Each skb is charged one unit (a packet,
not bytes) under the ring producer_lock in veth_xdp_rx(). It is completed
through netdev_tx_completed_queue_batched() in veth_xdp_rcv() with a
100 us coalescing window, and drained charges are reported back at
teardown in veth_napi_del_range().

> diff --git a/drivers/net/veth.c b/drivers/net/veth.c
> index 911da9893e82d..393ab37c864d8 100644
> --- a/drivers/net/veth.c
> +++ b/drivers/net/veth.c

[ ... ]

> @@ -315,15 +347,28 @@ static void __veth_xdp_flush(struct veth_rq *rq)
>  	}
>  }
>
> -static int veth_xdp_rx(struct veth_rq *rq, struct sk_buff *skb)
> +static int veth_xdp_rx(struct veth_rq *rq, struct sk_buff *skb, bool do_bql,
> +		       struct netdev_queue *txq)
>  {
>  	struct ptr_ring *ring = &rq->xdp_ring;
>  	int ret = NET_RX_SUCCESS; /* same as NETDEV_TX_OK */
>
>  	spin_lock(&ring->producer_lock);
> -	if (__ptr_ring_produce(ring, skb))
> -		ret = NETDEV_TX_BUSY; /* signal qdisc layer */
> -	else if (__ptr_ring_check_produce(ring) == -ENOSPC)
> +	if (__ptr_ring_check_produce(ring)) {
> +		spin_unlock(&ring->producer_lock);
> +		return NETDEV_TX_BUSY; /* signal qdisc layer */
> +	}
> +
> +	if (do_bql)
> +		netdev_tx_sent_queue(txq, 1); /* one unit per packet */

[Severity: Low]
Should the BQL sysfs ABI documentation be updated along with this
change?

With dev->bql = true in veth_setup(), every veth now exposes
byte_queue_limits, and the values in it count packets. That comes from
these calls:

  veth_xdp_rx():         netdev_tx_sent_queue(txq, 1)
  veth_xdp_rcv():        netdev_tx_completed_queue_batched(peer_txq, 1, 1)
  veth_napi_del_range(): netdev_tx_completed_queue_batched(txq, n_bql, n_bql)

Documentation/ABI/testing/sysfs-class-net-queues still describes these
files in bytes:

  inflight:   "Indicates the number of bytes (objects) in flight on this
               network device transmit queue."
  limit:      "Indicates the current limit of bytes allowed to be queued"
  limit_max:  "Indicates the absolute maximum limit of bytes allowed to be
               queued"
  limit_min:  "Indicates the absolute minimum limit of bytes allowed to be
               queued"

The kernel-doc in include/linux/netdevice.h also still describes the
argument as bytes:

  netdev_tx_sent_queue():
   *	@bytes: number of bytes queued to the device queue
  netdev_tx_completed_queue_batched():
   *	@bytes: number of bytes dequeued from the device queue

The packet unit is only recorded in the commit message. Nothing in
veth.c or the ABI file points to it.

An admin who follows the ABI text and writes, for example, 3000 to
limit_min on a veth gets a floor of 3000 packets. That is well above the
256-entry ring, so BQL would never throttle. Tools that read inflight as
bytes would be off by about the packet size.

Could the ABI entries, or a comment near these calls, mention that veth
counts packets here?

> +
> +	/* __ptr_ring_produce() cannot fail here, as the slot was checked
> +	 * above under the lock. Its smp_wmb() orders the BQL charge ahead of
> +	 * the entry, so the peer NAPI cannot see the skb without its charge.
> +	 * Pairs with the smp_rmb() in __dql_completed_batched().
> +	 */

[ ... ]

> @@ -1762,6 +1826,7 @@ static void veth_setup(struct net_device *dev)
>  	dev->priv_flags |= IFF_PHONY_HEADROOM;
>  	dev->priv_flags |= IFF_DISABLE_NETPOLL;
>  	dev->lltx = true;
> +	dev->bql = true;
>
>  	dev->netdev_ops = &veth_netdev_ops;
>  	dev->xdp_metadata_ops = &veth_xdp_metadata_ops;

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261208190531.72492-1-simon.schippers%40tu-dortmund.de
