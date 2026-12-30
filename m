Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798595781;
	b=Feu34J/a3Sp6TaIsPlIma/EM1J9YVSIKUXQojCtnm6UJ75ESpkShfj3sYvQcdp9W8GOz
	 za1dCY1cPFegrs89NRMSt7fMF0PFmaHHG5BQOfWwqbgRQfwsKbU7LzAAJn7Y3+Em+t48i
	 JsXqdIEc5KkDo0dGmBZjjWB8NA0NudM/r1BGoujKydoPj3pkdFyHnSrOYYwREt1stEvG3
	 CaFZxcJtfkoe7ounXchr2fLcTyeydjNYxBWqm5ViSxeglkpA4eruvEsePfr3mkhIlzQnr
	 boxZeM9G2xn+isaBN2s+MFep8Sgl0yn4N0xF7eW3VoXTE2QIhXCeZVWvF59Svt91k6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798595781;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=uSk7tr6XOCNA+atcP9BUfvqcQiLZR87mFlvP99M/YDs=;
	b=a6tc+JsGLIq9PaBMUAVogZrOtqdBS7vn8i6NbudCTXlmNKyElm0FSanST3cX2GwMe7qE
	 tmDI0mpHCiM3T9T3rSxUFNOZlyrpC0lE4tv+Yc+NUJRml/vH3p2ywrNCxnOVzzoB4W0ld
	 /QFe6bfpeSxOUqxsFZwZtHhBUnKAkDLhEIOJ0noIFAQj+lUMiPFQk7OYIpI9tQivcy4+G
	 CNTDw5UJWKpovqcpW7d+JxZZ6Gcl8bcMjWuf+1U3c0NMfJUcat1U82HussiRxir6z0TEO
	 mn9T89901mYpR+p9p277sL9sZODOf2AHQPhQJJtBOyJNoylPqvdtALxsX+Gt2ZN9g8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JkJd9nOi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B92B606A6A1;
	Wed, 30 Dec 2026 01:56:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JkJd9nOi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 530D11F000DB;
	Wed, 30 Dec 2026 01:56:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798595781;
	bh=uSk7tr6XOCNA+atcP9BUfvqcQiLZR87mFlvP99M/YDs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JkJd9nOiZPuvQXgGRysDaJpi8mOvxQ3vJwXMd7au/L2NEuMCaWyo1d80jxTqDXIKO
	 dsfLzoppcsB5iTzan4hP8ITKOPea7EoFA5mj/JTZiQ5Zhb9EcqoxVrSk1OFSvQDXVz
	 vN6eX5jYT1mX8B+7A+9cesvBRTj49R86pux3QT7yCHdUBLuW0t27S/+fknnMbEmIhm
	 mMiwvXGjcayS0WLOtfmwsKvZsTl8uTqN0iZ1o4aTFQJmHC4VtQ8ZQLzJix6n5FzDe/
	 4jxS73xHia+/GhKwAi6RLG6FbvCQbxyUE3UhTqE9PoK5600pJ4lam0y3Hma+yO90Ws
	 82MNn/AKIQEsQ==
Message-ID: <sashiko-outbox-292240@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net 07/11] net: enetc: sync XDP_TX buffers for the
 device
Reply-To: sashiko-reviews@lists.linux.dev
To: wei.fang@oss.nxp.com
Cc: imx@lists.linux.dev, bpf@vger.kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261229020022.2017011-8-wei.fang@oss.nxp.com>
References: <20261229020022.2017011-1-wei.fang@oss.nxp.com>
 <20261229020022.2017011-8-wei.fang@oss.nxp.com>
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
Date: Wed, 30 Dec 2026 01:56:20 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] net: enetc: double DMA sync on XDP_TX drops when TX ring is full
--

commit e3692b2f9a8fcd897cd2479fedad1640d983f859
Author: Vladimir Oltean <vladimir.oltean@nxp.com>

net: enetc: sync XDP_TX buffers for the device

This commit adds a dma_sync_single_range_for_device() call in
enetc_rx_swbd_to_xdp_tx_swbd() so that BPF writes to XDP_TX buffers are
flushed for the device on non-coherent platforms.

> diff --git a/drivers/net/ethernet/freescale/enetc/enetc.c b/drivers/net/e=
thernet/freescale/enetc/enetc.c
> index 60480ae0d7799..ffb2e492163a0 100644
> --- a/drivers/net/ethernet/freescale/enetc/enetc.c
> +++ b/drivers/net/ethernet/freescale/enetc/enetc.c
> @@ -2010,6 +2010,11 @@ static int enetc_rx_swbd_to_xdp_tx_swbd(struct ene=
tc_tx_swbd *xdp_tx_arr,
>  		struct enetc_rx_swbd *rx_swbd =3D &rx_ring->rx_swbd[rx_ring_first];
>  		struct enetc_tx_swbd *tx_swbd =3D &xdp_tx_arr[n];
> =20
> +		/* The BPF program may have written to the buffer */
> +		dma_sync_single_range_for_device(rx_ring->dev, rx_swbd->dma,
> +						 rx_swbd->page_offset,
> +						 rx_swbd->len, rx_swbd->dir);

[Severity: Low]
Does this cause a double DMA sync when the TX ring is full?

enetc_clean_rx_ring_xdp() calls enetc_rx_swbd_to_xdp_tx_swbd() before
enetc_xdp_tx() checks ring space.  When enetc_xdp_tx() returns false,
enetc_xdp_drop() -> enetc_put_rx_buff() calls
dma_sync_single_range_for_device() again on the same buffer.

On non-coherent platforms, every XDP_TX drop during TX saturation pays
two cache maintenance syncs per BD.  Moving the sync into enetc_xdp_tx()
after the space check would avoid the extra sync on dropped packets.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229020022.2017=
011-1-wei.fang@oss.nxp.com?part=3D7
