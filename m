Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=43.163.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797843590;
	b=TCRRariCPVKjPyvqd7XeD1VfqEXmaGr0+lLstbZuzdKkaTiD4xyY4oAw5cclLyuCKxLB
	 2Cg6xluiKZ+CHfHkgsTt5DodBvI/NYC+AyZbOl5fxIvIyo6MGA5ndE9fwL+aNXc708Mew
	 LfHL8HXKWmSTcTOIdtq6aTwhByFGbAY16LcC839/O0/qvfKwGOKD0iha+SYaV3Y8ney+c
	 00XDcf3b/3NnJjVt32GWQTnmrxmFP7wQty/npaPkkYPLM6uLwYjYJrLnSA283G8BWPql0
	 DiQYv5mphQsR8oTzYRxW6v5EAvYCNvIR4dtXUAkswB46fjku/K1S0jsE1V+fNxR5qDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797843590;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=PLZ+9T2RDa6XJrFj5/QrMjxEq79hIj2e+8foIBhMbuw=;
	b=IgqDXUwqG+eaqhl2JkPv+MqFqFmTdThBX1M15CscevC3Rcb/7+W5c7FAhP+HDF+WWLYN
	 hqixcIKlLCvmljaaOBrl2GIX1mBzXWDOak2EyTPuoZcfDTzzoSbhdFH92YyD1y8nPufeo
	 N0BL9pjpMpQ9LtiJ34mfa/sEj041OMx02tDC9/saocA8V3FEIaXMmvzB/xCZFmTzS/wIM
	 v+TRHS0r9WfRC83qjEbF2zW04IMPgpZvF5VmF2eg3vaMztZcdMQA4o/CXTee+AzoG6+II
	 rO0G5f70cQpJiSBOKJoekerhMKRmoUxCc7duhuv9vO2yRVDf26bzHlRcKBXZx+CMyHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=uZe2tgef;
	arc=none smtp.remote-ip=43.163.128.54
Received: from xmbghk7.mail.qq.com (xmbghk7.mail.qq.com [43.163.128.54])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B821606A339
	for <bpf@vger.kernel.org>; Mon, 21 Dec 2026 08:59:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B821606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=uZe2tgef
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1797843587; bh=PLZ+9T2RDa6XJrFj5/QrMjxEq79hIj2e+8foIBhMbuw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=uZe2tgefRUG8ri7zwcDOeFcyN2r4z+kYpf46shofNCxN6Djl7bhZrqrvY27VbyL/8
	 nFvpJqqVq49e3wXRiUIKdnFlCsGk/Iz99L7nhglk3VGMpq0WYkbHabrxcgxDIgOK+y
	 orugw2RCP9FRayL76Be08jOAyOh8C6ICEctlbbAU=
Received: from kyz ([2409:8a00:1853:6640:54ec:ab2e:5394:1b76])
	by newxmesmtplogicsvrszc50-0.qq.com (NewEsmtp) with SMTP
	id EE92E2D6; Mon, 21 Dec 2026 16:59:41 +0800
X-QQ-mid: xmsmtpt1797843581tmyvm0k3g
Message-ID: <tencent_CFF67F8E46CE3D8137CD8B04637C86464607@qq.com>
X-QQ-XMAILINFO: OVFdYp27KdlJcREJkrvuUFBOlbwsvwsWGA2G+Qdh5fuY5IW19CakFzim1okYld
	 f9Y9U9zidkghJmQzyZhDPTlugbkIgniOIKHripE+YMgwXX8+5scw7E9JE2flrjH/V1z4ZJAOGpca
	 s8pxl2nW7NoPEdxsdb1YoxMGrwiW7wMHdaAPOeUU5pp+lrJ6IpE+Wn7QYY28Vf4YiEW4LIYAs5VU
	 7O6gAt7PN14wiIalbMXVVvx6pXBrW6EYO/Hse8c0Ip1qhHqQdaVOfVtA3Ej0FE7HvoS15bl5690o
	 2REx8J5NUnUasYGF+JHY3s2xwsqsmfYWVeSWBXwhBfenxZx8BO7T2S44sHFpEfipJgfy8Af7v7WS
	 KP0TU0LiVt5n/CLdQczG2cEFm6qVyq1Vc8GCHiYh1MNoEA5Ap9n1VGTVbtat2CG37wsyaacU3gsO
	 joM4UX7RurYLHffg4XW60chYMYKqbKRQzHR3AuAWlGPEFVKLWkHKZPZiBaQvUMLwrykRVBfpiMXP
	 iwj9NnzrW9QaiTvxgSUvzcUkX9zJyaHLB8BXrCwWxsqsYpNP6qjld8c6cXHj+oIVS5isZuBEpa89
	 +qtHI1kW8pNpimiXKVTxZYQkFh/tTA27/fVlHXbcbCJTldYGTwcrKVApozE/+K9919kwNvAYlsgU
	 SJ6zRAMV39rl+nJdByF6IQtOfsY2gZm7M1WPn+6ifGc8l3Dtnd5CeJAbxZ4+/rroLv4ncjLqgNo6
	 9jUagP4Tx4FW3m5oqBSVTLwoAmGhBD5qicfipK7ExcGiBaeaG+FBfojj9mzHRGjRuau8oge1JPtB
	 K5FDx7pmq7hl1uz602otD+ccMrxvErAVkSNBJYvYH6LXmHPY4if4RV2Eph8P6vkChmJXrJn8D6rr
	 YatNaPkK6ftYuCTvxhgOtLh9JXASGcNYrCHwQZk/++dqGKBzffw+r89TPTKYjdUxT4TJhWem6unc
	 9KTgVFKqZawHwkBKPs+lxHt1foWtmXNL1yXhL7rDS53jfKS34957wG+UjFjVIOhn7oncEOmMW+KF
	 8Pvgi2pp7/IXBTxrgAPDAlUcySu4aa8QSY5Z+mLjENJUdstxXNCpC6prSdujKgzhiUjnsVRg==
X-QQ-XMRINFO: MPJ6Tf5t3I/ylTmHUqvI8+Wpn+Gzalws3A==
From: Yunzhi Ke <1578597627@qq.com>
To: Andrea Mayer <andrea.mayer@uniroma2.it>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>
Cc: Simon Horman <horms@kernel.org>,
	Stefano Salsano <stefano.salsano@uniroma2.it>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Daniel Borkmann <daniel@iogearbox.net>,
	Alexei Starovoitov <ast@kernel.org>,
	Andrii Nakryiko <andrii@kernel.org>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	John Fastabend <john.fastabend@gmail.com>,
	Stanislav Fomichev <sdf@fomichev.me>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	bpf@vger.kernel.org
Subject: [PATCH net v2 1/3] seg6: reject malformed SRH during decapsulation
Date: Mon, 21 Dec 2026 16:59:37 +0800
X-OQ-MSGID: <20261221085938.1055-1-1578597627@qq.com>
X-Mailer: git-send-email 2.50.1.windows.1
In-Reply-To: <tencent_0A28E05B355AB17B71C071620BC869EA240A@qq.com>
References: <tencent_0A28E05B355AB17B71C071620BC869EA240A@qq.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

seg6_get_srh() returns NULL both when the packet carries no Routing Header
and when a Routing Header is present but cannot be parsed or validated
(truncated SRH, seg6_validate_srh() failure, ...).

decap_and_validate() treats NULL as "no SRH" and continues with the
decapsulation, so a malformed SRH with Segments Left > Last Entry+1 is
decapsulated instead of being dropped, bypassing both the Segments Left
check and the HMAC validation required by seg6_require_hmac.

Return an error pointer from seg6_get_srh() when a Routing Header was
found but is invalid, while keeping NULL for:

  - -ENOENT: no Routing Header at all;
  - a Routing Header whose type is not 4 and whose Segments Left is 0:
    RFC 8200 section 4.4 requires such an unrecognized Routing Type to be
    ignored, so it is treated exactly like "no SRH".

A non-type-4 Routing Header with a non-zero Segments Left, a truncated
SRH and any seg6_validate_srh() failure return ERR_PTR(-EINVAL). Other
negative ipv6_find_hdr() errors (for example -EBADMSG on a malformed
extension header chain) are propagated as ERR_PTR(ret).

Update the callers (decap_and_validate, get_and_validate_srh,
end_flv8986_core, seg6_icmp_srh and the BPF LWT seg6 helper in
net/core/filter.c) to drop or ignore error pointers. seg6_icmp_srh()
still ignores a non-type-4 Routing Header because it treats an error
pointer as "no valid SRH", preserving the previous behaviour.

This fix was developed with AI assistance (DeepSeek
deepseek-v4-1-flash-261017): the model analyzed the code path, wrote the
reproducer and the initial patch, and the human submitter reviewed,
built it and ran the A/B/C/D/E/F reproducer plus the SRv6 selftests on
v7.4-rc7.  Reproducing the issue does not require any kernel modification.

Fixes: 140f04c33bbc ("ipv6: sr: implement several seg6local actions")
Signed-off-by: Yunzhi Ke <1578597627@qq.com>
---
 net/core/filter.c     |  2 ++
 net/ipv6/seg6.c       | 21 +++++++++++++++------
 net/ipv6/seg6_local.c |  8 +++++++-
 3 files changed, 24 insertions(+), 7 deletions(-)

diff --git a/net/core/filter.c b/net/core/filter.c
index 4e1e1b710..9d122366f 100644
--- a/net/core/filter.c
+++ b/net/core/filter.c
@@ -7128,6 +7128,8 @@ static void bpf_update_srh_state(struct sk_buff *skb)
 
 	/* Behind a decapsulation this is a header that nobody has looked at */
 	srh_state->srh = seg6_get_srh(skb, 0);
+	if (IS_ERR(srh_state->srh))
+		srh_state->srh = NULL;
 	if (srh_state->srh) {
 		srh_state->hdrlen = srh_state->srh->hdrlen << 3;
 		srh_state->valid = true;
diff --git a/net/ipv6/seg6.c b/net/ipv6/seg6.c
index 8c2b156c2..dd45a333f 100644
--- a/net/ipv6/seg6.c
+++ b/net/ipv6/seg6.c
@@ -79,28 +79,37 @@ bool seg6_validate_srh(struct ipv6_sr_hdr *srh, int len, bool reduced)
 struct ipv6_sr_hdr *seg6_get_srh(struct sk_buff *skb, int flags)
 {
 	struct ipv6_sr_hdr *srh;
-	int len, srhoff = 0;
+	int len, ret, srhoff = 0;
 
-	if (ipv6_find_hdr(skb, &srhoff, IPPROTO_ROUTING, NULL, &flags) < 0)
+	ret = ipv6_find_hdr(skb, &srhoff, IPPROTO_ROUTING, NULL, &flags);
+	if (ret == -ENOENT)
 		return NULL;
+	if (ret < 0)
+		return ERR_PTR(ret);
 
 	if (!pskb_may_pull(skb, srhoff + sizeof(*srh)))
-		return NULL;
+		return ERR_PTR(-EINVAL);
 
 	srh = (struct ipv6_sr_hdr *)(skb->data + srhoff);
 
 	len = (srh->hdrlen + 1) << 3;
 
 	if (!pskb_may_pull(skb, srhoff + len))
-		return NULL;
+		return ERR_PTR(-EINVAL);
 
 	/* note that pskb_may_pull may change pointers in header;
 	 * for this reason it is necessary to reload them when needed.
 	 */
 	srh = (struct ipv6_sr_hdr *)(skb->data + srhoff);
 
+	/* An unrecognized Routing Type with SL == 0 must be ignored
+	 * (RFC 8200 section 4.4); a non-zero SL is an error.
+	 */
+	if (srh->type != IPV6_SRCRT_TYPE_4)
+		return srh->segments_left ? ERR_PTR(-EINVAL) : NULL;
+
 	if (!seg6_validate_srh(srh, len, true))
-		return NULL;
+		return ERR_PTR(-EINVAL);
 
 	return srh;
 }
@@ -121,7 +130,7 @@ void seg6_icmp_srh(struct sk_buff *skb, struct inet6_skb_parm *opt)
 	skb_reset_network_header(skb);
 
 	srh = seg6_get_srh(skb, 0);
-	if (!srh)
+	if (IS_ERR_OR_NULL(srh))
 		goto out;
 
 	if (srh->type != IPV6_SRCRT_TYPE_4)
diff --git a/net/ipv6/seg6_local.c b/net/ipv6/seg6_local.c
index 27157a445..b76e98eff 100644
--- a/net/ipv6/seg6_local.c
+++ b/net/ipv6/seg6_local.c
@@ -232,7 +232,7 @@ static struct ipv6_sr_hdr *get_and_validate_srh(struct sk_buff *skb)
 	struct ipv6_sr_hdr *srh;
 
 	srh = seg6_get_srh(skb, IP6_FH_F_SKIP_RH);
-	if (!srh)
+	if (IS_ERR_OR_NULL(srh))
 		return NULL;
 
 	/* IP6_FH_F_SKIP_RH makes ipv6_find_hdr() check segments_left in place,
@@ -256,6 +256,8 @@ static bool decap_and_validate(struct sk_buff *skb, int proto)
 	unsigned int off = 0;
 
 	srh = seg6_get_srh(skb, 0);
+	if (IS_ERR(srh))
+		return false;
 	if (srh && srh->segments_left > 0)
 		return false;
 
@@ -859,6 +861,10 @@ static int end_flv8986_core(struct sk_buff *skb, struct seg6_local_lwt *slwt)
 	int srhoff;
 
 	srh = seg6_get_srh(skb, 0);
+	if (IS_ERR(srh)) {
+		err = PTR_ERR(srh);
+		goto drop;
+	}
 	srhoff = srh ? ((unsigned char *)srh - skb->data) : 0;
 	pinfo = seg6_get_srh_pktinfo(srh);
 #ifdef CONFIG_IPV6_SEG6_HMAC

