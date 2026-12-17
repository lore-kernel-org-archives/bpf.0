Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797487657;
	b=QTJF8Z1QDW7ilo5laQflwxHUmAOJF5FPh+W93RGRUXpA9yMCKMlTk9WZ0uVW7pTWLltt
	 AzLR5X8m4/3JAEfZBajzhcxQtwqyh+WyjGsPKnQFzG4QD9+J9+kkfj2zQWZ+0pXiUUSZx
	 xfOPbLrmYfAnsv96SrPQ+5zhyFVuriGrSjCQ+tBgxNzrBDSupujY4lVU5thffnxlpK8Ka
	 fZjjz1AnQ8nzbJvYN43UmfzmcxIXvfaptokI1o1mTPRjwohx7uJyjfDIIrNwcQsUvQdb1
	 0Cg1ZCo3dbyB/EM6gZtmnSB4hQ5J5JhqQMV/I4NPi/CtUWEztVE2gX7NblftVTIlk7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797487657;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=fkcZI1/82glJOdz7hy+IrjWoN/T1rwJ+2kfOutjwDLA=;
	b=3dRi6VJojqkykBlUXrebbhUuDIDA41Q1lqGkLTQy/3StBUMrLXSUfavd01tHOnZNq6z6
	 gBoaF/uI7HEqutJSPUYw1bzV3140UU2JBpo9Afd0wcDUnRLk3JrKIYVJUqzRbP9PyfbwW
	 UGEjVS77KJPNHZbTvMQJ/km6yS1hXUOYAeM377uvOmIxUps3A+8nm7wvrbXgT1iqkCDY8
	 dTniVSo7HWSNtNXiPAWlb+HV4JjRdCPQJmWAEVghy0rwQAtC3wCHPCVkyayPdj8gE28zw
	 2opGRSflge13jTfM4F8tqQQgJxMhbmcOWGGjZ9ALPIY/xq8Pw2CuTYjAoBjudguXooA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="O8YKU/u5";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=I22xnJKn;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52A6C606A327
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 06:07:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52A6C606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=O8YKU/u5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=I22xnJKn
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH3bbHA3029218
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 06:07:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=fkcZI1/82glJOdz7hy+Irj
	WoN/T1rwJ+2kfOutjwDLA=; b=O8YKU/u53AU1ZID9k2WAFTKveghHjx+KtMrm2U
	JzIRbhtOEwhWptlJ+/PvgVvNFElvz2K6gFLHqOKkDPW8208TxLhJCPpgy/um57Rt
	pFq2a94RJOFRhY+vuZj4ZIvtZp3uH8BmswH2sZhHJcXfjsQghFVEI241/pG433/C
	smN1916XnMIRqNbZ/UlQw98FdkvA5U8GIqrN+FJAzV3THxBAS3h1YpDRZDVv0usk
	X0/YyKHr+WVGrMPhw2ELeM3/jKm2pMRV2j6apOqhk943537l3Gu/GBatxHN13VrH
	jPduRHw6bwSCcAkkrmtMS8jSB4q8lPm+14q1CknJAKPMfCvA==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm01cadmp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 06:07:35 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f05c68629cso4226985ad.1
        for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 22:07:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797487655; x=1798092455; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=fkcZI1/82glJOdz7hy+IrjWoN/T1rwJ+2kfOutjwDLA=;
        b=I22xnJKnJv1UuI59hPZAOzv6/yXEjZcCDjvcKERSe2xPF6dE7H9Inyq6cadn+nKJLr
         D0kRhGA5r8erv3Zrg72eyweuT3QApj6yiepneULdJCDtbmMhn31My95eYHT3z3ZHRcHb
         TU81o9taabjIm/m/d5RyLlwQOSUaKFn9Q1oUopXRI4LdzjvitIolsGN8Hk7yAaSf98rn
         zeV/C7EKPqcTBEO0/MFvpulNq7AciMbfa6NA4wzD1xZ1d5t1sXAg2bN4brVFoo+KwFzX
         qmqpJ6bfTG+2kyWSYUACUvPzLeANqaSGQg0VIk04Ein/0YxGyyahiJNoe1riLq9jk2m+
         jipA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797487655; x=1798092455;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=fkcZI1/82glJOdz7hy+IrjWoN/T1rwJ+2kfOutjwDLA=;
        b=cMjYiL+8HdZWKbQVGmXm3ydshD6JchP1bvlx9E2Q1Cv8x7KgfaH0DFiZyC8hVYktNV
         7jFixSqVX9ZIXRA5z1ARAfuhL18jmonWTjy5nXTDp1GiZiCwXk18zF3vXuDawMmju+29
         Wa01fiuHL4JQEAjrmvSSgwEyEXuxl2iSvfryxHVFcLB0TgZow8JKoGv2QN6afI84SWpn
         c6iScjNp1JZK1rZH0sfJZiRPhssctG2mVqO+NrYxYTOSK8QhaoXc83NQAFtgQdqAueZt
         D7Istkk5EJMmbx7muxqN7TD0CRR+3EQtCKs3yMIuSbO5D0Od5qWB8OprXMzEvT4MulCu
         xqkQ==
X-Forwarded-Encrypted: i=1; AL+hErHpGc8tyHKCfb3MCff4bC2l9qYlnuDmFQ2i2tXPxwNwpy/qidWFNhuFCuBM0UeJXFHpqeo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHLKC2+zYhWYKRZOC4mwgbJA1dT9Qe+g+acoTnl03fk09KDbwXU
	yV4e8NgsScui2lrT2GRdAwKUyAcnKv5/mIOieq5oqagrBd3TzwslrdUIMLkVLAPtAV/geJBKdPE
	4grFUZupOcNhVl6fd2/at4PASqv1QRd5hlPmSwPaHUaE9/RSYzYwJ52A=
X-Gm-Gg: AZFdTZe7VflfLr4FLyvDNtVQUugqLIOAaUks4DjSrEubuygWf3c14S/uVnTWPBxZ0/3
	KZ/j4/13i3D2qmGeLpuIeEOrIIsRWB6SIFt+M0hnxHoXHsguJ4tbP+IPuBB0Y+yBQR8hWQTkPuA
	LxSPkBPkKcQCzc1YA9dcbh45rjqhBsd63UTCnjw25ntOeFCdkprip6u4Lfe8UjzbzKjXeECJIFx
	g4GokrfHOQHB2gXhTHogvFB0JuuwwGShBCsqG1xWn9CrwTu86OIFxz3vuT3jUKwq/fLtRyr/pRg
	btlzP561YsTKsyZpXSTLL+b2k3/jSB/T4oMcWGc+3RXV9YdrH16UOfIJyt91sRULpeRVna2790Z
	vnRsU3laryV3rUVwlmXodK26CvGVwPiklrqWy3tPGGH6iVJ6isD7tiO3sNCFjUGrBYPZq28KCCQ
	is3t5TC51URLkFr5tv
X-Received: by 2002:a17:903:2301:b0:2e6:1828:59fa with SMTP id d9443c01a7336-2f548b6c23bmr10060285ad.18.1797487654645;
        Wed, 16 Dec 2026 22:07:34 -0800 (PST)
X-Received: by 2002:a17:903:2301:b0:2e6:1828:59fa with SMTP id d9443c01a7336-2f548b6c23bmr10059825ad.18.1797487654056;
        Wed, 16 Dec 2026 22:07:34 -0800 (PST)
Received: from alfred-sh01-lnx.ap.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f511ee0c82sm60539045ad.45.2026.12.16.22.07.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 22:07:33 -0800 (PST)
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Subject: [PATCH v6 0/2] net: stmmac: Fix regressions from dedicated safety
 IRQ support
Date: Thu, 17 Dec 2026 14:07:21 +0800
Message-Id: <20261217-stmmac-safety-fixes-v6-0-faa1ed842f2e@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIABp8I2sC/yXMwQrCMBCE4Vcpe3bBzSGlvop4SOKkrtAq2ViU0
 nc31ePH8M9KhqIwOnUrFSxq+pgb/KGjdAvzCNZrM7mj8+KkZ6vTFBJbyKgfzvqGcR8HQZYhehF
 q5bPgN7TwfPnbXvGOVPcr2rYv6tXFmncAAAA=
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797487645; l=6164;
 i=hongmei.xu@oss.qualcomm.com; s=20261217; h=from:subject:message-id;
 bh=QWHiOS5xMTDDEpP1vVsLUNqPtWln2BJxxA+2tKds1Hg=;
 b=gdcDwLsAjCcm2TvPKZDV149eby6H0DQ8dQzxwMz3OOcONa7/zSoVBQ5fj5MkBsIqUML+bccJw
 RScZ/85act3D7GsRu3J70ef8bPZGTVfJqxXhTSJJcboOqMldp712Ibz
X-Developer-Key: i=hongmei.xu@oss.qualcomm.com; a=ed25519;
 pk=rqnNBxkrL56yI2aoxg/FO85i7+bfMvJ7L9H6/wWidic=
X-Proofpoint-GUID: 9aqQkeyRnk2H1KlLnGa8L3A-wRVkc63r
X-Authority-Analysis: v=2.4 cv=LKPz05W9 c=1 sm=1 tr=0 ts=6b237c27 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=CF3XPJomW-8aXntL3OwA:9 a=QEXdDO2ut3YA:10
 a=O8hF6Hzn-FEA:10 a=1OuFwYUASf3TG4hYMiVC:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAyNCBTYWx0ZWRfXzgPP0KjPS/qO
 tzwBAxtkI08Y9aMQpPyYeesid8wFJ1IuNhYrK88i4Djr8AWIRL9B6AqUSf2X0jBN3ShMSMjgRaB
 U1auBF1KxGagTuvgSYQN3hpliv4TElA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAyNCBTYWx0ZWRfXznJ4w0EMxMml
 rNdQSRjqsDt6jeHc5xwYOFJEiaRpUXYsBHe+UPjgBcumspQfF1/CQqPMkS0b/BjHK9S4NmboJXO
 VZcQNc1qAioIJjHnhtQW/AcgT8EUoNIoZ6jg+6aAZRChVmpvBndNpI4TORW/664V66HARvLgPKI
 RWiBpA/wQvumGWJqSDA57/rEyG3aGpS1mCRcNeGGI77OgUD4mroyP7yu/P3nOZyGfTf1+8qPXJ6
 QYHCIC6WbPmIki8l2ULbwQma6MwYUeOgiqN3wLJaIRsbDGPiN7F9xM/x/E3xBbareZWUT1eKhbJ
 zNMTTIPpYl2cBWcmvOE8Fu3jYdsGqeSWBMZ92iV442xPJ7r54hjtcsFp4lQWPApdTGzy2jkqOAB
 JdJWNtw18arioxA9mEWc0DboJOOSoDGqzfYuSanKjYw/NzImbQqRJP/BYzmPFI7XO9m7XNZg/Ll
 P6BQEz3CgcXDIZcMK+A==
X-Proofpoint-ORIG-GUID: 9aqQkeyRnk2H1KlLnGa8L3A-wRVkc63r
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 suspectscore=0 lowpriorityscore=0 impostorscore=0 spamscore=0
 priorityscore=1501 phishscore=0 clxscore=1011 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170024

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
 .../net/ethernet/stmicro/stmmac/dwxgmac2_core.c    | 132 +++++++++++++++++----
 drivers/net/ethernet/stmicro/stmmac/hwif.c         |   3 +
 drivers/net/ethernet/stmicro/stmmac/stmmac.h       |   2 +
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c  |  64 +++++++---
 include/linux/stmmac.h                             |  21 ++--
 8 files changed, 235 insertions(+), 51 deletions(-)
---
base-commit: 11c49aab69561fecbf7640c5e0bd6c5d74f5fa84
change-id: 20261217-stmmac-safety-fixes-7b91ef19b611

Best regards,
--  
Hongmei Xu <hongmei.xu@oss.qualcomm.com>

