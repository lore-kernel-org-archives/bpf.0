Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798552892;
	b=SZcz9JcreNXdB8cwj/JzKVHCIgyJt3MS+kMRO4wFO58U6b6Dpp5VeAsKdHS5FMngqztV
	 Q7EvnaniBSbZB6gkpFg2t8bqq0y4Y9vMaWnSPT3umGCr904cSS48AZFUcu/u+N3PxEgBE
	 k2rgxPTtzMkEemCKhXRafvSywYxiS0yRZHX8DEwuapP5oOBKs/VrF6YRrC4oUjfpxPqyF
	 B+6ErcBD7RO+9Mw4FJvFqEcj3smzFadWK6HEKAeGMw7HevGiIxStBRb+fY1fSueiCnonL
	 nCWJUA8P6k8uwjcDpbmzjQKgbdA4Y8BB2Ftx8SnD6Td+iGu7BID/VBPYN/f2hvPuEKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798552892;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ip/CFlE9xKGN9frjLuhSF/D73BrdBDD2OJL+/q6tBCo=;
	b=JQyPC5FqROovSxMmADE6sFo/X9WvHeOXz0LtusAxlU4j0KSwzdR9p0NDMJN2lkAydo0N
	 1mLRB+X4Yx+hiUNprkeWPOpAsHz3kG7D69dzzQPDTCsm3cx/CKe8k0mPe3jKS3Yfp6pEf
	 QbfHyB3MUAo79Svd4HQxqOhepCoGs+iUTIRAQ4Zi5KauO3LUssjGy2XXimCStuwyOu+kK
	 DWG1LmNW+Cwxa0+zxK6bJfpnsgYT4ynZJp2q8CBIvCmWbGFu+kNvrODK4gbJaqRmzFkC0
	 ilOPmvoUK6YYgdZdbg6P+lDSeN1z8XYM02go1Lz1MGlqc7G6sE67PeJQiTJU+lOq4JA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wQaWZALY;
	arc=none smtp.remote-ip=209.85.210.170
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 960E1606A684
	for <bpf@vger.kernel.org>; Tue, 29 Dec 2026 14:01:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 960E1606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wQaWZALY
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8e0aee413c2so2206587b3a.2
        for <bpf@vger.kernel.org>; Tue, 29 Dec 2026 06:01:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798552891; x=1799157691; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ip/CFlE9xKGN9frjLuhSF/D73BrdBDD2OJL+/q6tBCo=;
        b=wQaWZALYG1xVetUDqD4puLiCsGg1NcwxvQEKsV+37AnThmFubqFH68vWi9vhIxeUb4
         z0govBeIwsnv+ZzXQuiIKvCpqb3etTaNT7DM44IKRxII1ToVamyJwLYOf0w7BfehlPWd
         a8mvtwVoIusTaf9IW7suO0oAvCSdEirb0cHkA8HlqFetTr/61TGT0D7CnaPbq5ue5Mfo
         +PJYctheVH+XHlAEVkeluIXIbxwF/k6+NZZruo4K6coO9iXGlSFl1EWmgi2er50i5Hk9
         skSWOR20+By8Rt4FlPNOpSQ+gCoox287dVzrsF2u/KDk7onZuKGQOukdCiTCnjQbcvyi
         biAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798552891; x=1799157691;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ip/CFlE9xKGN9frjLuhSF/D73BrdBDD2OJL+/q6tBCo=;
        b=mRRuHI/uD8RwqmaacO0x9ZP532/2hkzapHupL7IGn4nVj1TIHdNRKMBwUEkIt5EkA6
         2e7st0wXlhCnX176XDOweSmwHRLsEhxTt7d4fxsPTmfquVq3iLU6lQRFs29Fq5JTL6g7
         bgfmYEQc75kjPk1lruLu430U2p6+mSrge/arQgx7ukVR9eNpTd8YNRBQ3XWQCsie6vHa
         X/fFdlcquA7loZlHxiskKjwXU1k7HrTQlUvZjH8+d/zqTD5NIRwTHZv02qPFGD69ufY6
         kC8Z9U/VMmNtPC6EuNzvQD/PhG+xxG03mxLg28BH7L2iRgUL2ccnbeDXHklakKiFKaZt
         Jgbw==
X-Forwarded-Encrypted: i=1; AL+hErFM69g5KoKQapQd6ZZAcZ3So+1U88oMgQTtKweQCsZfoAsTKqzccJnfBQy/n7bG30ivwTY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEzMqmvwBEfsp8Ry7iL6AjXFQydB7LXfKyEjyXK3f0Vq0Uk34RP
	Nm3hGBMI/MV1N6jxypPpNIM9yTAshyY8NtzHzFpHiwgK7N5mAqsXyHyh
X-Gm-Gg: AZFdTZe1Xin60mh5OTKpp/YyCqOnzGcYYNP48ikKVZdsuEaMIoo+FyYaG/5ROPuLMkI
	MUco/0qUIDAaB88vLJhX1B+/6hM4uqG99flfIAtqpzADBphN2wCX/86Xq/ez0ZJGyVIc9Rg7TE7
	5oY6Uv368U1lQpXf5v2kLwE55BVjRYDC54ZQf7JPgn8drTZzSpL3cAw7f1p8KJjbvgHPUph5JEx
	RJ9hiJ85iwBgBfbmCZFbm9vorsEOxg34L4f1kBQAPqRmi9cVV9TQ76sHg+bxEmsXcP0A1ZfFugk
	nHv80P7pVehd2S4XG/flFuXWMSMl6fyGvdXwwSUi3u14WjQrloGfMCCoY3yJalHO0xPBO/KaphC
	S1OkrS9mZcMdE+dCdY5tW4y+gbuTFZVMi7BqLQNBBcITX5Ey/cGuIPR5+nnJ+RDY2pYsppURvM9
	kywGADGdEKqbtC1l0M/4ojXHdVBUzoFhnndyrQGJUMcwj26Gz+hPl1X+tbKEBrSP87urK1Vykpx
	YF4yCerWPVgoGuIlTZoU0CDM1g3QCl6nFwI4zLSZaBsC6DfABQEj7nwaUXYXt4lKBxITe7jRcDq
	OvkZtWrESJw2vHH7Uy/l4sHaaD4g5ufLHo0o6fCShKiUnsdo5ojcyArmevaaWyPF
X-Received: by 2002:a05:6a00:35ca:b0:8e0:caa1:f44a with SMTP id d2e1a72fcca58-8f274e3a8d9mr16266035b3a.60.1798552890747;
        Tue, 29 Dec 2026 06:01:30 -0800 (PST)
Received: from WIN-3OK2JT0I48R ([124.56.48.153])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623c3d8sm21805480b3a.14.2026.12.29.06.01.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 06:01:30 -0800 (PST)
From: Minjun Choi <sbfmt06@gmail.com>
To: Magnus Karlsson <magnus.karlsson@intel.com>,
	Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
	Stanislav Fomichev <sdf@fomichev.me>
Cc: =?UTF-8?q?Bj=C3=B6rn=20T=C3=B6pel?= <bjorn@kernel.org>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	John Fastabend <john.fastabend@gmail.com>,
	netdev@vger.kernel.org,
	bpf@vger.kernel.org,
	Minjun Choi <sbfmt06@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH net v2] xsk: don't expose the TX metadata address as a hardware timestamp
Date: Tue, 29 Dec 2026 23:01:22 +0900
Message-ID: <20261229140122.707-1-sbfmt06@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.2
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

xsk_skb_metadata() stores the kernel address of the completion timestamp
field in skb_shinfo(skb)->xsk_meta, which is in a union with hwtstamps.
That is fine while the skb belongs to the sender. But a packet sent over a
virtual device such as veth is received with the same shared info, and
clones for packet sockets share it as well. A socket with
SOF_TIMESTAMPING_RAW_HARDWARE then gets the address as the hardware
timestamp of the packet:

  hardware timestamp -47801047.176400072 is address 0xff562d33803000c8

An unprivileged user can do this in a user and network namespace. It tells
them where the kernel maps the umem, that is memory whose content they
control.

The skb destructor already knows the umem address of the packet, and the
metadata is at a fixed offset in front of it. So don't store the pointer,
but calculate it in the destructor, and only remember that a timestamp was
requested. On 64-bit, use a bit of destructor_arg for that, which needs no
extra memory. The hwtstamps field then stays zero.

An address that itself has one of the two flag bits set is now stored in
struct xsk_addrs, like all addresses on 32-bit. Without that, the timestamp
of a packet at an odd address would be written to the wrong place. It also
means that the completion ring returns such an address unchanged. So far
its lowest bit was lost.

The bug was found, and this fix and changelog were written, with the help
of an AI assistant (Claude). It was tested in QEMU on x86-64 over veth and
virtio-net, with single and multi-buffer packets, in aligned and unaligned
mode, with KASAN and with PREEMPT_RT.

Fixes: 48eb03dd2630 ("xsk: Add TX timestamp and TX checksum offload support")
Cc: stable@vger.kernel.org
Signed-off-by: Minjun Choi <sbfmt06@gmail.com>
---
v2:
 - Calculate the address in the destructor and only keep one bit, so that no
   extra memory is needed (Stanislav Fomichev)
 - Also handle addresses that use the flag bits themselves
v1: https://lore.kernel.org/netdev/20261228121924.1200-1-sbfmt06@gmail.com/

Bit 47 is only part of an address in a umem of more than 128 TB, which needs
64K pages. That case was not tested, but it takes the same path as
an odd address, which was.

6.18.y has the same bug, but the code around it differs, so this patch will
need a backport there.

 include/linux/skbuff.h |  5 +--
 net/xdp/xsk.c          | 99 +++++++++++++++++++++++++++++++-----------
 2 files changed, 74 insertions(+), 30 deletions(-)

diff --git a/include/linux/skbuff.h b/include/linux/skbuff.h
index c609cafc7..2f1338ec2 100644
--- a/include/linux/skbuff.h
+++ b/include/linux/skbuff.h
@@ -613,10 +613,7 @@ struct skb_shared_info {
 	/* Warning: this field is not always filled in (UFO)! */
 	unsigned short	gso_segs;
 	struct sk_buff	*frag_list;
-	union {
-		struct skb_shared_hwtstamps hwtstamps;
-		struct xsk_tx_metadata_compl xsk_meta;
-	};
+	struct skb_shared_hwtstamps hwtstamps;
 	unsigned int	gso_type;
 	u32		tskey;
 
diff --git a/net/xdp/xsk.c b/net/xdp/xsk.c
index 1e9f243de..0d582b63c 100644
--- a/net/xdp/xsk.c
+++ b/net/xdp/xsk.c
@@ -47,8 +47,19 @@
 #define TX_BATCH_SIZE 32
 #define MAX_PER_SOCKET_BUDGET 32
 
+/* On 64-bit, the address of a packet with one descriptor is stored in
+ * destructor_arg itself, together with these flags. An address that uses one
+ * of these bits is stored in struct xsk_addrs instead. Bit 47 is only used in
+ * a umem of more than 128 TB.
+ */
+#define XSK_DESTRUCTOR_ADDR		BIT_ULL(0)
+#define XSK_DESTRUCTOR_TX_TIMESTAMP	BIT_ULL(XSK_UNALIGNED_BUF_OFFSET_SHIFT - 1)
+#define XSK_DESTRUCTOR_FLAGS		(XSK_DESTRUCTOR_ADDR | \
+					 XSK_DESTRUCTOR_TX_TIMESTAMP)
+
 struct xsk_addrs {
 	u32 num_descs;
+	bool tx_timestamp;
 	u64 addrs[MAX_SKB_FRAGS + 1];
 };
 
@@ -800,15 +811,22 @@ static int xsk_cq_reserve_locked(struct xsk_buff_pool *pool)
 
 static bool xsk_skb_destructor_is_addr(struct sk_buff *skb)
 {
-	return (uintptr_t)skb_shinfo(skb)->destructor_arg & 0x1UL;
+	return (uintptr_t)skb_shinfo(skb)->destructor_arg & XSK_DESTRUCTOR_ADDR;
 }
 
 static u64 xsk_skb_destructor_get_addr(struct sk_buff *skb)
 {
-	return (u64)((uintptr_t)skb_shinfo(skb)->destructor_arg & ~0x1UL);
+	return (uintptr_t)skb_shinfo(skb)->destructor_arg & ~XSK_DESTRUCTOR_FLAGS;
+}
+
+static bool xsk_skb_destructor_get_tx_timestamp(struct sk_buff *skb)
+{
+	return (uintptr_t)skb_shinfo(skb)->destructor_arg &
+	       XSK_DESTRUCTOR_TX_TIMESTAMP;
 }
 
-static struct xsk_addrs *__xsk_addrs_alloc(struct sk_buff *skb, u64 addr)
+static struct xsk_addrs *__xsk_addrs_alloc(struct sk_buff *skb, u64 addr,
+					   bool tx_timestamp)
 {
 	struct xsk_addrs *xsk_addr;
 
@@ -817,6 +835,7 @@ static struct xsk_addrs *__xsk_addrs_alloc(struct sk_buff *skb, u64 addr)
 		return NULL;
 
 	xsk_addr->addrs[0] = addr;
+	xsk_addr->tx_timestamp = tx_timestamp;
 	skb_shinfo(skb)->destructor_arg = (void *)xsk_addr;
 	return xsk_addr;
 }
@@ -828,20 +847,25 @@ static struct xsk_addrs *xsk_addrs_alloc(struct sk_buff *skb)
 	if (!xsk_skb_destructor_is_addr(skb))
 		return (struct xsk_addrs *)skb_shinfo(skb)->destructor_arg;
 
-	xsk_addr = __xsk_addrs_alloc(skb, xsk_skb_destructor_get_addr(skb));
+	xsk_addr = __xsk_addrs_alloc(skb, xsk_skb_destructor_get_addr(skb),
+				     xsk_skb_destructor_get_tx_timestamp(skb));
 	if (likely(xsk_addr))
 		xsk_addr->num_descs = 1;
 	return xsk_addr;
 }
 
-static int xsk_skb_destructor_set_addr(struct sk_buff *skb, u64 addr)
+static int xsk_skb_destructor_set_addr(struct sk_buff *skb, u64 addr,
+				       bool tx_timestamp)
 {
-	if (IS_ENABLED(CONFIG_64BIT)) {
-		skb_shinfo(skb)->destructor_arg = (void *)((uintptr_t)addr | 0x1UL);
+	if (IS_ENABLED(CONFIG_64BIT) && likely(!(addr & XSK_DESTRUCTOR_FLAGS))) {
+		addr |= XSK_DESTRUCTOR_ADDR;
+		if (tx_timestamp)
+			addr |= XSK_DESTRUCTOR_TX_TIMESTAMP;
+		skb_shinfo(skb)->destructor_arg = (void *)(uintptr_t)addr;
 		return 0;
 	}
 
-	if (unlikely(!__xsk_addrs_alloc(skb, addr)))
+	if (unlikely(!__xsk_addrs_alloc(skb, addr, tx_timestamp)))
 		return -ENOMEM;
 	return 0;
 }
@@ -918,28 +942,49 @@ static void xsk_cq_cancel_locked(struct xsk_buff_pool *pool, u32 n)
 	spin_unlock(&pool->cq->cq_cached_prod_lock);
 }
 
-INDIRECT_CALLABLE_SCOPE
-void xsk_destruct_skb(struct sk_buff *skb)
+static void xsk_skb_complete_tx_timestamp(struct xsk_buff_pool *pool,
+					  struct sk_buff *skb)
 {
-	struct xsk_tx_metadata_compl *compl = &skb_shinfo(skb)->xsk_meta;
+	struct xsk_tx_metadata *meta;
+	struct xsk_addrs *xsk_addr;
+	bool tx_timestamp;
+	u64 addr;
 
-	if (compl->tx_timestamp) {
-		/* sw completion timestamp, not a real one */
-		*compl->tx_timestamp = ktime_get_tai_fast_ns();
+	if (likely(xsk_skb_destructor_is_addr(skb))) {
+		tx_timestamp = xsk_skb_destructor_get_tx_timestamp(skb);
+		addr = xsk_skb_destructor_get_addr(skb);
+	} else {
+		xsk_addr = (struct xsk_addrs *)skb_shinfo(skb)->destructor_arg;
+		tx_timestamp = xsk_addr->tx_timestamp;
+		addr = xsk_addr->addrs[0];
 	}
 
-	xsk_cq_submit_addr_locked(xdp_sk(skb->sk)->pool, skb);
+	if (!tx_timestamp)
+		return;
+
+	meta = xsk_buff_raw_get_data(pool, addr) - pool->tx_metadata_len;
+	/* sw completion timestamp, not a real one */
+	meta->completion.tx_timestamp = ktime_get_tai_fast_ns();
+}
+
+INDIRECT_CALLABLE_SCOPE
+void xsk_destruct_skb(struct sk_buff *skb)
+{
+	struct xsk_buff_pool *pool = xdp_sk(skb->sk)->pool;
+
+	xsk_skb_complete_tx_timestamp(pool, skb);
+	xsk_cq_submit_addr_locked(pool, skb);
 	sock_wfree(skb);
 }
 
 static int xsk_skb_init_misc(struct sk_buff *skb, struct xdp_sock *xs,
-			     u64 addr)
+			     u64 addr, bool tx_timestamp)
 {
 	int err;
 
 	skb_reset_network_header(skb);
 
-	err = xsk_skb_destructor_set_addr(skb, addr);
+	err = xsk_skb_destructor_set_addr(skb, addr, tx_timestamp);
 	if (unlikely(err))
 		return err;
 
@@ -962,7 +1007,7 @@ static void xsk_drop_skb(struct sk_buff *skb)
 
 static int xsk_skb_metadata(struct sk_buff *skb, void *buffer,
 			    struct xdp_desc *desc, struct xsk_buff_pool *pool,
-			    u32 hr)
+			    u32 hr, bool *tx_timestamp)
 {
 	struct xsk_tx_metadata *meta = NULL;
 	u16 csum_start, csum_offset;
@@ -991,9 +1036,7 @@ static int xsk_skb_metadata(struct sk_buff *skb, void *buffer,
 
 	if (flags & XDP_TXMD_FLAGS_LAUNCH_TIME)
 		skb->skb_mstamp_ns = READ_ONCE(meta->request.launch_time);
-	if (!(flags & XDP_TXMD_FLAGS_TIMESTAMP))
-		meta = NULL;
-	xsk_tx_metadata_to_compl(meta, &skb_shinfo(skb)->xsk_meta);
+	*tx_timestamp = flags & XDP_TXMD_FLAGS_TIMESTAMP;
 
 	return 0;
 }
@@ -1073,7 +1116,8 @@ static int xsk_skb_csum(struct sk_buff *skb, struct xsk_buff_pool *pool)
 }
 
 static struct sk_buff *xsk_build_skb_zerocopy(struct xdp_sock *xs,
-					      struct xdp_desc *desc)
+					      struct xdp_desc *desc,
+					      bool *tx_timestamp)
 {
 	struct xsk_buff_pool *pool = xs->pool;
 	u32 hr, len, ts, offset, copy, copied;
@@ -1095,7 +1139,8 @@ static struct sk_buff *xsk_build_skb_zerocopy(struct xdp_sock *xs,
 
 		skb_reserve(skb, hr);
 		if (desc->options & XDP_TX_METADATA) {
-			err = xsk_skb_metadata(skb, buffer, desc, pool, hr);
+			err = xsk_skb_metadata(skb, buffer, desc, pool, hr,
+					       tx_timestamp);
 			if (unlikely(err)) {
 				kfree_skb(skb);
 				return ERR_PTR(err);
@@ -1153,10 +1198,11 @@ static struct sk_buff *xsk_build_skb(struct xdp_sock *xs,
 {
 	struct net_device *dev = xs->dev;
 	struct sk_buff *skb = xs->skb;
+	bool tx_timestamp = false;
 	int err;
 
 	if (dev->priv_flags & IFF_TX_SKB_NO_LINEAR) {
-		skb = xsk_build_skb_zerocopy(xs, desc);
+		skb = xsk_build_skb_zerocopy(xs, desc, &tx_timestamp);
 		if (IS_ERR(skb)) {
 			err = PTR_ERR(skb);
 			skb = NULL;
@@ -1185,7 +1231,8 @@ static struct sk_buff *xsk_build_skb(struct xdp_sock *xs,
 
 			if (desc->options & XDP_TX_METADATA) {
 				err = xsk_skb_metadata(skb, buffer, desc,
-						       xs->pool, hr);
+						       xs->pool, hr,
+						       &tx_timestamp);
 				if (unlikely(err))
 					goto free_err;
 			}
@@ -1224,7 +1271,7 @@ static struct sk_buff *xsk_build_skb(struct xdp_sock *xs,
 	}
 
 	if (!xs->skb) {
-		err = xsk_skb_init_misc(skb, xs, desc->addr);
+		err = xsk_skb_init_misc(skb, xs, desc->addr, tx_timestamp);
 		if (unlikely(err))
 			goto free_err;
 	}
-- 
2.43.0

