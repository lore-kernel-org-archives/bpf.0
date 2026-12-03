Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796332169;
	b=gl6M2nDNLaebF4SiAGbmd4ON2FMuSHLN34/79Xrs5aEyynXDVKL+1hO2MCDg7AmX5agw
	 tmnWg84UJHIbD+NVntr804phSCJgioyqJp1wR/kCJV8ei0qY1/TN/Welu8FN6zX5tH1tz
	 QNGaXoIuRv2AldAuxQeJfJwvXSS+PbkkctNP5dMGEO3c1MOYFyjCIdyJjaWl1Bo16ubdZ
	 6BJWpXZn9H8Zm8GlW8PcV2RCF/PP8kxqRcn9i5yZoqqX+z29klAvJjUtV+3NsqrRGHqzn
	 zkicF+nuYz6NbU8YIuhsieVja5jrFjI4NeIZa+oj6opUdEvCcU0gbN8jWTYYM0SOYCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796332169;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=OShN0auFP/Ck4iguPqBnR3rQBYEWA3IWM4wWQI4uOoY=;
	b=TRqtp2lvwINTKEIZedWbs1n5FIIZ6MUhS0Z1+l2xdQ66nfbc6kvq+k2pIZMywKZW1ZHU
	 dhbrqtcO2XY4pXbK+dxDRNSu7T5qcJT6j1x0+1ZbYAaAjZMo+sSMOIw9d5NjRmn1084nl
	 k3+D2iL0lZEQqp+bpzIaWd1h0BPcto4F8zrO70Stfk8YTR6xCa5SRHRj+tc1C8UroANC2
	 gfbDWWqMmYKarCMtwzNRJK7YCh/t2gEO8wr2FmWsWQr+noKq6l4hV2qWZX72z+5Rl0AHX
	 g7QoP+8UiKx3Vbfup1wD8D3ZZ8vXNjnhNfgkmsH56hHAxXnTy6SjQijtLxrspts/HXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--tavip.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="OE9l0/MN";
	arc=none smtp.remote-ip=209.85.214.200
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAA1460A2627
	for <bpf@vger.kernel.org>; Thu,  3 Dec 2026 21:09:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BAA1460A2627
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--tavip.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=OE9l0/MN
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f0329e57eeso2341325ad.3
        for <bpf@vger.kernel.org>; Thu, 03 Dec 2026 13:09:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796332168; x=1796936968; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OShN0auFP/Ck4iguPqBnR3rQBYEWA3IWM4wWQI4uOoY=;
        b=OE9l0/MNLZBGpZHtYzgNLVoQNdfzNaipLfY3mqKRgcviIL3BfkNicCz0ltkpydBIPv
         ZD6CefbH7Wv3sG4uVxWNYJpwAQ+VYShuS415tH626vK3nrAOaMmyGKIuj+KDoGcSV6il
         ldQFAylJXuJYdr0iL8c18F7864zYNHUhJgL8HmHqCr1DAgVoxduvNYlT0buLlprW6YVP
         dp0PXD6+6I4LlGQ6H5umxkCV5z6Cgm8ljvyPCH35K1CtEYwnIntr8Sro9ePFy48QNIXi
         hjBu/+PT9blTkJjQguE/sp9Z4EfsO4NBVbV62Npp0NtzFZHMXVUHvEhEcJWVqrUIrQ0z
         uaAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796332168; x=1796936968;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OShN0auFP/Ck4iguPqBnR3rQBYEWA3IWM4wWQI4uOoY=;
        b=HpeoC4q8uQWym/4XPARl511CUbyHd88xorggmaVlYP+7LEtOYVwh3CnR4gQT38WgCn
         A4QWLerYGiABB/oQUsxhSNEhUS81UkVSqIWU8H7/MzT4AF1xk88C0B8SaKPZcWH2KJNK
         VmSqJrYTiwBzIx3Yj7zRfWbZPdWqNas+B/drlFl5SM3TruVI65QCkVksNAoXKe9tSSwD
         plpYw+IuFDqMsak89vRmFz0C6/qo9XetJwk4UQkkosCEepgBHJr4udymxy3MxVg4J9cC
         BXY/9n8SGdC8hD0KRADtceiU9ohl+NQypRZHJLwRq5krKDbt/AxNAEP5qSXQZCx3xBdt
         Tivg==
X-Forwarded-Encrypted: i=1; AL+hErGseOsHNRviyaqsE6ZbFBXiWOCkvr0zZrrJOi+2ACAo2EDgFLOOY11tVrj9cjThJ1kiWyY=@vger.kernel.org
X-Gm-Message-State: APuU4Z9wcAZwUEEGifOuW/f4h7+eztAt7ega+cD193yms4kAzz6XKvME
	La8HG/vHs63MozjQbueo8T0OzV/LD1vWZuVkvgrJncvBFdOOD/CQtMxNRwjXFxkvOFxLKzO5+0y
	Ztw==
X-Received: from plblf13.prod.google.com ([2002:a17:902:fb4d:b0:2e9:4bf0:5f17])
 (user=tavip job=prod-delivery.src-stubby-dispatcher) by 2002:a17:903:41cc:b0:2e6:7c6:8d40
 with SMTP id d9443c01a7336-2f1b6140528mr2149585ad.27.1796332167606; Thu, 03
 Dec 2026 13:09:27 -0800 (PST)
Date: Thu,  3 Dec 2026 21:09:18 +0000
In-Reply-To: <cover.1796329894.git.tavip@google.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <cover.1796329894.git.tavip@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <7cd1ee7c97bba0d276b9a09aa7cdfa38b08c96cc.1796329894.git.tavip@google.com>
Subject: [PATCH net 08/10] net: kunit: test unreadable net_iov defrag and skb helpers
From: Octavian Purdila <tavip@google.com>
To: netdev@vger.kernel.org, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, Neal Cardwell <ncardwell@google.com>, 
	Kuniyuki Iwashima <kuniyu@google.com>, David Ahern <dsahern@kernel.org>, Ido Schimmel <idosch@nvidia.com>, 
	John Fastabend <john.fastabend@gmail.com>, Jakub Sitnicki <jakub@cloudflare.com>, 
	Jiayuan Chen <jiayuan.chen@linux.dev>, Sabrina Dubroca <sd@queasysnail.net>, 
	Shuah Khan <shuah@kernel.org>, Mina Almasry <almasrymina@google.com>, 
	Stanislav Fomichev <sdf@fomichev.me>, Kaiyuan Zhang <kaiyuanz@google.com>, 
	Ilias Apalodimas <ilias.apalodimas@linaro.org>, Jesper Dangaard Brouer <hawk@kernel.org>, 
	Matteo Croce <mcroce@microsoft.com>, Herbert Xu <herbert@gondor.apana.org.au>, 
	Edward Cree <ecree.xilinx@gmail.com>, bpf@vger.kernel.org, 
	linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Add KUnit regression tests in net_test covering mixed-readability
rejection and uniformly unreadable reassembly across IPv4 and Netfilter
IPv6 fragment reassembly, scatterlist conversion via skb_to_sgvec(),
skb_send_sock_locked(), and strparser stream aborting, verifying that
page_pool and binding reference counts remain balanced.

Assisted-by: LLM
Signed-off-by: Octavian Purdila <tavip@google.com>
---
 net/core/net_test.c | 382 ++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 382 insertions(+)

diff --git a/net/core/net_test.c b/net/core/net_test.c
index b939cc93e9050..8da6c5ab4430c 100644
--- a/net/core/net_test.c
+++ b/net/core/net_test.c
@@ -516,14 +516,23 @@ static void ip_tunnel_flags_test_run(struct kunit *test)
 /* Netmem & SKB fragment refcounting */
 
 #include <linux/etherdevice.h>
+#include <linux/ipv6.h>
+#include <linux/scatterlist.h>
 #include <linux/skbuff_ref.h>
 #include <net/gro.h>
 #include <net/ip.h>
+#if IS_REACHABLE(CONFIG_NF_DEFRAG_IPV6)
+#include <net/ipv6_frag.h>
+#include <net/netfilter/ipv6/nf_defrag_ipv6.h>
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
@@ -1962,6 +1971,377 @@ static void netmem_unreadable_test_napi_reuse(struct kunit *test)
 	kunit_release_action(test, gro_test_napi_cleanup_action, ctx);
 	netmem_unreadable_env_check(test, env);
 }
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
+	skb_reset_network_header(skb);
+	iph = skb_put_zero(skb, sizeof(*iph));
+	iph->version = 4;
+	iph->ihl = 5;
+	iph->ttl = 64;
+	iph->id = htons(id);
+	iph->protocol = IPPROTO_UDP;
+	iph->saddr = htonl(0x7f000001);
+	iph->daddr = htonl(0x7f000001);
+	iph->frag_off = htons(frag_off);
+	iph->tot_len = htons(sizeof(*iph) + 16);
+	ip_send_check(iph);
+	return skb;
+}
+
+#if IS_REACHABLE(CONFIG_NF_DEFRAG_IPV6)
+static struct sk_buff *alloc_ipv6_frag_skb(u32 id, u16 frag_off)
+{
+	struct frag_hdr *fhdr;
+	struct ipv6hdr *ip6h;
+	struct sk_buff *skb;
+
+	skb = alloc_skb(128, GFP_KERNEL);
+	if (!skb)
+		return NULL;
+
+	skb->dev = init_net.loopback_dev;
+	skb->protocol = htons(ETH_P_IPV6);
+	skb_reset_network_header(skb);
+	ip6h = skb_put_zero(skb, sizeof(*ip6h));
+	ip6h->version = 6;
+	ip6h->nexthdr = NEXTHDR_FRAGMENT;
+	ip6h->hop_limit = 64;
+	ip6h->saddr.s6_addr[15] = 1;
+	ip6h->daddr.s6_addr[15] = 1;
+	ip6h->payload_len = htons(sizeof(*fhdr) + 16);
+	skb_set_transport_header(skb, skb->len);
+	fhdr = skb_put_zero(skb, sizeof(*fhdr));
+	fhdr->nexthdr = IPPROTO_UDP;
+	fhdr->frag_off = htons(frag_off);
+	fhdr->identification = htonl(id);
+	return skb;
+}
+#endif
+
+static void netmem_unreadable_test_ip_defrag(struct kunit *test)
+{
+	struct netmem_unreadable_env *env = netmem_unreadable_env_init(test);
+	struct sk_buff *frag1, *frag2, *child;
+	int err;
+
+	/* IPv4: readable first fragment + unreadable second fragment must fail
+	 * and tear down the fragment queue.
+	 */
+	frag1 = alloc_ipv4_frag_skb(0x4242, IP_MF);
+	frag2 = alloc_ipv4_frag_skb(0x4242, 16 >> 3);
+	if (!frag1 || !frag2) {
+		consume_skb(frag1);
+		consume_skb(frag2);
+		KUNIT_FAIL_AND_ABORT(test, "failed to allocate IPv4 frags");
+	}
+	skb_put_zero(frag1, 16);
+	netmem_unreadable_add_frag(frag2, env, 0, 16);
+
+	local_bh_disable();
+	err = ip_defrag(&init_net, frag1, IP_DEFRAG_LOCAL_DELIVER);
+	local_bh_enable();
+	if (err != -EINPROGRESS) {
+		if (!err)
+			consume_skb(frag1);
+		consume_skb(frag2);
+		KUNIT_FAIL_AND_ABORT(test, "frag1 ip_defrag failed: %d", err);
+	}
+
+	local_bh_disable();
+	err = ip_defrag(&init_net, frag2, IP_DEFRAG_LOCAL_DELIVER);
+	local_bh_enable();
+	KUNIT_EXPECT_EQ(test, err, -EINVAL);
+	if (!err)
+		consume_skb(frag2);
+
+	/* IPv4: unreadable first fragment + readable second fragment must fail
+	 * and release the queued unreadable fragment cleanly.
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
+	local_bh_disable();
+	err = ip_defrag(&init_net, frag1, IP_DEFRAG_LOCAL_DELIVER);
+	local_bh_enable();
+	if (err != -EINPROGRESS) {
+		if (!err)
+			consume_skb(frag1);
+		consume_skb(frag2);
+		KUNIT_FAIL_AND_ABORT(test, "frag1 ip_defrag failed: %d", err);
+	}
+
+	local_bh_disable();
+	err = ip_defrag(&init_net, frag2, IP_DEFRAG_LOCAL_DELIVER);
+	local_bh_enable();
+	KUNIT_EXPECT_EQ(test, err, -EINVAL);
+	if (!err)
+		consume_skb(frag2);
+
+	/* IPv4: uniformly unreadable fragments reassemble cleanly. */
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
+	local_bh_disable();
+	err = ip_defrag(&init_net, frag1, IP_DEFRAG_LOCAL_DELIVER);
+	local_bh_enable();
+	if (err != -EINPROGRESS) {
+		if (!err)
+			consume_skb(frag1);
+		consume_skb(frag2);
+		KUNIT_FAIL_AND_ABORT(test, "frag1 ip_defrag failed: %d", err);
+	}
+
+	local_bh_disable();
+	err = ip_defrag(&init_net, frag2, IP_DEFRAG_LOCAL_DELIVER);
+	local_bh_enable();
+	KUNIT_EXPECT_EQ(test, err, 0);
+	if (!err) {
+		KUNIT_EXPECT_FALSE(test, skb_frags_readable(frag2));
+		KUNIT_EXPECT_EQ(test, frag2->len, sizeof(struct iphdr) + 32);
+		consume_skb(frag2);
+	}
+
+	/* IPv4: uniformly unreadable first fragment that already carries a
+	 * frag_list propagates unreadable to the wrapper skb.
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
+	local_bh_disable();
+	err = ip_defrag(&init_net, frag1, IP_DEFRAG_LOCAL_DELIVER);
+	local_bh_enable();
+	if (err != -EINPROGRESS) {
+		if (!err)
+			consume_skb(frag1);
+		consume_skb(frag2);
+		KUNIT_FAIL_AND_ABORT(test, "frag1 ip_defrag failed: %d", err);
+	}
+
+	local_bh_disable();
+	err = ip_defrag(&init_net, frag2, IP_DEFRAG_LOCAL_DELIVER);
+	local_bh_enable();
+	KUNIT_EXPECT_EQ(test, err, 0);
+	if (!err) {
+		struct sk_buff *fl = skb_shinfo(frag2)->frag_list;
+
+		KUNIT_EXPECT_FALSE(test, skb_frags_readable(frag2));
+		KUNIT_EXPECT_NOT_NULL(test, fl);
+		if (fl)
+			KUNIT_EXPECT_FALSE(test, skb_frags_readable(fl));
+		consume_skb(frag2);
+	}
+
+#if IS_REACHABLE(CONFIG_NF_DEFRAG_IPV6)
+	/* Netfilter IPv6: mixed readability must fail and kill the queue. */
+	frag1 = alloc_ipv6_frag_skb(0x4242, IP6_MF);
+	frag2 = alloc_ipv6_frag_skb(0x4242, 16);
+	if (!frag1 || !frag2) {
+		consume_skb(frag1);
+		consume_skb(frag2);
+		KUNIT_FAIL_AND_ABORT(test, "failed to allocate IPv6 frags");
+	}
+	netmem_unreadable_add_frag(frag1, env, 0, 16);
+	skb_put_zero(frag2, 16);
+
+	err = nf_ct_frag6_gather(&init_net, frag1, 0);
+	if (err != -EINPROGRESS) {
+		consume_skb(frag1);
+		consume_skb(frag2);
+		KUNIT_FAIL_AND_ABORT(test, "frag1 nf_ct_frag6_gather failed: %d",
+				     err);
+	}
+
+	err = nf_ct_frag6_gather(&init_net, frag2, 0);
+	KUNIT_EXPECT_EQ(test, err, -EINVAL);
+	if (err != -EINPROGRESS)
+		consume_skb(frag2);
+
+	/* Netfilter IPv6: uniformly unreadable fragments reassemble cleanly. */
+	frag1 = alloc_ipv6_frag_skb(0x4243, IP6_MF);
+	frag2 = alloc_ipv6_frag_skb(0x4243, 16);
+	if (!frag1 || !frag2) {
+		consume_skb(frag1);
+		consume_skb(frag2);
+		KUNIT_FAIL_AND_ABORT(test, "failed to allocate IPv6 frags");
+	}
+	netmem_unreadable_add_frag(frag1, env, 0, 16);
+	netmem_unreadable_add_frag(frag2, env, 0, 16);
+
+	err = nf_ct_frag6_gather(&init_net, frag1, 0);
+	if (err != -EINPROGRESS) {
+		consume_skb(frag1);
+		consume_skb(frag2);
+		KUNIT_FAIL_AND_ABORT(test, "frag1 nf_ct_frag6_gather failed: %d",
+				     err);
+	}
+
+	err = nf_ct_frag6_gather(&init_net, frag2, 0);
+	KUNIT_EXPECT_EQ(test, err, 0);
+	if (!err)
+		KUNIT_EXPECT_FALSE(test, skb_frags_readable(frag2));
+	if (err != -EINPROGRESS)
+		consume_skb(frag2);
+#endif
+
+	netmem_unreadable_env_check(test, env);
+}
+
+KUNIT_DEFINE_ACTION_WRAPPER(sock_release_action, sock_release, struct socket *);
+KUNIT_DEFINE_ACTION_WRAPPER(consume_skb_action, consume_skb, struct sk_buff *);
+
+#if IS_REACHABLE(CONFIG_STREAM_PARSER)
+struct test_strp_ctx {
+	struct strparser strp;
+	struct socket *sock;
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
+	kfree_skb(skb);
+}
+#endif
+
+static void netmem_unreadable_test_sg_and_strp(struct kunit *test)
+{
+	struct netmem_unreadable_env *env = netmem_unreadable_env_init(test);
+	struct scatterlist sg[4];
+	struct socket *tx_sock;
+	struct sk_buff *skb;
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
+	lock_sock(tx_sock->sk);
+	ret = skb_send_sock_locked(tx_sock->sk, skb, 8, 64);
+	release_sock(tx_sock->sk);
+	KUNIT_EXPECT_EQ(test, ret, -EFAULT);
+	kunit_release_action(test, sock_release_action, tx_sock);
+	kunit_release_action(test, consume_skb_action, skb);
+
+#if IS_REACHABLE(CONFIG_STREAM_PARSER)
+	{
+		static const struct strp_callbacks cb = {
+			.parse_msg = dummy_strp_parse,
+			.rcv_msg = dummy_strp_rcv,
+		};
+		struct test_strp_ctx *ctx;
+
+		ctx = kunit_kzalloc(test, sizeof(*ctx), GFP_KERNEL);
+		KUNIT_ASSERT_NOT_NULL(test, ctx);
+		KUNIT_ASSERT_EQ(test,
+				sock_create_kern(&init_net, AF_INET,
+						 SOCK_STREAM, IPPROTO_TCP,
+						 &ctx->sock),
+				0);
+		ctx->sock->sk->sk_state = TCP_ESTABLISHED;
+		tcp_sk(ctx->sock->sk)->copied_seq = 0;
+		tcp_sk(ctx->sock->sk)->rcv_nxt = 64;
+		ret = strp_init(&ctx->strp, ctx->sock->sk, &cb);
+		if (ret) {
+			ctx->sock->sk->sk_state = TCP_CLOSE;
+			sock_release(ctx->sock);
+			KUNIT_ASSERT_EQ(test, ret, 0);
+		}
+		ret = kunit_add_action_or_reset(test, test_strp_cleanup_act,
+						ctx);
+		KUNIT_ASSERT_EQ(test, ret, 0);
+
+		skb = alloc_skb(0, GFP_KERNEL);
+		KUNIT_ASSERT_NOT_NULL(test, skb);
+		netmem_unreadable_add_frag(skb, env, 0, 64);
+		TCP_SKB_CB(skb)->seq = 0;
+		TCP_SKB_CB(skb)->end_seq = 64;
+		skb_queue_tail(&ctx->sock->sk->sk_receive_queue, skb);
+
+		local_bh_disable();
+		bh_lock_sock(ctx->sock->sk);
+		strp_data_ready(&ctx->strp);
+		bh_unlock_sock(ctx->sock->sk);
+		local_bh_enable();
+
+		KUNIT_EXPECT_TRUE(test, ctx->strp.stopped);
+		KUNIT_EXPECT_EQ(test, READ_ONCE(ctx->sock->sk->sk_err), EFAULT);
+
+		kunit_release_action(test, test_strp_cleanup_act, ctx);
+	}
+#endif
+
+	netmem_unreadable_env_check(test, env);
+}
 #endif
 #endif
 
@@ -2033,6 +2413,8 @@ static struct kunit_case net_test_cases[] = {
 	KUNIT_CASE(netmem_ref_test_tcp_devmem_recv),
 	KUNIT_CASE(netmem_unreadable_test_napi_pull_fail),
 	KUNIT_CASE(netmem_unreadable_test_napi_reuse),
+	KUNIT_CASE(netmem_unreadable_test_ip_defrag),
+	KUNIT_CASE(netmem_unreadable_test_sg_and_strp),
 #endif
 #endif
 	{ },
-- 
2.56.1.915.g69d5ec7298-goog

