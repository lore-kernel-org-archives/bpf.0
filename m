Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797042565;
	b=ZNiIHi9oxnx4F/NQEO+0UB6MHtWGrWcvkAtVnODgHrgOQQGAYMQd9xXhuazVtAp2EUtx
	 XyES+GM83D44JZpiyQdiyYHQ2S4GMM/zXVcgQ2WzifUOSHodyxYhjcB8WbTItXM707lBy
	 yAAGowtCe+Eo5W2xXEhwHe0GXjJHmqdgAmiiG8U9QtOUf/Ogq4ts7eISgdEIlGM0bE1fp
	 XpB4x6SKTWSkKvabQFKFqSPMKP3oeCXtRTz7KnlamgU5zMNe9rOfIqGBnzLOqr8ONr9gH
	 fMB1KybLkaBuXe8uhtP/LK+Yd3fx4MIs0VLwfT7muU05SseX9WjbBYEEinHsADv6/Hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797042565;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=vPmtNZ8xj99FJdZdHToYX+SQPHKjZAsGZTrYjvpQtGo=;
	b=W7Kn1wLNtVe7MTSznRek08Ulaf/3KzYucqXqB/PJN3aCNRy4riF4pHw2e6wb19pvPrbF
	 ceonwGABzp2VGeHw6+ijpWFxEZd9jSu7tXjlUGgthgGKKnZU4pAXP/8XyO8ynJUmHEhcN
	 oqcLyt5drJksDXhmMD+2HHpFJ2/MbESOIizp1u1Wppbybg73/H36U8JbmrsmEUr7x0vhm
	 Nm/EpdtYiWNb1oVzNIjLJVecRJbM6yuKPgx0qCGIk198xUGJTwFUkAR/hu65/Tvg2euSt
	 Ow5SndDiH1bfWeOiyJrAIXDmT/9l9X+zAW6KU6w0tmpOUaKf6yVglEOk+B8u+YANN2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--tavip.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=E3pSDsoM;
	arc=none smtp.remote-ip=209.85.210.200
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95F9360A261F
	for <bpf@vger.kernel.org>; Sat, 12 Dec 2026 02:29:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95F9360A261F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--tavip.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=E3pSDsoM
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8e0d2faaa4fso1040791b3a.2
        for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 18:29:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797042564; x=1797647364; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vPmtNZ8xj99FJdZdHToYX+SQPHKjZAsGZTrYjvpQtGo=;
        b=E3pSDsoMmSnMRnt29RphpqLpRJYdYkX/j8sKfY3knytlkFbBt4N2EiqlaOm4QTWseQ
         0LpbiseAjTV9i9KW763r0aV3bs5If30a5eZfkDRgSg/Bp/JOqDZNSg+3/gI1OPBrgFXL
         oeD7b4offgolRziIvgsIBJEoJvHUebnMA6N3DpI3hMaW2Og+lHsZkIW5S7fa98fByuoD
         BbYbNOCik8i1dE6VysWeQ2lg4YLERnXqp6xctMk8o/DCtpvVqr8xRzywkGHrV3tn4ibt
         Gy+u/tDelOvRfJNPQT5g7kR3e4ojMYEqzl5i1rVbHNmVfbqGWIq5rJjQe79VDeN8XsNO
         NKIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797042564; x=1797647364;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vPmtNZ8xj99FJdZdHToYX+SQPHKjZAsGZTrYjvpQtGo=;
        b=sI1NGlZU70MOmddH04YczlhszxbVQS5jYPcmON+vhGlK8bQrCkGlMVfb5QYlWPUDdw
         bdNqXD0UyFByBufSd2U6TSCOjwdLU1Mnd/fIn2VPW9qThyQHAnbFQYRAUrqdnp6Qh+3Z
         2VEl54zqA09KULm06favCEuKgi0CQbSpHhHUd6XA5RtAqOdMIk4NXfa8c7lOw2AUhOP0
         vUTsSA6GM6bbM7DAr6ETfPjztvtF2/1PD7fNlMXCdjydp7hN149600xUPld33stEvDZd
         Uh+ed7WyRGw+Hil5t9YnPfVP8ygBMia4ToNBcQVLQpoFqUmy8paUvEudk9fuCXZVJOxs
         BKyg==
X-Forwarded-Encrypted: i=1; AL+hErExeSOqsPMejwPActc/6bdUZOalMIdyvyyr25cWJ5YR/m5+BcCKDRxUDICix44krJ/4LP8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEqq8FvuYFohiNuAcoZsgOjF56idLxO6jNQ3zPPaTVeAdRTezAx
	Bg3p7J1155BcnspTXA6h6QLYKRQqvFD5vq8XVaNbCdFEEnj+/dE+6odJQYgeevH+klqDN3Tde41
	A7w==
X-Received: from pfbfs2.prod.google.com ([2002:a05:6a00:8182:b0:89d:3267:4348])
 (user=tavip job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6a00:170b:b0:8e2:1c28:59b4
 with SMTP id d2e1a72fcca58-8e983a563admr472386b3a.28.1797042563716; Fri, 11
 Dec 2026 18:29:23 -0800 (PST)
Date: Sat, 12 Dec 2026 02:29:16 +0000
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
Message-ID: <ba53c9ca2277696c8bf1f2748543a1e1f3e8f69a.1797037761.git.tavip@google.com>
Subject: [PATCH net v4 9/9] net: kunit: test unreadable net_iov defrag and skb helpers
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

Add KUnit regression tests in net_test covering:

- IPv4 fragment reassembly across mismatched-readability fragments
  (verifying IPFRAG_MIXED_READABILITY rejection with balanced page_pool
  and devmem refcounts) and uniformly unreadable fragments (including
  wrapper clone->unreadable propagation in inet_frag_reasm_prepare() and
  clean pskb_may_pull()/skb_copy_bits() failure).
- Slow-path IPv4 and IPv6 fragmentation via ip_frag_next() and
  ip6_frag_next(), verifying unreadable skbs return ERR_PTR(-EFAULT)
  instead of hitting BUG().
- Scatterlist conversion via skb_to_sgvec() and socket transmission via
  skb_send_sock_locked(), verifying that linear-only ranges succeed
  while ranges spanning unreadable frags or frag_list children fail
  with -EFAULT without partially transmitting the linear prefix.
- skb_try_coalesce(), verifying an unreadable skb carrying linear data
  in an unlocked head_frag is not coalesced into an unreadable target
  skb.
- strparser unreadable skb handling, verifying -EFAULT abort both when
  appending an skb with mismatched readability and on mid-message
  non-zero offset pskb_pull() failure.

All tests verify balanced page_pool and devmem binding reference counts,
and fragment tests synchronously kill and flush any incomplete fragment
queue on failure so no queued skb outlives the test environment.

Signed-off-by: Octavian Purdila <tavip@google.com>
---
 net/core/net_test.c | 655 ++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 655 insertions(+)

diff --git a/net/core/net_test.c b/net/core/net_test.c
index 2b087c0e0919a..84f300980586b 100644
--- a/net/core/net_test.c
+++ b/net/core/net_test.c
@@ -516,14 +516,23 @@ static void ip_tunnel_flags_test_run(struct kunit *test)
 /* Netmem & SKB fragment refcounting */
 
 #include <linux/etherdevice.h>
+#include <linux/rhashtable.h>
+#include <linux/scatterlist.h>
 #include <linux/skbuff_ref.h>
 #include <net/gro.h>
+#include <net/inet_frag.h>
 #include <net/ip.h>
+#if IS_REACHABLE(CONFIG_IPV6)
+#include <net/ipv6.h>
+#endif
 #include <net/netdev_lock.h>
 #include <net/netdev_rx_queue.h>
 #include <net/netmem.h>
 #include <net/page_pool/helpers.h>
 #include <net/page_pool/memory_provider.h>
+#if IS_REACHABLE(CONFIG_STREAM_PARSER)
+#include <net/strparser.h>
+#endif
 #include <net/tcp.h>
 #include "devmem.h"
 #include "netmem_priv.h"
@@ -2168,6 +2177,648 @@ static void netmem_unreadable_test_gro_head_frag(struct kunit *test)
 	page_pool_put_full_page(env->pool, head_page, false);
 	netmem_unreadable_env_check(test, env);
 }
+
+#define TEST_IPV4_SRC	htonl(0xc0000201)
+#define TEST_IPV4_DST	htonl(0xc0000202)
+
+static struct sk_buff *alloc_ipv4_frag_skb(u16 id, u16 frag_off)
+{
+	struct sk_buff *skb;
+	struct iphdr *iph;
+
+	skb = alloc_skb(64, GFP_KERNEL);
+	if (!skb)
+		return NULL;
+
+	skb->dev = init_net.loopback_dev;
+	skb->protocol = htons(ETH_P_IP);
+	skb_reset_network_header(skb);
+	iph = skb_put_zero(skb, sizeof(*iph));
+	iph->version = 4;
+	iph->ihl = 5;
+	iph->ttl = 64;
+	iph->id = htons(id);
+	iph->protocol = IPPROTO_UDP;
+	iph->saddr = TEST_IPV4_SRC;
+	iph->daddr = TEST_IPV4_DST;
+	iph->frag_off = htons(frag_off);
+	iph->tot_len = htons(sizeof(*iph) + 16);
+	ip_send_check(iph);
+	return skb;
+}
+
+/* Look up and pin the fragment queue for @id so the failure path can
+ * synchronously kill, flush, and wait for any in-flight ip_expire() timer
+ * before env is torn down, even if ip_expire() has already unhashed @q.
+ */
+static struct inet_frag_queue *lookup_ipv4_frag_queue(u16 id)
+{
+	struct fqdir *fqdir = init_net.ipv4.fqdir;
+	struct frag_v4_compare_key key = {
+		.saddr = TEST_IPV4_SRC,
+		.daddr = TEST_IPV4_DST,
+		.user = IP_DEFRAG_LOCAL_DELIVER,
+		.vif = 0,
+		.id = htons(id),
+		.protocol = IPPROTO_UDP,
+	};
+	struct inet_frag_queue *q;
+
+	rcu_read_lock();
+	q = rhashtable_lookup_fast(&fqdir->rhashtable, &key,
+				   fqdir->f->rhash_params);
+	if (q && !refcount_inc_not_zero(&q->refcnt))
+		q = NULL;
+	rcu_read_unlock();
+
+	return q;
+}
+
+static void kill_frag_queue_ref(struct inet_frag_queue *q)
+{
+	int refs = 0;
+
+	if (!q)
+		return;
+
+	spin_lock_bh(&q->lock);
+	inet_frag_kill(q, &refs);
+	inet_frag_queue_flush(q, 0);
+	spin_unlock_bh(&q->lock);
+
+	timer_delete_sync(&q->timer);
+	inet_frag_putn(q, refs + 1);
+}
+
+static struct sk_buff *run_ipv4_defrag_pair(struct kunit *test, u16 id,
+					    struct sk_buff *frag1,
+					    struct sk_buff *frag2)
+{
+	struct inet_frag_queue *q1 = NULL;
+	int err1, err2 = -EINVAL;
+
+	local_bh_disable();
+	err1 = ip_defrag(&init_net, frag1, IP_DEFRAG_LOCAL_DELIVER);
+	if (err1 == -EINPROGRESS) {
+		q1 = lookup_ipv4_frag_queue(id);
+		err2 = ip_defrag(&init_net, frag2, IP_DEFRAG_LOCAL_DELIVER);
+	}
+	local_bh_enable();
+
+	if (err1 != -EINPROGRESS) {
+		if (!err1)
+			consume_skb(frag1);
+		consume_skb(frag2);
+		kill_frag_queue_ref(lookup_ipv4_frag_queue(id));
+		KUNIT_FAIL_AND_ABORT(test, "frag1 ip_defrag failed: %d", err1);
+	}
+
+	if (err2) {
+		kill_frag_queue_ref(q1);
+		kill_frag_queue_ref(lookup_ipv4_frag_queue(id));
+		KUNIT_FAIL_AND_ABORT(test, "frag2 ip_defrag failed: %d", err2);
+	}
+
+	if (q1) {
+		timer_delete_sync(&q1->timer);
+		inet_frag_putn(q1, 1);
+	}
+
+	return frag2;
+}
+
+static bool run_ipv4_defrag_expect_reject(struct kunit *test, u16 id,
+					  struct sk_buff *frag1,
+					  struct sk_buff *frag2)
+{
+	struct inet_frag_queue *q1 = NULL, *q2;
+	int err1, err2 = 0;
+
+	local_bh_disable();
+	err1 = ip_defrag(&init_net, frag1, IP_DEFRAG_LOCAL_DELIVER);
+	if (err1 == -EINPROGRESS) {
+		q1 = lookup_ipv4_frag_queue(id);
+		err2 = ip_defrag(&init_net, frag2, IP_DEFRAG_LOCAL_DELIVER);
+	}
+	local_bh_enable();
+
+	if (err1 != -EINPROGRESS) {
+		if (!err1)
+			consume_skb(frag1);
+		consume_skb(frag2);
+		kill_frag_queue_ref(lookup_ipv4_frag_queue(id));
+		KUNIT_FAIL(test, "frag1 ip_defrag failed: %d", err1);
+		return false;
+	}
+
+	if (!err2)
+		consume_skb(frag2);
+
+	q2 = lookup_ipv4_frag_queue(id);
+	KUNIT_EXPECT_NULL(test, q2);
+	kill_frag_queue_ref(q2);
+
+	if (q1) {
+		timer_delete_sync(&q1->timer);
+		inet_frag_putn(q1, 1);
+	}
+
+	KUNIT_EXPECT_EQ(test, err2, -EINVAL);
+	return true;
+}
+
+static void netmem_unreadable_test_ip_defrag(struct kunit *test)
+{
+	struct sk_buff *frag1, *frag2, *child, *res, *flist, *out;
+	struct netmem_unreadable_env *env;
+	struct ip_frag_state state;
+	struct page *page;
+	long base_pp_ref;
+	int base_ref;
+	u8 buf[16];
+	bool ok;
+
+	if (READ_ONCE(init_net.ipv4.fqdir->timeout) < HZ)
+		kunit_skip(test, "ipfrag_time too small for defrag test");
+
+	env = netmem_unreadable_env_init(test);
+
+	/* 1. Readable page_pool first fragment + unreadable net_iov second
+	 * fragment must be rejected by IPFRAG_MIXED_READABILITY without
+	 * leaking either fragment or its page_pool reference.
+	 */
+	page = page_pool_dev_alloc_pages(env->pool);
+	KUNIT_ASSERT_NOT_NULL(test, page);
+	base_ref = page_ref_count(page);
+	base_pp_ref = atomic_long_read(&page->pp_ref_count);
+
+	frag1 = alloc_ipv4_frag_skb(0x4242, IP_MF);
+	frag2 = alloc_ipv4_frag_skb(0x4242, 16 >> 3);
+	if (!frag1 || !frag2) {
+		consume_skb(frag1);
+		consume_skb(frag2);
+		page_pool_put_full_page(env->pool, page, false);
+		KUNIT_FAIL_AND_ABORT(test, "failed to allocate IPv4 frags");
+	}
+	frag1->pp_recycle = 1;
+	page_pool_ref_page(page);
+	skb_add_rx_frag_netmem(frag1, 0, page_to_netmem(page), 0, 16,
+			       PAGE_SIZE);
+	netmem_unreadable_add_frag(frag2, env, 0, 16);
+
+	ok = run_ipv4_defrag_expect_reject(test, 0x4242, frag1, frag2);
+	if (ok) {
+		KUNIT_EXPECT_EQ(test, atomic_long_read(&page->pp_ref_count),
+				base_pp_ref);
+		KUNIT_EXPECT_EQ(test, page_ref_count(page), base_ref);
+	}
+	page_pool_put_full_page(env->pool, page, false);
+	if (!ok)
+		return;
+
+	/* 2. Unreadable first fragment + readable linear second fragment
+	 * must also be rejected.
+	 */
+	frag1 = alloc_ipv4_frag_skb(0x4243, IP_MF);
+	frag2 = alloc_ipv4_frag_skb(0x4243, 16 >> 3);
+	if (!frag1 || !frag2) {
+		consume_skb(frag1);
+		consume_skb(frag2);
+		KUNIT_FAIL_AND_ABORT(test, "failed to allocate IPv4 frags");
+	}
+	netmem_unreadable_add_frag(frag1, env, 0, 16);
+	skb_put_zero(frag2, 16);
+
+	if (!run_ipv4_defrag_expect_reject(test, 0x4243, frag1, frag2))
+		return;
+
+	/* 3. Uniformly unreadable fragments reassemble cleanly and refuse
+	 * CPU pull/copy operations without crashing.
+	 */
+	frag1 = alloc_ipv4_frag_skb(0x4244, IP_MF);
+	frag2 = alloc_ipv4_frag_skb(0x4244, 16 >> 3);
+	if (!frag1 || !frag2) {
+		consume_skb(frag1);
+		consume_skb(frag2);
+		KUNIT_FAIL_AND_ABORT(test, "failed to allocate IPv4 frags");
+	}
+	netmem_unreadable_add_frag(frag1, env, 0, 16);
+	netmem_unreadable_add_frag(frag2, env, 0, 16);
+
+	res = run_ipv4_defrag_pair(test, 0x4244, frag1, frag2);
+	KUNIT_EXPECT_EQ(test, res->len, sizeof(struct iphdr) + 32);
+	if (skb_frags_readable(res)) {
+		consume_skb(res);
+		KUNIT_FAIL_AND_ABORT(test,
+				     "reassembled unreadable skb became readable");
+	}
+	KUNIT_EXPECT_FALSE(test, pskb_may_pull(res, res->len));
+	KUNIT_EXPECT_EQ(test, skb_copy_bits(res, sizeof(struct iphdr) + 16,
+					    buf, sizeof(buf)),
+			-EFAULT);
+	consume_skb(res);
+
+	/* 4. Unreadable first fragment that already carries a frag_list
+	 * propagates unreadable to the wrapper skb in inet_frag_reasm_prepare.
+	 */
+	frag1 = alloc_ipv4_frag_skb(0x4245, IP_MF);
+	frag2 = alloc_ipv4_frag_skb(0x4245, 16 >> 3);
+	child = alloc_skb(0, GFP_KERNEL);
+	if (!frag1 || !frag2 || !child) {
+		consume_skb(frag1);
+		consume_skb(frag2);
+		consume_skb(child);
+		KUNIT_FAIL_AND_ABORT(test, "failed to allocate IPv4 frags");
+	}
+	netmem_unreadable_add_frag(child, env, 0, 16);
+	skb_shinfo(frag1)->frag_list = child;
+	frag1->data_len = child->len;
+	frag1->len += child->len;
+	frag1->truesize += child->truesize;
+	frag1->unreadable = 1;
+	netmem_unreadable_add_frag(frag2, env, 0, 16);
+
+	res = run_ipv4_defrag_pair(test, 0x4245, frag1, frag2);
+	KUNIT_EXPECT_FALSE(test, skb_frags_readable(res));
+	flist = skb_shinfo(res)->frag_list;
+	KUNIT_EXPECT_NOT_NULL(test, flist);
+	if (flist)
+		KUNIT_EXPECT_FALSE(test, skb_frags_readable(flist));
+	consume_skb(res);
+
+	/* 5. Slow-path IPv4/IPv6 fragmentation must reject unreadable skbs
+	 * with -EFAULT instead of hitting BUG() in skb_copy_bits().
+	 */
+	frag1 = alloc_ipv4_frag_skb(0x4246, 0);
+	KUNIT_ASSERT_NOT_NULL(test, frag1);
+	ip_hdr(frag1)->tot_len = htons(sizeof(struct iphdr) + 64);
+	ip_send_check(ip_hdr(frag1));
+	netmem_unreadable_add_frag(frag1, env, 0, 64);
+
+	ip_frag_init(frag1, sizeof(struct iphdr), 0, 32, false, &state);
+	out = ip_frag_next(frag1, &state);
+	KUNIT_EXPECT_EQ(test, PTR_ERR_OR_ZERO(out), -EFAULT);
+	if (!IS_ERR(out))
+		consume_skb(out);
+	consume_skb(frag1);
+
+#if IS_REACHABLE(CONFIG_IPV6)
+	{
+		struct ip6_frag_state state6;
+		struct ipv6hdr *ip6h;
+
+		frag1 = alloc_skb(64, GFP_KERNEL);
+		KUNIT_ASSERT_NOT_NULL(test, frag1);
+		frag1->dev = init_net.loopback_dev;
+		frag1->protocol = htons(ETH_P_IPV6);
+		skb_reset_network_header(frag1);
+		ip6h = skb_put_zero(frag1, sizeof(*ip6h));
+		ip6h->version = 6;
+		ip6h->payload_len = htons(64);
+		ip6h->nexthdr = IPPROTO_UDP;
+		ip6h->hop_limit = 64;
+		netmem_unreadable_add_frag(frag1, env, 0, 64);
+
+		ip6_frag_init(frag1, sizeof(*ip6h), 32, 0, 0, &ip6h->nexthdr,
+			      IPPROTO_UDP, htonl(1), &state6);
+		out = ip6_frag_next(frag1, &state6);
+		KUNIT_EXPECT_EQ(test, PTR_ERR_OR_ZERO(out), -EFAULT);
+		if (!IS_ERR(out))
+			consume_skb(out);
+		consume_skb(frag1);
+	}
+#endif
+
+	netmem_unreadable_env_check(test, env);
+}
+
+KUNIT_DEFINE_ACTION_WRAPPER(sock_release_action, sock_release, struct socket *);
+KUNIT_DEFINE_ACTION_WRAPPER(consume_skb_action, consume_skb, struct sk_buff *);
+
+static int dummy_sendmsg_locked(struct sock *sk, struct msghdr *msg,
+				size_t size)
+{
+	size_t *sent = sk->sk_user_data;
+
+	*sent += size;
+	return size;
+}
+
+static void netmem_unreadable_test_sg_and_send(struct kunit *test)
+{
+	static const struct proto_ops test_ops = {
+		.sendmsg_locked = dummy_sendmsg_locked,
+	};
+	struct netmem_unreadable_env *env = netmem_unreadable_env_init(test);
+	const struct proto_ops *orig_ops;
+	struct sk_buff *skb, *head, *child;
+	struct scatterlist sg[4];
+	struct socket *tx_sock;
+	size_t sent_bytes = 0;
+	int ret;
+
+	skb = alloc_skb(32, GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, skb);
+	skb_put_zero(skb, 8);
+	netmem_unreadable_add_frag(skb, env, 0, 64);
+	KUNIT_ASSERT_EQ(test,
+			kunit_add_action_or_reset(test, consume_skb_action,
+						  skb),
+			0);
+
+	/* Linear prefix is readable; spanning into unreadable frag fails. */
+	sg_init_table(sg, ARRAY_SIZE(sg));
+	KUNIT_EXPECT_EQ(test, skb_to_sgvec(skb, sg, 0, 8), 1);
+	sg_init_table(sg, ARRAY_SIZE(sg));
+	KUNIT_EXPECT_EQ(test, skb_to_sgvec(skb, sg, 0, skb->len), -EFAULT);
+
+	KUNIT_ASSERT_EQ(test,
+			sock_create_kern(&init_net, AF_INET, SOCK_DGRAM,
+					 IPPROTO_UDP, &tx_sock),
+			0);
+	KUNIT_ASSERT_EQ(test,
+			kunit_add_action_or_reset(test, sock_release_action,
+						  tx_sock),
+			0);
+
+	orig_ops = tx_sock->ops;
+
+	/* Linear-only send succeeds; spanning send must fail with -EFAULT
+	 * before transmitting the linear prefix.
+	 */
+	lock_sock(tx_sock->sk);
+	tx_sock->sk->sk_user_data = &sent_bytes;
+	tx_sock->ops = &test_ops;
+
+	ret = skb_send_sock_locked(tx_sock->sk, skb, 0, 8);
+	KUNIT_EXPECT_EQ(test, ret, 8);
+	KUNIT_EXPECT_EQ(test, sent_bytes, (size_t)8);
+
+	sent_bytes = 0;
+	ret = skb_send_sock_locked(tx_sock->sk, skb, 0, skb->len);
+	KUNIT_EXPECT_EQ(test, ret, -EFAULT);
+	KUNIT_EXPECT_EQ(test, sent_bytes, (size_t)0);
+
+	ret = skb_send_sock_locked(tx_sock->sk, skb, 8, 64);
+	KUNIT_EXPECT_EQ(test, ret, -EFAULT);
+	KUNIT_EXPECT_EQ(test, sent_bytes, (size_t)0);
+
+	tx_sock->ops = orig_ops;
+	tx_sock->sk->sk_user_data = NULL;
+	release_sock(tx_sock->sk);
+
+	/* Unreadable frag_list child (uniformly marked unreadable). */
+	head = alloc_skb(32, GFP_KERNEL);
+	child = alloc_skb(0, GFP_KERNEL);
+	if (!head || !child) {
+		consume_skb(head);
+		consume_skb(child);
+		KUNIT_FAIL_AND_ABORT(test, "failed to allocate frag_list skbs");
+	}
+	skb_put_zero(head, 8);
+	netmem_unreadable_add_frag(child, env, 0, 64);
+	skb_shinfo(head)->frag_list = child;
+	head->data_len = child->len;
+	head->len += child->len;
+	head->truesize += child->truesize;
+	head->unreadable = 1;
+
+	sg_init_table(sg, ARRAY_SIZE(sg));
+	KUNIT_EXPECT_EQ(test, skb_to_sgvec(head, sg, 0, 8), 1);
+	sg_init_table(sg, ARRAY_SIZE(sg));
+	KUNIT_EXPECT_EQ(test, skb_to_sgvec(head, sg, 0, head->len), -EFAULT);
+
+	lock_sock(tx_sock->sk);
+	tx_sock->sk->sk_user_data = &sent_bytes;
+	tx_sock->ops = &test_ops;
+
+	sent_bytes = 0;
+	ret = skb_send_sock_locked(tx_sock->sk, head, 0, 8);
+	KUNIT_EXPECT_EQ(test, ret, 8);
+	KUNIT_EXPECT_EQ(test, sent_bytes, (size_t)8);
+
+	sent_bytes = 0;
+	ret = skb_send_sock_locked(tx_sock->sk, head, 0, head->len);
+	KUNIT_EXPECT_EQ(test, ret, -EFAULT);
+	KUNIT_EXPECT_EQ(test, sent_bytes, (size_t)0);
+
+	tx_sock->ops = orig_ops;
+	tx_sock->sk->sk_user_data = NULL;
+	release_sock(tx_sock->sk);
+
+	consume_skb(head);
+	kunit_release_action(test, sock_release_action, tx_sock);
+	kunit_release_action(test, consume_skb_action, skb);
+
+	netmem_unreadable_env_check(test, env);
+}
+
+static void netmem_unreadable_test_try_coalesce(struct kunit *test)
+{
+	struct netmem_unreadable_env *env = netmem_unreadable_env_init(test);
+	bool fragstolen, coalesced;
+	struct sk_buff *to, *from;
+	struct page *head_page;
+	int base_ref, delta;
+	long base_pp_ref;
+
+	/* Unreadable @from carrying linear data in an unlocked head_frag must
+	 * not coalesce into unreadable @to by stealing head_page into
+	 * to->shinfo->frags[] alongside net_iov frags.
+	 */
+	head_page = page_pool_dev_alloc_pages(env->pool);
+	KUNIT_ASSERT_NOT_NULL(test, head_page);
+	base_ref = page_ref_count(head_page);
+	base_pp_ref = atomic_long_read(&head_page->pp_ref_count);
+
+	to = alloc_skb(32, GFP_KERNEL);
+	from = build_skb(page_address(head_page), PAGE_SIZE);
+	if (!to || !from) {
+		consume_skb(to);
+		if (from) {
+			from->pp_recycle = 1;
+			page_pool_ref_page(head_page);
+			consume_skb(from);
+		}
+		page_pool_put_full_page(env->pool, head_page, false);
+		KUNIT_FAIL_AND_ABORT(test, "failed to allocate coalesce skbs");
+	}
+
+	from->pp_recycle = 1;
+	page_pool_ref_page(head_page);
+	skb_put_zero(from, 16);
+	netmem_unreadable_add_frag(from, env, 0, 48);
+
+	netmem_unreadable_add_frag(to, env, 0, 64);
+
+	KUNIT_EXPECT_FALSE(test, skb_head_is_locked(from));
+	coalesced = skb_try_coalesce(to, from, &fragstolen, &delta);
+	KUNIT_EXPECT_FALSE(test, coalesced);
+	KUNIT_EXPECT_FALSE(test, fragstolen);
+	KUNIT_EXPECT_EQ(test, skb_shinfo(to)->nr_frags, 1);
+
+	if (coalesced)
+		kfree_skb_partial(from, fragstolen);
+	else
+		consume_skb(from);
+	consume_skb(to);
+	KUNIT_EXPECT_EQ(test, atomic_long_read(&head_page->pp_ref_count),
+			base_pp_ref);
+	KUNIT_EXPECT_EQ(test, page_ref_count(head_page), base_ref);
+	page_pool_put_full_page(env->pool, head_page, false);
+	netmem_unreadable_env_check(test, env);
+}
+
+#if IS_REACHABLE(CONFIG_STREAM_PARSER)
+struct test_strp_ctx {
+	struct strparser strp;
+	struct socket *sock;
+	bool rcv_called;
+};
+
+static void test_strp_ctx_cleanup(struct test_strp_ctx *ctx)
+{
+	strp_stop(&ctx->strp);
+	strp_done(&ctx->strp);
+	ctx->sock->sk->sk_state = TCP_CLOSE;
+	sock_release(ctx->sock);
+}
+
+KUNIT_DEFINE_ACTION_WRAPPER(test_strp_cleanup_act, test_strp_ctx_cleanup,
+			    struct test_strp_ctx *);
+
+static int dummy_strp_parse(struct strparser *strp, struct sk_buff *skb)
+{
+	return 64;
+}
+
+static void dummy_strp_rcv(struct strparser *strp, struct sk_buff *skb)
+{
+	struct test_strp_ctx *ctx =
+		container_of(strp, struct test_strp_ctx, strp);
+
+	ctx->rcv_called = true;
+	kfree_skb(skb);
+}
+
+static struct test_strp_ctx *alloc_test_strp_ctx(struct kunit *test,
+						 u32 rcv_nxt)
+{
+	static const struct strp_callbacks cb = {
+		.parse_msg = dummy_strp_parse,
+		.rcv_msg = dummy_strp_rcv,
+	};
+	struct test_strp_ctx *ctx;
+	int ret;
+
+	ctx = kunit_kzalloc(test, sizeof(*ctx), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, ctx);
+	KUNIT_ASSERT_EQ(test,
+			sock_create_kern(&init_net, AF_INET, SOCK_STREAM,
+					 IPPROTO_TCP, &ctx->sock),
+			0);
+	ctx->sock->sk->sk_state = TCP_ESTABLISHED;
+	ctx->sock->sk->sk_shutdown = RCV_SHUTDOWN;
+	tcp_sk(ctx->sock->sk)->copied_seq = 0;
+	tcp_sk(ctx->sock->sk)->rcv_nxt = rcv_nxt;
+
+	ret = strp_init(&ctx->strp, ctx->sock->sk, &cb);
+	if (ret) {
+		ctx->sock->sk->sk_state = TCP_CLOSE;
+		sock_release(ctx->sock);
+		KUNIT_ASSERT_EQ(test, ret, 0);
+	}
+	ret = kunit_add_action_or_reset(test, test_strp_cleanup_act, ctx);
+	KUNIT_ASSERT_EQ(test, ret, 0);
+
+	return ctx;
+}
+#endif
+
+static void netmem_unreadable_test_strp(struct kunit *test)
+{
+#if !IS_REACHABLE(CONFIG_STREAM_PARSER)
+	kunit_skip(test, "CONFIG_STREAM_PARSER not reachable");
+#else
+	struct netmem_unreadable_env *env = netmem_unreadable_env_init(test);
+	struct test_strp_ctx *ctx;
+	struct sk_buff *skb1, *skb2;
+
+	/* 1. Appending an unreadable skb onto a readable message head must
+	 * abort the strparser with -EFAULT rather than mixing readability.
+	 */
+	ctx = alloc_test_strp_ctx(test, 64);
+	skb1 = alloc_skb(32, GFP_KERNEL);
+	skb2 = alloc_skb(0, GFP_KERNEL);
+	if (!skb1 || !skb2) {
+		consume_skb(skb1);
+		consume_skb(skb2);
+		KUNIT_FAIL_AND_ABORT(test, "failed to allocate strp skbs");
+	}
+	skb_put_zero(skb1, 32);
+	TCP_SKB_CB(skb1)->seq = 0;
+	TCP_SKB_CB(skb1)->end_seq = 32;
+
+	netmem_unreadable_add_frag(skb2, env, 0, 32);
+	TCP_SKB_CB(skb2)->seq = 32;
+	TCP_SKB_CB(skb2)->end_seq = 64;
+
+	skb_queue_tail(&ctx->sock->sk->sk_receive_queue, skb1);
+	skb_queue_tail(&ctx->sock->sk->sk_receive_queue, skb2);
+
+	local_bh_disable();
+	bh_lock_sock(ctx->sock->sk);
+	strp_data_ready(&ctx->strp);
+	bh_unlock_sock(ctx->sock->sk);
+	local_bh_enable();
+
+	flush_work(&ctx->strp.work);
+	lock_sock(ctx->sock->sk);
+	KUNIT_EXPECT_FALSE(test, ctx->rcv_called);
+	KUNIT_EXPECT_TRUE(test, ctx->strp.stopped);
+	KUNIT_EXPECT_EQ(test, READ_ONCE(ctx->sock->sk->sk_err), EFAULT);
+	release_sock(ctx->sock->sk);
+	kunit_release_action(test, test_strp_cleanup_act, ctx);
+
+	/* 2. Mid-message non-zero orig_offset on an unreadable skb (matching
+	 * an unreadable head) fails pskb_pull() and must abort with -EFAULT
+	 * instead of -ENOMEM retry.
+	 */
+	ctx = alloc_test_strp_ctx(test, 88);
+	skb1 = alloc_skb(0, GFP_KERNEL);
+	skb2 = alloc_skb(0, GFP_KERNEL);
+	if (!skb1 || !skb2) {
+		consume_skb(skb1);
+		consume_skb(skb2);
+		KUNIT_FAIL_AND_ABORT(test, "failed to allocate strp skbs");
+	}
+	netmem_unreadable_add_frag(skb1, env, 0, 32);
+	TCP_SKB_CB(skb1)->seq = 0;
+	TCP_SKB_CB(skb1)->end_seq = 32;
+
+	netmem_unreadable_add_frag(skb2, env, 0, 64);
+	TCP_SKB_CB(skb2)->seq = 24;
+	TCP_SKB_CB(skb2)->end_seq = 88;
+
+	skb_queue_tail(&ctx->sock->sk->sk_receive_queue, skb1);
+	skb_queue_tail(&ctx->sock->sk->sk_receive_queue, skb2);
+
+	local_bh_disable();
+	bh_lock_sock(ctx->sock->sk);
+	strp_data_ready(&ctx->strp);
+	bh_unlock_sock(ctx->sock->sk);
+	local_bh_enable();
+
+	flush_work(&ctx->strp.work);
+	lock_sock(ctx->sock->sk);
+	KUNIT_EXPECT_TRUE(test, ctx->strp.stopped);
+	KUNIT_EXPECT_EQ(test, READ_ONCE(ctx->sock->sk->sk_err), EFAULT);
+	release_sock(ctx->sock->sk);
+	kunit_release_action(test, test_strp_cleanup_act, ctx);
+
+	netmem_unreadable_env_check(test, env);
+#endif
+}
 #endif
 #endif
 
@@ -2241,6 +2892,10 @@ static struct kunit_case net_test_cases[] = {
 	KUNIT_CASE(netmem_unreadable_test_napi_reuse),
 	KUNIT_CASE(netmem_unreadable_test_gro_mismatch),
 	KUNIT_CASE(netmem_unreadable_test_gro_head_frag),
+	KUNIT_CASE(netmem_unreadable_test_ip_defrag),
+	KUNIT_CASE(netmem_unreadable_test_sg_and_send),
+	KUNIT_CASE(netmem_unreadable_test_try_coalesce),
+	KUNIT_CASE(netmem_unreadable_test_strp),
 #endif
 #endif
 	{ },
-- 
2.56.1.987.g2ec0ab4260-goog

