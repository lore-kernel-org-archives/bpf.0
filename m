Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588353;
	b=WkSMsBZ2Smv+fyE1qrafv1VXoueIj7jh/GOib9uTDHmabRLvoDn7WrO5PdPBlkiRqk28
	 Fb9PWQ6ZIMPgwgG+rfl5WcwWoYA/1gkColxkqHrj9H9wecEpFWI1gHRixQxlIYS2zktw4
	 WzJ0JjaPQEr12vpKYZEdEseViSRK1iGqrOlOKZcxaf0niKpPhUK/DEuSFG8xLVnW672UK
	 nEJcYn9hWpc6PvYe6SDDOZZ1XtpdDJ66WxohmoFWocQhtFm5eQ7a2Sjx/OT2w4CSD51CK
	 7g6DyhSlTtAjcdv4lehQpK+lsP0CPg/ytluNKBT8jYxSqhM+WoAuhDlJwwG113OzU9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588353;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=55sWu633cmlljfSmd9uWNuqDQhbVYGAZ+DsnrZQ+dtA=;
	b=2tMvgqiH3fTjoekrKBv3dw3kJ1NTWixrEOiPN+pKWn3x6jKhO3NDfC4RzuF1mvUoyLhO
	 ai7Zq5Y0oYuleouiHLqWlLs8NgipW/9k9rBTGtLhPqudAgUqQFUJ+6mpe95kJtG5KKG2Q
	 padMW4IKAvcF/FPcyAzMbIXKnYBhVBCMMVgbZWFvL25OTsfboPyiyPXQsrpPR5d9ezzj+
	 fTJfh7X/QSMf0M7V/RH43e5Ba8iljy8HsIxGuWxAiz5btwdcjWbhF7UTdTfCEXuVVn0f2
	 1fk3yHEFIR/zVPmnyMyhuvQlS69vmvJaaZ67t4mVZz9JOiqHVcSQHW+7NnKvz6D/+RA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FA8F3YM2;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=C0hauIUw;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA356606A688
	for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 10:05:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA356606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FA8F3YM2;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=C0hauIUw
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7QD7L3126115
	for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 10:05:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	55sWu633cmlljfSmd9uWNuqDQhbVYGAZ+DsnrZQ+dtA=; b=FA8F3YM2611TSw2R
	U++BvikVsRfgOqe2hlz2A0rFz+9Qd8u6fqygaJMMguc5Lq+LP1A13O+mIoOjX3w+
	b7BDmrCP4GDoaWy7LRfqIRjcKwmcp8FhvbTevVbKH6rrBsRZhqpekPNY/1mkD8Zl
	niI5J3KjFBajClEB/TdOgRqsTrCr+BOh/s5rNZUSHD64qoPm9H6RorTT357hzREH
	li0Ua+uTwCSzRSnhHw/dbnNs9ERbNgy6NR9KhlmPVpFs2LBOj7HoH9TedBwg0mTa
	3IfWIfkP7Yd3yBDZmPL+6bs24BloS3IjSoaYkduzrio/QuaGE6jeqUhI6I5Ev4W8
	O2jBQQ==
Received: from mail-vk1-f198.google.com (mail-vk1-f198.google.com [209.85.221.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyea8vfc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 10:05:52 +0000 (GMT)
Received: by mail-vk1-f198.google.com with SMTP id 71dfb90a1353d-5f17d4b7486so514239e0c.0
        for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 02:05:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797588351; x=1798193151; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=55sWu633cmlljfSmd9uWNuqDQhbVYGAZ+DsnrZQ+dtA=;
        b=C0hauIUwLP1cOoDWWAhwROF5+W61oWsJayqA/XBkrslY7GTBkxIVMG1qTkTR2FEHJj
         37Y6DcNZSIHPnOyx5+kcjZZxaXapuRxZngNi7CY/LXfHeslBjuj9YjzyFvYQuxBnb+RM
         3EibsX7YdjpDEvEgEOMSGIjmGQ2p3Z+GfzEW9jWEM6kvc9QNFx4kLUfLAyeNRcaP32b7
         1AvJt/YQ3MdjhQ0/A7XRTikFK1+5gAmAPk+gyWOImA5RkA/lHoLHt3V9WfmBZ/6HPWWo
         75x6CReQE82fgK53WB3HjhEyMxG3F4uUTfBh6dleHVqP/WUk0lfvIczB8Y6Jtha/XNm0
         cpAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797588351; x=1798193151;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=55sWu633cmlljfSmd9uWNuqDQhbVYGAZ+DsnrZQ+dtA=;
        b=V0gwjiokqfpNlwacspYM7Ot+jZr929x4jSn9lzpXM3Eh/W9yNtCchlH2IC0vl0WqTo
         vNfjOUqdTx3UIdgdq/On6Cf3FzJNyxkvfBlHB3zldAtcRbA0J5NMR6wZFwygC1/lhZTf
         mJkzE/FEuI0FcRju874blik111qEFnV9n3fuMeWpfo0N6fpHkYdxif+V/tKFRYBUxbP3
         Sm4buoEKVQPQwMDmBkQz6iKq5Z7mFs4igaBq5L2xUAAIS64Fs8AfWCz9wXe6gH8sUdav
         oBlDjdIC2gjJzZpx9o77H3f7/4t139OBwlbirxVnmRxnDqaGzse3zlM139+09fBPjkWi
         GgNg==
X-Forwarded-Encrypted: i=1; AL+hErESN2XG1MIjQnsQU0MROpemisedUgwGzMx/iadGEsIfQ44ZydVgvku5faRhKH7viA+1gNQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHo3SlBimtVF6ZD5a7ktRvzdHpx2EH7oOH0XTyF/YTRANI4NtoQ
	/tkmSyi+enQQlxQAYkrV2Rcmosihvc1I5VxcIqarCMgB2gWPm1CcdukAa+e3E8EQYriUUrYIU2d
	CA0EXnrjreAKK4NIodxYbWhK2eKjA6SmV2MYX6+aUv9eU99tRyMe63+Y=
X-Gm-Gg: AZFdTZcXPI1Wh4LnPNa6gDgvZwkdcsnihf5U+4nACeRdyla4c60uMiI6UqiTLABLMBH
	hCJlWwQw78FEvDMsWHdk+Xg/zTxy4atSmAE5xnApJGXfSDY+xRHId56fjoR2oFk1XrGtl08ADNF
	1YXl/b9ZxDl8l5iVdmRGTxDGbp/Qg4NnLKqm9yv4OxrIaAhnu/At2svvXqI7VsD4xAbCN7zxPFU
	WYkLfD3XWJqmWwnoEHa0Jae7LCiyTpDUYbICBReXTpSZXlq08dkhiPNv7og/W9Tow9OMgL5yNLN
	H7iOmqjJqBfeyT6WCGvHosk2BJHIL6Tt+6KksZr+2+CDcyGDZXPx6ZIgLL1KmbBbpg7KdKfhFkk
	j9+LfypgPH7FJPwORRu5U/CZt2OlMGF4sg4OcfY42mkRbcDZinKFmUfwlYs4Rq9vcpePcG3JOh1
	U=
X-Received: by 2002:a67:e7c6:0:b0:7db:2cf2:cf09 with SMTP id ada2fe7eead31-7dd6c18b698mr2264167137.6.1797588350752;
        Fri, 18 Dec 2026 02:05:50 -0800 (PST)
X-Received: by 2002:a67:e7c6:0:b0:7db:2cf2:cf09 with SMTP id ada2fe7eead31-7dd6c18b698mr2264157137.6.1797588350231;
        Fri, 18 Dec 2026 02:05:50 -0800 (PST)
Received: from localhost ([130.25.106.143])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89e60bsm17585781f8f.11.2026.12.18.02.05.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:05:49 -0800 (PST)
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 11:05:39 +0100
Subject: [PATCH net-next v16 3/5] net: xdp: add xdp_buff_shrink_tail()
 helper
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
Message-Id: <20261218-stmmac-rx-mb-v16-3-7b4c8bcc18c3@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0MCBTYWx0ZWRfX7DaZuViIQ1Zb
 gKSDKMdR+lSLGCOg467+lH8JeeI5XwddI28yxQ2foA7f5LzWmizNv8dewQPhL++rqhoNgSx+1QF
 35ZVuFyXPrQoYG4/C0NwhOtsp879inMdQyi97bR4aaJWyYTzJo9tzTWyV/DqT3E8Fd69e8NU5s4
 sD7N1S07f+JQLiBTT3a6hT7F+ZwaYiJtVqDiphBJSkQRdrpJSHp6COQFmlzqPqJfnW0B8603uCj
 yhwXQ1N9xBX/Gmw7EM9npsz3PBOMkGC4Nb6U+eKX+Egx31OgaiMkq9l4g+A9B+1Mcj1DOvXKDOy
 BgQt2bYfjdpv3koTT04D5rBYB6jjXZkvOPuUVa4FPSxBr8G6BM0/N1U6ZTFZ79A10w+dDs5FZeT
 7VEYG44WLNWlHP58zc90Nm8LTzIsX1QxnQuG+IbBjtPBfDfTYIcidKHk8cG3UAxlnf1AloS4Ljz
 e7SUPdyyzYyPWwet5uw==
X-Authority-Analysis: v=2.4 cv=TrVzFzXh c=1 sm=1 tr=0 ts=6b250580 cx=c_pps
 a=1Os3MKEOqt8YzSjcPV0cFA==:117 a=S00WxFU/ru2S6GfaO9xsmw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=NV2rGKbi5YIghCh-FX4A:9 a=QEXdDO2ut3YA:10
 a=hhpmQAJR8DioWGSBphRh:22
X-Proofpoint-ORIG-GUID: Zm8Oju-UXPgPCPhpETVlZl4iCLiVy0lq
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0MCBTYWx0ZWRfX132q7AJ+SIVo
 G//pbk+qm4LITU8XFDyx3U7yXRvjjWKi7102gKvCibxcgl3R66UiTtmVQVfHqqHmiIm3+D5jZtx
 4tJYbzosp9d2fdza71MFvsVoPDN3BWA=
X-Proofpoint-GUID: Zm8Oju-UXPgPCPhpETVlZl4iCLiVy0lq
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 spamscore=0 clxscore=1015 bulkscore=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 phishscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180040

Move the XDP tail-shrink logic out of bpf_xdp_adjust_tail() into
net/core/xdp.c so it can be shared with drivers. The frag helpers
(bpf_xdp_shrink_data_zc(), bpf_xdp_shrink_data() and
bpf_xdp_frags_shrink_tail()) move along with it and are renamed to
xdp_buff_shrink_data_zc(), xdp_buff_shrink_data() and
xdp_frags_shrink_tail().

Add xdp_buff_shrink_tail(), which handles the linear case too and is
exported with EXPORT_SYMBOL_GPL() for driver use. Unlike
bpf_xdp_adjust_tail(), it takes the number of bytes to remove as a
positive value; bpf_xdp_adjust_tail() keeps its signed offset ABI and
passes -offset for the shrink case. Negative offsets are rejected.

bpf_xdp_pull_data() keeps using the frag helper under its new name.
Behavior for valid offsets is unchanged.

This lets stmmac use the common helper to strip the Ethernet FCS from
the xdp_buff it accumulates for a multi-descriptor frame.

Signed-off-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
---
 include/net/xdp.h |  3 ++
 net/core/filter.c | 80 +++----------------------------------------------
 net/core/xdp.c    | 89 +++++++++++++++++++++++++++++++++++++++++++++++++++++++
 3 files changed, 96 insertions(+), 76 deletions(-)

diff --git a/include/net/xdp.h b/include/net/xdp.h
index d0269a995b16..f01fd13e547d 100644
--- a/include/net/xdp.h
+++ b/include/net/xdp.h
@@ -401,6 +401,9 @@ struct sk_buff *__xdp_build_skb_from_frame(struct xdp_frame *xdpf,
 struct sk_buff *xdp_build_skb_from_frame(struct xdp_frame *xdpf,
 					 struct net_device *dev);
 struct xdp_frame *xdpf_clone(struct xdp_frame *xdpf);
+int xdp_buff_shrink_tail(struct xdp_buff *xdp, int offset);
+bool xdp_buff_shrink_data(struct xdp_buff *xdp, skb_frag_t *frag,
+			  int shrink, bool tail);
 
 static inline
 void xdp_convert_frame_to_buff(const struct xdp_frame *frame,
diff --git a/net/core/filter.c b/net/core/filter.c
index 0b53d44f6f26..752669af2bd2 100644
--- a/net/core/filter.c
+++ b/net/core/filter.c
@@ -4448,88 +4448,16 @@ static int bpf_xdp_frags_increase_tail(struct xdp_buff *xdp, int offset)
 	return 0;
 }
 
-static struct xdp_buff *bpf_xdp_shrink_data_zc(struct xdp_buff *xdp, int shrink,
-					       bool tail, bool release)
-{
-	struct xdp_buff *zc_frag = tail ? xsk_buff_get_tail(xdp) :
-					  xsk_buff_get_head(xdp);
-
-	if (release) {
-		xsk_buff_del_frag(zc_frag);
-	} else {
-		if (tail)
-			zc_frag->data_end -= shrink;
-		else
-			zc_frag->data += shrink;
-	}
-
-	return zc_frag;
-}
-
-static bool bpf_xdp_shrink_data(struct xdp_buff *xdp, skb_frag_t *frag,
-				int shrink, bool tail)
-{
-	enum xdp_mem_type mem_type = xdp->rxq->mem.type;
-	bool release = skb_frag_size(frag) == shrink;
-	netmem_ref netmem = skb_frag_netmem(frag);
-	struct xdp_buff *zc_frag = NULL;
-
-	if (mem_type == MEM_TYPE_XSK_BUFF_POOL) {
-		netmem = 0;
-		zc_frag = bpf_xdp_shrink_data_zc(xdp, shrink, tail, release);
-	}
-
-	if (release) {
-		__xdp_return(netmem, mem_type, false, zc_frag);
-	} else {
-		if (!tail)
-			skb_frag_off_add(frag, shrink);
-		skb_frag_size_sub(frag, shrink);
-	}
-
-	return release;
-}
-
-static int bpf_xdp_frags_shrink_tail(struct xdp_buff *xdp, int offset)
-{
-	struct skb_shared_info *sinfo = xdp_get_shared_info_from_buff(xdp);
-	int i, n_frags_free = 0, len_free = 0;
-
-	if (unlikely(offset > (int)xdp_get_buff_len(xdp) - ETH_HLEN))
-		return -EINVAL;
-
-	for (i = sinfo->nr_frags - 1; i >= 0 && offset > 0; i--) {
-		skb_frag_t *frag = &sinfo->frags[i];
-		int shrink = min_t(int, offset, skb_frag_size(frag));
-
-		len_free += shrink;
-		offset -= shrink;
-		if (bpf_xdp_shrink_data(xdp, frag, shrink, true))
-			n_frags_free++;
-	}
-	sinfo->nr_frags -= n_frags_free;
-	sinfo->xdp_frags_size -= len_free;
-
-	if (unlikely(!sinfo->nr_frags)) {
-		xdp_buff_clear_frags_flag(xdp);
-		xdp_buff_clear_frag_pfmemalloc(xdp);
-		xdp->data_end -= offset;
-	}
-
-	return 0;
-}
-
 BPF_CALL_2(bpf_xdp_adjust_tail, struct xdp_buff *, xdp, int, offset)
 {
 	void *data_hard_end = xdp_data_hard_end(xdp); /* use xdp->frame_sz */
 	void *data_end = xdp->data_end + offset;
 
-	if (unlikely(xdp_buff_has_frags(xdp))) { /* non-linear xdp buff */
-		if (offset < 0)
-			return bpf_xdp_frags_shrink_tail(xdp, -offset);
+	if (offset < 0)
+		return xdp_buff_shrink_tail(xdp, -offset);
 
+	if (unlikely(xdp_buff_has_frags(xdp))) /* non-linear xdp buff */
 		return bpf_xdp_frags_increase_tail(xdp, offset);
-	}
 
 	/* Notice that xdp_data_hard_end have reserved some tailroom */
 	if (unlikely(data_end > data_hard_end))
@@ -12860,7 +12788,7 @@ __bpf_kfunc int bpf_xdp_pull_data(struct xdp_md *x, u32 len)
 		xdp->data_end += shrink;
 		sinfo->xdp_frags_size -= shrink;
 		delta -= shrink;
-		if (bpf_xdp_shrink_data(xdp, frag, shrink, false))
+		if (xdp_buff_shrink_data(xdp, frag, shrink, false))
 			n_frags_free++;
 	}
 
diff --git a/net/core/xdp.c b/net/core/xdp.c
index 33a6740b411f..7f9f4cb7dbd3 100644
--- a/net/core/xdp.c
+++ b/net/core/xdp.c
@@ -673,6 +673,95 @@ struct sk_buff *xdp_build_skb_from_buff(const struct xdp_buff *xdp)
 }
 EXPORT_SYMBOL_GPL(xdp_build_skb_from_buff);
 
+static struct xdp_buff *xdp_buff_shrink_data_zc(struct xdp_buff *xdp,
+						int shrink, bool tail,
+						bool release)
+{
+	struct xdp_buff *zc_frag = tail ? xsk_buff_get_tail(xdp) :
+					  xsk_buff_get_head(xdp);
+
+	if (release) {
+		xsk_buff_del_frag(zc_frag);
+	} else {
+		if (tail)
+			zc_frag->data_end -= shrink;
+		else
+			zc_frag->data += shrink;
+	}
+
+	return zc_frag;
+}
+
+bool xdp_buff_shrink_data(struct xdp_buff *xdp, skb_frag_t *frag,
+			  int shrink, bool tail)
+{
+	enum xdp_mem_type mem_type = xdp->rxq->mem.type;
+	bool release = skb_frag_size(frag) == shrink;
+	netmem_ref netmem = skb_frag_netmem(frag);
+	struct xdp_buff *zc_frag = NULL;
+
+	if (mem_type == MEM_TYPE_XSK_BUFF_POOL) {
+		netmem = 0;
+		zc_frag = xdp_buff_shrink_data_zc(xdp, shrink, tail, release);
+	}
+
+	if (release) {
+		__xdp_return(netmem, mem_type, false, zc_frag);
+	} else {
+		if (!tail)
+			skb_frag_off_add(frag, shrink);
+		skb_frag_size_sub(frag, shrink);
+	}
+
+	return release;
+}
+
+static int xdp_frags_shrink_tail(struct xdp_buff *xdp, int offset)
+{
+	struct skb_shared_info *sinfo = xdp_get_shared_info_from_buff(xdp);
+	int i, n_frags_free = 0, len_free = 0;
+
+	if (unlikely(offset > (int)xdp_get_buff_len(xdp) - ETH_HLEN))
+		return -EINVAL;
+
+	for (i = sinfo->nr_frags - 1; i >= 0 && offset > 0; i--) {
+		skb_frag_t *frag = &sinfo->frags[i];
+		int shrink = min_t(int, offset, skb_frag_size(frag));
+
+		len_free += shrink;
+		offset -= shrink;
+		if (xdp_buff_shrink_data(xdp, frag, shrink, true))
+			n_frags_free++;
+	}
+	sinfo->nr_frags -= n_frags_free;
+	sinfo->xdp_frags_size -= len_free;
+
+	if (unlikely(!sinfo->nr_frags)) {
+		xdp_buff_clear_frags_flag(xdp);
+		xdp_buff_clear_frag_pfmemalloc(xdp);
+		xdp->data_end -= offset;
+	}
+
+	return 0;
+}
+
+int xdp_buff_shrink_tail(struct xdp_buff *xdp, int offset)
+{
+	if (unlikely(offset < 0))
+		return -EINVAL;
+
+	if (unlikely(xdp_buff_has_frags(xdp))) /* non-linear xdp buff */
+		return xdp_frags_shrink_tail(xdp, offset);
+
+	if (unlikely(offset > xdp->data_end - xdp->data - ETH_HLEN))
+		return -EINVAL;
+
+	xdp->data_end = xdp->data_end - offset;
+
+	return 0;
+}
+EXPORT_SYMBOL_GPL(xdp_buff_shrink_tail);
+
 /**
  * xdp_copy_frags_from_zc - copy frags from XSk buff to skb
  * @skb: skb to copy frags to

-- 
2.56.1

