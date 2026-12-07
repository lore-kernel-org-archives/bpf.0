Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796674134;
	b=FawY3lOd6U8pQCgIlPu15ICpuRLype9S61y1cR7/WD00PbYx8uYcRx8y86RPhRpMgnQd
	 Qg0YEW/VU3OvhHYsmphOz9CepDpZBYBfGznatot79wMmNWXSQgTNp/LuNhJn8A2RsanXG
	 2MMKSDRbwSIiR24KtnVLnLbUXxcOHkJ7Jov/qnnOAJq+6zM6/Hm6S2MxvjBtBT46o0lqW
	 rmG+E5BC2e/ZtBrJE5EHV3Y+t+I4K8WgHf/Vevpf+mIF/V/rdCJV3Su9AtgnzUVo3BGgm
	 ZHIM2bJiDmrG7m9/sMubpQsVXjrL3CpS6gt+L4hRpUbRS1eqgCSTgUYxyVdJ82v89iQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796674134;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=crJNgUoU9QeMTW1s+5ny7PAZwyR46L+4MpoHybr5NpI=;
	b=YtBgoJGfRkCHA31GVXjqiTlXIbmgE1SZVoATnk/CCRCUL3iUuzcSyI+h34UsxAOevjee
	 d76MqqdhfRosuEDx7qZm26WKN/+he5jXuPRiUPs+Js+OY7xoASGTjSZfemueAt1YSsZAj
	 fnnjJgkJfYzfhuypYwRg8k7QjtJRpzjEgJq+YHAxJFbnDq8MS3wfQZx9/p9mTPfFogulL
	 5M31yJULMjGg19T9v4v1GrAbykYidvPr7qFXE6gHguFs4yVGiDCjCOK/a8ryDXBR9fUmr
	 xcVhAvl9cgFNOFtAfR2dwkon84EyW/C8WVLSvN6jhTXjysIMaTnAKp7tWJ/hWBNgpaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--tavip.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="miA/lKd+";
	arc=none smtp.remote-ip=209.85.215.198
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3A28606A689
	for <bpf@vger.kernel.org>; Mon,  7 Dec 2026 20:08:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3A28606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--tavip.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=miA/lKd+
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-cdb91e288d7so3259662a12.3
        for <bpf@vger.kernel.org>; Mon, 07 Dec 2026 12:08:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796674133; x=1797278933; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=crJNgUoU9QeMTW1s+5ny7PAZwyR46L+4MpoHybr5NpI=;
        b=miA/lKd+IRiHEvALfrXt9ciXHmUxq6ll4QkuFh2avO50XJUPI87ND6bQD5GmYu/fG3
         aIuePCoqBHMXYzXtkUdCOIPNbNOwueIH2C5YlcjtEmtg/hNo6tXdgB4hXKC3UVIla/Z3
         dZ9dVPobqfngIrkOyNuSrNTvbax93Pi6XEHP0otuhlTyXfxqrepccrneMDgxonIuGCDK
         1iHQHQwnSbgb0fHon0a+J9C4s5edBGW7bW3u6D+5bnt07NKfAR0W8O+QFGJnwP9Ry1w1
         29kSWBlvd9E/BDUTKb9/EX4AhfjhxD2GgzXewuxys88scl6EYFzGVJyMj95DwA3w1lKl
         sA3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796674133; x=1797278933;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=crJNgUoU9QeMTW1s+5ny7PAZwyR46L+4MpoHybr5NpI=;
        b=nvY/FNnJ+P/vsKjT4qz6ixy340XbNR1ee/eHVy/F9yq101ZKD7ZwmiyIaA6Zg1yrgk
         GRCNZSxN00JBimJobTTHR3fDBHpv28EfmmnU7wxWbJa1GU9zt5hTcSI+w6ZOPU2ARNYw
         W9EFXj28zXe0uZFqSUEAjSE0/UcH3dY3vdNROW1gJGvdmuLbDOeHpO8CABiLMIIYkKTD
         8PMB6NL7xuRiYIcOuElp6XP3pC5DitOeQeAtaluODwHjNHUsgd23vw7rTEhtRJG4BLMt
         ptQiDtqgGHv7+q+8vLpE5DVQigEirIxss1Myk6eRjQg/sqRiGHyD6p6sm/jOtG+XauXQ
         O2eQ==
X-Forwarded-Encrypted: i=1; AL+hErEM1YBTaz6FcJaoHCDdxInXSWyjx0X17tmSFqoCBFTzpFhlGbqa04GkSE4ibDi0ypd2eq8=@vger.kernel.org
X-Gm-Message-State: APuU4Z9Ghs4sA2bm+2+7XHgh//zWAUx64sheztlCgTDazRABy7Qzc4Gj
	iSRp+up2Jl2vyk7vV9JAfJsss3SJ2BnOd1A14qLOOAX+RUYBh3y6qnzbcPVX8CTEhLPBS7pV+5n
	f3w==
X-Received: from pgfw4.prod.google.com ([2002:a63:c104:0:b0:cda:d173:c131])
 (user=tavip job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6a20:5614:b0:41a:c775:b20
 with SMTP id adf61e73a8af0-41ac775114emr364321637.44.1796674132972; Mon, 07
 Dec 2026 12:08:52 -0800 (PST)
Date: Mon,  7 Dec 2026 20:08:41 +0000
In-Reply-To: <cover.1796673102.git.tavip@google.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <cover.1796673102.git.tavip@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <3f5c2ab345245e8036dbd071a25c675b940356ca.1796673102.git.tavip@google.com>
Subject: [PATCH net v2 5/8] net: skbuff, skmsg, strparser: reject unreadable frags
From: Octavian Purdila <tavip@google.com>
To: netdev@vger.kernel.org, "David S . Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>
Cc: Mina Almasry <almasrymina@google.com>, Stanislav Fomichev <sdf@fomichev.me>, 
	Kaiyuan Zhang <kaiyuanz@google.com>, David Ahern <dsahern@kernel.org>, 
	Ido Schimmel <idosch@nvidia.com>, John Fastabend <john.fastabend@gmail.com>, 
	Jakub Sitnicki <jakub@cloudflare.com>, Jiayuan Chen <jiayuan.chen@linux.dev>, 
	Sabrina Dubroca <sd@queasysnail.net>, Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
	Jesper Dangaard Brouer <hawk@kernel.org>, Herbert Xu <herbert@gondor.apana.org.au>, 
	Edward Cree <ecree.xilinx@gmail.com>, bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

__skb_to_sgvec() and __skb_send_sock() assume paged fragments are
CPU-accessible struct pages and pass skb_frag_page() to sg_set_page()
and bvec_set_page().

With queue-based devmem RX (NETDEV_CMD_BIND_RX + flow steering),
unreadable net_iov skbs can reach these paths via kTLS TLS_RX or a BPF
sockmap attached to the receiving socket:

- kTLS TLS_RX calls skb_to_sgvec() via tls_decrypt_sg().
- BPF_SK_SKB_VERDICT redirect panics in skb_splice_from_iter() via
  __skb_send_sock().
- BPF_SK_SKB_STREAM_PARSER hits skb_to_sgvec() and livelocks in
  sk_psock_backlog(), which retries skb_linearize() on any negative
  return.
- strp_recv() maps mid-message pskb_pull() failures to -ENOMEM,
  re-queuing indefinitely, and does not propagate skb->unreadable onto
  head when chaining onto head->frag_list.

Fix these paths as follows:

- Return -EFAULT from __skb_to_sgvec() when the requested range touches
  unreadable frags.
- Pre-validate the requested range in __skb_send_sock() so no linear
  prefix is sent before returning -EFAULT.
- In sk_psock_skb_ingress_enqueue(), propagate non-EMSGSIZE errors and
  return -EFAULT before linearizing an unreadable skb.
- In strp_recv(), abort with -EFAULT when pskb_pull() fails on an
  unreadable skb, and propagate head->unreadable across frag_list
  appends.

Found by code inspection while developing per-socket devmem RX. The
sockmap crash and livelock were reproduced on netdevsim, and the
underlying helpers are covered by the accompanying net_test KUnit tests.

Fixes: 65249feb6b3d ("net: add support for skbs with unreadable frags")
Signed-off-by: Octavian Purdila <tavip@google.com>
---
 net/core/skbuff.c         | 45 +++++++++++++++++++++++++++++++++++++--
 net/core/skmsg.c          | 18 ++++++++++------
 net/strparser/strparser.c |  6 ++++++
 3 files changed, 61 insertions(+), 8 deletions(-)

diff --git a/net/core/skbuff.c b/net/core/skbuff.c
index 8ac7ad1378a12..0399b93509d3c 100644
--- a/net/core/skbuff.c
+++ b/net/core/skbuff.c
@@ -3341,6 +3341,41 @@ static int sendmsg_unlocked(struct sock *sk, struct msghdr *msg)
 	return sock_sendmsg(sock, msg);
 }
 
+static bool skb_send_sock_readable(const struct sk_buff *skb, int offset,
+				   int len)
+{
+	const struct sk_buff *head = skb;
+
+	if (likely(skb_frags_readable(skb) && !skb_has_frag_list(skb)))
+		return true;
+
+	while (len > 0) {
+		int headlen = skb_headlen(skb);
+		int pagelen = skb_pagelen(skb);
+
+		if (offset < pagelen) {
+			int slen = min(len, pagelen - offset);
+
+			if (offset + slen > headlen &&
+			    unlikely(!skb_frags_readable(skb)))
+				return false;
+			len -= slen;
+			offset = 0;
+		} else {
+			offset -= pagelen;
+		}
+
+		if (skb == head)
+			skb = skb_shinfo(skb)->frag_list;
+		else
+			skb = skb->next;
+		if (!skb)
+			break;
+	}
+
+	return true;
+}
+
 typedef int (*sendmsg_func)(struct sock *sk, struct msghdr *msg);
 static int __skb_send_sock(struct sock *sk, struct sk_buff *skb, int offset,
 			   int len, sendmsg_func sendmsg, int flags)
@@ -3351,6 +3386,9 @@ static int __skb_send_sock(struct sock *sk, struct sk_buff *skb, int offset,
 	unsigned short fragidx;
 	int slen, ret;
 
+	if (unlikely(!skb_send_sock_readable(skb, offset, len)))
+		return -EFAULT;
+
 do_frag_list:
 
 	/* Deal with head data */
@@ -5399,6 +5437,9 @@ __skb_to_sgvec(struct sk_buff *skb, struct scatterlist *sg, int offset, int len,
 		end = start + skb_frag_size(&skb_shinfo(skb)->frags[i]);
 		if ((copy = end - offset) > 0) {
 			skb_frag_t *frag = &skb_shinfo(skb)->frags[i];
+
+			if (unlikely(!skb_frags_readable(skb)))
+				return -EFAULT;
 			if (unlikely(elt && sg_is_last(&sg[elt - 1])))
 				return -EMSGSIZE;
 
@@ -5453,8 +5494,8 @@ __skb_to_sgvec(struct sk_buff *skb, struct scatterlist *sg, int offset, int len,
  *
  *	Fill the specified scatter-gather list with mappings/pointers into a
  *	region of the buffer space attached to a socket buffer. Returns either
- *	the number of scatterlist items used, or -EMSGSIZE if the contents
- *	could not fit.
+ *	the number of scatterlist items used, -EMSGSIZE if the contents
+ *	could not fit, or -EFAULT if the range touches unreadable fragments.
  */
 int skb_to_sgvec(struct sk_buff *skb, struct scatterlist *sg, int offset, int len)
 {
diff --git a/net/core/skmsg.c b/net/core/skmsg.c
index 4089901a95812..9818f1703c267 100644
--- a/net/core/skmsg.c
+++ b/net/core/skmsg.c
@@ -554,16 +554,22 @@ static int sk_psock_skb_ingress_enqueue(struct sk_buff *skb,
 {
 	int num_sge, copied;
 
-	/* skb_to_sgvec will fail when the total number of fragments in
-	 * frag_list and frags exceeds MAX_MSG_FRAGS. For example, the
-	 * caller may aggregate multiple skbs.
+	/* skb_to_sgvec will fail with -EMSGSIZE when the total number of
+	 * fragments in frag_list and frags exceeds MAX_MSG_FRAGS, or with
+	 * -EFAULT when the range touches unreadable fragments.
 	 */
 	num_sge = skb_to_sgvec(skb, msg->sg.data, off, len);
 	if (num_sge < 0) {
+		if (num_sge != -EMSGSIZE)
+			return num_sge;
+
+		if (!skb_frags_readable(skb))
+			return -EFAULT;
+
 		/* skb linearize may fail with ENOMEM, but lets simply try again
 		 * later if this happens. Under memory pressure we don't want to
 		 * drop the skb. We need to linearize the skb so that the mapping
-		 * in skb_to_sgvec can not error.
+		 * in skb_to_sgvec can fit within MAX_MSG_FRAGS.
 		 * Note that skb_linearize requires the skb not to be shared.
 		 */
 		if (skb_linearize(skb))
@@ -1028,8 +1034,8 @@ static int sk_psock_verdict_apply(struct sk_psock *psock, struct sk_buff *skb,
 		/* If the queue is empty then we can submit directly
 		 * into the msg queue. If its not empty we have to
 		 * queue work otherwise we may get OOO data. Otherwise,
-		 * if sk_psock_skb_ingress errors will be handled by
-		 * retrying later from workqueue.
+		 * if sk_psock_skb_ingress errors it will be handled
+		 * (retried or aborted on hard error) from workqueue.
 		 */
 		if (skb_queue_empty(&psock->ingress_skb)) {
 			len = skb->len;
diff --git a/net/strparser/strparser.c b/net/strparser/strparser.c
index 9c1559d7923f2..a278902c6697a 100644
--- a/net/strparser/strparser.c
+++ b/net/strparser/strparser.c
@@ -115,6 +115,11 @@ static int strp_recv(read_descriptor_t *desc, struct sk_buff *orig_skb,
 				return 0;
 			}
 			if (!pskb_pull(orig_skb, orig_offset)) {
+				if (!skb_frags_readable(orig_skb)) {
+					kfree_skb(orig_skb);
+					strp_parser_err(strp, -EFAULT, desc);
+					return 0;
+				}
 				STRP_STATS_INCR(strp->stats.mem_fail);
 				kfree_skb(orig_skb);
 				desc->error = -ENOMEM;
@@ -203,6 +208,7 @@ static int strp_recv(read_descriptor_t *desc, struct sk_buff *orig_skb,
 			head->data_len += skb->len;
 			head->len += skb->len;
 			head->truesize += skb->truesize;
+			head->unreadable |= skb->unreadable;
 		}
 
 		if (!stm->strp.full_len) {
-- 
2.56.1.987.g2ec0ab4260-goog

