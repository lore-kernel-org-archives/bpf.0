Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797007778;
	b=PW3Z1Iey/KDA1AytiTeVNYLmFozY6uWD7dmVzod/pm9bRKTnPqqe7S0i1bLmooblYWfK
	 Z/DkBzd9mYDcR8wlk+d0YQAaOCYaKN7sKvHydvxNQ/PLZfNiXosA9zxRpcE5h0JyT/uUe
	 zrn4lNbzOqOrvs6b3zKeTIj5GruhgrxL+HkBgltTjR/0aBb7HGO/RioVPrzIiNERU8RHh
	 CRiFC1qElY6q+QF1Xb0uDXIM58k/H4XTLJKdoVzPCqjFkYRD0mmatVFaCJlUx0L7VNU2c
	 I8qFivEHQDa6Gmrt8wMyKWCRLB20rUdI8iG1LPVQOV77w6lXjSfKcayzR8VNuDb31Lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007778;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ZtjVfxV5APr17WS5Bb7gzs5EfBHHSRQxLRlWFgBMV3s=;
	b=ib97n2pSUdhz6i9BgjG6xrJ2D2/5N8cD1Sg4o1WIoXjuTZnBDSR5RrInWUOMv0pcQ3Yc
	 AJ8oWNzs9kaVY9qxNv/e4867HYXMTAZ15u9b62aRiobMtfp0Odc8hl6qb+S56vsfvpVOa
	 awWwLYVhDnDBABNXpK9IpI4BugvLtzuF9XSk1OXrRZ8vnudtAFXE8sb38J7WdOGJxlEw6
	 izrrkEaE2X0f81W9CkVicabomM8XrJK3VRsjT7al5kL+fkaUti3si3BCPxAciWX1Gn57N
	 qjtIpC5VismtvYbvcCQ6Px76gEeJDVaFHlSGQhCLnQ0/9Ot64wRLtFYyt6GpIaddc9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jhhtb+Fr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E781A606A31A
	for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 16:49:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jhhtb+Fr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 81F751F01562;
	Fri, 11 Dec 2026 16:49:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797007777;
	bh=ZtjVfxV5APr17WS5Bb7gzs5EfBHHSRQxLRlWFgBMV3s=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Jhhtb+Fr6IBED8BOZ4wpjRTR46B8tZXjz/C7vaBDl0t04PzVd891A4CfL61/KjBY6
	 WODE81QSvrHroO7p2Kl2uWIrcj6nwOMZY7L5fl3xt6C0o0SM6eamZKil8jWEt4bkLa
	 PaBJ/RUlgMfRpZJDZu5pMPfcEeod2u12QOKFv3qlas7m648Rrvadx0eLlE8IPjyZjX
	 UJGIygJNkOMBhqCCdnk/NavQOz9NBXGOjLsyHBMt+ZtU5z5OLukiYDpsD+8bYRdxOz
	 QuyIzRIdPvBBRVBWRuJgIIINeocMCjU69WXnXBg/6sQ58agkleV4/XXb64VdZhDiNy
	 ZW2qc1VoF5JWQ==
Message-ID: <sashiko-outbox-264007@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v2] net: stmmac: bound XDP and XSK TX buffers to the
 descriptor length limits
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lorenzo Bianconi" <lorenzo.bianconi@oss.qualcomm.com>
Cc: bpf@vger.kernel.org
In-Reply-To: <20261210-stmmac_xdp_tx_unmap_fix-v2-1-d0f3cd5d5ebe@oss.qualcomm.com>
References: <20261210-stmmac_xdp_tx_unmap_fix-v2-1-d0f3cd5d5ebe@oss.qualcomm.com>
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
Date: Fri, 11 Dec 2026 16:49:37 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] net: stmmac: NETDEV_XDP_ACT_XSK_ZEROCOPY advertised on normal
  descriptors
--

commit 340e33b0d2ba648d549a4ce0ea9edfcc13f61a45
Author: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>

net: stmmac: bound XDP and XSK TX buffers to the descriptor length limits

This commit adds a helper returning the maximum TX descriptor buffer length
for the active stmmac descriptor format and enforces it in
stmmac_xdp_xmit_xdpf() and stmmac_xdp_enable_pool().  On GMAC4/XGMAC it
also rejects XDP frames exceeding the 15-bit TDES3 packet-size field.

> diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_xdp.c b/drivers/n=
et/ethernet/stmicro/stmmac/stmmac_xdp.c
> index 9af9e0cb366c3..eef424b3fdf66 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/stmmac_xdp.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_xdp.c
> @@ -25,6 +25,16 @@ static int stmmac_xdp_enable_pool(struct stmmac_priv *=
priv,
>  	if (frame_size < ETH_FRAME_LEN + VLAN_HLEN * 2)
>  		return -EOPNOTSUPP;
> =20
> +	/* stmmac_xdp_xmit_zc() programs each XSK TX descriptor into a single
> +	 * DMA buffer, and the XSK core only bounds the descriptor length by
> +	 * the chunk size. Make sure a full chunk fits in the descriptor
> +	 * buffer1 length field, otherwise the length would be truncated
> +	 * (chain mode, GMAC4/XGMAC) or spill into an unprogrammed buffer2
> +	 * (ring mode).
> +	 */
> +	if (xsk_pool_get_chunk_size(pool) > stmmac_xdp_max_buf_len(priv))
> +		return -EOPNOTSUPP;

[Severity: Medium]
Should stmmac_dvr_probe() stop advertising NETDEV_XDP_ACT_XSK_ZEROCOPY on
legacy normal-descriptor hardware?

On normal descriptors (!dwmac_is_xmac() and !priv->plat->enh_desc),
stmmac_xdp_max_buf_len() returns BUF_SIZE_2KiB - 1 (2047).  Since
xdp_umem_reg() requires at least XDP_UMEM_MIN_CHUNK_SIZE (2048), every
valid AF_XDP UMEM pool is now rejected with -EOPNOTSUPP.

stmmac_dvr_probe() still unconditionally sets NETDEV_XDP_ACT_XSK_ZEROCOPY
in ndev->xdp_features, advertising zero-copy support where binding can
never succeed.  Gating that bit on stmmac_xdp_max_buf_len(priv) >=3D
XDP_UMEM_MIN_CHUNK_SIZE would keep the reported features accurate.

The commit message also says binding fails "for example with 4K chunks on
normal descriptors", whereas every valid UMEM chunk size is rejected on
normal descriptors.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-stmmac_xdp=
_tx_unmap_fix-v2-1-d0f3cd5d5ebe@oss.qualcomm.com?part=3D1
