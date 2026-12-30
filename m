Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798595782;
	b=xYq0/hZcMcSfixtsx8um/TGYurDx0x1ysIGYNnWZiSNZgso/3foxce9LCAgTj6wwOiB8
	 nW2PfIcMfIfuJ9W/CEX41W11HxKuZA+ySgqd/nwAkCTqyn6hd+vRWgjqe7LrCgPGgVM/5
	 DPT85VxJd5bo8ejHL3gH4H6QfBZg/8anvSjuzjt80aMuFHzyE8eIyrTi5Rg2IsIGCFFtG
	 HkXub5Mop9R6qtYp2qu8YCOj7esvz3bCoCVQhPjnqsdl/A3f7zfVwbxHwn4OM2iLsVq1x
	 xvNIwL5O3EXmzGkNRPNRpW+2KvIbXk3Z3c9gd2Il2qwac5Wr01t4PBbgMzCY0gpbR3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798595782;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=dh7c6svRo8B06RY/1JUn3pNDT9W8leM3HRRRxgR6n3w=;
	b=GOF6z22wTSDsm/Sw2Xm34y5iPf99rSllyQGqVZRq7/ZQjCYxozGpl0enVrBgZVVvgt43
	 5zrouV7AVCp1VFLYJA4XnesNLc1f0CergmCG+yXebSn1gnFi6uFJLU//8MsUbiygyd/57
	 W1rx+b2x67bKnfr4A4hLB1GbKt5iUKphX+ge2t0EjEavRWyxUCJ79HY5PoRLTWy6iesq0
	 33yDIBJZWi6siIeR2RDKizVGJZzWqGIPfh6O/Kbq+4VrCSANKhOf9MffoIYa9Mb8kKASB
	 kcfdqh9nomd2yZ5LQFzjfxlqs6kZM9Ra+Lf9llZVDWVH6tTckcObWqpPdzCFgmmgKsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dvHJAigs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40906606A68A;
	Wed, 30 Dec 2026 01:56:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dvHJAigs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EB0771F000DB;
	Wed, 30 Dec 2026 01:56:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798595782;
	bh=dh7c6svRo8B06RY/1JUn3pNDT9W8leM3HRRRxgR6n3w=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dvHJAigsx1Ne7ME5SXx/zFFBvfYz0hfj0GtN5zn7je8t231BKDd3L93IoXMMwdF1d
	 L04lDyW0Qq8io3Hbg1LRqX2M1CQgSLbRf9y8edLHhGHkdDpO/w88l3ZAUyt+qhQdFf
	 IwWz7JXVvFYCyDrK0EyLyU1lIs/Kga4eaqxNL+5Plp0gOU5tzbA3rpSmPCDpVnz112
	 cMjx0vKiriGUmZQxAMU91CDHCabdbrB52eMu5iRugMlrHfsqQmH/tm6fjeZ22RwHay
	 fAD7GQi/g+dloS/yW78cc1MJuze/0xoBYcCuoIZ+RSj0CFeJf4XpYkgKsgIfS8Fz64
	 /lya95nen0leA==
Message-ID: <sashiko-outbox-292241@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net 08/11] net: enetc: honour XDP buffer adjustments on
 XDP_TX
Reply-To: sashiko-reviews@lists.linux.dev
To: wei.fang@oss.nxp.com
Cc: imx@lists.linux.dev, bpf@vger.kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261229020022.2017011-9-wei.fang@oss.nxp.com>
References: <20261229020022.2017011-1-wei.fang@oss.nxp.com>
 <20261229020022.2017011-9-wei.fang@oss.nxp.com>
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
Date: Wed, 30 Dec 2026 01:56:21 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] net: enetc: XDP_TX allows unpadded short frames down to
  ETH_HLEN
--

commit 96430c59bed7f3d9bc2c5141fe159f0598b0349d
Author: Vladimir Oltean <vladimir.oltean@nxp.com>

net: enetc: honour XDP buffer adjustments on XDP_TX

This commit updates enetc_rx_swbd_to_xdp_tx_swbd() to take TX buffer
offsets and lengths from the xdp_buff and its shared info rather than
rx_swbd, and updates enetc_recycle_xdp_tx_buff() to recover the RX buffer
offset from the shifted page_offset.

> diff --git a/drivers/net/ethernet/freescale/enetc/enetc.c b/drivers/net/e=
thernet/freescale/enetc/enetc.c
> index ffb2e492163a0..dafb36f4b3523 100644
> --- a/drivers/net/ethernet/freescale/enetc/enetc.c
> +++ b/drivers/net/ethernet/freescale/enetc/enetc.c

[ ... ]

> @@ -1997,30 +1996,48 @@ static void enetc_build_xdp_buff(struct enetc_bdr=
 *rx_ring, u32 bd_status,
>  }
> =20
>  /* Convert RX buffer descriptors to TX buffer descriptors. These will be
> - * recycled back into the RX ring in enetc_clean_tx_ring.
> + * recycled back into the RX ring in enetc_clean_tx_ring. The data offse=
t and
> + * length of each buffer are taken from the xdp_buff, because the BPF pr=
ogram
> + * may have changed them.
>   */
>  static int enetc_rx_swbd_to_xdp_tx_swbd(struct enetc_tx_swbd *xdp_tx_arr,
>  					struct enetc_bdr *rx_ring,
> +					struct xdp_buff *xdp_buff,
>  					int rx_ring_first, int rx_ring_last)
>  {
> +	struct skb_shared_info *shinfo =3D xdp_get_shared_info_from_buff(xdp_bu=
ff);
>  	int n =3D 0;
> =20
>  	for (; rx_ring_first !=3D rx_ring_last;
>  	     n++, enetc_bdr_idx_inc(rx_ring, &rx_ring_first)) {
>  		struct enetc_rx_swbd *rx_swbd =3D &rx_ring->rx_swbd[rx_ring_first];
>  		struct enetc_tx_swbd *tx_swbd =3D &xdp_tx_arr[n];
> +		unsigned int page_offset, len;
> =20
> -		/* The BPF program may have written to the buffer */
> +		if (n =3D=3D 0) {
> +			page_offset =3D xdp_buff->data -
> +				      page_address(rx_swbd->page);
> +			len =3D xdp_buff->data_end - xdp_buff->data;
> +		} else {
> +			skb_frag_t *frag =3D &shinfo->frags[n - 1];
> +
> +			page_offset =3D skb_frag_off(frag);
> +			len =3D skb_frag_size(frag);
> +		}
> +
> +		/* The BPF program may have written to the buffer, including
> +		 * to the headroom, which was never synced for the CPU.
> +		 */
>  		dma_sync_single_range_for_device(rx_ring->dev, rx_swbd->dma,
> -						 rx_swbd->page_offset,
> -						 rx_swbd->len, rx_swbd->dir);
> +						 page_offset, len,
> +						 rx_swbd->dir);
> =20
>  		/* No need to dma_map, we already have DMA_BIDIRECTIONAL */
>  		tx_swbd->dma =3D rx_swbd->dma;
>  		tx_swbd->dir =3D rx_swbd->dir;
>  		tx_swbd->page =3D rx_swbd->page;
> -		tx_swbd->page_offset =3D rx_swbd->page_offset;
> -		tx_swbd->len =3D rx_swbd->len;
> +		tx_swbd->page_offset =3D page_offset;
> +		tx_swbd->len =3D len;

[Severity: Medium]
Can this enqueue unpadded short frames down to ETH_HLEN into the hardware
TX ring?

An XDP program that trims a packet down to ETH_HLEN with
bpf_xdp_adjust_head() and returns XDP_TX now causes enetc_xdp_tx() ->
enetc_xdp_map_tx_buff() to write the unvalidated short buf_len and frm_len
directly into the TX descriptor without minimum-length checks or padding.

The commit message defers short-frame handling to a separate patch, but no
follow-up fix is included in this series while the patch carries
Fixes: 7ed2bc80074e ("net: enetc: add support for XDP_TX").  Should
short-frame validation or padding be added here or in the same series?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229020022.2017=
011-1-wei.fang@oss.nxp.com?part=3D8
