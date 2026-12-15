Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797324415;
	b=A5inefQe4WADIGE0vYnApZhnL6ZDzofwLTmp9UTacWK/MT38+qBxgodTFZi49LC4tMm2
	 b2WfpINT8GasB16mOtEyw4EEQNjouRPtIY4cn+9lN3Kv7iFfx+GMngJsBP1QUxSB9+XoZ
	 hIDh4UjpM0oiTAVCHrg9y7vgBRPK0GkM4MtDI+cC0bK5scAbrxvWHwYPSlq+ffzevD/cZ
	 eC2tP9cigR/DXjWzzD9MzfbqodNs4pncIUSZEqer/E2O6klwLQZezQqUE5fimNxv2K+MX
	 N4Qn2XX2f7FLBfNd/QsFtiPALNnIeJiEDzgoxQzBxRM1lMQq2B+9ptaj0XKlnc4VKOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797324415;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=DTOlYo1BuyQtIF+c12CNBonoExMoovz2fOT1Uvg69fc=;
	b=1FVtRDCMCca4yIC0Xky+iNz+tIwX4rNTq03Bl+hFTELIWFlrUMASBkuSFhzfU1BawkYc
	 tWR+n+GCjYMd73mdvgIvzjXnD8xj4aTeGnnDIlTsOTWtw89KTZZZb/oNyZTpxtdx2ENL8
	 O0Yy2f7hWmsbLPbyCiecnCrISmrEctFJWTrJiErhtH4zEwFq2/YCKL/30OKfWUcz/vA4m
	 UJDaMBwNZBzIZyReQQti48OpyharYhP1C9JtEulRJdX8YmXZzbyehB47SRg6GrJbWCjg9
	 DRyZAZAs00pMDtxt1kaPln9gkZgK7fWy20k/wltFFB4IRGy1ZSlTSxWzeoTyawMM6ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kiYPIt9U;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OTVQxY9c;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78F1A606A31D
	for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 08:46:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78F1A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kiYPIt9U;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OTVQxY9c
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF4tlj81465256
	for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 08:46:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=DTOlYo1BuyQtIF+c12CNBo
	noExMoovz2fOT1Uvg69fc=; b=kiYPIt9UiNg3zDCMrawDJqk3hH9RG+2f/2fFmz
	M6T+n8n/YWt/6CDM6Q0QkpTvKlw9xC84nWJeKyvzJzD5iGK4WL76PJxHx1UMto0B
	tVTcp3mYM3JUEVBojTXtMQyiGAIGUidnzggpnw/OT2fju0qb4xNn9Ksmgj9dRlGa
	8eJLSMJ/fXloH/B1NeXWzmJh4BAraiQTHwXPGJcNfF7S/DwdLvcI7bQhVJpZHC1r
	MHVhiLJUVez2yc0IdIVU+c4cUNVal/++yLkd42GkZq1F1oQQwzoSIWWHZ9zZjvRe
	P8rPI84qJwargcK3StpWYUKOSIesANDqzF5YJXmFXlH2o09g==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjxy40uct-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 08:46:53 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55dbf67a45dso5669911cf.2
        for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 00:46:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797324413; x=1797929213; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=DTOlYo1BuyQtIF+c12CNBonoExMoovz2fOT1Uvg69fc=;
        b=OTVQxY9cpksnibC6u+6NumJpX4Cfjud/XPqR+Buqm404T33qasM7jCuRKAK98jLZ/1
         cg+yuQcoSRDEIeGcYEJ6oy1X4jLaC7JrbfYirMpLWCzYLdeZlv/bjs4rX33RHv7yFrzG
         xLNG46xmxBdrZo8B730HwxAWohMkQZE5BYPlOZWO1SO4bOZZ4EB9xo7VMavX1a311+hZ
         tAVvDS28UWBetCeByd+zYkc91CP9tzPDYYwNJlwNeI/RqHdZIE4yhnheOqm0D0AW8ul+
         1iKESjeMn62lfNuXC+gQxodS45QW4R/RGI4rKg0cnk0R0iRuAjWIhiV1oLSoA8jeHzQX
         7+kg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797324413; x=1797929213;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=DTOlYo1BuyQtIF+c12CNBonoExMoovz2fOT1Uvg69fc=;
        b=UB+UoYwJhdwK+4J1CQPLhoJSX6IJF8tk/ngo6JW7/OEzw0GyvERhD9oWLWAhn+dx9V
         ABRJ5a/hm6+MMPDbw+PrhgTrp+fSdlTwPvLOuYS4i1j70REhZf03YJVTgiWcwP8wFcUG
         FpK3DeCQFZrXn+erSoJDh4/IMLojBRHKHTwEzohRr4EqOct2K7xFLYQewEAIKQfuFjkL
         /vdEj5uPRlh7cXWa/XPGpXP1ZHKhBR81aPvAPkh1tt666Yfrr814eqgnoZ3r78FUSoR2
         kr8GvkKKN91lul5f7sjqfm5dfMFmpihb/3BYbZ+/eLhl2H2nnYXlghvspSA1P8BVHk8w
         XDzA==
X-Forwarded-Encrypted: i=1; AL+hErHZvYe8Dz+l1nKvpEyaWJtb6X3yNgqyrUzMeaAF1EWBWyENbjzJPVj5xEj3HLy8BWQdBwY=@vger.kernel.org
X-Gm-Message-State: APuU4Z/9LE+dXpjXmTbwni5LMToWZSdxrAuo6H6xgg7hDx89BlYdlRFl
	Zsy/OESc/g2sTqGkzT2Uext6olEf+LMSIGMGI0E82TDYjXFtlDMlG656w2QrB2/T5dejgKCu7nd
	LGvolDCE+/ah9txuzIjjDbSeIHkFowVtUH3Hgbb2BDzYIuEUYD0sZqBI=
X-Gm-Gg: AZFdTZdUg16W/zKjnEgaZEE1OS1Wib4FkMFvm83yuQXyNj3sNx7eaiw3NadlAAn8Vex
	s7MXeQrvOKlF9ENRGVUYmz9WTgmCXwQ+8CjtQ2HL+F6huy9qHmuyYTF8TbIkg+JH1elGBFDWIFL
	MW0EgEdGtXA2+boknrx2+ldbrh+nG02qDT8IN5zrb5lArogNqK96HUuVDT+njh5t0p50E5DEvB4
	IZgAy5JYf4G31/NK0SFz4dZH67+8AwO7RxnFckpJV8WTd7Z3+wrpZGNlW8nk4+buz5NIBuf4twA
	4rWyQM9Sn36lzU4iM+asTRnXr0u7JkMojA9s6hSPkeF9wBDDQqQ15OTOjiSOgn/zyf0jpFQG6zj
	ai//YjC/YWu5ODjz0RMfplZ1OjoANqCRa5etGaA8ZKrFAYr1wgC07+JLj7faqw6VWiJuyfOsHKa
	4=
X-Received: by 2002:a05:622a:8c5:b0:560:2aa9:f7c5 with SMTP id d75a77b69052e-5602aa9faf0mr63810661cf.36.1797324412172;
        Tue, 15 Dec 2026 00:46:52 -0800 (PST)
X-Received: by 2002:a05:622a:8c5:b0:560:2aa9:f7c5 with SMTP id d75a77b69052e-5602aa9faf0mr63810351cf.36.1797324411513;
        Tue, 15 Dec 2026 00:46:51 -0800 (PST)
Received: from localhost ([130.25.106.143])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95edc69f4sm2176137f8f.34.2026.12.15.00.46.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:46:50 -0800 (PST)
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 09:46:23 +0100
Subject: [PATCH net v3] net: stmmac: bound XDP TX buffers to the descriptor
 length limits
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
Message-Id: <20261215-stmmac_xdp_tx_unmap_fix-v3-1-31bc456967ff@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/4XNSwrDIBRA0a3IG8fgMz+aUfdRihg1rVBjqkZSQ
 vZeyKiDlo4vnLtBNMGaCD3ZIJhso/UT9KQqCKi7nG6GWg09Ac54i5x1NCbnpBKrnkVaxTI5OYv
 RrlR1gxzb6sQGbKAgMAcz2vWQLzCZBNeCwN3G5MPruGU80l84I0XKWux4rXXd8vrsYyyfi3wo7
 1ypvDvozD84ZL85TpFqNlZKN7oxg/nC7fv+BmIS5+AZAQAA
X-Change-ID: 20261207-stmmac_xdp_tx_unmap_fix-c7baf6390b15
To: Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Alexei Starovoitov <ast@kernel.org>,
        Daniel Borkmann <daniel@iogearbox.net>,
        Jesper Dangaard Brouer <hawk@kernel.org>,
        John Fastabend <john.fastabend@gmail.com>,
        Stanislav Fomichev <sdf@fomichev.me>,
        Ong Boon Leong <boon.leong.ong@intel.com>,
        Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Cc: netdev@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        bpf@vger.kernel.org
X-Mailer: b4 0.14.3
X-Authority-Analysis: v=2.4 cv=c4Y+0h9l c=1 sm=1 tr=0 ts=6b20fe7d cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=S00WxFU/ru2S6GfaO9xsmw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=B-hbbbUf9gRVdXzWTMgA:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-ORIG-GUID: aNZ9zUOcaPEOLmLfhZMJBkx_SudhxIj0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzNCBTYWx0ZWRfX+kiCEq5vHY7n
 vS0DojT+l5v6IBgPyxMFn+XAjtgtEPgwog7DzXHe3LWr8IWthbR0yOTnAHYQdonQIKB9roQWIJM
 4srAMPMzhwmodxO4s6YDMyWOKvDzbGha8YazejuM2nplgWbTm+1AWLJuJVm8Y6sGDWPcdtSFunP
 ottYTHZZEV9J+Y5alW4jrs68C3/JghiVAFyDFCcJIZR3Sec5SHfg3vLWRwzUkOwwbMgX8F4zex5
 pz4Fju/NPyQsZ8lCi5lOxjdIXakaOy2UytGr48PZyvtACtI7/XRjlc/8ZE7xs66K2T7UeNfKGdr
 wi0tdAWnSp3q7H4sRuhfedp0qN5epLKHCaOqzgpn3u/Fb9QYgVcdNjDomkkhEPWHI6aKDPJV1QV
 YNkWL+1yJg4gOI7P/wdE+USK8O8zubKeo9MyU7ZvKxn56WrN0fxc2dnDAJKAjU5Ycuw3EQBFTjO
 kuWrDueFOVJ8Qbnex6A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzNCBTYWx0ZWRfX2ruvPJAU5uMk
 IiVfmRcb9ZCevmA+rtJIyS/HTZCm2vsjOyEQjY7z1nM7KtLHlvlCYrz4XpRC052SI5XgB7HoiSd
 Fs+3+M/mEU2DukEL9DrzJ8HrBXhqrmo=
X-Proofpoint-GUID: aNZ9zUOcaPEOLmLfhZMJBkx_SudhxIj0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 spamscore=0 bulkscore=0 phishscore=0 priorityscore=1501
 adultscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150034

The XDP TX path programs each buffer into a single TX descriptor and
stores its length in the buffer1 length field. The width of that field,
and whether a second buffer is usable, depends on the descriptor type and
DMA mode:

 - GMAC4/XGMAC use a 14-bit B1L; the driver caps it at BUF_SIZE_16KiB.
 - Legacy enhanced descriptors use 13 bits in chain mode, capped at
   BUF_SIZE_8KiB. In ring mode a buffer larger than BUF_SIZE_4KiB is split
   into buffer1/buffer2, but the XDP path never programs des3 (the buffer2
   DMA address), so the DMA would read buffer2 from a stale or zero
   address.
 - Legacy normal descriptors only have 11 bits (TDES1_BUFFER1_SIZE_MASK),
   and ring mode has the same buffer2 problem.

stmmac_xdp_xmit_xdpf() does not enforce these limits, so lengths that are
too large are silently truncated (chain mode, GMAC4/XGMAC) or
misprogrammed (ring mode). An XDP_TX program can grow a frame with
bpf_xdp_adjust_tail() up to the RX page size, which exceeds the
normal-descriptor limit with 4K pages and every limit with 64K pages.
A devmap egress program can grow the head of a redirected frame the same
way, up to the source device's frame size, after the MTU check in
xdp_ok_fwd_dev() has already run.

Check the head and every fragment against the maximum buffer length for
the current descriptor setup. If one does not fit, drop the frame and
roll back the descriptors already programmed. For normal descriptors, cap
the length at min(BUF_SIZE_2KiB, TDES1_BUFFER1_SIZE_MASK), so the limit
stays within the field and the ring-mode buffer1 split threshold whether
or not BUF_SIZE_2KiB is aligned to the bus width. On GMAC4/XGMAC, also
reject frames whose total length does not fit in the 15-bit TDES3
packet-size field, as a defensive check.

This patch only fixes the XDP_TX and ndo_xdp_xmit paths handled by
stmmac_xdp_xmit_xdpf() (page_pool backed XDP_TX and redirected
xdp_frames). The AF_XDP zero-copy TX path, stmmac_xdp_xmit_zc(), is not
covered and will be addressed separately.

Fixes: be8b38a722e6 ("net: stmmac: Add support for XDP_TX action")
Fixes: 8b278a5b69a2 ("net: stmmac: Add support for XDP_REDIRECT action")
Fixes: 74c553648fb8 ("net: stmmac: add XDP multi-buff support for TX side")
Signed-off-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
---
Changes in v3:
- Drop XSK fix for the moment.
- Link to v2: https://lore.kernel.org/r/20261210-stmmac_xdp_tx_unmap_fix-v2-1-d0f3cd5d5ebe@oss.qualcomm.com

Changes in v2:
- Add missing TX max buffer length check in AF_XDP path.
- Link to v1: https://lore.kernel.org/r/20261207-stmmac_xdp_tx_unmap_fix-v1-1-061724dd4624@oss.qualcomm.com
---
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c | 36 +++++++++++++++++++++--
 1 file changed, 33 insertions(+), 3 deletions(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
index 39a65e9753ab..150be5492e39 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
@@ -82,6 +82,9 @@ MODULE_PARM_DESC(phyaddr, "Physical device address");
 
 #define STMMAC_TX_THRESH(x)	((x)->dma_conf.dma_tx_size / 4)
 
+/* Maximum frame length encoded in the TDES3 packet size field (GMAC4/XGMAC) */
+#define STMMAC_TX_MAX_FRAME_LEN	GENMASK(14, 0)
+
 /* Limit to make sure XDP TX and slow path can coexist */
 #define STMMAC_XSK_TX_BUDGET_MAX	256
 #define STMMAC_TX_XSK_AVAIL		16
@@ -5294,19 +5297,31 @@ static unsigned int stmmac_rx_buf2_len(struct stmmac_priv *priv,
 	return plen > len ? plen - len : 0;
 }
 
+static int stmmac_xdp_max_buf_len(struct stmmac_priv *priv)
+{
+	if (dwmac_is_xmac(priv->plat->core_type))
+		return BUF_SIZE_16KiB;
+
+	if (!priv->plat->enh_desc)
+		return min_t(int, BUF_SIZE_2KiB, TDES1_BUFFER1_SIZE_MASK);
+
+	return priv->descriptor_mode == STMMAC_RING_MODE ? BUF_SIZE_4KiB
+							 : BUF_SIZE_8KiB;
+}
+
 static int stmmac_xdp_xmit_xdpf(struct stmmac_priv *priv, int queue,
 				struct xdp_frame *xdpf, bool dma_map)
 {
 	struct skb_shared_info *sinfo = xdp_get_shared_info_from_frame(xdpf);
 	struct stmmac_tx_queue *tx_q = &priv->dma_conf.tx_queue[queue];
 	bool csum = !priv->plat->tx_queues_cfg[queue].coe_unsupported;
+	int i = 0, max_buf_len = stmmac_xdp_max_buf_len(priv);
 	unsigned int txq_thr = STMMAC_TX_THRESH(priv);
 	unsigned int first_entry = tx_q->cur_tx;
 	unsigned int entry = tx_q->cur_tx;
 	unsigned int num_frames = 1;
 	struct dma_desc *desc;
 	u32 tx_coal;
-	int i = 0;
 
 	if (unlikely(xdp_frame_has_frags(xdpf)))
 		num_frames += sinfo->nr_frags;
@@ -5321,6 +5336,18 @@ static int stmmac_xdp_xmit_xdpf(struct stmmac_priv *priv, int queue,
 		return STMMAC_XDP_CONSUMED;
 	}
 
+	/* On GMAC4/XGMAC the total frame length is stored in the 15-bit
+	 * TDES3 packet-size field (TDES3_PACKET_SIZE_MASK/XGMAC_TDES3_FL).
+	 * This cannot overflow today: XDP_TX frames are linear and the frags
+	 * of redirected frames are bounded by the MTU in xdp_ok_fwd_dev(),
+	 * so with the head capped by the per-buffer check below the total
+	 * always fits. Keep it as a defensive check in case larger
+	 * multi-buffer frames become possible.
+	 */
+	if (dwmac_is_xmac(priv->plat->core_type) &&
+	    xdp_get_frame_len(xdpf) > STMMAC_TX_MAX_FRAME_LEN)
+		return STMMAC_XDP_CONSUMED;
+
 	/* Disable TX checksum offload for jumbo frames on cores where
 	 * checksum insertion is broken for oversized frames, matching the
 	 * stmmac_fix_features() workaround used by the skb path.
@@ -5336,6 +5363,9 @@ static int stmmac_xdp_xmit_xdpf(struct stmmac_priv *priv, int queue,
 		enum stmmac_txbuf_type buf_type;
 		dma_addr_t dma_addr;
 
+		if (len > max_buf_len)
+			goto error_drop;
+
 		desc = stmmac_get_tx_desc(priv, tx_q, entry);
 		if (dma_map) {
 			if (frag)
@@ -5347,7 +5377,7 @@ static int stmmac_xdp_xmit_xdpf(struct stmmac_priv *priv, int queue,
 							  xdpf->data, len,
 							  DMA_TO_DEVICE);
 			if (dma_mapping_error(priv->device, dma_addr))
-				goto error_dma_unmap;
+				goto error_drop;
 
 			buf_type = STMMAC_TXBUF_T_XDP_NDO;
 		} else {
@@ -5407,7 +5437,7 @@ static int stmmac_xdp_xmit_xdpf(struct stmmac_priv *priv, int queue,
 
 	return STMMAC_XDP_TX;
 
-error_dma_unmap:
+error_drop:
 	while (first_entry != entry) {
 		desc = stmmac_get_tx_desc(priv, tx_q, first_entry);
 		stmmac_release_tx_desc(priv, desc, priv->descriptor_mode);

---
base-commit: 4f5fcf28ef40d1da0e6d7fd8334500a1d96b9165
change-id: 20261207-stmmac_xdp_tx_unmap_fix-c7baf6390b15

Best regards,
-- 
Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>

