Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797913697;
	b=J36Vj+AHMk3A9pE4/HGQTmURGcG84qcMJqVr85DFUZM9yLnXNLKpnlqznb/rMlT1M3U8
	 7fKivLEWaDSgxpSFzDF3UPzj/WRceSZLI2Ac/oKsET9cPMUhUBoaSuWRWg+11rROMTtY+
	 AoOzrkcJbCJEUuQV83QyByXQ5meLsvHsnpncYS5xnaA6ab+mOAdb0BpmmWdgxzG4CNSDa
	 fEL+uKvqoLDx3Y66yR/4rpOcWtoTZ67idJkmw2QjSfi22TDM6AY1CCZV2JDqNEw5ADWEs
	 EHFFt7ve5iEuEuJUj7HY09ineUahFNgOLEwKCdIEJIyDCkBHaenzcS1GcRXwIuS4BuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797913697;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ntLtlUtjRLgAGQfPFbQAHagZBv/Y68SrqmK36Aa8iT0=;
	b=yGhT4z/t2rpX4MuZqnMxB7jC2lIZ3sbpm4AH6mRMVkXrOxPuzMqTHHCyiAy5fBmc2c+x
	 86GDWGR94LGUEyKfPOXeMoQs9ESqF2W2DNuzUj/EKpE+05Ela8HZAXvdFh0m4vx6teA++
	 N+QMVW6k7lhg3pZjgtXECW/EoAaL/BTjbieKbIRBJjI97ILn+Z6bhB9WL7kdnMwdA5JbX
	 p1ChUwyy0ddT8n8+CLhG/3tyxkI3HIyCUgFlbRUuz73jtLWjPwF+iu5U/e3ru/vEoavZe
	 G67llDD4c7UAB+DKMSZ/eWvutrcHaHJvgiR0Eir6hFLp1WjDXyPd+/GAkGe/bWfxi/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="pORrzHf/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IV3Tfwy2;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A249606A334
	for <bpf@vger.kernel.org>; Tue, 22 Dec 2026 04:28:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A249606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pORrzHf/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IV3Tfwy2
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM0kVeq1045839
	for <bpf@vger.kernel.org>; Tue, 22 Dec 2026 04:28:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ntLtlUtjRLgAGQfPFbQAHagZBv/Y68SrqmK36Aa8iT0=; b=pORrzHf/8BeOjeLL
	kCZfA2LYh2dg+XBw5wG7wRjPAS5a870Gev5J/BkbshEnO1BIIBkFOps77bTiYQd1
	pvGLXXkcTNUqLfLG10DAKrEi+gaU2RFuz5r+yUq4Wk15s4ezhzTao5HazRsIq3RN
	E66AiKJX71FAN91T6w6/+XlB74L37LP6qPgbV1H/RKbPYJZdffLJSnLeTxo4O2sF
	BvWRxOdkXYOB7l0TvVYWsNP69zNG9iaKB2gM3LmAHMYLp+2QC3PlXzD2aFHu5Dxf
	hZlQ3eNLM/Z9ahnE4KnKIstqG/yxOCGa7J22yaA8otBaq7B4255LuKe5hKYmRsSv
	9t4ZzQ==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq2wyk9ph-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <bpf@vger.kernel.org>; Tue, 22 Dec 2026 04:28:13 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8e410e4b8adso366151b3a.3
        for <bpf@vger.kernel.org>; Mon, 21 Dec 2026 20:28:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797913693; x=1798518493; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ntLtlUtjRLgAGQfPFbQAHagZBv/Y68SrqmK36Aa8iT0=;
        b=IV3Tfwy2/eNqtl/Vj0kwahCXbwYDTfcIuOXf+KbPMViIYJf1fn5aDLYXYO9hL2pG7y
         d1KrjuCTcN0UcfC9lIStRyhg2G/A8k1fPLDLmmJsXwGl9GvtFK/1IYKSGYgWX3PGc+2g
         sCNAHr+NbyTkhSDzLovnzomfqJqNwGJcf7SSxKW1dPVnNePzXm7xzwl2BmL4roomIiTm
         ORrVj5zx6XJts5nGJSleEYxFHlpdwvdeCnWMCCPDZJR1IPIgeGC7beF5UmMIJr9sxCRw
         UMxVYvKTlVewFE2IrENsFBbejmcwrCZwmxoW3WcwyZEH9R0o/e66xl49CzYMZm+105bT
         PRFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797913693; x=1798518493;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ntLtlUtjRLgAGQfPFbQAHagZBv/Y68SrqmK36Aa8iT0=;
        b=fe4KCvaYeTCaC6zi9sr1kML3Q4MLqGAsXnVrkjgVxBdNBC3jrLZnXMH5v5lgxiA2Zh
         ncMf43PUpC+cFsu6G+BIVW1ZWFCj+MeVWsQZKh8yF7PvFkrotw+vCUj+aCCLpAWW3Ps0
         urPzqcxG1Xm/y5zrra95ywugI86+JFZLGknuUBz2Z6SBotirs27CtPmh+b7bTo4Y5zPM
         4+umM9choCBln2RXwGy0RufI7eHbfYSESxKPuhJSvL2SDsDSu5sWOcCciPYh6mQ/Uhay
         aiVaZPQ7y3rehZHlPag2mTx7MRAOl/1dOgYQh/EUKS7QSsHdQCoBp1lGP8nurSI6X8mT
         Ee+Q==
X-Forwarded-Encrypted: i=1; AL+hErFb9kUe+rOA6LEZ3T5wmaICRSp3dUnUmOEf5c3GkEYK60hY9dzsUAxSgPUehby7n3w2vIM=@vger.kernel.org
X-Gm-Message-State: AB4q+uF1OBtRUaSyrDF+crktmrHhP825z0IVR7vVL8TlyTxyNXF150uc
	bAUaCbU0elq12kOt9Bbd0hcN6yjQAEPgEFwgcTKDvSZvesPxYl//aLjokBsfZwFBKMRFxSU4e4r
	hHAYDlGxDTIgjWL16iGaSDxFvtu7rIwIbMqc/daRL9FN+TUEIs2VTJG4=
X-Gm-Gg: AZFdTZfss8q3qEfyG4HkIY1ugVM8wid/k8XZqIjtxOpKRPShO1DY01YX2qoY4T5P3l0
	2ACn/MnpZdPJzsImIBhoeD65N8XN3cnWoCOnZgJyafCeK8o1aO4NrQCUMIhmOzQzOza7APo5WZn
	Z4MXIO8r7fnpNL1G9rRfTCbeWv6U2xGzczDIhFh7Heq28UABZsCArksQpTUQRnAVw8cuYBOPHAU
	T29qGAaKYdxkDAqlaRKto7MCXCJkCJqv+uIgtRyVJ5UTEf2VjDM4c0f3WMtCMXy1eH0cdPgvOqw
	iO/wD9II+Nx3kZbUILr9PRw8ntmt/woP6+2LZur0Nn/uiqdjWsFNgOI17pnRkXhQEX8XMc1/9wJ
	TUxHSHHpI+UW+VB+4ln9f8FUfjhiwGplPyXiq0tlArRoJrrKIC6RiifIf3ECcksny0CZcwdWD/Z
	XFlrWETxvTVmG1zE1x
X-Received: by 2002:a05:6a00:9504:b0:8f2:37db:3b78 with SMTP id d2e1a72fcca58-8f274ddc687mr650561b3a.21.1797913692694;
        Mon, 21 Dec 2026 20:28:12 -0800 (PST)
X-Received: by 2002:a05:6a00:9504:b0:8f2:37db:3b78 with SMTP id d2e1a72fcca58-8f274ddc687mr650523b3a.21.1797913692186;
        Mon, 21 Dec 2026 20:28:12 -0800 (PST)
Received: from alfred-sh01-lnx.ap.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24629fba4sm7062759b3a.55.2026.12.21.20.28.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 20:28:11 -0800 (PST)
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 12:27:23 +0800
Subject: [PATCH net v8 1/2] net: stmmac: dwmac-qcom-ethqos: fix DMA reset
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
Message-Id: <20261222-stmmac-safety-fixes-v8-1-b9c81659dd5d@oss.qualcomm.com>
References: <20261222-stmmac-safety-fixes-v8-0-b9c81659dd5d@oss.qualcomm.com>
In-Reply-To: <20261222-stmmac-safety-fixes-v8-0-b9c81659dd5d@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797913676; l=3907;
 i=hongmei.xu@oss.qualcomm.com; s=20261217; h=from:subject:message-id;
 bh=jl148LvMZbq4muGBWZT7y50pObcPYEa9kRMWzlo65bk=;
 b=z4yDz57/fdsdyp4oMRiCQMQYbyJKkaHGXSZGj/+Gp1f4BU/i4BaWfKaoQRFU0yctzrjmEamVr
 axvpI40uPXBCYkacNlrNF+fsk3DsMiF8B0wn5BszkQb/p4Sw+VSwsQB
X-Developer-Key: i=hongmei.xu@oss.qualcomm.com; a=ed25519;
 pk=rqnNBxkrL56yI2aoxg/FO85i7+bfMvJ7L9H6/wWidic=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAxMyBTYWx0ZWRfX/bVuLPFRcuYP
 wn5R4F/jLgBA1Dpoxc/pOJLX/ZGXz0b90adsUokKJa57RXDpkm0ODFjPP2Q5QyNrgMb1BRKfy5S
 MNLE0V55pya5gFRrmKnU68M7Vx7evbk=
X-Proofpoint-GUID: MGog-lcqhWOFdGzwt7v4xI_HNtBSAExr
X-Authority-Analysis: v=2.4 cv=Wre+otfv c=1 sm=1 tr=0 ts=6b29fc5d cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=jfQH1lpeWI1w2M4j8u4A:9 a=QEXdDO2ut3YA:10
 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAxMyBTYWx0ZWRfX2+1mQbbLiVdo
 pp1Eo7ipYxa0gPFpbS2VdxhcRIYO6Ff+r+sgw92K68xLffxQuDZFq9oad8NY+9rTb/SaAxjyMM5
 v2OcKlnW8xN8QrSwgJNKOB9udemYqeLZEx0Po7KVsh80bhVM65lTFWZC8DEDEIJsbR/5LUN7afk
 1rQR6N8BGTy70RjZJyPjfDwVjPot8M/Ssse33+hK/3SENhBpf6JD/czeSoqIVlDBtienCrLiv5W
 SF42mnYMACxMvl3EiMmv3CpWxsJMLBM9UCpLRQnbJWK0+QZM24TKbCttafXcEsxk/RfVAlWUCGj
 tXBM2S4IeiaCEK8S7m5mJVqdTlKY2PFQIWjM7ZYhyVrMTN6byHBSdiuysD/K0ZQ38jWNvLwU5aC
 yaYiNT2zidDHscepjXwJwaTKHY9eQHwoSMRA40rXpTdT9dCvyKgkavyYvarbbv/vboMVgRhUWTa
 RUR8kSKmgOCx9aASsQQ==
X-Proofpoint-ORIG-GUID: MGog-lcqhWOFdGzwt7v4xI_HNtBSAExr
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_01,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 clxscore=1015 suspectscore=0 spamscore=0
 priorityscore=1501 phishscore=0 adultscore=0 bulkscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220013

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

