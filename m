Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796984866;
	b=DukBCe3jOhGyq+cOROk2n5Z9zt6guZy2ZBL0Aaxsj+ITBaYB7NR9YNycsa+0BRq5l/pF
	 Z2j1LP9xCWZ8jkjc8l5iQrrYkbGdThS5LzcUW0l0pQgIN1W+bKDwcskIGbV4Mqgci0Ckq
	 1n+HM85RVpvFHfGniAYdaedzrpDTIGH92PEsMcGCgAAhUtYBSDbpv+eP23J29QA+yPbmB
	 7dNvURTDY/hrFHZKoqlfaeZlJ54Cby6h/Z38o64AUKWcAfke6UjwTXy99W8FY8kuuLNsR
	 XxONobLEpXochsDyTxRH86JlHBSTBKP2c7tTWrv+a+8nXUVsVaunhETxRFORKviEXTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796984866;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=U2cuXc0D00MGMejkpaLossJjnOGdH2HqyRg62LcD78M=;
	b=1wCFrlAeNgNpACWCoJ50E21D8ybQgCOv04/OyIfVLpZPc6RT1yWFKyzUj7vfBuqNR3rS
	 d6hrziwC20W8KyDoPUlc6rnWFb+w0X9aq1D6cILP+UQ7i1Fnel72PuCRki4BmDAjd0JI7
	 oCOf7QaLSskWGlnqKyzGV/yozsKNzjzJBhlbVmdr6kknbAwMFoOEmU8Bc5td2nk6WfP2T
	 tRQd7Lt2yrP3GXsjhzFYXZTOfag5bU7rTl76LGzR1U2v/3kXIU499g3+wSgR4w3024Ewh
	 w6+tSvjIjH2byFX0HFveEVWopYP8SzHT2XiIOgZgRBUQjZFFQP5hLAAyb+x1k54J5HA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=E16NtHhy;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XPAfuhXL;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B4DD606A31D
	for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 10:27:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B4DD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=E16NtHhy;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XPAfuhXL
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8p6bo130762
	for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 10:27:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	U2cuXc0D00MGMejkpaLossJjnOGdH2HqyRg62LcD78M=; b=E16NtHhyuHwTOsba
	g6RtCaqakJFKtjXjz1Na3rAqAHcRXD6VrlaCaysYNkhmazO6QBRKTMr/9x9RohJJ
	mKb0BF9KZ7GRCm6aTL9fdQdu06NKe+/yIe3vKIe1Rpk7J1cuAd6IAbak0RamMYBM
	aGmaqm2xY0fd+pd6j8VXqUUVoWFs9wSig4xOkPbaf3OD3jDgy2DsGgRauodsRwgd
	efRdzGCxM9UxvphgcW3gsjHug/Hjoa6jLKZHUw+Vp3nI/pwwzMkwZu6DXxN5rCFv
	jvK8yOF8bTof2zE9bRHreIx+Ok3fd428Mv4qMWfEfY8Wcbk2ORaoqvMpCNvckm4Q
	DVlKcQ==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbt8gvea-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 10:27:45 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55ba5fccc4aso17997761cf.2
        for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 02:27:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796984864; x=1797589664; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=U2cuXc0D00MGMejkpaLossJjnOGdH2HqyRg62LcD78M=;
        b=XPAfuhXL5k6cv8LR4gBp9/QBTQ20cRuIss4BXDsVwBSI9fPrQwVaB8sZ/ehFERcLOr
         svd8U3q3ytAkc9tTh/d06d6Vt849SNqnFdXgCaX3OpWz4sQo45FitBHB3D4kE0+jf5mX
         P67VF9+40WPeNHE2xVQPFocAM8JYi6tipA6bicr3OJE+uHDGmtWIdSGWK3ITAMXrHem1
         Hjx6HUv+40PKASOOCZhwmisU4O5OjuPRfq+LcGNAV9wa5HPhb2b9SETuu808uBfNdl/s
         zeNrSHwZVLu0ncfzFKJ5uM2f+c1nUmsi7sVubMmn35/daf0Km6JqD7TnKPgIRFYeTmFT
         V8LQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796984864; x=1797589664;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=U2cuXc0D00MGMejkpaLossJjnOGdH2HqyRg62LcD78M=;
        b=2ym3zsLLHqjNa/OkNEckZ3AuS3eN6LVGZ53A4pfZ4YlmYifRBsLZ1NpwKz/d1FNfSV
         r1bru6uhsuaqeCwtRVE3hwRoVy31y2Od5MmVAjkAHvZ9OfH0pYsS8es+Yrx0FIgkopmD
         szxFzZTcl9ktuHQzw7MoqTiEOqGmWICNaBLtNMe/98/mUfPm1SqD1awLUNlDHvOzL47h
         ZawjOXyEUoAxz3j2cm48PQJIOLmuwivYJY2J0YBdDofz+2gvAaLgLoP6+nhbPr4tV3tX
         CxhruDYnatVPf5dLMz0xcqc7bJWCwwjxZcLV47xI5N/hqFKC/Pbgswtac/GRY1D8FVoA
         YJoA==
X-Forwarded-Encrypted: i=1; AL+hErEsGRbXZ6r4f5Kt0WW/6iW2cbtIUKdOb3HRpUlOpJSH87o0pR9lUjSLxIBoRxvbgifqPQE=@vger.kernel.org
X-Gm-Message-State: APuU4Z9qaoGEcLSVuIrQXknjBAe7UcrSkrUJhum7YGBjgIZWK3nYY5t0
	AjQMY1TijVp4g87W64Kt2aJiI5BelCednwTJLaP6R/V3IewSp9m0h2U8NykxD3QFTLIUtzHNnaq
	XOih4hCP3Od+yY6LCSxLUh3uhnRJP/pyUXW9LGtZ2S0uRsmW0YbGZdmY=
X-Gm-Gg: AZFdTZdSSYetaxQdBnZq/TyDC6kALgf545oEXFGK60Z+hZkwMZc8nzVZlP3LzkNYLz4
	sH/hXGENl0Y4Ot/dZWuxvjb0+GrSLk0y0eXiRGKOTS9rhiFLp7ciBlxUdesaOb56HMAYFj3angY
	Np7aOf8t1b8NBkeo41vUTQ3R/9zfYep+/HEYQS47+5vPy43TGBqUDUvvXwpLFeIZq2728eLd/tW
	L5RW20LxorRl7hiCxBKZp/p5Yq8WIwYbvGK6ziPdsVPNuQjqyOTjtTjTIEOLA9dmvkm3B5+r1z6
	1hTIYwd/E64JAMy/8hJC2un7Qoo78dzzEkBs6ASSMCLl1GBzcob550G6NJkhnQgTez7ymY6oTLb
	063gAbp1y/Vg7L5KNLKYxOJXwsqvvJ759zCMhN1BB2ODXB8sQk2xNoHWFGxtoaE4=
X-Received: by 2002:a05:622a:1211:b0:55c:cfe6:80c0 with SMTP id d75a77b69052e-55e990a6407mr38101271cf.26.1796984864112;
        Fri, 11 Dec 2026 02:27:44 -0800 (PST)
X-Received: by 2002:a05:622a:1211:b0:55c:cfe6:80c0 with SMTP id d75a77b69052e-55e990a6407mr38100691cf.26.1796984863426;
        Fri, 11 Dec 2026 02:27:43 -0800 (PST)
Received: from localhost ([130.25.105.85])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a47d8e8sm37044955e9.7.2026.12.11.02.27.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 02:27:42 -0800 (PST)
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 11:27:26 +0100
Subject: [PATCH net-next v15 2/5] net: stmmac: remove software VLAN tag
 stripping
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
Message-Id: <20261211-stmmac-rx-mb-v15-2-ab1c157583c7@oss.qualcomm.com>
References: <20261211-stmmac-rx-mb-v15-0-ab1c157583c7@oss.qualcomm.com>
In-Reply-To: <20261211-stmmac-rx-mb-v15-0-ab1c157583c7@oss.qualcomm.com>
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
        Jose Abreu <Jose.Abreu@synopsys.com>,
        Ong Boon Leong <boon.leong.ong@intel.com>,
        Simon Horman <horms@kernel.org>, Andrii Nakryiko <andrii@kernel.org>,
        Eduard Zingerman <eddyz87@gmail.com>,
        Kumar Kartikeya Dwivedi <memxor@gmail.com>,
        Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>,
        Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>,
        Emil Tsalapatis <emil@etsalapatis.com>,
        Ihor Solodrai <ihor.solodrai@linux.dev>,
        Matthew Gerlach <matthew.gerlach@altera.com>,
        Boon Khai Ng <boon.khai.ng@altera.com>,
        Russell King <linux@armlinux.org.uk>,
        Willem de Bruijn <willemb@google.com>
Cc: netdev@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        bpf@vger.kernel.org, Peilin He <he.peilin@zte.com.cn>,
        Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0MSBTYWx0ZWRfXztUrvUn2v4+8
 mim2MXzU3+VcjSEsOBAkfjTfQWmJKzkSOwQBpWmB0XE66MwrWpFu6VqFH1FJ20nlSwdIodkFX5B
 6qaI8VMcvVj3BJwtIkesy2PGm56UPugTMx16bGhHgbnkw+2TL7/CIXtM3W2LuByW1jUXKa9hEgu
 20vQzhHZR8IwH3V1HCwhFXy3CgKXJ8eLNpNPrn3WK+NbFiDIOwnb44dlKDeik0FP7WkOQ/x3Roc
 3SZjmMpW5R5X/+huniBSJaDiKrTIs6mjnzLKe1wYqmxP5rm1KF7KXWVS3cuhQIfp7ldcSYNRlY5
 H4M7k9YGxvicpL0LLRFNFcEFzU9HcQ1gjAt3An3G7PtCztcis/7GTxDBhWcyIOsvnh6gIME32fD
 1X+obqA7qQ3OZLj2yf6ZHn1+G4ePSBtGunrnAAk3ZZriz+mOxLv7bnKvmcHMnKU/hbhFi/oxZRs
 LaGl1sLg4ZHwk2PiiNA==
X-Proofpoint-ORIG-GUID: 7_6JYwn9UqFs_UovK6HFhe_O3rHRvu0V
X-Proofpoint-GUID: 7_6JYwn9UqFs_UovK6HFhe_O3rHRvu0V
X-Authority-Analysis: v=2.4 cv=LfOpeTfi c=1 sm=1 tr=0 ts=6b1bd021 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=RcFDq6c+avmIvxkL9iwlxA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=P-IC7800AAAA:8 a=1RTuLK3dAAAA:8 a=EUspDBNiAAAA:8 a=AA4CLL-RMoXmXhCD7T8A:9
 a=QEXdDO2ut3YA:10 a=dawVfQjAaf238kedN5IG:22 a=d3PnA9EDa4IxuAV0gXij:22
 a=kRpfLKi8w9umh8uBmg1i:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0MSBTYWx0ZWRfX3x5JrzmTMa5g
 KCqS5eT+9o1r8l76M4SWtwVIinvGMw4J6VFlinGOV+NPLXIKYd7WyrqKv/vZZfqPhQQ4PIbdV4L
 gzWmYKxW9QpMn5brOlNAww2+4NZ2lrA=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 priorityscore=1501 malwarescore=0 bulkscore=0 spamscore=0 impostorscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612110041

The software VLAN stripping logic in stmmac_rx_vlan() was originally
introduced in 2014 by 'commit b93819854d6e ("stmmac: Add vlan rx for
better GRO performance.")' as a workaround to improve GRO performance,
since at that time GRO could not handle frames with VLAN tags. However,
this limitation was resolved in 2015 by 'commit 66e5133f19e9 ("vlan: Add
GRO support for non hardware accelerated vlan")', which added GRO support
for non-hardware-accelerated VLAN frames. Keeping a software fallback
path for VLAN stripping is no longer necessary and only adds complexity.

After removing it, VLAN tags remain in the packet, so
stmmac_has_ip_ethertype() has to keep recognising IPv4/IPv6 behind a
single in-payload VLAN tag. On RX the helper runs after eth_type_trans(),
which has already pulled the Ethernet header, so walk the tag chain with
skb_mac_offset() instead of __vlan_get_protocol(), which assumes the MAC
header still sits at skb->data. On TX the helper still runs before the
header is pulled.

Base the RX checksum decision on the core's RX VLAN offload capability
using stmmac_rx_8021q_offload() rather than on the runtime-mutable
hw_vlan_en, and make the tolerated L2 depth explicit:
- on RX, trust the checksum engine to have parsed a single in-payload
  C-tag only on cores that cannot strip VLAN tags in hardware
  (VLAN_ETH_HLEN). Cores with RX VLAN offload always keep the ETH_HLEN
  limit, so a tag still present is rejected; when rxvlan offload is
  disabled on such a core, tagged frames fall back to software checksum;
- in-payload S-tags are always rejected, as only an S-tag that the
  hardware stripped (and whose type is reported through
  get_rx_vlan_proto) is known to have been parsed by the checksum engine;
- on TX keep the old ETH_HLEN limit, so DSA-tagged frames that the
  checksum engine ignores (see commit c2945c435c99 ("net: stmmac:
  Prevent DSA tags from breaking COE")) remain excluded from hardware
  checksum and TSO.

This intentionally changes the advertised features:
- dwmac100/dwmac1000 no longer advertise NETIF_F_HW_VLAN_CTAG_RX;
  they have no hardware VLAN stripping.
- On xmac cores NETIF_F_HW_VLAN_CTAG_RX is advertised only when the
  VLAN ops provide .set_hw_vlan_mode and .rx_hw_vlan, so DWXLGMAC no
  longer falsely advertises RX VLAN offload.
- NETIF_F_HW_VLAN_STAG_RX is advertised only on cores that provide
  hardware RX VLAN offload and whose descriptor ops report the stripped
  tag protocol (get_rx_vlan_proto), i.e. DWXGMAC. DWXLGMAC loses it
  because it has no RX VLAN offload, while cores without
  get_rx_vlan_proto report stripped S-tags as C-tags.

The DWXLGMAC mis-advertisement was introduced by 'commit 534df0c1724b
("net: stmmac: dwxgmac2: Add support for HW-accelerated VLAN stripping"),
which widened the RX VLAN offload gate from GMAC4 to all xmac cores but
only added .rx_hw_vlan to dwxgmac210_vlan_ops. DWXLGMAC is also
DWMAC_CORE_XGMAC, and dwxlgmac2_vlan_ops has no .rx_hw_vlan, so it ended
up advertising RX VLAN offload while neither hardware nor software
stripped the tag. Tag the fix accordingly.

stmmac_phylink_setup() used to enable EEE RX clock stop only when no
VLAN feature was advertised. Since NETIF_F_HW_VLAN_CTAG_RX was set
unconditionally whenever CONFIG_VLAN_8021Q is enabled, that check
effectively meant !IS_ENABLED(CONFIG_VLAN_8021Q). With this patch
dwmac1000 and DWXLGMAC without vlhash/vlins may advertise no VLAN
feature at all, which would allow the PHY to stop RXC in LPI. The MAC
needs RXC for some register accesses, e.g. the address and filter
registers written by stmmac_set_rx_mode(), which runs with bottom halves
disabled and cannot use phylink_rx_clk_stop_block(). Test
CONFIG_VLAN_8021Q directly instead, so the EEE RX clock-stop policy is
unchanged by this patch.

Fixes: 534df0c1724b ("net: stmmac: dwxgmac2: Add support for HW-accelerated VLAN stripping")
Suggested-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
Co-developed-by: Peilin He <he.peilin@zte.com.cn>
Signed-off-by: Peilin He <he.peilin@zte.com.cn>
Reviewed-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
Signed-off-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
---
 drivers/net/ethernet/stmicro/stmmac/stmmac.h      | 12 +++
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c | 94 +++++++++--------------
 2 files changed, 47 insertions(+), 59 deletions(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac.h b/drivers/net/ethernet/stmicro/stmmac/stmmac.h
index fcc395321816..fa9ef4212982 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac.h
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac.h
@@ -478,4 +478,16 @@ static inline int stmmac_selftest_get_count(struct stmmac_priv *priv)
 }
 #endif /* CONFIG_STMMAC_SELFTESTS */
 
+static inline bool stmmac_rx_8021q_offload(struct stmmac_priv *priv)
+{
+	return priv->hw->vlan && priv->hw->vlan->set_hw_vlan_mode &&
+	       priv->hw->vlan->rx_hw_vlan;
+}
+
+static inline bool stmmac_rx_8021ad_offload(struct stmmac_priv *priv)
+{
+	return stmmac_rx_8021q_offload(priv) &&
+	       priv->hw->desc->get_rx_vlan_proto;
+}
+
 #endif /* __STMMAC_H__ */
diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
index 15a3fa41879c..69eb78a7fcc7 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
@@ -1419,10 +1419,12 @@ static int stmmac_phylink_setup(struct stmmac_priv *priv)
 	config->mac_requires_rxc = true;
 
 	/* Disable EEE RX clock stop to ensure VLAN register access works
-	 * correctly.
+	 * correctly. Some register accesses, e.g. from ndo_set_rx_mode(),
+	 * need RXC and cannot block clock stop, so keep the RX clock running
+	 * whenever VLAN support is enabled.
 	 */
 	if (!(priv->plat->flags & STMMAC_FLAG_RX_CLK_RUNS_IN_LPI) &&
-	    !(priv->dev->features & NETIF_F_VLAN_FEATURES))
+	    !IS_ENABLED(CONFIG_VLAN_8021Q))
 		config->eee_rx_clk_stop_enable = true;
 
 	/* Set the default transmit clock stop bit based on the platform glue */
@@ -4888,7 +4890,9 @@ static netdev_tx_t stmmac_tso_xmit(struct sk_buff *skb, struct net_device *dev)
 
 /**
  * stmmac_has_ip_ethertype() - Check if packet has IP ethertype
+ * @priv: driver private structure
  * @skb: socket buffer to check
+ * @xmit: transmit path
  *
  * Check if a packet has an ethertype that will trigger the IP header checks
  * and IP/TCP checksum engine of the stmmac core.
@@ -4896,16 +4900,26 @@ static netdev_tx_t stmmac_tso_xmit(struct sk_buff *skb, struct net_device *dev)
  * Return: true if the ethertype can trigger the checksum engine, false
  * otherwise
  */
-static bool stmmac_has_ip_ethertype(struct sk_buff *skb)
+static bool stmmac_has_ip_ethertype(struct stmmac_priv *priv,
+				    struct sk_buff *skb, bool xmit)
 {
-	int depth = 0;
-	__be16 proto;
+	__be16 proto, h_proto = eth_header_parse_protocol(skb);
+	int max_l2_hlen, depth = 0;
+
+	/* An S-tag still in the payload may not have been parsed by the
+	 * checksum engine; only trust it when the hardware stripped it, in
+	 * which case h_proto is no longer ETH_P_8021AD.
+	 */
+	if (h_proto == htons(ETH_P_8021AD))
+		return false;
 
-	proto = __vlan_get_protocol(skb, eth_header_parse_protocol(skb),
-				    &depth);
+	proto = vlan_get_protocol_offset_inline(skb, h_proto,
+						skb_mac_offset(skb), &depth);
 
-	return (depth <= ETH_HLEN) &&
-		(proto == htons(ETH_P_IP) || proto == htons(ETH_P_IPV6));
+	max_l2_hlen = xmit || stmmac_rx_8021q_offload(priv) ? ETH_HLEN
+							    : VLAN_ETH_HLEN;
+	return depth <= max_l2_hlen &&
+	       (proto == htons(ETH_P_IP) || proto == htons(ETH_P_IPV6));
 }
 
 /**
@@ -5162,7 +5176,7 @@ static netdev_features_t stmmac_features_check(struct sk_buff *skb,
 	 * harmonize_features() in net/core/dev.c
 	 */
 	if (priv->plat->tx_queues_cfg[queue].coe_unsupported ||
-	    !stmmac_has_ip_ethertype(skb))
+	    !stmmac_has_ip_ethertype(priv, skb, true))
 		features &= ~(NETIF_F_IP_CSUM | NETIF_F_IPV6_CSUM);
 
 	if (skb_is_gso(skb)) {
@@ -5184,37 +5198,6 @@ static netdev_features_t stmmac_features_check(struct sk_buff *skb,
 	return vlan_features_check(skb, features);
 }
 
-static int stmmac_rx_vlan(struct net_device *dev, struct sk_buff *skb)
-{
-	struct vlan_ethhdr *veth;
-
-	if (!pskb_may_pull(skb, ETH_HLEN))
-		return -EINVAL;
-
-	veth = skb_vlan_eth_hdr(skb);
-	if ((veth->h_vlan_proto == htons(ETH_P_8021Q) &&
-	     dev->features & NETIF_F_HW_VLAN_CTAG_RX) ||
-	    (veth->h_vlan_proto == htons(ETH_P_8021AD) &&
-	     dev->features & NETIF_F_HW_VLAN_STAG_RX)) {
-		__be16 vlan_proto = veth->h_vlan_proto;
-		u8 meta_len = skb_metadata_len(skb);
-		u16 vlanid;
-
-		/* pop the vlan tag */
-		if (!pskb_may_pull(skb, VLAN_ETH_HLEN))
-			return -EINVAL;
-
-		veth = skb_vlan_eth_hdr(skb);
-		vlanid = ntohs(veth->h_vlan_TCI);
-		memmove(skb->data - meta_len + VLAN_HLEN,
-			skb->data - meta_len, meta_len + ETH_ALEN * 2);
-		skb_pull(skb, VLAN_HLEN);
-		__vlan_hwaccel_put_tag(skb, vlan_proto, vlanid);
-	}
-
-	return 0;
-}
-
 static bool stmmac_rx_need_ic(struct stmmac_priv *priv,
 			      struct stmmac_rx_queue *rx_q, u32 queue)
 {
@@ -5635,15 +5618,11 @@ static void stmmac_dispatch_skb_zc(struct stmmac_priv *priv, u32 queue,
 	if (priv->hw->hw_vlan_en) {
 		/* MAC level stripping. */
 		stmmac_rx_hw_vlan(priv, priv->hw, p, skb);
-	} else if (stmmac_rx_vlan(priv->dev, skb)) {
-		dev_kfree_skb_any(skb);
-		priv->xstats.rx_dropped++;
-		return;
 	}
 
 	skb->protocol = eth_type_trans(skb, priv->dev);
 
-	if (unlikely(!coe) || !stmmac_has_ip_ethertype(skb) ||
+	if (unlikely(!coe) || !stmmac_has_ip_ethertype(priv, skb, false) ||
 	    (status & csum_none))
 		skb_checksum_none_assert(skb);
 	else
@@ -6151,15 +6130,12 @@ static int stmmac_rx(struct stmmac_priv *priv, int limit, u32 queue)
 		if (priv->hw->hw_vlan_en) {
 			/* MAC level stripping. */
 			stmmac_rx_hw_vlan(priv, priv->hw, p, skb);
-		} else if (stmmac_rx_vlan(priv->dev, skb)) {
-			dev_kfree_skb_any(skb);
-			rx_dropped++;
-			goto next;
 		}
 
 		skb->protocol = eth_type_trans(skb, priv->dev);
 
-		if (unlikely(!coe) || !stmmac_has_ip_ethertype(skb) ||
+		if (unlikely(!coe) ||
+		    !stmmac_has_ip_ethertype(priv, skb, false) ||
 		    (status & csum_none))
 			skb_checksum_none_assert(skb);
 		else
@@ -6438,7 +6414,7 @@ static netdev_features_t stmmac_fix_features(struct net_device *dev,
 	if (priv->plat->bugged_jumbo && (dev->mtu > ETH_DATA_LEN))
 		features &= ~NETIF_F_CSUM_MASK;
 
-	if (priv->plat->core_type == DWMAC_CORE_XGMAC) {
+	if (stmmac_rx_8021ad_offload(priv)) {
 		if (features & NETIF_F_HW_VLAN_CTAG_RX)
 			features |= NETIF_F_HW_VLAN_STAG_RX;
 		else
@@ -6471,7 +6447,7 @@ static int stmmac_set_features(struct net_device *netdev,
 			stmmac_enable_sph(priv, priv->ioaddr, sph_en, chan);
 	}
 
-	if (features & NETIF_F_HW_VLAN_CTAG_RX)
+	if (features & (NETIF_F_HW_VLAN_CTAG_RX | NETIF_F_HW_VLAN_STAG_RX))
 		priv->hw->hw_vlan_en = true;
 	else
 		priv->hw->hw_vlan_en = false;
@@ -8286,15 +8262,15 @@ static int __stmmac_dvr_probe(struct device *device,
 	ndev->features |= ndev->hw_features | NETIF_F_HIGHDMA;
 	ndev->watchdog_timeo = msecs_to_jiffies(watchdog);
 #ifdef STMMAC_VLAN_TAG_USED
-	/* Both mac100 and gmac support receive VLAN tag detection */
-	ndev->features |= NETIF_F_HW_VLAN_CTAG_RX;
-	if (priv->plat->core_type == DWMAC_CORE_XGMAC)
-		ndev->features |= NETIF_F_HW_VLAN_STAG_RX;
-
-	if (dwmac_is_xmac(priv->plat->core_type)) {
+	if (stmmac_rx_8021q_offload(priv)) {
+		ndev->features |= NETIF_F_HW_VLAN_CTAG_RX;
 		ndev->hw_features |= NETIF_F_HW_VLAN_CTAG_RX;
 		priv->hw->hw_vlan_en = true;
 	}
+
+	if (stmmac_rx_8021ad_offload(priv))
+		ndev->features |= NETIF_F_HW_VLAN_STAG_RX;
+
 	if (priv->dma_cap.vlhash) {
 		ndev->features |= NETIF_F_HW_VLAN_CTAG_FILTER;
 		if (priv->plat->core_type == DWMAC_CORE_XGMAC)

-- 
2.56.1

