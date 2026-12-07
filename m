Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796679668;
	b=zjodl1BvOvmuU++y6Y5kelAMLsvNf4Fd1hjiwWaD9OprwnwdcaUTLf8s99McSX3T5BTj
	 xhwCrtYRUSJdhgRNuIkmmqSZSnRpmPd1bjrF47n3RSww1wvikD0I/v9MQ4cZGxU9VJY74
	 xKSHzHjQtAJabUcer8mBCz+x5J627p2T/ucAxSjtK1mYD+bh+GqyHGMkQaVs7ZRuKBgHW
	 3ngBaLkXwy6ggqVU0WCKSqfMZHrqNd9hRs3GfY7ux1iC+RftMtDrPTJEklCZvDLu4+ex/
	 ADxOHUQ8USuWGfUcIyQLfHT5Aq9MweoSdPg/AHz5nV1USsNQ/yv7qPctgKpwM7BX3lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796679668;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:Subject:
	 Content-Type:Content-Transfer-Encoding;
	bh=w1TgrEe/xK/kaL7KsHfgJU9n7lugObLPiv21QbpqFq8=;
	b=S/nOc+dfhIAQJaPMDoBBknHouFG0aqby9Oke9MskIekbM1Tb2tVolKFHmvT+AQGBcXHL
	 OmO+sSIltjBzxJs4UnIpYtfIB0EUy9jxl/XZnn87iHeUT/wg3GitAwg8w51+HRTHh6Ua/
	 hhiabEWs+iaxuXwg9ejp6UfLnA61b4Y1MCf/Gm+VFix8Tr1gn+UUh7wx+uhSgdH5RCuzm
	 6WyxRqbrXdzET1rHv5bJfH1GZjiAtfVBkM30uMAbKoBK8buP6/nnaO8RKPEai4UDjH7zl
	 y9lGbM8+7tx7PPk0zbdnt3VtwwpbBVLCCp7j5ikVLenvpnCQkVfPQIe88dLYYYymejw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G8OYi5RJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D64B2606A338
	for <bpf@vger.kernel.org>; Mon,  7 Dec 2026 21:41:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G8OYi5RJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 380A11F00A06;
	Mon,  7 Dec 2026 21:41:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796679668;
	bh=w1TgrEe/xK/kaL7KsHfgJU9n7lugObLPiv21QbpqFq8=;
	h=Date:From:To:Cc:Subject;
	b=G8OYi5RJi8Ps/zupg/9Pj304+sQ1Ern83dy3TtTVHkK6bZEeRmpfZdvG4cuRoPb2o
	 T8rnT4D05WfxQQ8fUFxtKv+APBsy+QP5bWzkVVcy4AjCjUQjz3Q8g1xHCqRk+wKIB6
	 MpuF0ZxEa6PohBjs0TKJIvjaI8YP/OsWtCemybFEI7lYMSrCSaGvgfyTZh+tiW3xPa
	 g2hxKCYalZSu4cv6XlkJtzwOnN6WDDawDxs9ckzK+8kHJF8Lg0vG9DSG1CKLuqYrWh
	 5GwBOBNcCRo5uZq44RTGt8rReGJvDWMU+DLMMMQlzHKIfmScAfsB0FGq97B/pe0TXq
	 Z80rF0oUZFI8Q==
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
	by mailfauth.stl.internal (Postfix) with ESMTP id BF134780043;
	Mon,  7 Dec 2026 16:41:07 -0500 (EST)
Received: from stl-imap-13 ([10.204.2.104])
  by stl-compute-04.internal (MEProxy); Mon, 07 Dec 2026 16:41:07 -0500
X-ME-Sender: <xms:8ycXa6sWE0nbZ5QnCJFXwjeT7VvOyvUa_Lg4Z1cZcq9dxt_OCvm7lQ>
    <xme:8ycXa6QcsU4j70Kcfrs8VtJZ7QAxp773P0Ix2s53sW4D4XqStF4HoJPRe4ErK1leg
    BPCzykDEMHW2Dj5_Imvm7gPb-zhIE-T1ZpK7MNvuwBeXfQY4NzW3IE>
X-ME-Proxy-Cause: dmFkZTGfqn6I+mNiijGJQkKfyqJtp2nOHRRlR7Fhz/L005ogSF2FVoLZFXWVY5gNo5ZAd8
    vah0a/ndORRcFKklVePQTV2R5RjY2fsYf0k8XV+lPnr408fFFYqOh1NoQV7IJcM52Yh/ae
    U8rjK8M5WieZx9llmTO04zuLFdNe61j5vd0sLaalmot1DCHr4utgrLwMxFMr7V5OwJJmGo
    pcBF7iDxfp2hz7MTeRkjqVVxvHbevK016EXepAEtymygirgN97i4raHOuiqAqVn4430mEX
    kU5xHx9JBIVRCHMebMeG7nw194HJc9jKwz7lSmRSj8JwuY8Onr6ac73BNTeioJzVfFtjYM
    Bvtk1Xofn1zAjr+REu8aUibgeOLxIbI9yw91Ft1+5Mica4seWw7oIyh2inbLPt9pKYv9K9
    I6yz6jwwjq9e6dd3FH+LkHMPBrMEoRXpBDglv6fKfuuBXeLxsyPlbEQnV2itApJm4g3cHg
    AW83oX58zsKWA19/JeY2v+ZCNP+JxAnVx7cr5WCYN/yWYuMAEPJP84l/o+7/XDG/M8apny
    ZqAKct8y4lsIfTK4Hs9PVdN56ViLs0sxwucTe4q/Nc5xzL0Y76xZEec+rRwaFFzFuFGfP2
    4UufhPqQ4F8j4vc11udS0bCEddFFq2BhtwuysZeJ9zCq359U58Ho+j7vxTww
X-ME-Proxy: <xmx:8ycXazcK-EL4z_NwlIt7c42y-0E74EisNIscIvE0nrjv1QaMFWt1mg>
    <xmx:8ycXa5qK6pQeDM-htMtqOtshXU7e_phsuKo6_-6ZRVhJZDcNFO-VFA>
    <xmx:8ycXax-jGUdtztpCKv2N2hbTn-jA_kE0BfcpjIMdEOQcZz0kYM9HPQ>
    <xmx:8ycXay6lRKfSSCQRPapftizlEvRRLjJookMboNCzT4kO_jxa0dlw0A>
    <xmx:8ycXazghwQbR5nobvI2OllniSYpKOV8AIr8CpLk0dkvVw28_qaUPVI3d>
Feedback-ID: iccae4b50:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id 654E4F60088; Mon,  7 Dec 2026 16:41:07 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: ACsle0jVJ7oJ
Date: Mon, 07 Dec 2026 16:40:47 -0500
From: "Chris Mason" <mason@kernel.org>
To: ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org,
 bpf@vger.kernel.org, netdev@vger.kernel.org
Cc: eddyz87@gmail.com, memxor@gmail.com, martin.lau@linux.dev,
 song@kernel.org, yonghong.song@linux.dev, jolsa@kernel.org,
 emil@etsalapatis.com, ihor.solodrai@linux.dev, john.fastabend@gmail.com,
 sdf@fomichev.me, davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 linux-kernel@vger.kernel.org
Message-Id: <20261207213431.15950-1-mason@kernel.org>
Subject: [PATCH bpf v2] bpf: Restore transport_header from csum_start
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

GSO packets are dropped on redirect if a BPF program has removed part of
their TCP header and put it back.

bpf_skb_net_hdr_pop() moves transport_header past the removed bytes, but
bpf_skb_net_hdr_push() doesn't restore it:

    bpf_skb_adjust_room()        /* removes 8 bytes of the TCP header */
      bpf_skb_net_hdr_pop()      /* transport_header = TCP header + 8 */
    bpf_skb_adjust_room()        /* adds them back */
      bpf_skb_net_hdr_push()     /* doesn't change transport_header */
    skb_do_redirect()
      qdisc_pkt_len_segs_init()  /* no TCP header there: packet dropped */

The fix used here is to set transport_header from csum_start when the
bytes are added back.

Packets that aren't CHECKSUM_PARTIAL have no csum_start, so they stay as
they are. So do tunnel packets.

Fixes: a9d08fe60fa7 ("bpf: Move the transport header with the moved headers")
Signed-off-by: Chris Mason <mason@kernel.org>
---
This is v2 of an AI generated fix for a low severity bug in my commit
a9d08fe60fa7, on top of bpf/master.  AI generated tests reproduce it, and the
packets arrive with the patch.

v1->v2:

- Restore transport_header in bpf_skb_net_hdr_push(), and only if it may have
  been removed.  v1 could move it outside the packet (Sashiko).
- The message says what stays as it is (BPF CI, Sashiko).

If a program removes both the IP and the TCP header, the packet isn't
CHECKSUM_PARTIAL any more, so it stays as it is too (Sashiko).

Two kinds of programs that work today can break.  If one removes TCP options for
good and then adds bytes behind the IP header, its packets can be dropped.  If
one puts the IP header back and then cuts the packet in front of the TCP header,
bpf_skb_change_tail() returns -EINVAL.

v1: https://lore.kernel.org/all/20261206235046.15950-1-mason@kernel.org/

 net/core/filter.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/net/core/filter.c b/net/core/filter.c
index 4e1e1b71049cd..a921ada402ef7 100644
--- a/net/core/filter.c
+++ b/net/core/filter.c
@@ -3408,7 +3408,7 @@ static int bpf_skb_generic_pop(struct sk_buff *skb, u32 off, u32 len)
  * bytes at @off. Both move the bytes in front of @off together with skb->data,
  * and leave the rest of the packet where it is. Return true if the transport
  * header is in the part that moves. A transport header that is equal to the
- * network header stays equal to it.
+ * network header stays equal to it, unless it was removed.
  */
 static bool bpf_skb_trans_hdr_moves(const struct sk_buff *skb, u32 off)
 {
@@ -3422,6 +3422,10 @@ static bool bpf_skb_trans_hdr_moves(const struct sk_buff *skb, u32 off)
 static int bpf_skb_net_hdr_push(struct sk_buff *skb, u32 off, u32 len)
 {
 	bool trans_moves = bpf_skb_trans_hdr_moves(skb, off);
+	/* bpf_skb_net_hdr_pop() leaves a removed transport header at @off. */
+	bool trans_removed = skb->ip_summed == CHECKSUM_PARTIAL &&
+			     skb->transport_header == skb_headroom(skb) + off &&
+			     skb->transport_header >= skb->csum_start;
 	int ret;
 
 	/* There's no need for __skb_push()/__skb_pull() pair to
@@ -3432,7 +3436,10 @@ static int bpf_skb_net_hdr_push(struct sk_buff *skb, u32 off, u32 len)
 	if (likely(!ret)) {
 		skb->mac_header -= len;
 		skb->network_header -= len;
-		if (trans_moves)
+		if (trans_removed)
+			skb_set_transport_header(skb,
+				max_t(int, skb_checksum_start_offset(skb), off));
+		else if (trans_moves)
 			skb->transport_header -= len;
 	}
 

base-commit: d14d00a5fea1ee2540be6a2238314b7ba1e41f86
