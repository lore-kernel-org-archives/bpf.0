Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797569369;
	b=qfBYsaXXs2l0MHYX2hpWbxYQENgAj26FppH85rlR5EsPdg0+lWhSjXkWGgP4PFc7xrRs
	 E7nK5b51ZgfU9MpNBUWrxhz90RAH2TOdNIW/GI7E1N5UJzId1ATfk/c+UpBC/bBo4BYBn
	 HsGcyjc7s/VWoOYqev9EOtfczgfoSAk4wrxxF/qYRrKJRYIdUfPvlBP2lMusSIeDT7RLE
	 JOAsLKTXCfg8ltY6GjOg0IMrL9gsFZy2wneUaB72cF2TXZRoBaNds9L0isBMbFB+aEAA4
	 wqvdaZw3LhmH3OyvjkkmuzduBxWvjl5uhWgr2taMyLX5Q37/LKkcwY5tyBQLQ0cpOLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797569369;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Gl0c77rZ8EvKlcKcawrJnigH5S9vTnS3a1Z/BLYbS1U=;
	b=5Ey/J9e0UzEiQ2QlBBn9eQrgd3CdytjWbBA8bhvYf+okMwDD3AoBPJ+J3dJ0VyelUE9m
	 DONpxpDk6jwxRNjiekRlDkFKM9Tjk8mPJFEDLahs8Qzmv9ZAu+DOUl7Ebxyjiz7snzQ9/
	 asmqXQTjUbro7C5yn3G1WCL+ym+4gozxOIbrr+Gzp+sjPOLUeLtQftsftxWqUtK7vqOn4
	 DRXm2oqG1Mc1WTclWUNFA9ItTEDo1CechGaS7WmqVE35uk0n9a+VZdKQIlVJEv5F9Hzq9
	 8agLq8yqKWhAPwiYRVfZ9ggrzDJQKUXlbiC9mVFP7ciWqdv5k+uPBc938QLK4gCOAsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=p7NnZ8CA;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Kn+GwOHQ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54E83606A32C
	for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 04:49:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54E83606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=p7NnZ8CA;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Kn+GwOHQ
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI3bYga3234053
	for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 04:49:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=Gl0c77rZ8EvKlcKcawrJni
	gH5S9vTnS3a1Z/BLYbS1U=; b=p7NnZ8CANRtdqazwd+PCj+5ZohSSo6RqYFKB0Z
	0uSLeHThHdhmYLNMXP+PAPqysW+PZSM74YZGkmsy+K71c5mNRnX6ukbeUGATkszv
	+I8PGmpzyE+/DL7W1U9KlqR2Z47umUayNRbyVSycc5ZDpWXJtrTREW/veDbC3yXQ
	VdhBmOtoufj0gqV05YRPcb/A/hEmQt0clJmc+rNEpbv+ksqTIu8Y0shyE68W+ITH
	Bbunrk15wbGWrrVxIRnmN5huQ+U8JREGZayuIf18gtT5TnxS+DdnHmjNrPFwQ32N
	+txF7Pqk22dELzs6RkCj1bN71NFuUosWTJfQPTmi8ZhJe8Bw==
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmj90tx7y-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 04:49:28 +0000 (GMT)
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-cc73895c7d5so1831736a12.1
        for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 20:49:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797569368; x=1798174168; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Gl0c77rZ8EvKlcKcawrJnigH5S9vTnS3a1Z/BLYbS1U=;
        b=Kn+GwOHQuD3VlK0BlH0dgum+ENMu5WAjJlAtD7feXjAj6mQEC5zYhscK2xoXkRroLU
         TxRUFRzqGvG4c3bjiy6S586a6JsWI7zh7t64FYHc8OMJXXzmJBVjvG/DvWG85tw5nXP7
         Lpy0F4bNhrWCZ1pUOTxmp/W3GWwVU9K8ZH4C6Bl1uV920+8yF8VdgYz5tMTn1zf2agTO
         gisN66yhSK4BQi8+OhJlC/4ZoQz7dGaeZ5xwwX/Nvmvu2pwb5Yie/EF/eaxQjWjz2rh+
         IOYJ8iciyKRmS03wuEjj83yA7d1y5EKdvz2a6dc1vZjOxJeuU1FHeFmir8JE9OKmWSuM
         kWXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797569368; x=1798174168;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Gl0c77rZ8EvKlcKcawrJnigH5S9vTnS3a1Z/BLYbS1U=;
        b=Nf+uhZzFdmF99u+/kvuW7EBGaHyem0jGBk3Okx8ApCKBr/lmZvB0HLBZ/Is2AxjQhL
         mr6ykzRlvfdgl5xJ6tiQfwh9l/QyyWvq5+m++Scl97nKwXyqiI02ipylEq4m8SJOwM7r
         xdLMSGlFbM1oyo1YHY0AnUxtB0+E4lFHFxamaBeMqm31I6zFExaHLhBDLYf7nNvWkWcb
         D9W5LK2+c0S81u0TUlpyozp2ZO1kFQb2wCX9V7d5kwCjWDOMAtVOjt4FXCG5wo+4MyJQ
         Rahn8vEex8cOJNshSDfdHFfC+pO+koCeJf4TIctSnh7G2FX/Useq9wrUzEfUKH8BG+hC
         jaSA==
X-Forwarded-Encrypted: i=1; AL+hErFOsnUGghpqDAukB7aIc1QdAs8IlVRl3khmA/f66s2BdOK2DMHGFOA2kfYCz/6h7zCwwno=@vger.kernel.org
X-Gm-Message-State: AB4q+uFlC4jkcFBLUpPX4pmBeZip4xOi1IW1ZOyaTlq0G0qlsJh3FVJs
	ymxUoqicqJuFphV9lNbdtJp5as+HUAlD2QvdXfutSwteXr2i0ltF9WYugPe7/NGdr84ITArDiZL
	aiCSIP+Uu6uw9v2PVzKxvan7Vj7XbT76IWmYieUS8hbyRYB9Qz4FXMZ8=
X-Gm-Gg: AZFdTZclcLPgiqeIxNvKdodiHkVxWXBOURJlx70fHOgEpXOaGtjb8MgzTzg+W6MJimm
	71UWGdVgocb+K8PQh/HchCsv+FYMRI3spKJQWjBXK/8zmoQDvE+n8SD0q8/zd903QDGqpltC0JI
	bFUlzy8CNoI1IEW5dV9EOmau+rn8hNx/ieJzA5P3M1zbnomcJJ/goRkF9+twMWzoPxItqQqqdiI
	FG1am817Y2aw75THqDfJ5LDCyyPd5R86unnQrNkUlKBLFiZ7fj5FVnvhawWR0/2tiW4aKWhWRs1
	jjTiVH+3OHRCukaNWh2BdvvGYqkh0dty7rdRGrUIdr76g3G+Aqnb9PTQ29ZnRmohQKHdlx8UUcj
	uS5puqIVL/p6ayvCYpyWFMLCtdu6BgDop9mDNlP+wDeNTdUHR2lP+SimQoYGCL4Rox0mA4HXiuK
	eE7Yqni8PRWttNHcwd
X-Received: by 2002:a17:90b:2243:b0:3b5:a3:4424 with SMTP id 98e67ed59e1d1-3b97023e2ffmr3432764a91.38.1797569367521;
        Thu, 17 Dec 2026 20:49:27 -0800 (PST)
X-Received: by 2002:a17:90b:2243:b0:3b5:a3:4424 with SMTP id 98e67ed59e1d1-3b97023e2ffmr3432740a91.38.1797569366993;
        Thu, 17 Dec 2026 20:49:26 -0800 (PST)
Received: from alfred-sh01-lnx.ap.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a28e50sm86827235ad.26.2026.12.17.20.49.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 20:49:26 -0800 (PST)
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Subject: [PATCH v7 0/2] net: stmmac: Fix regressions from dedicated safety
 IRQ support
Date: Fri, 18 Dec 2026 12:49:15 +0800
Message-Id: <20261218-stmmac-safety-fixes-v7-0-389c805d33e1@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAEu7JGsC/32NTQ6CMBCFr0K6dgjTmCKuvIdhUcpUaqzVTiESw
 t0tuHfzki/vbxFM0RGLc7GISJNjF54Z6kMhzKCfNwLXZxaykgol1sDJe22AtaU0g3UfYqi7Bsl
 i0ylEkZuvSLuRi9f2xzx2dzJpm9oSg+MU4rzfTmrL/X+YFFRgtUbqT0dpJV0Cc/ke9cME78sso
 l3X9Qvc+P/jzwAAAA==
X-Change-ID: 20261217-stmmac-safety-fixes-7b91ef19b611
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797569358; l=6858;
 i=hongmei.xu@oss.qualcomm.com; s=20261217; h=from:subject:message-id;
 bh=NwH79+CkXZjsFtjFxlkrBww+p4CtKqQtqXDWFYzycZ0=;
 b=jIN43s8k2tKan2Fl6UG2ljwFK3AORzpBvjt9lLuNJnVH2NYjkLZ2MoaqtLAi6GBhFOJzBTVWJ
 gYaBVuxiTYTDRaAO9c/vZSZg8DA/mfM2IsLyIfuqBcZ4rnysrk9PvV1
X-Developer-Key: i=hongmei.xu@oss.qualcomm.com; a=ed25519;
 pk=rqnNBxkrL56yI2aoxg/FO85i7+bfMvJ7L9H6/wWidic=
X-Proofpoint-ORIG-GUID: RxeLMCAyFp0JpI2rdxHVjXZxrtUQ3Kud
X-Proofpoint-GUID: RxeLMCAyFp0JpI2rdxHVjXZxrtUQ3Kud
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAxOCBTYWx0ZWRfX+WM4Ek7+XQps
 4msviVQ8JKev3gcRCWkXUqWHX9+F8sUvIi9szqQXYT0JCqnlxZb6ZMSmw9n25Mma/LSY4L15Z+b
 5BUIOfZ2lZu9TJEGltxZrLow3wyU5Iwzdw4D1KHlUzkCUmghGqIV5oizLqVHcsUGRdHU9fQdSUC
 aEnYeiHZCnZbXpMPqfps8r7VHwa+EzWnAdEHWz9UTwv5Gzs9qTg7BynkfcqDOlhf6rGje5WfOC7
 qjn2BmncCDXYYIXHprFdUz2PdBuQHgj1i7/WQuuSLdJ/bv9a3MtcU/6p+hvWkmFYdXAufF6rCAf
 2lh5HvuDQctB6nZiPuwkN4pQQ8LdKDk1/bxuZs2HRN9hCQwN6kw9ERNJFUcI11mghOg/EOHX9JK
 gI0+5RxHUb2cbfrBCjHiGGk1FEEHoI+Hvbjl2feMgZlgaKuRe3AtkxIW5Kb7ZeVp1sRhGNJ3FDD
 kl2my7KaGP5bUWHmaCA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAxOCBTYWx0ZWRfX5YlJpu9akrQt
 S5jFKL/UnJ08m85o3AhpfODmG1i4NmE2Jy8qgom2tgcK4IpsHEHF63qo+pN1XIy/48sqEcEmc6G
 nryyGcnsvoHdH4YXfrERhxufc5yq7QQ=
X-Authority-Analysis: v=2.4 cv=HpzjiETS c=1 sm=1 tr=0 ts=6b24bb58 cx=c_pps
 a=oF/VQ+ItUULfLr/lQ2/icg==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=CF3XPJomW-8aXntL3OwA:9 a=QEXdDO2ut3YA:10
 a=O8hF6Hzn-FEA:10 a=3WC7DwWrALyhR5TkjVHa:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 adultscore=0 phishscore=0
 lowpriorityscore=0 suspectscore=0 spamscore=0 malwarescore=0 clxscore=1015
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180018

This series contains 2 patches, both fixing regressions introduced by
commit 5c2215167d12 ("net: stmmac: Add driver support for common safety
IRQ"), which added a dedicated sfty_irq line to the stmmac driver.

Patch 1 fixes a DMA soft reset hang in dwmac-qcom-ethqos. After a
functional safety error, stmmac_reset_subtask() performs
dev_close()/dev_open(). During dev_close(), serdes_powerdown() shuts
down the SerDes. When dev_open() calls stmmac_reset() shortly after
serdes_powerup(), the external PHY has not yet recovered its CDR lock,
so the GMAC4 RX clock domain has no clock and the DMA soft reset hangs.
The fix registers a pre_reset hook that enables SGMII TX-to-RX loopback
before each DMA reset, providing an internal clock reference independent
of the external PHY. The loopback is cleared on subsequent link start
via mac_finish(). This issue is reported from Qualcomm 8775 and 8255
devices when performing FuSa error injecting test.

Patch 2 fixes a watchdog crash on PREEMPT_RT kernels caused by an IRQ
storm on the dedicated safety IRQ line. The XGMAC MAC fault hardware
interrupt is enabled by default at power-on and stale status accumulates
during boot. When stmmac_open() registers the safety IRQ, the interrupt
fires immediately. On PREEMPT_RT, ifconfig is preempted repeatedly by the
safety IRQ handle looping through stmmac_global_err() ->
stmmac_reset_subtask() -> dev_close()/dev_open() again, leading to
RCU stalls and a watchdog crash. The fix masks all FuSa interrupt enables
and drains stale status registers in stmmac_hw_setup() before IRQ
registration, and re-enables them after link is established. This issue is
reported in Qualcomm 8797 device when performing device reboot loop test.

Signed-off-by: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
---
Changes in v7:
- Use read-modify-write for XGMAC_MTL_ECC_CONTROL in both disable and
  enable paths to avoid clobbering unrelated control bits
- Remove safety_lock spinlock: in single-IRQ mode safety and DMA share
  the same IRQ, the lock adds overhead to every TX/RX interrupt; the
  drain/read race it protected against only risks missing one safety
  event which is acceptable
- Update commit message to accurately reflect all ABI changes: add
  missing hdmaee field, full list of new ethtool -S counters, XDP gate,
  and per-field safety_cfg gating; fix "zeroed safety_cfg" description
- No changes in patch 1, resent for completeness
- Link to v6: https://patch.msgid.link/20261217-stmmac-safety-fixes-v6-0-faa1ed842f2e@oss.qualcomm.com

Changes in v6:
- Rebase onto latest net tree
- Add Reviewed-by tag for patch 1
- Link to v5: https://patch.msgid.link/20261216-safety_fix-v5-0-29d639b506a1@oss.qualcomm.com

Changes in v5:
- All changes are in patch 2, no changes in patch 1, patch 1 got
  reviewed-by tag from Bartosz Golaszewski
- Update bits 16,17,18,20,21,22 in dwxgmac3_mtl_errors[]
- Add hdmaee to stmmac_safety_feature_cfg structure and guard HDMA ECC
  error enablement
- Skip safety configuration for stmmac_xdp
- Move safety_lock to its own cacheline
- Link to v4: https://patch.msgid.link/20261214-safety_fix-v4-0-46e0555123c9@oss.qualcomm.com

Changes in v4:
- Change in patch 1:
  1. Replace fix_soc_reset with a new pre_reset hook in
     plat_stmmacenet_data structure. And assign callback in the Qualcomm Ethqos
     glue driver. The glue driver previously called stmmac_do_callback() via
     fix_soc_reset, which is a core-internal macro not intended for platform
     drivers. The pre_reset callback now only performs pre-reset setup, leaving
     the DMA reset to the core.
  2. Call pre_reset in stmmac_reset().
- Change in patch 2:
  1. Add drain of MAC_DPP_FSM_INT_STATUS in dwmac5_safety_feat_config() when
     asp > 0x1
  2. Add early return in stmmac_safety_feat_interrupt() when !dma_cap.asp to
     skip spinlock acquisition on non-FuSa devices.
  3. Remove unbalanced phylink_stop() from irq_error: in __stmmac_open(),
     introduced by moving phylink_start() to after stmmac_request_irq().
  4. Move safety_lock next to sfty_irq in stmmac_priv structure.
- Link to v3: https://patch.msgid.link/20261211-safety_fix-v3-0-b083bfdba935@oss.qualcomm.com

Changes in v3:
- Update commit message for both patches with detail changes
- Add disable and drain logic for dwmac5_safety_feat_config()
- Add XGMAC_DCEIE back
- Add a IRQ-safe spinlock to serializing safety status registers
  accessing to avoid race between draining and hwirq safety reading
- Move safety config call before phylink_start() to avoid safety being
  re-enabled before IRQ registration.
- Link to v2: https://patch.msgid.link/20261209-safety_fix-v2-0-4412819ed6ef@oss.qualcomm.com

Changes in v2:
- Rebase onto net incorporating commit ed3135d0881a ("net: stmmac: program
  the FSM timeout timer") and 9c9863f9b9f1 ("net: stmmac: re-enable on-chip
  parity checkers for XGMAC ASP 0x2")
- Change in patch 1:
  1. Call stmmac_do_callback() directly in qcom_ethqos_dma_reset() instead of
     dereferencing priv->hw->dma->reset
  2. Remove plat_dat->core_type check before assigning the fix_soc_reset
     callback
- Change in patch 2:
  1. Change error status clear to be based on RCWE
  2. Add mrxfee field to struct stmmac_safety_feature_cfg and guard
     XGMAC_RXFCEIE enable on mrxfee
  3. Disable MTL_ECC_CONTROL in the XGMAC safety disable path
  4. Enable MTL_ECC_CONTROL based on safety_cfg settings in the XGMAC safety
     enable path
  5. Add early return in dwmac4 safety config when safety_feat_cfg is non-NULL
     but all-zero
  6. Remove stmmac_safety_irq_configuration(); HW-level FuSa interrupt masking
     ensures no spurious IRQ fires before requesting irq
  7. Check asp in xgmac safety disable path, skip DPP/FSM settings if
     asp = 0x4 to align with enable path
- Link to v1: https://patch.msgid.link/20261207-safety_fix-v1-0-ff8edc23f44c@oss.qualcomm.com

---
Hongmei Xu (2):
      net: stmmac: dwmac-qcom-ethqos: fix DMA reset timeout after safety error
      net: stmmac: fix MAC safety IRQ storm before handler registration

 .../ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c    |  15 +++
 drivers/net/ethernet/stmicro/stmmac/dwmac5.c       |  39 +++++-
 drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h     |  10 ++
 .../net/ethernet/stmicro/stmmac/dwxgmac2_core.c    | 135 +++++++++++++++++----
 drivers/net/ethernet/stmicro/stmmac/hwif.c         |   3 +
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c  |  55 ++++++---
 include/linux/stmmac.h                             |  21 ++--
 7 files changed, 227 insertions(+), 51 deletions(-)
---
base-commit: 11c49aab69561fecbf7640c5e0bd6c5d74f5fa84
change-id: 20261217-stmmac-safety-fixes-7b91ef19b611

Best regards,
--  
Hongmei Xu <hongmei.xu@oss.qualcomm.com>

