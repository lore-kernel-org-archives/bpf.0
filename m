Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797619493;
	b=Mg0JCcPPkxQHwSMWPkV9iL60baM9IAx+rR5Au5ZI5qM6hYD9dd7BoS+wgkU56rloGLym
	 YRoTUKqn+/VoirzdR4Z6/1bXw0++QVgzc9EnM+bGNgI8jqx9rG+bNaA0nr/cLY5O9Rz1E
	 E9lhB7GyZYEw1uPzpcuosjzmZMbiz7XR8NAb94gp5AUxLaKZc1KY8hSYrcfnA7DcL1Nac
	 fe8UPvYE4vs/K7k2yQ1+ODi1lauLQh/TEOzcqtHhZWReXOTvXKeMylQ5O0e1TAhRwBkD0
	 r+A5aoGede57ZB91Ixr/poH5y+w0DpJaJtgggYKuDWR8MwVnu9XWhMQNUfFWA4DS9GQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797619493;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=EvUExG37ijPtrCYQ77oUPUlEt+mkiQzk194WeeE7WSM=;
	b=fvCdiRjqgBhnOjyKccV9L4/SUBiYVUr3ag4H5MVu08srpttlOrxVMa/eKvlbmZIBx0Ls
	 NG52uzU9LYHhtLBTCutMnX1dogs/70bNPyaUHbao8dbZTrQhOb9yvIBzvIMCIv7CMbFX3
	 lMLDIYLSy7T5+nOogydJHK9ge1YJsEYi9tj7XOO6mXSyj7QNnqLsXQjpO3McypLoxUIEp
	 iiWRYhscgk5ZVj69HZs72DWH9G0EM5ZQC3ki9ghTq/QPYW10T7V0HYCcAsgFefDj5JZB9
	 2AWno3nE3o7ma9R/Oxq492JrsTL8PhROYkIFYrSAJGDqCFP64aQeD11mlJEJ3XpNTvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RjQMmcdM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED897606A32D
	for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 18:44:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RjQMmcdM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ACF171F000D9;
	Fri, 18 Dec 2026 18:44:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797619492;
	bh=EvUExG37ijPtrCYQ77oUPUlEt+mkiQzk194WeeE7WSM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RjQMmcdMPM/8+BUcIL2b6nQIyLu0s4CaEXM7ZhKMhsiqFdi9O5h4615xt8rCKRSJU
	 0+wDmPYW76/FfqEoIIkLWPBrqsyMi3/BfCePZr1FlF1J34m6k9pdqKgV8xhltAAyEj
	 U9xo5a69PA9JyllghbkKmXgNqWeIUU2dsNxjwV9vk7zddsv/XgGntzrGi/lzHuEDRY
	 /Horx1/s7pOx65OyaJhzRh+QkLyfvZ13hh4q1oHQXol94vdYOr57IKlVigv/g6Gs5l
	 4B/5xj8ycikkTaF3Hli/8uQWuAAovvsHOFGsIlNjIeUnZNUqREYnVKtLn7k9tdSGvo
	 xv+y04iaU13Vg==
Message-ID: <sashiko-outbox-278435@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v2 9/9] ixgbe: fix cleanup of multi-buffer XDP
 frames on AF_XDP Tx rings
Reply-To: sashiko-reviews@lists.linux.dev
To: "Graeme Smecher" <gsmecher@t0.technology>
Cc: bpf@vger.kernel.org, intel-wired-lan@lists.osuosl.org
In-Reply-To: <20261217184316.28888-20-gsmecher@t0.technology>
References: <20261217184316.28888-11-gsmecher@t0.technology>
 <20261217184316.28888-20-gsmecher@t0.technology>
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
Date: Fri, 18 Dec 2026 18:44:52 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] ixgbe: missing next_to_watch ordering and clear in
  ixgbe_clean_xdp_tx_irq()
--

commit 82ae45e769f520dcc97224be5b31225bf61d4f1d
Author: Graeme Smecher <gsmecher@t0.technology>

ixgbe: fix cleanup of multi-buffer XDP frames on AF_XDP Tx rings

This commit updates AF_XDP Tx ring cleanup to wait for the last descriptor =
of
a multi-buffer XDP frame and unmap all of its fragments before returning the
frame.

> diff --git a/drivers/net/ethernet/intel/ixgbe/ixgbe_xsk.c b/drivers/net/e=
thernet/intel/ixgbe/ixgbe_xsk.c
> index 37ca74862331d..ac46a71f4105d 100644
> --- a/drivers/net/ethernet/intel/ixgbe/ixgbe_xsk.c
> +++ b/drivers/net/ethernet/intel/ixgbe/ixgbe_xsk.c
> @@ -446,14 +446,34 @@ static bool ixgbe_xmit_zc(struct ixgbe_ring *xdp_ri=
ng, unsigned int budget)
>  	return !!budget && work_done;
>  }
> =20
> -static void ixgbe_clean_xdp_tx_buffer(struct ixgbe_ring *tx_ring,
> -				      struct ixgbe_tx_buffer *tx_bi)
> +/* Unmap and free the XDP frame that starts at ntc. Returns the index of=
 the
> + * descriptor after the frame.
> + */
> +static u16 ixgbe_clean_xdp_tx_frame(struct ixgbe_ring *tx_ring, u16 ntc)
>  {
> -	xdp_return_frame(tx_bi->xdpf);
> -	dma_unmap_single(tx_ring->dev,
> -			 dma_unmap_addr(tx_bi, dma),
> -			 dma_unmap_len(tx_bi, len), DMA_TO_DEVICE);
> -	dma_unmap_len_set(tx_bi, len, 0);
> +	struct ixgbe_tx_buffer *tx_bi =3D &tx_ring->tx_buffer_info[ntc];
> +	union ixgbe_adv_tx_desc *eop_desc =3D tx_bi->next_to_watch;
> +	struct xdp_frame *xdpf =3D tx_bi->xdpf;
> +	union ixgbe_adv_tx_desc *tx_desc;
> +
> +	tx_bi->xdpf =3D NULL;
> +
> +	do {
> +		tx_bi =3D &tx_ring->tx_buffer_info[ntc];
> +		tx_desc =3D IXGBE_TX_DESC(tx_ring, ntc);
> +
> +		dma_unmap_single(tx_ring->dev,
> +				 dma_unmap_addr(tx_bi, dma),
> +				 dma_unmap_len(tx_bi, len), DMA_TO_DEVICE);
> +		dma_unmap_len_set(tx_bi, len, 0);
> +
> +		if (++ntc =3D=3D tx_ring->count)
> +			ntc =3D 0;
> +	} while (tx_desc !=3D eop_desc);
> +
> +	xdp_return_frame(xdpf);
> +
> +	return ntc;
>  }
> =20
>  bool ixgbe_clean_xdp_tx_irq(struct ixgbe_q_vector *q_vector,
> @@ -462,38 +482,32 @@ bool ixgbe_clean_xdp_tx_irq(struct ixgbe_q_vector *=
q_vector,
>  	u16 ntc =3D tx_ring->next_to_clean, ntu =3D tx_ring->next_to_use;
>  	unsigned int total_packets =3D 0, total_bytes =3D 0;
>  	struct xsk_buff_pool *pool =3D tx_ring->xsk_pool;
> -	union ixgbe_adv_tx_desc *tx_desc;
> +	union ixgbe_adv_tx_desc *eop_desc;
>  	struct ixgbe_tx_buffer *tx_bi;
>  	u32 xsk_frames =3D 0;
> =20
> -	tx_bi =3D &tx_ring->tx_buffer_info[ntc];
> -	tx_desc =3D IXGBE_TX_DESC(tx_ring, ntc);
> -
>  	while (ntc !=3D ntu) {
> -		if (!(tx_desc->wb.status & cpu_to_le32(IXGBE_TXD_STAT_DD)))
> +		tx_bi =3D &tx_ring->tx_buffer_info[ntc];
> +
> +		/* Only the last descriptor of an XDP frame has the RS bit */
> +		eop_desc =3D tx_bi->xdpf ? tx_bi->next_to_watch :
> +					 IXGBE_TX_DESC(tx_ring, ntc);
> +		if (!(eop_desc->wb.status & cpu_to_le32(IXGBE_TXD_STAT_DD)))
>  			break;
> =20
>  		total_bytes +=3D tx_bi->bytecount;
>  		total_packets +=3D tx_bi->gso_segs;
> =20
> -		if (tx_bi->xdpf)
> -			ixgbe_clean_xdp_tx_buffer(tx_ring, tx_bi);
> -		else
> +		if (tx_bi->xdpf) {
> +			ntc =3D ixgbe_clean_xdp_tx_frame(tx_ring, ntc);
> +		} else {
>  			xsk_frames++;
> -
> -		tx_bi->xdpf =3D NULL;
> -
> -		tx_bi++;
> -		tx_desc++;
> -		ntc++;
> -		if (unlikely(ntc =3D=3D tx_ring->count)) {
> -			ntc =3D 0;
> -			tx_bi =3D tx_ring->tx_buffer_info;
> -			tx_desc =3D IXGBE_TX_DESC(tx_ring, 0);
> +			if (unlikely(++ntc =3D=3D tx_ring->count))
> +				ntc =3D 0;
>  		}

[Severity: High]
Can ixgbe_clean_xdp_tx_irq() dereference a NULL or stale tx_bi->next_to_wat=
ch
when XDP transmit and NAPI poll run on different CPUs?

ixgbe_clean_xdp_tx_irq() never takes tx_ring->tx_lock, and
ixgbe_xmit_xdp_ring() puts smp_wmb() before both tx_head->next_to_watch and
ring->next_to_use with nothing ordering them.  With a plain load of
tx_ring->next_to_use here, CPU1 can see next_to_use and xdpf first:

CPU0 (ixgbe_xdp_xmit)             CPU1 (ixgbe_poll)
ixgbe_xmit_xdp_ring()
  tx_head->xdpf =3D xdpf
  smp_wmb()
  /* stores reordered */
  ring->next_to_use =3D index
                                  ixgbe_clean_xdp_tx_irq()
                                    ntu =3D tx_ring->next_to_use
                                    eop_desc =3D tx_bi->next_to_watch
                                    eop_desc->wb.status  <-- NULL deref
  tx_head->next_to_watch =3D tx_desc

On a freshly initialized slot, eop_desc is NULL and dereferencing
eop_desc->wb.status oopses immediately.

On a reused slot, ixgbe_clean_xdp_tx_frame() never clears
tx_bi->next_to_watch.  A stale pointer whose DD bit is still set triggers
premature DMA unmap and xdp_return_frame() while hardware still owns the
buffers, and advances ntc past ntu so the cleanup loop wraps the ring.

ixgbe_clean_xdp_tx_irq() also reads tx_bi->xdpf twice without READ_ONCE(),
and ixgbe_clean_xdp_tx_frame() reloads tx_bi->next_to_watch instead of
reusing eop_desc.

Pairing smp_store_release(&ring->next_to_use, index) in ixgbe_xmit_xdp_ring=
()
with smp_load_acquire(&tx_ring->next_to_use) in ixgbe_clean_xdp_tx_irq(),
passing the loaded eop_desc to ixgbe_clean_xdp_tx_frame(), and clearing
tx_bi->next_to_watch to NULL there should prevent this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217184316.2888=
8-11-gsmecher@t0.technology?part=3D9
