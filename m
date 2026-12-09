Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796785637;
	b=XHXt+TIzga3uScvC/wSjb5plLQ5Yvc5VDU987pTjIR8h0nS6E2dm59E36TDRAmn4Oc3/
	 mkx41aCmig/qBNtO74UIxwAWf/f2/LuNMISCfasfTcf91CdknQjhrQt7S3dom0v8It4sB
	 mHIAemxUezekpNUOq+wDwFNtKo/SD/pDDdjCkzMWymL8B/3MLnDSaA/gGobTrpjRYN66l
	 BBUxhJAlkvS5AjXG78SjH4d+9TekvXAj1alhABUh6FZC/9MNogmOU+eer6E7+PEKFvkAI
	 7MuV4yzr0JzMTblCSqQnmvSzGExl7LV3LuVg/1O0V1IsND2wPfR8mERVYZ2EfsldG9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796785637;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=uedQiBcKQ8q/xBa6ai/EEMb58koAHmi2CCt2LHKAw3w=;
	b=Uy2YyjOFPUfCuYgXZCGDAdeAtVD8js03nAq8su4YDLhrIWShKd0L6ZImFmFATMmJU6P5
	 I8RidS4G/SYxmZYgT/NX5/E9MoSe9RRfAVcqQODkxHRm/fNOWgA1W7LjATS3xYucLOywx
	 br9xdrpYprSqnWA+9lURMrWdaMX7Bxa6HevrJshhb76ibtpYnZ/oIzR+5clNm+ue3+FBB
	 rXeaKmkAI1U3DNQ1BTOV+ee9174Xv7bgExdvNOBMPVZ+dJuA+V0nM6DFOK1TKG/KRopa6
	 i0PobP6P8klI46WfuAcsM1aOj+rwGGPNenUi+X7Kb2vhi0ndnE1AU7u6j6G3HVtVDMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--tavip.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VuQfn82L;
	arc=none smtp.remote-ip=209.85.167.197
Received: from mail-oi1-f197.google.com (mail-oi1-f197.google.com [209.85.167.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 745F7606A33F
	for <bpf@vger.kernel.org>; Wed,  9 Dec 2026 03:07:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 745F7606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--tavip.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VuQfn82L
Received: by mail-oi1-f197.google.com with SMTP id 5614622812f47-4cc89e86e4dso625170b6e.2
        for <bpf@vger.kernel.org>; Tue, 08 Dec 2026 19:07:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796785636; x=1797390436; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uedQiBcKQ8q/xBa6ai/EEMb58koAHmi2CCt2LHKAw3w=;
        b=VuQfn82LOyJX2P+12EtNS+H4WuP/CQOUU/McF+W+AfaRbkDsQBErfg+LxiGg6cbwuV
         SI3RqReI0G8bqQAU6G17CewhD+hWNB4AM0kD4jNE8Z7DQ71uIoSJzqVekKXFNhn1CV9t
         kb3WCBKJjq6WdHW2JBUs76IsSJH0mEx9Q9G9xHdSl5dukakwrEcvVL6Cnrojq271WM+U
         DQ/r8tWY/GaKN1amnYC7MXsThWqMBZSd4/etZao3Uh5wzxhFy/olFv8QBp73Kug8DBT+
         7TAX/pzwlYrpWDTBu3uxRVwc8xZTbj1XfEkx3plNGhidk5KpQCa0KCfyb97JqEPxYuGv
         KAZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796785636; x=1797390436;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uedQiBcKQ8q/xBa6ai/EEMb58koAHmi2CCt2LHKAw3w=;
        b=u/xkhv0MIpyNyvyta4GHMAv4DADeLlA5yG/aKTyu6e5lue+A5CGxYBeQY8iz9Luia+
         sDU6X9kg08Bahl1nCWfCvo8l/8yCwOzhBC5Eb1tNu8e65IYYH6RFYlx2mRHfcJp+vKyT
         FJSEalNf/6wIA2uGnz8Y0V76yoZbJZXE5XdcCOnz+NKK3WXRAQpey7eUxSC8V2ozVevr
         N5c5ZobT0r/W6HzUDYcTvzvbbW0+uwsklNne6DRSE8egYmS1r3yIxmTSoM6+DFTv/Lim
         28sDltSBwn1n5Cz+kFAku40Xo6KsVxCeS0sVh6ipTVtK3QbWsNNvjINwrHiOS2vPBxmY
         oogA==
X-Forwarded-Encrypted: i=1; AL+hErG1NlM1BTcNsjDcsbG95oKQqnQKL54Ee3Jxas8zVenWWrr1mii6H/O3HC534PDq7FZSqHU=@vger.kernel.org
X-Gm-Message-State: APuU4Z9DzSvwYb0byR1FtWumjqdnC4EJbgtcyXEaf+9+C36aHCtaYqvH
	uTte9RC7PeLFhg53qP/7IneSdv308s81CFmBtTOuzOEKNKa2D0YwKV0kSC+qYvtGMtgo7LbLaAg
	o6w==
X-Received: from iojj9.prod.google.com ([2002:a05:6602:8209:b0:9ea:3f2b:3781])
 (user=tavip job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:199f:b0:503:8f9d:f11a
 with SMTP id 5614622812f47-57f93e7328dmr1239716b6e.29.1796785633706; Tue, 08
 Dec 2026 19:07:13 -0800 (PST)
Date: Wed,  9 Dec 2026 03:07:00 +0000
In-Reply-To: <cover.1796769075.git.tavip@google.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <cover.1796769075.git.tavip@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <f38ba057d5684bed667334d5880835d9f1335ad3.1796769075.git.tavip@google.com>
Subject: [PATCH net v3 5/8] net: skbuff, skmsg, strparser: reject unreadable frags
From: Octavian Purdila <tavip@google.com>
To: netdev@vger.kernel.org, "David S . Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>
Cc: Mina Almasry <almasrymina@google.com>, Narcisa Vasile <narcisav.kernel@gmail.com>, 
	Stanislav Fomichev <sdf@fomichev.me>, Kaiyuan Zhang <kaiyuanz@google.com>, David Ahern <dsahern@kernel.org>, 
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
index c854bfa850f35..0bcad36c437b3 100644
--- a/net/core/skbuff.c
+++ b/net/core/skbuff.c
@@ -3340,6 +3340,41 @@ static int sendmsg_unlocked(struct sock *sk, struct msghdr *msg)
 	return sock_sendmsg(sock, msg);
 }
 
+static bool skb_send_sock_readable(const struct sk_buff *skb, int offset,
+				   int len)
+{
+	const struct sk_buff *head = skb;
+
+	if (likely(skb_frags_readable(skb)))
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
@@ -3350,6 +3385,9 @@ static int __skb_send_sock(struct sock *sk, struct sk_buff *skb, int offset,
 	unsigned short fragidx;
 	int slen, ret;
 
+	if (unlikely(!skb_send_sock_readable(skb, offset, len)))
+		return -EFAULT;
+
 do_frag_list:
 
 	/* Deal with head data */
@@ -5398,6 +5436,9 @@ __skb_to_sgvec(struct sk_buff *skb, struct scatterlist *sg, int offset, int len,
 		end = start + skb_frag_size(&skb_shinfo(skb)->frags[i]);
 		if ((copy = end - offset) > 0) {
 			skb_frag_t *frag = &skb_shinfo(skb)->frags[i];
+
+			if (unlikely(!skb_frags_readable(skb)))
+				return -EFAULT;
 			if (unlikely(elt && sg_is_last(&sg[elt - 1])))
 				return -EMSGSIZE;
 
@@ -5452,8 +5493,8 @@ __skb_to_sgvec(struct sk_buff *skb, struct scatterlist *sg, int offset, int len,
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

