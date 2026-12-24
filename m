Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798072465;
	b=Qa+DHX+7yxuVWiZUvAnsF7BpH2HYUlvBCAdwteJTI7xokqcQgifGnXCa+ADkpIfNugf7
	 wkiuc4CevsvLH/lDjg0Ow33zVluhvqilkidYBIMYSX+hzrl62KZ26mi+OlKaaB506ixKI
	 iNQe/vjJxiHRTwnGz60wvoKxhPAEN/jQ1tSfGL10BQm3veGo5iMBwKBUTfNBZ4XXvaIS9
	 jfFUttJfghEGufARj5Gns6Yv5pwod1Wm+2TOCoHpfIE40IbmCjbymHxl1SA8CDoDw8JC+
	 c/nhJ6RU6RRVqLhooIU2OlOCk5bNoGpIWVnKwUKKsgx04VAg/Jg6kcS3ae5Luues55A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798072465;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=F3GRTFLU2bUmJGnjNaCfhJrOoWcf9oeGu08Onzeb2lk=;
	b=n39BHFVWr7+7QCclUPtM4lnNaZm4YeSBNeiCIxL4XjvbIKpDD5gLywImHZQ0DU5K+ynX
	 BNhtlXoXpyYbgtab8NwGw36NpbD4o2/EOe/MLCEXHeGYfUB7X7ZHxMdTbFfqaKl8M/9Sc
	 dayKDPIKJDzKOQ52Nnc/4+/JA/mfLEvrMCWHLqq1HEgSdO8YR/5rL+KVIg7aLNcUWeRpw
	 eAqG6cXQU+aQdPmNJFi8wmSbcGXdHe/Uy5OUbHEdl2l8xSRNC2sD6eCBWvxvat4OqNhZa
	 NcNb867zulp8Q5Kwfp0f4pz0VpJLNviW8afdJolcsBfAUMr5Il8FWxaDUST7PVzV6bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IW4xZ1rd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4F65606A31A
	for <bpf@vger.kernel.org>; Thu, 24 Dec 2026 00:34:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IW4xZ1rd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6242D1F000D9;
	Thu, 24 Dec 2026 00:34:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798072464;
	bh=F3GRTFLU2bUmJGnjNaCfhJrOoWcf9oeGu08Onzeb2lk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=IW4xZ1rdoLyWjGT8zSlraW/nhCMUyfvgT9q30Lw+GC8drAQLlC6D0FCpZhu0NGWKt
	 mP2QUCqhV0JHynzx01p56yXEiUlWD+IhsMFODD/7mAHtlSqjsPjlwPZ2f/GmR1RiU6
	 iwHtjgKftebrx621tFh8q8v3nACFeQs7B+YUcO861MEx0/07hrXQ/rTN7nntk4pN1E
	 szy8IrXIRrKD70gCFnhx1lQISl7Qk/PWyVoEsFfYpTtjpY88IafP6gU/gD+HR7DDBa
	 Lmptm+oDsniM/PWw6+NkMOXEoVnClSlfjY/yxJBAm1018XpRhL35JaMnDiEVcdYFe0
	 y1JSve+NHIT7A==
Message-ID: <sashiko-outbox-286675@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v3 8/8] net: ethernet: mtk_eth_soc: gate TX on
 per-MAC DMA ownership
Reply-To: sashiko-reviews@lists.linux.dev
To: "Gleb Pesin" <dormancygrace@gmail.com>
Cc: bpf@vger.kernel.org
In-Reply-To: <20261223-mtk-eth-resource-fixes-v3-8-1d01af3e6104@gmail.com>
References: <20261223-mtk-eth-resource-fixes-v3-0-1d01af3e6104@gmail.com>
 <20261223-mtk-eth-resource-fixes-v3-8-1d01af3e6104@gmail.com>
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
Date: Thu, 24 Dec 2026 00:34:23 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] net: mtk_eth_soc: mtk_tx_stop() re-wakes TX queues on
  NETDEV_TX_BUSY
- [Medium] net: mtk_eth_soc: mtk_poll_tx() takes page_lock before
  checking free_count
--

commit da269cfdbe366a81b1554657586e1e28ed9e40c6
Author: Gleb Pesin <dormancygrace@gmail.com>

net: ethernet: mtk_eth_soc: gate TX on per-MAC DMA ownership

This commit gates SKB and XDP transmit paths and TX queue wakeups on
per-MAC DMA ownership under eth->page_lock, and pairs barriers between
queue stops and TX completions.

> diff --git a/drivers/net/ethernet/mediatek/mtk_eth_soc.c b/drivers/net/et=
hernet/mediatek/mtk_eth_soc.c
> index 5036512090715..1917912217894 100644
> --- a/drivers/net/ethernet/mediatek/mtk_eth_soc.c
> +++ b/drivers/net/ethernet/mediatek/mtk_eth_soc.c

[ ... ]

> +static void mtk_tx_stop(struct net_device *dev, struct mtk_tx_ring *ring)
> +{
> +	netif_tx_stop_all_queues(dev);
> +	/* Pair with mtk_poll_tx() so a concurrent completion cannot
> +	 * miss the stop while we miss the newly freed descriptors.
> +	 */
> +	smp_mb();
> +	if (atomic_read(&ring->free_count) > ring->thresh)
> +		netif_tx_wake_all_queues(dev);
> +}
> +
>  static netdev_tx_t mtk_start_xmit(struct sk_buff *skb, struct net_device=
 *dev)
>  {
>  	struct mtk_mac *mac =3D netdev_priv(dev);
> @@ -1815,12 +1826,13 @@ static netdev_tx_t mtk_start_xmit(struct sk_buff =
*skb, struct net_device *dev)
>  	 */
>  	spin_lock(&eth->page_lock);
> =20
> -	if (unlikely(test_bit(MTK_RESETTING, &eth->state)))
> +	if (unlikely(!mac->dma_user ||
> +		     test_bit(MTK_RESETTING, &eth->state)))
>  		goto drop;
> =20
>  	tx_num =3D mtk_cal_txd_req(eth, skb);
>  	if (unlikely(atomic_read(&ring->free_count) <=3D tx_num)) {
> -		netif_tx_stop_all_queues(dev);
> +		mtk_tx_stop(dev, ring);
>  		netif_err(eth, tx_queued, dev,
>  			  "Tx Ring full when queue awake!\n");
>  		spin_unlock(&eth->page_lock);

[Severity: High]
Can mtk_tx_stop() re-wake the TX queues here and return NETDEV_TX_BUSY
with the queues still awake?

mtk_tx_alloc() sets ring->thresh to MAX_SKB_FRAGS, while mtk_cal_txd_req()
returns up to MAX_SKB_FRAGS + 1 for non-GSO skbs and more for GSO skbs.
When ring->thresh < free_count <=3D tx_num, mtk_tx_stop() sees
free_count > ring->thresh and immediately wakes all queues.

Returning NETDEV_TX_BUSY with awake queues makes sch_direct_xmit()
requeue and retry the same skb in a tight NET_TX_SOFTIRQ spin loop on
eth->page_lock, and keeps dev_watchdog() from detecting a stalled ring.

Passing the required threshold (max_t(int, ring->thresh, tx_num)) to
mtk_tx_stop() avoids waking the queues before enough descriptors are free.

[ ... ]

> @@ -2597,9 +2619,14 @@ static int mtk_poll_tx(struct mtk_eth *eth, int bu=
dget)
>  			  &dim_sample);
>  	net_dim(&eth->tx_dim, &dim_sample);
> =20
> -	if (mtk_queue_stopped(eth) &&
> -	    (atomic_read(&ring->free_count) > ring->thresh))
> -		mtk_wake_queue(eth);
> +	/* Pair with mtk_tx_stop() after returning descriptors. */
> +	smp_mb();
> +	if (mtk_queue_stopped(eth)) {
> +		spin_lock(&eth->page_lock);
> +		if (atomic_read(&ring->free_count) > ring->thresh)
> +			mtk_wake_queue(eth);
> +		spin_unlock(&eth->page_lock);
> +	}
> =20
>  	return state.total;
>  }

[Severity: Medium]
Should mtk_poll_tx() check atomic_read(&ring->free_count) > ring->thresh
before taking eth->page_lock?

Only mtk_poll_tx() on the single eth->tx_napi instance increments
ring->free_count, while concurrent TX paths only decrement it.  If
free_count <=3D ring->thresh before locking, it cannot rise above
ring->thresh while waiting for eth->page_lock.

Taking eth->page_lock whenever a queue is stopped contends with
mtk_start_xmit() and mtk_xdp_submit_frame() on partial completion batches
and mixed SKB/XDP workloads.  Checking free_count > ring->thresh before
locking, while keeping the check under the lock, avoids futile takes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223-mtk-eth-re=
source-fixes-v3-0-1d01af3e6104@gmail.com?part=3D8
