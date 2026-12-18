Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588356;
	b=wTPN9a2mlI11ghpPtXhGx5Xthrac9V0SRqwcqvsuw9eeylhcqQkZm8PB6pT3hNEs3P9K
	 gEdkPxog9DUoCZANFF1+qhCSruaf81OynC3SXlg/Hf6IbTQgNo1mZjDzJjpedjK/S784A
	 /LWgos4dSdyTzfVlrox6pAqu0S2R4MFOUJLr6FfYAH28I3x+e8hb5rGrqrBrooBlR+uMB
	 11SfKd7kezKtILvc7TP3TK1bvDFcqRlfRqhDk7tj0SnApnmWRCSSqvGxJDidfmqcB++zJ
	 Bpt31qXVm17BTUryJMTk8ARt7Yef9GQeWMlO0zz0ig4Pm4KObAIx0ThO+k9ZijcS9xQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588356;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=LcXgkVjXe5pRR9uegUBKU7BoGXKAAaQ0UeLg9KXdiD8=;
	b=cQ5oB7LHuTeCnqGwS5ZIxZ32JmDyc4+4ABIdgAcHETDcea1CkCwwk7utSlZ1XSfBFWhW
	 9TJ0YS1Y8lsggNSMHoQRnp8vNL6mJ/ko2FNeFNcU30FIKnhC7rCdq28VyE9XYKrZTMwh5
	 9SPCVrRund9ybixgW2hQhVlEu4o/auDIItYim4LP2dw71W0l2lFg34FwfH8Fm2fabbVIH
	 uIqciPRDTIPvSALakE6NUgxs5P3Srqyz+BLGBg/RpEFNJj7QPbyqi793JMDYVnrvW1GKf
	 nBSjfQ/4AJNAbnFwKX70TbwufyWVmETiVe69L3gzGoi4IDFJ6b0Om8xy38DNyHHecDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WNUPCvKh;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iCiLfU98;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97976606A337
	for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 10:05:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97976606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WNUPCvKh;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iCiLfU98
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7PtPt2852081
	for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 10:05:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	LcXgkVjXe5pRR9uegUBKU7BoGXKAAaQ0UeLg9KXdiD8=; b=WNUPCvKhHt2pDnqm
	24dJ7mYFewuSjsaFtoXOzix3hdKA8NdKMjsPG0qkImonfKzPL1Uony6icX876lNP
	L/82KbPkA7dTnEz/po8X54IRNJnY3fsB4KMHHZ9LpmmnZojRT1wAkl/8vLU7/WeQ
	o6lMIvpt5uE/fIW3laX7kaBj6/4mZIeemc0/YwPMKtdQ41MueeULkQO+GFXkYUL4
	Ri6XDzvtbDeeB0z0JKbJxidib7iUIvRpwNjuLttoqVEBxPIcQEBL2fa5Tnp2zM49
	VtX60vWVq3LpUmz3ZTzKxQQCpvjYEdZx7k/f1FUZlo12h6chI1e5DF/k2H6m+L/f
	bFfxFA==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfb8vfu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 10:05:53 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94b075c37beso441887985a.1
        for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 02:05:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797588353; x=1798193153; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LcXgkVjXe5pRR9uegUBKU7BoGXKAAaQ0UeLg9KXdiD8=;
        b=iCiLfU98C/rEmSALb1As+1MPQrEMUd7kZvYffBV7gr7fDMhsAQNAW+rmxsdhlLALfF
         Wj12nw4L9r6eIIeHmDAsqNMjkBXwsntMF8l8UJFUOSFExUP7JRqmmJf7zGQyGPsVfzMV
         MJeOgBsz9BEdky45rf0+F9vCFIHt0iAPTYSN3Abm3ngf6VR7zZHN+lfHNy7Pl5CXogO5
         i6vcEW9j12pUeuYX0DFPVKemLeGEwc4KxS/ekVTdrLK8Vw/KiKfYT4Dff4rUGEFH2gtW
         Ce3t2IJdX9NMdBn2S3rBwsHq7S+2CZ46n/nX6l3OGh11CagzRYL04UDbp5J5TN+DNFnY
         ji7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797588353; x=1798193153;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LcXgkVjXe5pRR9uegUBKU7BoGXKAAaQ0UeLg9KXdiD8=;
        b=Wd3roXeoQkk/94v6R8phmYns/dbiPRnYxFMIsKfJnDM+P1SdDMoHK0AhcTh+1Ntvjo
         CBA/b/9g53YAC3mYjEvoXNx+UdR5oJkrjZoeSSLPuex+qy9XuDt26byHoYl94ZEXxD0o
         8uQgNAneHh2xWqgg/zdoNyCGlObkWI7PBAF1TQIKCaoFLCMqoluHFnfWYq0Fpz+JaEKp
         kiM253rWuRBiqh/cDNOZoHZvBfTsUcpjY4JK1+P3xHdFtwh3P3vdGjCAtFA94I1foTv2
         NN6+2DerFmI2Iju6hWbXJzVZn6fzK5PA2jQrBLdu3GbmCSgEqazlNGm3kcmAWZ8rYx01
         GIyA==
X-Forwarded-Encrypted: i=1; AL+hErHMkP/h+nVPWRj8zgwhQMAAdbUWTbqDswPJjWD8eUrsv6facWh/1Ky6LK5GE/jAo6Hu5NI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHyxtMUkbQWpu7KjrIZhu16f/I9iIk/DkkqjnskbzXr9+MzRgcG
	wRBn6DYr5GTlbgEs5iNoXkguK5vP+VdbCtXzFOytWoUKauZ/mNKPKjEsEfVprMb1Gqw86z7s80x
	K4FoHQZe5Q7WyzBqRWEltIBX7PFcm1lzSSzevpI+KJk6pTVEsWAvlr0U=
X-Gm-Gg: AZFdTZfsJeFaNp8JZzw/VKnyBH/GvaQvWm/ZSxe3wXcocjZfjxwkC3glPHvzH8nQcAl
	AC+MNt9ekYH6Q7ry9lOQJSdviylaBteb2Op3EqkeWZP6xMa6yfDbQhV9S4Fj7ijbQdFgppSO8E0
	AW/DWzzHU+HqOHyXtPFKFsalzKrCn8K7vnecwt2JvnBoXJd0HFWv+1YYtaKBrS8MOn/ioGgfxwQ
	F3am+9/skz3thUAJnOyEDQlOiKcVQi2M5lWDqjNV8ixMLQHq72NcQFHACbz/ZjZX6bV0a8nvhdF
	6QLnliQQTWTVuv4cV0a9yEOj1OqTcv+3m3/NBsAD6ouqjb9LgjgGMBJ2kfSaCrJ13/6FVcbTRTY
	IIXyzmTbn36TaJ9iUo1BQxkdMfLWr25uJywAqCVvMuC6pdPTmWg+F9mqF5tDzLQ/B2TRWae9Aiy
	Q=
X-Received: by 2002:a05:620a:448c:b0:94d:91ed:ef1c with SMTP id af79cd13be357-9504d8f8625mr323076085a.22.1797588353253;
        Fri, 18 Dec 2026 02:05:53 -0800 (PST)
X-Received: by 2002:a05:620a:448c:b0:94d:91ed:ef1c with SMTP id af79cd13be357-9504d8f8625mr323069685a.22.1797588352506;
        Fri, 18 Dec 2026 02:05:52 -0800 (PST)
Received: from localhost ([130.25.106.143])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda46af74bsm30320635e9.2.2026.12.18.02.05.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:05:51 -0800 (PST)
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 11:05:40 +0100
Subject: [PATCH net-next v16 4/5] net: xdp: add __xdp_return_buff() helper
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
Message-Id: <20261218-stmmac-rx-mb-v16-4-7b4c8bcc18c3@oss.qualcomm.com>
References: <20261218-stmmac-rx-mb-v16-0-7b4c8bcc18c3@oss.qualcomm.com>
In-Reply-To: <20261218-stmmac-rx-mb-v16-0-7b4c8bcc18c3@oss.qualcomm.com>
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
X-Proofpoint-GUID: OgdF5jEvUh_39T4fxPlCn3JPQiAsvkrQ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0MCBTYWx0ZWRfXwKdmGvdpeejn
 f+taSLRFj7XGzwu3iN20QU/vXuvb+qiXW/bRrt0Eeqn4c6WxVkYgnMM2TabOELWtbrfg1EGAqOF
 Gbq/XfKqZi77Tc4UzPKUIQ4pPpdN1fE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0MCBTYWx0ZWRfXzvEkIY0Zbizr
 hMs8LqibhMup9dNnDK8ltnhXJH17JSWkYDBH5OPrri4YS7s7Y+lsK5cvHsv0RtG3MG3dDlx276v
 Ca1IujIuOylNWvL6IacDVCmFEG/40Os72z8/gYmxRtbPzcanQS4hBl+s7r132qJtexoy+9jtktG
 XqOOeXdsqZukP8wnjb6Gx62vKi02X4V5k1+W1gabAcIp0ROBceTp0AdP4zIS8+iyo+oyjiXmKoC
 RD4Ziy+pBRXmiZqwjCJUAiBVAr7Xshm614uGWS/iF18w+eJ90OyUjCS/j8IkjtZHgV7QsTLRege
 VOszN5vGjVpuKaFLRiFVxNJoi8H62oIEsg6rUzzxVvvWUS1ZWoq2he6ZpwMYf25hYyLGD6oKK1J
 jfmWAXra5oSZRhCu9ZHtP+hzLMEKVbgjo72vJpQ+os6AjBkcz9VV/75Nz5M2bKI9xxL9lKysUoG
 WJq97ZPk/a7BsxF6LvQ==
X-Authority-Analysis: v=2.4 cv=GuHXaU1C c=1 sm=1 tr=0 ts=6b250581 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=S00WxFU/ru2S6GfaO9xsmw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=EPvaxb3vtNQ3FCvCQEgA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-ORIG-GUID: OgdF5jEvUh_39T4fxPlCn3JPQiAsvkrQ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 phishscore=0 spamscore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 lowpriorityscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180040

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
index f01fd13e547d..66458e3789a9 100644
--- a/include/net/xdp.h
+++ b/include/net/xdp.h
@@ -470,7 +470,12 @@ void __xdp_return(netmem_ref netmem, enum xdp_mem_type mem_type,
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
index 7f9f4cb7dbd3..8b4cf859658a 100644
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

