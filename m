Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=52.59.177.22
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796014821;
	b=BCUJikjNB0aVnEpXIGnU2jQrcGrtembWJy/OfRa9s151yBMA9W/tFMC21qo5SI1OGbV1
	 L66oQkWzuo+CGPn+bOJWdvGbcvPGmcfYd8hjQbrrQy7VKGrycxgSkOuvKlMDDCVa7e8X3
	 HnQGOTkgneX6AU8vNP6n9ns2lwhid0CF/8k2KEQbC25zmDu3yXXWaIotupWPaIEG35Iio
	 8pb6ILRcYZRNKKUD5larwtheAlwaVhGD80BMfCVVlyDLO2EXAX2dZsHnmn6vgXy2Srnio
	 Ra6UiA8xSl13fqiLebDVFyxPDF6akuS9vfWCxpPX6+K/3Rp3DD6VGwgQa/9tTvRLZgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796014821;
	h=DMARC-Filter:X-QQ-mid:X-QQ-Originating-IP:Received:X-QQ-SSF:
	 X-QQ-GoodBg:X-BIZMAIL-ID:From:To:Cc:Subject:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer:
	 X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=cpLoyrBdlwc3YCYCJ4J5K3zTliek5BPH3WGs3eNR7Ak=;
	b=LjrcpBxW3VBiVH+nxihnOTELFpDkDZcajdNanG/ms2yecyW3MOExzfguFiqInmsfRrwv
	 nDtY6D8BB1YsFJIMG+kIHc9AifLrWntLrty77e+eF8m1IgKnw1RX4E+TlrtySY44+PATj
	 iVr8MHTmCfm+8aTkq6XXLb2lQgkMpXSL/1QVQd8eJ7sWDZnsfIkhnZNIVRLgLmcQZ22Eb
	 ja4asunDIN66JZ8Cnhs5uFIIcUlhirMVyjK7GkMYJhJmCW/MRzGEx2t3Vw57oy29UVE+F
	 9Hq0mdXt70w/U+quZvKRZAH3K/fHy3KggowDIoBSyTs695QBcifMpUO60z6FHPI2QbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinsec.com.cn;
	spf=pass smtp.mailfrom=kylinsec.com.cn;
	arc=none smtp.remote-ip=52.59.177.22
Received: from smtpbgeu1.qq.com (smtpbgeu1.qq.com [52.59.177.22])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D76F606A31C;
	Mon, 30 Nov 2026 05:00:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D76F606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinsec.com.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinsec.com.cn
X-QQ-mid: zesmtpgz9t1796014805t1503eb51
X-QQ-Originating-IP: e0XPuOiEJQRBVxbZh3LtIf+Bv0v7+0woxmAu4DaFBfM=
Received: from kylinsec-189.localdomain ( [175.0.188.152])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Mon, 30 Nov 2026 13:00:02 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 12600412298096727925
From: Hu Xinyao <huxinyao@kylinsec.com.cn>
To: Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>
Cc: Martin KaFai Lau <martin.lau@linux.dev>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Stanislav Fomichev <sdf@fomichev.me>,
	Willem de Bruijn <willemb@google.com>,
	Chris Mason <mason@kernel.org>,
	bpf@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH bpf] bpf: Handle unset mac_header in bpf_skb_adjust_room() and
 bpf_skb_change_proto()
Date: Mon, 30 Nov 2026 14:00:02 +0900
Message-ID: <7917559651CE563A+1796014802.205272-1-huxinyao@kylinsec.com.cn>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Mailer: git-send-email-compatible/1.0
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpgz:kylinsec.com.cn:qybglogicsvrgz:qybglogicsvrgz5b-2
X-QQ-XMAILINFO: NCjYbQ0FTrEVOpy6qNNJRH1XbX6/6Ejdw6+9Kls7ZYB+FYO5B1coJTRW
	x7E8iTCTjKj0EgKkvNSBzT1F69zllivPcwh3qmSDcaA6bvZOsJYK2PwJ/j2pCccVfQLd4MQ
	xkTmAwwRpeJoxC2pHhN4JecV+pnOlN6M0CflXLeKjOKJewFRbQs5Q7TZ5LMvb6OuTPNv2tx
	/Nq89QoN/d30jWpAdNE4AQLOR/M7XP2lxFbPhYW11zXqHoKE7JPH00catd6NPTxEKnNOybz
	0jFJmUJBEhy/iPpsj6CCkYxAeoY4kLDT3CMTIcLwgHKN7FfXEDxMwkjsBw6sborcj8yokX4
	X2WOlSKzZth6r49MyIo8MxZ9s0WLGSoc5t2ubwRphUbA7AM0lJSfW3VW4j7QyLTlnAHhRzL
	WubyXANeHxznpE4JHjNl9ABF6JQmAgsqvQmZLgSJj+04CRehBLOKxqez6RlPQCbRG3rmtaF
	rZHUpwo2eOoJLpgml333cJ1KQ8Rp5r+H8WpLdUXkXiemuuI6HfnVp6T1UkvNjnFkPFXEpV4
	qy/BQWft6SAipCiSyAKnbD4Zqs0GMFsLCoe0mxLYcY1nE5yTdQcQl7WziGdYy5754gJgaYy
	6Zd8LNyVgWSAQIkWpMiT2CA42wPSz/6wh1v4yHyTQZK1ZzTnehvEWuXvwQ2drN6qSpIcLC7
	JTNgkce4FQ6mVvnk3XM8058pjkpNNfs7y17J7qNf7LZZdF3bCZyIcT9AQgfu9bJuLFwJbr9
	i44Mc+Gx06kzcAxdkcYlzRZZ8IxfwX4kWVujmPzxmUFuiY8CvUHOCNYtFl52qtVYIVH23JC
	P7GB7jee7eD1rWsrxFHw7qj74BJI7ipknLLaom6eMEo2DI+KrgYZXcM8NFLq6/6VNtXzMT2
	WiMwozxzEmo72HigrBb3XUZGb28fxEDk8GbKeu/Kx32dzdtxU2BTWuY7YFRjy76fuKlJGOW
	E0mEpZ2XilKmTLnI0mDxcc/HtFswjT1wsReY2e8HD1vw32q04HDdkNIGW67cwR3ZjrBQO/S
	Tkikqdp3rUjPJCkYuk+RRnggnz8BeqGmpVN+xQkeLtV3I4F5+8
X-QQ-XMRINFO: OD9hHCdaPRBwH5bRRRw8tsiH4UAatJqXfg==
X-QQ-RECHKSPAM: 0

On L3 interfaces such as IFF_TUN and wireguard, ingress packets enter TC
BPF programs with skb->mac_header unset (~0U) and skb->data at the
network header.

bpf_skb_adjust_room() and bpf_skb_change_proto() call
skb_mac_header_len() unconditionally, triggering DEBUG_NET_WARN_ON_ONCE()
and wrapping the u32 offset to ~4GiB (which causes
bpf_skb_generic_{push,pop}() to fail with -ENOMEM since commit
ee36c9aa44ef ("bpf: Check the offset in bpf_skb_generic_{push,pop}()")).
In addition, bpf_skb_net_hdr_{push,pop}() adjust skb->mac_header even
when it is unset, and bpf_skb_net_grow() computes mac_len from the unset
header during encapsulation.

Use a helper that returns 0 when !skb_mac_header_was_set(skb) and only
update skb->mac_header in bpf_skb_net_hdr_{push,pop}() when it is set.

Found during a GLM-5.4-assisted code audit and verified manually against
mainline; compile-tested only (not triggered at runtime).

Fixes: 6578171a7ff0 ("bpf: add bpf_skb_change_proto helper")
Fixes: 2be7e212d541 ("bpf: add bpf_skb_adjust_room helper")
Signed-off-by: Hu Xinyao <huxinyao@kylinsec.com.cn>
---
 net/core/filter.c | 19 +++++++++++++------
 1 file changed, 13 insertions(+), 6 deletions(-)

diff --git a/net/core/filter.c b/net/core/filter.c
index ea20fd2..978f4c0 100644
--- a/net/core/filter.c
+++ b/net/core/filter.c
@@ -3419,6 +3419,11 @@ static bool bpf_skb_trans_hdr_moves(const struct sk_buff *skb, u32 off)
 	       (u32)skb_transport_offset(skb) < off;
 }
 
+static u32 bpf_skb_mac_header_len(const struct sk_buff *skb)
+{
+	return skb_mac_header_was_set(skb) ? skb_mac_header_len(skb) : 0;
+}
+
 static int bpf_skb_net_hdr_push(struct sk_buff *skb, u32 off, u32 len)
 {
 	bool trans_moves = bpf_skb_trans_hdr_moves(skb, off);
@@ -3430,7 +3435,8 @@ static int bpf_skb_net_hdr_push(struct sk_buff *skb, u32 off, u32 len)
 	 */
 	ret = bpf_skb_generic_push(skb, off, len);
 	if (likely(!ret)) {
-		skb->mac_header -= len;
+		if (skb_mac_header_was_set(skb))
+			skb->mac_header -= len;
 		skb->network_header -= len;
 		if (trans_moves)
 			skb->transport_header -= len;
@@ -3447,7 +3453,8 @@ static int bpf_skb_net_hdr_pop(struct sk_buff *skb, u32 off, u32 len)
 	/* Same here, __skb_push()/__skb_pull() pair not needed. */
 	ret = bpf_skb_generic_pop(skb, off, len);
 	if (likely(!ret)) {
-		skb->mac_header += len;
+		if (skb_mac_header_was_set(skb))
+			skb->mac_header += len;
 		skb->network_header += len;
 		if (trans_moves) {
 			skb->transport_header += len;
@@ -3469,7 +3476,7 @@ static int bpf_skb_proto_4_to_6(struct sk_buff *skb)
 {
 	const u32 len_diff = sizeof(struct ipv6hdr) - sizeof(struct iphdr);
 	const u8 meta_len = skb_metadata_len(skb);
-	u32 off = skb_mac_header_len(skb);
+	u32 off = bpf_skb_mac_header_len(skb);
 	int ret;
 
 	ret = skb_cow(skb, meta_len + len_diff);
@@ -3500,7 +3507,7 @@ static int bpf_skb_proto_4_to_6(struct sk_buff *skb)
 static int bpf_skb_proto_6_to_4(struct sk_buff *skb)
 {
 	const u32 len_diff = sizeof(struct ipv6hdr) - sizeof(struct iphdr);
-	u32 off = skb_mac_header_len(skb);
+	u32 off = bpf_skb_mac_header_len(skb);
 	int ret;
 
 	ret = skb_unclone(skb, GFP_ATOMIC);
@@ -3696,7 +3703,7 @@ static int bpf_skb_net_grow(struct sk_buff *skb, u32 off, u32 len_diff,
 		if (skb->encapsulation)
 			return -EALREADY;
 
-		mac_len = skb->network_header - skb->mac_header;
+		mac_len = bpf_skb_mac_header_len(skb);
 		inner_net = skb->network_header;
 		if (inner_mac_len > len_diff)
 			return -EINVAL;
@@ -3948,7 +3955,7 @@ BPF_CALL_4(bpf_skb_adjust_room, struct sk_buff *, skb, s32, len_diff,
 		     proto != htons(ETH_P_IPV6)))
 		return -ENOTSUPP;
 
-	off = skb_mac_header_len(skb);
+	off = bpf_skb_mac_header_len(skb);
 	switch (mode) {
 	case BPF_ADJ_ROOM_NET:
 		off += bpf_skb_net_base_len(skb);
-- 
2.43.0

