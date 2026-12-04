Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796381109;
	b=pk6YGImtwo0MqwfbgyN3tnZwEAcV4H3U7MqHURUkITq0MmFT14I/e6w9WtPQ6bvPKAWn
	 ydaYRwecE/fbhSAhQ7c6XIafAPpiKfygQB/0p9WWFyNpsEA03bF+1gRfzjPo/cSmdBbwt
	 T4IyyDkBJmqRjl77TwsMT2pHd+oc8xPduKIbIg4nrJUwr1TrKNDlzI2KTngKlLoBCzFv2
	 ys+SJrJA1N8ciz68F/qvl79V5+QNskxDysfl6xNb9rWVX/m4Qb54kbxEITAHU7jtCWIWm
	 6g5ayMMA3m3XnnruVMEtNSsP9epdfiixdOCy2gsUuSoZ8S5rYjDcoTYy0eFLRK6FXkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381109;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=lhO3ie7MyS5IbnfBQG50mZt1o4BzJsfDN7FBCdEFYtk=;
	b=jtEgBhRr8xAZ6zhrV9+T4ahTah/rONSDcSg/MfylnHP4KGr+NiJWEEz8r/mHlp3wVc2t
	 dtLjoJVGKhbGIAdgauUn05ZkOmbbpd8LF0SR2o14wr/83Lk5PON2OL1p3tMK1Z/GYD0IM
	 z491gawk07QAD/I5rD0WEPCgYO5MDY6HQ/Vm3KvIm0d7BF1CKHobr0qhw9jWh7x1BOfVW
	 gwrC35wqFPZmQQkLyyK5Dx2iasqPnlrcJ8intJePI52NW+W/vUxAoeCXBVspgNBUfy7Ws
	 T4jHSeMmzEKDvyofNSC3ZkCldxyjmPVWabg6WKRAbcTXRPPFwbiLu0T2FZyxzUxqV6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KKjx+pGc;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aiDUcVo+;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDB39606A338
	for <bpf@vger.kernel.org>; Fri,  4 Dec 2026 10:45:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDB39606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KKjx+pGc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aiDUcVo+
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B45GIOF2911628
	for <bpf@vger.kernel.org>; Fri, 4 Dec 2026 10:45:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	lhO3ie7MyS5IbnfBQG50mZt1o4BzJsfDN7FBCdEFYtk=; b=KKjx+pGcEFB0Olix
	VWubBTTZ+U1FKwW6MsphglQ8826RQPUENzmRoBGp6wkGVKXWJ2B1ycs2CrDd93yj
	LBlt+Zf+5m++Ou7lz92U5CPKqtRdpXd/AtGwnaMu1VmnHSAucQDpgNG6TPwUPRDk
	t348I5pqN8WW7WE6ipIGMGKh9C5uQesoTsghlJnkfpxIEe4pI2rqohwK7Vlztlu5
	HQ4iOc3x3ucqNqJxYDON0X//hDGWp5b5fzu0stWvgM0sl8FVpUyQA9BBKMjmFpQD
	8fCwHZAIUQg7cj1sUmZlHXtIeJsxrP8g5JJzsGMNtbXaT1WgEvz1rKktqI0UWMfI
	Nk+DLg==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7qrxwk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <bpf@vger.kernel.org>; Fri, 04 Dec 2026 10:45:06 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-949b0d3232fso105492385a.1
        for <bpf@vger.kernel.org>; Fri, 04 Dec 2026 02:45:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796381106; x=1796985906; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lhO3ie7MyS5IbnfBQG50mZt1o4BzJsfDN7FBCdEFYtk=;
        b=aiDUcVo+jtsC9ZizI+Yt3SThURTRdi4qMXpplAucbJotskXSgjeHrP1n9CVx3hbriP
         YYOIjQB1qYOwtyvgq04S8/YiCZL34IJ79UpSoFO1xQ9rHYJC6RVTcg3hxkm6nwBBughV
         M8PdAwcBpCaEm97dysJCUzLHVtumpUB/d9xlt4CVDpWohZSrILGV0dzmIOFr1240Cvym
         OA1FGJBCL9v65ShZmRp4bvd2UZYwWGk0ubbdXsYPNZG4bPTPpAHv+yF/Tmy5GJFhYydv
         /y50QDQfOq/qI2oa7Wls6fwTWsD2pjeOXqi+KK3DtkAHhGLPVKmFnAPZaCp5IMncHCYz
         8EWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796381106; x=1796985906;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lhO3ie7MyS5IbnfBQG50mZt1o4BzJsfDN7FBCdEFYtk=;
        b=lqlvkoAABjoR6k4HFy0jLoTRuJpCHUjc4lfhdZLRIVGkb+TJI6wKJcrBsTenl6v2Ne
         rFEhYJUtolW1Y8HgNGxpsCZu5wdukOxnmal1PFUAq1NY4iQGFtrulfEGk7wX55F6MEr3
         6gXKs2a7zI20/e5Ky3r4kJdmKtbd0/ystT1e3nLsfi/MPVLl+Mn3opbxol3jpTHkXI3G
         KkibnHEwtfrnjs8RPtK36sx6utxteC6XgjGEqdfrMNHv0U+FIDTGZDvxF5BSrpq+omGk
         JR/0sWjbXydAfJtZkfP8xue3aGDHBB3Rgmg6JK9Q0RM2Mmo2jF4fxkcoqIQdC/pofa6X
         jBwg==
X-Forwarded-Encrypted: i=1; AL+hErHvulsgaLf0QQAP84MYegxh2IO41mYDAlv/t2PNSj+t4WdhUfrZPLT14BhBnhrREjs/1p8=@vger.kernel.org
X-Gm-Message-State: APuU4Z9ubCUikpcqMvdHXE/rqusnvvPoBz+KaHnVA0apXb66ii4EwSDo
	+6cPMCxoKqrsUiV31PD2/WFLt6Vbnnc79i5eZeavM2TiJ2Txp/g6c6YI1XjeprMIh5gEy1QrI7B
	3HVavkqkCfwIF1qkDL5JS6AJ07AEoXdw6xt7u15owYr5r5jyCcjTDsVo=
X-Gm-Gg: AZFdTZdJCiW6yih8OPPQ+8x37uD5Ut7inQcKugNIE/IwGq1dR+t3tC7eIoITxjDVCO9
	joT29oBGQnhlGOeCV2UrBMyVjyF2UNcm4WSMLYKWvQEAWKVAUNtThyhTlKgsTE8YNn5kdRBxC2q
	ITZ0txUYcY0Nnksot2FiTKpbofkW1Q485uDcvM9aGa29Kx2ykfkRtXtiFC5LF3JpWRLnR0neyt4
	z4WYPBBtcRO1XdRKXEhDU0ebUobYoKobeH0Sk7Z1KWk2vnvfq9SX4iiii0dvxX5KiAiAzWNEF6l
	z1Ye5h9gTE5nGaqdop32c0tfOCSeraRS8tYUv4jF0Sb8rNqsTkfeonbc/CM1ZZzsGX+D5XC9nWt
	9Umv6iCJW338wre1032eontRZ4itbCiNvD7UFCey/ViqHUff+tLCvXcmfvoUTgQo=
X-Received: by 2002:a05:620a:19a7:b0:93f:5ac:14a0 with SMTP id af79cd13be357-94a82f35fe4mr205393385a.67.1796381105820;
        Fri, 04 Dec 2026 02:45:05 -0800 (PST)
X-Received: by 2002:a05:620a:19a7:b0:93f:5ac:14a0 with SMTP id af79cd13be357-94a82f35fe4mr205388585a.67.1796381105271;
        Fri, 04 Dec 2026 02:45:05 -0800 (PST)
Received: from localhost ([130.25.105.85])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea09a089sm85189065e9.1.2026.12.04.02.45.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 02:45:04 -0800 (PST)
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Date: Fri, 04 Dec 2026 11:44:44 +0100
Subject: [PATCH net-next v14 1/5] net: stmmac: selftests: Prevent RXC from
 being disabled in LPI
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
Message-Id: <20261204-stmmac-rx-mb-v14-1-5506796fd39e@oss.qualcomm.com>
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
        bpf@vger.kernel.org, Peilin He <he.peilin@zte.com.cn>
X-Mailer: b4 0.14.3
X-Authority-Analysis: v=2.4 cv=Ne9zRGD4 c=1 sm=1 tr=0 ts=6b1299b3 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=RcFDq6c+avmIvxkL9iwlxA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=P-IC7800AAAA:8 a=1RTuLK3dAAAA:8 a=6E56evKkPzl37l_feFUA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22 a=d3PnA9EDa4IxuAV0gXij:22 a=kRpfLKi8w9umh8uBmg1i:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA0MiBTYWx0ZWRfX3ppH0djjzXAs
 wNBg2jVyhWh3wFJ5OZtCfcLCJ6AlVy45HWB32JyHu4WuyS3WzN6sBb9Rn8PtPq1RGusj0vRcAoh
 9+OkrFjzfKWuoQdWPvosJH8ejtA+kySZWkvB+LFk5xwT6nN081lhyiU6j15/hBw9hsZh5Vppkkl
 TJ2JNMlhonb+M7yAamb5laH7wkmwoGcmRgAyHeYeTnKzffEpMU/1Sns5u0YSuYPCmIfooMNTzNm
 tQK1FwGSc0cmjcdqPg+EeFjYMkuYl06M6xa57JRmRiRWVgWY+jmtVTEXMX7cPu6A+dpBTo73VMy
 s6fjww0LKoT/zRgtedSKmNtzfgWQen0/WeZa1sX5vUzOWnphqIcyWgRuh3P2yKSxewqNm8evvvn
 iHUbWgwFxVAEGhZg5qmQDEaz+NixBbkJhGuZXJRY57mGWo0AGSGLyCDtwWdrgvRjlKCVZlmwLf3
 a3wJtWH/ZR1uyFQ60Iw==
X-Proofpoint-ORIG-GUID: ZyLspOHSFVJNtuQ3uIhY80akEHBEl3L-
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA0MiBTYWx0ZWRfX3EopcLQagD9g
 /FyRTVTaeddBbnrOCbLDzV3NM587IcalVXgsFyJpj43EcQHKc97EgWaei3WlOLRMJPfr6tTkPDe
 0/1SnzcfHbWugJOdOo15MCJiooP9aTM=
X-Proofpoint-GUID: ZyLspOHSFVJNtuQ3uIhY80akEHBEl3L-
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 priorityscore=1501 phishscore=0 lowpriorityscore=0
 impostorscore=0 suspectscore=0 malwarescore=0 clxscore=1015 adultscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612040042

From: Maxime Chevallier <maxime.chevallier@bootlin.com>

RXC is critical to the RX path and some register banks in stmmac, so
it is blocked from being disabled in LPI when we know we're going
to need that clock.

During selftests, we're in MAC loopback so the PHY may enter LPI and
stop its RXC. This will prevent the RX path from properly receiving
the looped-back packets, hence failing the selftests.

As NETIF_F_VLAN_FEATURES may be empty on some platforms once the
software VLAN stripping is removed, the phylink config attribute
'eee_rx_clk_stop_enable' may no longer be unconditionally set to
false, hence allowing RXC to be disabled during LPI on platforms
that don't have any VLAN features. This is already the case for
CONFIG_VLAN_8021Q=n builds.

Fixes: 091810dbded9 ("net: stmmac: Introduce selftests support")
Signed-off-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
Signed-off-by: Peilin He <he.peilin@zte.com.cn>
---
 drivers/net/ethernet/stmicro/stmmac/stmmac_selftests.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_selftests.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_selftests.c
index df696e2c1528..41a8493cf9dd 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_selftests.c
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_selftests.c
@@ -1940,12 +1940,14 @@ void stmmac_selftest_run(struct net_device *dev,
 		return;
 	}
 
+	phylink_rx_clk_stop_block(priv->phylink);
 	for (i = 0; i < count; i++) {
 		ret = stmmac_selftests[i].fn(priv);
 		if (ret && (ret != -EOPNOTSUPP))
 			etest->flags |= ETH_TEST_FL_FAILED;
 		buf[i] = ret;
 	}
+	phylink_rx_clk_stop_unblock(priv->phylink);
 
 	stmmac_set_mac_loopback(priv, priv->ioaddr, false);
 }

-- 
2.56.1

