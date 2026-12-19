Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797679690;
	b=aY+Z/Ujs4X5RiiZBMoclVemW0NBlTKwr02gVZ7JaJ5Ji23Ef2aJLf0qXSsoBRAtKh0zI
	 wndFJln9XuYjahdSto68uE8404l4/i2bcPtbMUGPG8d6jtVzfpB8xMh7MFG+t7IxOS1r3
	 5iAVimiqd9koLWCT/yYlXrdH8wN0aMXquTq4d/Ol55wvWJ9zqU5wx+WEsL2IWXg554HtD
	 sYOuxe675kBaDRZR1v1JrqDkL9HWjI7B9/8ECB/z9Y4C9J4mRGPGPnyVee349y20LuMsg
	 YDiKYD1Y/uMaVSYAJUYd/9VUBQZpvOfY7LKhifa5f744PRYlwVk+uR+CEcYBzTgKU8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797679690;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=TJ49O6FgTfRWpYqdJZRK9st2/bxRRstAaoCks2021fA=;
	b=bDVgN401Y3QoLlL2gGmfttuWmqzv7++YCLNRg19GsLzHTt33ElaOOY/dShkvObnvIlRG
	 n+UlPXvOEuDOe7iR6XFKNPaHSbyDuJoznrASK0u0naNTcqShCar1oUvDPLk+YNg9942TI
	 bOplsqcjwWk+UuJmklMSqitEFLISqwzEaQvlTNO1B5VdPORFfg8NaFwJrqwW5tQYn8KQy
	 ujafyvzV7DRqQg/RaF+uyR/V9YECK5Sj7zPw3VVj6VNgyVeFwb8YHlRqyLZSohorIOtNs
	 unFUnrhk8zPJPtmGOlOCA4cfDDAsWB3vWfd+2L37K7slOvd4AwNf/tRr5DLaVihbVWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Oex4w5m0;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KTqZ5WQz;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD037606A333
	for <bpf@vger.kernel.org>; Sat, 19 Dec 2026 11:28:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD037606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Oex4w5m0;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KTqZ5WQz
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ6uQ0D2719469
	for <bpf@vger.kernel.org>; Sat, 19 Dec 2026 11:28:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=TJ49O6FgTfRWpYqdJZRK9st2
	/bxRRstAaoCks2021fA=; b=Oex4w5m0wS61y1a5KGJRV6yp9gIxgFw86WJGPHuU
	3NgirzXvMJrQAxikbZiJP78WU5W4W5+LQObkmDhuwEw9VuiG4+GScn40cbsWlXUl
	Z/De1znP+Bo++Qlsz7+WAtOBUpM4undTw1WwIv5HOweO5i183Pr6pFPvRIuoOlHM
	hDvHt1SAJf4u47PAp8OmfXbzjNbLlqwXL6+X/SrbwxPPGVeUYQw/sOyGF6KGZrAb
	dt+hiolTHi385o9lzko6f9rItwAb2jSsbbQWFVqRSWjOzJIDE+3LUZbFywI7be6I
	36whsvlGx44YBbb35VcT4UQxGxhM1Wlerp60heoInb8rcg==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnjpf8peg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <bpf@vger.kernel.org>; Sat, 19 Dec 2026 11:28:08 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-949b0d3232fso513653085a.1
        for <bpf@vger.kernel.org>; Sat, 19 Dec 2026 03:28:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797679688; x=1798284488; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TJ49O6FgTfRWpYqdJZRK9st2/bxRRstAaoCks2021fA=;
        b=KTqZ5WQzL/JppOfnp83LnXCj/wlQbSDDxj01fzdc51+O6VV5J9sZwCIwIBl17CaY9z
         K4Dj+nvoOg+04GL5OWk0/WVu/GAVCnwRi9iXSU6TkK4/3mKg9QJL4znq9me0H8Yhzx77
         0AqqtGhsP4GqLcFMXeVA+5HJGY8yw5Dvh8QX+mUBfGcm0s3eHXs+2I1EttJscIX7OUna
         wXaY0abyVG4sEbkQU/3FvUvAdd4/UCEMKYibXGRafVo9/Qku45NbyCNrYtZJU6/0SLqL
         B0qwITwtAISgbkug2dKWXYEHN0NSZ6AdJWr3GzWxfIwRzJNFMKJcJaNrstgC2spAqqQB
         V81Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797679688; x=1798284488;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TJ49O6FgTfRWpYqdJZRK9st2/bxRRstAaoCks2021fA=;
        b=FPCZ5EgLKgnr5RQjyzmwmiTC+Lwa01820TKShZbOeiW2TckWqkgnsFjP1YMen61f4f
         qtFIVi+DtmvOC1njgviSi2AFbb6lU1j3Vmz2ehlLdlHgDtb3XGs9vMUE1s+mUJ8DXYPX
         ZM/T0gYmYnhhlQiDS1WYKpZeryfJI6PzNWAFWHuMWCfcIO2xyxZ8dh+cDKSzyFrik72M
         UgX/hMUK6O8nQ2brZuUmqMJZ+DAZ9zOHKJkIwGrgWja7YChWAQyhViTYW2+9K7zbm9fa
         O98dXJsXIn/Ln1D/DkgyLELQh7qWTzL5R47sLd30DY7uoO0elLzNdoxMFdYmc4aB2bid
         C73w==
X-Gm-Message-State: AB4q+uE1hHgTexalVnmF6UNNmGpywpDCvR8nPLrlkHrNOASKhLP0baf8
	Edty3vRX0qH2Bahept87kaEXbLc8C41KGYNqt6ErwFYlCKVP0CWtZeJ68b8o7ZpBDay5Uu8k5CG
	ocVlzuRUhvH930JSXUzwbDRUNjNtt+40Jf4lsgg0IrRIk8nulAPh0SyA=
X-Gm-Gg: AZFdTZchdHWH4fVVJwRqqJ+/auM20dRV/bVHrT0f30aIiifBG1AD0mdMthm/5ez1IxC
	zvwzCqLphfbLgd//LVACHUfSGjjS6O+1ciBPC3idp+nT/5LDka4P/llasUHYVYOY9drWb4yk00m
	xAzC6konItGmYH9jqn/f6nDO+jTczqjEBDfthMOQfpGpHCIFQA/czdNVtxZl/vwLyUFu/Wuwpmy
	jo8fTGiS5dANGjIlqXogcvQZlVhgMgZ32RDBddlfg7A70/MYRQND+/MwvEBgu9PYsUzEWqy2VjF
	AVdDRU8mu+HzgQI9wcJxw7D+S4YgsMilygOZQ6NGlcORKSp2h9K25j74Bx3UFNFAHCzRewFoiDA
	yuTIFlKvKEG2AolGg7FsmFE0s+ucDtegrKebrhK4z63JGMB72l/6fr5u+qutDdjGw1F4XzkCVH9
	U=
X-Received: by 2002:a05:620a:444d:b0:94a:8bf:19b7 with SMTP id af79cd13be357-951dd5b5975mr232691285a.18.1797679687602;
        Sat, 19 Dec 2026 03:28:07 -0800 (PST)
X-Received: by 2002:a05:620a:444d:b0:94a:8bf:19b7 with SMTP id af79cd13be357-951dd5b5975mr232688185a.18.1797679686984;
        Sat, 19 Dec 2026 03:28:06 -0800 (PST)
Received: from localhost ([130.25.106.143])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb104a20esm36168635e9.11.2026.12.19.03.28.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 03:28:05 -0800 (PST)
Date: Sat, 19 Dec 2026 12:28:05 +0100
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
To: sashiko-reviews@lists.linux.dev
Cc: bpf@vger.kernel.org
Subject: Re: [PATCH net-next v16 5/5] net: stmmac: rework stmmac_rx to
 support XDP rx multi-buff
Message-ID: <ayZqRXw1mXcqOPhc@lore-desk>
References: <20261218-stmmac-rx-mb-v16-0-7b4c8bcc18c3@oss.qualcomm.com>
 <20261218-stmmac-rx-mb-v16-5-7b4c8bcc18c3@oss.qualcomm.com>
 <sashiko-outbox-279323@kernel.org>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="bJBFd55lV1aCQaWq"
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-279323@kernel.org>
X-Proofpoint-ORIG-GUID: J1rvUvJHskKDJ81OG6CljFsLX1TMDp2E
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA0NSBTYWx0ZWRfX7izkYzcV3XEC
 EZKUyWjDu/mRO5tRMMmFNCe7JjRTr9bLg/9D3WzLztxHyGgMnD2tArws/qcPWCSDFeQclIdw7T+
 1QWoW9FG4RKcRCZ+X1cGzBbnIwyMLd4=
X-Proofpoint-GUID: J1rvUvJHskKDJ81OG6CljFsLX1TMDp2E
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA0NSBTYWx0ZWRfX461mJ767zAsB
 BOZbNbDntMS2l7z1k5DRtUp5z4jiIdAMcO9ymE+ryU3YWTUs1LN9PwsynJbSybA5hkKsZXBhAQD
 6xRhXGXuySbzDNVgoSyxFzxA3g6m5G1RUWGhGBjOlKaOh/B56+yOta4dALF+9cjpft0awEduN+q
 RDdLmZ+d8jddxOnoVKoraoK8QDJFIM9JN3hWD5eUtLyuBbAgqPg6Vo8UAIZClbIGqF0Ibm9xf7d
 hg39/J5srbVdyBpveLaQdxcNWSxOa3QLtFkBulfzfXywF1a/OBobDZ7tZduoqcioThpRVqPk9Fs
 chJ7totwwoOTATcqpqkWnPXuZniqPx8+8OD4cEVYmWw+eAuCNwQDrTS5P8/gHLHAHuZeEkr0+VX
 UWVA5I4Nzylu+XuYa9kCYyQ9nfibFhwbZjDUn1WVohigVO9RVfp8JN3YUizk2cgUkeUggzsBLKz
 rfdd2iki3ba3A/rT51g==
X-Authority-Analysis: v=2.4 cv=J/o/fwnS c=1 sm=1 tr=0 ts=6b266a48 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=S00WxFU/ru2S6GfaO9xsmw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=1XWaLZrsAAAA:8 a=c92rfblmAAAA:8 a=ncE1Rs-Dgc7VscOV5zcA:9
 a=wPNLvfGTeEIA:10 a=7G028-OmyLRtBtgGf4cA:9 a=NFOGd7dJGGMPyQGDc5-O:22
 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 clxscore=1015 spamscore=0 bulkscore=0 phishscore=0
 suspectscore=0 lowpriorityscore=0 impostorscore=0 adultscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190045

--bJBFd55lV1aCQaWq
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Dec 19, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] net: stmmac: missing TX descriptor length validation in
>   stmmac_xdp_xmit_xdpf()
> --
>=20
> commit 0a2642cb217086f09d6b3c1d5cbdb44096b4ab6d
> Author: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
>=20
> net: stmmac: rework stmmac_rx to support XDP rx multi-buff
>=20
> This commit reworks stmmac_rx() to accumulate all descriptors of a frame
> in an xdp_buff before running the XDP program and building the skb with
> xdp_build_skb_from_buff(), enabling XDP multi-buffer receive support.
>=20
> > diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/driver=
s/net/ethernet/stmicro/stmmac/stmmac_main.c
> > index 602fbc6e3e578..e968e07777624 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> > +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
>=20
> [ ... ]
>=20
> > @@ -2352,6 +2350,10 @@ static int __alloc_dma_rx_desc_resources(struct =
stmmac_priv *priv,
> >  		goto err_free_buf_pool;
> >  	}
> > =20
> > +	rx_q->queue_index =3D queue;
> > +	rx_q->priv_data =3D priv;
> > +	rx_q->napi_skb_frag_size =3D PAGE_SIZE << pp_params.order;
> > +
> >  	if (priv->extend_desc)
> >  		rx_q->dma_erx =3D addr;
> >  	else
> > @@ -2363,7 +2365,8 @@ static int __alloc_dma_rx_desc_resources(struct s=
tmmac_priv *priv,
> >  	else
> >  		napi_id =3D ch->rx_napi.napi_id;
> > =20
> > -	ret =3D xdp_rxq_info_reg(&rx_q->xdp_rxq, priv->dev, queue, napi_id);
> > +	ret =3D __xdp_rxq_info_reg(&rx_q->xdp_rxq, priv->dev, queue, napi_id,
> > +				 rx_q->napi_skb_frag_size);
> >  	if (ret) {
> >  		netdev_err(priv->dev, "Failed to register xdp rxq info\n");
> >  		goto err_free_dma;
>=20
> [Severity: Medium]
> As reported by Willem de Bruijn on v14 [1], can registering
> rx_q->napi_skb_frag_size uncapped allow XDP_TX to overflow hardware TX
> descriptor length fields in stmmac_xdp_xmit_xdpf()?
>=20
> Because stmmac_rx() attaches buf->sec_page at offset 0,
> bpf_xdp_adjust_tail() can grow it to the full frag_size (16384 bytes on
> 16K-page kernels).  On XDP_TX, stmmac_xdp_xmit_xdpf() passes segment and
> total lengths to stmmac_prepare_tx_desc() without bounds checks.
>=20
> On GMAC4 and XGMAC cores, dwmac4_rd_prepare_tx_desc() and
> dwxgmac2_prepare_tx_desc() mask segment length to 14 bits (wrapping
> 16384 to 0) and total frame length to 15 bits (max 32767), causing
> truncated frames or TX DMA errors.
>=20
> On legacy normal or enhanced descriptor cores in ring mode, segments
> over 2047 or 4096 bytes also program BUFFER2_SIZE even though
> stmmac_xdp_xmit_xdpf() never sets des3, causing DMA reads from address 0
> or stale des3 addresses.

The reported issue is fixed in the following patch:
https://patchwork.kernel.org/project/netdevbpf/patch/20261215-stmmac_xdp_tx=
_unmap_fix-v3-1-31bc456967ff@oss.qualcomm.com/

Regards,
Lorenzo

>=20
> [1] https://lore.kernel.org/r/willemb.2f46da59961e7@google.com
>=20
> --=20
> Sashiko AI review =B7 https://sashiko.dev/#/patchset/20261218-stmmac-rx-m=
b-v16-0-7b4c8bcc18c3@oss.qualcomm.com?part=3D5

--bJBFd55lV1aCQaWq
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCayZqRQAKCRA6cBh0uS2t
rFtAAP9ssDACOJSUhVHfp8Ki9/WsIGbLwoWa1B+FsVRSJL/FOAEAy9UnvHJI4aDk
aXvkrhWNV831BtDMAr3J18kBzrMR3wk=
=Ge9W
-----END PGP SIGNATURE-----

--bJBFd55lV1aCQaWq--
