Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796731389;
	b=DCvo2krzhG/rEkBmlfry/8gUIWBuwRKaCGH1ctTIGMsLxwXMOH5fRugxOmof1V9Z+bN4
	 O+nHoJS+yFqJNRhHg18PXLSbiSeFsaWvVU6gXvqq4EBvAZu9ECHzAAujgXYYq7d1hv5AT
	 ITYKZcJAJ39DfhtUh5AZDzP1Rh2OpzBlsoU0ul8iTHR6oR3VmW0SLjO2PnXoePNVa9QPK
	 ntD+qAnAS8bW7p1kI4ndPAC2042ySS9r2fB5JBEcyzik1YgJ7aC9Ptzbk5Awg0CvdCerX
	 bWXpdzKDe6wIEQz/yuBT4yx55AeX9LPRhmyvuoxROJG+uMWBYXGGPk1WA/CTduYan6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796731389;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ZgSBnHQJHYUHDEGsRsR6yaJEqaLldZ9ZNOyvcCgPqJg=;
	b=RgOJWhXNDcryrmGBxlFj6vbTE2HYyzeHRSpy9hE/yjdRr7Dv7Yw9OnzavrvL7TRjvWY+
	 eiOcEWX5LUyJle603Tvsqa96IIrlciVCsnpRCw2s6zK6jnEXrtJXJTeiF8j4J4lBWibDP
	 +jNFjA5YF5SI+W2d6OUEiUg6uTfHSM51BjQOIvM2vW6QsVa/LbumP1gBSp0NS++Z66gwL
	 XOvPqTpHv9ruF2K+APsQjelRQ8x/hVzI4lIJAu2U0VKfDBMTWFYRqckK6n7RBKXX52gDK
	 e+6so7PnAJvV6q1D1MQ+UJw06sW3kASw0iU7WbnEsA0UAC71421LyS9NovjhL+9PVNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XhThX+8o;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 876F7606A31D
	for <bpf@vger.kernel.org>; Tue,  8 Dec 2026 12:03:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XhThX+8o
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F37571F00936;
	Tue,  8 Dec 2026 12:03:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796731389;
	bh=ZgSBnHQJHYUHDEGsRsR6yaJEqaLldZ9ZNOyvcCgPqJg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XhThX+8o7IGE+cyH5BDOsbji/ILRwGyum8qDUK2bsac8jcztJAtya3jScDytLcPH8
	 nypKQo24KYLS8x9oVl6j+jxD9wiPv14nhtuSDrJZDErs6pdX4JiuVNGYAa+cVeW4Am
	 LVMViP10/NVQFKy6PGNK0x0tLWCpJdc294URCnRiAVelxnNWd2EhzD6/435PnIrgFx
	 BHZMiiP/iViv7TKFolUzzPIrimxhYwHnxA0hApT2G2sPydvxCzDmq14FMwUHqtXlSD
	 +XunuHCdEOa5rBH9JlfXL73cnqmhUJ3sxvIS0EDEVR21U8re0H772WsJuT/C7jcX7G
	 a5QotgQdfEzcA==
Message-ID: <sashiko-outbox-256381@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net] net: stmmac: reject XDP TX frames exceeding
 descriptor limits
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lorenzo Bianconi" <lorenzo.bianconi@oss.qualcomm.com>
Cc: bpf@vger.kernel.org
In-Reply-To: <20261207-stmmac_xdp_tx_unmap_fix-v1-1-061724dd4624@oss.qualcomm.com>
References: <20261207-stmmac_xdp_tx_unmap_fix-v1-1-061724dd4624@oss.qualcomm.com>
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
Date: Tue, 08 Dec 2026 12:03:08 +0000

Thank you for your contribution! Sashiko AI review found no new issues
in this patch, but noticed 1 related pre-existing issue it does not
introduce:
- [High] net: stmmac: unsolicited hardware checksum insertion in
  stmmac_xdp_xmit_xdpf() [1]
--

commit 9bfa2a42e7ff434e2b222441e1715d4239587e9f
Author: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>

net: stmmac: reject XDP TX frames exceeding descriptor limits

This commit validates the per-buffer length of each XDP TX frame head and
fragment against the descriptor limits in stmmac_xdp_xmit_xdpf(), and rejec=
ts
frames whose total length exceeds the 15-bit TDES3 field on GMAC4/XGMAC.

> diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/=
net/ethernet/stmicro/stmmac/stmmac_main.c
> index 39a65e9753ab9..7b30914702b68 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c

[ ... ]

>  static int stmmac_xdp_xmit_xdpf(struct stmmac_priv *priv, int queue,
>  				struct xdp_frame *xdpf, bool dma_map)
>  {
>  	struct skb_shared_info *sinfo =3D xdp_get_shared_info_from_frame(xdpf);
>  	struct stmmac_tx_queue *tx_q =3D &priv->dma_conf.tx_queue[queue];
>  	bool csum =3D !priv->plat->tx_queues_cfg[queue].coe_unsupported;
> +	int i =3D 0, max_buf_len =3D stmmac_xdp_max_buf_len(priv);

[Severity: High]
This problem wasn't introduced by this patch, but doesn't
stmmac_xdp_xmit_xdpf() unconditionally enable hardware checksum insertion
for XDP frames [1]?

csum is set solely from the queue's coe_unsupported capability and passed to
stmmac_prepare_tx_desc(), even though xdp_frame carries no checksum offload
request.  For packets already checksummed by the XDP program, this can
overwrite valid packet headers and corrupt transmitted frames.

[1] https://sashiko.dev/#/bug/linux-0db13049-6971-4685-8adb-86dad637859c

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-stmmac_xdp=
_tx_unmap_fix-v1-1-061724dd4624@oss.qualcomm.com?part=3D1
