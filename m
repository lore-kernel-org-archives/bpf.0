Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796202811;
	b=vGP+/EX6l+zaJYtCYjap63jwyMPVkBmBqpwBM+d30vx8Ww4QnMCuBI0SJJSKqi/w7wHb
	 PInXTF1xuu6QPMJbqUa7yH5/WBic4mY/acjHv0Ak2Ea8l1fgrtGnta2mZp7SIGkiazaQO
	 m1pUG8rTRAkJESg01Wdwv0vGbTIy4eYxR6eaLa5jMtaeN4GGng6fdJtQevQozMOAN5XyG
	 xE1ePiEy0P5BTuvumHCm5h1IfZZG7EYlf/aqeHDT+UTCaxxiu30hLKeXk37o3+ksL5AFF
	 tbKhXjtwxP4BHFjJM0r2D1ANQUdSSAdycergcgktcAC1Q/jmzbdSW0Q/UHNj0KWozJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796202811;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=xecblcuC48nN3M+Lx+PTZ0eWAWYcO9PhzVt9/3dDn2Q=;
	b=GskZWfNtIzQMxQGdLHNLDx1PdPcp3U4ordVPgKRp3ay9LJd2DbxZkm9iS3XbcIaXcRGX
	 f3eXlL+n2YKIznJNQiLsO0WjpH5T1+PYykrzM5SwTTAJBCElmbt4osPViYfZPnhe0gn1w
	 Vs2XL7nXcRxEFgg81OjI0yI3e+LWPaBbUFSJSERYklvknbV26Qz34mijnhY8hh/A7gGEo
	 1ymaiuCeonuVJ/oNBJDSvBrUEkAqXOYDEZlaH2fFHPpjABgSiYJoOj9AZ4tCG/QlMn4w9
	 aymamkaggVWnB6Fh1R8jOEhJXQ2bZyedq+DCSLPsD5HEiItgGM5Bz3I2k4qc6vpl5ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kh+ZEWdT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97A45606A323;
	Wed,  2 Dec 2026 09:13:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kh+ZEWdT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9DD241F00930;
	Wed,  2 Dec 2026 09:13:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796202810;
	bh=xecblcuC48nN3M+Lx+PTZ0eWAWYcO9PhzVt9/3dDn2Q=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kh+ZEWdTmxlj2/EkqZehK65h0RC4xV5zV10UkA5BMWI6sHIXElK8YDsJN2goLzBPn
	 R/AxcJPHdc8q2+ntFXR9Xpj0W+DvFvd67bNLcshvyoAdjbVjzi5ZFx41NkWkY7blXt
	 /+97OaB6q+Lam7iCHqmf4VTAyrPgZ0IFmMlwa3mTTR6mS6Xczdr6ure5r+o8Ze9dsy
	 5tFizwFqMkBz9HDkIz35sffwNvcjPPI4auNd3Too55pIcISJlZMw1LkUMziPIsLTjE
	 pRTalK3M1T1WsKJls7BCQwclyOmd+oMdh6elCKem3QT+JXNTSELPBtgtmearCBP+gX
	 x8L6bi6wao9pQ==
Message-ID: <sashiko-outbox-245253@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net] net: stmmac: remove STMMAC_DOWN
Reply-To: sashiko-reviews@lists.linux.dev
To: "Zxyan Zhu" <zxyan0222@gmail.com>
Cc: linux-rt-devel@lists.linux.dev, bpf@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261201091256.3000677-1-zxyan0222@gmail.com>
References: <20261201091256.3000677-1-zxyan0222@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 09:13:30 +0000
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found no new issues
in this patch, but noticed 1 related pre-existing issue it does not
introduce:
- [Critical] net: stmmac: use-after-free in stmmac_xdp_xmit() [1]
--

commit b3472c0c67723fdc6361e7e9ee949e73296b5d41
Author: Zxyan Zhu <zxyan0222@gmail.com>

net: stmmac: remove STMMAC_DOWN

This commit removes the STMMAC_DOWN state flag so interrupt handlers can
continue clearing interrupt status during a reset, and replaces the
remaining checks in stmmac_xdp_xmit() and stmmac_xsk_wakeup() with
STMMAC_RESETING.

Link: https://lore.kernel.org/netdev/20240327110142.159851-1-cathy.cai@unis=
oc.com/

> diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/=
net/ethernet/stmicro/stmmac/stmmac_main.c
> index a685ce4638f61..7f7be965604e0 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
[ ... ]
> @@ -7150,7 +7129,7 @@ static int stmmac_xdp_xmit(struct net_device *dev, =
int num_frames,
>  	int i, nxmit =3D 0;
>  	int queue;
> =20
> -	if (unlikely(test_bit(STMMAC_DOWN, &priv->state)))
> +	if (unlikely(test_bit(STMMAC_RESETING, &priv->state)))
>  		return -ENETDOWN;
> =20
>  	if (unlikely(flags & ~XDP_XMIT_FLAGS_MASK))

[Severity: Critical]
This problem wasn't introduced by this patch, but can stmmac_xdp_xmit() and
stmmac_xdp_xmit_back() hit a use-after-free and NULL pointer dereference
[1] when racing with XSK pool setup?

CPU0                                  CPU1
stmmac_xdp_enable_pool()
  stmmac_disable_tx_queue()
    netif_tx_stop_queue(txq)
    __free_dma_tx_desc_resources()
      kfree(tx_q->tx_skbuff_dma)
      tx_q->dma_tx =3D NULL
                                      stmmac_xdp_xmit()
                                        __netif_tx_lock(nq, cpu)
                                        stmmac_xdp_xmit_xdpf()
                                          tx_q->tx_skbuff_dma[...]  <-- UAF
                                          stmmac_get_tx_desc()      <-- NULL

stmmac_disable_tx_queue() stops the netdev TX queue and frees the queue's
DMA descriptor ring and tx_skbuff_dma array without setting
STMMAC_RESETING.  Because stmmac_xdp_xmit() and stmmac_xdp_xmit_back() lock
the TX queue without checking netif_tx_queue_stopped(nq), a concurrent XDP
transmit proceeds into stmmac_xdp_xmit_xdpf() after the queue's descriptor
resources have been torn down.

[1] https://sashiko.dev/#/bug/linux-036a9552-9d2b-427c-9ba1-a4c73d79872e

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201091256.3000=
677-1-zxyan0222@gmail.com?part=3D1
