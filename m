Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798799048;
	b=XOjSAW423M+pMXsDRPCty9IgL67S+1pzG5oj+qrXIbMaD9nQ4/UDm2yoQgadZ+GoHzpX
	 3Hq1zUaxNmYnFGfmeGlwoXJoS7JrZcFiK18kW+6HTLgmgNsoZGv0KtvkTjqRbGtr+voHX
	 sImLjiVHo/gSW3COYwnje5lOkaEGMubGrEsG7bCBYrsJuvpprGqmkhoLxCD2Yf0o0cGLx
	 EbataSHUEhSklj0OaThRgoltJM+qRH8w+BhrNhz7xRPGZMjjP1ydLIOnakGrOmSA1vNxN
	 n5KKyGnh0TgMIbIBczxKeGlTAUT4qWUodvyohLEAn+GjknKd2PZA3ziVeWQADiNUcPQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798799048;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=9RsdXjHT1oQllOpBUXwSiSKatKFpoikzb8ip/JB0maM=;
	b=N5uQ6S+EuSHALnFQCHyJwscoqIwhM/7wCYeAz4M6O7WfwCgIEMZxPIz97m/KiF7C2mTr
	 hiwJxODaK97h6aBmcVQK+5vrLU6JJbOvh2hOL+Q4RMTJo+qwKc4qQ9y4EEW99+Sx5bviU
	 2qZFaQA0wNWOC0FbECAM55ije8zeqJ2CYU9DCIz/vuKG2EB6KBfx/GuhlhD4+I1k0iFSy
	 A5L9HxWBMprYfe9xVAOxBQQYMEeex0LEp+O7qOWVMKoujxMnyp7DJBNz8QpVC/3YQp6kU
	 FCYEBg3KMymEbU9SdEMgzJnVypQPuJ70p1HmwghrL64r29UmaVj7bDJdY/4IOxnTR6w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MuLjXEZR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28ECD606A68A;
	Fri,  1 Jan 2027 10:24:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MuLjXEZR
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798799047;
	b=VA9NirBd4QuSO1SeDk5aOtfGeNfbJftOzeUu6wWPKQ7loPXcC1brmeph78cAOm1ZN6Wx
	 JVTKX3w6NyfsGlDHRPSHQCJMNARsczb7TbLLBN0iPDYlylKMKWge0pfmAx+AmXAJpcFGp
	 AIzKI/IcQOgNcs45enV4kydhnYvOdAaXT5UPFWmNdZYAXK/hSIsG5HAM2VQf3woyTPuJI
	 s5/VaaWrQUUrMvqjFCeEGxDYtWlzo0nMTJIe1W3f7wFAWa5Ta7tw294YbHsF8BhzSBjK6
	 lrkWkSYZ3egE5m/yAwBLSAlFlUuLMR9AVPFVTCO4WGmBbFzu1V4Ivu4JmhRjvB7xBag==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798799047;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=9RsdXjHT1oQllOpBUXwSiSKatKFpoikzb8ip/JB0maM=;
	b=nD31RlqjWYlUDYgT9xADlh1zKzzEquvLRuCSCXsWJyq3uZasFPmnT0hOLAtmpqGFNlKG
	 oJI+GsTNW8+v9R0jEWDUOiNAs+hX+NG4IAiJflk5aPurupG4TQHCDgX2veBeykWh62ksw
	 L27N51zNQsiu6JHW0Qg09qu4gzL+g9+sQDhz7AXOEquNDq2WqxzZzdki8gJT3Xj45vE6p
	 sjwO+sV/IvGvtLpC1IkdtjG21pQnd25OnPZw8qxwWaoestqy0/wfYGo9cfQ9YzkLfncBs
	 PztyM//zvVixpAP2w5W4xCvRtsA+UEV5ae91wzpEhKGEk80Vlh7D+UhGrXvkBnEG9Wg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0D9A41F000D3;
	Fri,  1 Jan 2027 10:24:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798799047;
	bh=9RsdXjHT1oQllOpBUXwSiSKatKFpoikzb8ip/JB0maM=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=MuLjXEZRrORjTziFf0+on4Jz/gynVdMcTmEqZHj6kQHYRa7cxykNcWGaB61FEqoID
	 JAZhrefR7zOo09hmu1kCYRtZR+YgoUU+qHNlwTX0zpOyApq8Y1SfRD0iHL0R0u7TCQ
	 bMnny3FMJM2QX+8Wr4+0nXcPje8S4CDzMHrD4Ww+tHvvd0L2WVLcncT/5GC97BFjy0
	 rk94b+245dNkWWCuo8dM3SVkN1QnLw/HPg9yZ0zpwjZp2uPwc3xpUv5g2lMhODa5FE
	 OnLJj75XyPSzqBm2v19qGygH0JRHmi8CGPLBbWrIKfhLno5phm25btIRbZs1tOJuCi
	 T8/EpDz9o+8QQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5CE6E55051;
	Fri,  1 Jan 2027 10:24:06 +0000 (UTC)
From: James Sawyer via B4 Relay <devnull+james.jamessawyer.co.uk@kernel.org>
Date: Fri, 01 Jan 2027 10:24:03 +0000
Subject: [PATCH net v3] net: gro: charge header pulls to the socket that
 owns the skb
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
Message-Id: <20270101-gro-truesize-v3-1-651863c23827@jamessawyer.co.uk>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/23NTQ7CIBAF4KsY1tIA/SG48h7GBaVDS43FAK3Wp
 neX4saYLt/kzfcW5MEZ8Oh0WJCDyXhjhxjy4wGpTg4tYNPEjBhhFWWM4dZZHNwI3rwBQ54XUoB
 WtKQovjwcaPNK3AUNEND1e/Rj3YMKG7TVOuODdXManWgq7/sTxRRXtGi0EppwBude3sF7+ZzBZ
 cpm4y1NTOwXEX8Ii0hdEi4Erwlv1B6yrusHMR+qUwwBAAA=
X-Change-ID: 20261222-gro-truesize-e334a9efc151
To: "David S. Miller" <davem@davemloft.net>, 
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, 
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, 
 Simon Horman <horms@kernel.org>, Alexei Starovoitov <ast@kernel.org>, 
 Daniel Borkmann <daniel@iogearbox.net>, 
 Jesper Dangaard Brouer <hawk@kernel.org>, 
 John Fastabend <john.fastabend@gmail.com>, 
 Stanislav Fomichev <sdf@fomichev.me>
Cc: netdev@vger.kernel.org, bpf@vger.kernel.org, 
 James Sawyer <james@jamessawyer.co.uk>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798799045; l=6122;
 i=james@jamessawyer.co.uk; s=20261203; h=from:subject:message-id;
 bh=ypa6xmL7u87f06XNP5sUstRA4Xsv+nJybUS5AZ8lg4E=;
 b=GK61531r3ZJ4gUCY4jPp61ti6MzWpzcBN4msDVsONRIn55U48GY6TOULQtRBbX3DQbCYY/+ct
 f2Lz/TNmoNyBnW3vZR7usoCqZXpcnVVIMBBnLAoy2UCYcvaRDeMWjMx
X-Developer-Key: i=james@jamessawyer.co.uk; a=ed25519;
 pk=97d0xHacZOmlJXs5Pj8Vv8mVWW2CBNhqBLMVT3VQjis=
X-Endpoint-Received: by B4 Relay for james@jamessawyer.co.uk/20261203 with
 auth_id=1733
X-Original-From: James Sawyer <james@jamessawyer.co.uk>
Reply-To: james@jamessawyer.co.uk
Content-Transfer-Encoding: 7bit

From: James Sawyer <james@jamessawyer.co.uk>

pskb_expand_head() does not update the truesize of an skb that is owned by
a socket. GRO uses pskb_may_pull() to get at the headers, so when they
don't fit in the head, the head of such an skb grows without being charged
to the socket.

GRO relies on the truesize when it merges. skb_gro_receive() computes what
is left for the frags as

	delta_truesize = skb->truesize - SKB_TRUESIZE(skb_end_offset(skb));

For example, an IPv6 TCP packet with 12 extension headers of 2048 bytes and
1000 bytes of data, sent from an AF_PACKET socket over veth with only the
Ethernet header in the linear part, is charged 29568 bytes. After GRO has
pulled the headers, the head alone needs 33024 bytes, so delta_truesize
wraps. Each merged skb then uncharges more than was charged. With 12 such
packets, sk_wmem_alloc underflows:

  refcount_t: underflow; use-after-free.
  refcount_t: saturated; leaking memory.

The socket is then never freed, and keeps its network namespace alive. A
user who can create a user namespace can set this up.

If the charge covers the head but not all of the data, the packet is only
undercharged, and skb_try_coalesce() warns about delta < len when TCP
queues it. A single packet that isn't merged can trigger that too.

Charge the growth to the socket, like skb_expand_head() does. Use the new
helper for all pulls in the GRO engine, and in the fraglist path of UDP.

The bug was found with a fuzzer. An AI assistant (Claude) was used for the
analysis, the patch, the tests and this description.

Fixes: 5e10da5385d2 ("skbuff: allow 'slow_gro' for skb carring sock reference")
Signed-off-by: James Sawyer <james@jamessawyer.co.uk>
---
v3 is a different fix, as suggested by the review of v2. v2 was not
enough: when the packet that GRO holds was the one with the enlarged head,
the merged packet was still undercharged.

Tested on net (a3aa9c4fb370) on arm64 with KASAN, with crafted packets from
AF_PACKET sockets over veth and from tap and tun with IFF_NAPI: TCP and UDP
over IPv6 with extension headers and over IPv4 in Geneve with options, for
local delivery, routing and bridging, with and without fraglist GRO. I
compared the truesize of each packet that left GRO with the memory it
holds. In the runs where a head grew, it was too small in 180 of 180 runs
without the patch and in none of 120 with it.

Not tested: real NICs, x86, performance, and skbs owned by a TCP socket.
---
Changes in v3:
- Charge the growth of the head to the socket when GRO pulls headers,
  instead of changing how skb_gro_receive() merges (Sashiko).
- This also fixes the single packet that v1 and v2 left out.
- New title, and new numbers in the commit message from the current tree.
- Link to v2: https://patch.msgid.link/20261229-gro-truesize-v2-1-b507997b07dc@jamessawyer.co.uk

Changes in v2:
- Also take the merge path if the remaining charge is smaller than the
  payload (Sashiko).
- Drop the claim that the truesize of the aggregate stays accurate.
- Link to v1: https://patch.msgid.link/20261222-gro-truesize-v1-1-614dfc9f072e@jamessawyer.co.uk
---
 include/net/gro.h      | 22 +++++++++++++++++++++-
 net/core/gro.c         |  4 ++--
 net/ipv4/udp_offload.c |  2 +-
 3 files changed, 24 insertions(+), 4 deletions(-)

diff --git a/include/net/gro.h b/include/net/gro.h
index 7a19d44864563..94f04de1c56e7 100644
--- a/include/net/gro.h
+++ b/include/net/gro.h
@@ -10,6 +10,7 @@
 #include <linux/skbuff.h>
 #include <net/udp.h>
 #include <net/hotdata.h>
+#include <net/sock.h>
 
 /* This should be increased if a protocol with a bigger head is added. */
 #define GRO_MAX_HEAD (MAX_HEADER + 128)
@@ -169,11 +170,30 @@ static inline void skb_gro_frag0_invalidate(struct sk_buff *skb)
 	NAPI_GRO_CB(skb)->frag0_len = 0;
 }
 
+/* pskb_may_pull() for GRO. pskb_expand_head() does not update the truesize of
+ * a socket-owned skb, so charge the growth of the head to the socket here.
+ */
+static inline bool skb_gro_pull_header(struct sk_buff *skb, unsigned int hlen)
+{
+	unsigned int osize = skb_end_offset(skb);
+	unsigned int delta;
+
+	if (!pskb_may_pull(skb, hlen))
+		return false;
+
+	delta = skb_end_offset(skb) - osize;
+	if (unlikely(delta && is_skb_wmem(skb))) {
+		refcount_add(delta, &skb->sk->sk_wmem_alloc);
+		skb->truesize += delta;
+	}
+	return true;
+}
+
 static inline void *skb_gro_header_slow(struct sk_buff *skb, unsigned int hlen,
 					unsigned int offset)
 {
 	skb_gro_frag0_invalidate(skb);
-	if (!pskb_may_pull(skb, hlen))
+	if (!skb_gro_pull_header(skb, hlen))
 		return NULL;
 
 	return skb->data + offset;
diff --git a/net/core/gro.c b/net/core/gro.c
index c093fe388dfe8..7828c281bc18a 100644
--- a/net/core/gro.c
+++ b/net/core/gro.c
@@ -246,7 +246,7 @@ int skb_gro_receive_list(struct sk_buff *p, struct sk_buff *skb)
 		return -EINVAL;
 
 	skb_gro_frag0_invalidate(skb);
-	if (!pskb_may_pull(skb, skb_gro_offset(skb))) {
+	if (!skb_gro_pull_header(skb, skb_gro_offset(skb))) {
 		NAPI_GRO_CB(skb)->flush = 1;
 		return -ENOMEM;
 	}
@@ -472,7 +472,7 @@ static bool gro_try_pull_from_frag0(struct sk_buff *skb)
 		gro_pull_from_frag0(skb, grow);
 		return true;
 	}
-	return pskb_may_pull(skb, skb_gro_offset(skb));
+	return skb_gro_pull_header(skb, skb_gro_offset(skb));
 }
 
 static void gro_flush_oldest(struct gro_node *gro, struct list_head *head)
diff --git a/net/ipv4/udp_offload.c b/net/ipv4/udp_offload.c
index f6d29e82370d8..8d2234b2d45db 100644
--- a/net/ipv4/udp_offload.c
+++ b/net/ipv4/udp_offload.c
@@ -751,7 +751,7 @@ static struct sk_buff *udp_gro_receive_segment(struct list_head *head,
 		} else {
 			if (NAPI_GRO_CB(skb)->is_flist) {
 				skb_gro_frag0_invalidate(skb);
-				if (!pskb_may_pull(skb, skb_gro_offset(skb))) {
+				if (!skb_gro_pull_header(skb, skb_gro_offset(skb))) {
 					NAPI_GRO_CB(skb)->flush = 1;
 					return NULL;
 				}

---
base-commit: a3aa9c4fb37098bc972a552399045aedb911300c
change-id: 20261222-gro-truesize-e334a9efc151

Best regards,
--  
James Sawyer <james@jamessawyer.co.uk>


