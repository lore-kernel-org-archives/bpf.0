Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798186505;
	b=CxXRYGh2x5PpuLFTT67SnUkZWuqIGik4A8oQ81w17xze5iR3To2KoAN5MayoMwXVQ3xM
	 5qK0uFJnGjkFm1f0f7jgznmi+/VkUNSklP119Tm89heSHY+KMLFuApzgfFqPsS1OKSQRE
	 Zd4rs4e+OUVxGyDzNR4fHms3SoLnGkFffBjRgMPHuJ4v5Wxkjo8SImMn7U+n01T9Bjp8Q
	 3HsLqIQLfCMe37LE1ag4oH033gRe0YRPceXwGeKtiWTU40vU49qP3EK+rOAsonwg+DNFW
	 PVQk7Kx1J8BxAVypVlKIvHKNdmeeTlWV0TaluTRgsxMeaKBb4Gkk1jhBP5bFpmLxitg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798186505;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=qYFbES5XC568WoLNo0H9dFm4sXgVvNA1ljw7eCvVN60=;
	b=HBzy4YRaZbZK3RJaB3bRrqimpKbu0fdvaSFOffIzwLGQ5QK67zQcXTdsPqj7Z+b+uRFS
	 X6JNXZiStD3tU+VgqQDXODsg4GmRRQZICYkGslGf0hMsZmu7sxlPxbDVrkck+acdTq9BM
	 RM6hwQR1qYWbkWsZnpmm6OHJT0kChQA3vLcyUW5ZWq0+xDegHvkJuixKwLSPNl6pm8tY5
	 PIgS5foARp4ZuCAxpMEr9AYelrJo5rPqmLywTdGO87sE1chU6GMdf/iDmgJbhTrIBCHBH
	 Qulad7WTDg2y2F9dq2qwamaiTWv1QQ5Y2nJSxADGoWNOVVZEj1LTs8H/eBODSQF7z5A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QUrdAD97;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UytKNJzK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5801D606A31F
	for <bpf@vger.kernel.org>; Fri, 25 Dec 2026 08:15:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5801D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QUrdAD97;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UytKNJzK
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BP86ABO2904164
	for <bpf@vger.kernel.org>; Fri, 25 Dec 2026 08:15:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	qYFbES5XC568WoLNo0H9dFm4sXgVvNA1ljw7eCvVN60=; b=QUrdAD97pni5DNQg
	MiHnp7pk4jaRl9nxfsXVP1q7aS7rN2f0gA7qOLRG2IbXk1I7ET/KDT414O8HCYCL
	/vS+vJXpu1MtROIgMDfVHyE/JtlbFnH0301fuzdW/YzJ84cBTM5rH3tNfd4Mo2ex
	a62XtfqRxO3ljSvAScCf/76P2CnnJocBtgMwZ5ZAc1yA6txV5JPsz3vmo3Utf+3G
	D1iUi/eIp8xd7rJvyzHSCI4v7LzmnxDR2U5h4bxxXK8z6XzwSFrE5PZnDiXLdB0W
	zMtji9jYCFyhbxqhiYB9j8zH8f57WbrCobVZOuYXiya0WhU5YGtaKhtHYQkypC1p
	b/dMVA==
Received: from mail-yw1-f197.google.com (mail-yw1-f197.google.com [209.85.128.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jsk46r86y-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <bpf@vger.kernel.org>; Fri, 25 Dec 2026 08:15:03 +0000 (GMT)
Received: by mail-yw1-f197.google.com with SMTP id 00721157ae682-8b0d978e4faso52590647b3.0
        for <bpf@vger.kernel.org>; Fri, 25 Dec 2026 00:15:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798186502; cv=none;
        d=google.com; s=arc-20260327;
        b=gy9I3gVWeK2ChT9L83xaZPVsSQUsckn8kP+nSCRM5BgbVQ1vDQ+tTJGNm4BRqBsj0k
         iWuWe9on3uWBPh9NgivFvgIiYm3F8Rx3ju0L6ieQxDuXB2cRrIg6PFCdOPNo1hl8Dq7o
         IMPo24zUNiOTFIsGp3BJP56/ypeHrHXQoGg72I5w1VFqpOxoWUzNPDc7zAtgz8Nq71zx
         oawL2wvB/Jxbvpq67FeNbrik28Y6/n7RS0nfkvZxZlPsE/bE86fTiaZ7ABKdK1bAOULm
         UG+9VNuQOWJxa00nBN+KhWYfTWKm/cQcs4ov2BYhqaKN7zZX9N7Cib9RCkR/sIc+PRDY
         LQIQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=qYFbES5XC568WoLNo0H9dFm4sXgVvNA1ljw7eCvVN60=;
        fh=ybfHuNZF+wFpny/HxpqrSwtpPHn6QAmgd0TKwZHKoNI=;
        b=XziKmzMq6p/c25/xMvUUyq/GcoCp3YZhGOlU7p4nfSeb9j2h5GGBvaOoLhvcTDdd+c
         +ntVEy2Ydred6GigHI5Ss1V4kdFMaef9H1wuk17nEu+0EWn9nYm2t7LQve2KKyvriI1Q
         D1GGTLd86z6+JAYQetlskxhPnskcuWZRbP2jdmtTch+uSBQxw1+DSw5SHCFhNfqD2Kl3
         v14+wZvk7kXRYeqqE/UtgSTYpOoUPeP8OFATuHc2GnZ765QEXyVSCz1CfIwXqjfrtutm
         G+zuln/H7kV2g1WoNbaMokWQJCe/kFHeneD1puUI32lU0o+y1hiVTkLDutFJIcPRaOim
         IyaQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798186502; x=1798791302; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qYFbES5XC568WoLNo0H9dFm4sXgVvNA1ljw7eCvVN60=;
        b=UytKNJzKu+OnDDM6Sp3phKwbiC/4adlXAtPuY9+cOl23EgZoCf7ITAMxaiyFePR38M
         EXMvEZygh3g6zYGAWd2WP6PGxV7tXxB3uVCTI41LU0YiHGamoH9hMqrSNwfaWw9AHIn8
         sQUQkBWrdlCkhb5UZwBs7C1C3sVT3DDK5ri7FsD4w79HHjFIk9mihPri0DgWvrG16b+7
         GMXpG9cXzPnJYFYgg41fkZNJzSJSDBK0/jyDYO6IbTur0EXoXD32bnt3maVeqiS/z+xs
         ysKuA/HJFvJB+mmXInP76mhSInQt576Sk8Jtk+C2uKoQV81X36YpafhSobEfGczjQyNH
         Woww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798186502; x=1798791302;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qYFbES5XC568WoLNo0H9dFm4sXgVvNA1ljw7eCvVN60=;
        b=iH5KIQAWYL2jK0doDV/iWeHnVMm8ROtbEMeVfSZtPTAhOx3RN8Jhv3X5ntwVSohFUA
         Hi9LIcu0ED5EJy3onXXRB2bVtszFuGYXUOShx5+ewlC6pjpD9j+pht+Cs/M5AIT9xFRx
         fKOh0IyG7Sio3J01WjGpMzHCYGuQV009h4gx3rik2ektdJAzA+IDkaVqyGOvnDX7Au3Q
         nKWZTMGnjFL3uWs2DlwymhOiiCYbgJ6u3GDbXAwQNK1U9NyhHQI2hxrYwGtHnyYEmvKz
         qMiy1bXsZX8d3hB1bfUWBuu5T+GQkRg+ozpLSKFCP9uDp5YZtGFhgsDbXSAbzg7XdVy9
         eh/A==
X-Forwarded-Encrypted: i=1; AL+hErHFYCMntDs+4iZ/EY2BKktKBopkalP7xIryBQ9Yfw+3HqIUyrLw5QzGNadv97wlrvODflE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGtOxKEiQKRvTW34LRJW5CMC56b8gcZJZdsTJJdAC1/HhXxc6Dp
	10S/C5n1OKzxCPeQfpu16wWwSpq6GdxUq1d1gvMV6Y+fxI2Og6FEJxHlm8xNZHaPOZtteE5OHwa
	PBcAu+Xr3CmX4Q+EZZsGd1N7Vq37mmbPaHjgtnLFDYf0EBXZfXiq17uX2bR9QOlptqAm835tkI5
	H8QeRCuOMpLpdhqr9jt0pZ/P3TIh3KEw==
X-Gm-Gg: AZFdTZfjxMrNYiKIuAcDr8XzOL8344AtbWVY7zcqNHF4WVsP9XRmYYhMdZ2/xrgt1vY
	sMjLMNXGmM9IKC1bWlSn90jy+/4tdUYRPlqcoCrNthWPlo/I7EUcSjcUssp4sxpodcFSVaU6Qf0
	IBi75010du51NZNShVIYf8mgdRUqD/OfUpjE+HnYVhAnqpBpr5v+19pFCLH2MT/fQoDy4m
X-Received: by 2002:a05:690c:6605:b0:8b0:f0cb:80d9 with SMTP id 00721157ae682-8b91931f10emr33956237b3.29.1798186502294;
        Fri, 25 Dec 2026 00:15:02 -0800 (PST)
X-Received: by 2002:a05:690c:6605:b0:8b0:f0cb:80d9 with SMTP id
 00721157ae682-8b91931f10emr33955987b3.29.1798186501823; Fri, 25 Dec 2026
 00:15:01 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218-stmmac-safety-fixes-v7-1-389c805d33e1@oss.qualcomm.com> <179803881974.179043.3418396988199386561@kernel.org>
In-Reply-To: <179803881974.179043.3418396988199386561@kernel.org>
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Fri, 25 Dec 2026 16:14:50 +0800
X-Gm-Features: Aa3M54oga-IFQ5uef-Z-Rpg64J4RKkfoYAupNmUV7hecpnlELQzb8m0_nFiswLU
Message-ID: <CAPTcHHTyMK84OGaetPKjZepuqc4KiMu_1AaNTXk=0u4iKRW79Q@mail.gmail.com>
Subject: Re: [PATCH v7 1/2] net: stmmac: dwmac-qcom-ethqos: fix DMA reset
 timeout after safety error
To: netdev-bot+sashiko@kernel.org
Cc: mohd.anwar@oss.qualcomm.com, lorenzo.bianconi@oss.qualcomm.com,
        maxime.chevallier@bootlin.com, andrew+netdev@lunn.ch,
        davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
        pabeni@redhat.com, mcoquelin.stm32@gmail.com,
        alexandre.torgue@foss.st.com, brgl@kernel.org, bigeasy@linutronix.de,
        clrkwllms@kernel.org, rostedt@goodmis.org, linux@armlinux.org.uk,
        ast@kernel.org, daniel@iogearbox.net, hawk@kernel.org,
        john.fastabend@gmail.com, sdf@fomichev.me, fancer.lancer@gmail.com,
        andrew@lunn.ch, netdev@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org, linux-rt-devel@lists.linux.dev,
        bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDAzMiBTYWx0ZWRfXzy1MFUHqAy36
 wh10F70pqq1T9fcbv+pbHEUHq5dYPYGexcxJWYcEpf2QJWDW9At9XMiDrzupPCKWs7HKkqefCXB
 YsWRKMq+wdE37Oyu6FlTKkfLD92yvlE=
X-Authority-Analysis: v=2.4 cv=Urf2pOwB c=1 sm=1 tr=0 ts=6b2e2607 cx=c_pps
 a=0mLRTIufkjop4KoA/9S1MA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=eoimf2acIAo5FJnRuUoq:22 a=VwQbUJbxAAAA:8 a=0wrxjEsnTtJ4lXzq7f4A:9
 a=QEXdDO2ut3YA:10 a=O8hF6Hzn-FEA:10 a=WgItmB6HBUc_1uVUp3mg:22
X-Proofpoint-GUID: nmzeZgxMINsIvMMxTYeXOPS7HrPsSh_A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDAzMiBTYWx0ZWRfX4aVLjBOd9DdI
 9BTGS1YYypoKZQhuurqG6S2iXGF98EcYR8qN531w/IcxBMGNK343lUXb5nxOKfp63HJ6VBCLHUg
 qlsXLk/bcOo4DQB38AYwi/55bjbtYYYb1HN9Ug7EPsxwFHSyUVXeXHlNzj14zOHyPYNO6178fmT
 Q807pp+I1crIvLXwB1E13RRqSIyRGMB+JiF49RU0dGF6oYiMaTHcVs40758QcK9PrFR2z2rlloX
 0ShDcswJ1clOHlFtaCrs/qhF95PganT7nrorGKuzKHuBf74CIWWCOq896YgOj6OclBuCTrUOBJZ
 x0aczIKJAQsCJtFAN140nvkM9E98gurjk5LqTm4w2yBuZuCifH/WhHUu/dEz7HkcT/Eg20O3WHQ
 f2QutyFZ7BDNLF2ryV+EfRG05b80AZQR9MdhGQW+4FEdL+zr/olRQVZ3AdKFTJ3tL4H6Hdrewy/
 XjkCuE3w1tszQ5D78Fg==
X-Proofpoint-ORIG-GUID: nmzeZgxMINsIvMMxTYeXOPS7HrPsSh_A
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 adultscore=0 clxscore=1015
 lowpriorityscore=0 spamscore=0 phishscore=0 suspectscore=0 bulkscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612250032

On Wed, Dec 23, 2026 at 11:13=E2=80=AFPM <netdev-bot+sashiko@kernel.org> wr=
ote:
>
> Thank you for your contribution! Sashiko AI review found more severe
> issue(s) in other patches of this series. This mail is only an FYI, in ca=
se
> you want to address the nit picks below when you respin.
>
> Low priority / nit picks for your consideration:
>
> - [Low] The commit message does not explain the real precondition for the
>   failure, and part of its wording is wrong.
> - [Low] The comment added above qcom_ethqos_dma_pre_reset() (dwmac-qcom-
>   ethqos.c:635-639) says that "QCOM GMAC4 DMA soft reset requires an=E2=
=80=A6
>
> --
>
> net: stmmac: dwmac-qcom-ethqos: fix DMA reset timeout after safety error
>
> This adds a pre_reset hook to plat_stmmacenet_data. stmmac_reset() calls
> it before the DMA soft reset. The Qualcomm ETHQOS glue uses the hook to
> enable SGMII TX-to-RX loopback and the functional clock, so the DMA reset
> no longer times out after safety error recovery does
> dev_close()/dev_open().
>
> > After a functional safety error (TXUES), stmmac_reset_subtask() perform=
s
> > dev_close()/dev_open(). During dev_close(), serdes_powerdown() shuts do=
wn
> > the SerDes. When dev_open() calls stmmac_reset() shortly after
> > serdes_powerup(), the external PHY has not yet recovered its CDR lock,
> > so the GMAC4 RX clock domain has no clock and the DMA soft reset hangs.
> >
> > Add a new pre_reset hook to plat_stmmacenet_data, and assign callback
> > in Qualcomm ETHQOS glue driver implementing pre-reset setup (SGMII loop=
back
> > and function clock enable), and performing the pre-reset check in
> > stmmac_reset() before the actual DMA reset in stmmac core.
>
> [Severity: Low]
> Does this description leave out the real precondition for the timeout?
>
> ethqos_mac_finish_serdes() turns the loopback off on every phylink major
> config:
>
> ethqos_mac_finish_serdes() {
>     ...
>         qcom_ethqos_set_sgmii_loopback(ethqos, false);
>     ...
> }
>
> Before this patch, the only runtime path that turned it back on was
> ethqos_clks_config(true). That function is only reached through
> stmmac_runtime_resume()->stmmac_bus_clks_config().
>
> stmmac_release() drops its reference with the asynchronous
> pm_runtime_put(). stmmac_reset_subtask() then calls dev_open() right afte=
r
> dev_close():
>
>         dev_close(priv->dev);
>         dev_open(priv->dev, NULL);
>
> The device usually never runtime suspends in between, so no resume runs.
> This path then runs with the loopback still off from the last mac_finish:
>
> stmmac_open()->__stmmac_open()->stmmac_hw_setup()->
>     stmmac_init_dma_engine()->stmmac_reset()
>
> Could the commit message mention this runtime PM dependence? It could
> also say what was incomplete in the Fixes: target 3c466d6537b9, rather
> than only the PHY CDR lock.
>
> The subject and body also tie the problem to TXUES safety errors. The hoo=
k
> is called from the generic stmmac_reset(), though, so it runs on every DM=
A
> reset. That includes any quick close/open, stmmac_resume(), and possibly
> stmmac_change_mtu() via __stmmac_release()/__stmmac_open(). Should the
> description reflect this wider scope?
>
> The phrase "performing the pre-reset check in stmmac_reset()" also seems
> off. plat->pre_reset() only writes registers and doesn't check anything.
>
> Finally, the hook is installed for RGMII-only compatibles too, where it
> only sets RGMII_CONFIG_FUNC_CLK_EN again. That looks harmless, since the
> bit is already set after the POR writes and nothing clears it. Could the
> commit message say so?
>
> > diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c b/=
drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> > index d24509a4b4d7f..6596b5b9d74ca 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> > +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> > @@ -632,6 +632,20 @@ static void ethqos_fix_mac_speed_sgmii(void *bsp_p=
riv,
> >       ethqos_pcs_set_inband(ethqos, interface =3D=3D PHY_INTERFACE_MODE=
_SGMII);
> >  }
> >
> > +/* QCOM GMAC4 DMA soft reset requires an internal clock reference (SGM=
II
> > + * TX-to-RX loopback) when the external PHY clock is unavailable (e.g.=
 after
> > + * a safety error brings the link down). Without this loopback, the DM=
A
> > + * reset bit never auto-clears and the reset times out.
> > + */
>
> [Severity: Low]
> This isn't a bug, but this comment reads as if all QCOM GMAC4 hardware
> needs the loopback.
>
> qcom_ethqos_probe() installs qcom_ethqos_dma_pre_reset() for every
> compatible. However, qcom_ethqos_set_sgmii_loopback() returns early unles=
s
> needs_sgmii_loopback is set:
>
>         if (!ethqos->data->needs_sgmii_loopback ||
>             (ethqos->phy_mode !=3D PHY_INTERFACE_MODE_2500BASEX &&
>              ethqos->phy_mode !=3D PHY_INTERFACE_MODE_SGMII))
>                 return;
>
> Only emac_v4_0_0_data (sa8775p) and emac_v4_0_0_scmi_data (sa8255p) set
> that flag. On other GMAC4 variants such as emac_v3_0_0_data (sc8280xp),
> the hook only sets RGMII_CONFIG_FUNC_CLK_EN.
>
> Commit 3c466d6537b9 limited the loopback to sa8775p-ride-r3 on purpose,
> because its AQR115C PHY gives no RX clock at reset time. Could the commen=
t
> say that only platforms with needs_sgmii_loopback need the loopback?
>
> > +static void qcom_ethqos_dma_pre_reset(struct stmmac_priv *priv)
> > +{
> > +     struct plat_stmmacenet_data *plat =3D priv->plat;
> > +     struct qcom_ethqos *ethqos =3D plat->bsp_priv;
> > +
> > +     qcom_ethqos_set_sgmii_loopback(ethqos, true);
> > +     ethqos_set_func_clk_en(ethqos);
> > +}
>
> [ ... ]
>
Will refine commit message accordingly

pw-bot: cr

Best Regards,
Hongmei Xu
