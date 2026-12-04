Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796381112;
	b=y6TySgtZKldPcQg0Fs1xKVHxeg0m+4RojRiCJnsHMqIW1R3ddBysAijqAiUFvPMfX9Z1
	 AGewYpUU4tQmOv/TvtSEoElz4t/Ro0ZLsckQxA64W3kQag9i4LaMH4gOtUTnxMw6Pxivo
	 BEQNJL/42Fi93JbY2udQtjVl0WGEXL8W/Zze+QjBrJFailX8aLtD/8FBycHvJVBsWI1Rk
	 O6tkFWje9lwJLkWCrtWPtWkDTB9Qi1+0Bj+X+xq4+h/lP9394ModXSUhTYdA+h06hXqCN
	 ddd3oCXgSFprHX58O8U5wNPAAaqq5rExFEt+hhecjH7rjxfgbkLTBsYJhpdlR7HYQNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381112;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=mgbz1q3pRQfasFEpJPo6OtDPcbe+iIlfZGZWozfAZ8A=;
	b=iyABt683NhktuMMva9Xhzl5xuwPJsGyvxYeMuvWpY40+h7uhkf+rT8Q3MYmq6IaxvdJE
	 AKWPcBMflgEoKV+TMALBIDKwN7vZqEP2BYyhTZVYy4gjO+4YNcpyYwFdnU+SHRzySum2c
	 IhsqKle2RhpJv+VyCh5et7Z9hTGtKdD8iP5ob7OZZDVugfeo3LBgaqbGfQ8WKy4WIYf+N
	 h0pKEi4Y18mkwdDp6UZbw7Q/9FvGEox45XDvRer7Fx7Wq1TSW3RY+mcokGkN1WoHsGCe1
	 v8C7Iom8oeuZfvNaBScTrk3CYKWHP9lWvv31Ppm4PqZohqI6poxiuNeTvqtcivZNnxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KpuY8Nbv;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Xtvw+5Q+;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE08F606A330
	for <bpf@vger.kernel.org>; Fri,  4 Dec 2026 10:45:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE08F606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KpuY8Nbv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Xtvw+5Q+
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B45GMin1440648
	for <bpf@vger.kernel.org>; Fri, 4 Dec 2026 10:45:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	mgbz1q3pRQfasFEpJPo6OtDPcbe+iIlfZGZWozfAZ8A=; b=KpuY8NbvSt99tLRp
	ouXwo8LbMo3zjjGYlhNNBhMW5HpH7zGDjj3edl8w1hrSd11AtqTqrMxxqwtyiA8g
	aN0E+yTYxl4izOw6COf1A5jz+YCCCht4kHV0Hlnz7nkZARPE5VK8szZ8UdJrV+/3
	SmkB0Z4pz1Mf24089N7dnQBYlEVM1O4QTXPzC6CARQylaiI59AhNU8VOBdxtP6cS
	9YZCguhda5q/N/yGHUQ6wpCXEljig9F/B/CMUE7de1z9VrzCMZ8eol03hzsM+Aoq
	0IBEFc1ybGL516oWSbO2wZy70OL5KjdrRquqCPnQFikInkiz+rbywVyIwiRseXAM
	av/A0A==
Received: from mail-ua1-f70.google.com (mail-ua1-f70.google.com [209.85.222.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7rgxjt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <bpf@vger.kernel.org>; Fri, 04 Dec 2026 10:45:10 +0000 (GMT)
Received: by mail-ua1-f70.google.com with SMTP id a1e0cc1a2514c-99082f450bfso515277241.2
        for <bpf@vger.kernel.org>; Fri, 04 Dec 2026 02:45:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796381110; x=1796985910; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mgbz1q3pRQfasFEpJPo6OtDPcbe+iIlfZGZWozfAZ8A=;
        b=Xtvw+5Q+px3jRA62esFrUj0d41QGScNa4E+LsiOiIOlxu7gfO2AdzlW7E3DDYnoG/Y
         DZU+lNMvbAzEQH+MNanTEQ4iasVTVqXqHF5dZWcbjhiGlJ2phzKeJT1V+0gsxYx8xdeg
         iUwzBV43HFYrtyvST+WNOC5h9iy8QyuKe692KB9E5wmgHP3VWwxo/LFAbFuIvT+Nod1T
         KwIm9iNoFW1Kz60saRTD9R/WTi/7jFZ1IEkwdwHkGVffj0tpUKe0NMQCTnre666ZTj0/
         0+b9ydicJAiCQxuLKsMTEkt9RzvcYafpQo73DC6LNbMvs3r5ooNg6VDEV2Mqb6N++YQn
         1/RA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796381110; x=1796985910;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mgbz1q3pRQfasFEpJPo6OtDPcbe+iIlfZGZWozfAZ8A=;
        b=l+OAT+wM7lFYD0HERtMQQUsb2qO3nsaivSrjxWCadSH+m6qgIpOrCpLHHu8tTP9H02
         XA47n7aOmM4PmWvzkaMXsfb9UZPHL87z8FaLS9e7sClrH4TVVjPuQCiFsiUqHZi3jda6
         efIjQt6o/9eD36PSs5BGx1Q8jFow1NwmpQybonbwhVYesrFNGPrHcQbV+/8HNhc22emQ
         3So/82HSOOLHghzlfLVZpdfyxT/dH0fUQQY7TGN7h/R6wTBcw5Zkst2lCgLUfM9lEQs5
         z/B+0G4/h174f9RSr8/Ytv/u8nfy2LjCQpGdeU2aBS7fY6hVOefJHpa2y2V5dFoegCQU
         l6MA==
X-Forwarded-Encrypted: i=1; AL+hErEq4dEYFFLASl3lNlv0jlJgCHq2p8/fsb14lM0ys79NKlV0vaDhn6TpxGexipN8yhtETto=@vger.kernel.org
X-Gm-Message-State: APuU4Z/+ArdkZj03T8KN2CL/RdHpSMx/D86EaZj0lqjdxn9WY6Xy1EZK
	exXlcQ+WLCOSOX/LjV7JLw9JS/5sY6GL45EAt4oOI17Idljfr+ApZc8Prkgsu8y4enqHTa8Y4GR
	XL4hYfZ2Gu5rwBPZSFx2piRpqRp+CKnwezkfFFOSYwkO87kaFAupkW8Y=
X-Gm-Gg: AZFdTZdH/ecKjZ0+lyQDBpXx2fl7tCOdMtJ2y9/agXDFJL8LX+ZsL0jdxrxLI6uHWg+
	mDd7gSRhQLlJvIvpgHsbVIsHmOp5vBDCS9r0nkIxo8FrNpdH81n5OSglrbh2wGSB9S1GAAqvIup
	0F6iD2N+GlBMRC4t6TPmyjW7ves4BV9iEgQPH9G05zcqhazdDO00EgkNJJWpgGYywInt7OzZeFe
	HLqgBWes8xbb6R5QaPVvy1Z7g2agOmGlfjYEKyqbBIG/OSJj8Wsu6HvV0RlVW0Gy0UuIorEqwf3
	emdMF2T/fTlQhXeCwk1CjWxKrsYXOdZvgubco53IbvDrkXutlMXFWq1tz3gs/iV7/nbd5H4Y9V2
	wMXTZKEngEnYNE6NN3j2SBDkLXsuLT8eTj/JAaEXNtHXKlbJJaOCorlFf7IHERXQ=
X-Received: by 2002:a05:6102:1a1a:b0:7cc:828b:421b with SMTP id ada2fe7eead31-7daec79ceb9mr878665137.6.1796381109394;
        Fri, 04 Dec 2026 02:45:09 -0800 (PST)
X-Received: by 2002:a05:6102:1a1a:b0:7cc:828b:421b with SMTP id ada2fe7eead31-7daec79ceb9mr878644137.6.1796381108845;
        Fri, 04 Dec 2026 02:45:08 -0800 (PST)
Received: from localhost ([130.25.105.85])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d2e8886eb1sm1301917f8f.1.2026.12.04.02.45.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 02:45:06 -0800 (PST)
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Date: Fri, 04 Dec 2026 11:44:45 +0100
Subject: [PATCH net-next v14 2/5] net: stmmac: remove software VLAN tag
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
Message-Id: <20261204-stmmac-rx-mb-v14-2-5506796fd39e@oss.qualcomm.com>
References: <20261204-stmmac-rx-mb-v14-0-5506796fd39e@oss.qualcomm.com>
In-Reply-To: <20261204-stmmac-rx-mb-v14-0-5506796fd39e@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: WTEZ0fnojFNARoqhxazikwdaX9CznGL4
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA0MiBTYWx0ZWRfX7qkzM2Bh+T2U
 UvWs/GhnfrU/5sZRoPsRd33HF9K9jR1goFxSqLIoRvi8WV0Qgdc9mbnNlESGMIwKlJRZW/VBQiR
 IzCGWPMw2SNDbPbGEaJtpDF639UZgYI=
X-Authority-Analysis: v=2.4 cv=PtEG/AM3 c=1 sm=1 tr=0 ts=6b1299b6 cx=c_pps
 a=R6oCqFB+Yf/t2GF8e0/dFg==:117 a=RcFDq6c+avmIvxkL9iwlxA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=P-IC7800AAAA:8 a=1RTuLK3dAAAA:8 a=EUspDBNiAAAA:8 a=wRp-JzvFvnaKwdOgAwcA:9
 a=QEXdDO2ut3YA:10 a=TD8TdBvy0hsOASGTdmB-:22 a=d3PnA9EDa4IxuAV0gXij:22
 a=kRpfLKi8w9umh8uBmg1i:22
X-Proofpoint-GUID: WTEZ0fnojFNARoqhxazikwdaX9CznGL4
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA0MiBTYWx0ZWRfXxNapQELXDfbN
 VaURnZxyk4W/l6C/u2BqgeR3yrLjnnck7NoRkBtSWwjHXg+jtEzshxzx7q4iQ/r+5rTk4gTuNuj
 RZmGGIOJYNYXjlC6a3USSaxa+WoTqUaA81Xp6keacF0Z2bMcupplcrILSx0XNP60lsvvufuxTMc
 yD5j9NT634sSz16D7JiCnTXPONl4iBInv0iK8tMOtk+ZAHSBg3txdHRRU8pc4COMsVVe0AGAOYp
 7dUe1EWxAqxSchMXmoLngNEdfyB5W6PY5+4MsCcxPEDsYygotwDEBdET870y7/SkhsIzusTzkF4
 2PsrVgnwm0Q9z/Dv0pHiqBS6pPrpYbCZ7gAxFshHIDMPKxqSnlVUfpAwSzFrhNvqqXdS6C4PPrY
 POe6Ls8Zi4a1Gyqoov7veEhwNOAYkIMSHJxntHref0GdsinoWD0GWK/zXxImadQEpk6myAk6lNg
 klGzWSmJRnHiMPH1+Fw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 suspectscore=0 spamscore=0 adultscore=0
 priorityscore=1501 bulkscore=0 malwarescore=0 clxscore=1015 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040042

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

Make the tolerated L2 depth explicit:
- on RX allow a single in-payload C-tag while the MAC is not stripping
  tags (VLAN_ETH_HLEN); when HW stripping is active the payload must be
  tag-free, so keep the ETH_HLEN limit and reject any tag that is still
  there;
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

With NETIF_F_VLAN_FEATURES possibly empty, stmmac_phylink_setup() may
now allow the PHY to stop the RX clock in LPI on cores that no longer
advertise any VLAN feature, for example dwmac1000 with EEE and DWXLGMAC
without vlhash/vlins. The MAC needs RXC running for some register
accesses, including the MAC address and filter registers written by
stmmac_set_rx_mode(). That callback runs with bottom halves disabled and
cannot use phylink_rx_clk_stop_block(), so a multicast, unicast or
promiscuous update could be lost while the clock is stopped.

This is not a new failure mode: the same window already exists with
CONFIG_VLAN_8021Q=n and existed before 'commit c171e679ee66 ("net: stmmac:
Disable EEE RX clock stop when VLAN is enabled"), whose VLAN feature
check only guarded it incidentally. dwmac100 is unaffected because it
has no EEE.

This will be addressed by a dedicated follow-up patch that decouples the
EEE RX clock-stop policy from the advertised VLAN features and makes the
atomic register accesses safe. The preceding selftests patch already
blocks RX clock stop while the ethtool selftests run.

This depends on the preceding selftests fix.

Fixes: 534df0c1724b ("net: stmmac: dwxgmac2: Add support for HW-accelerated VLAN stripping")
Suggested-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
Co-developed-by: Peilin He <he.peilin@zte.com.cn>
Signed-off-by: Peilin He <he.peilin@zte.com.cn>
Reviewed-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
Signed-off-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
---
 drivers/net/ethernet/stmicro/stmmac/stmmac.h      | 12 ++++
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c | 87 ++++++++---------------
 2 files changed, 42 insertions(+), 57 deletions(-)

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
index b3524d46863d..c429cb9e1ccb 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
@@ -4885,7 +4885,9 @@ static netdev_tx_t stmmac_tso_xmit(struct sk_buff *skb, struct net_device *dev)
 
 /**
  * stmmac_has_ip_ethertype() - Check if packet has IP ethertype
+ * @priv: driver private structure
  * @skb: socket buffer to check
+ * @xmit: transmit path
  *
  * Check if a packet has an ethertype that will trigger the IP header checks
  * and IP/TCP checksum engine of the stmmac core.
@@ -4893,16 +4895,25 @@ static netdev_tx_t stmmac_tso_xmit(struct sk_buff *skb, struct net_device *dev)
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
+	max_l2_hlen = xmit || priv->hw->hw_vlan_en ? ETH_HLEN : VLAN_ETH_HLEN;
+	return depth <= max_l2_hlen &&
+	       (proto == htons(ETH_P_IP) || proto == htons(ETH_P_IPV6));
 }
 
 /**
@@ -5159,7 +5170,7 @@ static netdev_features_t stmmac_features_check(struct sk_buff *skb,
 	 * harmonize_features() in net/core/dev.c
 	 */
 	if (priv->plat->tx_queues_cfg[queue].coe_unsupported ||
-	    !stmmac_has_ip_ethertype(skb))
+	    !stmmac_has_ip_ethertype(priv, skb, true))
 		features &= ~(NETIF_F_IP_CSUM | NETIF_F_IPV6_CSUM);
 
 	if (skb_is_gso(skb)) {
@@ -5181,37 +5192,6 @@ static netdev_features_t stmmac_features_check(struct sk_buff *skb,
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
@@ -5632,15 +5612,11 @@ static void stmmac_dispatch_skb_zc(struct stmmac_priv *priv, u32 queue,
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
@@ -6148,15 +6124,12 @@ static int stmmac_rx(struct stmmac_priv *priv, int limit, u32 queue)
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
@@ -6435,7 +6408,7 @@ static netdev_features_t stmmac_fix_features(struct net_device *dev,
 	if (priv->plat->bugged_jumbo && (dev->mtu > ETH_DATA_LEN))
 		features &= ~NETIF_F_CSUM_MASK;
 
-	if (priv->plat->core_type == DWMAC_CORE_XGMAC) {
+	if (stmmac_rx_8021ad_offload(priv)) {
 		if (features & NETIF_F_HW_VLAN_CTAG_RX)
 			features |= NETIF_F_HW_VLAN_STAG_RX;
 		else
@@ -6468,7 +6441,7 @@ static int stmmac_set_features(struct net_device *netdev,
 			stmmac_enable_sph(priv, priv->ioaddr, sph_en, chan);
 	}
 
-	if (features & NETIF_F_HW_VLAN_CTAG_RX)
+	if (features & (NETIF_F_HW_VLAN_CTAG_RX | NETIF_F_HW_VLAN_STAG_RX))
 		priv->hw->hw_vlan_en = true;
 	else
 		priv->hw->hw_vlan_en = false;
@@ -8282,15 +8255,15 @@ static int __stmmac_dvr_probe(struct device *device,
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

