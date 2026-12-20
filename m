Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797768419;
	b=yxoaH/m+ElY2XIrhmDMhusItovYNxAVdKcp6JjUvA2uZ2yc68jM3RUya07HgyI1qAdIL
	 cYd3wVOSB9GZsfhc+ptvnJzlSdRxaUdZGYdQ/en2ygYVIFugm7z0QzOkrlhVzjSsEfstE
	 c5BgTX2VnkHBod+Zt4/387gHjudxf7knWHUc8drenFB662Cj+qiaJtZp1zZbfECGKlK0k
	 oBu0wuNyL94btAi52+ESoRovn2Vcmkzlw2D5j6v2lZt3fThUuIORpV8yGpu62CxJPF91n
	 WmV7MetsrL/TTgh7Piu9aVZcnDZc6JK0jIYVXj5h1fMbrN+bE1biWJM53xtN1Pxu2pQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797768419;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=fZ5eoAmwfDB+19BbDSDiFlSF/f5hyKFXCTV9XXjoRIo=;
	b=40O3jhHTQajmFpY2SAO8Rh9pa/cHD8ZrcTXQiG0FzNfZqXtIv/3uXwkWRhZ0YLUpc0RH
	 x9Exs09d24Iri0YXDc407esth+ONOho0dtmfBHZ48pBRGgFxAxycGM0UUhwhWCeE+y0dr
	 eAuBRb/7Po5es6jUMxBIeG1k1aMXsrCSupTKlosECqd8YJ8hIXQ6YgSfGYn0gOgGGq99n
	 MQ5EzNGp5Cw3XBTQkKuQ24Mqagjk9mzg8zGMgiiWPKOhMELckbf3ohX8DGptpeehA6YNW
	 t0fZUsulNB9laDxmO2c9ceAt2MgOs/77emGql/8ftS+dhJ3XvF4kjPAkPImo8dA9arw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bvOJEBfz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 426EA606A31A
	for <bpf@vger.kernel.org>; Sun, 20 Dec 2026 12:06:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bvOJEBfz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B80801F000D9;
	Sun, 20 Dec 2026 12:06:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797768418;
	bh=fZ5eoAmwfDB+19BbDSDiFlSF/f5hyKFXCTV9XXjoRIo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bvOJEBfzyc0PWbJ5mm+Hgu6Jof9sKARNhUlZLB/0m/qoSnSW1NhrcVecmqCNKAR7c
	 DUFf4GXGIiTK1v/CiL/mx9A++XX0l3d6+Y+qq3gaFuT4nM7SZpM3zJK2uNfz/ypIC4
	 cFRrYODNlWQ9jycllWGxXASWARBWKgmUfpq5l3ZF4EtngS0sQ3+luZXjJBKbI3hLf9
	 JPQmnRouXlai93yEtpxt7sdraroHzyTpqf6TELPayPIeLcUSmP4heGXxell5UlAq8O
	 QwT6tgKReBOaaHa8Q+gFooZP+2t4bsK/uiuoXo1G3w6VblN1jWtjj0maw8h2MxPHg2
	 hQA+PdMnx9NkQ==
Message-ID: <sashiko-outbox-280330@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v2 8/8] net: ethernet: mtk_eth_soc: gate TX on
 per-MAC DMA ownership
Reply-To: sashiko-reviews@lists.linux.dev
To: "Gleb Pesin" <dormancygrace@gmail.com>
Cc: bpf@vger.kernel.org
In-Reply-To: <20261219-mtk-eth-resource-fixes-v2-8-0723d5df86db@gmail.com>
References: <20261219-mtk-eth-resource-fixes-v2-0-0723d5df86db@gmail.com>
 <20261219-mtk-eth-resource-fixes-v2-8-0723d5df86db@gmail.com>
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
Date: Sun, 20 Dec 2026 12:06:58 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] net: mtk_eth_soc: unconditional page_lock in mtk_poll_tx()
  hurts TX NAPI
- [Medium] net: mtk_eth_soc: mtk_xdp_submit_frame() locks page_lock on
  fast-fail
--

commit c2a30de429e20a0ee217c3316afa954a1a84818f
Author: Gleb Pesin <dormancygrace@gmail.com>

net: ethernet: mtk_eth_soc: gate TX on per-MAC DMA ownership

This commit guards TX submission and TX queue wakeups on per-MAC DMA
ownership by serializing dma_user updates, TX/XDP checks, and
mtk_poll_tx() queue wakes under eth->page_lock.

> diff --git a/drivers/net/ethernet/mediatek/mtk_eth_soc.c b/drivers/net/et=
hernet/mediatek/mtk_eth_soc.c
> index 2dd3a3eb205cb..5c01c8bf796b7 100644
> --- a/drivers/net/ethernet/mediatek/mtk_eth_soc.c
> +++ b/drivers/net/ethernet/mediatek/mtk_eth_soc.c

[ ... ]

> @@ -2008,14 +2009,15 @@ static int mtk_xdp_submit_frame(struct mtk_eth *e=
th, struct xdp_frame *xdpf,
>  	struct mtk_tx_dma *htxd, *txd;
>  	void *data =3D xdpf->data;
> =20
> -	if (unlikely(test_bit(MTK_RESETTING, &eth->state)))
> -		return -EBUSY;
> -
>  	nr_frags =3D unlikely(xdp_frame_has_frags(xdpf)) ? sinfo->nr_frags : 0;
> -	if (unlikely(atomic_read(&ring->free_count) <=3D 1 + nr_frags))
> -		return -EBUSY;
> =20
>  	spin_lock(&eth->page_lock);
> +	if (unlikely(!mac->dma_user ||
> +		     test_bit(MTK_RESETTING, &eth->state) ||
> +		     atomic_read(&ring->free_count) <=3D 1 + nr_frags)) {
> +		spin_unlock(&eth->page_lock);
> +		return -EBUSY;
> +	}
> =20
>  	txd =3D ring->next_free;
>  	if (txd =3D=3D ring->last_free) {

[Severity: Medium]
Does moving the MTK_RESETTING and ring->free_count checks inside
eth->page_lock cause lock contention when XDP drops frames on a full ring?

mtk_poll_rx() -> mtk_xdp_run() calls mtk_xdp_submit_frame() for every
XDP_TX packet in the NAPI loop without breaking on -EBUSY.  Under TX ring
saturation, every dropped frame now acquires eth->page_lock just to fail,
contending with mtk_poll_tx() and sibling MACs in mtk_start_xmit().

Keeping a lockless pre-check on READ_ONCE(mac->dma_user), MTK_RESETTING,
and ring->free_count before spin_lock(&eth->page_lock), while re-checking
under the lock, avoids locking on the fast-fail path.

> @@ -2579,9 +2581,11 @@ static int mtk_poll_tx(struct mtk_eth *eth, int bu=
dget)
>  			  &dim_sample);
>  	net_dim(&eth->tx_dim, &dim_sample);
> =20
> +	spin_lock(&eth->page_lock);
>  	if (mtk_queue_stopped(eth) &&
> -	    (atomic_read(&ring->free_count) > ring->thresh))
> +	    atomic_read(&ring->free_count) > ring->thresh)
>  		mtk_wake_queue(eth);
> +	spin_unlock(&eth->page_lock);
> =20
>  	return state.total;
>  }

[Severity: Medium]
Can mtk_poll_tx() avoid taking eth->page_lock unconditionally on every TX
NAPI poll when no queue is stopped?

mtk_napi_tx() calls mtk_poll_tx() on every completion cycle, while
mtk_start_xmit() holds eth->page_lock across per-packet DMA mapping and
MMIO submission.  Taking it unconditionally stalls TX completions behind
producers and bounces the first cacheline of struct mtk_eth on every poll.

Pre-checking whether any active MAC queue is stopped before acquiring
eth->page_lock (paired with memory barriers on queue stop and wake) would
keep the steady-state completion path lockless.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219-mtk-eth-re=
source-fixes-v2-0-0723d5df86db@gmail.com?part=3D8
