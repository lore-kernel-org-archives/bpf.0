Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798381019;
	b=bEsztr3WVWgdAyD+EpMZjEOhCwbSZpmkoiJlHiBiNu9LukNRVhccmufI9G01IOwdMoTz
	 uZ2ZEYOqr0JrcF3fAK3+h5Y0Li1VmXjKy/Wu8EVsSARIy4+BuyBRG2tw1giSN1DIOrSZn
	 YsGF+qBv9YUO7QjAwE9g/YdlEA9s+GC4T65zv3ZJmSqUkTWuSX4YlIOXpbs5ZSnna60Jl
	 Bq6QheR6pk6ZsKDVWVwM+0+px3EFXFd6FykmelgvpsNxd4isscqVG5x/jpLt7sXedknLG
	 gbK+xTuOg+Z45jRC9QX/tLdidG+WQ8BgknpgYCVMTlxH25nRrz9hQSCucpzIP9YOfdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798381019;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=yhFGHFw6+OenkmQHlR2QM1nsd+349CKsWORuEirbl0Y=;
	b=IU+nxwQSXEU1M/ppxtm4xoAaDoJniV6Rrz/bbnAD5U4jICSf+sNN8IJOwPXU89/2xWol
	 6XWUNveTUpz7wXffPN8iX8Qa8+Xp9Vn1eNvJRF1VsfYLAxAKOYdalRlO/toLJLORrEeZC
	 3/ZpHN1x0Jys7ykM1VnRSsZ9CgWrtsDcNRrcPrxfUD0DVaKWEHVcLh0/mROA0uUYhAGbo
	 3Cf6CI1VusE1Eu8gakyI9+nymNtArrfSzESZTPtkvesdxYxc1iRWAH6sBP1R/Vmo7qBDj
	 sn+d3nRfHHzArr0Zn47U+BJHpWwBH96ay5vzl4SksNt0XKgt555Xtnj8hcuk7395Lhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UzigtWTD;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=i51YXUd0;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3748606A31A
	for <bpf@vger.kernel.org>; Sun, 27 Dec 2026 14:16:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3748606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UzigtWTD;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=i51YXUd0
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BRBmRp02030282
	for <bpf@vger.kernel.org>; Sun, 27 Dec 2026 14:16:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	yhFGHFw6+OenkmQHlR2QM1nsd+349CKsWORuEirbl0Y=; b=UzigtWTDFSSg8vpo
	CLfRRC5zilmV+VlxOqWBQp4P8lcj9sCIczDLg5DuQsZkyC7OyifpsG+Wm5NsO1fy
	/1VXXPjmH3xzfhcmTFdeuqwaYVi7DHYJZEWmKw35sD9Ht3/q7TLJ5HNLJQOF24jE
	8RFiwHdp1uXxk0cZe/xsx1CkhMbD0HRptmpI1yuksnmKYgwJhQYvqM5HW8FA2Gly
	J/d+SWs5Ve89MC+6/33l4OTOJkauPco8O/N3CqIlUqiKDslDiwh6LRpjuy5C0/43
	Jsexh+LJEh7yy4m/GprQCEeYbsHdmScTwH6qfrY6DCwnNcGYah8ONwDz/Omz1+l4
	9fqCMQ==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt5ns2jc5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <bpf@vger.kernel.org>; Sun, 27 Dec 2026 14:16:57 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f7622d0c71so43732795ad.2
        for <bpf@vger.kernel.org>; Sun, 27 Dec 2026 06:16:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798381017; x=1798985817; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yhFGHFw6+OenkmQHlR2QM1nsd+349CKsWORuEirbl0Y=;
        b=i51YXUd0Rywdzh4/yaeg6EMxdpxfkcRCijkwtWdi0rf58cZxPxVpli5VdwvAEsB+yY
         dWm4se/ehq/DbQLO6dhfxUAwpJmFyvmSoRQyZxYgB60xcAGTW1bWdWcvSYwZ57G74E+2
         KPDodAKPgFJsI/51cMs8gDPLuj+MDBSyryOmHX6UkSmZI0Mnq6O8wbRTS0AN6y1pSe94
         g+4h3SLyRTGuXutgDfTWZoK5dGRw9ZDU6oMDQbkpQfEzxhsVnzBucuTzvYUFburb0pjQ
         kIycoxhCAYGnFvfMBEYLn/++BzkHwongEm/4upOgvipKJQ/xQNCjvCtX1NKmDtp0JHuj
         YOPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798381017; x=1798985817;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yhFGHFw6+OenkmQHlR2QM1nsd+349CKsWORuEirbl0Y=;
        b=jptbaLDbn5f2PnsKj4dfzwZpr63b35sJgTy7LAucQa2uz9BfVv0rjZwRWdvjay/JLt
         tlVgF9keQDiw9ziM9kA6Cjs2gdkRbYNgfSJpcKNYPwTL+KFGIQIVK81TZTvaczzKR5Mr
         TLfYyANC00GBFhBKl2Ivg61yDxDOoSs7dG3jCc+3FYWmmpelu2sGgylZlL9fAaVWJ4Hv
         5w0Ih+fhXSZz3bgla/oHjXexNKoygLqjootnRR1jeUsA6fjOTGFU5qhhrycYDQkECo/T
         gsnzu+ohmkSHUeWct6//thoEJ30HtXmajcXuVAQlpWdVydpvF91G4aN+uoQPAa3zre+K
         RNvw==
X-Forwarded-Encrypted: i=1; AL+hErElQmduFozMjtYjW63ODpphrfgdAnjO73qzhu3gx6W56QiThpx+ZPZ/JKFUKBqSFETu7HA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEE0+7cgMjFvnP3ZlnblXeju135nsko/CagQxxGQwa4HtBpIB7m
	1BiO2sEyvp2eACVV9i2Th32ziuK8kklZuXYb61bVjSBNoFVcNedxV4RzirINWDnv0AO5mwbmDNb
	HLHAdncKYzUFRss6p9xFGLAVkfrRDO2tLzw95T90JlPZc39H6xthpJpOHpI2+nQY=
X-Gm-Gg: AZFdTZe8HfOd5U8FgGbaIlI2W7OyUcbmapZ01qVqdwrqJpsNoEKBf0Mccg/bzyfiGPf
	FPOWQ+pEDoYFxmOsM54w+bOPtRplHtqgZD4ABP+tW35VPbS/pFxVDuX3KdEqENFcRlwfkiHZVhJ
	E0Rga1SF3Y3eo3BWEnXwHW61oTMmKC4K6qM/vE53iBKakyUUUsobsns3yXosHLmPKqqB7u+L65q
	Wf5g1URAddQ449W4pQ5vvf0gbBnpSpJwkI9lS0Bk+R9mtn4v2PaoX9rX0EciF1SIaVULJkstel5
	SO6ZLnoLFrkVY1DQbMgbEkU6VaeKKry2d0dc4tqe3w3gIDZiCn5y8nZgSI4AXYgBzI77fIZfF1u
	SDbMSZ2qCwx9yrlo3ewB/9BtR3o0ha3yjpVZvatoBbvb00DoHq19oAqF9wIrC/hpl+v/O9OFOCc
	EwYitiZyjPN1LtDA==
X-Received: by 2002:a17:902:f687:b0:2f4:984d:5746 with SMTP id d9443c01a7336-2f7720fd602mr144617515ad.8.1798381016627;
        Sun, 27 Dec 2026 06:16:56 -0800 (PST)
X-Received: by 2002:a17:902:f687:b0:2f4:984d:5746 with SMTP id d9443c01a7336-2f7720fd602mr144617045ad.8.1798381015886;
        Sun, 27 Dec 2026 06:16:55 -0800 (PST)
Received: from [192.168.5.33] ([220.205.66.81])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2462529bbsm18125697b3a.23.2026.12.27.06.16.47
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 27 Dec 2026 06:16:55 -0800 (PST)
Message-ID: <df3ac5d6-d22f-4a65-87d3-d8da7b19f880@oss.qualcomm.com>
Date: Sun, 27 Dec 2026 22:16:44 +0800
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
Subject: Re: [PATCH net-next v10 1/4] net: stmmac: Add DW25GMAC support in
 stmmac core driver
To: Jitendra Vegiraju <jitendra.vegiraju@broadcom.com>, netdev@vger.kernel.org
Cc: maxime.chevallier@bootlin.com, andrew+netdev@lunn.ch, davem@davemloft.net,
        edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
        mcoquelin.stm32@gmail.com, alexandre.torgue@foss.st.com,
        richardcochran@gmail.com, linux@armlinux.org.uk, ast@kernel.org,
        daniel@iogearbox.net, hawk@kernel.org, john.fastabend@gmail.com,
        sdf@fomichev.me, linux-kernel@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org,
        bcm-kernel-feedback-list@broadcom.com, bpf@vger.kernel.org,
        horms@kernel.org, florian.fainelli@broadcom.com,
        quic_abchauha@quicinc.com, mohd.anwar@oss.qualcomm.com,
        lorenzo.bianconi@oss.qualcomm.com,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
References: <20261218015600.162555-1-jitendra.vegiraju@broadcom.com>
 <20261218015600.162555-2-jitendra.vegiraju@broadcom.com>
Content-Language: en-US
From: Zhangfei Gao <zhangfei.gao@oss.qualcomm.com>
In-Reply-To: <20261218015600.162555-2-jitendra.vegiraju@broadcom.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI3MDA1NiBTYWx0ZWRfX/tfAmEa3bpDU
 UDoqSx9585MBCqubSnXFHfkBnnin9QAMp1MndT2I9hXusNsIf9jfUzfqI/K7UbSyC1BDFkMjSu/
 on8NeKSvpQczf55HEv2E0pJnPhpAR0M=
X-Authority-Analysis: v=2.4 cv=NIFAaE6g c=1 sm=1 tr=0 ts=6b311dd9 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=StTSq04kXRhx2CTggVPmDQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=Q-fNiiVtAAAA:8 a=SUVohS0bJSokGVIobEgA:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-GUID: V2O4siQ_DmNJSQReDlpghrmua9RRTI1I
X-Proofpoint-ORIG-GUID: V2O4siQ_DmNJSQReDlpghrmua9RRTI1I
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI3MDA1NiBTYWx0ZWRfX/ogY1sshTIF0
 KuxRFh+ATOII8fZI851ciDPVbBrLegU6+xIFFmmSCWXt52aWaUgAoctSM/YYcQojife1K89Kt0z
 r89J13Gq2zwKDG5FKP+xprOjgpF9QTKT+clGAODLldC8SgFl9mWHFgKkcVcFu2bbKNMzyQGjp4+
 r2ncEVXBqxrJsFugyp+7SLDPjOarq11Y9uKp7zHBKmFro5N1lKySYX+X9IPgNHz5Spup4U8U3Ac
 ycmcBeT2+d82KmUlQ8aO76pew7T5y1OyRIGKXOAUX48+VjbvvodQVVbg9xMqKh+lVM3eDjVib60
 HkJ2omxLmeij8dn2a4qCaPur4hPui6lhWbJEEiwfP2HIa5QJx/AD3OYvIilLCcV/Ys4yqdWKEMA
 xhl6HEyExfr80I/roVy5g7bxphrBTwHSReq/fc4oooHqmN1+b+GTRugB93BC144R0oEcLHUmLGg
 OU/PTpaxXdmkQZo5mOQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-27_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 lowpriorityscore=0 spamscore=0 phishscore=0 priorityscore=1501
 suspectscore=0 adultscore=0 clxscore=1011 malwarescore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612270056



On 12/18/2026 9:55 AM, Jitendra Vegiraju wrote:
> From: Jitendra Vegiraju <jitendra.vegiraju@broadcom.com>
> 
> The DW25GMAC introduced a new DMA architecture called Hyper-DMA (HDMA) for
> virtualization scalability. This is realized by decoupling physical DMA
> channels(PDMA) from potentially large number of virtual DMA channels(VDMA).
> The VDMAs provide software abstraction to driver that map to PDMAs for
> frame transmission and reception.
> Since DW25GMAC is built on XGMAC core, majority of XGMAC core driver
> infrastrutcure can be reused. A new device_id version number (0x55) is
> allocated for 25gMAC.
> 
> To add support for the HDMA in 25GMAC, a new instance of dma_ops,
> dw25gmac400_dma_ops is introduced.
> To support the current needs, a simple one-to-one mapping of dw25gmac's
> logical VDMA (channel) to TC to PDMAs is used. Most of the other dma
> operation functions in existing dwxgmac2_dma.c file are reused whereever
> applicable.
> Added setup function for DW25GMAC's stmmac_hwif_entry in stmmac core.
> 
> Signed-off-by: Jitendra Vegiraju <jitendra.vegiraju@broadcom.com>
> ---
>   drivers/net/ethernet/stmicro/stmmac/Makefile  |   2 +-
>   drivers/net/ethernet/stmicro/stmmac/common.h  |   5 +
>   .../net/ethernet/stmicro/stmmac/dw25gmac.c    | 198 ++++++++++++++++++
>   .../net/ethernet/stmicro/stmmac/dw25gmac.h    |  92 ++++++++
>   .../net/ethernet/stmicro/stmmac/dwxgmac2.h    |   1 +
>   .../ethernet/stmicro/stmmac/dwxgmac2_core.c   |  59 ++++--
>   .../ethernet/stmicro/stmmac/dwxgmac2_dma.c    |  51 +++++
>   drivers/net/ethernet/stmicro/stmmac/hwif.h    |   1 +
>   drivers/net/ethernet/stmicro/stmmac/stmmac.h  |   1 +
>   .../net/ethernet/stmicro/stmmac/stmmac_main.c |  11 +-
>   10 files changed, 397 insertions(+), 24 deletions(-)
>   create mode 100644 drivers/net/ethernet/stmicro/stmmac/dw25gmac.c
>   create mode 100644 drivers/net/ethernet/stmicro/stmmac/dw25gmac.h
> 
> diff --git a/drivers/net/ethernet/stmicro/stmmac/Makefile b/drivers/net/ethernet/stmicro/stmmac/Makefile
> index b16a456b730e..e0a41307dd0a 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/Makefile
> +++ b/drivers/net/ethernet/stmicro/stmmac/Makefile
> @@ -6,7 +6,7 @@ stmmac-objs:= stmmac_main.o stmmac_ethtool.o stmmac_mdio.o ring_mode.o	\
>   	      mmc_core.o stmmac_hwtstamp.o stmmac_ptp.o dwmac4_descs.o	\
>   	      dwmac4_dma.o dwmac4_lib.o dwmac4_core.o dwmac5.o hwif.o \
>   	      stmmac_tc.o dwxgmac2_core.o dwxgmac2_dma.o dwxgmac2_descs.o \
> -	      stmmac_xdp.o stmmac_est.o stmmac_fpe.o stmmac_vlan.o \
> +	      stmmac_xdp.o stmmac_est.o stmmac_fpe.o stmmac_vlan.o dw25gmac.o \
>   	      stmmac_pcs.o $(stmmac-y)
>   
>   stmmac-$(CONFIG_STMMAC_SELFTESTS) += stmmac_selftests.o
> diff --git a/drivers/net/ethernet/stmicro/stmmac/common.h b/drivers/net/ethernet/stmicro/stmmac/common.h
> index 17cc0dc7e79d..2316d7807b79 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/common.h
> +++ b/drivers/net/ethernet/stmicro/stmmac/common.h
> @@ -42,8 +42,11 @@
>   #define DWXGMAC_CORE_2_20	0x22
>   #define DWXLGMAC_CORE_2_00	0x20
>   
> +#define DW25GMAC_CORE_4_00	0x40
> +
>   /* Device ID */
>   #define DWXGMAC_ID		0x76
> +#define DW25GMAC_ID		0x55
>   #define DWXLGMAC_ID		0x27
>   
>   static inline bool dwmac_is_xmac(enum dwmac_core_type core_type)
> @@ -607,6 +610,7 @@ struct mac_link {
>   		u32 speed2500;
>   		u32 speed5000;
>   		u32 speed10000;
> +		u32 speed25000;
>   	} xgmii;
>   	struct {
>   		u32 speed25000;
> @@ -668,6 +672,7 @@ int dwmac100_setup(struct stmmac_priv *priv);
>   int dwmac1000_setup(struct stmmac_priv *priv);
>   int dwmac4_setup(struct stmmac_priv *priv);
>   int dwxgmac2_setup(struct stmmac_priv *priv);
> +int dw25gmac_setup(struct stmmac_priv *priv);
>   int dwxlgmac2_setup(struct stmmac_priv *priv);
>   
>   void stmmac_set_mac_addr(void __iomem *ioaddr, const u8 addr[6],
> diff --git a/drivers/net/ethernet/stmicro/stmmac/dw25gmac.c b/drivers/net/ethernet/stmicro/stmmac/dw25gmac.c
> new file mode 100644
> index 000000000000..e5485aec8448
> --- /dev/null
> +++ b/drivers/net/ethernet/stmicro/stmmac/dw25gmac.c
> @@ -0,0 +1,198 @@
> +// SPDX-License-Identifier: GPL-2.0-only
> +/*
> + * Copyright (c) 2024-2026 Broadcom Corporation
> + */
> +#include "stmmac.h"
> +#include "dwxgmac2.h"
> +#include "dw25gmac.h"
> +
> +u32 dw25gmac_decode_vdma_count(u32 regval)
> +{
> +	/* compressed encoding for vdma count */
> +	if (regval < 16) /* Direct mapping */
> +		return regval + 1;
> +	else if (regval < 20) /* 20, 24, 28, 32 */
> +		return 20 + (regval - 16) * 4;
> +	else if (regval < 24) /* 40, 48, 56, 64 */
> +		return 40 + (regval - 20) * 8;
> +	else if (regval < 28) /* 80, 96, 112, 128 */
> +		return 80 + (regval - 24) * 16;
> +	else  /* not defined */
> +		return 0;
> +}
> +
> +static int rd_dma_ch_ind(void __iomem *ioaddr, u8 mode, u32 channel, int *value)
> +{
> +	u32 reg_val = 0;
> +	int ret;
> +
> +	reg_val |= FIELD_PREP(XXVGMAC_MODE_SELECT, mode);
> +	reg_val |= FIELD_PREP(XXVGMAC_ADDR_OFFSET, channel);
> +	reg_val |= XXVGMAC_CMD_TYPE | XXVGMAC_OB;
> +	writel(reg_val, ioaddr + XXVGMAC_DMA_CH_IND_CONTROL);
> +	ret = readl_poll_timeout(ioaddr + XXVGMAC_DMA_CH_IND_CONTROL, reg_val,
> +				 !(reg_val & XXVGMAC_OB), 100, 10000);
> +	if (ret) {
> +		pr_err("dw25gmac indirect read timedout on channel %d", channel);
> +		return ret;
> +	}
> +	*value = readl(ioaddr + XXVGMAC_DMA_CH_IND_DATA);
> +	return ret;
> +}
> +
> +static int wr_dma_ch_ind(void __iomem *ioaddr, u8 mode, u32 channel, u32 val)
> +{
> +	u32 reg_val = 0;
> +	int ret;
> +
> +	writel(val, ioaddr + XXVGMAC_DMA_CH_IND_DATA);
> +	reg_val |= FIELD_PREP(XXVGMAC_MODE_SELECT, mode);
> +	reg_val |= FIELD_PREP(XXVGMAC_ADDR_OFFSET, channel);
> +	reg_val |= XXVGMAC_OB;
> +	writel(reg_val, ioaddr + XXVGMAC_DMA_CH_IND_CONTROL);
> +	ret = readl_poll_timeout(ioaddr + XXVGMAC_DMA_CH_IND_CONTROL, reg_val,
> +				 !(reg_val & XXVGMAC_OB), 100, 10000);
> +	if (ret)
> +		pr_err("dw25gmac indirect write timedout on channel %d", channel);
> +	return ret;
> +}
> +
> +void dw25gmac_dma_init(void __iomem *ioaddr,
> +		       struct stmmac_dma_cfg *dma_cfg)
> +{
> +	u32 tx_pdmas, rx_pdmas;
> +	u32 hw_cap;
> +	u32 value;
> +	int ret;
> +	u32 i;
> +
> +	value = readl(ioaddr + XGMAC_DMA_SYSBUS_MODE);
> +	value &= ~(XGMAC_AAL | XGMAC_EAME);
> +	if (dma_cfg->aal)
> +		value |= XGMAC_AAL;
> +	if (dma_cfg->eame)
> +		value |= XGMAC_EAME;
> +	writel(value, ioaddr + XGMAC_DMA_SYSBUS_MODE);
> +
> +	/* Get PDMA counts from HW */
> +	hw_cap = readl(ioaddr + XGMAC_HW_FEATURE2);
> +	tx_pdmas = FIELD_GET(XGMAC_HWFEAT_TXQCNT, hw_cap) + 1;
> +	rx_pdmas = FIELD_GET(XGMAC_HWFEAT_RXQCNT, hw_cap) + 1;
> +
> +	/* Initialize all PDMAs with burst length fields */
> +	for (i = 0; i < tx_pdmas; i++) {
> +		ret = rd_dma_ch_ind(ioaddr, MODE_TXEXTCFG, i, &value);
> +		if (ret)
> +			continue;
> +		value &= ~(XXVGMAC_TXPBL | XXVGMAC_TPBLX8_MODE);
> +		if (dma_cfg->pblx8)
> +			value |= XXVGMAC_TPBLX8_MODE;
> +		value |= FIELD_PREP(XXVGMAC_TXPBL, dma_cfg->pbl);
> +		wr_dma_ch_ind(ioaddr, MODE_TXEXTCFG, i, value);
> +	}
> +
> +	for (i = 0; i < rx_pdmas; i++) {
> +		ret = rd_dma_ch_ind(ioaddr, MODE_RXEXTCFG, i, &value);
> +		if (ret)
> +			continue;
> +		value &= ~(XXVGMAC_RXPBL | XXVGMAC_RPBLX8_MODE);
> +		if (dma_cfg->pblx8)
> +			value |= XXVGMAC_RPBLX8_MODE;
> +		value |= FIELD_PREP(XXVGMAC_RXPBL, dma_cfg->pbl);
> +		wr_dma_ch_ind(ioaddr, MODE_RXEXTCFG, i, value);
> +	}
> +}
> +
> +void dw25gmac_dma_init_tx_chan(struct stmmac_priv *priv,
> +			       void __iomem *ioaddr,
> +			       struct stmmac_dma_cfg *dma_cfg,
> +			       dma_addr_t dma_addr, u32 chan)
> +{
> +	u32 value;
> +	int ret;
> +	u32 tc;
> +
> +	/* Descriptor cache size and prefetch threshold size */
> +	ret = rd_dma_ch_ind(ioaddr, MODE_TXDESCCTRL, chan, &value);
> +	if (ret)
> +		return;
> +	value &= ~XXVGMAC_TXDCSZ;
> +	value |= FIELD_PREP(XXVGMAC_TXDCSZ,
> +			    XXVGMAC_TXDCSZ_256BYTES);
> +	value &= ~XXVGMAC_TDPS;
> +	value |= FIELD_PREP(XXVGMAC_TDPS, XXVGMAC_TDPS_HALF);
> +	ret = wr_dma_ch_ind(ioaddr, MODE_TXDESCCTRL, chan, value);
> +	if (ret)
> +		return;
> +
> +	/* Use one-to-one mapping between VDMA, TC, and PDMA. */
> +	tc = chan;
> +
> +	/* 1-to-1 PDMA to TC mapping */
> +	ret = rd_dma_ch_ind(ioaddr, MODE_TXEXTCFG, chan, &value);
> +	if (ret)
> +		return;
> +	value &= ~XXVGMAC_TP2TCMP;
> +	value |= FIELD_PREP(XXVGMAC_TP2TCMP, tc);
> +	ret = wr_dma_ch_ind(ioaddr, MODE_TXEXTCFG, chan, value);
> +	if (ret)
> +		return;
> +
> +	/* 1-to-1 VDMA to TC mapping */
> +	value = readl(ioaddr + XGMAC_DMA_CH_TX_CONTROL(chan));
> +	value &= ~XXVGMAC_TVDMA2TCMP;
> +	value |= FIELD_PREP(XXVGMAC_TVDMA2TCMP, tc);
> +	writel(value, ioaddr + XGMAC_DMA_CH_TX_CONTROL(chan));
> +
> +	writel(upper_32_bits(dma_addr),
> +	       ioaddr + XGMAC_DMA_CH_TxDESC_HADDR(chan));
> +	writel(lower_32_bits(dma_addr),
> +	       ioaddr + XGMAC_DMA_CH_TxDESC_LADDR(chan));
> +}
> +
> +void dw25gmac_dma_init_rx_chan(struct stmmac_priv *priv,
> +			       void __iomem *ioaddr,
> +			       struct stmmac_dma_cfg *dma_cfg,
> +			       dma_addr_t dma_addr, u32 chan)
> +{
> +	u32 value;
> +	int ret;
> +	u32 tc;
> +
> +	/* Descriptor cache size and prefetch threshold size */
> +	ret = rd_dma_ch_ind(ioaddr, MODE_RXDESCCTRL, chan, &value);
> +	if (ret)
> +		return;
> +	value &= ~XXVGMAC_RXDCSZ;
> +	value |= FIELD_PREP(XXVGMAC_RXDCSZ,
> +			    XXVGMAC_RXDCSZ_256BYTES);
> +	value &= ~XXVGMAC_RDPS;
> +	value |= FIELD_PREP(XXVGMAC_RDPS, XXVGMAC_RDPS_HALF);
> +	ret = wr_dma_ch_ind(ioaddr, MODE_RXDESCCTRL, chan, value);
> +	if (ret)
> +		return;
> +
> +	/* Use one-to-one mapping between VDMA, TC, and PDMA. */
> +	tc = chan;
> +
> +	/* 1-to-1 PDMA to TC mapping */
> +	ret = rd_dma_ch_ind(ioaddr, MODE_RXEXTCFG, chan, &value);
> +	if (ret)
> +		return;
> +	value &= ~XXVGMAC_RP2TCMP;
> +	value |= FIELD_PREP(XXVGMAC_RP2TCMP, tc);
> +	ret = wr_dma_ch_ind(ioaddr, MODE_RXEXTCFG, chan, value);
> +	if (ret)
> +		return;
> +
> +	/* 1-to-1 VDMA to TC mapping */
> +	value = readl(ioaddr + XGMAC_DMA_CH_RX_CONTROL(chan));
> +	value &= ~XXVGMAC_RVDMA2TCMP;
> +	value |= FIELD_PREP(XXVGMAC_RVDMA2TCMP, tc);
> +	writel(value, ioaddr + XGMAC_DMA_CH_RX_CONTROL(chan));
> +
> +	writel(upper_32_bits(dma_addr),
> +	       ioaddr + XGMAC_DMA_CH_RxDESC_HADDR(chan));
> +	writel(lower_32_bits(dma_addr),
> +	       ioaddr + XGMAC_DMA_CH_RxDESC_LADDR(chan));
> +}
> diff --git a/drivers/net/ethernet/stmicro/stmmac/dw25gmac.h b/drivers/net/ethernet/stmicro/stmmac/dw25gmac.h
> new file mode 100644
> index 000000000000..b2eee66f04d5
> --- /dev/null
> +++ b/drivers/net/ethernet/stmicro/stmmac/dw25gmac.h
> @@ -0,0 +1,92 @@
> +/* SPDX-License-Identifier: GPL-2.0-only */
> +/* Copyright (c) 2024-2026 Broadcom Corporation
> + * DW25GMAC definitions.
> + */
> +#ifndef __STMMAC_DW25GMAC_H__
> +#define __STMMAC_DW25GMAC_H__
> +
> +/* Hardware features */
> +#define XXVGMAC_HWFEAT_VDMA_RXCNT	GENMASK(16, 12)
> +#define XXVGMAC_HWFEAT_VDMA_TXCNT	GENMASK(22, 18)
> +
> +/* DMA Indirect Registers*/
> +#define XXVGMAC_DMA_CH_IND_CONTROL	0x00003080
> +#define XXVGMAC_MODE_SELECT		GENMASK(27, 24)
> +enum dma_ch_ind_modes {
> +	MODE_TXEXTCFG	 = 0x0,	  /* Tx Extended Config */
> +	MODE_RXEXTCFG	 = 0x1,	  /* Rx Extended Config */
> +	MODE_TXDBGSTS	 = 0x2,	  /* Tx Debug Status */
> +	MODE_RXDBGSTS	 = 0x3,	  /* Rx Debug Status */
> +	MODE_TXDESCCTRL	 = 0x4,	  /* Tx Descriptor control */
> +	MODE_RXDESCCTRL	 = 0x5,	  /* Rx Descriptor control */
> +};
> +
> +#define XXVGMAC_ADDR_OFFSET		GENMASK(14, 8)
> +#define XXVGMAC_AUTO_INCR		GENMASK(5, 4)
> +#define XXVGMAC_CMD_TYPE		BIT(1)
> +#define XXVGMAC_OB			BIT(0)
> +#define XXVGMAC_DMA_CH_IND_DATA		0x00003084
> +
> +/* TX Config definitions */
> +#define XXVGMAC_TXPBL			GENMASK(29, 24)
> +#define XXVGMAC_TPBLX8_MODE		BIT(19)
> +#define XXVGMAC_TP2TCMP			GENMASK(18, 16)
> +#define XXVGMAC_ORRQ			GENMASK(13, 8)
> +
> +/* RX Config definitions */
> +#define XXVGMAC_RXPBL			GENMASK(29, 24)
> +#define XXVGMAC_RPBLX8_MODE		BIT(19)
> +#define XXVGMAC_RP2TCMP			GENMASK(18, 16)
> +#define XXVGMAC_OWRQ			GENMASK(13, 8)
> +
> +/* Tx Descriptor control */
> +#define XXVGMAC_TXDCSZ			GENMASK(2, 0)
> +#define XXVGMAC_TXDCSZ_0BYTES		0
> +#define XXVGMAC_TXDCSZ_64BYTES		1
> +#define XXVGMAC_TXDCSZ_128BYTES		2
> +#define XXVGMAC_TXDCSZ_256BYTES		3
> +#define XXVGMAC_TDPS			GENMASK(5, 3)
> +#define XXVGMAC_TDPS_ZERO		0
> +#define XXVGMAC_TDPS_1_8TH		1
> +#define XXVGMAC_TDPS_1_4TH		2
> +#define XXVGMAC_TDPS_HALF		3
> +#define XXVGMAC_TDPS_3_4TH		4
> +
> +/* Rx Descriptor control */
> +#define XXVGMAC_RXDCSZ			GENMASK(2, 0)
> +#define XXVGMAC_RXDCSZ_0BYTES		0
> +#define XXVGMAC_RXDCSZ_64BYTES		1
> +#define XXVGMAC_RXDCSZ_128BYTES		2
> +#define XXVGMAC_RXDCSZ_256BYTES		3
> +#define XXVGMAC_RDPS			GENMASK(5, 3)
> +#define XXVGMAC_RDPS_ZERO		0
> +#define XXVGMAC_RDPS_1_8TH		1
> +#define XXVGMAC_RDPS_1_4TH		2
> +#define XXVGMAC_RDPS_HALF		3
> +#define XXVGMAC_RDPS_3_4TH		4
> +
> +/* DWCXG_DMA_CH(#i) Registers*/
> +#define XXVGMAC_DSL			GENMASK(20, 18)
> +#define XXVGMAC_MSS			GENMASK(13, 0)
> +#define XXVGMAC_TFSEL			GENMASK(30, 29)
> +#define XXVGMAC_TQOS			GENMASK(27, 24)
> +#define XXVGMAC_IPBL			BIT(15)
> +#define XXVGMAC_TVDMA2TCMP		GENMASK(6, 4)
> +#define XXVGMAC_RPF			BIT(31)
> +#define XXVGMAC_RVDMA2TCMP		GENMASK(30, 28)
> +#define XXVGMAC_RQOS			GENMASK(27, 24)
> +
> +u32 dw25gmac_decode_vdma_count(u32 regval);
> +
> +void dw25gmac_dma_init(void __iomem *ioaddr,
> +		       struct stmmac_dma_cfg *dma_cfg);
> +
> +void dw25gmac_dma_init_tx_chan(struct stmmac_priv *priv,
> +			       void __iomem *ioaddr,
> +			       struct stmmac_dma_cfg *dma_cfg,
> +			       dma_addr_t dma_addr, u32 chan);
> +void dw25gmac_dma_init_rx_chan(struct stmmac_priv *priv,
> +			       void __iomem *ioaddr,
> +			       struct stmmac_dma_cfg *dma_cfg,
> +			       dma_addr_t dma_addr, u32 chan);
> +#endif /* __STMMAC_DW25GMAC_H__ */
> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h
> index 1fd501728b18..a815064f5146 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h
> +++ b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h
> @@ -17,6 +17,7 @@
>   #define XGMAC_CONFIG_SS_OFF		29
>   #define XGMAC_CONFIG_SS_MASK		GENMASK(31, 29)
>   #define XGMAC_CONFIG_SS_10000		(0x0 << XGMAC_CONFIG_SS_OFF)
> +#define XGMAC_CONFIG_SS_25000		(0x1 << XGMAC_CONFIG_SS_OFF)
>   #define XGMAC_CONFIG_SS_2500_GMII	(0x2 << XGMAC_CONFIG_SS_OFF)
>   #define XGMAC_CONFIG_SS_1000_GMII	(0x3 << XGMAC_CONFIG_SS_OFF)
>   #define XGMAC_CONFIG_SS_100_MII		(0x4 << XGMAC_CONFIG_SS_OFF)
> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
> index 58d1099cc682..b950b638bd67 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
> @@ -14,6 +14,7 @@
>   #include "stmmac_vlan.h"
>   #include "dwxlgmac2.h"
>   #include "dwxgmac2.h"
> +#include "dw25gmac.h"
>   
>   static void dwxgmac2_core_init(struct mac_device_info *hw,
>   			       struct net_device *dev)
> @@ -1524,11 +1525,11 @@ const struct stmmac_ops dwxlgmac2_ops = {
>   	.fpe_map_preemption_class = dwxgmac3_fpe_map_preemption_class,
>   };
>   
> -int dwxgmac2_setup(struct stmmac_priv *priv)
> +static void dwxgmac2_common_setup(struct stmmac_priv *priv, const char *mac_name)
>   {
>   	struct mac_device_info *mac = priv->hw;
>   
> -	dev_info(priv->device, "\tXGMAC2\n");
> +	dev_info(priv->device, "\t%s\n", mac_name);
>   
>   	priv->dev->priv_flags |= IFF_UNICAST_FLT;
>   	mac->pcsr = priv->ioaddr;
> @@ -1539,6 +1540,19 @@ int dwxgmac2_setup(struct stmmac_priv *priv)
>   	if (mac->multicast_filter_bins)
>   		mac->mcast_bits_log2 = ilog2(mac->multicast_filter_bins);
>   
> +	mac->mii.addr = XGMAC_MDIO_ADDR;
> +	mac->mii.data = XGMAC_MDIO_DATA;
> +	mac->mii.addr_mask = GENMASK_U32(20, 16);
> +	mac->mii.reg_mask = GENMASK_U32(15, 0);
> +	mac->mii.clk_csr_mask = GENMASK_U32(21, 19);
> +}
> +
> +int dwxgmac2_setup(struct stmmac_priv *priv)
> +{
> +	struct mac_device_info *mac = priv->hw;
> +
> +	dwxgmac2_common_setup(priv, "XGMAC2");
> +
>   	mac->link.caps = MAC_ASYM_PAUSE | MAC_SYM_PAUSE |
>   			 MAC_10 | MAC_100 | MAC_1000FD |
>   			 MAC_2500FD | MAC_5000FD | MAC_10000FD;
> @@ -1552,30 +1566,37 @@ int dwxgmac2_setup(struct stmmac_priv *priv)
>   	mac->link.xgmii.speed10000 = XGMAC_CONFIG_SS_10000;
>   	mac->link.speed_mask = XGMAC_CONFIG_SS_MASK;
>   
> -	mac->mii.addr = XGMAC_MDIO_ADDR;
> -	mac->mii.data = XGMAC_MDIO_DATA;
> -	mac->mii.addr_mask = GENMASK_U32(20, 16);
> -	mac->mii.reg_mask = GENMASK_U32(15, 0);
> -	mac->mii.clk_csr_mask = GENMASK_U32(21, 19);
>   	mac->num_vlan = stmmac_get_num_vlan(priv->ioaddr);
>   
>   	return 0;
>   }
>   
> -int dwxlgmac2_setup(struct stmmac_priv *priv)
> +int dw25gmac_setup(struct stmmac_priv *priv)
>   {
>   	struct mac_device_info *mac = priv->hw;
>   
> -	dev_info(priv->device, "\tXLGMAC\n");
> +	dwxgmac2_common_setup(priv, "DW25GMAC");
>   
> -	priv->dev->priv_flags |= IFF_UNICAST_FLT;
> -	mac->pcsr = priv->ioaddr;
> -	mac->multicast_filter_bins = priv->plat->multicast_filter_bins;
> -	mac->unicast_filter_entries = priv->plat->unicast_filter_entries;
> -	mac->mcast_bits_log2 = 0;
> +	mac->link.caps = MAC_ASYM_PAUSE | MAC_SYM_PAUSE |
> +			 MAC_1000FD | MAC_2500FD | MAC_5000FD |
> +			 MAC_10000FD | MAC_25000FD;

If there is update,
Can we add MAC_10 | MAC_100 as well.
   mac->link.speed10 = XGMAC_CONFIG_SS_10_MII;
   mac->link.speed100 = XGMAC_CONFIG_SS_100_MII;

DW25GMAC should also advertise 10/100 capabilities when the HW feature
   register reports 10/100 support. dwxgmac2_update_caps() already clears
   MAC_10 and MAC_100 when priv->dma_cap.mbps_10_100 is not set, so adding
   these bits in dw25gmac_setup() will not expose legacy speeds on DW25GMAC
   instances that do not support them.

   Without MAC_10/MAC_100, ethtool rejects 10/100 advertisement requests
   even on hardware where the capability bit is present.

Thanks
