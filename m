Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796785639;
	b=E7+2SkfkGFdjj6/N03ykYWJfZ0PCQEPCJh2ioCLJEMjkq89S46hJrOCX837C8mWLuVKK
	 h2EtwtmfvmDkGhHHf+WrQ1e446UIPBpaVzT/XjtAccCB97Uc29Z9Lbtk8aD+zwWIKJ/p1
	 dH3tT4ZC6VhrPIxrlo/VztaYZ8kgt0p1irqnf1v24bGubYId7vJMfV4jheqmv+Vh7ONpj
	 tEJ30Ypf9RQynVgQV/5ynQ6Ta5ctuyKKaCPXWj+5GvFwKrYod1qTD8ptLvlwG5BSqEuol
	 gxyRtIyLi76G+Q0KHgOeiQMd+tWbo+s6zFrNLpGSUgftvq3E6T5D72IDNEgLLuDwOPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796785639;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=ZDyJFESW0euXQyufLzGuy+zv2fDL24WtVktczsM9isc=;
	b=VDAEa41MEXqtuRK4XLAXWNZqSCr0c3qirAJsrVn1LGA1UN560dZfJioPkLO9+DhNwVpy
	 XEUSoIEwIKapNNHGxLqZqyjnFsjG39xvVhOPyMQcyRwcxhQTSh7+YTmarfF7/qzjb5jeI
	 ipFFdAhE/jsH8/x8AmUKKfElLZOmJ55DesHNoQ1Sb/8ipJHeOITX4FY1SczgBinSUQ0M0
	 stxPLPys3mus2yx4vnUgY33dJFEaEyOb+dPmYxJ0bU5JAWt79+LmmqTHPtDw4I2oVQeXq
	 H4ylEYpz4/vY1Qe6WeonjqKZGS7kXwEA582onrpDgGVsbSORgBdLcYuGToiqlx5zqyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--tavip.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ON2BDrPu;
	arc=none smtp.remote-ip=209.85.216.70
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7DB1606A681
	for <bpf@vger.kernel.org>; Wed,  9 Dec 2026 03:07:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7DB1606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--tavip.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ON2BDrPu
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b49dd1e77cso398798a91.0
        for <bpf@vger.kernel.org>; Tue, 08 Dec 2026 19:07:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796785638; x=1797390438; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZDyJFESW0euXQyufLzGuy+zv2fDL24WtVktczsM9isc=;
        b=ON2BDrPu+wsRj5bBJsmaU+ZQrDStgzdnDHTwJG09t18y4N4Od/I0urwS/68psv6LTZ
         SVIw+R3KpkGc8J7aRdys16zEvYOXLEVG65HnMXJJp9dffwWK1ITUCojKelWpGbTeBs52
         aefk7gM7jD9UBaeP6V1r8L6d2ageRDWQG+XPsTsxTvVPImm4EkWnxRQTkvCc3HS+9Ftp
         pFLFnWCVAG4uERQHr5Apqi4yh3LBb/Rt4PxNpCa7f8e/Nlsw0vAAUdOhavUAca3oQcwi
         PlIZkf0fxRx9XDaQydqgP+T3DLwk7PIXS7B+e2ZRiVaeMwYL0PsEBLOLNGLrZTF1yLFp
         I87g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796785638; x=1797390438;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZDyJFESW0euXQyufLzGuy+zv2fDL24WtVktczsM9isc=;
        b=A8TTzIbC998WJs6mUEW7zTMMYfFWqm+1Cbie6gQ6mpDGcxkZA3ah0cTeuoVloDnofe
         P63uPnYm8Gw7WRKJZECRKThVp1XaOtYajzx2jhnwVZYc5EdxaW1Axcxb9JZpt7NZlhDY
         jZSotm9cnc2BBot24hf1zaq1IdCqu3LJiewnHWENx7KvZDli4xcvISMelMWYXSmfUGNE
         QqKyLxn9XHUHbu77ttxp7WWNbveBWad/Ncfx8bgVAegH8fH0q5M2ZBJVnbJKMWUehH7K
         2uDoLUSkEy9NEBBmkOdB2FizgkZo4Fez9PRgYZzG/bCFt3ea+NYPAopA7cKfhSaD8G90
         Lkkw==
X-Forwarded-Encrypted: i=1; AL+hErGUTGi4CLS+l92ODm7mQHsAp9KEUwcccjspICIsfFmziEJz0xkaVemOX8iJdtwz0ZsOoW8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHa4F/in/hlB9EihgTIeeOlrp/BWYPkVLk0zemcD5NM5efKVjiL
	/lYOXo9wpJUbmAp6BI6af78u1mUk+rkhIuWMpb4av4Y+fQsKhd//tfh4PMUz0XvRcB9WaFgvk3Y
	KXA==
X-Received: from pjoj16.prod.google.com ([2002:a17:90a:9090:b0:3b3:b733:4d9])
 (user=tavip job=prod-delivery.src-stubby-dispatcher) by 2002:a17:90b:2d84:b0:3aa:f875:3385
 with SMTP id 98e67ed59e1d1-3b86f310e12mr1673814a91.26.1796785637947; Tue, 08
 Dec 2026 19:07:17 -0800 (PST)
Date: Wed,  9 Dec 2026 03:07:03 +0000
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
Message-ID: <7513d6f7d9255f4083973b56343ec9d7f82a18fd.1796769075.git.tavip@google.com>
Subject: [PATCH net v3 8/8] net: kunit: test unreadable net_iov defrag and skb helpers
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

- IPv4 fragment reassembly across readable/unreadable and uniformly
  unreadable fragments, including wrapper clone->unreadable propagation
  in inet_frag_reasm_prepare(), non-coalescing of mixed-readability
  fragments onto frag_list with head->unreadable propagation, clean
  pskb_may_pull()/skb_copy_bits() failure, skb->unreadable
  recomputation on ip_fraglist_init() detach, pskb_trim() trimming, and
  pskb_extract() carving, and devmem binding validation across
  shinfo->frags[] and frag_list in validate_xmit_skb_list().
- Scatterlist conversion via skb_to_sgvec() and socket transmission via
  skb_send_sock_locked(), verifying that linear-only ranges succeed
  while ranges spanning unreadable frags or frag_list children fail
  with -EFAULT without partially transmitting the linear prefix.
- strparser unreadable skb handling, verifying head->unreadable
  propagation across chained skbs and -EFAULT abort on mid-message
  non-zero offset pskb_pull() failure.

All tests verify balanced page_pool and devmem binding reference counts,
and fragment tests synchronously kill and flush any incomplete fragment
queue on failure so no queued skb outlives the test environment.

Signed-off-by: Octavian Purdila <tavip@google.com>
---
 net/core/net_test.c | 633 ++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 633 insertions(+)

diff --git a/net/core/net_test.c b/net/core/net_test.c
index e8a07ed5a6cbd..003f300b8f0b6 100644
--- a/net/core/net_test.c
+++ b/net/core/net_test.c
@@ -516,14 +516,20 @@ static void ip_tunnel_flags_test_run(struct kunit *test)
 /* Netmem & SKB fragment refcounting */
 
 #include <linux/etherdevice.h>
+#include <linux/rhashtable.h>
+#include <linux/scatterlist.h>
 #include <linux/skbuff_ref.h>
 #include <net/gro.h>
+#include <net/inet_frag.h>
 #include <net/ip.h>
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
@@ -2083,6 +2089,630 @@ static void netmem_unreadable_test_gro_mismatch(struct kunit *test)
 	kunit_release_action(test, gro_test_napi_cleanup_action, ctx);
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
+KUNIT_DEFINE_ACTION_WRAPPER(free_netdev_action, free_netdev,
+			    struct net_device *);
+
+static void netmem_unreadable_test_ip_defrag(struct kunit *test)
+{
+	struct sk_buff *frag1, *frag2, *child, *res, *flist;
+	static const struct net_device_ops dummy_ops = {};
+	struct netmem_unreadable_env *env;
+	struct ip_fraglist_iter iter;
+	struct sk_buff *extracted;
+	struct net_device *tx_dev;
+	struct page *page;
+	bool again = false;
+	u8 buf[16];
+
+	if (READ_ONCE(init_net.ipv4.fqdir->timeout) < HZ)
+		kunit_skip(test, "ipfrag_time too small for defrag test");
+
+	env = netmem_unreadable_env_init(test);
+
+	/* 1. Readable page_pool first fragment + unreadable net_iov second
+	 * fragment: reassembly must succeed, keep the unreadable fragment on
+	 * frag_list rather than coalescing into head->frags[], propagate
+	 * head->unreadable, refuse pskb_may_pull()/skb_copy_bits(), and
+	 * validate frag_list devmem bindings in validate_xmit_skb_list().
+	 */
+	page = page_pool_dev_alloc_pages(env->pool);
+	KUNIT_ASSERT_NOT_NULL(test, page);
+	frag1 = alloc_ipv4_frag_skb(0x4242, IP_MF);
+	frag2 = alloc_ipv4_frag_skb(0x4242, 16 >> 3);
+	if (!frag1 || !frag2) {
+		consume_skb(frag1);
+		consume_skb(frag2);
+		page_pool_put_full_page(env->pool, page, false);
+		KUNIT_FAIL_AND_ABORT(test, "failed to allocate IPv4 frags");
+	}
+	frag1->pp_recycle = 1;
+	skb_add_rx_frag_netmem(frag1, 0, page_to_netmem(page), 0, 16,
+			       PAGE_SIZE);
+	netmem_unreadable_add_frag(frag2, env, 0, 16);
+
+	res = run_ipv4_defrag_pair(test, 0x4242, frag1, frag2);
+	KUNIT_EXPECT_FALSE(test, skb_frags_readable(res));
+	KUNIT_EXPECT_TRUE(test, skb_has_frag_list(res));
+	KUNIT_EXPECT_EQ(test, res->len, sizeof(struct iphdr) + 32);
+	KUNIT_EXPECT_FALSE(test, pskb_may_pull(res, res->len));
+	KUNIT_EXPECT_EQ(test, skb_copy_bits(res, sizeof(struct iphdr) + 16,
+					    buf, sizeof(buf)),
+			-EFAULT);
+
+	tx_dev = alloc_etherdev(0);
+	if (!tx_dev) {
+		consume_skb(res);
+		KUNIT_ASSERT_NOT_NULL(test, tx_dev);
+	}
+	tx_dev->netdev_ops = &dummy_ops;
+	tx_dev->netmem_tx = NETMEM_TX_DMA;
+	tx_dev->features = NETIF_F_SG | NETIF_F_FRAGLIST | NETIF_F_HIGHDMA;
+	if (kunit_add_action_or_reset(test, free_netdev_action, tx_dev)) {
+		consume_skb(res);
+		KUNIT_FAIL_AND_ABORT(test, "failed to register netdev cleanup");
+	}
+
+	res->dev = tx_dev;
+	env->binding.dev = tx_dev;
+	res = validate_xmit_skb_list(res, tx_dev, &again);
+	KUNIT_ASSERT_NOT_NULL(test, res);
+
+	env->binding.dev = NULL;
+	res = validate_xmit_skb_list(res, tx_dev, &again);
+	KUNIT_EXPECT_NULL(test, res);
+	consume_skb(res);
+
+	/* Mixed frags[] with readable frags[0] and devmem net_iov at frags[1]
+	 * must still be validated against tx_dev.
+	 */
+	page = page_pool_dev_alloc_pages(env->pool);
+	KUNIT_ASSERT_NOT_NULL(test, page);
+	frag1 = alloc_skb(32, GFP_KERNEL);
+	if (!frag1) {
+		page_pool_put_full_page(env->pool, page, false);
+		KUNIT_FAIL_AND_ABORT(test, "failed to allocate mixed skb");
+	}
+	frag1->dev = tx_dev;
+	frag1->pp_recycle = 1;
+	skb_add_rx_frag_netmem(frag1, 0, page_to_netmem(page), 0, 16,
+			       PAGE_SIZE);
+	skb_add_rx_frag_netmem(frag1, 1, env->niov_nm, 0, 16, PAGE_SIZE);
+	napi_pp_get_page(env->niov_nm);
+
+	env->binding.dev = tx_dev;
+	frag1 = validate_xmit_skb_list(frag1, tx_dev, &again);
+	KUNIT_ASSERT_NOT_NULL(test, frag1);
+
+	env->binding.dev = NULL;
+	frag1 = validate_xmit_skb_list(frag1, tx_dev, &again);
+	KUNIT_EXPECT_NULL(test, frag1);
+	consume_skb(frag1);
+	kunit_release_action(test, free_netdev_action, tx_dev);
+
+	/* 2. Unreadable first fragment + readable linear second fragment. */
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
+	res = run_ipv4_defrag_pair(test, 0x4243, frag1, frag2);
+	KUNIT_EXPECT_FALSE(test, skb_frags_readable(res));
+	KUNIT_EXPECT_EQ(test, res->len, sizeof(struct iphdr) + 32);
+	KUNIT_EXPECT_FALSE(test, pskb_may_pull(res, res->len));
+
+	/* Carving past the unreadable first fragment with to_copy equal to
+	 * the remaining length must clear skb->unreadable on the extracted
+	 * readable skb even though pskb_trim() is a no-op.
+	 */
+	extracted = pskb_extract(res, sizeof(struct iphdr) + 16, 16,
+				 GFP_KERNEL);
+	if (!extracted) {
+		consume_skb(res);
+		KUNIT_ASSERT_NOT_NULL(test, extracted);
+	}
+	KUNIT_EXPECT_TRUE(test, skb_frags_readable(extracted));
+	KUNIT_EXPECT_EQ(test, skb_copy_bits(extracted, 0, buf, sizeof(buf)),
+			0);
+	consume_skb(extracted);
+	consume_skb(res);
+
+	/* 3. Uniformly unreadable fragments reassemble cleanly. */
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
+	KUNIT_EXPECT_FALSE(test, skb_frags_readable(res));
+	KUNIT_EXPECT_EQ(test, res->len, sizeof(struct iphdr) + 32);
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
+	/* 5. Detaching an unreadable frag_list in ip_fraglist_init() must
+	 * recompute head->unreadable when head's own frags[] are readable.
+	 */
+	page = page_pool_dev_alloc_pages(env->pool);
+	KUNIT_ASSERT_NOT_NULL(test, page);
+	frag1 = alloc_ipv4_frag_skb(0x4246, IP_MF);
+	frag2 = alloc_ipv4_frag_skb(0x4246, 16 >> 3);
+	if (!frag1 || !frag2) {
+		consume_skb(frag1);
+		consume_skb(frag2);
+		page_pool_put_full_page(env->pool, page, false);
+		KUNIT_FAIL_AND_ABORT(test, "failed to allocate IPv4 frags");
+	}
+	frag1->pp_recycle = 1;
+	skb_add_rx_frag_netmem(frag1, 0, page_to_netmem(page), 0, 16,
+			       PAGE_SIZE);
+	netmem_unreadable_add_frag(frag2, env, 0, 16);
+
+	res = run_ipv4_defrag_pair(test, 0x4246, frag1, frag2);
+	KUNIT_EXPECT_FALSE(test, skb_frags_readable(res));
+	ip_fraglist_init(res, ip_hdr(res), sizeof(struct iphdr), &iter);
+	KUNIT_EXPECT_TRUE(test, skb_frags_readable(res));
+	KUNIT_EXPECT_FALSE(test, skb_has_frag_list(res));
+	KUNIT_EXPECT_NOT_NULL(test, iter.frag);
+	if (iter.frag)
+		KUNIT_EXPECT_FALSE(test, skb_frags_readable(iter.frag));
+	consume_skb(res);
+	kfree_skb_list(iter.frag);
+
+	/* 6. Trimming off an unreadable frag_list in pskb_trim() while
+	 * readable frags[] remain (larger than tailroom so skb_condense()
+	 * leaves nr_frags == 1) must clear skb->unreadable.
+	 */
+	page = page_pool_dev_alloc_pages(env->pool);
+	KUNIT_ASSERT_NOT_NULL(test, page);
+	frag1 = alloc_ipv4_frag_skb(0x4247, IP_MF);
+	frag2 = alloc_ipv4_frag_skb(0x4247, 1024 >> 3);
+	if (!frag1 || !frag2) {
+		consume_skb(frag1);
+		consume_skb(frag2);
+		page_pool_put_full_page(env->pool, page, false);
+		KUNIT_FAIL_AND_ABORT(test, "failed to allocate IPv4 frags");
+	}
+	ip_hdr(frag1)->tot_len = htons(sizeof(struct iphdr) + 1024);
+	ip_send_check(ip_hdr(frag1));
+	frag1->pp_recycle = 1;
+	skb_add_rx_frag_netmem(frag1, 0, page_to_netmem(page), 0, 1024,
+			       PAGE_SIZE);
+	netmem_unreadable_add_frag(frag2, env, 0, 16);
+
+	res = run_ipv4_defrag_pair(test, 0x4247, frag1, frag2);
+	KUNIT_EXPECT_FALSE(test, skb_frags_readable(res));
+	KUNIT_EXPECT_EQ(test, pskb_trim(res, sizeof(struct iphdr) + 1024), 0);
+	KUNIT_EXPECT_TRUE(test, skb_frags_readable(res));
+	KUNIT_EXPECT_EQ(test, skb_shinfo(res)->nr_frags, 1);
+	KUNIT_EXPECT_EQ(test, skb_copy_bits(res, sizeof(struct iphdr),
+					    buf, sizeof(buf)),
+			0);
+	consume_skb(res);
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
+	/* Unreadable frag_list child (with head->unreadable propagated). */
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
+#if IS_REACHABLE(CONFIG_STREAM_PARSER)
+struct test_strp_ctx {
+	struct strparser strp;
+	struct socket *sock;
+	bool rcv_called;
+	bool rcv_readable;
+	bool rcv_pull_ok;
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
+	ctx->rcv_readable = skb_frags_readable(skb);
+	ctx->rcv_pull_ok = pskb_may_pull(skb, skb->len);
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
+	 * propagate head->unreadable so pskb_may_pull() fails cleanly.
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
+	KUNIT_EXPECT_TRUE(test, ctx->rcv_called);
+	KUNIT_EXPECT_FALSE(test, ctx->rcv_readable);
+	KUNIT_EXPECT_FALSE(test, ctx->rcv_pull_ok);
+	KUNIT_EXPECT_FALSE(test, ctx->strp.stopped);
+	release_sock(ctx->sock->sk);
+	kunit_release_action(test, test_strp_cleanup_act, ctx);
+
+	/* 2. Mid-message non-zero orig_offset on an unreadable skb fails
+	 * pskb_pull() and must abort with -EFAULT instead of -ENOMEM retry.
+	 */
+	ctx = alloc_test_strp_ctx(test, 88);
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
 
@@ -2155,6 +2785,9 @@ static struct kunit_case net_test_cases[] = {
 	KUNIT_CASE(netmem_unreadable_test_napi_pull_fail),
 	KUNIT_CASE(netmem_unreadable_test_napi_reuse),
 	KUNIT_CASE(netmem_unreadable_test_gro_mismatch),
+	KUNIT_CASE(netmem_unreadable_test_ip_defrag),
+	KUNIT_CASE(netmem_unreadable_test_sg_and_send),
+	KUNIT_CASE(netmem_unreadable_test_strp),
 #endif
 #endif
 	{ },
-- 
2.56.1.987.g2ec0ab4260-goog

