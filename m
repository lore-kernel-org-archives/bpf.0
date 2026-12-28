Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798446195;
	b=Wm/W/IEcg3PiWu/nzo9vFPV9qf0RnK1k3Ir1foASbrHujsPHZrnw28jquf1+jUp9o9un
	 dhtm2dcUz9lFAXMxoZpLgh42DqhtXYr8o4a2elPv4DOA3EZRyPPIq1So5Cqa6/CXH4gAL
	 FSsZkEH6x0LnwHBa2HUAOH24GjUFWeKl2mukUwuyX+3U3cZ96mQwcRLV9CIlfS8Pv3Uah
	 AEuzdKnLCEQE0xZSWI9ljsns6brC6VKsunQLmgx3BohqxY1Yz/4fMwDF7UY/QtalXGYsL
	 HjGXLpyNrmuBE81ip0OSXZaRgWArSoQ9vBvHEa29AZRODmHqHqR2KY19P9PWb5GZgRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798446195;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=eIZx0/N1aWfdKCFGuxPVNnkJAVIpBa8QzwX8jsRDYSc=;
	b=YYa4Ih04xKB9iHQHERn7EKPFSpyXZJZnQq/tJSxPmWu6meb+tO3/aGA6+HqMeL1yNawL
	 fhcFk0X3KHrDvQ2qP7kvjz+o1fSVbe+D92Dy/oSQmh/H6jmTm8L8q31hcPO0e53h9DQ4k
	 g+cMbq5FlJpi1Nf0S8idw3jMnqenyNlQNCYbA8E3CjEg2wUtOglWKtUan2ug2fxipLYNp
	 hfuStaGz7ZC6X4MhMK7G3Eu4W8mp6U/2uCadSG8i/WkawgS/D/JPYvwoeph9TiI0yAcZA
	 crcVasN5HtaHJ8Av0O++GO/iToY8UiY8QDuLzjt4+i2dG79HlzHFw9+uYrkcrq/whkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U+AhDXaF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A2A4606A31F
	for <bpf@vger.kernel.org>; Mon, 28 Dec 2026 08:23:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U+AhDXaF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CB2F81F000D9;
	Mon, 28 Dec 2026 08:23:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798446194;
	bh=eIZx0/N1aWfdKCFGuxPVNnkJAVIpBa8QzwX8jsRDYSc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=U+AhDXaF2i0HPXfttWTSTqXwROQ0LrwzKSjBYPOx4m3jOYrKnrFQSh6/mMrD9HLvb
	 ZCILgwGO3dxhWN9EQrAoHecuOlGnRiZ+kkbGhQoRdXncyTPPTtcz34RMdW9+M1O4va
	 iIDNycU00qv5cksxnL/p6P4G51v/ivm37keH5cF6VyRDKVCbEEmTOqhe3qEfOMvyRe
	 1HkZw6yTClKcAClKjvgilIuEF4+AW+NvIIq1SzbL55FoJQyLYEyYFo0FIgTRr8rFVH
	 LDgY8rZpVDjp0TfEgN0bOnFRELe99006L52RNfk8ju51TyEiWOGjgHUHI2IrXRXEKB
	 8ATaH9ShtVoAg==
Message-ID: <sashiko-outbox-290156@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/3] gve: free converted XDP frame when DQO XDP_TX
 fails
Reply-To: sashiko-reviews@lists.linux.dev
To: l1za0.sec@gmail.com
Cc: bpf@vger.kernel.org
In-Reply-To: <20261228080926.1415359-3-l1za0.sec@gmail.com>
References: <20261228080926.1415359-1-l1za0.sec@gmail.com>
 <20261228080926.1415359-3-l1za0.sec@gmail.com>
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
Date: Mon, 28 Dec 2026 08:23:14 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] gve: rx->xsk_pool check in gve_xdp_tx_dqo() can double-free
  page_pool buffer
--

commit 134489b1e6b7a5427e4898237060fcb6dd6afc6a
Author: Haocheng Yu <l1za0.sec@gmail.com>

gve: free converted XDP frame when DQO XDP_TX fails

This commit frees the converted XDP frame with xdp_return_frame() when
gve_xdp_xmit_one_dqo() fails on a zero-copy DQO queue.

> diff --git a/drivers/net/ethernet/google/gve/gve_rx_dqo.c b/drivers/net/e=
thernet/google/gve/gve_rx_dqo.c
> index 349b42d60fc2d..b566a2e7220f3 100644
> --- a/drivers/net/ethernet/google/gve/gve_rx_dqo.c
> +++ b/drivers/net/ethernet/google/gve/gve_rx_dqo.c
> @@ -669,6 +669,9 @@ static int gve_xdp_tx_dqo(struct gve_priv *priv, stru=
ct gve_rx_ring *rx,
>  	err =3D gve_xdp_xmit_one_dqo(priv, tx, xdpf);
>  	spin_unlock(&tx->dqo_tx.xdp_lock);
> =20
> +	if (unlikely(err) && rx->xsk_pool)
> +		xdp_return_frame(xdpf);
> +
>  	return err;
>  }

[Severity: Medium]
Can checking rx->xsk_pool here double free a page_pool buffer?

On a running DQO RDA interface, gve_xsk_pool_enable() calls
gve_reg_xsk_pool() to set rx->xsk_pool before gve_configure_rings_xdp()
stops NAPI.  While NAPI is still polling already-posted page_pool
buffers, a concurrent transmit failure in gve_xdp_xmit_one_dqo() can
observe the new rx->xsk_pool:

CPU0                              CPU1 (<softirq>)
gve_xsk_pool_enable()             gve_rx_dqo() [page_pool buffer]
  gve_reg_xsk_pool()                gve_xdp_done_dqo()
                                      gve_xdp_tx_dqo()
                                        xdp_convert_buff_to_frame()
    rx->xsk_pool =3D pool
                                        gve_xdp_xmit_one_dqo() -> -EBUSY
                                        if (err && rx->xsk_pool)
                                          xdp_return_frame(xdpf)
                                      gve_free_buffer()  <-- double free

Because xdp_convert_buff_to_frame() built an in-place MEM_TYPE_PAGE_POOL
frame backed by buf_state->page_info.netmem, both xdp_return_frame() and
the error path in gve_xdp_done_dqo() return the same netmem to the page
pool, corrupting its refcounting and risking a use-after-free.

In the reverse case, if gve_configure_rings_xdp() fails and
gve_xsk_pool_enable() clears rx->xsk_pool via gve_unreg_xsk_pool() while
XSK buffers are still on the ring, a transmit failure skips
xdp_return_frame() and leaks the converted order-0 page.

Checking xdpf->mem_type =3D=3D MEM_TYPE_PAGE_ORDER0 (or passing the
zero-copy state from the caller) avoids reading the mutable rx->xsk_pool.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228080926.1415=
359-1-l1za0.sec@gmail.com?part=3D2
