Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798595783;
	b=LBsD3vSxTtEeuL6uxfjYgQ9pgKhOTFPvKaLElF0FmBAehAwIRP7918GPfVC2y8WoFSz0
	 MuP1uB4684z2AgLEXsm0l6IGSlB4RKX9+a/cZtAvJnuv1vg6Y1MwwyetYJUZkDuqkl9r2
	 SmrFbQyZMzf+ZNAAYCMnkWt1zJE8d71dk3zsXXnsyCWXzBDFmILcOAWqv+2j5c8y7bP6j
	 RSUGvL/RaZZvhOPcvNbG/VMBgbCsG7LS/ZtEYJhCDDWa6Nb5BnNmA3wYwV/NNpK66g0Qu
	 ir5C6H8JIPtm/ZBHy+C1hmEHuFLYnwZkDaa6AjHUqyS0Oief8yBmhZELUrfuztZdd1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798595783;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=sAnvYDfuEhyaaXi50XrH4iCKe4iAk42GEypQgqKpbCw=;
	b=EgcDGO3ZdJttUDgVP38TUFuMHcAw7dO/1z9++XPiK2BbwnoWv1Im7GPmDhj4nmzBg5hc
	 yx9tnlGkoDEMh9z81i+V/T30nfZ0ahxO+tXc9TFwo5zW3G09B3nTruMHL0IRS9N6+GWNW
	 UfPO7y73YHzm4+fFPswzZLydX9YgUST51zzRxlFWEYhmwv+YYqhNhbAt4yZFDcYCCw/DZ
	 /AZpBokUbgJHhG4fNwRH4CMHXPaKBVvj5k0FVlXthLveNBzjrVZM0Z8YzNZ1LQFHf4moA
	 H9Y9NbIrxkb4esxwpC9xN9Oi4R+gddeT+yDw6G3l/iDxB446i9mh4vzUMXKXPt+R/mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DBO2RsW1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AC44606A6AF;
	Wed, 30 Dec 2026 01:56:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DBO2RsW1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3FDCC1F000D9;
	Wed, 30 Dec 2026 01:56:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798595783;
	bh=sAnvYDfuEhyaaXi50XrH4iCKe4iAk42GEypQgqKpbCw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DBO2RsW17BZt608W6It3Qwnz4zhcBd4f0VpL/5haFzXdBQnI8hZLJzEttA1Lwi6J5
	 AasXWginoK26Gxgpt2FVhTK1IV9fbyIbf3fH9hEgRBKM7h6SGSlDKfhI8TB4gFpzsQ
	 JPK+agQo2QeT9IifagerPsMrSVwU24gcM91sLOBiaF2K1sfkjnBeVZyUaZjiSNEee7
	 F+mQ2UB5rQ1cXfrz1SRGiplmM58ACJ3trHRvWeg0LEU/lai8YfWd4q0MFO+jYZYYZp
	 /SPuQ+PhULC4tD4QQPQo/3lsr8b6Mae5iRx4NBfoNagxXaH/9L3d7M2nhiS5puJGn9
	 VhHjpOnAVe5yw==
Message-ID: <sashiko-outbox-292244@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net 11/11] net: enetc: forget XDP frags released by the
 BPF program
Reply-To: sashiko-reviews@lists.linux.dev
To: wei.fang@oss.nxp.com
Cc: imx@lists.linux.dev, bpf@vger.kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261229020022.2017011-12-wei.fang@oss.nxp.com>
References: <20261229020022.2017011-1-wei.fang@oss.nxp.com>
 <20261229020022.2017011-12-wei.fang@oss.nxp.com>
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
Date: Wed, 30 Dec 2026 01:56:22 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] net: enetc: per-frag atomic page refcount ops on 1500B XDP
  frames
- [Low] net: enetc: enetc_xdp_put_frags() unmaps and frees reusable
  pages
--

commit f7340a3902a8d4ab03f06af9f6636a74ffe5d41c
Author: Vladimir Oltean <vladimir.oltean@nxp.com>

net: enetc: forget XDP frags released by the BPF program

This commit takes a temporary extra page reference on fragment buffers
before running an XDP program so fragments released by BPF helpers stay
alive until the RX ring unmaps and forgets them.

> diff --git a/drivers/net/ethernet/freescale/enetc/enetc.c b/drivers/net/e=
thernet/freescale/enetc/enetc.c
> index f71ca8e7612b7..55253b3935bed 100644
> --- a/drivers/net/ethernet/freescale/enetc/enetc.c
> +++ b/drivers/net/ethernet/freescale/enetc/enetc.c

[ ... ]

> +static void enetc_xdp_put_frags(struct enetc_bdr *rx_ring,
> +				struct xdp_buff *xdp_buff, int rx_ring_first,
> +				int rx_ring_last)
> +{
> +	struct skb_shared_info *shinfo =3D xdp_get_shared_info_from_buff(xdp_bu=
ff);
> +	int f =3D 0, nr_frags =3D enetc_xdp_buff_nr_frags(xdp_buff);
> +
> +	/* Skip the head buffer */
> +	enetc_bdr_idx_inc(rx_ring, &rx_ring_first);
> +
> +	while (rx_ring_first !=3D rx_ring_last) {
> +		struct enetc_rx_swbd *rx_swbd =3D &rx_ring->rx_swbd[rx_ring_first];
> +
> +		if (f < nr_frags &&
> +		    skb_frag_page(&shinfo->frags[f]) =3D=3D rx_swbd->page) {
> +			page_ref_dec(rx_swbd->page);
> +			f++;
> +		} else {
> +			/* The other half of the page may be owned by the stack */
> +			dma_unmap_page_attrs(rx_ring->dev, rx_swbd->dma,
> +					     PAGE_SIZE, rx_swbd->dir,
> +					     DMA_ATTR_SKIP_CPU_SYNC);
> +			put_page(rx_swbd->page);
> +			rx_swbd->page =3D NULL;
> +		}
> +
> +		enetc_bdr_idx_inc(rx_ring, &rx_ring_first);
> +	}
> +}

[Severity: Low]
Can enetc_xdp_put_frags() reuse the page instead of unconditionally
unmapping and freeing it when enetc_page_reusable(rx_swbd->page) is true?

When the other half of the page is not held by the stack, __xdp_return()
only drops the temporary reference from enetc_xdp_get_frags(), leaving
page_ref_count(rx_swbd->page) =3D=3D 1 with the page still DMA-mapped.

Clearing rx_swbd->page forces enetc_refill_rx_ring() to allocate and
DMA-map a fresh page via enetc_new_page() for every released fragment.
Recycling reusable pages via enetc_put_rx_buff() would keep them on the
reuse path.

[ ... ]

> @@ -2131,8 +2215,15 @@ static int enetc_clean_rx_ring_xdp(struct enetc_bd=
r *rx_ring,
>  			rx_byte_cnt +=3D VLAN_HLEN;
>  		rx_byte_cnt +=3D xdp_get_buff_len(&xdp_buff);
> =20
> +		nr_frags =3D enetc_xdp_buff_nr_frags(&xdp_buff);
> +		if (unlikely(nr_frags))
> +			enetc_xdp_get_frags(rx_ring, orig_i, i);
> +
>  		xdp_act =3D bpf_prog_run_xdp(prog, &xdp_buff);
> =20
> +		if (unlikely(nr_frags))
> +			enetc_xdp_put_frags(rx_ring, &xdp_buff, orig_i, i);

[Severity: Medium]
Does taking and dropping a temporary page reference per fragment in
enetc_xdp_get_frags() and enetc_xdp_put_frags() introduce a hot-path
performance regression for standard 1500-byte MTU frames?

On 4 KB-page kernels, ENETC_RXB_DMA_SIZE_XDP is at most 1472 bytes, so
every full-size 1500-byte Ethernet frame is multi-buffer and hits both
page_ref_inc() and page_ref_dec() even when the BPF program never releases
fragments.

This turns XDP_DROP and XDP_TX from zero-atomic-op paths into per-packet
atomic refcount RMW paths and increases struct page cacheline bouncing on
half-page flipped frames.  Amortizing page refcount updates with a bulk
bias (as i40e does) or moving to page_pool would avoid per-packet atomics.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229020022.2017=
011-1-wei.fang@oss.nxp.com?part=3D11
