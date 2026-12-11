Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796984864;
	b=lkjmcpPr7sueLsu7Mf8xtEuMMB7nRFXIfXFidKEvmCV1RasWhv3Mla/cvBDbGiO43r6c
	 6eaUPQNWkKe9QfA4VWTlUArOp5sg7nOL26qXIP0M6ECKKOYAry2/KuuclTRIuTI4okSeA
	 ysK8x/Rm8OYAR/TLTMgkk/1Tht0jTOYx31dusUFoxj4QivND9z2zIzzVxqnqmqTfzs2CO
	 lmWiD0zdcqB93/3FMhCQ0z1Ls+ieKE6zFYKb3rvNq3XEQzbFgybIJdZrEuc9rmJO6QVVO
	 CBMHbfmOwkbE5LhhlRSeHPteI5gwS8V8terznTZLFKhSiVlqtd39qbl4GFr2xDXriJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796984864;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=YsTZp2ucExa3Ad1S0aSGjF7JJspShkwdNVMjdn9WUEI=;
	b=d4VTQvd7+Esvqd8D7xB3jJnxxHybvsIXyu9A3OmWR7wV9Zxsi+3UaxyYqzgFWSIoNdD3
	 yFsqUcrBPSXDTNeIIWzi9HZAqw2tiIVHHDLlfOTWpI7HSYXWSJRzKDFnFfghiI4P5Eh8I
	 3kLooB4qrGsK1kLmJQ1L8Oyb22zZ8kR3cBaZ40gQ87WwuWRAj5DUcNEXmcWUa9rHhWOuu
	 TguAweZG7uAt9Pbj3s4q8TT3ey914whwhxlvLhbFZ9s7BYpUNzpPrbhzjtXQjf2tuR29p
	 TTAEADpfGIJdE7YPwKHGXPnKVvWaTq/Uk81C+VBF+tBJz6lf7RPh/maopmmYSkctFqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=f6ud6Tz+;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XvRJut4z;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BE73606A336
	for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 10:27:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BE73606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=f6ud6Tz+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XvRJut4z
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pSQn2956572
	for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 10:27:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	YsTZp2ucExa3Ad1S0aSGjF7JJspShkwdNVMjdn9WUEI=; b=f6ud6Tz+eKoDd+dX
	GG5NcsrNFeAG0fszCKjvlChRen07S3jGGgeiF11VB4Edw+7dredk/EgUUG83hBLI
	sgcdzcJaarka9KYvPAIqN/IjARsg0HAh6Wb2xbv9bweooouJF9RKYLHYooTO2u6w
	hhviv2mvdwa35bWiWXGLspAsN6JB7T51fSM13/t3t+sg/GeF6fIom6ojyXE7beA3
	4OScPZFxgf14T/YE5dhPgfYRmkCGdYOofDF5VGdepp2/DgbkxbyJh6K9itfsfVUQ
	OrriOhmRVPijOOLzk1knk9/4febyER11HoBt+xDZ4wnASwrMkw9GJOEJJ+DdLPCL
	Wxthzw==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg3hw2jqu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 10:27:42 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55ba5fccc4aso17997181cf.2
        for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 02:27:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796984862; x=1797589662; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YsTZp2ucExa3Ad1S0aSGjF7JJspShkwdNVMjdn9WUEI=;
        b=XvRJut4zolFzFLDL2mApNF+93WqjPYky2DNJOOKbgedesF1jWTWJxsH2lRnI6GhA81
         UTFyc2Jy1vYwVA0OtShorvQwVuDEjYAZxJL+NLkVvCRp9viv84tIvkB6RuDIojFReBHZ
         ofIjruU5+dI5r7tWKeRbmkVNr1MjUHl9xABN9UZXrARO3UXihPijlZQPt5ybF3tgEneD
         bef1X7pYFwES9NjYTnF/nqIiN2JEl96JApz75RPw24H1gggj9IBb9vH5Ao6a8dmyhs2k
         XNd4b+fAbDN614PiHqo7Xmm2VyKKZGLPJl4G5tl7F4Q0mRRLWjYaewr2MR0T+/9cyE4V
         m6Gg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796984862; x=1797589662;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YsTZp2ucExa3Ad1S0aSGjF7JJspShkwdNVMjdn9WUEI=;
        b=X+zrdQgXVGDAyMoi2SFKX9gg9dPvNsIcfpIZyGBS6BVtMQW/qL7p0bevSu63wAglIs
         u00NNa+Gh0lIt+PTO84JjztgBLrBmVcykxr5Ntr5T3ICRWt5TrNvqBxS3cj92hHww6uf
         Y7gFQ+w8oeUqybCh4vZqBIB8rk7GMgZYvR1E1B/LC4xbtXsNQLx83hyFDLXwfwNmsKuG
         LowZHiyZrwjnsoioCyh+oigypXN1RTRgbtmvqHsTErcyvXZcHPfkaWikfS1W1PWRvgoQ
         Gg6vecZNqDIg/JkChJwEHAvRxrlxat2kBgATCnvr0nNMEOvzw+xqgN0W+pBUitzlftRN
         7oYg==
X-Forwarded-Encrypted: i=1; AL+hErGpq77zO9yp4SK2FjivfECZYhq7fSm8AN1KRqh/cIYmvgR0qgOp7z+TMvmLNl7nyjUvZ8Y=@vger.kernel.org
X-Gm-Message-State: APuU4Z8/ZJFSsBZSMEQu5icx7Ra/Nrx5VnqBeeQpjoP8GES7Gvg4o6is
	PjWlcA2osQHtwWtBd2OgCCIbyP3toW9q4W0mxT+LH6i6mQGIF7cAl3Ccj3rWnyCuK3A5YJkvutr
	/2gEfcm/gjjElg172aHrGfVVqg1NlcajWj34LZVk4ejlT6Q+9k5cmKmM=
X-Gm-Gg: AZFdTZemQ59n3rMckEuf7C0aMMu8LbSt0Aq64M5LSpMdD4sp85tEckmauwb0AS/C+un
	etZILVwdcMsua6IoHVdfm7hvv9Ibr4vD1tkSDazZimUQ8ERxJsJZXx6UbrcOLACmWKscZcglKy9
	x72huGRRCIZIOxMsof6fq2gkhEVarGgLjgA6X2JyYmU+YSy7vTZ/JKVBsHq2S6v4/YL5o1DnaWY
	LzrKxHp51maDIXvsoVMeQAiOsbg9irtB4DnC6zufWrnh1WNK0J/OK8ir0GBjazmU1MQ8DEiO4RW
	5lBapCQlb8vGPS2wp4LdzW8KhAmf1iCSPgxt8uKzGYSlZ8YGUCunYkOgUwA/2xfw3EtdL5DnO04
	JY3lz77sn5cF9GMtywng4QIVx+b+re8jYWdIknEfnV6RulbiqUaJ1O5F+ahp8Zuk=
X-Received: by 2002:ac8:5f89:0:b0:533:340e:7483 with SMTP id d75a77b69052e-55e98fa6422mr38351091cf.5.1796984862338;
        Fri, 11 Dec 2026 02:27:42 -0800 (PST)
X-Received: by 2002:ac8:5f89:0:b0:533:340e:7483 with SMTP id d75a77b69052e-55e98fa6422mr38350901cf.5.1796984861862;
        Fri, 11 Dec 2026 02:27:41 -0800 (PST)
Received: from localhost ([130.25.105.85])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28ad69fesm29398465e9.2.2026.12.11.02.27.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 02:27:41 -0800 (PST)
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 11:27:25 +0100
Subject: [PATCH net-next v15 1/5] net: stmmac: selftests: Prevent RXC from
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
Message-Id: <20261211-stmmac-rx-mb-v15-1-ab1c157583c7@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0MSBTYWx0ZWRfX4NcpmZygRdl4
 2MlbGSLIWgYbufazqT5tBcioo6rFqjHts5KnvTaJJQ9SYQa4jHthHGR2ZMEDNEHMLfORkuV+IQ7
 jnzB/mqQuwX1b0maOwkJUfGGGRmyS+9rSENASNLYPbji4XJ9xrHll8eqbH//4HpyqsQM6MaDGzK
 MGRsNZAIxlOLHiHa9XC0x/zdJCegq45p5r0i70e4loGOQImwnMZ630t6wdhNwsfkGcmIQ/8oSED
 eRAln2DgGrfxGa00z2qpji5pLv2LXJWEb4xKDekXjxTtXQUU/bGA65IzNkG2NvEofonHDSwg0bs
 rPexGAXdqrlZFhIEnydY5UDNj6oGoNEp8+dQWf6eeUfx0b2b4UP4cLZ7d1/4G2MHXuShlLFpxwb
 2Uw4MRj6QFW4ZEnJ3+XhA9TSJ8ktdbzqHK3s7DeRl2mj6coRoEcPMoXpErYsUsUzFTNLCEWh055
 XvZPaj/pp0k/X6Qs9Eg==
X-Authority-Analysis: v=2.4 cv=ecCo7LEH c=1 sm=1 tr=0 ts=6b1bd01f cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=RcFDq6c+avmIvxkL9iwlxA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=P-IC7800AAAA:8 a=1RTuLK3dAAAA:8 a=EUspDBNiAAAA:8 a=n0w8uDsaLExeM0EjpvwA:9
 a=QEXdDO2ut3YA:10 a=a_PwQJl-kcHnX1M80qC6:22 a=d3PnA9EDa4IxuAV0gXij:22
 a=kRpfLKi8w9umh8uBmg1i:22
X-Proofpoint-ORIG-GUID: TAHrP_wDZ3-GAJZJkAa0cNGKlnfc5qay
X-Proofpoint-GUID: TAHrP_wDZ3-GAJZJkAa0cNGKlnfc5qay
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0MSBTYWx0ZWRfX2jVhdxPO1Afz
 vFV3LMQ1bGBTqDtwfHNxGjC3ThhRg5zXO8rhjDyCEW2epT1Evc2gifkFYw9ESyQjO+Ze2GWOK4T
 fD/VVy23R5g3JRhqciVG7TBYnrDz9VI=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 bulkscore=0 clxscore=1015 spamscore=0
 malwarescore=0 priorityscore=1501 phishscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110041

From: Maxime Chevallier <maxime.chevallier@bootlin.com>

RXC is critical to the RX path and some register banks in stmmac, so
it is blocked from being disabled in LPI when we know we're going
to need that clock.

During selftests, we're in MAC loopback so the PHY may enter LPI and
stop its RXC. This will prevent the RX path from properly receiving
the looped-back packets, hence failing the selftests.

This happens whenever the phylink config attribute
'eee_rx_clk_stop_enable' is set, e.g. on CONFIG_VLAN_8021Q=n builds
on platforms without STMMAC_FLAG_RX_CLK_RUNS_IN_LPI.

Fixes: 091810dbded9 ("net: stmmac: Introduce selftests support")
Signed-off-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
Signed-off-by: Peilin He <he.peilin@zte.com.cn>
Signed-off-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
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

