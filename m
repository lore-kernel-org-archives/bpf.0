Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797534217;
	b=C26n1H5A2zUztU0qb349OEGJHYHFbzMnjlZHoTqovN/axtB7qxt1LZHa8UPJObJW1AXM
	 Ue6U3h7Z17wbN7IM9KlK5t62TyzOBuPgUht2DHl0WZhIOSH9rNXHlNA51c+XyXlG7eRFZ
	 VY6APfVZQR9cBpAvjrsZNkaKpGdGZXYdYnoQ/hWl4qXv+AWRRgShuD3KH8xhtZlEACu0B
	 Rru3l2Ctb1CHsOw/O1LnVPqcQeDHwc3wrE6h7L8kzg6pPp0O8QtAhUbLXc7VejexvoVVx
	 3LDbWYWvSFOR50+zJEccB1qxSM0EsxuSTZbD/ZZRMxLnXoYd0/7Vghg42V3EEj9EQjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797534217;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ad8pffF2f8l0cqy5G8kjVY3/nlS59dlc5BFuHbcOWNI=;
	b=Srky2TpFOI4JnQg0skpbksHPLbOrH48xiIXMvcxYkanZg2VY6YE5aBDnt884DpkYkPNZ
	 airlxBFp5jr933w9XfC46ap/7fSW+qs+R0e8Gez8pzihOA8Pmg5APPPV2uX6DuhiZ/Z5Y
	 DBwRJDdARQyloX0Ei4heXtEkMMNlMl595MHQWeUpFPXIhhebyFwRqoDEzEv5TrdaRt0xL
	 Xj40hVjof0uoOHaNlo+ukWRnwIuFk9+QLzUyt4B08hvOc/xieWiDCf1ECGZ+KslAqRJka
	 bsDe8oNPAB2/hCyBOKSlTng1IfqSxJLUd8kafClzKMyTRYcGX7/+8466ctmYWLa7P0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QYyc3VQP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6E43606A31D
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 19:03:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QYyc3VQP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 49A0A1F000D9;
	Thu, 17 Dec 2026 19:03:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797534217;
	bh=ad8pffF2f8l0cqy5G8kjVY3/nlS59dlc5BFuHbcOWNI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QYyc3VQPlYNtb1Lb5nRxp1+fil8AfPybb9waURefQS0nZGC0r3TjOd1lpNOb+fhKJ
	 FtcQYi9xYa0uaeP/zu2+W9yVo2tak2Q15ytdBUJmT4HR1RaVgtrxLIqPE0tWuX7bbz
	 GzY+jLWbpJvOTBV8vrNmiVakgbUv8G+1CHsExA4uYZvn6xNNrWCj/r5Dp8JU7RZrDp
	 q6GhBf1bavgQV5D2TV/YZyyZUqznnOHsPhyiwRTXY0lsGvsL9EHUd8nQSFnXSp+D2q
	 JNAVW+FLEOXE87JfrLvjITEYQ4ju+oEHRHZSjfxASn4r4pboaVfoJjjzoprgrh1Be8
	 fa8hxE6CMpRsQ==
Message-ID: <sashiko-outbox-275979@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH iwl-net] ice: set the Rx buffer length of AF_XDP rings
Reply-To: sashiko-reviews@lists.linux.dev
To: "Graeme Smecher" <gsmecher@t0.technology>, intel-wired-lan@lists.osuosl.org
Cc: bpf@vger.kernel.org
In-Reply-To: <20261217184937.29985-2-gsmecher@t0.technology>
References: <20261217184937.29985-2-gsmecher@t0.technology>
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
Date: Thu, 17 Dec 2026 19:03:36 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ice: uncapped XSK rx_buf_len overflows 7-bit rlan_ctx.dbuf on
  large pages
--

commit 14512a35c49b33dfd80e47afa28184860810eef9
Author: Graeme Smecher <gsmecher@t0.technology>

ice: set the Rx buffer length of AF_XDP rings

This patch sets ring->rx_buf_len from xsk_pool_get_rx_frame_size() in
ice_vsi_cfg_rxq() when an Rx ring is configured with an XSK buffer pool.

> diff --git a/drivers/net/ethernet/intel/ice/ice_base.c b/drivers/net/ethe=
rnet/intel/ice/ice_base.c
> index 3c44e112acf96..d4cf021e0fa20 100644
> --- a/drivers/net/ethernet/intel/ice/ice_base.c
> +++ b/drivers/net/ethernet/intel/ice/ice_base.c
> @@ -673,6 +673,9 @@ static int ice_vsi_cfg_rxq(struct ice_rx_ring *ring)
>  		if (ring->xsk_pool) {
>  			u32 frag_size =3D
>  				xsk_pool_get_rx_frag_step(ring->xsk_pool);
> +
> +			ring->rx_buf_len =3D
> +				xsk_pool_get_rx_frame_size(ring->xsk_pool);
>  			err =3D __xdp_rxq_info_reg(&ring->xdp_rxq, ring->netdev,
>  						 ring->q_index,
>  						 ring->q_vector->napi.napi_id,

[Severity: Medium]
Can this overflow the 7-bit rlan_ctx.dbuf field on kernels with 64KB pages?

xdp_umem_reg() allows chunk sizes up to PAGE_SIZE, so on 64KB-page kernels
xsk_pool_get_rx_frame_size() can return 16384 or more (e.g. 32512 for a
32KB chunk).  ice_setup_rx_ctx() divides ring->rx_buf_len by 128 into u8
rlan_ctx.dbuf, which ice_pack_rxq_ctx() packs into a 7-bit field (max 127).

Values of 16384 or larger trigger a WARN() in __pack() and truncate the
programmed buffer size, and at 32768 the u8 rlan_ctx.dbuf silently wraps
to 0 while rlan_ctx.rxmax stays 9728.

Clamping ring->rx_buf_len to LIBIE_MAX_RX_BUF_LEN, matching
ice_rxq_pp_create(), avoids both the bitfield overflow and exceeding the
hardware single-descriptor limit.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217184937.2998=
5-2-gsmecher@t0.technology?part=3D1
