Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796982069;
	b=V2Bj8bKDDg6PTlyfdu4A03h1iqR+/BIVEB7GcOOQnc1KC8xnvtaJlfP3W8Js/Q7Q7fI0
	 hqzTb8pkf3lxsgwsxWMotsyFtY7T92OADzZlYP2B1SdQEvpHPU4aVR5490Sw6fTOEc9cf
	 B4aJ7nCOpzIjar4bzF+2t2fRcpwRCVnyGO6yCBNu1Wr/+BnQ5RMUjXxICkMco3+2/4KLg
	 XcVZcNhm0j96O1tBhxfNh/9BrTxiXirJFk4K9UCiLdlhhzBAbc+KOAYVdLaNgHvn7QEsk
	 7XF6ErkDEckA+uvID5pjrsie+iK8yCtgHeyNRsvhndTN+VZ4CnXDs2yTFIREJhXe8fQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796982069;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=JZBXHo+dauGFgreeX1KalFhh8YW01YtWoeOd59UMXlY=;
	b=gs5yMGn4kE9ROa41S7Z64gLYSTbF08g2oCrOWW+bHwxpGYmwHp+m3+EQ5lSqg2nxai1s
	 4zIe5e4v7r11vB9yW9XlR6Oz2fyNvCYUqe2aA2wpEt5JvtsEcp3HkmjRffEOnh50DWMwr
	 6yG0gOrIyVRG64I9wd87vu0JaHu9KcSL6WGGycBoNQfA/DYRByf/8+xemDUOtbP7GWiew
	 1wiQuLcpiCx9bj+zdRgy8Cy4KB+T/AUV8500/iVqS4qf54D7EA8vvlBRaOwBf3aT5ib4U
	 nUMaY7N8dhr4Lb4YwTse2cDoj6juTDFAizXVeustYn8vuk82V4OeM3OVFHLA6RMJrhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=KO5Dyv+K;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC34F606A31D
	for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 09:41:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC34F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=KO5Dyv+K
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 30A564E41968
	for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 09:41:07 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id DC08460223;
	Fri, 11 Dec 2026 09:41:06 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id D8B4811ED003E;
	Fri, 11 Dec 2026 10:40:58 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796982065; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=JZBXHo+dauGFgreeX1KalFhh8YW01YtWoeOd59UMXlY=;
	b=KO5Dyv+KFDfOVfXCv2LZIujNhY8gbEvyXlzdcFqa2KI9lDHHndD412a2c56bv9zQDx0bIk
	TwUjP+Kl+qon6/KHwNwAuDFNH37A1gAJKEtp/d+1pptzzDb/nYxqJSXkWWGIyfKkUdpqYq
	W39cMYPaxzpR6ZGugOXZwgqx1LkzhTNKWthT/cQVtYNhK6X2RZMGgu2OIhZcVUFHZvjQD5
	DWpbdIldhW2zB8Xg9Y2A0gK4gE/do8GAJ+1HTk+HFl54cO01/EWOxQ4MlMzqjEbYvuiZdB
	CCk7jDXgpHbHKz0+whKcAJeNFm0JfbocKpFQsYQYUhXY3RU2yuhneaJq6CsCOw==
Message-ID: <84048069-8688-419a-9383-78b14d35db0a@bootlin.com>
Date: Fri, 11 Dec 2026 10:40:58 +0100
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net v2] net: stmmac: bound XDP and XSK TX buffers to the
 descriptor length limits
To: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Maxime Coquelin <mcoquelin.stm32@gmail.com>,
 Alexandre Torgue <alexandre.torgue@foss.st.com>,
 Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>,
 Jesper Dangaard Brouer <hawk@kernel.org>,
 John Fastabend <john.fastabend@gmail.com>,
 Stanislav Fomichev <sdf@fomichev.me>,
 Ong Boon Leong <boon.leong.ong@intel.com>, Chen-Yu Tsai <wens@kernel.org>
Cc: netdev@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 bpf@vger.kernel.org
References: <20261210-stmmac_xdp_tx_unmap_fix-v2-1-d0f3cd5d5ebe@oss.qualcomm.com>
Content-Language: en-US
From: Maxime Chevallier <maxime.chevallier@bootlin.com>
In-Reply-To: <20261210-stmmac_xdp_tx_unmap_fix-v2-1-d0f3cd5d5ebe@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3

Hi Lorenzo,

On 12/10/26 17:48, Lorenzo Bianconi wrote:
> The XDP TX paths program each buffer into a single TX descriptor and
> store its length in the buffer1 length field. The width of that field,
> and whether a second buffer is usable, depends on the descriptor type and
> DMA mode:
> 
>  - GMAC4/XGMAC use a 14-bit B1L; the driver caps it at BUF_SIZE_16KiB.
>  - Legacy enhanced descriptors use 13 bits in chain mode, capped at
>    BUF_SIZE_8KiB. In ring mode a buffer larger than BUF_SIZE_4KiB is split
>    into buffer1/buffer2, but the XDP paths never program des3 (the buffer2
>    DMA address), so the DMA would read buffer2 from a stale or zero
>    address.
>  - Legacy normal descriptors only have 11 bits (BUF_SIZE_2KiB - 1), and
>    ring mode has the same buffer2 problem.
> 
> Neither TX path enforces these limits. Lengths that are too large are
> silently truncated (chain mode, GMAC4/XGMAC) or misprogrammed (ring mode):
> 
>  - stmmac_xdp_xmit_xdpf(): an XDP_TX program can grow a frame with
>    bpf_xdp_adjust_tail() up to the RX page size, which exceeds the
>    normal-descriptor limit with 4K pages and every limit with 64K pages.
>    A devmap egress program can grow the head of a redirected frame the
>    same way, up to the source device's frame size, after the MTU check
>    in xdp_ok_fwd_dev() has already run.
>  - stmmac_xdp_xmit_zc(): the length comes from the userspace XSK
>    descriptor, which the XSK core only bounds by the UMEM chunk size
>    (up to PAGE_SIZE).
> 
> In stmmac_xdp_xmit_xdpf(), check the head and every fragment against the
> maximum buffer length for the current descriptor setup. If one does not
> fit, drop the frame and roll back the descriptors already programmed. On
> GMAC4/XGMAC, also reject frames whose total length does not fit in the
> 15-bit TDES3 packet-size field, as a defensive check.
> 
> For AF_XDP zero-copy, dropping single descriptors in the TX loop would
> desynchronize the in-order XSK completion accounting. Instead, refuse in
> stmmac_xdp_enable_pool() any pool whose chunk size is larger than the
> maximum buffer length. Binding then fails with -EOPNOTSUPP, for example
> with 4K chunks on normal descriptors.
> 
> Fixes: be8b38a722e6 ("net: stmmac: Add support for XDP_TX action")
> Fixes: 132c32ee5bc0 ("net: stmmac: Add TX via XDP zero-copy socket")
> Fixes: 74c553648fb8 ("net: stmmac: add XDP multi-buff support for TX side")
> Signed-off-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
> ---
> Changes in v2:
> - Add missing TX max buffer length check in AF_XDP path.
> - Link to v1: https://lore.kernel.org/r/20261207-stmmac_xdp_tx_unmap_fix-v1-1-061724dd4624@oss.qualcomm.com
> ---
>  drivers/net/ethernet/stmicro/stmmac/common.h      |  3 +++
>  drivers/net/ethernet/stmicro/stmmac/stmmac_main.c | 33 ++++++++++++++++++++---
>  drivers/net/ethernet/stmicro/stmmac/stmmac_xdp.c  | 10 +++++++
>  drivers/net/ethernet/stmicro/stmmac/stmmac_xdp.h  |  1 +
>  4 files changed, 44 insertions(+), 3 deletions(-)
> 
> diff --git a/drivers/net/ethernet/stmicro/stmmac/common.h b/drivers/net/ethernet/stmicro/stmmac/common.h
> index a972bee66504..d7eea0629806 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/common.h
> +++ b/drivers/net/ethernet/stmicro/stmmac/common.h
> @@ -525,6 +525,9 @@ struct dma_features {
>  #define BUF_SIZE_4KiB 4096
>  #define BUF_SIZE_2KiB 2048
>  
> +/* Maximum frame length encoded in the TDES3 packet size field (GMAC4/XGMAC) */
> +#define STMMAC_TX_MAX_FRAME_LEN	GENMASK(14, 0)
> +
>  /* Power Down and WOL */
>  #define PMT_NOT_SUPPORTED 0
>  #define PMT_SUPPORTED 1
> diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> index 39a65e9753ab..e446a289480c 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> @@ -5294,19 +5294,31 @@ static unsigned int stmmac_rx_buf2_len(struct stmmac_priv *priv,
>  	return plen > len ? plen - len : 0;
>  }
>  
> +int stmmac_xdp_max_buf_len(struct stmmac_priv *priv)
> +{
> +	if (dwmac_is_xmac(priv->plat->core_type))
> +		return BUF_SIZE_16KiB;
> +
> +	if (!priv->plat->enh_desc)
> +		return BUF_SIZE_2KiB - 1;
> +
> +	return priv->descriptor_mode == STMMAC_RING_MODE ? BUF_SIZE_4KiB
> +							 : BUF_SIZE_8KiB;
> +}

This conflicts with Chen-Yu's work, we shouldn't need to do the "- 1" thing
anymore :

https://lore.kernel.org/netdev/20261208145335.2357050-1-wens@kernel.org/

Can you look at his work see if this works well with this current patch, and
maybe rebase onto that ?

Maxime
