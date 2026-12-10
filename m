Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796921327;
	b=d4NQ8Tx7Z0wR0jfW5EJVZFWfLxTjBayWD/cz6YcROqe5AsgHzikhRD5UcKu8L2snbnou
	 WBk0AV6qXJgRn3ld3yIfVdLlXN9nzwjVOWkHC5NvuaW+GDrbeRoK74Hm7Q6iQ5cEEaD63
	 x9UoEMC149Buw0/+x1f7TRtijIyJyBXVP6TmRgdhsmsO0Vy5M+WBVSoUzjamHQs+S5z7e
	 Ppao7gHpmYpuvNv/5YKKRUCCF02u8pwzpodr6sJmEVszFXqOJ6Wd948L1sxIah2lH3RdN
	 7B783QkEhOlajOL5foIVHbPQ6gkTtdUTJuZo5rn8GoPqoIksMBuXTILQRf0Gf8FkzqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921327;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=rL3jMPJjmP8tNPVcg6AXD81D4nAD2fih/IhxaeYmxEE=;
	b=mpWlujjATDeY5OfO7I5ngmPY50kHTFFp1ZdMyr8m6Rur1/9sWrPd4drRTBwNvUXPwoNZ
	 EfZlJgdMT6w6iWYDVewV7gINtvvKzpl+T9ahiRfCVPpDtRs7VSyGi3GI6rnh5or9cSJps
	 hwCVto15e7taBCsBFwrlRqYjO9sszDaj7OGvzST7SCKh+4rFf7N5P2XeW/zHQf+rhKm0d
	 e2wgRQlMVR6oEpE+Hw4nU8IiPn1vHJN4pzb+ZaE0TbNOMVcx9BhIQXLZTzgZQsdNAZcMv
	 2n0HuX27aIiZlSar+hWxQ/EDFuYhmnAK2ktNNb/EOi/VbdC5gZh4NLXzze/dwRaPNsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Phs0OBl0;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gsUeTfov;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21A0D606A6A7
	for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 16:48:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21A0D606A6A7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Phs0OBl0;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gsUeTfov
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAFriqX2668838
	for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 16:48:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=rL3jMPJjmP8tNPVcg6AXD81D
	4nAD2fih/IhxaeYmxEE=; b=Phs0OBl0sT/yYNBa8vuPZ7pzma0iOOMOmL0a0LIB
	CKH+HN3hZzluuHGVzn7pyfJMLVS3G9wXunaZgFQz4jKfWyskQvo3G0rM+S+prBUq
	Yi7uehuSfAA0nBKdMcvXQsOPKcKgMWhHYz9WRmHOA1mTOxxmBVcLDU/4SLiuoFv3
	n+fjz0XjTyVa2rCZXlUe1UvT/bn9h1TMkO42Bq5vbGru0wooG++kTJvAU5f9pgEt
	Gam/qwr3uxgTd5Q7JgttwVW8VPBSE0IFLGNl5O5glSZctP71Vkj1RnQYYYaPDm6L
	DXLp44yKqHTMOivZ7UnEQzGY3dM8kzkcNmXH7t4v4Hq/Rg==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jft7s1pvb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 16:48:46 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55e521df962so10869281cf.1
        for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 08:48:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796921325; x=1797526125; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rL3jMPJjmP8tNPVcg6AXD81D4nAD2fih/IhxaeYmxEE=;
        b=gsUeTfovPPAua5UCFtP5xnPbfAc+JIFswKEh7IRGfGSTQvhUaUQqa6Ve++XfXRAHmm
         hs56sO3ppY+U+LYsD1IbhlECzydPj9jnvQz3xi3vDmr4XWyDBKPxRINTrl6GUBiwOjRg
         61jx5Iya9ickq+XY3DusxxgSfW4zPNNstp94rPHNO3idLZJX2de8pIKO5AkUcrwll7Wb
         2C7x1FL/MJ5SpnkJbI7gEvV2SUZQD3kYVH1Ot2Kh2aYih5Gwooy4L/dMxqQgc2u1WRjo
         svO38PHGd4w8pf0JxnO0yZAS7JUNDSgsO9OlQ1AQudyFeXfsWB5Zt6PrLEEMM6n96t3x
         JRBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796921325; x=1797526125;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rL3jMPJjmP8tNPVcg6AXD81D4nAD2fih/IhxaeYmxEE=;
        b=pP2YiVfWmQtkBssLHfDWybyaBA+BLRiFCKGzepM/hyr4TCt88RepYd7XuzoKd9OkxV
         nQYJzHRKM2Q0QE9pOcbRBZleooJ+LMHr59OYcH+ak2/Rv5KbV2iStyQVDNJOnnpL5UEB
         W/Xb1evDUMJ4c8LSegs34GWdUr5TPiSurnasANmWF6zjF/ljv4sKWVaqiYSKXqzcAxrE
         l/P8JJrNZAxQyfAuIZo0vP3ipsOrVuqZ/Ipi3olHAP9qg4f+f3ULZt/TglUYRtElUGht
         XvW6LtLPX7Q/ui7w4V0xckSZdZshjRk7DDTXniguquvt7n4Je/KtArD6kK0t37c30m6p
         vnOA==
X-Forwarded-Encrypted: i=1; AL+hErH+gN475DHAoamKd5YzCmYCvPUXd9NnMgz6/ulfIFwVJ5Alrysbb51F0iHNAH9gVf38ojI=@vger.kernel.org
X-Gm-Message-State: APuU4Z+4u+k/E3C9ifAKtz3u2iCk1/cOk8y/LTaSIE/ewIxbbEgAeLfQ
	n8ldhS1DLqaMOlVQwfH26+fIr5l8oWy8GtmmLWmEK/aBnL6fkmSVFAmw9F8INxhBpA5nd/ckJsP
	cJn+VEUYXncN/RWBJkjSb4QcFLqxcpJrxJ5bb4SiPucVrAimZO2F5RnQ=
X-Gm-Gg: AZFdTZcuPICtK7GiruUea+2VSgdM1ik8W3WXQ7ES+1xJM9RmpWlgLic2ahijNOIeAHN
	J2A7hBW2+GbEM+OyvHgaRcIKfPd5wCZkXdugpZZWLMFGrI65D7YBgY1To3faaVJelHEfGBXiWg0
	ACvHt2Ro88NXoIaNZjB+p4M8haXU50vck72NtvnJ/oa4zV6oj32Gci5zi7RaHtJsVPqRHI69kF0
	BwRNmZar0bu+ubcfjTvhNFx1BYlF0eerS+HqQMeG+gpfkq3R1fmXlAj4YLUyeqz7hlUly9/XSLm
	hACoNgEOPXHPBYv43LgQ1lDtNGp5wULle2iuIi7G9qQpXddCi5mNtgsyf3tC/dh0rSMVGcmi4J/
	yMvNX2rSlItz9cbBBTV7xJppVQQVQaeLlJzqvN3HTcobSG7CPCdlp6xEXRs94Z/k=
X-Received: by 2002:a05:622a:511:b0:536:7085:1a7d with SMTP id d75a77b69052e-55e990fe6f0mr3742961cf.46.1796921324889;
        Thu, 10 Dec 2026 08:48:44 -0800 (PST)
X-Received: by 2002:a05:622a:511:b0:536:7085:1a7d with SMTP id d75a77b69052e-55e990fe6f0mr3742171cf.46.1796921324058;
        Thu, 10 Dec 2026 08:48:44 -0800 (PST)
Received: from localhost ([130.25.105.85])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2706be58sm1717385e9.8.2026.12.10.08.48.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:48:43 -0800 (PST)
Date: Thu, 10 Dec 2026 17:48:42 +0100
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
To: netdev-bot+sashiko@kernel.org
Cc: maxime.chevallier@bootlin.com, andrew+netdev@lunn.ch, davem@davemloft.net,
        edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
        mcoquelin.stm32@gmail.com, alexandre.torgue@foss.st.com,
        ast@kernel.org, daniel@iogearbox.net, hawk@kernel.org,
        john.fastabend@gmail.com, sdf@fomichev.me, boon.leong.ong@intel.com,
        netdev@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        bpf@vger.kernel.org
Subject: Re: [PATCH net] net: stmmac: reject XDP TX frames exceeding
 descriptor limits
Message-ID: <axrX6qQ3597kJ2fx@lore-desk>
References: <20261207-stmmac_xdp_tx_unmap_fix-v1-1-061724dd4624@oss.qualcomm.com>
 <179691515908.3148.17619541300451427670@kernel.org>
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
	protocol="application/pgp-signature"; boundary="xUl39xo3FUXBchab"
Content-Disposition: inline
In-Reply-To: <179691515908.3148.17619541300451427670@kernel.org>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2NiBTYWx0ZWRfXzg7jMHRiSxHr
 9BB3XlANygQ9mHsi4G0y0ORBDaSVWgbARF/aF6NRtj1YQC7hmDdVjuPFMis8+qj6zWTOi0z8vOw
 TlCkeNmMj/DYHsovghmSCfZ4nZNxh4eYKkVIeFHkbgC6z9b5q+eWVf3rtFAGSEhx95+4I8zrZ30
 6u4DeGVs9fp185P/ksLIVL8UQo0dZOspO6dTh1EYFIm8mj7tFTVSMI0fXgY0Q3ozVgoKiMK1/QZ
 QO8vF663SYTcbLSCdOwMOeWXPt3T7XuCbo3SnpbdH47n+1VBt0yWHFn4f5iz4J6SREhJHWbWup2
 43fZ7n1bZObe2d8tAggRBWF2Ds/wA9iIV8hVjD9+5pxAKzaBKv9JBwJjVxCLmGghMbzGTIHObna
 CSQEMAnWedapgI3IX6eLAQhYSUqKvKp+/I9NFPF86X/Byh7J5Rg4eAi8NTASRmFpuP4sl2W/ML1
 Ld6F0YTUOg/k5cOwOSQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2NiBTYWx0ZWRfX/muukoPerB2S
 H9fmEgMxVy8k17F+V14QzFP94fef5BgXgp7XNx/HSPtbXFY8kdqLXCH3AxjJglpaHagtl8CNQ9k
 euwgSu2we7LXnSzQB9OkegSlJe+tIxk=
X-Proofpoint-ORIG-GUID: zw1rfkHRBJ1k1G7INyujk5zRf9ym3qs6
X-Authority-Analysis: v=2.4 cv=FuaQbGrq c=1 sm=1 tr=0 ts=6b1ad7ee cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=RcFDq6c+avmIvxkL9iwlxA==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=9R54UkLUAAAA:8
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=PJ5TU_-BjCZ0myKeJwgA:9 a=QEXdDO2ut3YA:10
 a=AmTsJE-GJByBFe-M-dQA:9 a=kacYvNCVWA4VmyqE58fU:22 a=YTcpBFlVQWkNscrzJ_Dz:22
X-Proofpoint-GUID: zw1rfkHRBJ1k1G7INyujk5zRf9ym3qs6
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 bulkscore=0 adultscore=0 lowpriorityscore=0
 priorityscore=1501 malwarescore=0 clxscore=1015 phishscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100066

--xUl39xo3FUXBchab
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Dec 10, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issue(s) to consider.
>=20
> Critical: 0 =C2=B7 High: 1 =C2=B7 Medium: 0 =C2=B7 Low: 1
>=20
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
>=20
> - [High] The patch fixes descriptor-length overflow in only one of
>   stmmac's two XDP transmit paths.
> - [Low] The new GMAC4/XGMAC check in stmmac_xdp_xmit_xdpf(),
>   xdp_get_frame_len(xdpf) > STMMAC_TX_MAX_FRAME_LEN (32767), can never=E2=
=80=A6

ack, I will fix the above issues in v2.

Regards,
Lorenzo

>=20
> --
>=20
> net: stmmac: reject XDP TX frames exceeding descriptor limits
>=20
> This patch adds stmmac_xdp_max_buf_len(), which returns the largest buffer
> length the current descriptor type and DMA mode allow. stmmac_xdp_xmit_xd=
pf()
> now drops any frame whose head or fragment exceeds that length, and rolls
> back the descriptors it has already programmed. On GMAC4/XGMAC it also
> rejects frames whose total length does not fit in the 15-bit TDES3
> packet-size field.
>=20
> > diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/driver=
s/net/ethernet/stmicro/stmmac/stmmac_main.c
> > index 39a65e9753ab9..7b30914702b68 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> > +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> > @@ -5294,19 +5294,31 @@ static unsigned int stmmac_rx_buf2_len(struct s=
tmmac_priv *priv,
> >  	return plen > len ? plen - len : 0;
> >  }
> > =20
> > +static int stmmac_xdp_max_buf_len(struct stmmac_priv *priv)
> > +{
> > +	if (dwmac_is_xmac(priv->plat->core_type))
> > +		return BUF_SIZE_16KiB;
> > +
> > +	if (!priv->plat->enh_desc)
> > +		return BUF_SIZE_2KiB - 1;
> > +
> > +	return priv->descriptor_mode =3D=3D STMMAC_RING_MODE ? BUF_SIZE_4KiB
> > +							 : BUF_SIZE_8KiB;
> > +}
>=20
> [Severity: High]
> Should this limit also apply to the AF_XDP zero-copy TX path?
>=20
> stmmac_xdp_xmit_zc() takes the length from the userspace descriptor. It
> passes that length straight through as both the buffer1 length and the
> total frame length:
>=20
> stmmac_xdp_xmit_zc() {
>     ...
> 		if (!xsk_tx_peek_desc(pool, &xdp_desc))
> 			break;
>     ...
> 		stmmac_prepare_tx_desc(priv, tx_desc, 1, xdp_desc.len,
> 				       false, priv->descriptor_mode, true, true,
> 				       xdp_desc.len);
>     ...
> }
>=20
> Before that, the only length checks are the EST max_sdu check and the XSK
> core's chunk_size validation. xdp_umem_reg() allows a chunk_size up to
> PAGE_SIZE. stmmac_xdp_enable_pool() only enforces a minimum frame size.
>=20
> On normal descriptors in ring mode, a process with CAP_NET_RAW can bind a
> zero-copy socket and post a TX descriptor with len between 2048 and 4096.
> That length goes through:
>=20
> stmmac_xdp_xmit_zc()
>   stmmac_prepare_tx_desc()
>     ndesc_prepare_tx_desc()
>       norm_set_tx_desc_len_on_ring()
>=20
> norm_set_tx_desc_len_on_ring() moves the excess into the buffer2 size.
> However, this path never programs des3. ndesc_set_addr() only writes des2,
> and ndesc_release_tx_desc() and enh_desc_release_tx_desc() only clear
> des0/des1.
>=20
> Wouldn't the MAC then fetch buffer2 from address 0 or a stale address?
> That is the same ring-mode problem the commit message describes for
> redirected frames.
>=20
> In chain mode the length is masked instead. On normal descriptors, a
> 2048-byte frame would become a zero-length buffer.
>=20
> Enhanced descriptors in ring mode and GMAC4/XGMAC also look affected when
> PAGE_SIZE is larger than 4096 or 16368, for example on 64K-page kernels.
>=20
> The subject is "reject XDP TX frames exceeding descriptor limits". Is it
> intended that the two XDP TX paths apply different limits to the same
> descriptor fields?
>=20
> [ ... ]
>=20
> > @@ -5321,6 +5333,16 @@ static int stmmac_xdp_xmit_xdpf(struct stmmac_pr=
iv *priv, int queue,
> >  		return STMMAC_XDP_CONSUMED;
> >  	}
> > =20
> > +	/* On GMAC4/XGMAC the total frame length is stored in the 15-bit
> > +	 * TDES3 packet-size field (TDES3_PACKET_SIZE_MASK/XGMAC_TDES3_FL).
> > +	 * Checking each buffer individually is not enough because their sum
> > +	 * can still overflow this field, for example for a multi-buffer frame
> > +	 * received via XDP redirect.
> > +	 */
> > +	if (dwmac_is_xmac(priv->plat->core_type) &&
> > +	    xdp_get_frame_len(xdpf) > STMMAC_TX_MAX_FRAME_LEN)
> > +		return STMMAC_XDP_CONSUMED;
>=20
> [Severity: Low]
> Can this check ever be the one that rejects a frame?
>=20
> The comment cites "a multi-buffer frame received via XDP redirect". For
> redirected frames, __xdp_enqueue() in kernel/bpf/devmap.c already does:
>=20
> 	err =3D xdp_ok_fwd_dev(dev, xdp_get_frame_len(xdpf));
>=20
> That limits the total length to the stmmac MTU plus 18 bytes. While XDP is
> attached, the MTU is capped at ETH_DATA_LEN.
>=20
> A devmap egress program that runs later from bq_xmit_all() cannot grow the
> frags either. bpf_xdp_frags_increase_tail() returns -EOPNOTSUPP because t=
he
> devmap rxq has frag_size =3D=3D 0.
>=20
> XDP_TX frames are always linear, because stmmac_rx() drops rx_not_ls fram=
es
> in XDP mode. The new len > max_buf_len check already limits the head to
> BUF_SIZE_16KiB.
>=20
> Together these keep the total well below 32767. If the check is only
> defensive, could the comment and the commit message say so? Both currently
> describe it as closing an overflow that can happen today:
>=20
>   On GMAC4/XGMAC the total frame length is additionally encoded in the
>   15-bit TDES3 packet-size field, which the per-buffer checks cannot boun=
d.
>=20
> [ ... ]
>=20
> --=20
> Sashiko AI review =C2=B7 https://netdev-ai.bots.linux.dev/sashiko/#/patch=
set/20261207-stmmac_xdp_tx_unmap_fix-v1-1-061724dd4624%40oss.qualcomm.com

--xUl39xo3FUXBchab
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCaxrX6gAKCRA6cBh0uS2t
rFXCAP4p4vZOueFmxv349g+G5qKhb1RpiOEQISzMwlQCs9sWhgEAqbvSm9rhRA0X
V8+5ZgAPbHsrQhiIQ08aJUj3WMTNnQc=
=wu89
-----END PGP SIGNATURE-----

--xUl39xo3FUXBchab--
