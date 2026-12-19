Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797674796;
	b=PAfeb2imGb6nCSe+EzFAVRsykNLLhn4iGvQFbhbgBLHyG9OCDmvMmPpazSKVkRenYdG2
	 zVsVKpeobI80qcZ4ek3JerEdw/WawkEoNTOzfFdsaXiMJuIsGiB/iai3s81fSa5IeziqT
	 03PLWy4lj9EcMNuEH6DoWv1T1pz3In0gJnBUQaaMgBQB7cS6FAJVCQF2ph14MwjKSb8DT
	 WBVATUHlyjo1jGa+CvgQXli574qUY2BIEpsCj4NozStxzpTwREWmhBWOs7TU31qJseOX4
	 tkN0vKC8C2IKTfP03ex1zoAA0Xkb3pwqRJx9YIYuWVLNoTf57mDI5v7v1l5UxltcEBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797674796;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Y4sWznXz4YVbfbVSSHukCBy+ZJrkSrnDbY1JBpol/mQ=;
	b=QZu0glx3KQ0ElfGvXDwyuVuKfCwnd92+VYxo3fl3PPtQ5WnKEgtRyCsIc31Ar4kkLLUn
	 Bjoeei920VLfFCx0wiI742ArXueAwJXqJuid4vQW2O3/Hmm9D0f8MhMjPpkdsDUbe8P89
	 wmszrUIJN3SHi+3IqcguhEuDJnPit6eyymS4QlKdZnSvvEZjZmXiSFwK/KlPLpXkS0WyH
	 hc+asOqcYtVutkLzzQ6pualy/b1qPlVMdab8tg7nIVVezkxoHlQudSkbN7WialVbfN4OY
	 I2dW5N1q21p6NVMMkE/2LuYlf0I+VMuu0HR33m1TZr/SAh+5OURISo2vC5IjOhDVCIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TqJK+iJF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3F2F606A32F
	for <bpf@vger.kernel.org>; Sat, 19 Dec 2026 10:06:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TqJK+iJF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6DB901F000DE;
	Sat, 19 Dec 2026 10:06:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797674796;
	bh=Y4sWznXz4YVbfbVSSHukCBy+ZJrkSrnDbY1JBpol/mQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TqJK+iJF+tXlPdsxy/m3BEQixJvbIms36Yfch8KOz6m2xJeijanFe8wHO/DLp7ykW
	 ZP95cApkGfgSsYDV08RwGBsrkvStKhFXswKAe/JwRRayycxWIXuQynxUALgmne+ctH
	 brnz6OHZj5MHErXBYmfn3iDxKfkW7b0EAcyZ78HMDEeUUkmCbMx0bY7ceT/UTLv9B6
	 ZLWvY4o5bv47dDo240Cz35X2qZKFwG16K3gRrrkssRaZ9YjcC0URwl7L4+2XVvQweM
	 Bz31MsW72JxR1+UIwA9Q3ctE7gucrozcOC8ju+E2ZjDqY9HojkGyfQRWvB86KZVyzz
	 rFtGiSJS5yffA==
Message-ID: <sashiko-outbox-279323@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v16 5/5] net: stmmac: rework stmmac_rx to
 support XDP rx multi-buff
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lorenzo Bianconi" <lorenzo.bianconi@oss.qualcomm.com>
Cc: bpf@vger.kernel.org
In-Reply-To: <20261218-stmmac-rx-mb-v16-5-7b4c8bcc18c3@oss.qualcomm.com>
References: <20261218-stmmac-rx-mb-v16-0-7b4c8bcc18c3@oss.qualcomm.com>
 <20261218-stmmac-rx-mb-v16-5-7b4c8bcc18c3@oss.qualcomm.com>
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
Date: Sat, 19 Dec 2026 10:06:36 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] net: stmmac: missing TX descriptor length validation in
  stmmac_xdp_xmit_xdpf()
--

commit 0a2642cb217086f09d6b3c1d5cbdb44096b4ab6d
Author: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>

net: stmmac: rework stmmac_rx to support XDP rx multi-buff

This commit reworks stmmac_rx() to accumulate all descriptors of a frame
in an xdp_buff before running the XDP program and building the skb with
xdp_build_skb_from_buff(), enabling XDP multi-buffer receive support.

> diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/=
net/ethernet/stmicro/stmmac/stmmac_main.c
> index 602fbc6e3e578..e968e07777624 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c

[ ... ]

> @@ -2352,6 +2350,10 @@ static int __alloc_dma_rx_desc_resources(struct st=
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
> @@ -2363,7 +2365,8 @@ static int __alloc_dma_rx_desc_resources(struct stm=
mac_priv *priv,
>  	else
>  		napi_id =3D ch->rx_napi.napi_id;
> =20
> -	ret =3D xdp_rxq_info_reg(&rx_q->xdp_rxq, priv->dev, queue, napi_id);
> +	ret =3D __xdp_rxq_info_reg(&rx_q->xdp_rxq, priv->dev, queue, napi_id,
> +				 rx_q->napi_skb_frag_size);
>  	if (ret) {
>  		netdev_err(priv->dev, "Failed to register xdp rxq info\n");
>  		goto err_free_dma;

[Severity: Medium]
As reported by Willem de Bruijn on v14 [1], can registering
rx_q->napi_skb_frag_size uncapped allow XDP_TX to overflow hardware TX
descriptor length fields in stmmac_xdp_xmit_xdpf()?

Because stmmac_rx() attaches buf->sec_page at offset 0,
bpf_xdp_adjust_tail() can grow it to the full frag_size (16384 bytes on
16K-page kernels).  On XDP_TX, stmmac_xdp_xmit_xdpf() passes segment and
total lengths to stmmac_prepare_tx_desc() without bounds checks.

On GMAC4 and XGMAC cores, dwmac4_rd_prepare_tx_desc() and
dwxgmac2_prepare_tx_desc() mask segment length to 14 bits (wrapping
16384 to 0) and total frame length to 15 bits (max 32767), causing
truncated frames or TX DMA errors.

On legacy normal or enhanced descriptor cores in ring mode, segments
over 2047 or 4096 bytes also program BUFFER2_SIZE even though
stmmac_xdp_xmit_xdpf() never sets des3, causing DMA reads from address 0
or stale des3 addresses.

[1] https://lore.kernel.org/r/willemb.2f46da59961e7@google.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-stmmac-rx-=
mb-v16-0-7b4c8bcc18c3@oss.qualcomm.com?part=3D5
