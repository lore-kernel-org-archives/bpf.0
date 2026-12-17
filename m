Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797506764;
	b=HsSAJKwcRX1tbJjz7EQxasdvjLSSxmIE7yp8YcTpFvmDh4WnmTm//8k1mtiZiAak6ilv
	 Tlz3bx3vxCiC/hrEhXn1+8quhzqcO5+5GdM+xhguLPlHLjUbsyGFYB6we11F6TmKMEdSI
	 YNDKwrh3+dVawsBFjDvNZ02xFUfCQfmFJgv65jQKA1is7J7u8UENW/pt8cWLx+Y3wdgI6
	 ayhl5UhEWzCAoG9HnJx91aEbwmSsRAAGVvpPGY9UiuQZ9es945Xb2RI7vGJB6BrOwgNQi
	 vPfH/o9mH25gP+t2MI8+6lmmX2rtTgezYnBN5VUI1Hw3GAjZrE7Q1PTpDMGNOvgPrAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797506764;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=SqyMaXCmXCCT6njYn6nu586Cj5dHa4cpw6rGYV8E1Us=;
	b=WTXRWiUfl7eAs5XAMSdMHHSUAlbhOAnFfEsFORxPFVjLLZYiz4LZu01zIMoyJ5Pxx7+L
	 0ytMs1OPfheB/qRosaVaU8wNukFSNyRHBD7NRSjdw1jdpMtjVNQdXdxwhmZdAmVLr1VSp
	 RTqjX+nYPTM14mpYKGjBtVzUSrwOrRGhKEwyGnPejZa6Bm/6SUPr8k5NWxx4poEAe5aRo
	 VbFdBWtD6tX8lQ5LYy4XQ0tkIisQvzrdU+9XOldgyNueabnwwE900FmCg85RwDATdgxQP
	 +gWdZZIi7ywMeE3CSB7hUy0Nj8mTn7pDJ42kfY7w2EqXLfFN/Tfj3P6jzm+wIEwrqrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tz7On99p;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57F80606A331;
	Thu, 17 Dec 2026 11:26:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tz7On99p
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C3A181F00936;
	Thu, 17 Dec 2026 11:26:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797506764;
	bh=SqyMaXCmXCCT6njYn6nu586Cj5dHa4cpw6rGYV8E1Us=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Tz7On99pUwSetGjD/ReV+Pp0QcLNBUSWMjJqMcE5VNQtqgBlZFGnqvaC0aAhBjypj
	 SNuHl/ni8TdX1yd4WgbtEkB2jXqeac3V70HI2pBqUVubNE54qC96AhLYmISC6ltfDl
	 clla3dKzs0OI2VI2wt1mJ0Jh3+iEWJ6pQdsM9CRWs5VfuG5SNA2e8RtfnxZLChHr62
	 xdDrvqr7VZBHazfWcijAsrKTummCnAkXo9bfSsLI4Pi8dHPs3i9Dk51/41/+d8Bi2A
	 JOfRI54w4tWzFsdltpk88IW7c56ska0o/0H5bzuTSccAfr+G809d3sNa7dbgeowjU1
	 +/TH4CEw9na+w==
Subject: Re: [PATCH net-next v9 4/4] veth: implement Byte Queue Limits (BQL)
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
Date: Thu, 17 Dec 2026 11:26:02 +0000
Message-ID: <179750676238.3147.16866450202410176852@kernel.org>
In-Reply-To: <20261213103051.48342-5-simon.schippers@tu-dortmund.de>
References: <20261213103051.48342-5-simon.schippers@tu-dortmund.de>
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

- [Medium] veth: byte_queue_limits sysfs and BQL API overloaded with
  packet counts

--

> diff --git a/drivers/net/veth.c b/drivers/net/veth.c
> --- a/drivers/net/veth.c
> +++ b/drivers/net/veth.c
> @@ -322,15 +354,28 @@ static void __veth_xdp_flush(struct veth_rq *rq)
>  	preempt_enable_nested();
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
> +
> +	/* __ptr_ring_produce() cannot fail here, as the slot was checked
> +	 * above under the lock. Its smp_wmb() orders the BQL charge ahead of
> +	 * the entry, so the peer NAPI cannot see the skb without its charge.
> +	 * Pairs with the smp_rmb() in __dql_completed_batched().
> +	 */
> +	__ptr_ring_produce(ring, veth_skb_to_ptr(skb, do_bql));
> +	if (__ptr_ring_check_produce(ring) == -ENOSPC)
>  		ret = VETH_RING_FULL;
>  	spin_unlock(&ring->producer_lock);
>  

[Severity: Medium]
veth now charges one unit per packet through netdev_tx_sent_queue().
It also completes one unit per packet in veth_xdp_rcv() and
veth_napi_del_range(). Every other BQL user passes bytes here, and
both helpers document the argument as @bytes.

Setting dev->bql in veth_setup() makes the generic byte_queue_limits
directory appear under each veth tx queue. Nothing in dql_attrs tells
userspace which unit a given device uses.

A monitoring tool walking
/sys/class/net/*/queues/tx-*/byte_queue_limits/ will report veth
inflight as bytes. A tuning script that writes byte-sized values such
as limit_min=1500 or limit_max=16384 ends up with a packet limit far
above VETH_RING_SIZE. That effectively disables BQL on that queue,
and nothing indicates it happened.

The ABI update only adds a sentence under limit. The inflight,
limit_max and limit_min entries still describe bytes. Once this is
merged, the packet semantics become part of the sysfs ABI for veth.

In the kernel, try_bulk_dequeue_skb() starts from
qdisc_avail_bulklimit(txq) - skb->len and keeps subtracting nskb->len,
so it compares frame lengths in bytes against headroom counted in
packets. As the commit message says, it can't over-dequeue. But bulk
dequeue is mostly suppressed until the packet headroom exceeds the
frame length, which is a side effect of mixing units rather than a
design choice.

Was charging skb->len considered and rejected on measured grounds?
If packet counting is really what veth wants, should the core grow a
way to express it? For example, a unit attribute in byte_queue_limits,
or a per-device flag that qdisc_avail_bulklimit() honours, instead of
silently reusing the byte interface. It would be good to hear from
the BQL and sched folks on whether overloading byte_queue_limits like
this is acceptable.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261213103051.48342-1-simon.schippers%40tu-dortmund.de
