Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798595780;
	b=Psnd6R4GpbAIG4jMYy1j47GIukkCyAtkXVihN6PucJCuK2TOnnSMmDLOGERi5jwmVZdP
	 nahkOf/uC3aVAo6lLcc/0ItCLQlNTRJX0Jp5i5PxK+pjdv2daIkCTG77bEaLHYVxgGAfS
	 +EUpjk6fPy5Zb9E/nDUg4Gc9PHEGQgGZVlDO2xj/7K3JT/D6Ck6fRCPPqvDlD4HR8r36J
	 Qkb7YQQ2JklhL5VdnQETNTJXBQfX/qgQODZnzPFzC4kVYBu2z5WxDXvNHWUjmADtL2E4W
	 gpeMzs11VUD5B+9xv5qKfsR/gGCPpFwnr5AeEojNOoiyc3IoFpGTQCFgfhZIvA2W7gA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798595780;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=jTIFKAjUuEFZqpA/AfZOM35m6LL3FtEeYY8gRNgEb60=;
	b=WKIDWguykNZmxCCRVOK9Hl9+6YQeyes3cb4hYwsIPltX0iJlnGVuFM3ckkVoJ8q3KWwA
	 vcsEFF0UcAOjABKt1htkBrG6zifU8zeou5QI/7TmnuaoaOWMAgh2+RaFu1D7Dp9jvpDTe
	 ypdVCJYLxioydW63xHSIAVNbvYiyq6sNIhSyM+ZGfe8QXUPS+H6ZBHjw07B2nIBPp/0G4
	 T8CFj6EdVy1AH+foZqByYe6gAoHTwEgoZfsFsXc30v/3jw2gRKTjMlcQxYxxXctkp1BIs
	 Nh36DOHdL82QlPa4TKmBBXKXTmQZfg24Dnqq2yug6YjhlQT5XmiSKkzSzFiQQQOX0Ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YFJWWeMc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7210A606A685;
	Wed, 30 Dec 2026 01:56:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YFJWWeMc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 10E251F000DB;
	Wed, 30 Dec 2026 01:56:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798595780;
	bh=jTIFKAjUuEFZqpA/AfZOM35m6LL3FtEeYY8gRNgEb60=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YFJWWeMc8ugp4BYJaE92afhsHg1fCiN+xK4zBtCYwhpt1b0e84dq//bw72WrnMqk5
	 se3HFcV0kKaD8V0/ciwEo72Srios7oVB+IdaXmub6SoPbf8oRCVc596Rr4qVOKTwSY
	 E40IrmTRBy3c6JBLCaP7U/KT7jhTRCazO4OGEEhxtXXby6Chr+VwzLCez1aq15IIhX
	 jBbWoxWdQQFKNQOBD1U/bNcRLPRoeBVj08/t3lRoEkFISXISNKSXWXE+rMCxAf3LDV
	 /gUEATFmK/FW8m5TtMR1K0+iWrBS5SOZqM9Pnd16w+Seq656RZUqvwsPCk57DqrXTJ
	 Q+SK87ROX9zgw==
Message-ID: <sashiko-outbox-292235@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net 02/11] net: enetc: consistently track dropped frames
 in enetc_xdp_xmit()
Reply-To: sashiko-reviews@lists.linux.dev
To: wei.fang@oss.nxp.com
Cc: imx@lists.linux.dev, bpf@vger.kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261229020022.2017011-3-wei.fang@oss.nxp.com>
References: <20261229020022.2017011-1-wei.fang@oss.nxp.com>
 <20261229020022.2017011-3-wei.fang@oss.nxp.com>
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
Date: Wed, 30 Dec 2026 01:56:19 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] net: enetc: per-frame atomic_long_inc() on xdp_tx_drops in
  NAPI loop
- [Low] net: enetc: unconditional zero-add atomic_long_add() in
  enetc_xdp_xmit()
- [Low] net: enetc: 32-bit sign extension of xdp_tx stats in
  enetc_get_ethtool_stats()
It also noticed 1 related pre-existing issue this patch does not
introduce:
- [High] net: enetc: always-false flush condition in enetc_xdp_xmit()
  [1]
--

commit 46f8c620d7b0e77eef3e3990540029c2101793b0
Author: Vladimir Oltean <vladimir.oltean@nxp.com>

net: enetc: consistently track dropped frames in enetc_xdp_xmit()

This commit updates enetc_xdp_xmit() to count all dropped frames in the
remainder of a batch, including when the interface is down or frame
preparation fails, and converts xdp_tx and xdp_tx_drops to atomic_long_t
to avoid lost updates between XDP_TX and enetc_xdp_xmit().

> diff --git a/drivers/net/ethernet/freescale/enetc/enetc.c b/drivers/net/e=
thernet/freescale/enetc/enetc.c
> index d3f97c5d6887c..c6b654ca2ff4c 100644
> --- a/drivers/net/ethernet/freescale/enetc/enetc.c
> +++ b/drivers/net/ethernet/freescale/enetc/enetc.c
> @@ -1873,15 +1873,18 @@ int enetc_xdp_xmit(struct net_device *ndev, int n=
um_frames,
>  	struct enetc_bdr *tx_ring;
>  	int xdp_tx_bd_cnt, i, k;
>  	int xdp_tx_frm_cnt =3D 0;
> +	int err =3D 0;
> +
> +	tx_ring =3D priv->xdp_tx_ring[smp_processor_id()];
> =20
>  	if (unlikely(test_bit(ENETC_TX_DOWN, &priv->flags) ||
> -		     !netif_carrier_ok(ndev)))
> -		return -ENETDOWN;
> +		     !netif_carrier_ok(ndev))) {
> +		err =3D -ENETDOWN;
> +		goto out;
> +	}

[ ... ]

> @@ -1912,11 +1914,15 @@ int enetc_xdp_xmit(struct net_device *ndev, int n=
um_frames,
>  	if (unlikely((flags & XDP_XMIT_FLUSH) || k !=3D xdp_tx_frm_cnt))
>  		enetc_update_tx_ring_tail(tx_ring);

[Severity: High]
This problem wasn't introduced by this patch, but is the fallback flush
check [1] k !=3D xdp_tx_frm_cnt always false?

In the loop above, k and xdp_tx_frm_cnt advance in lockstep and any
failure exits via break before xdp_tx_frm_cnt++, so k =3D=3D xdp_tx_frm_cnt
always holds on exit.  When a batch fails partway through without
XDP_XMIT_FLUSH set, already-enqueued frames are never flushed to the
hardware TX ring, leaving those xdp_frame buffers leaked.  Checking
num_frames !=3D xdp_tx_frm_cnt instead would flush the partial batch.

> =20
> -	tx_ring->stats.xdp_tx +=3D xdp_tx_frm_cnt;
> -
>  	enetc_unlock_mdio();
> =20
> -	return xdp_tx_frm_cnt;
> +out:
> +	atomic_long_add(xdp_tx_frm_cnt, &tx_ring->stats.xdp_tx);
> +	if (unlikely(num_frames > xdp_tx_frm_cnt))
> +		atomic_long_add(num_frames - xdp_tx_frm_cnt,
> +				&tx_ring->stats.xdp_tx_drops);
> +
> +	return err ?: xdp_tx_frm_cnt;
>  }

[Severity: Low]
Can atomic_long_add(xdp_tx_frm_cnt, &tx_ring->stats.xdp_tx) be skipped
when xdp_tx_frm_cnt is zero?

On -ENETDOWN or when the first frame in a batch fails, this issues an
unnecessary hardware atomic RMW adding zero right before the atomic add
to xdp_tx_drops.  Guarding it with if (likely(xdp_tx_frm_cnt)) avoids
the extra atomic operation and matches enetc_clean_rx_ring_xdp().

[ ... ]

> @@ -2129,7 +2135,7 @@ static int enetc_clean_rx_ring_xdp(struct enetc_bdr=
 *rx_ring,
>  			tx_ring =3D priv->xdp_tx_ring[rx_ring->index];
>  			if (unlikely(test_bit(ENETC_TX_DOWN, &priv->flags))) {
>  				enetc_xdp_drop(rx_ring, orig_i, i);
> -				tx_ring->stats.xdp_tx_drops++;
> +				atomic_long_inc(&tx_ring->stats.xdp_tx_drops);
>  				break;
>  			}
> =20
> @@ -2139,9 +2145,8 @@ static int enetc_clean_rx_ring_xdp(struct enetc_bdr=
 *rx_ring,
> =20
>  			if (!enetc_xdp_tx(tx_ring, xdp_tx_arr, xdp_tx_bd_cnt)) {
>  				enetc_xdp_drop(rx_ring, orig_i, i);
> -				tx_ring->stats.xdp_tx_drops++;
> +				atomic_long_inc(&tx_ring->stats.xdp_tx_drops);
>  			} else {
> -				tx_ring->stats.xdp_tx++;
>  				rx_ring->xdp.xdp_tx_in_flight +=3D xdp_tx_bd_cnt;
>  				xdp_tx_frm_cnt++;

[Severity: Medium]
Does calling atomic_long_inc(&tx_ring->stats.xdp_tx_drops) inside the
NAPI RX loop add unnecessary atomic overhead under congestion?

When the XDP TX ring is full, enetc_clean_rx_ring_xdp() can execute up
to budget (64) hardware atomic RMWs per poll on the same cacheline as
stats.xdp_tx, stats.packets, and stats.bytes, amplifying contention with
TX completion and concurrent enetc_xdp_xmit().  Accumulating drops in a
local counter and updating stats.xdp_tx_drops once after the loop, as is
done for xdp_tx, avoids per-frame atomics.

[ ... ]

> diff --git a/drivers/net/ethernet/freescale/enetc/enetc_ethtool.c b/drive=
rs/net/ethernet/freescale/enetc/enetc_ethtool.c
> index e9d385fd09294..0b26ade8ba80a 100644
> --- a/drivers/net/ethernet/freescale/enetc/enetc_ethtool.c
> +++ b/drivers/net/ethernet/freescale/enetc/enetc_ethtool.c
> @@ -407,8 +407,8 @@ static void enetc_get_ethtool_stats(struct net_device=
 *ndev,
> =20
>  	for (i =3D 0; i < priv->num_tx_rings; i++) {
>  		data[o++] =3D priv->tx_ring[i]->stats.packets;
> -		data[o++] =3D priv->tx_ring[i]->stats.xdp_tx;
> -		data[o++] =3D priv->tx_ring[i]->stats.xdp_tx_drops;
> +		data[o++] =3D atomic_long_read(&priv->tx_ring[i]->stats.xdp_tx);
> +		data[o++] =3D atomic_long_read(&priv->tx_ring[i]->stats.xdp_tx_drops);
>  		data[o++] =3D priv->tx_ring[i]->stats.win_drop;
>  	}

[Severity: Low]
Will assigning atomic_long_read() directly to u64 data[o++] sign-extend
these counters on 32-bit kernels?

atomic_long_read() returns a signed long, so once xdp_tx or xdp_tx_drops
reaches 2^31 on a 32-bit build, implicit conversion to u64 sign-extends
bit 31 into the upper 32 bits (reporting 0xffffffff80000000 instead of
0x0000000080000000).  Casting to (unsigned long) or using atomic64_t
avoids the sign extension.

[1] https://sashiko.dev/#/bug/linux-2edc0971-dd96-49d9-b4dc-3c9d9a1ac872

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229020022.2017=
011-1-wei.fang@oss.nxp.com?part=3D2
