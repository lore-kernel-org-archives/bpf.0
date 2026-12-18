Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588348;
	b=1OeDpY7V5W4fJOgTkINiOdGWgAxYzJlDZqKYRP/K0ax1joA+LVZsxBkEb5jxow1/oDQn
	 NPn/0w4Kbw4JhQyU5dsxjTHkLo3PCOPlEdWGoF3tbeGqqSPVlh5IjzLy36u5t13c9LQMD
	 4i+RuCgCIQOcmie4fs0g69puY+R3myIH4NcKyoDX1Wk6T1U0yqzppJ0O6aKnhg4By5fW3
	 YaQ/CuHFJjAZ0jnLd38Cff3Qy0SyuBWHr8un9o9fm83gygqhutp9b8263366e6JUBslxa
	 LUJVXDz4LFhVa64rufcwARtJIaYQRRyJVNKkQVsO7l00hCN0yKsj/Fsuo7xPsUTM0Rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588348;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=xOuTIPzKoFyh/BnFrGUfVXixiiqM23H52yLZVT17o58=;
	b=0XIm5KxTx5RRtd39sSQGgA8OQ/RpnTZw2i6mL/YNnIrY+DeJ8lt/UXnZZprzfAgihGYC
	 FZUcpJGgRyAbWZeNtJtEepIAnwtU78ZVq2ssiRVocFOTwFE7BFgNx+977lFMSjGUeZ+A9
	 31UhLP0VlhQS5ntAVpRHvsh2mzDY9ZMUgL+3qryzguK6tW3AChUQIiXulJWYA5DVn+9gj
	 xJoXEZYUg1u0qb6TdhuH4mKf9KLzWVsednRMrJMJE224nmijAiKmeUUcQxY5UTaM/bha/
	 bDLJEZcRhvr59/RRMhGl2jhUc8BId9OCOBx6TxJChtovY+MvnCrsQeJTznrZRpoj1Ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ouZrgw7d;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JJd73DcH;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75914606A32E
	for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 10:05:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75914606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ouZrgw7d;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JJd73DcH
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Pw6I1470343
	for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 10:05:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=xOuTIPzKoFyh/BnFrGUfVX
	ixiiqM23H52yLZVT17o58=; b=ouZrgw7dAz4cEmjWICGbXds1jSh+aw7eTd04nt
	t7xvw+79dzdiEF7y+Ex5eadMfKdcNLgmcfaflzpgVHTwCsJWkEAj4RcYgY/jIEq+
	4MG9pO0TVMbD6eaOJpqQTfnsAarPIQBSvvdcy2/HbPYNfTCDAOF3q7u88qB2z6gH
	DlbG6775kQmroYjSFvQtCZKg4ImXpv/qyxDNVn6gcjUhkl0UT/phUVw3eYJlU76f
	sH6hujCKke21YHCLFM8mq85u53tddQlYjhGc5PxDtG2+Nq+sMxPJXWq8i3SwxdWh
	JKPPs0voA6Ot1aXcTEuOzShLOuy8EanNe0EM7stui9Of3Jqw==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmum59qxc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 10:05:47 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93cb7f9bb86so372613385a.2
        for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 02:05:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797588347; x=1798193147; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=xOuTIPzKoFyh/BnFrGUfVXixiiqM23H52yLZVT17o58=;
        b=JJd73DcHTkAK1HIqe+xcqbEbx/Va4NX5ZUOjIHYb3AidkQ8RjOldFbeXms5vKT2Nx2
         VaUlVk+yk2u61a0RtdTyxhC3mpZKKHa9YfCBiOtDE6Y3nQzyV8ZtqhCeqfwbKHLY7ISW
         H7yTSxGaoTZbRn+AmjqP/KjhKnE3z9wF1Jq2w241vdin1nRFLVbmn2kFY4sKd8Oymva0
         ffXMrGCHeKoPkYBtVVxLluoDLdhhem+W1YTI/YlWERg5YHkNx3IKtnr2yvQDsFs4zK4/
         3gnQEnmrDJPsEOehVDbb8iflo/te31CNCW2iGuutN24RCj7XyBAjupK14fNdUQxp+Ux7
         74Kw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797588347; x=1798193147;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=xOuTIPzKoFyh/BnFrGUfVXixiiqM23H52yLZVT17o58=;
        b=oX25BkqHF1O1XV5kgnhOBd+dz1pWXnCYnmBHvqrsn60YmofTur0e8gpRkjz9uPQj3l
         waszY+TdMt1FP11JjlJYQCCySKq1xbk1tTYx3/1qxNYowj0RvqcKYf9PzyRYoGxttpbn
         w6xhbEamw5EmDLmBynRLwwu5NS1At23O3i798XWYCqDuw5XyED8rjpuPKt6wpi4ajZkz
         59koOkJRrSs5tpUXID0JMxkg7IkhF1/8e0QrvQt21wRkB3/gSmMU+bH8e3x+ncNvHCfZ
         TWFc3SXJs5IW6uLbBGZbxbNj7bqROAbeoE+ucJlkb2GM2i7jYor35gHpGsyqJJ/KGBrd
         BqRQ==
X-Forwarded-Encrypted: i=1; AL+hErGUxP9c8ZpZQLxykePT87iESClkIR6dKXjb4S4InfZ2OnIVvXUr/GM5EMvTc8T5C1TptoA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEDigefHY5j1uRkAiaud7BUmZ+769GkyoRh035sP75vgS28PDwU
	hOUoqfsSCqCM0DE212bAmHH4jQGpClHHG9vZRoLcil+OzQ2xJwMt/zsDJF/8JlFQgRDbpkeq/Xc
	eT+11hb8o8ryT+MChxr2x8E+1rxlWqoZQC6rxcc9YwDW2qvoLbVE/xfU=
X-Gm-Gg: AZFdTZfX1T1ZP1zjD/31P9tmZbI81TIfU+gGRbk7Wq/H9YEu2KzdCYNxB0VPUEtJ7sS
	gY0cIdZJdEIl2kdV7tcAXjZEKiKbgdULa7/NSFrYw1vPJ5Qv3iXgqsaNrhtSrJ4bvrSxam4IJvh
	lDm8BrgC6klDqUavNT6VQnKLrzEINSDdr/P+1Mc0zQ/xVP5bcFHWZ1S3fJDf4ZcTB6cTmiOpVsZ
	ZzxsoujPbTTOdET8a4NxPsTWXt3CYnViBvbW+QqmDWXvYGu3PEbLpn15jXh2ZP959kx2qAlQLSC
	dIQ4vDFEfND+VNxuJbZsTsoA3yYwt1cBFPJ4yFO4nAqu7RQ2htAibUXEFd1Yb915wzBbcE+TJ8J
	zo974UM7EwsiIUp4WdocOeStsZ/XKF0V4EfjwG4QrtsnGSCErD3fORpnUEIrpPZaFcpNEWDo2w/
	0=
X-Received: by 2002:a05:620a:414c:b0:949:3302:1d9f with SMTP id af79cd13be357-94f12c9c8d0mr899222685a.78.1797588346381;
        Fri, 18 Dec 2026 02:05:46 -0800 (PST)
X-Received: by 2002:a05:620a:414c:b0:949:3302:1d9f with SMTP id af79cd13be357-94f12c9c8d0mr899214985a.78.1797588345697;
        Fri, 18 Dec 2026 02:05:45 -0800 (PST)
Received: from localhost ([130.25.106.143])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda36873absm36128915e9.0.2026.12.18.02.05.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:05:44 -0800 (PST)
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Subject: [PATCH net-next v16 0/5] net: stmmac: introduce XDP rx multi-buff
 support
Date: Fri, 18 Dec 2026 11:05:36 +0100
Message-Id: <20261218-stmmac-rx-mb-v16-0-7b4c8bcc18c3@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/3XSz27bMAwG8FcxdA4LkhL1J6e+R7GDLEurgTne7
 CzIUOTdB+fQCnZ1FvAT+fH7UGtexryqc/ehlnwb13G+qHNH9tSp9B4vPzOMgzp3ipEtBvKwXqc
 pJljuMPVA1tgQ2ZHJUZ069XvJZbw/vTd1yVe45PtV/Th16n1cr/Py7/nRjZ7v35M3AgLsjZAbD
 JpYXud1ffnzN/5K8zS9pHl6ejeuDKadwUBgs2ebqRSNtmHoT4MQzc7QgCBYIjmKJeTUMExt2J1
 hACGXaFIMzmQ9NAypjbAzBBCS9iWaHCNp3zBsZRDvDAsIzCwoGEgSNQxXG/s83JbHwIPDgsKpt
 Yuvjf1t/WYU8Ql7Fm9CwwhfBh0yDUCQMIQUWFtr+oZBWCGHQAgBYdADmt5Ksn3rukS14vYKAUI
 oUZI2ubCRlsKVcigrMSDomLnoPmVypqXoWpG9svUVi+1jEp390JylKiwfSk9bY0XQumDLoENuK
 VVlmQ4bbZ2NPSUSJ14n943yeDz+Azl7Ndh+BAAA
X-Change-ID: 20260918-stmmac-rx-mb-16469a2714ea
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
        Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>,
        Nicolai Buchwitz <nb@tipi-net.de>
X-Mailer: b4 0.14.3
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0MCBTYWx0ZWRfX3U1iSyOyXKZ0
 3wQ585AdnP5KYfWv98m4ZZ54zUzLIcxDP2dyb0ptULTI8z6y22lI24gkRuupXSvBHAYbPtskLdU
 iEpFQh5TZrMCJPRQDhVKDpO94SxfNM1R/Dudkor8FuuHqc2BoXsPT2MJOVU0lWJXO932SkHMIP4
 L2WBoW0tIW0Zm+jyUsOkU1NYcovtQ1IBPjHGML9X5ay8neJ9iP0tO3aGIdbiDJQVcQIoc5Cp9TQ
 KPV/xCkxsXIpLMr4WdlAdSMvrhBiUvMN0vGvmNOr8Dwav7b7MZ8GhO8Bu4QS83MFXPPD6pp+ASn
 3BKtsPG5dSuEMbuMabcjMaOFWYIZLOUuwr2IXSd/9d3ICMUqdzlkQ90P0SF1GO0o4HJj4bBKMXU
 f85qVOMRo274RQXzsfi0gcoJhEPfgSnEtq9E65ZEm3p5NZyo4f3b10dhvB0ukLGGM+lpEvqTTSy
 a6F3L+GquziO0SuHiLA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0MCBTYWx0ZWRfX+Htnmi3EJpz7
 +F5bL8Eae6YQHEgwmxqYHL7k8XmqhPKbOhRJdozBKvC0+QMF+e2alI1FEOrLygr7XwKU4xFQyzI
 +q3DmOLLDH9eEAKJU0Q72P5Dln4Lv7g=
X-Proofpoint-ORIG-GUID: DgndTijD7-_LKEisZTdeAMx_xgb6ZHMQ
X-Authority-Analysis: v=2.4 cv=MKT1C8Zl c=1 sm=1 tr=0 ts=6b25057b cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=S00WxFU/ru2S6GfaO9xsmw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=J1O3e523sbyDTym-VSkA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-GUID: DgndTijD7-_LKEisZTdeAMx_xgb6ZHMQ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 adultscore=0 bulkscore=0 spamscore=0
 clxscore=1015 suspectscore=0 phishscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180040

Rework stmmac_rx() to build the xdp_buff from all the descriptors that make
up a frame, so the XDP program runs on the whole (possibly fragmented)
packet instead of the first buffer only. Fix possible rx_q state leaks
when closing/opening the interface.

---
Changes in v16:
- pass 0 as truesize to xdp_buff_add_frag()
- Link to v15: https://lore.kernel.org/r/20261211-stmmac-rx-mb-v15-0-ab1c157583c7@oss.qualcomm.com

Changes in v15:
- Fix vlan check in stmmac_phylink_setup() in patch 2/5.
- Add missing SoB to patch 1/5.
- Link to v14: https://lore.kernel.org/r/20261204-stmmac-rx-mb-v14-0-5506796fd39e@oss.qualcomm.com

Changes in v14:
- Rebase on top of net-next main branch.
- Link to v13: https://lore.kernel.org/r/20261125-stmmac-rx-mb-v13-0-0f6bac53e8d5@oss.qualcomm.com

Changes in v13:
- Drop __xdp_build_skb_from_buff() utility routine.
- Cherry-pick patch 1/5 and 2/5 to remove sw vlan stripping.
- Drop NETDEV_XDP_ACT_RX_SG XDP feature.
- Link to v12: https://lore.kernel.org/r/20261121-stmmac-rx-mb-v12-0-3ae2f3bce174@oss.qualcomm.com

Changes in v12:
- Rebase on top of net-next main branch.
- Link to v11: https://lore.kernel.org/r/20261117-stmmac-rx-mb-v11-0-9fa5c34ef245@oss.qualcomm.com

Changes in v11:
- Fix kernel-doc for __xdp_build_skb_from_buff().
- Add sanity checks for xdp_buff_shrink_tail().
- Link to v10: https://lore.kernel.org/r/20261112-stmmac-rx-mb-v10-0-d3d04b65c6bc@oss.qualcomm.com

Changes in v10:
- Introduce __xdp_return_buff(), xdp_buff_shrink_tail() and
  __xdp_build_skb_from_buff() helpers.
- Link to v9: https://lore.kernel.org/r/20261106-stmmac-rx-mb-v9-1-c099c923664b@oss.qualcomm.com

Changes in v9:
- Rebase on top of net-next main branch.
- Link to v8: https://lore.kernel.org/r/20261018-stmmac-rx-mb-v8-0-5f58c0b25849@oss.qualcomm.com

Changes in v8:
- Add patch 'net: stmmac: fix VLAN tag stripping on non-linear RX
  frames' to fix sw rx vlan parsing.
- Rebase on top of net-next main branch.
- Link to v7: https://lore.kernel.org/r/20261014-stmmac-rx-mb-v7-0-5d2d70f052cd@oss.qualcomm.com

Changes in v7:
- Take into account the case where buf2_len is not 0 for the single
  descriptor case if the interface is running in xdp mode.
- Report rx_not_ls bit if the packet is splitted over multiple
  descriptors for dwmac100 and dwmac1000 cores.
- Link to v6: https://lore.kernel.org/r/20261012-stmmac-rx-mb-v6-0-2225050915c1@oss.qualcomm.com

Changes in v6:
- Drop patch 'net: stmmac: allow non-linear xdp_buff in XDP mode' since
  it requires some XDP fixes.
- Introduce patch 'net: stmmac: drop split frames on AF_XDP zero-copy
  RX' to always drop XDP multi-buff frames for AF_XDP mode since it not
  yet supported there.
- Introduce patch 'net: stmmac: drop multi-buffer frames in XDP mode' to
  fix pending bugs due to missing XDP multi-buffer support before patch
  'net: stmmac: rework stmmac_rx to support XDP rx multi-buff'
- Link to v5: https://lore.kernel.org/r/20261009-stmmac-rx-mb-v5-0-c38fa4eaa138@oss.qualcomm.com

Changes in v5:
- Fix possible read after bound issue in patch 1/3.
- Do not allow parsing non-linear XDP buffers if the program loaded does
  not support frags.
- Add patch 3/3 to remove MTU constraint for XDP prog.
- Link to v4: https://lore.kernel.org/r/20261006-stmmac-rx-mb-v4-0-efa4ca974e3d@oss.qualcomm.com

Changes in v4:
- Reset in_progress flag when the packet is fully consumed.
- Advetise NETDEV_XDP_ACT_RX_SG capability.
- Link to v3: https://lore.kernel.org/r/20261004-stmmac-rx-mb-v3-0-50fa171af9ec@oss.qualcomm.com

Changes in v3:
- Return secondary page in case of error.
- Introduce stmmac_xdp_shrink_tail() to remove the ethernet FCS.
- Add patch 'net: stmmac: take ownership of saved RX state at poll
  entry' from James.
- Link to v2: https://lore.kernel.org/r/20260921-stmmac-rx-mb-v2-1-6e826e1ff306@oss.qualcomm.com

Changes in v2:
- Rely on xdp_buff_add_frag() to create xdp fragments
- Fix bugs in rx_q state recording
- Fix the corner case where we receive more than MAX_SKB_FRAGS fragments
- Cosmetics
- Link to v1: https://lore.kernel.org/r/20260918-stmmac-rx-mb-v1-1-0b4517d404af@oss.qualcomm.com

---
Lorenzo Bianconi (4):
      net: stmmac: remove software VLAN tag stripping
      net: xdp: add xdp_buff_shrink_tail() helper
      net: xdp: add __xdp_return_buff() helper
      net: stmmac: rework stmmac_rx to support XDP rx multi-buff

Maxime Chevallier (1):
      net: stmmac: selftests: Prevent RXC from being disabled in LPI

 drivers/net/ethernet/stmicro/stmmac/stmmac.h       |  15 +-
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c  | 327 +++++++++------------
 .../net/ethernet/stmicro/stmmac/stmmac_selftests.c |   2 +
 include/net/xdp.h                                  |  10 +-
 net/core/filter.c                                  |  80 +----
 net/core/xdp.c                                     |  98 +++++-
 6 files changed, 267 insertions(+), 265 deletions(-)
---
base-commit: d3b2e59b37b1d0ac7523f8af27388cd013f86b6a
change-id: 20260918-stmmac-rx-mb-16469a2714ea

Best regards,
-- 
Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>

