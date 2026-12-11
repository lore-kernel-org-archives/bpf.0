Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796984870;
	b=41NY/rd+gxdTJ+eqYHTnDC74vrDarqcxpIOKWe5401aLHOp4ftXs2PBv9BcSL2pNOHyn
	 eoOh8N48kIinq1RF78kfpB9s974aYDPXpGTuMmmYJSrKJojlaPcBJCzSPkBCc6QykckzS
	 pz+VBmzsyJ4awjpNMje2jdsdqUUu1Irood9GTw8faEQFABlWNAEJyjybFGEvJyaabHoGg
	 1dBnadJmJonsvktkPEyBaZ23dmJRSgmjfNONVLgHR00BhRkNZ/yjer7ia/3SaUu+AYOhz
	 IL05VwgarjWCk421EfNb5i2CbPe0MN3XPvcR1e/tjO6APdD5CMnEP2oxxnvf7tHRv/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796984870;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=5bA2dLmzqgo3bDop9DwrX5y7CzbVAF3y/Ym4vkMUybI=;
	b=IoIiulePf7CHtlX7aUB2OZQ7htc1k1nvhGk+cwB4SwlUUmA0TDvm4GuVwwTzTRa4R0Cg
	 wN2eJLCPmSOs2uCnXw4pCqwdHbH61M0GQ7Mr9gE5P+oW40Iy5mxowb7cjWogOamYOgnoZ
	 ezRQ0e2sU1q6cuUb1kILJP2ts9AChz/kYbEclVwopPyT1WdTdNwz4gqtMpnZAGHi5UIzc
	 ldFkubQARdFrfDIer8+Z+1JXCcGw/8KsxBhVyz5IOgfnTW8eUxrd+Nktf9uZfmueYCl7H
	 CB6m5MY1eQwEWE9xzEozW/fdE2kdFsG76KNZ5vufwXTm8H4qdXbBEzWS31YeEONQq6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mZJGlPQe;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=N17fwYmj;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 440CE606A330
	for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 10:27:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 440CE606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mZJGlPQe;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=N17fwYmj
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8qD2L3115250
	for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 10:27:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	5bA2dLmzqgo3bDop9DwrX5y7CzbVAF3y/Ym4vkMUybI=; b=mZJGlPQe8g/S1GKp
	QxUtiglmRqxc6kloVrmKxwzEOg6/SWHQiVRE6Ui1BcRHDJQ+WTNgbmaR8QUKe8dS
	AXONDodO/f8OWd0D2Gk7xCLKjHfB0sTP31ZmJ1mRqmmeSlSLnAsf+Hx0wKccbqYr
	uSnz8bl3aPK3NU6sNxDFGy99mXBCdegOO1GuuW9JARKTY6XMBBsjUb5/0luZyzsB
	nO/EarL/FTmg8lt/IXQZva8OumVMq62V5jENH7HX+zvLUfuwtxMnLwyxuSi/96Bz
	gu3jnt5HPkAHRF64bQIizoGHHGl9DmzpToRAieAe+bIc1PExWqPdMFu5iNdQWrpR
	CNcaeQ==
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com [209.85.219.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg3htjkne-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 10:27:48 +0000 (GMT)
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-92179251e32so8217806d6.1
        for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 02:27:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796984867; x=1797589667; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5bA2dLmzqgo3bDop9DwrX5y7CzbVAF3y/Ym4vkMUybI=;
        b=N17fwYmjIZmttyCYBFLvGKaztWOgxlkYWuJeeoqVw+270ejInP7koe5tIXBT435++J
         bwj5PseoCS/ihV/6FhopPHdEbBgmo0d92UNlej/ugPr1NbMJuhyBkVNhIfDIfYERTFS4
         KQhUSQIQCm1EixxMzbEYef/Re6pGKPrMWj9bkzmuLLFKccGY6oOADJIZferjNuz3xrC6
         kMml1phnBwmWCpK1ncUnWzLdGVVY6vhK3OVg1QAfdvE/gB2xP0CzWnXgCPIV7B0EK/U6
         BaS4SSl0Oe8EzdSE1YZBbSAIFV8g2dtyTPdt3ICBALLQaXKbYMufMmSL7dMjijYz/vuQ
         o8oA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796984867; x=1797589667;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5bA2dLmzqgo3bDop9DwrX5y7CzbVAF3y/Ym4vkMUybI=;
        b=rW7pg4y85kAYgSmCh/L6AgUf0Q4X+cWb99hrnUaDwW56l/9NTe0tpsvQqAhSSNdbl2
         PE5tK2cB2YCHJLqabscjrA32aKGL7+buyoJUYtFxcUKlKRiwywUYxPh0+4pBj5KcDAXS
         7vvT7LveVmG3zZ05pmr6z2JGWScppbES3W8z//tUGc5VNrzJ3cTZA5lyVURR6iIbUseg
         BxOToUM/vomLNQbJ7d6aykyBzWUwN4C6GixyKM+VTvKpMoyPtBYCywisT7HpFDOpI53N
         cDZEKTtDCXQAtrfppy4W1uKSRcZ7HYj9AQSiIKwtzi4ARf2q/fN33FU/SpKnn8tFLrHV
         6KKA==
X-Forwarded-Encrypted: i=1; AL+hErEOPWSmD2p+8EKRoGqwR/ntr+sa4PZ0kOky1l3vFFt88E3gbKoT0hsmTAVu6oR8D7ISDWM=@vger.kernel.org
X-Gm-Message-State: APuU4Z9MpWHYshwgj6f/QfysTfldvtTF5EjxegIkTTHYWKAWyBZk36d3
	sGFc9LIBhjUwfb01hppNhTiMJRPn6qKloSg2Evy2tVCwQuHuDiEYXPxO63v37bA+zKZMH70fujA
	58Zxec4kJnp0ijzh8/ddjolrZ8ab8uJu8oBRolsSNDduj7qjKbS1c1i0=
X-Gm-Gg: AZFdTZc/oei77a/ig75xnXZwWoUMLjb4wDiVBboXegCU7bf4nHpOZe2Tz9YI80lJpqZ
	XIb15kdGfDbry0E8TbU26V+i+HQ2qDmRo8ZVz2FWwBxAOQNxlYCWWBtDuKybHhwrO9+5gDHfKxU
	w43TEVquzPIs9xaYkJhpU+5PksYOKtoSDg1vStWdShPMSooQC+IRIgHZqas2tuqHg3olUgV7//h
	ipaHGv137072XF7Szxl9D7A3x0qMcUak58Ay3lMpw5d1O1s+V/edBSQ+ZTwuSr7AY7UYqbbJpsq
	AyLaCSdtGdIlbHMRXt3hju2CWxWUq3f2bAGBmTWHNqc+bQH2LedJ6zbttdKtlZ8Xx7p12K8QvsK
	+F7nNjxSd44OysDwBD40OVkSxCm8ziFyJnowMt6uM4LaKsBN4jX+jBdsBif1RODI=
X-Received: by 2002:ac8:5a54:0:b0:55a:5056:d3c1 with SMTP id d75a77b69052e-55e990ee94dmr42050251cf.13.1796984867406;
        Fri, 11 Dec 2026 02:27:47 -0800 (PST)
X-Received: by 2002:ac8:5a54:0:b0:55a:5056:d3c1 with SMTP id d75a77b69052e-55e990ee94dmr42049901cf.13.1796984866820;
        Fri, 11 Dec 2026 02:27:46 -0800 (PST)
Received: from localhost ([130.25.105.85])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e341e7ab52sm4852293f8f.28.2026.12.11.02.27.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 02:27:45 -0800 (PST)
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 11:27:28 +0100
Subject: [PATCH net-next v15 4/5] net: xdp: add __xdp_return_buff() helper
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
Message-Id: <20261211-stmmac-rx-mb-v15-4-ab1c157583c7@oss.qualcomm.com>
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
        bpf@vger.kernel.org,
        Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0MSBTYWx0ZWRfXwzg83hDQOAio
 ZpFJO/o2oXqTWLiuSwbTQUkYXrWNmO2e4wmyLvx/dcfafz+1swQkSVMAhiTzo+DBcSt4kpfeGsO
 GfDuXla/KdYkJAo/ZuxbgODdplXFji76m7f3UBWX0r5R0+ijGBKLyAjPQWzXBxjesM0JEkTWJXH
 mY8JuO8Mhd0AA5MC6UB5M+J47JBDQ3ATFvreEvuMl+OjMupWqzU+aS8u1AA53z1x6aTXKWozGK2
 OP5RaexPkaLXm/Z+LQTe2lL6aFutRcj7qqVQXp9zQWOr5sTNlrqnzQwfVdF9Yfa7gjiIoR7lRvv
 nqk12pQi+A/x18owmxAiMlEtupj+DYRDQiSmf39Eh39EPULSlSc4+b0AfcLvhApAhwh3oLDknho
 xNU+h5Z1+9HVqFCq0jfKkmx9YKcUAVeXtqFaZtEeNX/KhuJVkkPJvokz4TzW4EEYUMO9L4PnIAG
 cK5K1L19/UBhcTfbZ2Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0MSBTYWx0ZWRfX7PvAvCuimrxQ
 XvSutB9p00Rk+gMNa2weqaWFFzl/QoXV2TpJbHHdTow6t4pvejRWxyu3pdS2sGER2RB+NAPdMp8
 PXIXuajHTgiWXaPBmT0WRewF6Gt58zE=
X-Proofpoint-ORIG-GUID: cqhsvIrBM2WySml9EGWPOfydFytYhyhq
X-Proofpoint-GUID: cqhsvIrBM2WySml9EGWPOfydFytYhyhq
X-Authority-Analysis: v=2.4 cv=F+HC5ahN c=1 sm=1 tr=0 ts=6b1bd024 cx=c_pps
 a=oc9J++0uMp73DTRD5QyR2A==:117 a=RcFDq6c+avmIvxkL9iwlxA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=EPvaxb3vtNQ3FCvCQEgA:9 a=QEXdDO2ut3YA:10
 a=iYH6xdkBrDN1Jqds4HTS:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 priorityscore=1501 spamscore=0 impostorscore=0
 phishscore=0 adultscore=0 bulkscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110041

xdp_return_buff() always releases the fragments and the head with
napi_direct = true, which is only valid when the caller runs in the NAPI
context that owns the page pool. Drivers also need to release an
xdp_buff while tearing down or resetting a queue, where NAPI is not
running and direct recycling must be disabled.

Split the implementation into __xdp_return_buff(), which takes the
napi_direct argument and is exported for drivers, and keep
xdp_return_buff() as an inline wrapper that passes true, preserving the
behavior of the existing callers.

This lets stmmac use the common helper with napi_direct = false on the
teardown paths.

Signed-off-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
---
 include/net/xdp.h | 7 ++++++-
 net/core/xdp.c    | 9 +++++----
 2 files changed, 11 insertions(+), 5 deletions(-)

diff --git a/include/net/xdp.h b/include/net/xdp.h
index 02289028044c..f0946500c487 100644
--- a/include/net/xdp.h
+++ b/include/net/xdp.h
@@ -457,7 +457,12 @@ void __xdp_return(netmem_ref netmem, enum xdp_mem_type mem_type,
 		  bool napi_direct, struct xdp_buff *xdp);
 void xdp_return_frame(struct xdp_frame *xdpf);
 void xdp_return_frame_rx_napi(struct xdp_frame *xdpf);
-void xdp_return_buff(struct xdp_buff *xdp);
+void __xdp_return_buff(struct xdp_buff *xdp, bool napi_direct);
+static inline void xdp_return_buff(struct xdp_buff *xdp)
+{
+	__xdp_return_buff(xdp, true);
+}
+
 void xdp_return_frame_bulk(struct xdp_frame *xdpf,
 			   struct xdp_frame_bulk *bq);
 
diff --git a/net/core/xdp.c b/net/core/xdp.c
index 055931263413..f35ae7e118f5 100644
--- a/net/core/xdp.c
+++ b/net/core/xdp.c
@@ -546,7 +546,7 @@ void xdp_return_frag(netmem_ref netmem, const struct xdp_buff *xdp)
 }
 EXPORT_SYMBOL_GPL(xdp_return_frag);
 
-void xdp_return_buff(struct xdp_buff *xdp)
+void __xdp_return_buff(struct xdp_buff *xdp, bool napi_direct)
 {
 	struct skb_shared_info *sinfo;
 
@@ -556,12 +556,13 @@ void xdp_return_buff(struct xdp_buff *xdp)
 	sinfo = xdp_get_shared_info_from_buff(xdp);
 	for (u32 i = 0; i < sinfo->nr_frags; i++)
 		__xdp_return(skb_frag_netmem(&sinfo->frags[i]),
-			     xdp->rxq->mem.type, true, xdp);
+			     xdp->rxq->mem.type, napi_direct, xdp);
 
 out:
-	__xdp_return(virt_to_netmem(xdp->data), xdp->rxq->mem.type, true, xdp);
+	__xdp_return(virt_to_netmem(xdp->data), xdp->rxq->mem.type,
+		     napi_direct, xdp);
 }
-EXPORT_SYMBOL_GPL(xdp_return_buff);
+EXPORT_SYMBOL_GPL(__xdp_return_buff);
 
 void xdp_attachment_setup(struct xdp_attachment_info *info,
 			  struct netdev_bpf *bpf)

-- 
2.56.1

