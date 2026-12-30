Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798619710;
	b=oox/iGPYicrIaYLzfoGCuARtIATG8blUPYnT4HGhDNgzso4MBE9kTaNnAAD7QSJyf1dE
	 KgI8ro7AkJzHDAlR9kAfbHOzzOPwZxPykUw0bFibdKWBgP9ygwRWfVK9E//uB5fyPYve0
	 47YydQFhI7K1bEB4ZvGaoglIGZIjeMtnB1YOqXt40L0JoE4HyQB8J+E9rbLv6dDZoEh6m
	 VER6DTz0ODMIh+Eyunu8nFzh7yvzXYmr8VrhCwIhjC8cWE69H/mDmt3zi2QD+vqo0pQDh
	 8UlkNBH2XDfCMDLMMwrL3dymgzDDo4QQPyK/TqmRTL5BqSC7nJatFjz09XtvFUYgF2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798619710;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Bfgz3BzJj0e9hSMJwPNf/bRzv29jCaUUEv1xxOzskho=;
	b=t2uRfnDbexKxcW96nB1jg0rDZourKlB3MKms3n52P9/58e5JqQV/ArCRTPiYa+jPF3q/
	 r4++xF00RXzrML4KvD6YuOGZFHldG59f6h8UU0YmDrdJexbXJWExLefViM7AtfXmh8u1T
	 NPtD0bU7Gm/fM29WnRpEcsQ45zWQMF7qLYm3TCSe+kRdZdslQE5vrt4Osgyl9GSMbHEry
	 j6MKNU0T4KZrlFUhf9edv96c9jRyLLTRP4mEYeygIwOYEeAFO4bviM9unveNnMYTNlKyS
	 raxYWkd56DQNsM23Z1wozGLC/qOnvIDAv8Ik1b2I/ytCWxWWlrPTCkp3oomyl9+pzEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JmgOlECe;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TpT2ZiXI;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB933606A685
	for <bpf@vger.kernel.org>; Wed, 30 Dec 2026 08:35:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB933606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JmgOlECe;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TpT2ZiXI
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BU7kd1a2219357
	for <bpf@vger.kernel.org>; Wed, 30 Dec 2026 08:35:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=Bfgz3BzJj0e9hSMJwPNf/b
	Rzv29jCaUUEv1xxOzskho=; b=JmgOlECeQIOd+5wPai1CRkEam7k1kuAHRmcnhb
	1fZWxWePsEZJeYGix8lJAynU7sItIXmS+KxpvxVQ5s1f4qTkuF6QNBi8aFi2QPPJ
	KaVUHNbQrDbX/ZXpFQYNz4Ugw3DuKCS4ixIXMQqzT0S5xeIbAOePA5WIBnWRlLDd
	SgqUJY+DidmBv8uYBGchxAFBC1dOGU3d99EGQE6Nw2gNTh9gvbTX6JOqlEPfX9q0
	5PE26JlsKiRDCsGnTyThu95iJ513DeHQuV2cM0M00X/5gnQQBEbO0gRrNNc9mTuu
	0R5myMTMyOma+su/XSe6saaVIQdohDQaD4IvGFKB2b6xpQiQ==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvwv5g4m0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <bpf@vger.kernel.org>; Wed, 30 Dec 2026 08:35:08 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8f250928625so6905838b3a.0
        for <bpf@vger.kernel.org>; Wed, 30 Dec 2026 00:35:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798619708; x=1799224508; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Bfgz3BzJj0e9hSMJwPNf/bRzv29jCaUUEv1xxOzskho=;
        b=TpT2ZiXI7SFKDEM2f+BxxPg44kpKBZbG9S6Cpnk3BFbUPkxwJPbn7MMbp0RmlxCogX
         DCPsPKx0NGPh/srboZY/nV0gqjJP3p45xLuZnihtywPzM+sSGzCKTRflg+86xvQw/YMj
         V4ctFmRKXtp8ziQd0Ymjleged7U+/Sj5iGXsTDniBv80PzvAFAhybItB/FPlhhdi6xds
         FUniRcAv2vTLB9s/2fc/ielHLweX3osOSZlctI4UYoBFcBV+FEku31F7+EkM5DepOJwi
         vYTRFMqtsKF3Kg4WmQufBFl4dfZfBz2tIrXUR2ca2eMNiQpwx/Q2s77kjfy82hEEDqka
         ICNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798619708; x=1799224508;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Bfgz3BzJj0e9hSMJwPNf/bRzv29jCaUUEv1xxOzskho=;
        b=ru5Kwx+KY9hJFt+13Rzrikx70gqPXVQVoDAFskAHK8MvdMJFwIqWYN7KSjTc890w0V
         bCqnksULykq6jop72x+csQrjJjvE1qYqJjjikhGheszbfpQQvMYIUkffDvb112JiCgp/
         SWI4TJ/D+jkFhezdecQcSydg81UEX4CIdBY1GdKRiDaVictzKZ3dYt/sTuUf7JvkHxZf
         ufJSXHuwFu5k/agA4zeWOa07yF8AtA5EsdMy2eu2+nESx1RFDZQ7fSdebmIHCtEOFzuQ
         f/IF6M6tXNpCeJulxcr9z9JCQoLp65WYp3Wrp8mdZvxctkCgugMwhGdyu40MUYT45xHO
         kL5w==
X-Forwarded-Encrypted: i=1; AL+hErFh+c1PoqR3b86XMIvfGzE4/o0jSovbhfGuf/L+kZsUcEPw8PwCSp0ZuVOh1/zNx1X7Sl4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFZisb0bvMW90/4ggyZz61A3Zc2e5LWARW1dFimrcyk8tsmvx4Q
	Jx3y+YMLnZYlU0fYGje7Zi/Eyw4sut2Vc8f4OTu+l2CMxqAld0z5abM52L1PuN9X0VdT+WsLxuB
	ua75UGBtvujKFCw9cTJaTPndmF5SRlxbvhcP9a+8KLPEmJgDzBC/Runs=
X-Gm-Gg: AZFdTZcngVNvRblGFhqrcNlXEVmwqor/79HB2wBjFBP83NlopRByuVruZws2jItOeDm
	bICQ+1OBFQ8w+XY7yE7c/GhwzOux+ctL+a8+CNA9+TtYg3MaXVdzVnaAHhDtt7nacXQld+mkXd+
	Nd/1STEJvtuk6/O/85ZuydZ/zMfPsMmz4ymFcX5Zr8v+pi4MxfDXwXHpSzED9mMZYRsD55NlCu3
	AbIY0gaE4Y/xdJeSmhxIP5y/dYswuXTptEtojd6RSoPH4B4lyTZQYf33zvl2+PBrrSN9B1ZA4AO
	gDQiCvuaXdfaA1l/IewGyPD3UjGw9l3Dawks51g7hEIbn7KMSSE+/6DfCmUEuxzldL9DngJ0aYS
	VwzKQTbPbOTl/TnX/j0YTu8cNg0BojIYBr+iXJ1Am4D3/FwTcWjpox0dJ5JRcbMJyGW8k6C8QA+
	Qft2AQch7ovEvL+7Ai
X-Received: by 2002:a05:6a00:3392:b0:8e7:3a0:a7ff with SMTP id d2e1a72fcca58-8f274e00e67mr20666843b3a.35.1798619707355;
        Wed, 30 Dec 2026 00:35:07 -0800 (PST)
X-Received: by 2002:a05:6a00:3392:b0:8e7:3a0:a7ff with SMTP id d2e1a72fcca58-8f274e00e67mr20666800b3a.35.1798619706768;
        Wed, 30 Dec 2026 00:35:06 -0800 (PST)
Received: from alfred-sh01-lnx.ap.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24628fc32sm24186756b3a.49.2026.12.30.00.34.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 00:35:06 -0800 (PST)
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Subject: [PATCH net v11 0/2] net: stmmac: Fix regressions from dedicated
 safety IRQ support
Date: Wed, 30 Dec 2026 16:34:54 +0800
Message-Id: <20261230-stmmac-safety-fixes-v11-0-d6d144db9c69@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAC7CNGsC/33OzW7DIAwH8FepOI8Kk0Jgp71H1QMfZmVaki2m0
 aoq7z6aXXJIdrGEsX9/PxjhmJHY6+HBRpwy5aGvD4CXAwtX178jz7E2mBRSg4SWU+k6Fzi5hOX
 OU/5B4q23gAms1wCsbn6NuHzUxTPrsbDLX5Nu/gNDeXrPsWumMoz3JXzSy/C/MZPmgifnAKM5y
 STxbSA6ft/cZxi67ljLEjS1a8psU22lGmODESo2DcIOZVaUlNuUqZSvEmhlY1Rxh7JrSm1TtlJ
 KnVTU6EKSe1eBWFt22wJRsWCaoKJ1Mnqxgc3z/AuWMw1XAwIAAA==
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
Cc: Choong Yong Liang <yong.liang.choong@linux.intel.com>,
        Wong Vee Khee <vee.khee.wong@linux.intel.com>,
        Andrew Lunn <andrew@lunn.ch>, netdev@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org, linux-rt-devel@lists.linux.dev,
        bpf@vger.kernel.org, Hongmei Xu <hongmei.xu@oss.qualcomm.com>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Jianrong Wu <jianrong.wu@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798619699; l=9857;
 i=hongmei.xu@oss.qualcomm.com; s=20261217; h=from:subject:message-id;
 bh=8C64VcyNxl20SInpTl/x4oH5gS6hNMLo+N05eb3kyVE=;
 b=Aomv+lC9UUYvdJBzIBgQsEI73A420x0uW7qWcz5lU/6bvVFBdL64PjMVnQNcs/HHn0wW16MlJ
 w0KnN/lQG6vD+5q2jeFT+CqpKyHZD++ipbCz/ZTuPS/6d3OPCmB9UZc
X-Developer-Key: i=hongmei.xu@oss.qualcomm.com; a=ed25519;
 pk=rqnNBxkrL56yI2aoxg/FO85i7+bfMvJ7L9H6/wWidic=
X-Proofpoint-GUID: 8hWaE490XYvhVGVVcTevHAyGzCJk1rjg
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAzMSBTYWx0ZWRfX2W5V0QuADT+m
 Hr3eIMkbfSXzZ/l3Xm2xkLxKn3ho1CVVdNlGM4r9q1PK0qJp095nah66HC/gIi3rTN289w6DRpQ
 UDX/ZxWoeT9YpvkCkTXj2CU0vmM+Mhs=
X-Proofpoint-ORIG-GUID: 8hWaE490XYvhVGVVcTevHAyGzCJk1rjg
X-Authority-Analysis: v=2.4 cv=Gq/XaU1C c=1 sm=1 tr=0 ts=6b34c23c cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=ue2jlbql-e6wSx74InsA:9 a=QEXdDO2ut3YA:10
 a=O8hF6Hzn-FEA:10 a=zc0IvFSfCIW2DFIPzwfm:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAzMSBTYWx0ZWRfX+k4rfx/yjVec
 I7UdxEMZSmItRVEqIi2bQ6aXrbahx8XYRajoYW4Ma0M7SkjCceem9uLaB+6Q/GD4MKr6qDpIzl9
 VWpvQ7jOfsT+fYm5nrsnCdcr/qIELTzojP1Qso89Zgug4vPbA6fPrvC5OIWNal8WBOb3idPqv1O
 vrcgxC2aZ7UJfenBHiQhoHz+8zNeq4EisrNpdFPr1KLB/AlpVmBs0c184gnUdg79uZtSn/7zvTh
 0LW3CFSx2Xtog5hF9rQx8ULgkcdVOuSHRE232fZe4RGAwVyJarMk6AOv8dxjpcJ2njABoBj7kaA
 Xnb85tFW+K3Pqf1r/wLPg/qyhW3REnuUG3YmYiCIDMIm5zHlLtlKcJBkjxEyaJE/mNVRE8YdsOh
 opGYims8T8P3xzNTB6C1KvaadSiVApgX41OMPRHJcOUdivtY2+g6JmY/e7QGGQlJSnxpHeRGQaf
 ti16c/6fSZoFH5ISzkg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_01,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 lowpriorityscore=0 impostorscore=0 clxscore=1015 phishscore=0
 suspectscore=0 malwarescore=0 spamscore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300031

This series contains 2 patches, both fixing regressions introduced by
commit 5c2215167d12 ("net: stmmac: Add driver support for common safety
IRQ"), which added a dedicated sfty_irq line to the stmmac driver.

Patch 1 fixes a DMA soft reset timeout in dwmac-qcom-ethqos. Commit
3c466d6537b9 enables the SGMII loopback before the DMA reset only at
probe and on runtime resume. Safety error recovery does
dev_close()/dev_open() back to back, so no runtime resume happens, the
loopback stays disabled from the last mac_finish, and the reset runs
while the PHY has not yet recovered its CDR lock. Add a pre_reset hook
that enables the loopback before every DMA reset.

Patch 2 fixes a watchdog crash on PREEMPT_RT kernels caused by an IRQ
storm on the dedicated safety IRQ line. The FuSa checkers are enabled
by default at power-on and keep reporting errors until the link is up,
so the safety IRQ fires as soon as it is requested in stmmac_open(),
and each error triggers stmmac_global_err() -> dev_close()/dev_open()
again. The fix keeps the checkers and their interrupts disabled from
stmmac_hw_setup() until link up, and disables them again on link down.
The issue was reported on a Qualcomm SA8797P device during a reboot
loop test.

Note for dwmac-intel: safety_feat_cfg fields set to 0 are now actively
disabled instead of being left at their reset value. This matches the
intent of commit 5ac712dcdfef ("net: stmmac: enable platform specific
safety features").

Signed-off-by: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
---
Changes in v11:
- Patch 1: update the comments in ethqos_scmi_setup() and
  ethqos_clks_config() to mention the pre_reset hook. No functional
  change (Sashiko).
- Patch 2: start phylink after enabling NAPI and DMA interrupts in
  __stmmac_open(), matching stmmac_resume(), and keep
  stmmac_vlan_restore() before stmmac_request_irq() as upstream, so RX
  events cannot be lost while NAPI is still disabled (Sashiko).
- Patch 2: add a comment that BIT(5) of XGMAC_MTL_ECC_CONTROL is
  reserved (Sashiko).
- Link to v10: https://patch.msgid.link/20261229-stmmac-safety-fixes-v10-0-c83c5d9a2db0@oss.qualcomm.com

Changes in v10:
- Rebased on latest net.
- Patch 2: drop the XGMAC per-field safety_feat_cfg gating and the new
  mrxfee/hdmaee fields; the XGMAC enable path is now unchanged from
  upstream (including writel(0) to MTL_ECC_CONTROL, superseding the v7
  RMW change), and per-field gating goes to net-next (Maxime, Sashiko).
- Patch 2: do not enable XGMAC_RXFCEIE, which has no
  dwxgmac3_mtl_errors[] entry (Sashiko).
- Patch 2: clear XGMAC CPEN in the disable path, so CSR parity is also
  off until link up (Sashiko).
- Patch 2: use memchr_inv() to detect the all-zero disable cfg instead
  of a field-by-field check (Sashiko).
- Patch 2: update the commit message to match.
- Link to v9: https://patch.msgid.link/20261225-stmmac-safety-fixes-v9-0-5545d6eacf21@oss.qualcomm.com

Changes in v9:
- Rebase onto the latest net tree
- Patch 1: reword the commit message and the pre_reset comment to
  describe why commit 3c466d6537b9 does not cover a back-to-back
  dev_close()/dev_open() (loopback left disabled by mac_finish, no
  runtime resume in between), and the scope of the hook. No functional
  change.
- Patch 2: drop the RCWE check on MAC_DPP_FSM_INT_STATUS. The
  unconditional write-back clears it in both clear-on-read and
  write-1-to-clear modes.
- Patch 2: revert the new RXFCES, SCES, SAMS, SUES, RXFAMS and RXFUES
  entries in dwxgmac3_mtl_errors[], they belong to net-next. Keep
  mrxfee and hdmaee in struct stmmac_safety_feature_cfg, as the
  per-field gating in dwxgmac3_safety_feat_config() would otherwise
  leave RXF and HDMA ECC disabled on enable.
- Patch 2: drop the !dma_cap.asp early return in
  stmmac_safety_feat_interrupt(). It was added to skip the spinlock,
  which has since been removed, and has no functional effect.
- Patch 2: document in the commit message that the
  stmmac_xdp_set_prog() path predates this series and is not covered.
- Patch 2: reword the root cause (checkers keep reporting errors until
  link up) and list all code changes in the commit message.
- Document that a safety_feat_cfg field of 0 now means "disabled",
  which affects dwmac-intel (raised in the v7 review).
- Cc dwmac-intel developers for the safety_feat_cfg semantics change.
- Link to v8: https://patch.msgid.link/20261222-stmmac-safety-fixes-v8-0-b9c81659dd5d@oss.qualcomm.com

Changes in v8:
- Remove !stmmac_xdp_is_enabled(priv) guard in stmmac link down and up
  before doing safety configuration.
- Add target tree name in the subject.
- Link to v7: https://patch.msgid.link/20261218-stmmac-safety-fixes-v7-0-389c805d33e1@oss.qualcomm.com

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

 .../ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c    | 26 +++++++++-
 drivers/net/ethernet/stmicro/stmmac/dwmac5.c       | 35 ++++++++++++-
 drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h     |  8 +++
 .../net/ethernet/stmicro/stmmac/dwxgmac2_core.c    | 55 +++++++++++++++++---
 drivers/net/ethernet/stmicro/stmmac/hwif.c         |  3 ++
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c  | 59 +++++++++++++---------
 include/linux/stmmac.h                             |  1 +
 7 files changed, 155 insertions(+), 32 deletions(-)
---
base-commit: a786e9f71866ac875e994e166e555e1da57042c4
change-id: 20261217-stmmac-safety-fixes-7b91ef19b611

Best regards,
--  
Hongmei Xu <hongmei.xu@oss.qualcomm.com>

