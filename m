Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797569379;
	b=etz+YKWfpRbDUy9BHw4152/Q6e+IaFXq3P4v2SYwAPyeNivKxQ/2A57MtEVjdDHqE0Gz
	 ed1z4FpkdvUv3VKQl0JOM5SYjUbSB88CTXKoSz9UvgS7fWjL2D3jDbI61zufq4qB7nCfU
	 bUSFAQEOkviH7bnNk6CkiWFmwzCG75IEgZHHi6nhefohGlGC2mcqLxxK0EosoobE8YI+D
	 fOZI2wiG8yy4yWdwoMUjYYBs3OwkXezUxgnNZZN7IN7PNcLuk6HF/Hv2O4t+Ek1kNBMm4
	 Hhq+bUkT6Jfw1VaHuCvk+XVxtg1Ci5BaOR79v3jg5MfW01m5Qnfah4kk5FBbZMrRXtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797569379;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ntLtlUtjRLgAGQfPFbQAHagZBv/Y68SrqmK36Aa8iT0=;
	b=1oXBCo1/8ncAw+2PXrAXzBnP3ldUiHUTHYeKk7pv4tounjiEvoa5IJkG1JwrwtHdvib5
	 bxqb/aarcUnzs676U5z6fCb338xECWsz+94pNw6pQgyM8KNzZynEQrwZKuKrZCX1dpFl1
	 OYKFPJPvIO6z+zdXcO5Q0/8Px3RB6xK55wHyNxCzQBZM7dcG1myzoSiL/buHfJFffRDnF
	 jdW0MnbqFWJShu8sPHWqvEOXkM1BzbACwx5RnzYFOH3ylgpq+Jv2ylcR6QVyadtiWhEjn
	 iXmupE3sclRnOYkpeJJ6HLOfhcrrCRqqQ7i7Gyl7tV8/SiqyAcn5eTdyaK6dhw9d7og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=azldxaBL;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gUcwtQhd;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8E7D606A32E
	for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 04:49:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8E7D606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=azldxaBL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gUcwtQhd
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI3bHw81313346
	for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 04:49:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ntLtlUtjRLgAGQfPFbQAHagZBv/Y68SrqmK36Aa8iT0=; b=azldxaBLXKvdsC2F
	ceW0Zg5Cd4JLl6nxuzhzFwB8RC2mLJI6usF6ld8HCTcVC638ap+QbgSJbE8uk79N
	fvkfHOXKQCVca1514MeK0QciM2G4ST1CVU0lrtMt2QMYnD2az9w5bvDeCar2miTj
	ajYaX9Dq471bbi3R8uuethuioFcCj6GywT897/Rn+Pjoea2e/sH+zz83ZmywSKHj
	xNqihMHJ/X+X6UgX2MwKh4WMlPEhpEanCQT63/HGKg7s8lBKCGoKxh8ZvjpwtKQu
	YGmassdiwNjeL4zHoSGRL5142ReNp1zdyC3ty+Z6FrdkaHEu8JhykwIhMxjSokfM
	T72I/A==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmhq6b4t9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 04:49:36 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f53522770cso12698155ad.0
        for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 20:49:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797569376; x=1798174176; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ntLtlUtjRLgAGQfPFbQAHagZBv/Y68SrqmK36Aa8iT0=;
        b=gUcwtQhdLjZwmfOeBPGfrdrFFz7odOAA0Fxp16j+0NdRnIQmHz5Ispk5iH6xbKLKba
         vv4Jn2Ywkf0KLlxCfc/GTPL1SXlL6dLJiRvpvuJAH4h9mi2IyJBv2m4unAaINRDtaMVQ
         vaJ5gWiiDO29pGRAXr3CYYFzNHCXDUPmBUeJFzDGwGo6h1yz1p0KJTlTgEjxRq0XUZ4y
         OuJ5qoaUtkMANIp6/9Zxvu9G7vGM3mgCDQ5gZjqIoxFRXV91fRYIE+OZPdYbqLoFb5sU
         cjqFigfxeQLxr3GnuUCaRD4obPhHKOJQgkeD349nwK1AtDmbfepf2W7S59AvnU8o5qIv
         rkvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797569376; x=1798174176;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ntLtlUtjRLgAGQfPFbQAHagZBv/Y68SrqmK36Aa8iT0=;
        b=yT3e2ChlJ0se60G2wyXGo+33UYpkeG3uOK3XBNbPXZRwr+ghe27eADpyKUDHn2i+w7
         TujYuVGTTRg9jbG67ZNPxGs5pajUJsne2WLd11jRMhZ55e6SJ7kQapDiHNJiUiWBVv/C
         0Sc5rBjIN0aY1+WaWUHv15HXRxyidwQ3m9ABolDecm6L4ta/zWpm5qoloFnMFO3tQzhJ
         l8aWdHDOUwziLJi3G6zN1VKi930LgrV7i6M5JKr1qTsqNrg773H9nvrNa35NymMqif8O
         nuGfXlt8aVFT6xo1Z4L/glKXxMXO22GtLxKLXnlkg2uB7mysAacQMm10976REt6p1yiv
         /vDg==
X-Forwarded-Encrypted: i=1; AL+hErHKC9+DgR/uuBWFcuSeAfDTGfxn9uSppFBZ7oiDgtAXiD5pSky4QuQ5CukVWeaRn/CAYXA=@vger.kernel.org
X-Gm-Message-State: AB4q+uH0QUMa0MhlOT/hEPQpJ/6MUnvjVcSZCohJzgSikOeu2Bb09K7V
	4FY9JFL2GtjSUvnTd1HqNm9Ntne2Q/LhyPp+xLZzFt5A7f53acqXRk4Kg23CKD5miOwxQL7VeM+
	eGi5VRf7Te4ITpSc4PXlNsNJ0LbbA1icBv2DmtgPiBad4cD1drzH95io=
X-Gm-Gg: AZFdTZfh1kOcQ6DT3Jbg//J1GPw+b1AZAxXehVUdhb51EjO/SHh7OStvGCJKpoeLPVO
	9gA7hzBLNprYHeq4Mk3MzyX/f5Hyo9FptN2s0IkRzo5HRyXrpyo7N6CLc576rj9JKHho6p3Y4mc
	1NfS9NhiOWufrqvp4csi9VemHqu2vo31ajaIL+ZERl5KLaifk50s/WFUlXt9IJMUYB85JpGO5pZ
	9VhakWXWAy/9HZz+lWf8ok/EmWxq/qN2CHJEnql/5Y8h6XgVlSa+dStyg/de2PqovzzNQ3iLpLs
	+LM1wVjTHow19yOZp6jdGrziAwAsMaZroRDk5he64Ez2tUkF2b+SNXzuhYzIwPe30C8BC8nV7TR
	3Poxjs7znWlG2MpTZV7VJytdIm8dQHDX3QRYO0DcAQJp3LZR9c9mUwvA+8cefdofS14M9rp1u/b
	HsZ6vot+y6jfCmRPwX
X-Received: by 2002:a17:902:c407:b0:2f5:339f:951f with SMTP id d9443c01a7336-2f54926ef9amr39341775ad.45.1797569375596;
        Thu, 17 Dec 2026 20:49:35 -0800 (PST)
X-Received: by 2002:a17:902:c407:b0:2f5:339f:951f with SMTP id d9443c01a7336-2f54926ef9amr39341535ad.45.1797569375103;
        Thu, 17 Dec 2026 20:49:35 -0800 (PST)
Received: from alfred-sh01-lnx.ap.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a28e50sm86827235ad.26.2026.12.17.20.49.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 20:49:34 -0800 (PST)
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 12:49:16 +0800
Subject: [PATCH v7 1/2] net: stmmac: dwmac-qcom-ethqos: fix DMA reset
 timeout after safety error
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-stmmac-safety-fixes-v7-1-389c805d33e1@oss.qualcomm.com>
References: <20261218-stmmac-safety-fixes-v7-0-389c805d33e1@oss.qualcomm.com>
In-Reply-To: <20261218-stmmac-safety-fixes-v7-0-389c805d33e1@oss.qualcomm.com>
To: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>,
        Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>,
        Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
        Clark Williams <clrkwllms@kernel.org>,
        Steven Rostedt <rostedt@goodmis.org>,
        Russell King <linux@armlinux.org.uk>,
        Alexei Starovoitov <ast@kernel.org>,
        Daniel Borkmann <daniel@iogearbox.net>,
        Jesper Dangaard Brouer <hawk@kernel.org>,
        John Fastabend <john.fastabend@gmail.com>,
        Stanislav Fomichev <sdf@fomichev.me>,
        Serge Semin <fancer.lancer@gmail.com>
Cc: Andrew Lunn <andrew@lunn.ch>, netdev@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org, linux-rt-devel@lists.linux.dev,
        bpf@vger.kernel.org, Hongmei Xu <hongmei.xu@oss.qualcomm.com>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Jianrong Wu <jianrong.wu@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797569358; l=3907;
 i=hongmei.xu@oss.qualcomm.com; s=20261217; h=from:subject:message-id;
 bh=jl148LvMZbq4muGBWZT7y50pObcPYEa9kRMWzlo65bk=;
 b=5xWL2OaUXeTdffR7nUGbmRV5GzJKrBP/Cl4jooa++Z98W5TwGHZUhe9i046JUnwPXDY/QLO0H
 Auy4bEq1ZQRB4JQCCrJ2cyIvbWh0vxPekoiR8hI2yG3YFgr2sApsNcv
X-Developer-Key: i=hongmei.xu@oss.qualcomm.com; a=ed25519;
 pk=rqnNBxkrL56yI2aoxg/FO85i7+bfMvJ7L9H6/wWidic=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAxOCBTYWx0ZWRfX5enVGCwewzR4
 +RZcZn2djH+PK/2EOd63xrViMU3d9s5yCyMP0/AKCjWFN+NLmMMb/9NrnOa+eh04QGB45doMb4L
 SnuqHC+V43k5fjbPONfqWDZC0BvA0rq7DMma4Kim0dU5uSNGbkXKDibgQdxHhN5JkP/p7VQVG+S
 Z93Jd8l/iTPSypAd9j35kQxANQ3yh4QiDIUHs/BG3NtNW0KppWQkymYMEpcTpb0V8QJsnkf+nkP
 JK1ZOHlB9yeXBXSRPGsppeG3kae02YbvllILqd2VNExu4001l07Pl4puOMfzBiibi/rEw1Eowz1
 fQKDiRo/e2F+vwJsJg3OGI9omYXakenmnIk5VF8pbrL1+1UOI4Cx7sD41Jl2PfeHi2T5K+GmCJ9
 LMviRzvIrctCH4qm9QgbCWHHYqilJbdmXUE9V5oOlvuqnwzCZT3/2nB4q+DLM9okhS1q1U5lY1w
 nLM9XM6y17J8Z0KN2SA==
X-Authority-Analysis: v=2.4 cv=fK+sTpae c=1 sm=1 tr=0 ts=6b24bb60 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=jfQH1lpeWI1w2M4j8u4A:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAxOCBTYWx0ZWRfX/FWwuN6RV25y
 9ZK6hjg3OMYN19jf/gebWJkRpC4xbvFf875pklyYa0KxS11PpeuGxmjZIqcIW2VEJFZnDzTEQJ4
 hLnu/+BLORN0QiJ7WHjkk33CvGXAd+8=
X-Proofpoint-ORIG-GUID: kmti33wO1y8WG6cvIMYlpS-busj3aWTr
X-Proofpoint-GUID: kmti33wO1y8WG6cvIMYlpS-busj3aWTr
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 impostorscore=0 suspectscore=0 phishscore=0 lowpriorityscore=0
 priorityscore=1501 spamscore=0 clxscore=1015 malwarescore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180018

After a functional safety error (TXUES), stmmac_reset_subtask() performs
dev_close()/dev_open(). During dev_close(), serdes_powerdown() shuts down
the SerDes. When dev_open() calls stmmac_reset() shortly after
serdes_powerup(), the external PHY has not yet recovered its CDR lock,
so the GMAC4 RX clock domain has no clock and the DMA soft reset hangs.

Add a new pre_reset hook to plat_stmmacenet_data, and assign callback
in Qualcomm ETHQOS glue driver implementing pre-reset setup (SGMII loopback
and function clock enable), and performing the pre-reset check in
stmmac_reset() before the actual DMA reset in stmmac core.

Fixes: 3c466d6537b9 ("net: stmmac: qcom-ethqos: enable SGMII loopback during DMA reset on sa8775p-ride-r3")
Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Co-developed-by: Jianrong Wu <jianrong.wu@oss.qualcomm.com>
Signed-off-by: Jianrong Wu <jianrong.wu@oss.qualcomm.com>
Signed-off-by: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
---
 drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c | 15 +++++++++++++++
 drivers/net/ethernet/stmicro/stmmac/hwif.c              |  3 +++
 include/linux/stmmac.h                                  |  1 +
 3 files changed, 19 insertions(+)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
index d24509a4b4d7..6596b5b9d74c 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
@@ -632,6 +632,20 @@ static void ethqos_fix_mac_speed_sgmii(void *bsp_priv,
 	ethqos_pcs_set_inband(ethqos, interface == PHY_INTERFACE_MODE_SGMII);
 }
 
+/* QCOM GMAC4 DMA soft reset requires an internal clock reference (SGMII
+ * TX-to-RX loopback) when the external PHY clock is unavailable (e.g. after
+ * a safety error brings the link down). Without this loopback, the DMA
+ * reset bit never auto-clears and the reset times out.
+ */
+static void qcom_ethqos_dma_pre_reset(struct stmmac_priv *priv)
+{
+	struct plat_stmmacenet_data *plat = priv->plat;
+	struct qcom_ethqos *ethqos = plat->bsp_priv;
+
+	qcom_ethqos_set_sgmii_loopback(ethqos, true);
+	ethqos_set_func_clk_en(ethqos);
+}
+
 static int qcom_ethqos_serdes_powerup(struct net_device *ndev, void *priv)
 {
 	struct qcom_ethqos *ethqos = priv;
@@ -951,6 +965,7 @@ static int qcom_ethqos_probe(struct platform_device *pdev)
 		plat_dat->serdes_powerup = qcom_ethqos_serdes_powerup;
 		plat_dat->serdes_powerdown  = qcom_ethqos_serdes_powerdown;
 	}
+	plat_dat->pre_reset = qcom_ethqos_dma_pre_reset;
 
 	/* Enable TSO on queue0 and enable TBS on rest of the queues */
 	for (i = 1; i < plat_dat->tx_queues_to_use; i++)
diff --git a/drivers/net/ethernet/stmicro/stmmac/hwif.c b/drivers/net/ethernet/stmicro/stmmac/hwif.c
index 8d26b43ab2a6..bfbbfa2aa0dc 100644
--- a/drivers/net/ethernet/stmicro/stmmac/hwif.c
+++ b/drivers/net/ethernet/stmicro/stmmac/hwif.c
@@ -102,6 +102,9 @@ int stmmac_reset(struct stmmac_priv *priv)
 	struct plat_stmmacenet_data *plat = priv->plat;
 	void __iomem *ioaddr = priv->ioaddr;
 
+	if (plat && plat->pre_reset)
+		plat->pre_reset(priv);
+
 	if (plat && plat->fix_soc_reset)
 		return plat->fix_soc_reset(priv);
 
diff --git a/include/linux/stmmac.h b/include/linux/stmmac.h
index 00be2df63d22..528da651ed7f 100644
--- a/include/linux/stmmac.h
+++ b/include/linux/stmmac.h
@@ -280,6 +280,7 @@ struct plat_stmmacenet_data {
 	void (*fix_mac_speed)(void *priv, phy_interface_t interface,
 			      int speed, unsigned int mode);
 	int (*fix_soc_reset)(struct stmmac_priv *priv);
+	void (*pre_reset)(struct stmmac_priv *priv);
 	int (*serdes_powerup)(struct net_device *ndev, void *priv);
 	void (*serdes_powerdown)(struct net_device *ndev, void *priv);
 	int (*mac_finish)(struct net_device *ndev,

-- 
2.34.1

