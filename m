Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796381116;
	b=zGyc3rO1XapCs32kvnTITY2X0YhPygkAy1ERGA/IqTABG95hKWbkO8aLQSEv3+2P0lst
	 +YTEm4V03Dw2phOXATAE3jVI2yhiy21AwTYJY8GUGUj44XSfnxVNCSHS8HJzgCswEcYHe
	 jFUxzZKOv5ZXqDlH6Um24qbG/Jj3q4QejFFAIjEWS8ecP+z18IDb5K1a174ffrQxG3jiL
	 xpIOYW3aJZ98AtLu49RoroEqXPQqax0JTn0kE0zr6ui4FjLSSvYxKbmXIGJEfTgjyFhVB
	 H5qYfB0ArH4gY5ZQdqc2muQvbD99YoMCazloe40ceaCqHubAuyAzql6sxa221T20bYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381116;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=5bA2dLmzqgo3bDop9DwrX5y7CzbVAF3y/Ym4vkMUybI=;
	b=0yYes1iA22OrktpGw83MOfVYBPGXKBtq2fkF7lQ1TSfKlRfbXKvx0f/sHwTLq7JoqSH3
	 yqwGqXfbdD44bOVxO4+nrSsIjoQYeNScCGDxT7rgD6I9QHOr8Vjb2kdGdFNgupzi2CluI
	 Q3X8dmsrQsAiXISyOV9Zi4k5WBKOVXAB7TBmUYqj+CxwREjT3yhQkdfncWKFEyUfhvHfp
	 Xe/1/LLAtXZ41w5V/KrB+iNJQvKtuE8yLxgndGeUm9aFcGMgs2pU/MHArpoxrAVAt0ezc
	 OJCQ1d80mGVg5bSLUv6DlIyuIhVVQOGbfl11Lm3YVPLQqP5K8LJ7Iy837k36947zjUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jy8mI2I5;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=A5gW6q3c;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45B49606A689
	for <bpf@vger.kernel.org>; Fri,  4 Dec 2026 10:45:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45B49606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jy8mI2I5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=A5gW6q3c
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B45GIOJ2911628
	for <bpf@vger.kernel.org>; Fri, 4 Dec 2026 10:45:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	5bA2dLmzqgo3bDop9DwrX5y7CzbVAF3y/Ym4vkMUybI=; b=jy8mI2I5b0udjshe
	/wVsnso3vQXRO71OGC/txGsHg+oph9+Jxxs4ZOBpBugfw/G2ZNsLGi5DI9E/SWjx
	L9CENYsjr4L5gp+alamctKZ4DzAca3Rhx4SBTcUUJrVDwY6b8+mEPYyNOl7a4EX4
	8JxhWEPTUU6lA1mHbCuPZPftIz0Xrwkjgf/CSwgsCKKzHNZi6/YIVZTUUEawBcGu
	FWrVflB9UtqM5CR19yFPVXltj6wRN+eOPgGPQn3iGRthOJZmtGzVIX0extxr+jfZ
	ujGkTTcR1VskGFYcTHvNd9jqea4Vjdj7ei7hl+Mh6hKBA0GogRnQEwDMtAuxfwaY
	sWAq0Q==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7qrxxf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <bpf@vger.kernel.org>; Fri, 04 Dec 2026 10:45:15 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-934963b2bc0so128366685a.3
        for <bpf@vger.kernel.org>; Fri, 04 Dec 2026 02:45:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796381114; x=1796985914; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5bA2dLmzqgo3bDop9DwrX5y7CzbVAF3y/Ym4vkMUybI=;
        b=A5gW6q3c3MusIbYcGVMRT4WXEp7AAX0UQ+xmVeL7vmOwUg3JlQ4UtxYHdsbx+/wyH5
         0QWtWnAQIYQFCOQFqthHtCUzakg7H0uCFUJ4gYkLOHIRtaoVlsfrmpJMtYg5tzeeJWuP
         RM+mDmFnpQnpYVhLh/A+0r3bNMLQKNtX3prUJyoJX20GCYrT73NCBNDbF1eOrwcLy43u
         Mlanhzkdol7j4njWdEwI+s68KG7dpZ3p510pmoKlTIj/Pg6wCEzDli7t1gCI3jmJiIix
         7Q0LK6NnsWilfdmK2vhhyzWTIZ3IPBYST7j+vWo57xbZAnXbSq/U2wduSrS9Kriy/aUB
         WN9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796381114; x=1796985914;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5bA2dLmzqgo3bDop9DwrX5y7CzbVAF3y/Ym4vkMUybI=;
        b=fe5EhQ2PxxFvI+1SgkWJ9/axdBWsozXRrIYvoFKCAPhwhMRwAA7W4cO764oh4esSoL
         qntKGZk8vYN9Mg7PQyNmhR//rje2v2d6TIkURgmC1eKXHSN2RcAeVmTcG9b30JEZaVT4
         IgmULNFDCUKfpnBos45iD7iNDesEhK0/nr8J4rrV0ZYcKYHiD/5IfYPoqKHx/9P8HvKQ
         fNTeeMUPniFAy8CykW4fpbZ248TTT9vdIc2w6q2Ymec8ET5kQ8Qqtt/RvBcrsoINdlai
         3YvxXTQDt3kn0+GyC5P0H3UEhVr8yI0wZLk8taWusyYPYvwgLseHxvLbzyN4HnfrLAX1
         Q7jQ==
X-Forwarded-Encrypted: i=1; AL+hErGe7Tbcrbsfo0EmH6eKd/TMAaupXMCmIBw64xhH7tUnT5alur88HJivPI8+O6L+hApM0Yk=@vger.kernel.org
X-Gm-Message-State: APuU4Z8wWaJX4wg7B6ZzxH+1otyua09owp2Fv0b5/HIjIOkjtbZMVF8p
	43AReSzeMmaXdvGQugGZXtNK5KUn04sqEcV4/dBJ4BNM87W1VPMCoL8zhTzK/XFtsYbvQYAfmk9
	2tQ9j5fHDbVjqkFDBsJTAYnvCphFxQoku/yVq1oaaVi2E4VrFx5X/Ibw=
X-Gm-Gg: AZFdTZcKIJ2qRZ/iLSrqhdcWHP38wQwGrPAhwgt4dRJ8GqU7zCPkbriG0tspYpsGpo5
	gdaArh0X+kckdsMB5gVw6JhoH1rAKj+IWYpZWj7rK9S3VhQhKM0rhwQUqDAQKAtrT+zD/tvtrRH
	Axjr5CgXEbATVTSEL9MR/Q54u2C6aO6pgVWznAmVn/7l+2WFgYaFinryPNm5JuYLhFMi7L2hw9Z
	UqbQrTheR4a7dR0KfMxOumKBmPpLcQDT6GRthYEaSpcqTMOBYvixxH4ceuB7s6wgYK31LbdsoAY
	mEzw5rguJDelITPQ3DYeyvq9IReGGk40MdxkSDX/lunuPx3NAYj43orLqCoMXLGEiLGShmqEXEH
	JJD50AKIdvWe1GrBb1vv96uVxNFqJi3Kc6WpEGtgHcYFQAcVhDJVXqLEpv2s1c1I=
X-Received: by 2002:a05:620a:4503:b0:93f:2eaf:64cd with SMTP id af79cd13be357-94a82e06d1emr203213985a.50.1796381114100;
        Fri, 04 Dec 2026 02:45:14 -0800 (PST)
X-Received: by 2002:a05:620a:4503:b0:93f:2eaf:64cd with SMTP id af79cd13be357-94a82e06d1emr203208185a.50.1796381113619;
        Fri, 04 Dec 2026 02:45:13 -0800 (PST)
Received: from localhost ([130.25.105.85])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbeb6fb7casm27451495e9.4.2026.12.04.02.45.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 02:45:12 -0800 (PST)
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Date: Fri, 04 Dec 2026 11:44:47 +0100
Subject: [PATCH net-next v14 4/5] net: xdp: add __xdp_return_buff() helper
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
Message-Id: <20261204-stmmac-rx-mb-v14-4-5506796fd39e@oss.qualcomm.com>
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
        bpf@vger.kernel.org,
        Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Authority-Analysis: v=2.4 cv=Ne9zRGD4 c=1 sm=1 tr=0 ts=6b1299bb cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=RcFDq6c+avmIvxkL9iwlxA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=EPvaxb3vtNQ3FCvCQEgA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA0MiBTYWx0ZWRfXySlEiLc+3YQ8
 dnLyfj0MElOooNp9Kx+l+941BE9nLRO9rTEA1E1klZO0ygFs1zMXfWErfJj8wa/dr84e2ZIjhu6
 Y2vF/JpJgtf4L39mDmH51YYp26eXYJ5sgIqqdRi/hZIwkPpk6lGLlTHKe5BmOPQqpUmuZYCyPUP
 w9W11dleQeCO0uAGUqBQfWwZeF+k8jkNalzMf8QmtbW6D3G2o3VLZDHwIQGYip9IG0NT3Xsi+IS
 o3v6ccIPkEAm7nAmXLRGqbaRq46Vmi1DD7+GoI6nrU0nOsiaTrd1G3wacqUESN3lQz07W7SLHgo
 bZc5MF9crWiso+402GVnQYyg4v4Vmgu5xF5AdntHco06/2qqw+WfnVZFToAjoFEQc8ogW4nSAZe
 WClKyOszqthdiLf/v9UO2qlMK3vB8Szb8GgeLhAaiwFJOgCYTnKaxWt3EqXPNJM7UnxPlwXbIMF
 vFtRxCG0XZXnZ3a9zaA==
X-Proofpoint-ORIG-GUID: enUlFd3KDB1WGiVAjHngvaTccz8V3dJ-
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA0MiBTYWx0ZWRfXyIi+sjr8+L56
 qIGMSMJ/ISVFl46wYQVRI66v5vXwzfDzhgTFEnrRhTwVNaWJ+m3tZ2bIL0ZB0FfZPAHJVDR7vvp
 7aWIzET5XnLC33hHEtL2r1B4Y2mpG1Y=
X-Proofpoint-GUID: enUlFd3KDB1WGiVAjHngvaTccz8V3dJ-
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 priorityscore=1501 phishscore=0 lowpriorityscore=0
 impostorscore=0 suspectscore=0 malwarescore=0 clxscore=1015 adultscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612040042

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

