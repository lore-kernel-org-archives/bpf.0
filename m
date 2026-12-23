Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798030790;
	b=OahGH2FrsZdC96hN3+4BSVjCE7E2fVih6m5obGLTfre6GEaiBxDuxlsAO1EjWyE6EotG
	 BMRC720oHl99RdvePDRncYJyE6UIytV4PsRovTZuZislWfZ51XYuxU+mGZoLpr2Yj+Pc0
	 oAAcJCpBJ+rMB4Mo3WYfIHEKIESc+91L3P6cccLnzxTAIYOV0ZV0WPrQMRV/2EBMFEFdG
	 o5C9Htf9bI4Cf+KRzH7g9WDwMQp21C2hD2telKvRsi1LMTetvS8fbCypXgLba/wDJ9Au8
	 r2+y2+ZSduuLmmm7iLay38zWODrSk5pwA/r+GLomOtq9r+oG0YXFWcjTzZkEy0xb3rA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798030790;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=aJ5tEozKqZ4pAIISEO1EIvxzkaoM7QY63k1HPq3Ilec=;
	b=wSWbQfBfrBl9TZvTpHDnKw7lgOdSJCbyx6WeOAoQtMIHtnFdp1XCNRdTlbkYAbPYxhzU
	 6UJUST4MPQnr/KZRL8TyUX1moLdncqS3WOByT3JdIxXW7Xd3PrrvwiOvPJQ4JXQMy48oT
	 AvqyFIrM6sxo/VZ39Vl/lvicPgWrROBkR177HwdBGpnhRjNTr4py4sutyoyie4wrloRQ4
	 p8nsfYiQ6/n4GpKgLAegSSDmX+9LSDTSGAC+oZB8tu8K6j6SBINK3hAJvkUiugp+IISyM
	 eapZODKYeOs3eCMA6J2tD5CWz8hLFSbecpxTM0oKR1ycn6v7ZKgcY5E1CrW3/lh24vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=d2iXSLwL;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bNR9IjtA;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4703606A33C
	for <bpf@vger.kernel.org>; Wed, 23 Dec 2026 12:59:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4703606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=d2iXSLwL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bNR9IjtA
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BNCb7IX2273724
	for <bpf@vger.kernel.org>; Wed, 23 Dec 2026 12:59:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=aJ5tEozKqZ4pAIISEO1EIv
	xzkaoM7QY63k1HPq3Ilec=; b=d2iXSLwLKwhf+jp9kZR3Q4FsRS1LUaoD77hzqq
	/rZqNXdDRZgMqVbrShe5hnf47WFnWb2U1oSdB6PrCDy2ptnIT09IObCoNm7iDDMb
	XalV74n0S/Rpeaq9AHUYXNxPDfy9223WOYnRq83c1QREKqJdKbRziaRRrliSOYHj
	Ej01D7dEKe/HgM2A5hPfI8qWvtWStWoETNtAhn5CIIO1NVypHytXmujchePiX5Cu
	cf9XED9rm+EftkurJva/PTGH9kwvjfkEZLr8HVx4oyOYAzGPVoYQZZHU12WfV5Zz
	E5f3sAxOrIW6nHa5cqlQcD3q+mNAu7vClhnnbuNPbk8TWl5A==
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com [209.85.219.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrbax8s7k-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <bpf@vger.kernel.org>; Wed, 23 Dec 2026 12:59:48 +0000 (GMT)
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-9248492aa75so29102766d6.2
        for <bpf@vger.kernel.org>; Wed, 23 Dec 2026 04:59:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798030788; x=1798635588; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=aJ5tEozKqZ4pAIISEO1EIvxzkaoM7QY63k1HPq3Ilec=;
        b=bNR9IjtAPKlYdv05Rh0jxecUgpaXiGs822zlty+JPpSrQxtdj7WoTF/NPaFhvaepUv
         +ph9K2YCUXabMq3KtU8aMJ0lqexINHKY3nLz6on0VDI2PV8jqpEnqN6RN8NEy0AXTISs
         GiibosANHNP7DuhHFqyKzQhjqTgHZc6D5pN5O5Ghm5RVO9T6OEVIitLOZI7mgf9SWuEc
         7Pq+NewIa5+8CHFSzHIZw2V/fXgDkr8IIikI6DtO/d+qvhDrFvdKJysdUXvFxkYUeIQb
         FvmaYIamTlfVGUbJIujVS/pWSR2iYABOyT41J31Z4BxBiHEn+L8+atlrViLntBpQ5UGF
         uBzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798030788; x=1798635588;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=aJ5tEozKqZ4pAIISEO1EIvxzkaoM7QY63k1HPq3Ilec=;
        b=a5Zgr1eZHWe6sqWIt7JXGGD9S6hRgBcZsttJt3a993lbX5wMs4K56Jdd0fGY/lwb1s
         cl5Rg7IxCu8R+jNo0Yn6qoywnkvySeUJ/qelY5UXlsbN/1Ktx3dEE1jetkQsscrvV9Hw
         IPcBWxqvp1T8Xia8WB+8OYIz5JbtZv8qPP92Kh8VpceX9ofTA0TNak7WS8dGDf7t89To
         BIWrMAVzIhhuKNVtvGDtP+9xHjSq1k7SubTP+5DxR/giJyJ4XSfZ8UbXZoSAi7BwNUEs
         lDm1+m2UH/mBZpnvWe0uXAgsmVAaVcKOW+BscwG0RAjoFjl1exTETpJEAZwtyPbFL0I2
         s1nA==
X-Forwarded-Encrypted: i=1; AL+hErEyfvMsA4npnIWFn9ttIHWNigT3LNckCveQUcgc3QyLQqf4MHMUv2Ado8PLnSUrFtZutHU=@vger.kernel.org
X-Gm-Message-State: AB4q+uH4QZwDVShxpxYgPA41usz1hj+HEg0oUCSoXTFV07wIghJMSJxF
	ZxKUU7vwtobz1z7dGkVTyXWZn2zYPnLWC4+s6FiYb8iEJnznUfgooiIFTU88b1i0QCo4FnD3CkK
	yKA/w+XgFL3cFnOdHwmABbipg4XyBuWqyMs6muah1zlb+b8GEzIhGGXP3KpbJ7Ec=
X-Gm-Gg: AZFdTZeDssXjZIYxtsEimtlGRWDtGIph70/d4CqSJG+nKKRzJH6qqqs+BkTDH6+NLCV
	Kqey4kcgHZUckCfstC7GOzNT7/qhduwKlgvIgUgtTfDJYhsNjhC2R8LhWscqSAsYxa0D/RRek9W
	1E/uscg2zOVwDlQbLP8AWdV76Ujuuzpl645bj5jHEFJi6597dFc4iKTrbpBhOBoJqZOZbXsj5Qf
	z1agRcS1az/KHyoR+KBfqy9c90DUbM8rV1ame9AEFASKh5ie7uX0WPq1JmCF3Jgd+SmrVKgu5Uj
	QtepJG2UTVbUwOXBiG8ehEDS0SnQwlqL59p3M7Yrp0x0SUH9h5buL3cmAcOU0cju3S1E8Uc9hol
	XdmcIyyBJ39BytkiwzktDmie4ElF2SRDR1L2JvetXFElCgy1B43vjub4ubbEWYp6tgIIO7vyYFu
	w=
X-Received: by 2002:a05:620a:410e:b0:953:35d7:8ab8 with SMTP id af79cd13be357-9562cf91738mr983756785a.67.1798030787380;
        Wed, 23 Dec 2026 04:59:47 -0800 (PST)
X-Received: by 2002:a05:620a:410e:b0:953:35d7:8ab8 with SMTP id af79cd13be357-9562cf91738mr983751485a.67.1798030786697;
        Wed, 23 Dec 2026 04:59:46 -0800 (PST)
Received: from localhost ([130.25.106.143])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb104a20esm300581615e9.11.2026.12.23.04.59.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:59:45 -0800 (PST)
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 13:59:27 +0100
Subject: [PATCH net v4] net: stmmac: bound XDP TX buffers to the descriptor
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
Message-Id: <20261223-stmmac_xdp_tx_unmap_fix-v4-1-b0358259cbd8@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/4XNy2rDMBBA0V8Rs/YEjV4mXvU/SjGyHo2gslzLM
 Q7B/x7wKouari+c+4Qa5hQqdOwJc1hTTWWEjqmGgbvZ8Ttg8tAxEFwYErzFuuRsXb/5qV+2/j5
 mO/UxbejawUYjr3wgDQ2DaQ4xbYf8CWNY4KthcEt1KfPjuK10pH/hlZCQG2qF8l4ZoT5KrZffu
 /1xJeeLK/mgV/HGET/nBBJ6HqXz2uswhBNOvnP6nJNIKGlwSpuraWP8g9v3/QXlq/wUaAEAAA=
 =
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
Cc: Chen-Yu Tsai <wens@kernel.org>, netdev@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, bpf@vger.kernel.org
X-Mailer: b4 0.14.3
X-Proofpoint-GUID: TV7sLs1UKvT6UOeLlOPm8GBGINI1YyK-
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDA0OSBTYWx0ZWRfX6o3Mw/yRteGF
 xGYYV/36xrGbz8XWB71NQX1IpFa1SHToihOuwBqPw6rOjQ6eslyYyy38ECRCo80s0XRmD+IFPFI
 cJ6oL+yhAUVYHEVvV/uOOT0RnICzfog=
X-Authority-Analysis: v=2.4 cv=Q+NHcI2a c=1 sm=1 tr=0 ts=6b2bc5c4 cx=c_pps
 a=oc9J++0uMp73DTRD5QyR2A==:117 a=S00WxFU/ru2S6GfaO9xsmw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=B-hbbbUf9gRVdXzWTMgA:9 a=QEXdDO2ut3YA:10
 a=iYH6xdkBrDN1Jqds4HTS:22
X-Proofpoint-ORIG-GUID: TV7sLs1UKvT6UOeLlOPm8GBGINI1YyK-
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDA0OSBTYWx0ZWRfXzJIo2ichZxc+
 X7qPaLtWMPENnFRTzTBccuD+zh2m1F0YkR45wTd6yfclY8tXdOs6Df963xteVG3ZuFzIUNebWO6
 e2Rt2mk2WKfQrRjjanOnZoVdp+zMEg2IYG/IgvjzRS4gS2lds3e8yaEOqreJZPEvX9+CMHZ6hUR
 m7lpusMsAaHUzygFvWk5Acuj47jJrIUsmR6Z1e1izvMKvoEPkNtyECCbo80IdKiNlKEiJJoMl/y
 KMiwdpsEm473fa1zLiykwkP3JtBuDAjD+BdQgTrOo9SpKqzOULIQbjMmn9ews+Ekk5vlPYnlCBF
 45Faq170gVldJoXXorCHn9SE8V2V0TJhKcgK9HjtNZhtVn/KkUsfVXaMWJD/KjcPcHwM1zCbYc+
 GF40AEMeziBI12ytoZ1TlybXQ5Y7IegSCTLd/XMIAqgYHMqguur0d8V2ddNNMEoJ0qwfkPfvedm
 67dUn44D4H0uczXOpoQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 lowpriorityscore=0 clxscore=1015 spamscore=0 adultscore=0
 priorityscore=1501 phishscore=0 bulkscore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230049

The XDP TX path programs each buffer into a single TX descriptor and
stores its length in the buffer1 length field. The width of that field,
and whether a second buffer is usable, depends on the descriptor type and
DMA mode:

 - GMAC4/XGMAC use a 14-bit B1L; the driver caps it at BUF_SIZE_16KiB.
 - Legacy enhanced descriptors use 13 bits (ETDES1_BUFFER1_SIZE_MASK) in
   chain mode. In ring mode a buffer larger than BUF_SIZE_4KiB is split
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
roll back the descriptors already programmed. For normal descriptors,
cap the length at FIELD_MAX(TDES1_BUFFER1_SIZE_MASK), which also matches
the ring-mode buffer1 split threshold, so buffer2 is never used. For
enhanced descriptors, cap it at FIELD_MAX(ETDES1_BUFFER1_SIZE_MASK) in
chain mode and at BUF_SIZE_4KiB in ring mode, so the buffer1/buffer2
split never happens. On GMAC4/XGMAC, also reject frames whose total
length does not fit in the 15-bit TDES3 packet-size field, since the
per-buffer check does not bound the total length of multi-buffer frames.

This patch only fixes the XDP_TX and ndo_xdp_xmit paths handled by
stmmac_xdp_xmit_xdpf() (page_pool backed XDP_TX and redirected
xdp_frames). The AF_XDP zero-copy TX path, stmmac_xdp_xmit_zc(), is not
covered and will be addressed separately.

Fixes: be8b38a722e6 ("net: stmmac: Add support for XDP_TX action")
Fixes: 8b278a5b69a2 ("net: stmmac: Add support for XDP_REDIRECT action")
Fixes: 74c553648fb8 ("net: stmmac: add XDP multi-buff support for TX side")
Signed-off-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
---
Changes in v4:
- Rebase on top of net main branch fixing conflicts
- Use FIELD_MAX() of the descriptor masks for the normal descriptor,
  enhanced descriptor chain mode and TDES3 packet size limits.
- Update the TDES3 total length comment, XDP_TX frames can now be
  multi-buffer.
- Link to v3: https://lore.kernel.org/r/20261215-stmmac_xdp_tx_unmap_fix-v3-1-31bc456967ff@oss.qualcomm.com

Changes in v3:
- Drop XSK fix for the moment.
- Link to v2: https://lore.kernel.org/r/20261210-stmmac_xdp_tx_unmap_fix-v2-1-d0f3cd5d5ebe@oss.qualcomm.com

Changes in v2:
- Add missing TX max buffer length check in AF_XDP path.
- Link to v1: https://lore.kernel.org/r/20261207-stmmac_xdp_tx_unmap_fix-v1-1-061724dd4624@oss.qualcomm.com
---
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c | 38 +++++++++++++++++++++--
 1 file changed, 35 insertions(+), 3 deletions(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
index c311f4e5d2d5..6c208f97f81c 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
@@ -54,6 +54,7 @@
 #include <linux/reset.h>
 #include <linux/of_mdio.h>
 #include "dwmac1000.h"
+#include "dwmac4_descs.h"
 #include "dwxgmac2.h"
 #include "hwif.h"
 
@@ -5338,18 +5339,36 @@ static unsigned int stmmac_rx_buf2_len(struct stmmac_priv *priv,
 	return plen > len ? plen - len : 0;
 }
 
+static int stmmac_xdp_max_buf_len(struct stmmac_priv *priv)
+{
+	if (dwmac_is_xmac(priv->plat->core_type))
+		return BUF_SIZE_16KiB;
+
+	if (!priv->plat->enh_desc)
+		return FIELD_MAX(TDES1_BUFFER1_SIZE_MASK);
+
+	/* In ring mode enh_set_tx_desc_len_on_ring() splits buffers larger
+	 * than BUF_SIZE_4KiB into buffer1/buffer2, but the XDP path never
+	 * programs the buffer2 address, so stay within buffer1.
+	 */
+	if (priv->descriptor_mode == STMMAC_RING_MODE)
+		return BUF_SIZE_4KiB;
+
+	return FIELD_MAX(ETDES1_BUFFER1_SIZE_MASK);
+}
+
 static int stmmac_xdp_xmit_xdpf(struct stmmac_priv *priv, int queue,
 				struct xdp_frame *xdpf, bool dma_map)
 {
 	struct skb_shared_info *sinfo = xdp_get_shared_info_from_frame(xdpf);
 	struct stmmac_tx_queue *tx_q = &priv->dma_conf.tx_queue[queue];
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
@@ -5364,6 +5383,16 @@ static int stmmac_xdp_xmit_xdpf(struct stmmac_priv *priv, int queue,
 		return STMMAC_XDP_CONSUMED;
 	}
 
+	/* On GMAC4/XGMAC the total frame length is stored in the 15-bit
+	 * TDES3 packet-size field (TDES3_PACKET_SIZE_MASK/XGMAC_TDES3_FL).
+	 * The per-buffer check below does not bound the total length of
+	 * multi-buffer frames, e.g. XDP_TX of a multi-buffer RX frame grown
+	 * with bpf_xdp_adjust_tail(), so drop frames that do not fit.
+	 */
+	if (dwmac_is_xmac(priv->plat->core_type) &&
+	    xdp_get_frame_len(xdpf) > FIELD_MAX(TDES3_PACKET_SIZE_MASK))
+		return STMMAC_XDP_CONSUMED;
+
 	while (true) {
 		skb_frag_t *frag = i ? &sinfo->frags[i - 1] : NULL;
 		int len = frag ? skb_frag_size(frag) : xdpf->len;
@@ -5371,6 +5400,9 @@ static int stmmac_xdp_xmit_xdpf(struct stmmac_priv *priv, int queue,
 		enum stmmac_txbuf_type buf_type;
 		dma_addr_t dma_addr;
 
+		if (len > max_buf_len)
+			goto error_drop;
+
 		desc = stmmac_get_tx_desc(priv, tx_q, entry);
 		if (dma_map) {
 			if (frag)
@@ -5382,7 +5414,7 @@ static int stmmac_xdp_xmit_xdpf(struct stmmac_priv *priv, int queue,
 							  xdpf->data, len,
 							  DMA_TO_DEVICE);
 			if (dma_mapping_error(priv->device, dma_addr))
-				goto error_dma_unmap;
+				goto error_drop;
 
 			buf_type = STMMAC_TXBUF_T_XDP_NDO;
 		} else {
@@ -5442,7 +5474,7 @@ static int stmmac_xdp_xmit_xdpf(struct stmmac_priv *priv, int queue,
 
 	return STMMAC_XDP_TX;
 
-error_dma_unmap:
+error_drop:
 	while (first_entry != entry) {
 		desc = stmmac_get_tx_desc(priv, tx_q, first_entry);
 		stmmac_release_tx_desc(priv, desc, priv->descriptor_mode);

---
base-commit: c7e9456f54e0ca943a63b627386add955565b9fb
change-id: 20261207-stmmac_xdp_tx_unmap_fix-c7baf6390b15

Best regards,
-- 
Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>

