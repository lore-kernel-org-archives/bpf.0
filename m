Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798194449;
	b=UZEaHsVCDLnbb++GxIZOklhdMNJ4D7fJNByfDDn3nb+un6R5jo5fdCZXfIZCwe4fL/qV
	 aP6BQWuz1N87cMDhrO7xpgx0rF0ar57NT7zMUplbJOtSTrqT2NlDOBAebGQlsKQJMLZ39
	 tEsEt2rWRIlyFhPCXim5WAAV2/QYLop0YgSKgysVUZeAqwmK+E+hmIHMPeJdLYTUW4gzz
	 xauzxwSWyoZ0NzE/zrvC2a7WXA9JjOWWzodivthVj3VGDZebcyhH6UOPPa1eK1P3plOZf
	 JrKKU84dla37VQWAZnTtBYwbihtQPvyHPZLwJ+zw5bb2IzjpdnBokHWYfzMWgrPwf8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798194449;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=K9CUTPclAoQX3QXpDddIfIgIZfYAcV8UUQ1UXfkvz0A=;
	b=0JRHsIkHGB2UjyecZbCGNus0N6TOqLtwoEzvkZTAuZ8YakK3duhixEodzr4PjpZgIIn2
	 nAUcrikwQ3BxmsuBy6+UjjaH3+7KIorsGAPUpATbbZILBBfrUCYQS38zUOZy7tB7iP9/l
	 ICuLSFgkpt5aSGnMtkOZOnLMiwv7ovPP7F4e7kmjLj7pcoXlQ2yw+/BkfoFxkjBXHVd0r
	 NhfIbFgeFbYz0yK/ISfG8kntzyfao9s0+GKQrqnr/yyXlVJv7njMMBNbNOTz3gta+y64D
	 9YJ7a0AqZnYp8dLQCXmzxNCebNiYH8/2kLS3tWDozUQHmdBB8noUOFJNv0xwnWA6Uig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OqTqGx2D;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=i7N8a7sz;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9561D606A322
	for <bpf@vger.kernel.org>; Fri, 25 Dec 2026 10:27:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9561D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OqTqGx2D;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=i7N8a7sz
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BP86H9I2973306
	for <bpf@vger.kernel.org>; Fri, 25 Dec 2026 10:27:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	K9CUTPclAoQX3QXpDddIfIgIZfYAcV8UUQ1UXfkvz0A=; b=OqTqGx2DLbvyt0c1
	raqw+W9Uz2UALewGIvg996rIYrUl+Aoiuz3x3vDzSeGZiI7v0C3WIpezhOO6xYLt
	u/HKvk10/zMY6s9VvuFHwiPKua6tMoPpj8wHDqZYqIAbZ3PM63eh39NI9h9MToEl
	fRUz+ePBv9KgzPUunOME5uzXzU29HwQ04j0Y+lYlMVn/ail/asZw/DD8DE+fAEa3
	TtHqaPMWnZRJ5M0mharSKynxecj6eYfj4+dQSNbgrHmhy6rhuIZMBoqgJ6JYOAy2
	B7s5J4VmTWrr4OZQCWtHXA+WPXZaeVrVSj+KU2HchM9vCN6Iqsegsf6nuQUwenUs
	GKNc6w==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4js9g01ky0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <bpf@vger.kernel.org>; Fri, 25 Dec 2026 10:27:27 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f79fd09dcdso22916165ad.2
        for <bpf@vger.kernel.org>; Fri, 25 Dec 2026 02:27:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798194446; x=1798799246; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=K9CUTPclAoQX3QXpDddIfIgIZfYAcV8UUQ1UXfkvz0A=;
        b=i7N8a7sz3eo4BhsJeo65j8r1+TLsgWOwV/YUc85PdBWz1nLagkMxTH/j8gSZqRhvxJ
         Xetalg1Uw0mN+bf/iWZgXexsoyj+Cu1dLYfPohOKoiaYLLgRkxQX/5RYeIxPzPAr9nNo
         HrzNJpvgS9510HGthtdIcaRFyVDnKzKKCNmr6sZcWvTfImnHhX5ohY+KwE6PN88Nm6aR
         QnA3TX54NOrLF09rLLjnVjA/IWYxxn7YvtwxUsj1QTnYeInwSAoKIckKIwuJW+XN6qYG
         ckqOtJTlDUk8IVPsaKccZLpoVAP3l7GuDyLOccuFojAzFG30DB5dVOuaeh5GapdVgjIz
         osJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798194446; x=1798799246;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=K9CUTPclAoQX3QXpDddIfIgIZfYAcV8UUQ1UXfkvz0A=;
        b=NXVR26rXR2dYJ+PXlG56VTnSep38UX0Lgbg5SqvSErtVhECrladA6bVSUxZXqIfTf3
         FImRvj7Q0c990oBdubgXLwFXycZ7oqnxv3PGcVsy7gFJ4e4gV0FXkvM5bhsuRvFjLqdN
         egLig3QQUFfOxDbWfl/fwf31u/aeZF/V1G+RI9J2HkrxwykbduTXjwdOMeOu1ftMzp6x
         Wyss1odbP8OtSajvCEcnxxFCJ9/fDVJK2q+RueJRE8qla4iVvJ1ZKQSVRwsXWGIe3qSU
         7k9nEqQMoKmQhWHgqnlAtKWtL1iD9OT9bSbxZ8/7eeTtNozJKnPGylQIMIEapt6hLHrp
         tnGQ==
X-Forwarded-Encrypted: i=1; AL+hErFnYj+bkdol2HUMY5LU4aI+McTDhZdWR2JNwjC4GM6rHFT3faqnJiPmDxxTH0vwrkapDG4=@vger.kernel.org
X-Gm-Message-State: AB4q+uF5ZfyXyVsaR9R8oG+8qjwxzPfmjQBCA1DiVWLrWDiKfy+cp3ps
	AWA5A7DoxqLswQ/MSnOZcrOYTm5hWs1F5O4y4/a5SrJD+S2zQl5dIHUPNiiIk33qCiQhx+3PkRF
	SsvHpPvSUpWBg1WsawlDDtRRN9Cv+6rGnQdNr/HmxcmblzWywjZCg7WI=
X-Gm-Gg: AZFdTZcV3vPKSPcY6ZvdhVqmn0DFFr02cus+OPIllPP5eOfjm3+ihppJ8BIpF0ck7IO
	AbEAe3GMe9FE1ysTFTPrc23hvzIbNW1tLsPochBbWCKYd1hYZoWFTv1ArJ1j0FLuBs9P0BONNPj
	XmH0wQoDaqrMGEJr87ewmXbHvTWKmGsNMvDQg5g5KbGRoyxAyE5phFe8DfvZ2qBbiBigct2phbJ
	2DfUg7x51MN4CRgllMGXxpmIYLXAZsKW7NK0y8jZOX4ABrp2noWr7SH8eEuJHoN5FvGLB0QCaBE
	5LIsrHrLl/sRVFdmFd6GV7Qu5ppnDgXW1h+zMBWLNna5dikaKVBRcJfOK6xb3Te0eROzMlY9a37
	X4ltdvjUR9AI3HAgm+OoWK7eYL0Cy2vNsNWS0QX+wBA5UwQT8HEubwwxZ1QnLJ62LV30JM9Ntjf
	50M6t4hS8TZkX76P+m
X-Received: by 2002:a17:90b:1847:b0:3b8:b65e:264b with SMTP id 98e67ed59e1d1-3bbbb8e08bdmr9788207a91.55.1798194446379;
        Fri, 25 Dec 2026 02:27:26 -0800 (PST)
X-Received: by 2002:a17:90b:1847:b0:3b8:b65e:264b with SMTP id 98e67ed59e1d1-3bbbb8e08bdmr9788185a91.55.1798194445839;
        Fri, 25 Dec 2026 02:27:25 -0800 (PST)
Received: from alfred-sh01-lnx.ap.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbbae813c7sm18888483a91.8.2026.12.25.02.27.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 02:27:25 -0800 (PST)
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Fri, 25 Dec 2026 18:27:05 +0800
Subject: [PATCH net v9 1/2] net: stmmac: dwmac-qcom-ethqos: fix DMA reset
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
Message-Id: <20261225-stmmac-safety-fixes-v9-1-5545d6eacf21@oss.qualcomm.com>
References: <20261225-stmmac-safety-fixes-v9-0-5545d6eacf21@oss.qualcomm.com>
In-Reply-To: <20261225-stmmac-safety-fixes-v9-0-5545d6eacf21@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798194429; l=5583;
 i=hongmei.xu@oss.qualcomm.com; s=20261217; h=from:subject:message-id;
 bh=JK94NhtHY4Gw+3qb5E3XqQLRhvdLAIZMss3EzqLoJ/I=;
 b=qCHPFDwJxAmN+qzTj8ApHcW74II8wk3hUAUQZuQ+OigPCi4L66wuhhIyo05CSNowezOzR65aL
 SMgFg8Zq9yeBsj99sfpV7qxrMMZkbBDWmqDxoMyH1sFKJyFmGznHkSa
X-Developer-Key: i=hongmei.xu@oss.qualcomm.com; a=ed25519;
 pk=rqnNBxkrL56yI2aoxg/FO85i7+bfMvJ7L9H6/wWidic=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDA0MSBTYWx0ZWRfXxmQs8VOvHhdC
 mIE1GpwyL0aclBXGHOA3cB8WKntgbmHqGmig4LNLOD0Pr9LgvihlIrR3gbUqbuN3bUt6Xw9Ot7k
 ZYvxAT8RBR6ZlzXW9Je2qjG6CvOtP/BG8eJNjWXzZNl6t+Muu3jN1dr+ead7YL32DNcJYnvtliN
 IL16H9ct5yuNDDU1L35kvJNijG1yWMQ87rWRsgX+H5z8tgF2BwE6IyPDIPLLjOMrAE16XAVF5yO
 NSEBVCenn4ufwO4mFv1aBs6GBNDgy0D3MAsn8zxi2EWnF05PzjXH+LMQpXTLQMonLpqla/f+889
 dVftx7vjime3t4sNFUxXGzCpk7Q/cr7AzlfB2SpZRPwoMsKC4NKMidLywEqiw2faTaLL0nitswT
 teFe7YZ/Be9Y7K9EJS+OXGWwI12T8azzfCNi0bfl7SwkTm0IVuXaj6yyBokiFMlfGPC1/8B3C31
 3Pn8i/VNvIiO5QOrXPA==
X-Proofpoint-GUID: T4xhQ_dcg6gqnXfItYOyg82AgTCun6Nm
X-Proofpoint-ORIG-GUID: T4xhQ_dcg6gqnXfItYOyg82AgTCun6Nm
X-Authority-Analysis: v=2.4 cv=E7ZYNqdl c=1 sm=1 tr=0 ts=6b2e450f cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=eiKkAcUCDHOdLUrZml4A:9 a=QEXdDO2ut3YA:10 a=O8hF6Hzn-FEA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDA0MSBTYWx0ZWRfX95iJ3eQOlUvz
 F/mC2aEOxu5Gid23i+nbOCsUUJZdPuvjHcaFx8PHW4+htCMHGvrH4UEQbt6zTPfVRl+PdGxiwbF
 rSMjvKjjilHfsE6rx0Y+znBts0WhXXc=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 bulkscore=0 adultscore=0 malwarescore=0
 spamscore=0 lowpriorityscore=0 suspectscore=0 phishscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612250041

After a functional safety error (TXUES), stmmac_reset_subtask() performs
dev_close()/dev_open(). During dev_close(), serdes_powerdown() shuts down
the SerDes. When dev_open() calls stmmac_reset() shortly after
serdes_powerup(), the external PHY has not yet recovered its CDR lock,
so the GMAC4 RX clock domain has no clock and the DMA soft reset fails.

Commit 3c466d6537b9 ("net: stmmac: qcom-ethqos: enable SGMII loopback
during DMA reset on sa8775p-ride-r3") fixed the DMA reset timeout seen
when the PHY gives no RX clock at reset time, by enabling the SGMII
TX-to-RX loopback before the DMA reset on needs_sgmii_loopback
platforms. However, it only enables the loopback at probe and on
runtime resume, through ethqos_clks_config(true). It does not cover a
dev_close()/dev_open() sequence with only a short gap in between, which
is what the safety error recovery does.

In the safety error recovery path, dev_close() and dev_open() run back to
back. stmmac_release() calls pm_runtime_put(), which only queues the
runtime suspend. stmmac_open() then calls pm_runtime_resume_and_get()
before that suspend has run, so the device is still active and the
resume callback is not invoked. The loopback therefore stays disabled
from the last mac_finish, and stmmac_reset() runs with neither the PHY
RX clock nor the loopback. The DMA reset bit never self-clears and the
reset times out. Any other path that reaches stmmac_reset() without a
runtime resume first while the PHY gives no RX clock is affected the same
way.

Add a new pre_reset hook to plat_stmmacenet_data. stmmac_reset() calls it
right before the DMA soft reset. The Qualcomm ETHQOS glue driver uses it
to enable the SGMII loopback and RGMII_CONFIG_FUNC_CLK_EN. The loopback
is still only enabled on needs_sgmii_loopback platforms in SGMII or
2500BASE-X mode, and ethqos_mac_finish_serdes() disables it again once
the link is configured. On the other compatibles the hook only sets
RGMII_CONFIG_FUNC_CLK_EN again. That bit is already set after probe and
nothing clears it, so this is harmless.

Fixes: 3c466d6537b9 ("net: stmmac: qcom-ethqos: enable SGMII loopback during DMA reset on sa8775p-ride-r3")
Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Co-developed-by: Jianrong Wu <jianrong.wu@oss.qualcomm.com>
Signed-off-by: Jianrong Wu <jianrong.wu@oss.qualcomm.com>
Signed-off-by: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
---
 .../net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c    | 18 ++++++++++++++++++
 drivers/net/ethernet/stmicro/stmmac/hwif.c             |  3 +++
 include/linux/stmmac.h                                 |  1 +
 3 files changed, 22 insertions(+)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
index d24509a4b4d7..7968b6445292 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
@@ -632,6 +632,23 @@ static void ethqos_fix_mac_speed_sgmii(void *bsp_priv,
 	ethqos_pcs_set_inband(ethqos, interface == PHY_INTERFACE_MODE_SGMII);
 }
 
+/* The DMA soft reset needs an RX clock. When the external PHY provides
+ * none (e.g. CDR not yet locked right after serdes_powerup()),
+ * needs_sgmii_loopback platforms rely on the SGMII TX-to-RX loopback.
+ * ethqos_mac_finish_serdes() disables the loopback and only a runtime
+ * resume enables it again, which a quick close/open does not go through.
+ * Enable it, together with the functional clock, before every DMA reset.
+ * On other platforms this only sets RGMII_CONFIG_FUNC_CLK_EN again.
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
@@ -951,6 +968,7 @@ static int qcom_ethqos_probe(struct platform_device *pdev)
 		plat_dat->serdes_powerup = qcom_ethqos_serdes_powerup;
 		plat_dat->serdes_powerdown  = qcom_ethqos_serdes_powerdown;
 	}
+	plat_dat->pre_reset = qcom_ethqos_dma_pre_reset;
 
 	/* Enable TSO on queue0 and enable TBS on rest of the queues */
 	for (i = 1; i < plat_dat->tx_queues_to_use; i++)
diff --git a/drivers/net/ethernet/stmicro/stmmac/hwif.c b/drivers/net/ethernet/stmicro/stmmac/hwif.c
index c0560109c90a..072358966460 100644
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
index a67f1f71eb28..d01ab35bc712 100644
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

