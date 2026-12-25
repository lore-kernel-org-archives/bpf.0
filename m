Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798194458;
	b=mxndrE4g9H2ZFGcdTFNZq/RqRNa4Y3s1u6ZvfFZjrxYdpfuVY7/qI88eJGCPIZQnBOgw
	 vFIeGBXH/XSBkFjVUGkHhI2aYoKkEEbGrEpF70COYRDiYWVziTPl3gJE3ha0qXwStTLGA
	 PjMEGaxpqaMcujdKybXrqtEPn9ktyn75NahQDOaa2PdhbwDT+6zWcRfHZAnX6biSusE0E
	 eonRpdF4rDM45s3cZjGuBeZIFdZVjtQnNqMDK1eS4eBMXfQ7i/eTFL+hbprc/mVdxn3Kd
	 bOvfEGUe0sxwrNVjVHImFVk67M8S0MVOB4kiPEfCf1vKgOXxw6FbwvtCI4Tsol8SO6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798194458;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=byyBm0MGrzKk8kBCXKvtMgjOwr6dRIlrY0U3hxnsy5M=;
	b=VsNLCAGwRRcCPc9u2LlRa4el6soCU+9r046Ycr5vDb5N9oRRzZgifQHryGLKGNSXBc0N
	 9yzkgJWmYWP2mGusdJwi8HlC0yS4oslMNE2v2gJKsyk+I/y3ZF0Y1TyPIqJDjComg3nLf
	 +gU2veaL9b0rLv/ZxWzNqGJiUuoFZ4Zjw7oTQ9IP431AgnIjeZT+hxZB1sRCsVN1S9/HT
	 c59f68kzWVwGQm//6Ky21EpMtLX0jInh1soXZ5FSXfJgnGOZUmTOdA4jGhf4iN1E+vwkR
	 /ZrBUvD0q7ziEbFMErsAizzzRCsZABRxvsSgUmkOVD2/pnXDXnR+LYu5XbCjohTKOEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JwcOMDbm;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RFRzor2P;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EA63606A31A
	for <bpf@vger.kernel.org>; Fri, 25 Dec 2026 10:27:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0EA63606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JwcOMDbm;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RFRzor2P
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BP86f0j3715251
	for <bpf@vger.kernel.org>; Fri, 25 Dec 2026 10:27:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	byyBm0MGrzKk8kBCXKvtMgjOwr6dRIlrY0U3hxnsy5M=; b=JwcOMDbmBg9TIIAK
	rJk7WZu8fRXwsyyfet0/Itrni1ySawuMyBgCCg3pK4kTZ3H1XcNqq+ca/FffjDAs
	EMz6Cp/DHw6B6l7puRQfVqu/fVogZIsStY7xU9GkQBi+xz9SPyMLU50jemrV+WS3
	RGJrQsE2MV3hd1AnANL7Ho9Dc6QmMjbqJS/aJc3UQDm1zrwomN3NWVVbLZbIJW5b
	dcP0z2e6ddK5Z3hhxfcAysfM856XO6naNkhKn+3QZhzqUxoaQX2b6JT7Za5auNzX
	9F4uGfE3SgeJF3a0SdTfp9JJgy4TkJFmNX8Ymc6TcbkE2QBoGT3hQXkn0Ca5oT59
	yEWPoQ==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4js26waxxp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <bpf@vger.kernel.org>; Fri, 25 Dec 2026 10:27:35 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8eab13d75efso1980244b3a.3
        for <bpf@vger.kernel.org>; Fri, 25 Dec 2026 02:27:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798194455; x=1798799255; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=byyBm0MGrzKk8kBCXKvtMgjOwr6dRIlrY0U3hxnsy5M=;
        b=RFRzor2P1l/KMvIBsSReo67gfcPsB8w1SHwUMt7CenKoEHAHRVbQxmMU3z9e/AOe6z
         GvE8Q7mGDy+wap/7FqBQAC7iPpZ6VTgoyoSSxHqQ/P7pbWALQQhF/0jzbKiDyXlBv7aD
         lv+/NVlcA8+RcdJ3M44iw5TKnMqsjHKAyByTbZ7Crth5BmAiNyRV5prYbfcaedLzRurq
         eRa1E1EM2a3BuNoJXsRgI5humfp+ZTRYrUoNUZk0kAidRCEleuWbKsI6DOo+n4D0lPtu
         PbdLTF9UuZFBgqx+twHXJF/HGtr6+0Pbetq9yKo/SeR2aWzJyV7YpwDnDcbwt7LJKmYQ
         dcZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798194455; x=1798799255;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=byyBm0MGrzKk8kBCXKvtMgjOwr6dRIlrY0U3hxnsy5M=;
        b=QvvOqnZXv9d7jdtdXVnSTpaaBeT3uK/uceEHmOOp3KbhzTDKZBP/8RbZruRUOrpnYu
         NSZbCojqxc6lUBsm3Kedju6CUNGzC02AwpgCESBw7R6Vdegd/UvSRR9yU4x5+9/m0V/u
         wRQp9jLfvP6jY9YSTcP6gftpUCVFKboc6MLNvbgkZ6rXMNkWmRFEiAPdD8FSauBdmfv9
         q8/7ueQWA9c8ns8rGn6mvNZ4QG3TuuHed2kcVKR3mM92wgdbuhDP/J2JmL9s37WJUv/U
         I6rgOA7tWgAnZB+zVk+jNexVJ60TG5H4NKwRo/5Pb+4WjQlsZJ7ysywOhMl4KN6yCvoS
         oI6w==
X-Forwarded-Encrypted: i=1; AL+hErHhmbZvhgU1xDdEP9UIT8sCHfxeO83UWA/JP7r+rcGxe0V/DvsH9IA1UFrYuaOwONm72ZI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGm0nxR09JONDvx+XhVoAzqQfqAnx1qFN8Ig5cW56tE7P8OcE6F
	Mqx6rgCh0fsOWKPEDsrrO2SyRmAKV4lD/1TKNyrvulZshno15JHObAPFLi8MNjyP8M2epbSpzMR
	jubLvU3dKn3b4i9jSUqeIw6VSNNqFSnPRNnxRIyi7utJDHTcuYWWtTvI=
X-Gm-Gg: AZFdTZeHvy6aUngRe58CPdJfveE1q5GDXJe6pSkdzfLMeKVG7snljBGXAlPsxXWXPZM
	6ew+96PmjR5DJ9Pdy6zNGRPiqwpShGCtNLHwmgIijlQwU4NodP0tDyw0gxMfpEbJIj4ZkXtF2Hb
	x3ELeiVQtoYuZjy6ujjLbxx1Zv1K8xH66p/zGtW19nur9c45rGBxmLsCUs2Vab9MpjBWGYPUjf+
	VBhj/88iixI6rsOpdxhG2yAe169gSB+QiZEj7YmXoSY10ZxQLyLqAj8t+VZKHp3N8hJ/AQF3a8v
	Zn6IDpQBlA+Jx5BtD56j8SzUdoK8/BtahIWRrwF3zf6vW0L8ydHKhDYukbmJU/bHvkIppk2mE6R
	ysWfKdxAoBOd+Mk1IpW+iV3y8YmEhdTVQIL5VTRu9LPoQ9ycyaSejSe4f+0L3Z6WSKetKfwEGTB
	DTkVwp5jBJ0LjN7D6D
X-Received: by 2002:a17:90b:1c8c:b0:3ac:b867:81df with SMTP id 98e67ed59e1d1-3bbbb7d1855mr9141822a91.39.1798194454517;
        Fri, 25 Dec 2026 02:27:34 -0800 (PST)
X-Received: by 2002:a17:90b:1c8c:b0:3ac:b867:81df with SMTP id 98e67ed59e1d1-3bbbb7d1855mr9141775a91.39.1798194453708;
        Fri, 25 Dec 2026 02:27:33 -0800 (PST)
Received: from alfred-sh01-lnx.ap.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbbae813c7sm18888483a91.8.2026.12.25.02.27.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 02:27:33 -0800 (PST)
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Fri, 25 Dec 2026 18:27:06 +0800
Subject: [PATCH net v9 2/2] net: stmmac: fix MAC safety IRQ storm before
 handler registration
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
Message-Id: <20261225-stmmac-safety-fixes-v9-2-5545d6eacf21@oss.qualcomm.com>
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
        bpf@vger.kernel.org, Hongmei Xu <hongmei.xu@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798194429; l=17825;
 i=hongmei.xu@oss.qualcomm.com; s=20261217; h=from:subject:message-id;
 bh=k9mo+PpUqS1Co/yTjvFpwYIevMjMvg+crvsPNohf2+o=;
 b=ew28qvh7suvN7P6bU4Rt+IgfgzMJzP3CIBNmt4tBkiSxeVU5040S5fiSxfd3W11FintxSZO1l
 o+EkO98RQ76A/U+si+n38TpNklB1o3LGdFVUq26GyJlU2g/9rEh3nCz
X-Developer-Key: i=hongmei.xu@oss.qualcomm.com; a=ed25519;
 pk=rqnNBxkrL56yI2aoxg/FO85i7+bfMvJ7L9H6/wWidic=
X-Proofpoint-ORIG-GUID: yy9ueZI4zFY-jcMvg85MLgbQlL8DuuPJ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDA0MSBTYWx0ZWRfX5OPgYXP3jyBD
 hXhhwk1R8oLshbZNv/sWq37RXNR3CnB8VGYgEwmhJ+zKQXqjRiH5TW/HS1ivrLLjnnYi4w+QkmZ
 xrqVJtkk39BVWjbtvc6b4pyPV3g6id8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDA0MSBTYWx0ZWRfX4IpIerVX+I0O
 jag5f6ZK0lLk6tH3jaQpVc+5Z/jxGeqD/JEUi+1PF4qXmMB9rlZSELkix/OU/01kdPOd24ykwb3
 QEnK7j0HeuS7V1qzPwiHh6Tn2zlmIVri4xvm3jHHGMEzKDDem7D2dMwmQXiIjDxCkDOWPGkm9jw
 eeoXOTbIlNPcRAvp59jy/mRSmFMSzYwHXSPPcJMmb5e3QivPU5nEQNJLC9s/Kk3Rzucny0iieMx
 Gof847Cqd9W1LNvw8Bebf5jduVJgQfBReTa3EDtHLgpbJBRvt0T7WlUJJCEU7grImeNAVa6k+5C
 gEWn0p8WuozAeiext2oR3Sb+T/8j6772Ii0D1RnkjfdZS0fXLMdixky+OWzyzc9wlaSaxJwguqI
 PCWS4HjdvtBYqKsx2O+IAuOSRHSkKAlxC7M/GB+UzpF5hKVsL/AxLeNirZB+WdCuRHydv3mN2PV
 e1lk1+x3ROG9XnwwrZA==
X-Authority-Analysis: v=2.4 cv=He6B3SE8 c=1 sm=1 tr=0 ts=6b2e4517 cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=WoAxN4b04h385O-DnhcA:9 a=QEXdDO2ut3YA:10
 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-GUID: yy9ueZI4zFY-jcMvg85MLgbQlL8DuuPJ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 priorityscore=1501 suspectscore=0 clxscore=1015
 impostorscore=0 lowpriorityscore=0 bulkscore=0 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612250041

The FuSa checkers and their interrupts are enabled by default at
power-on, and stale status accumulated during boot asserts the safety
IRQ line before the handler is registered. When stmmac_open() requests
the safety IRQ, it fires immediately. Draining the status once is not
enough: until the link is up, the checkers keep reporting new errors.
Each uncorrectable error goes through stmmac_global_err() ->
stmmac_reset_subtask() -> dev_close()/dev_open(), which brings the link
down again, so the IRQ keeps firing while stmmac_open() is still
running. On PREEMPT_RT systems, ifconfig is preempted continuously,
leading to RCU stalls and a watchdog crash.

Keep the checkers and their interrupts disabled until the link is up:

 - Rework stmmac_safety_feat_configuration() to take a bool. Call it
   with false in stmmac_hw_setup(), before the safety IRQ is requested,
   with true in stmmac_mac_link_up(), and with false again in
   stmmac_mac_link_down().
 - In dwmac5_safety_feat_config() and dwxgmac3_safety_feat_config(),
   when called with a non-NULL cfg, first disable the checkers
   (MTL_ECC_CONTROL, FSM parity/timeout, DPP) and the ECC interrupt
   enables, then drain the status registers. The interrupt enables only
   gate correctable ECC errors; uncorrectable ECC, DPP and FSM errors
   can only be silenced by disabling the checkers. An all-zero cfg
   returns after this step. A NULL cfg enables all features as before.
 - In dwxgmac3_safety_feat_config(), program MTL_ECC_CONTROL and the
   interrupt enables per safety_feat_cfg field instead of enabling all
   of them. Add the mrxfee and hdmaee fields to struct
   stmmac_safety_feature_cfg for the XGMAC RXF and HDMA ECC checkers.
 - In __stmmac_open(), call phylink_start() and stmmac_vlan_restore()
   after stmmac_request_irq(), so the link cannot come up and re-enable
   the checkers before the safety IRQ handler is registered. Drop the
   now unbalanced phylink_stop() on the irq_error path.
 - Lower the enable/disable messages to netdev_dbg(), as they are now
   printed on every link change.

Since the checkers are now disabled first and only the requested ones
are re-enabled, a safety_feat_cfg field of 0 now means "disabled"
rather than "leave the reset value untouched". This matches the intent
of commit 5ac712dcdfef ("net: stmmac: enable platform specific safety
features"), which added these fields for dwmac-intel so that features
not present on the hardware are not enabled.

stmmac_xdp_set_prog() can also hit the same storm. When an XDP
program is attached or detached on a running interface,
stmmac_xdp_release() frees the safety IRQ with the safety sources still
enabled, and stmmac_xdp_open() requests it again without masking or
draining them first. This path predates this series and is not covered
by this patch.

Fixes: 5c2215167d12 ("net: stmmac: Add driver support for common safety IRQ")
Signed-off-by: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
---
 drivers/net/ethernet/stmicro/stmmac/dwmac5.c       |  39 ++++++-
 drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h     |   8 ++
 .../net/ethernet/stmicro/stmmac/dwxgmac2_core.c    | 118 ++++++++++++++++++---
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c  |  63 ++++++-----
 include/linux/stmmac.h                             |  20 ++--
 5 files changed, 197 insertions(+), 51 deletions(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac5.c b/drivers/net/ethernet/stmicro/stmmac/dwmac5.c
index 1d1a36930ddf..72ce95641b2b 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac5.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac5.c
@@ -204,8 +204,45 @@ int dwmac5_safety_feat_config(void __iomem *ioaddr, unsigned int asp,
 	if (!asp)
 		return -EINVAL;
 
-	if (!safety_feat_cfg)
+	if (safety_feat_cfg) {
+		/* 1. Disable and drain ECC interrupt sources */
+		writel(0x0, ioaddr + MTL_ECC_INT_ENABLE);
+		writel(0x0, ioaddr + DMA_ECC_INT_ENABLE);
+
+		value = readl(ioaddr + MTL_ECC_CONTROL);
+		value &= ~(TSOEE | MRXPEE | MESTEE | MRXEE | MTXEE);
+		writel(value, ioaddr + MTL_ECC_CONTROL);
+
+		value = readl(ioaddr + MTL_ECC_INT_STATUS);
+		writel(value, ioaddr + MTL_ECC_INT_STATUS);
+
+		value = readl(ioaddr + DMA_ECC_INT_STATUS);
+		writel(value, ioaddr + DMA_ECC_INT_STATUS);
+
+		/* 2. Disable FSM parity/timeout and DPP */
+		if (asp > 0x1) {
+			value = readl(ioaddr + MAC_FSM_CONTROL);
+			value &= ~(PRTYEN | TMOUTEN);
+			writel(value, ioaddr + MAC_FSM_CONTROL);
+
+			value = readl(ioaddr + MTL_DPP_CONTROL);
+			value &= ~(EPSI | EDPP);
+			writel(value, ioaddr + MTL_DPP_CONTROL);
+
+			value = readl(ioaddr + MAC_DPP_FSM_INT_STATUS);
+			writel(value, ioaddr + MAC_DPP_FSM_INT_STATUS);
+		}
+
+		/* All-zero cfg: disable-only path, return without re-enabling */
+		if (!safety_feat_cfg->tsoee && !safety_feat_cfg->mestee &&
+		    !safety_feat_cfg->mrxee && !safety_feat_cfg->mtxee &&
+		    !safety_feat_cfg->mrxpee && !safety_feat_cfg->prtyen &&
+		    !safety_feat_cfg->tmouten && !safety_feat_cfg->edpp &&
+		    !safety_feat_cfg->epsi)
+			return 0;
+	} else {
 		safety_feat_cfg = &all_safety_feats;
+	}
 
 	/* 1. Enable Safety Features */
 	value = readl(ioaddr + MTL_ECC_CONTROL);
diff --git a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h
index 0107c15e1d39..3114806fe8cd 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h
+++ b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h
@@ -279,10 +279,18 @@
 #define XGMAC_ADDR			GENMASK(9, 0)
 #define XGMAC_MTL_RXP_IACC_DATA		0x000010b4
 #define XGMAC_MTL_ECC_CONTROL		0x000010c0
+#define XGMAC_MTL_ECC_CONTROL_MTXED	BIT(0)   /* MTL Tx FIFO ECC Checker Disable */
+#define XGMAC_MTL_ECC_CONTROL_MRXED	BIT(1)   /* MTL Rx FIFO ECC Checker Disable */
+#define XGMAC_MTL_ECC_CONTROL_MGCLED	BIT(2)   /* MTL GCL ECC Checker Disable */
+#define XGMAC_MTL_ECC_CONTROL_MRXPED	BIT(3)   /* MTL Rx Parser ECC Checker Disable */
+#define XGMAC_MTL_ECC_CONTROL_TSOED	BIT(4)   /* TSO Memory ECC Checker Disable */
+#define XGMAC_MTL_ECC_CONTROL_HDMAED	BIT(6)   /* HDMA ECC Checker Disable */
+#define XGMAC_MTL_ECC_CONTROL_RXFED	BIT(16)  /* MAC RXF Memory ECC Checker Disable */
 #define XGMAC_MTL_SAFETY_INT_STATUS	0x000010c4
 #define XGMAC_MEUIS			BIT(1)
 #define XGMAC_MECIS			BIT(0)
 #define XGMAC_MTL_ECC_INT_ENABLE	0x000010c8
+#define XGMAC_RXFCEIE			BIT(16)
 #define XGMAC_RPCEIE			BIT(12)
 #define XGMAC_ECEIE			BIT(8)
 #define XGMAC_RXCEIE			BIT(4)
diff --git a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
index 7f94b92125c3..032546abf0d8 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
@@ -851,26 +851,110 @@ dwxgmac3_safety_feat_config(void __iomem *ioaddr, unsigned int asp,
 			    struct stmmac_safety_feature_cfg *safety_cfg,
 			    unsigned int csr_clk_mhz)
 {
+	/* all_safety_feats is used when safety_cfg is NULL (enable everything) */
+	struct stmmac_safety_feature_cfg all_safety_feats = {
+		.mrxfee = 1,
+		.hdmaee = 1,
+		.tsoee = 1,
+		.mrxpee = 1,
+		.mestee = 1,
+		.mrxee = 1,
+		.mtxee = 1,
+		.edpp = 1,
+		.prtyen = 1,
+		.tmouten = 1,
+	};
 	u32 value;
 
 	if (!asp)
 		return -EINVAL;
 
-	/* 1. Enable Safety Features */
-	writel(0x0, ioaddr + XGMAC_MTL_ECC_CONTROL);
+	if (safety_cfg) {
+		/* 1. Disable and drain ECC interrupt sources */
+		writel(0x0, ioaddr + XGMAC_MTL_ECC_INT_ENABLE);
+		writel(0x0, ioaddr + XGMAC_DMA_ECC_INT_ENABLE);
+		value = readl(ioaddr + XGMAC_MTL_ECC_CONTROL);
+		value |= XGMAC_MTL_ECC_CONTROL_MTXED | XGMAC_MTL_ECC_CONTROL_MRXED |
+			 XGMAC_MTL_ECC_CONTROL_MGCLED | XGMAC_MTL_ECC_CONTROL_MRXPED |
+			 XGMAC_MTL_ECC_CONTROL_TSOED | XGMAC_MTL_ECC_CONTROL_HDMAED |
+			 XGMAC_MTL_ECC_CONTROL_RXFED;
+		writel(value, ioaddr + XGMAC_MTL_ECC_CONTROL);
+
+		value = readl(ioaddr + XGMAC_MTL_ECC_INT_STATUS);
+		writel(value, ioaddr + XGMAC_MTL_ECC_INT_STATUS);
+
+		value = readl(ioaddr + XGMAC_DMA_ECC_INT_STATUS);
+		writel(value, ioaddr + XGMAC_DMA_ECC_INT_STATUS);
+
+		/* 2. Disable and drain FSM/DPP interrupt sources */
+		if (asp != 0x4) {
+			value = readl(ioaddr + XGMAC_MAC_FSM_CONTROL);
+			value &= ~(XGMAC_PRTYEN | XGMAC_TMOUTEN);
+			writel(value, ioaddr + XGMAC_MAC_FSM_CONTROL);
+
+			value = readl(ioaddr + XGMAC_MTL_DPP_CONTROL);
+			value |= XGMAC_DPP_DISABLE;
+			writel(value, ioaddr + XGMAC_MTL_DPP_CONTROL);
+
+			value = readl(ioaddr + XGMAC_MAC_DPP_FSM_INT_STATUS);
+			writel(value, ioaddr + XGMAC_MAC_DPP_FSM_INT_STATUS);
+
+			value = readl(ioaddr + XGMAC_DMA_DPP_INT_STATUS);
+			writel(value, ioaddr + XGMAC_DMA_DPP_INT_STATUS);
+		}
+
+		/* All-zero cfg: disable-only path, return without re-enabling */
+		if (!safety_cfg->mrxfee && !safety_cfg->hdmaee &&
+		    !safety_cfg->tsoee && !safety_cfg->mrxpee &&
+		    !safety_cfg->mestee && !safety_cfg->mrxee &&
+		    !safety_cfg->mtxee && !safety_cfg->prtyen &&
+		    !safety_cfg->tmouten && !safety_cfg->edpp)
+			return 0;
+	} else {
+		safety_cfg = &all_safety_feats;
+	}
 
-	/* 2. Enable MTL Safety Interrupts */
+	/* 3. Enable ECC control based on safety_cfg */
+	value = readl(ioaddr + XGMAC_MTL_ECC_CONTROL);
+	value |= XGMAC_MTL_ECC_CONTROL_MTXED | XGMAC_MTL_ECC_CONTROL_MRXED |
+		 XGMAC_MTL_ECC_CONTROL_MGCLED | XGMAC_MTL_ECC_CONTROL_MRXPED |
+		 XGMAC_MTL_ECC_CONTROL_TSOED | XGMAC_MTL_ECC_CONTROL_HDMAED |
+		 XGMAC_MTL_ECC_CONTROL_RXFED;
+	if (safety_cfg->mtxee)
+		value &= ~XGMAC_MTL_ECC_CONTROL_MTXED;
+	if (safety_cfg->mrxee)
+		value &= ~XGMAC_MTL_ECC_CONTROL_MRXED;
+	if (safety_cfg->mestee)
+		value &= ~XGMAC_MTL_ECC_CONTROL_MGCLED;
+	if (safety_cfg->mrxpee)
+		value &= ~XGMAC_MTL_ECC_CONTROL_MRXPED;
+	if (safety_cfg->tsoee)
+		value &= ~XGMAC_MTL_ECC_CONTROL_TSOED;
+	if (safety_cfg->hdmaee)
+		value &= ~XGMAC_MTL_ECC_CONTROL_HDMAED;
+	if (safety_cfg->mrxfee)
+		value &= ~XGMAC_MTL_ECC_CONTROL_RXFED;
+	writel(value, ioaddr + XGMAC_MTL_ECC_CONTROL);
+
+	/* 4. Enable MTL Safety Interrupts */
 	value = readl(ioaddr + XGMAC_MTL_ECC_INT_ENABLE);
-	value |= XGMAC_RPCEIE; /* RX Parser Memory Correctable Error */
-	value |= XGMAC_ECEIE; /* EST Memory Correctable Error */
-	value |= XGMAC_RXCEIE; /* RX Memory Correctable Error */
-	value |= XGMAC_TXCEIE; /* TX Memory Correctable Error */
+	if (safety_cfg->mrxfee)
+		value |= XGMAC_RXFCEIE; /* RXF Memory Correctable Error */
+	if (safety_cfg->mrxpee)
+		value |= XGMAC_RPCEIE; /* RX Parser Memory Correctable Error */
+	if (safety_cfg->mestee)
+		value |= XGMAC_ECEIE;  /* EST Memory Correctable Error */
+	if (safety_cfg->mrxee)
+		value |= XGMAC_RXCEIE; /* RX Memory Correctable Error */
+	if (safety_cfg->mtxee)
+		value |= XGMAC_TXCEIE; /* TX Memory Correctable Error */
 	writel(value, ioaddr + XGMAC_MTL_ECC_INT_ENABLE);
 
-	/* 3. Enable DMA Safety Interrupts */
+	/* 5. Enable DMA Safety Interrupts */
 	value = readl(ioaddr + XGMAC_DMA_ECC_INT_ENABLE);
 	value |= XGMAC_DCEIE; /* Descriptor Cache Memory Correctable Error */
-	value |= XGMAC_TCEIE; /* TSO Memory Correctable Error */
+	if (safety_cfg->tsoee)
+		value |= XGMAC_TCEIE; /* TSO Memory Correctable Error */
 	writel(value, ioaddr + XGMAC_DMA_ECC_INT_ENABLE);
 
 	/* 0x4: Only ECC Protection for External Memory feature is
@@ -879,10 +963,12 @@ dwxgmac3_safety_feat_config(void __iomem *ioaddr, unsigned int asp,
 	if (asp == 0x4)
 		return 0;
 
-	/* 4. Enable Parity and Timeout for FSM */
+	/* 6. Enable Parity and Timeout for FSM */
 	value = readl(ioaddr + XGMAC_MAC_FSM_CONTROL);
-	value |= XGMAC_PRTYEN; /* FSM Parity Feature */
-	value |= XGMAC_TMOUTEN; /* FSM Timeout Feature */
+	if (safety_cfg->prtyen)
+		value |= XGMAC_PRTYEN; /* FSM Parity Feature */
+	if (safety_cfg->tmouten)
+		value |= XGMAC_TMOUTEN; /* FSM Timeout Feature */
 	writel(value, ioaddr + XGMAC_MAC_FSM_CONTROL);
 
 	/* Program the FSM active timer so the timeout checker actually fires.
@@ -899,15 +985,15 @@ dwxgmac3_safety_feat_config(void __iomem *ioaddr, unsigned int asp,
 		writel(value, ioaddr + XGMAC_MAC_FSM_ACT_TIMER);
 	}
 
-	/* 5. Enable CSR Parity Protection */
+	/* 7. Enable CSR Parity Protection */
 	value = readl(ioaddr + XGMAC_MAC_SCSR_CONTROL);
 	value |= XGMAC_CPEN; /* CSR Parity Feature */
 	writel(value, ioaddr + XGMAC_MAC_SCSR_CONTROL);
 
-	/* 6. Enable Data Path Parity Protection */
+	/* 8. Enable Data Path Parity Protection */
 	value = readl(ioaddr + XGMAC_MTL_DPP_CONTROL);
-	/* already enabled by default, explicit enable it again */
-	value &= ~XGMAC_DPP_DISABLE;
+	if (safety_cfg->edpp)
+		value &= ~XGMAC_DPP_DISABLE;
 	writel(value, ioaddr + XGMAC_MTL_DPP_CONTROL);
 
 	return 0;
diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
index c311f4e5d2d5..fdaa3eccfc3c 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
@@ -1085,12 +1085,40 @@ static int stmmac_mac_finish(struct phylink_config *config, unsigned int mode,
 	return 0;
 }
 
+static void stmmac_safety_feat_configuration(struct stmmac_priv *priv, bool en)
+{
+	unsigned int csr_clk_mhz = 0;
+
+	if (priv->dma_cap.asp) {
+		if (en) {
+			netdev_dbg(priv->dev, "Enabling Safety Features\n");
+			if (priv->plat->stmmac_clk)
+				csr_clk_mhz = clk_get_rate(priv->plat->stmmac_clk) /
+						  1000000;
+			stmmac_safety_feat_config(priv, priv->ioaddr, priv->dma_cap.asp,
+						  priv->plat->safety_feat_cfg,
+						  csr_clk_mhz);
+		} else {
+			struct stmmac_safety_feature_cfg disable_cfg = {};
+
+			netdev_dbg(priv->dev, "Disabling Safety Features\n");
+			stmmac_safety_feat_config(priv, priv->ioaddr,
+						  priv->dma_cap.asp, &disable_cfg, csr_clk_mhz);
+		}
+	} else {
+		netdev_dbg(priv->dev, "No Safety Features support found\n");
+	}
+}
+
 static void stmmac_mac_link_down(struct phylink_config *config,
 				 unsigned int mode, phy_interface_t interface)
 {
 	struct stmmac_priv *priv = netdev_priv(to_net_dev(config->dev));
 
 	stmmac_mac_set(priv, priv->ioaddr, false);
+
+	stmmac_safety_feat_configuration(priv, false);
+
 	if (priv->dma_cap.eee)
 		stmmac_set_eee_pls(priv, priv->hw, false);
 
@@ -1190,6 +1218,8 @@ static void stmmac_mac_link_up(struct phylink_config *config,
 				   phy_modes(interface), speed, ERR_PTR(ret));
 	}
 
+	stmmac_safety_feat_configuration(priv, true);
+
 	stmmac_mac_set(priv, priv->ioaddr, true);
 	if (priv->dma_cap.eee)
 		stmmac_set_eee_pls(priv, priv->hw, true);
@@ -3712,23 +3742,6 @@ static void stmmac_mtl_configuration(struct stmmac_priv *priv)
 		stmmac_mac_config_rss(priv);
 }
 
-static void stmmac_safety_feat_configuration(struct stmmac_priv *priv)
-{
-	unsigned int csr_clk_mhz = 0;
-
-	if (priv->dma_cap.asp) {
-		netdev_info(priv->dev, "Enabling Safety Features\n");
-		if (priv->plat->stmmac_clk)
-			csr_clk_mhz = clk_get_rate(priv->plat->stmmac_clk) /
-				      1000000;
-		stmmac_safety_feat_config(priv, priv->ioaddr, priv->dma_cap.asp,
-					  priv->plat->safety_feat_cfg,
-					  csr_clk_mhz);
-	} else {
-		netdev_info(priv->dev, "No Safety Features support found\n");
-	}
-}
-
 /* STM32MP25xx (dwmac v5.3) states "Do not enable time-based scheduling for
  * channels on which the TSO feature is enabled." If we have a skb for a
  * channel which has TBS enabled, fall back to software GSO.
@@ -3798,8 +3811,10 @@ static int stmmac_hw_setup(struct net_device *dev)
 			goto clk_unblock;
 	}
 
-	/* Initialize Safety Features */
-	stmmac_safety_feat_configuration(priv);
+	/* Disable and drain FuSa HW before IRQ registration to prevent
+	 * a default-enabled safety IRQ storm during request_irq().
+	 */
+	stmmac_safety_feat_configuration(priv, false);
 
 	ret = stmmac_rx_ipc(priv, priv->hw);
 	if (priv->hw->rx_csum && !ret) {
@@ -4289,14 +4304,14 @@ static int __stmmac_open(struct net_device *dev,
 
 	stmmac_init_coalesce(priv);
 
-	phylink_start(priv->phylink);
-
-	stmmac_vlan_restore(priv);
-
 	ret = stmmac_request_irq(dev);
 	if (ret)
 		goto irq_error;
 
+	phylink_start(priv->phylink);
+
+	stmmac_vlan_restore(priv);
+
 	stmmac_enable_all_queues(priv);
 	netif_tx_start_all_queues(priv->dev);
 	stmmac_enable_all_dma_irq(priv);
@@ -4304,8 +4319,6 @@ static int __stmmac_open(struct net_device *dev,
 	return 0;
 
 irq_error:
-	phylink_stop(priv->phylink);
-
 	stmmac_stop_all_dma(priv);
 
 	for (chan = 0; chan < priv->plat->tx_queues_to_use; chan++)
diff --git a/include/linux/stmmac.h b/include/linux/stmmac.h
index d01ab35bc712..780b419cad63 100644
--- a/include/linux/stmmac.h
+++ b/include/linux/stmmac.h
@@ -159,15 +159,17 @@ struct stmmac_txq_cfg {
 };
 
 struct stmmac_safety_feature_cfg {
-	u32 tsoee;
-	u32 mrxpee;
-	u32 mestee;
-	u32 mrxee;
-	u32 mtxee;
-	u32 epsi;
-	u32 edpp;
-	u32 prtyen;
-	u32 tmouten;
+	u32 mrxfee;   /* XGMAC3: enable MAC RXF memory ECC */
+	u32 hdmaee;   /* XGMAC3: enable HDMA memory ECC */
+	u32 tsoee;    /* enable TSO memory ECC */
+	u32 mrxpee;   /* enable MTL RX parser memory ECC */
+	u32 mestee;   /* enable MTL EST (GCL) memory ECC */
+	u32 mrxee;    /* enable MTL RX FIFO memory ECC */
+	u32 mtxee;    /* enable MTL TX FIFO memory ECC */
+	u32 epsi;     /* GMAC4: enable parity port for external interface */
+	u32 edpp;     /* enable data path parity protection */
+	u32 prtyen;   /* enable FSM parity checking */
+	u32 tmouten;  /* enable FSM timeout feature */
 };
 
 /* Addresses that may be customized by a platform */

-- 
2.34.1

