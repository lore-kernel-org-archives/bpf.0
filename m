Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798595781;
	b=0KY6f4HuvjWNvji5TORtYWkg2j+n9q5VpJWu3UsJryDMCBj5Zcsn7Og6/+8NyXOtJF90
	 +mN4fZoeD/AAWyVGzL1Z4OoVtFp6JxvmGJaFgF5amdWXyO0+ufN5Ayx768rfUnLhcx4nP
	 BURhbPgL6xKAtWqOFnPR5l3AoHn0GJFle+p2C8ZyfAE28fU7QpqndavKzG+hSOHMUnhV+
	 8ujt7yEB8oHp8on1tLU+KkJIGtCG4ZhehvlwNYo1C9+A5pIldlC72/1vVptQNoRx+3qr/
	 EYGJr19HGe0gOvwxtkvif2/4zMu4uk3q2ZyIU4/w6cYxI1BeTm/5mOfceNRH0m1kO0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798595781;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=UZzy5uPjgcQMwSdhUnRlvzvo0GDI3YUrL3UylOQU4V4=;
	b=0jxCwDiMPfbsqLAyq8nmFUzOILXl4S6BqvzJdpgCdQfJUVTgcnj776ZP1FfiAMrhB9SS
	 m1VttNbjbU6SqJfnEcGC49DM2rSPRfFgfFevqKWbqWop5ZaYXqoHZWLOvJ41/BqsA77I+
	 TiStjfVNnsvDQ75Z4EYIs+z0y0SR7MY18PN9K4EktdvxgEfVty11f+eke0kZUoOeM8fvR
	 PNxTKgYZrpjQJmKwRLTTUomCcvX3U+vtP7x6SKJmFkeUFYF6ofp9dayKCsNUQRdnWHDUn
	 6vvAGxEZ6LLzOAEI++XhL2vjdVPGD07yOv+iX8uYOs+ynmpq7c7YH5oHoXpfekKViSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZdtSiSb0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05185606A688;
	Wed, 30 Dec 2026 01:56:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZdtSiSb0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AA1141F000DB;
	Wed, 30 Dec 2026 01:56:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798595780;
	bh=UZzy5uPjgcQMwSdhUnRlvzvo0GDI3YUrL3UylOQU4V4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZdtSiSb00p+Drk9GNQ6cEWr+KKLJSUWthFrxlxOWiKhx/HdOqTd27musoNMyLNC34
	 8fo4Z2hwMQZbBIP95vh0pLDUXK3vGFhQlul5h/1C8z8I/Qwfve3LTaejGu3Xr0YYXA
	 vDNcM6fDdqJCPC8t/NV3P409O/QWtjp0e0dNrtPE26lZkQJ2XTDV/7rtHvTrkzTtxm
	 fy0VPXYd2NcITzBknX8BiNzGPd7evPmrPqdW4OIFvvzcf/b8I/CW8OV0mbbvAukzEB
	 ANXpTJ4DrjEfitXrxIo0xd2q5sWodzNE4eQq2wNReICvPIAIVuuxeDDmlvadxnQ7YD
	 QO+4IsINlgL9A==
Message-ID: <sashiko-outbox-292239@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net 06/11] net: enetc: ensure enetc_xdp_xmit() calls
 enetc_update_tx_ring_tail()
Reply-To: sashiko-reviews@lists.linux.dev
To: wei.fang@oss.nxp.com
Cc: imx@lists.linux.dev, bpf@vger.kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261229020022.2017011-7-wei.fang@oss.nxp.com>
References: <20261229020022.2017011-1-wei.fang@oss.nxp.com>
 <20261229020022.2017011-7-wei.fang@oss.nxp.com>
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
- [Medium] net: enetc: enetc_xdp_xmit() skips TX doorbell on k =3D=3D 0
  early break
--

commit 83860ba8101cf0f94ce84481d410b26f3dd5357f
Author: Vladimir Oltean <vladimir.oltean@nxp.com>

net: enetc: ensure enetc_xdp_xmit() calls enetc_update_tx_ring_tail()

This commit updates the condition for ringing the TX doorbell in
enetc_xdp_xmit() and removes the redundant xdp_tx_frm_cnt variable.

> diff --git a/drivers/net/ethernet/freescale/enetc/enetc.c b/drivers/net/e=
thernet/freescale/enetc/enetc.c
> index 43d07d43c973e..60480ae0d7799 100644
> --- a/drivers/net/ethernet/freescale/enetc/enetc.c
> +++ b/drivers/net/ethernet/freescale/enetc/enetc.c

[ ... ]

> @@ -1910,22 +1910,20 @@ int enetc_xdp_xmit(struct net_device *ndev, int n=
um_frames,
>  						    &xdp_redirect_arr[i]);
>  			break;
>  		}
> -
> -		xdp_tx_frm_cnt++;
>  	}
> =20
> -	if (unlikely((flags & XDP_XMIT_FLUSH) || k !=3D xdp_tx_frm_cnt))
> +	if (unlikely((flags & XDP_XMIT_FLUSH) || (k && k < num_frames)))
>  		enetc_update_tx_ring_tail(tx_ring);

[Severity: Medium]
Should the k && guard be dropped so enetc_update_tx_ring_tail() still
runs when the loop breaks at k =3D=3D 0?

During XDP_REDIRECT via devmap, bq_enqueue() calls bq_xmit_all() with
flags =3D=3D 0 each time a bulk fills up. If an earlier batch fills tx_ring
without flushing, the next non-flush batch fails enetc_xdp_tx() on frame
0 and breaks with k =3D=3D 0.

With k =3D=3D 0, (k && k < num_frames) skips the doorbell, so hardware cann=
ot
drain the earlier batch and subsequent non-flush batches keep dropping
frames. For callers like bond_xdp_xmit() that pass num_frames =3D=3D 1 with
flags =3D=3D 0, (k && k < num_frames) can never be true at all.

Using (flags & XDP_XMIT_FLUSH) || k < num_frames would flush previously
queued descriptors on any early break while preserving batching when all
frames are queued.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229020022.2017=
011-1-wei.fang@oss.nxp.com?part=3D6
