Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797071574;
	b=Swj130JW+rMXmiNwmRfmjGGZYRV/I9SqNYcysoKeTuIdWgspr+N7S5mg5E1mS/gp6Hrw
	 E6aAoPK8XTtGIqSmejiUPbXrA7CZcm4UdbgkwU/j0HJlxS2+Xu4lbcqMboNFChDzgLhqq
	 F4gGAKkOBgGAwPNvpBCNo/naisUJFfGd8Zhz0I4aJrv2YYYr0ZytiNsaHCfLzmoQpXVpa
	 aUKoK6v7xt29NFzcmuNXGgzZFG42RqmHevsEDJS75U99hksJD9KYJpNz803hcEGIA4p7U
	 XjvibdlV9HXqRE6ZtPad3F2JfXLmWwJibjvJVOVm6ZLTZ7Gx92Ye9GMZQBXrWSNHdkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797071574;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=y2XngPjfNFVtSZ1YPPQqaN5zCQC2v2lQEpfGnSU5j4E=;
	b=daXPEDK3T5RinCFdXVCuVxbWR7VTst47tQLbFM4Yu0GmVgfY3E4ocMm9C/JVYstKHW4d
	 wU+3qRbNmFqV/yVczMwz/9XGByrdgoGWUyh5mm5TIzcCCRNwkwXie8kWGs5nH5zPl6DDC
	 H0IQ0NelXkQYt/QCRhy/ixKB3pCgO4SpZoBSGQnOWqEtsPBDat+VHK38N+O5ynlXjYXmi
	 ohoc1NLTefv43RNI3xdI9aJ6F6HyclHCUGRm4bd7z7OEfaxSmyzdBUqujt18X34FWYkcw
	 lxZMdKjSNosKUfiDHiTHYkZZW6mgw4YmKCso+LBkjy70OYSXeZJnx8TjDowe+E27sdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FzCG8gQM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEACF606A31A
	for <bpf@vger.kernel.org>; Sat, 12 Dec 2026 10:32:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FzCG8gQM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8B7231F00936;
	Sat, 12 Dec 2026 10:32:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797071573;
	bh=y2XngPjfNFVtSZ1YPPQqaN5zCQC2v2lQEpfGnSU5j4E=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FzCG8gQMVFVLI0/7Gyk+mGXZiuZy+ppKTFe2ICO/uGVEK4UirReoeuLFnVwpbAv7r
	 OmN3pzOM4NMHR8I8vsTRnzchzbRlvO6KgQ/cFt/drUEXKBrqyJcyy7Nl/898uCwJOe
	 RbcFDECgqXZaKX4Oiwi1LqB6YGg60rrTtPx//HBDXertzkmUdxeTmN/4Lh1Fvx4jFT
	 zJIuS/J0ZMcde/hFw5TFo+47fmk25ilYBj+W1S3DZRg38W8PdyoYx+N3qlH/EEb5hr
	 tMDXXrTH0Ew3QMkLzxZpkvudGECd+4g+nLZiPKby15YJOnAaSnK1eivsCLBN2b1yrz
	 CNxHohq1+E/QQ==
Message-ID: <sashiko-outbox-265383@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v15 5/5] net: stmmac: rework stmmac_rx to
 support XDP rx multi-buff
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lorenzo Bianconi" <lorenzo.bianconi@oss.qualcomm.com>
Cc: bpf@vger.kernel.org
In-Reply-To: <20261211-stmmac-rx-mb-v15-5-ab1c157583c7@oss.qualcomm.com>
References: <20261211-stmmac-rx-mb-v15-0-ab1c157583c7@oss.qualcomm.com>
 <20261211-stmmac-rx-mb-v15-5-ab1c157583c7@oss.qualcomm.com>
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
Date: Sat, 12 Dec 2026 10:32:53 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] net: stmmac: TX descriptor length overflow in
  stmmac_xdp_xmit_xdpf()
- [Low] net: stmmac: stale xdp_frags_truesize after
  xdp_buff_shrink_tail()
--

commit 044f810601a0470c044579244ba47600cb00338b
Author: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>

net: stmmac: rework stmmac_rx to support XDP rx multi-buff

This commit reworks stmmac_rx() to accumulate multi-descriptor and
multi-buffer RX frames in an xdp_buff before running the XDP program and
building the skb with xdp_build_skb_from_buff(), and registers the page
pool fragment size via __xdp_rxq_info_reg().

> diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/=
net/ethernet/stmicro/stmmac/stmmac_main.c
> index 69eb78a7fcc77..d6c9bfa25338b 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c

[ ... ]

> @@ -2353,6 +2351,10 @@ static int __alloc_dma_rx_desc_resources(struct st=
mmac_priv *priv,
>  		goto err_free_buf_pool;
>  	}
> =20
> +	rx_q->queue_index =3D queue;
> +	rx_q->priv_data =3D priv;
> +	rx_q->napi_skb_frag_size =3D PAGE_SIZE << pp_params.order;
> +
>  	if (priv->extend_desc)
>  		rx_q->dma_erx =3D addr;
>  	else
> @@ -2364,7 +2366,8 @@ static int __alloc_dma_rx_desc_resources(struct stm=
mac_priv *priv,
>  	else
>  		napi_id =3D ch->rx_napi.napi_id;
> =20
> -	ret =3D xdp_rxq_info_reg(&rx_q->xdp_rxq, priv->dev, queue, napi_id);
> +	ret =3D __xdp_rxq_info_reg(&rx_q->xdp_rxq, priv->dev, queue, napi_id,
> +				 rx_q->napi_skb_frag_size);

[Severity: Medium]
As reported by Willem de Bruijn on v14 [1], can registering
rx_q->napi_skb_frag_size with __xdp_rxq_info_reg() let an XDP program grow
a fragment past what a TX descriptor can describe?

On 16K-page (or 64K-page) kernels, rxq->frag_size is 16384 (or 65536), so
bpf_xdp_frags_increase_tail() can grow an offset-0 secondary buffer
fragment to that size.  On XDP_TX, stmmac_xdp_xmit_xdpf() passes segment
and total lengths to stmmac_prepare_tx_desc() without bounds checks.

On GMAC4 and XGMAC, dwmac4_rd_prepare_tx_desc() and
dwxgmac2_prepare_tx_desc() mask buffer length to 14 bits (wrapping 16384
to 0) and total frame length to 15 bits, causing malformed frames or TX
DMA errors.

On legacy ring-mode descriptors, lengths above 2047 or 4096 bytes also
program BUFFER2_SIZE even though stmmac_xdp_xmit_xdpf() never sets a
buffer-2 DMA address.

[ ... ]

> @@ -5885,6 +5889,25 @@ static int stmmac_rx_zc(struct stmmac_priv *priv, =
int limit, u32 queue)
>  	return failure ? limit : (int)count;
>  }
> =20
> +static bool stmmac_build_xdp_frags(struct stmmac_priv *priv,
> +				   struct stmmac_rx_queue *rx_q,
> +				   unsigned int len, struct page *page,
> +				   unsigned int offset,
> +				   enum dma_data_direction dma_dir,
> +				   struct xdp_buff *xdp)
> +{
> +	dma_addr_t dma_addr =3D page_pool_get_dma_addr(page) + offset;
> +
> +	dma_sync_single_for_cpu(priv->device, dma_addr, len, dma_dir);
> +	if (!xdp_buff_add_frag(xdp, page_to_netmem(page), offset, len,
> +			       xdp->frame_sz)) {
> +		page_pool_put_full_page(rx_q->page_pool, page, true);
> +		return false;
> +	}
> +
> +	return true;
> +}

[Severity: Low]
Does passing xdp->frame_sz to xdp_buff_add_frag() leave
sinfo->xdp_frags_truesize overstated after FCS stripping?

When a multi-fragment frame spills 1 to 4 FCS bytes into a trailing
fragment, xdp_buff_shrink_tail() in stmmac_rx() frees that fragment via
xdp_frags_shrink_tail() and decrements sinfo->nr_frags without adjusting
sinfo->xdp_frags_truesize.

Because xdp_build_skb_from_buff() uses sinfo->xdp_frags_truesize when
non-zero instead of nr_frags * xdp->frame_sz, skb->truesize is overcharged
by one page_pool allocation whenever at least one fragment remains.
Passing 0 here avoids this since all stmmac fragments share xdp->frame_sz.

[1] https://lore.kernel.org/r/willemb.2f46da59961e7@google.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-stmmac-rx-=
mb-v15-0-ab1c157583c7@oss.qualcomm.com?part=3D5
