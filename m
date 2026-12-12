Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797042562;
	b=rCAPgd5C/P25L5s9bW38n3eOXyCR6tK8UWi2hBNqSwhkJscLICpx+q6tBmef/GXjVYqs
	 E2g40W3VQ9H5ajGYJewxTEWOiqeh1h0i25rYZBEmxoKPWCixdSdY5pdQAMFYb7QsjONT6
	 31/QuJDHjNPXnfFzoPutN5oSei8xbgYEXlLOUnosv6iPYGUY9iQwtfTIwJeauR1STd4FR
	 TjPvsJ/Ot5npAUlsnSXtaJttGPk/Aj6eHCwAUwjCa25Q2rPnh20EB7V+zhEOqg6hs1Yis
	 Psyt/B1dgL4O4D2WoPyYjkOHVJ8vB1W+/GSDbdZUgvdAROlxSQ7ph4wPHfmXSQZo0ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797042562;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=33tq5Xzk6ntT+hwZbCSR/abZ00J0nDSsZNkSLqynxC0=;
	b=SwsAiiKLZ8z6k9m/ecRKOJb214RQA2/V0WO08keDQpyM1BO6F/f1f6J15y4s2PhWg5ke
	 iXoiUgO7sGRY9vI/ANJh2AaB8di5HEpNTD8am6S1j67HpyIzc+Cav5DdgkiVa+sH3Uqxz
	 Zt9b9qlTfQV74MeywLd53GXF2CGHCTD/U68g4/eSR07fp+q9Q4UMSnfguFxqGzB+nkuG1
	 tTz6FTTGj53I2zjsszUdx+ilAUUpjzhMlFmlNfonjmpY/ybbv0zp36PH16wXA33y9JDuN
	 ++yarpLCYntqk1AjtWF8wawOmuheAjfltZA9QydxPi4sosLw9cCCpEQ2ysiMQ2HH1Uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--tavip.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="BkOV/EFx";
	arc=none smtp.remote-ip=209.85.210.197
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F5D9606A6BE
	for <bpf@vger.kernel.org>; Sat, 12 Dec 2026 02:29:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F5D9606A6BE
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--tavip.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=BkOV/EFx
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8e2273d58baso986822b3a.1
        for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 18:29:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797042562; x=1797647362; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=33tq5Xzk6ntT+hwZbCSR/abZ00J0nDSsZNkSLqynxC0=;
        b=BkOV/EFxWktpwf/fFDNQXX3LOlvqhgWylCKEl8YRl1FOu7vgZ9ujviaxu2pZuAgENU
         ck9EO1Bt1luq/+LoR2+eJi/9MSOWU71p00Bx3COMphJtwzG/KSIIGRq7CsigShJjsF1J
         l7B6xEdXSVkxIfPQi32KsYcpYy5dQno34oUrMC9vVpNeAJF5zY77ADiuatMrg89R3LVO
         0/9CC1SHqDJ3Xre/a9Ckl3Q1uWBF3M4x6PRWr1dzjzVOEtZHAAL8CKCRrTXCb4Og84Ss
         I+le25Qw9+t4K47B/NhRDKH4mV+D0W1Mtmjd7Z8y/yUKKJvsrUvuCOjn97EZLEynXlBn
         8eZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797042562; x=1797647362;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=33tq5Xzk6ntT+hwZbCSR/abZ00J0nDSsZNkSLqynxC0=;
        b=Owo/fLpiEmbLQSEJjEJV+5OOiuzaEhgokPuC/hOmERXqb//d84LS4RMahZiHACbdi7
         50DsWaTK+ZG+R8QUsP1iko72yRl3aVzsKuwUDd5brD5z+UyvCuEy6/wdZVMpiTjmz15y
         s5YjCNKjHIj7Hbgh2pkX0AD/uIfec81tXmFTsAY6DuZnv95NxLcplKNwsrSLOo8mIRPy
         SnJKETzwpiP4WkkWqxwyN2YgyCl4Z9SPC+OMfvIackE+kvYHwJ13zPFgRoRifzxJ6orL
         5QvnK4U3zWrD2xgGWYu38UjXNTtS2+2WIjnmmorTSE1J+v5mx49WnExRt2K/oyn5GTNC
         pvwg==
X-Forwarded-Encrypted: i=1; AL+hErEQW7XYHgWR0dncuiqdPWDxsZcywHjV3DZM50F5TYTKhis5eqna8BejPMypWfTw/1/1WXw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGgi9IjA14+7qNIcae4wMoyGwKOXOF/bHqMYnwbz6cTlELwSJvM
	UhSkvmYk37HZIYTKkVE4ItAFdbsuNOrmx+XY387hwGeS2nYAs8uFFCuX33bIYnwmy8+p0jZC7a8
	qSA==
X-Received: from pjbjo4.prod.google.com ([2002:a17:90b:1404:b0:3b4:1a46:d2f4])
 (user=tavip job=prod-delivery.src-stubby-dispatcher) by 2002:a17:90b:3b85:b0:3b1:4018:bfdd
 with SMTP id 98e67ed59e1d1-3b8e0402566mr359486a91.7.1797042561497; Fri, 11
 Dec 2026 18:29:21 -0800 (PST)
Date: Sat, 12 Dec 2026 02:29:13 +0000
In-Reply-To: <cover.1797037761.git.tavip@google.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <cover.1797037761.git.tavip@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <a6163c52c7d179697f5159f68dccc42fa455dd90.1797037761.git.tavip@google.com>
Subject: [PATCH net v4 6/9] net: skbuff, skmsg, strparser: reject unreadable frags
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
- BPF_SK_SKB_VERDICT ingress (__SK_PASS) calls skb_to_sgvec() via
  sk_psock_skb_ingress_enqueue(), populating scatterlist entries with
  NULL sg_page pointers that oops in copy_page_to_iter() on recvmsg().
- BPF_SK_SKB_VERDICT redirect panics in skb_splice_from_iter() via
  __skb_send_sock().
- BPF_SK_SKB_STREAM_PARSER hits skb_to_sgvec() and livelocks in
  sk_psock_backlog(), which retries skb_linearize() on any negative
  return.
- strp_recv() maps mid-message pskb_pull() failures to -ENOMEM,
  re-queuing indefinitely, and can chain skbs with mismatched
  readability onto head->frag_list.
- skb_try_coalesce() steals an unlocked linear head_frag as a struct
  page into to_shinfo->frags[] even when both skbs are unreadable,
  mixing struct page and net_iov frags (flagged by Sashiko).

Fix these paths while preserving the invariant that skb->unreadable is
uniform across an skb and its entire frag_list:

- Return -EFAULT from __skb_to_sgvec() as soon as the requested range
  extends beyond the linear head of an unreadable skb (matching
  skb_copy_bits() and running before any sg_is_last() check).
- Reject ranges extending beyond skb_headlen(skb) on unreadable skbs
  up front in __skb_send_sock() in O(1) so no linear prefix is sent
  before returning -EFAULT.
- In sk_psock_skb_ingress_enqueue(), propagate non-EMSGSIZE errors and
  return -EFAULT before linearizing an unreadable skb.
- In strp_recv(), abort with -EFAULT when appending an skb whose
  readability differs from strp->skb_head or when pskb_pull() fails on
  an unreadable skb.
- Refuse coalescing an unreadable skb with non-zero linear head data in
  skb_try_coalesce() so from->head is never spliced as a struct page
  alongside net_iov frags.

Found by code inspection while developing per-socket devmem RX. The
sockmap crash and livelock were reproduced on netdevsim, and the
underlying helpers are covered by the accompanying net_test KUnit tests.

Fixes: 65249feb6b3d ("net: add support for skbs with unreadable frags")
Signed-off-by: Octavian Purdila <tavip@google.com>
---
 net/core/skbuff.c         | 13 ++++++++++++-
 net/core/skmsg.c          | 18 ++++++++++++------
 net/strparser/strparser.c | 10 ++++++++++
 3 files changed, 34 insertions(+), 7 deletions(-)

diff --git a/net/core/skbuff.c b/net/core/skbuff.c
index 8ac7ad1378a12..351cb65237047 100644
--- a/net/core/skbuff.c
+++ b/net/core/skbuff.c
@@ -3351,6 +3351,10 @@ static int __skb_send_sock(struct sock *sk, struct sk_buff *skb, int offset,
 	unsigned short fragidx;
 	int slen, ret;
 
+	if (unlikely(!skb_frags_readable(skb)) && len > 0 &&
+	    offset > (int)skb_headlen(skb) - len)
+		return -EFAULT;
+
 do_frag_list:
 
 	/* Deal with head data */
@@ -5391,6 +5395,9 @@ __skb_to_sgvec(struct sk_buff *skb, struct scatterlist *sg, int offset, int len,
 		offset += copy;
 	}
 
+	if (unlikely(!skb_frags_readable(skb)))
+		return -EFAULT;
+
 	for (i = 0; i < skb_shinfo(skb)->nr_frags; i++) {
 		int end;
 
@@ -6348,7 +6355,11 @@ bool skb_try_coalesce(struct sk_buff *to, struct sk_buff *from,
 	if (skb_frags_readable(from) != skb_frags_readable(to))
 		return false;
 
-	if (len <= skb_tailroom(to) && skb_frags_readable(from)) {
+	if (unlikely(!skb_frags_readable(from))) {
+		/* Avoid stealing @from's head page into unreadable @to. */
+		if (skb_headlen(from))
+			return false;
+	} else if (len <= skb_tailroom(to)) {
 		if (len) {
 			if (unlikely(skb_copy_bits(from, 0,
 						   skb_tail_pointer(to),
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
index 9c1559d7923f2..02ef74bcc2635 100644
--- a/net/strparser/strparser.c
+++ b/net/strparser/strparser.c
@@ -102,6 +102,11 @@ static int strp_recv(read_descriptor_t *desc, struct sk_buff *orig_skb,
 	head = strp->skb_head;
 	if (head) {
 		/* Message already in progress */
+		if (unlikely(skb_frags_readable(head) !=
+			     skb_frags_readable(orig_skb))) {
+			strp_parser_err(strp, -EFAULT, desc);
+			return 0;
+		}
 		if (unlikely(orig_offset)) {
 			/* Getting data with a non-zero offset when a message is
 			 * in progress is not expected. If it does happen, we
@@ -115,6 +120,11 @@ static int strp_recv(read_descriptor_t *desc, struct sk_buff *orig_skb,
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
-- 
2.56.1.987.g2ec0ab4260-goog

