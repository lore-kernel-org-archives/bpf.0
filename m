Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797325866;
	b=PUJ1tn76m6iSz4chr8YkllpKZMWhgZ2ytZZ+Om8U9EwotR+dLv0ka2vaqDQ4qTVDcz3s
	 HqrvuwHMqAxzEEl9OicgQ82IFxmdV1AiBeeL/ygbTw5wrvMRX4rR1Oe2CdWuMtemE/Il/
	 2e7JvB3myi8v7aXHzEIrsdih/rlizRzFBalLwW2pY/ps9YdheZOYQxTm2jhkPakyNUxTO
	 4haHxCmL23WVaygx1/B75WwtDSFefio+SRsx5Y9ol9k8l78qbfCuJYkFOoBm5JHaj1vUu
	 pDo+AlLa/TNgiLnD4DAOfdjn8NKJhTqbg98SWTbHZtIPO/QrCOxQIEG2T4oMQ/wOS4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797325866;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=MkgvYmZQvRRKbVzqvksY0TF7nSZW1eJF1i3QNw28Rec=;
	b=VHO6ZnUZVKTJ+520y6O39OyuPMxl5N55IixCbsMDpDYDYCbdJC/s4biDqnIuVXIHrFcG
	 lYbyWzYtajq8b5h2bdvaHnJE/Xuh1237zOew7AMIlWmCF1DmxU2NPfJxy5iIk/T4sQN2I
	 qhP0gORnZxzfrz3/1QkfnNB/9NUWgskhYxt0BGfEXDPLXQNqT+wQNyu2msQppeOC4TWwo
	 j0YVvQk4VpDfSp9kkPHg76T8yBNJAHZVfZXU6Zpfn2jmb5W+18OTA3kHJ2Bxd+jjwvE2z
	 G1B4YZFDt8mSy9DZCGiQ28i1UDMrzTPzwQji39OLE1sBpqibkTnIhmDX/MkAU6MLwxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HEtJLiLt;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kAOkFNpG;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BE79606A321
	for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 09:11:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BE79606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HEtJLiLt;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kAOkFNpG
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF3GMa23215734
	for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 09:11:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=MkgvYmZQvRRKbVzqvksY0TF7
	nSZW1eJF1i3QNw28Rec=; b=HEtJLiLthLa83nc1zWOidM4MENGs73eK7DxdzjRU
	GynTS97v+lBRyAwL1djxzT7nQrTEaBn9TAQV77nX8/vUOpgl0vtjTRqG3x5b2p7O
	VZF21fkTV1RAPLeHOkFnHVWQMcQug2JDuLqWmwyiCnH3xfZRNRHqLoCS+muuFG51
	sNP0+Vr020dJAIsC8CAtqA5uzR7OqtF77hhfoIUZQeMGPjNBUMGdDGy6AWlNHeFQ
	RgaW6AH4Ob4WBTt4BYK6bnxx8opGoxWe6pC1Hmprz4gKjlceLa5qyvlG2a170Yx4
	wGlo5CLGS3vtgluek61SkrrUPMwivxbflkNPRhE31Chwbw==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjr6gtc13-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 09:11:05 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-5602bc25cd4so7293601cf.1
        for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 01:11:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797325864; x=1797930664; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=MkgvYmZQvRRKbVzqvksY0TF7nSZW1eJF1i3QNw28Rec=;
        b=kAOkFNpG++stgjl0+cz/lMHKMicf2b8dG7Tjc9iKCTOIWO3P2iEZ7ybkyLtHFAYQf2
         icRAnDiTfDZ/7lVoOwbW4uZGGOBOj2iuwVUQMbnuqJ8r1PQvrdZI3dmEgT+AN22wnd9M
         4D55/yzjA00RG/aRPARJrQP8kUBIFjatjz2Xmo01H+iI4fCvWapTULyzhrttxEiejDJQ
         9Wrz+4KrCKZ2gxdL9qBcfaSwc9t+t5UAlOmrdCnxbs5P7qZ7y9+LB707zW57ekgAG61w
         uzehvxMnB4WDoGWn5QZbhWJge/8/ExNflBSfo4VIECSgPvVS0uwc7vqtoXYXDqPiF6kQ
         dLhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797325864; x=1797930664;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MkgvYmZQvRRKbVzqvksY0TF7nSZW1eJF1i3QNw28Rec=;
        b=rFJQK7Ibo8shsCx+ShJz7870lC60TFoPROPKLfxfZx9hSQUO+UBypV4Av+ag+262eo
         NOhuv455DKg2xSF1gu+tb61JZDtl5cfBZy/DNk3A2ySXA2RKmOvMxjEZLRJMMQ70g9LM
         YC1rsowjWHZ6j/5/V6wpN17b3XQg/9I8NSx9hbN8WsM0AoPj5b0MWDFQNkGWm5yh05g9
         PTPFPTXnPsFbUGD5J3BLcMJLf4I4a9dLZ24CaCC/IjdFRCU2giCBZoWE7AoOhGPVlmZ5
         y9fKKzZTkh3O/rMdso4PhXr18QVJZHzy09TG9P0Ll6A8eXfzs5F/l5Z3YjaK/KPItq94
         tYYg==
X-Gm-Message-State: APuU4Z8Gaz1Y5Xs9KdaWekvCa2xYSo4Awlydt0DV+tx9rCbmk3SXdBG1
	RrsMoEmPzM4E0XrhH242RoogfmqWIGy/bnSP9LdzzHv6O6g+EMyscMdzlm3eL8+y2ZYWzH9mxuk
	3O1SCXBsALNG97xidxTnrfI9aX+jnUWK4gubRZ81jAkCxPjU/5WgmZnCLKPjkZpo=
X-Gm-Gg: AZFdTZejTmOG9chIyDDABluVfvX8LIvpogz0Vbi022IzCCBt6wkg8MAfvkfMgqgpJSF
	REMCXoYPD8vg45o1skaTrsb5mBQXbIOCYM+SY3vwC5zmS8ybljKSJcMM3+HeKB2oqjP/tgTZ3T7
	EQDz2S0QAqJQFvR0UFLo5S0QcLnq50q69G4/xyikjEOvnjyk/USzx88SGw7cteywlVPQP6fvUyS
	8FYc2k48NzeyznWXfXidssI7FJmizKwSq0EME5s1Da9wV3IvcePxqoW2XuygpDwgZ4JLDgCV0yw
	lxyWG0wxwRbZ0wzNxo7GgTUbmYJxIfGVZqy+kgFnvuaIbmn+01hSaiqKtEi69Ipxt6OMILTBAEA
	UkbwqD2DVffo8q8UeC4VfIQyBnd+VJ53ru+hlnutfSjlQmwOddJhr9GWd9WQ9wjBlR83i2n1y+r
	8=
X-Received: by 2002:ac8:5d09:0:b0:536:6902:daea with SMTP id d75a77b69052e-5602fdffa87mr35784161cf.23.1797325864132;
        Tue, 15 Dec 2026 01:11:04 -0800 (PST)
X-Received: by 2002:ac8:5d09:0:b0:536:6902:daea with SMTP id d75a77b69052e-5602fdffa87mr35782911cf.23.1797325862278;
        Tue, 15 Dec 2026 01:11:02 -0800 (PST)
Received: from localhost ([130.25.106.143])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95f295279sm2006341f8f.50.2026.12.15.01.11.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 01:11:01 -0800 (PST)
Date: Tue, 15 Dec 2026 10:11:00 +0100
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
To: sashiko-reviews@lists.linux.dev
Cc: bpf@vger.kernel.org
Subject: Re: [PATCH net-next v15 5/5] net: stmmac: rework stmmac_rx to
 support XDP rx multi-buff
Message-ID: <ayEEJM1cU01N3Cod@lore-desk>
References: <20261211-stmmac-rx-mb-v15-0-ab1c157583c7@oss.qualcomm.com>
 <20261211-stmmac-rx-mb-v15-5-ab1c157583c7@oss.qualcomm.com>
 <sashiko-outbox-265383@kernel.org>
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
	protocol="application/pgp-signature"; boundary="rOTWE3xz8SYRLVBR"
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-265383@kernel.org>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzNiBTYWx0ZWRfX9ca3Fm7qJc86
 NJ0BDXgrjK07zvqO3/kHhG87e6DSLDG99PB/DLseiBawdvi4VViC110s5Fv7y6GaXB1NC68Lxck
 KzUyu52iYlTLPsAJsmV9dR7Bt4tEp2o=
X-Proofpoint-ORIG-GUID: sTxWh_T2J86zuZl5NPKydJwSSaEhCcTi
X-Proofpoint-GUID: sTxWh_T2J86zuZl5NPKydJwSSaEhCcTi
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzNiBTYWx0ZWRfX44FnbW/YVUGi
 /1m5Hk13u7bKCg4uU8Ms/J7SxaWYCPQWp0teOPfrEB0RAzL13Sg4KkY+qhFh6Y79orxgOT3Po17
 rqsdpZzgeel4bdKt01+V6u92ChtzIcIV5OQrgXrFZehsnBbaWgg+03rCVMGGfL10KS3x0KYaM9c
 Xp4qNyiIr9eEpkB5zKe3wIPicSDGmW2kAwEuO/GLbtPdExkCxZC3SnyQWQgG6vfHVERFRO6x7Rf
 ViWMdvT1I9E8brN+2hP5s1J0cxSH4S+Clqoksc1Jmj4CA6PsUzPl53ehPDgMhiR8Jwdb4idkwmZ
 PSPOV8umY05uF+YqzSLaZjaZITGwTBp7sb3D/lY2PhtmbFafQ159hGr2mlmSAZ2rPPmhiq3ALJ0
 Kc++wB5Kf5xLDOA4AyIvH/DMYaFoin0fGVimznOqIMqUGpJv6QVLMNqlZ/5QUT587c+poHb//fm
 k8Lq3zFDzzdjS0ZFZhA==
X-Authority-Analysis: v=2.4 cv=QsbLTlyd c=1 sm=1 tr=0 ts=6b210429 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=S00WxFU/ru2S6GfaO9xsmw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=1XWaLZrsAAAA:8 a=c92rfblmAAAA:8 a=9-oL1CDOUuLdG9KjWioA:9
 a=wPNLvfGTeEIA:10 a=g3VtOdpvn6sPgSsHZeEA:9 a=uxP6HrT_eTzRwkO_Te1X:22
 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 malwarescore=0 phishscore=0 bulkscore=0
 priorityscore=1501 spamscore=0 adultscore=0 impostorscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150036

--rOTWE3xz8SYRLVBR
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] net: stmmac: TX descriptor length overflow in
>   stmmac_xdp_xmit_xdpf()
> - [Low] net: stmmac: stale xdp_frags_truesize after
>   xdp_buff_shrink_tail()
> --
>=20
> commit 044f810601a0470c044579244ba47600cb00338b
> Author: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
>=20
> net: stmmac: rework stmmac_rx to support XDP rx multi-buff
>=20
> This commit reworks stmmac_rx() to accumulate multi-descriptor and
> multi-buffer RX frames in an xdp_buff before running the XDP program and
> building the skb with xdp_build_skb_from_buff(), and registers the page
> pool fragment size via __xdp_rxq_info_reg().
>=20
> > diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/driver=
s/net/ethernet/stmicro/stmmac/stmmac_main.c
> > index 69eb78a7fcc77..d6c9bfa25338b 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> > +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
>=20
> [ ... ]
>=20
> > @@ -2353,6 +2351,10 @@ static int __alloc_dma_rx_desc_resources(struct =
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
> > @@ -2364,7 +2366,8 @@ static int __alloc_dma_rx_desc_resources(struct s=
tmmac_priv *priv,
> >  	else
> >  		napi_id =3D ch->rx_napi.napi_id;
> > =20
> > -	ret =3D xdp_rxq_info_reg(&rx_q->xdp_rxq, priv->dev, queue, napi_id);
> > +	ret =3D __xdp_rxq_info_reg(&rx_q->xdp_rxq, priv->dev, queue, napi_id,
> > +				 rx_q->napi_skb_frag_size);
>=20
> [Severity: Medium]
> As reported by Willem de Bruijn on v14 [1], can registering
> rx_q->napi_skb_frag_size with __xdp_rxq_info_reg() let an XDP program grow
> a fragment past what a TX descriptor can describe?
>=20
> On 16K-page (or 64K-page) kernels, rxq->frag_size is 16384 (or 65536), so
> bpf_xdp_frags_increase_tail() can grow an offset-0 secondary buffer
> fragment to that size.  On XDP_TX, stmmac_xdp_xmit_xdpf() passes segment
> and total lengths to stmmac_prepare_tx_desc() without bounds checks.
>=20
> On GMAC4 and XGMAC, dwmac4_rd_prepare_tx_desc() and
> dwxgmac2_prepare_tx_desc() mask buffer length to 14 bits (wrapping 16384
> to 0) and total frame length to 15 bits, causing malformed frames or TX
> DMA errors.
>=20
> On legacy ring-mode descriptors, lengths above 2047 or 4096 bytes also
> program BUFFER2_SIZE even though stmmac_xdp_xmit_xdpf() never sets a
> buffer-2 DMA address.

This issue is already fixed in the following patch:
https://lore.kernel.org/netdev/20261215-stmmac_xdp_tx_unmap_fix-v3-1-31bc45=
6967ff@oss.qualcomm.com/

Regards,
Lorenzo

>=20
> [ ... ]
>=20
> > @@ -5885,6 +5889,25 @@ static int stmmac_rx_zc(struct stmmac_priv *priv=
, int limit, u32 queue)
> >  	return failure ? limit : (int)count;
> >  }
> > =20
> > +static bool stmmac_build_xdp_frags(struct stmmac_priv *priv,
> > +				   struct stmmac_rx_queue *rx_q,
> > +				   unsigned int len, struct page *page,
> > +				   unsigned int offset,
> > +				   enum dma_data_direction dma_dir,
> > +				   struct xdp_buff *xdp)
> > +{
> > +	dma_addr_t dma_addr =3D page_pool_get_dma_addr(page) + offset;
> > +
> > +	dma_sync_single_for_cpu(priv->device, dma_addr, len, dma_dir);
> > +	if (!xdp_buff_add_frag(xdp, page_to_netmem(page), offset, len,
> > +			       xdp->frame_sz)) {
> > +		page_pool_put_full_page(rx_q->page_pool, page, true);
> > +		return false;
> > +	}
> > +
> > +	return true;
> > +}
>=20
> [Severity: Low]
> Does passing xdp->frame_sz to xdp_buff_add_frag() leave
> sinfo->xdp_frags_truesize overstated after FCS stripping?
>=20
> When a multi-fragment frame spills 1 to 4 FCS bytes into a trailing
> fragment, xdp_buff_shrink_tail() in stmmac_rx() frees that fragment via
> xdp_frags_shrink_tail() and decrements sinfo->nr_frags without adjusting
> sinfo->xdp_frags_truesize.
>=20
> Because xdp_build_skb_from_buff() uses sinfo->xdp_frags_truesize when
> non-zero instead of nr_frags * xdp->frame_sz, skb->truesize is overcharged
> by one page_pool allocation whenever at least one fragment remains.
> Passing 0 here avoids this since all stmmac fragments share xdp->frame_sz.
>=20
> [1] https://lore.kernel.org/r/willemb.2f46da59961e7@google.com
>=20
> --=20
> Sashiko AI review =B7 https://sashiko.dev/#/patchset/20261211-stmmac-rx-m=
b-v15-0-ab1c157583c7@oss.qualcomm.com?part=3D5

--rOTWE3xz8SYRLVBR
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCayEEJAAKCRA6cBh0uS2t
rEURAP0dFgcRNVgobRg2DD2Yr1o/X3lIvzMabYMkmLYVbifbYwD+M/2R9Dl/oz9+
Zydt2Bu373YTjykOAhzUorSyEiVe/Q4=
=lx9T
-----END PGP SIGNATURE-----

--rOTWE3xz8SYRLVBR--
