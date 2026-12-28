Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798460403;
	b=UZrNDWzJju30RlBiKabDYlwEHtE/zRMTe6S9gVRvEl64DVTdzLLpVrKzkFSnTj5koaTE
	 Wc5cWS6c4fHwSvYkO2F1Ppf913H5TLLJPuv1ZtNzgFn9+5h+imGYajEYGTD/Axi5vqjLS
	 8fDO7+aKi3vpbBj2yLHdhzvntH0AJ+Dt0XMD/eGxHsdxk1aQksVBd/5Ft5nBJ5eJuLOuo
	 htlB95u058AU949Xoj/vQm0NuXdJxI5lE7HgqBxskPn6BzOn44sO6h2GokCaHHdJYhRE8
	 dbWoNyVo4c/SIV/qEGpNz4tvdVF7QldmGIR75FN+BNZh71Dd2P17MLZ6J6Pp7EYJ/0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798460403;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=DIDlOa+OXrELNBKwVb8lwimnFrAbGgjrAFIPepjwtQM=;
	b=aBp9F4j01eOWKdqy72ir+ZgRGnOm4RMf7rZVdWOhlna6Lw2t4z7cksIMdGcKctRchKo5
	 w0hOozMhR7OujfvtnLlzy4/L0DQD1z74iQ+2kYjR5TUOD50mRoOoUT+FxDqhUmLDNyHcS
	 xVemd1IAJakXWR5dtW+Eqk/fz9sn/xF79MldrMKz84aruBrQUyPeIejs4VBEpspvR4sy9
	 oA2hGjYo3IW29u/25o+s/73YPzB9nQmy43I+mhD/kyS2azIlXiMIj5SSsp1Csf80+l+q5
	 AsOFpGQGrCWOWRoJ3dr+cxIAA90R/RkoihAIrCoaMjWuap76uftn29Xxap8vHMSWaWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="c6w6/r2W";
	arc=none smtp.remote-ip=209.85.215.171
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78C79606A683
	for <bpf@vger.kernel.org>; Mon, 28 Dec 2026 12:20:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78C79606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c6w6/r2W
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-ce1bf5f41deso1573422a12.3
        for <bpf@vger.kernel.org>; Mon, 28 Dec 2026 04:20:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798460402; x=1799065202; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=DIDlOa+OXrELNBKwVb8lwimnFrAbGgjrAFIPepjwtQM=;
        b=c6w6/r2WE9U+DNFmDq3hry/jWcGKlX6XpJXtpFiouZpQWKQjur5NJHOz9qoPtn4Rff
         kjdcCG5cA9IFJWlzlap1gTCMNyVWTQToBKSZrZpTZcZ+ErifxPg0QzmNj6fk5dd2aYa8
         /137Su/gLfwl8nBxTm1DvotdMLQWrGZJ1AtkoxqDfXt2WG2NPo43XefuqzaUWQdAuMFE
         9A7S4UBsqmnTMZw/8m0M/TOMjV9NqKDcN6/PEMT+Le+mc8GDHEOSKa6Po3tDwdMZYaTq
         IpmwNBgB8Dutz1uLz5pHCbLbMkTySz/na/f5KALDe/e9YwiqW8SkDT02Q9eKirCmIH0N
         ce6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798460402; x=1799065202;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DIDlOa+OXrELNBKwVb8lwimnFrAbGgjrAFIPepjwtQM=;
        b=sGCN+c9HbbElWmCEn5jLIQuDM1amPjxQDw4sZW06O93pSikmkS8/XgoaVk52n44rxU
         H8kAJQkWCCy0K6OjVf6BvNsspbCIj57qw/JgX7UjCkvpqN1goY0So+98wzNL+R1AftSo
         5zYinnH8hKHB05mhHi/fgT69uCLhH0HMLQW/WB7uJmZo+xDc1A/JZAbGZhinE2Z45rP1
         hdmfDQZx72h9kaWUzjSEIC0u7Y29RARWBxRWXjxeLJvOv//pKNaWXzATYxJ03WR4q0vQ
         LFGD67kLPgGdK74OlMU+QKmGbpzHhMPJXwzPO7u2inUOvruwQbhzd4YxQDArElmRgO0t
         aaUA==
X-Forwarded-Encrypted: i=1; AL+hErGVlF2XUS9/LtjbRw+B+tCEAc86gV5HauK0iF2XTvLxw8vJL4CVr8tgwjVXqdj+8LK40hs=@vger.kernel.org
X-Gm-Message-State: AB4q+uEL76TmVKzrI4lgsUlaj5vvpjBcHH1hX1phLOvx0KCBaI6fVwFc
	0+/MbnkjQaZRvfu4gKyE1gGC4u8K/nRqhbhGUxuyl6pIjlaqtkLaYwuk
X-Gm-Gg: AZFdTZffqj8CdU49zIf1Kqdo14YUBI/4O9AYdTMTultjHh/WgP6ZSvp0N2HFZPbP48q
	jVlp7jDrE5cSr9f/iHSE7VGZg+qnxD8C6dSq/V6rLB95iTX5BZJA4hotrZe3D8Sf9U3MjXpY2ev
	b4pEQyyYwhmzMe88xnlpkytmo3JW8xEHQorXuZQtC7bvhCTYscQVCDZSCNTTau6/07nhKVZQfne
	QazKnVhY7nmBfllTS5N0sOQZ5up5wMu8mCLVpdweDnbY0FsMQtwA7V61qrXOMRudkkoOIssIAdg
	tJHjNleRczLLX9iyfKTS+LreoZfYyFouPPnp1K2VCixoI+zdSk4ktZhqtzJjWzlWEwjZB2HEtjy
	VC7mKHv6DOVOUkL4gJ4oQ52LnnVJj3zRdONwNW1rzdVlVcJzsRrJcgxgZp4Eyn9ZjONwUt1CM+6
	Krf9Pdj8/XKIoYHtzzfHzMbl703axWC7Nv4bJkkbShdRpbLrwZ99K4koxD6toYgvX8xjU6v2fvh
	oVHLzZJ3j1kZs0jSBiw8xBBjCcNv9yOP+hbhFXqIIHdTeJeYrqSrzgJ92issl01YsGDaEkREgsf
	Yj5wuDdNp5cG316s+w/5oFM73WERd8oKY/Tx85vstn19BvttUFbHA3bKZm4cuyaeCQ==
X-Received: by 2002:a17:90b:51c3:b0:3bb:9904:9a5a with SMTP id 98e67ed59e1d1-3bbbaf8ed88mr15154422a91.4.1798460401689;
        Mon, 28 Dec 2026 04:20:01 -0800 (PST)
Received: from WIN-3OK2JT0I48R ([124.56.48.153])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6848067asm23394344a91.4.2026.12.28.04.19.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 04:20:01 -0800 (PST)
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
Subject: [PATCH net] xsk: don't expose the TX metadata address as a hardware timestamp
Date: Mon, 28 Dec 2026 21:19:24 +0900
Message-ID: <20261228121924.1200-1-sbfmt06@gmail.com>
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

Keep the pointer in struct xsk_addrs, which the skb destructor already
uses, and allocate that struct if a timestamp was requested. The hwtstamps
field then stays zero.

The bug was found, and this fix and changelog were written, with the help
of an AI assistant (Claude). It was tested in QEMU on x86-64 with single
and multi-buffer packets, with and without KASAN.

Fixes: 48eb03dd2630 ("xsk: Add TX timestamp and TX checksum offload support")
Cc: stable@vger.kernel.org
Signed-off-by: Minjun Choi <sbfmt06@gmail.com>
---
The reproducer is not posted here, I send it to the maintainers separately.

6.18.y has the same bug, but the code around it differs, so this patch will
need a backport there.

 include/linux/skbuff.h |  5 +---
 net/xdp/xsk.c          | 55 +++++++++++++++++++++++++++++-------------
 2 files changed, 39 insertions(+), 21 deletions(-)

diff --git a/include/linux/skbuff.h b/include/linux/skbuff.h
index c609cafc7a1..2f1338ec2bb 100644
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
index 0318e02e8e0..cee2518b1c8 100644
--- a/net/xdp/xsk.c
+++ b/net/xdp/xsk.c
@@ -49,6 +49,7 @@
 
 struct xsk_addrs {
 	u32 num_descs;
+	__u64 *tx_timestamp;
 	u64 addrs[MAX_SKB_FRAGS + 1];
 };
 
@@ -834,18 +835,35 @@ static struct xsk_addrs *xsk_addrs_alloc(struct sk_buff *skb)
 	return xsk_addr;
 }
 
-static int xsk_skb_destructor_set_addr(struct sk_buff *skb, u64 addr)
+static int xsk_skb_destructor_set_addr(struct sk_buff *skb, u64 addr,
+				       __u64 *tx_timestamp)
 {
-	if (IS_ENABLED(CONFIG_64BIT)) {
+	struct xsk_addrs *xsk_addr;
+
+	if (IS_ENABLED(CONFIG_64BIT) && !tx_timestamp) {
 		skb_shinfo(skb)->destructor_arg = (void *)((uintptr_t)addr | 0x1UL);
 		return 0;
 	}
 
-	if (unlikely(!__xsk_addrs_alloc(skb, addr)))
+	xsk_addr = __xsk_addrs_alloc(skb, addr);
+	if (unlikely(!xsk_addr))
 		return -ENOMEM;
+
+	xsk_addr->tx_timestamp = tx_timestamp;
 	return 0;
 }
 
+static __u64 *xsk_skb_destructor_get_tx_timestamp(struct sk_buff *skb)
+{
+	struct xsk_addrs *xsk_addr;
+
+	if (xsk_skb_destructor_is_addr(skb))
+		return NULL;
+
+	xsk_addr = (struct xsk_addrs *)skb_shinfo(skb)->destructor_arg;
+	return xsk_addr->tx_timestamp;
+}
+
 static void xsk_inc_num_desc(struct sk_buff *skb)
 {
 	struct xsk_addrs *xsk_addr;
@@ -921,11 +939,11 @@ static void xsk_cq_cancel_locked(struct xsk_buff_pool *pool, u32 n)
 INDIRECT_CALLABLE_SCOPE
 void xsk_destruct_skb(struct sk_buff *skb)
 {
-	struct xsk_tx_metadata_compl *compl = &skb_shinfo(skb)->xsk_meta;
+	__u64 *tx_timestamp = xsk_skb_destructor_get_tx_timestamp(skb);
 
-	if (compl->tx_timestamp) {
+	if (tx_timestamp) {
 		/* sw completion timestamp, not a real one */
-		*compl->tx_timestamp = ktime_get_tai_fast_ns();
+		*tx_timestamp = ktime_get_tai_fast_ns();
 	}
 
 	xsk_cq_submit_addr_locked(xdp_sk(skb->sk)->pool, skb);
@@ -933,13 +951,13 @@ void xsk_destruct_skb(struct sk_buff *skb)
 }
 
 static int xsk_skb_init_misc(struct sk_buff *skb, struct xdp_sock *xs,
-			     u64 addr)
+			     u64 addr, __u64 *tx_timestamp)
 {
 	int err;
 
 	skb_reset_network_header(skb);
 
-	err = xsk_skb_destructor_set_addr(skb, addr);
+	err = xsk_skb_destructor_set_addr(skb, addr, tx_timestamp);
 	if (unlikely(err))
 		return err;
 
@@ -979,7 +997,7 @@ static void xsk_drop_skb(struct sk_buff *skb)
 
 static int xsk_skb_metadata(struct sk_buff *skb, void *buffer,
 			    struct xdp_desc *desc, struct xsk_buff_pool *pool,
-			    u32 hr)
+			    u32 hr, __u64 **tx_timestamp)
 {
 	struct xsk_tx_metadata *meta = NULL;
 	u16 csum_start, csum_offset;
@@ -1008,9 +1026,8 @@ static int xsk_skb_metadata(struct sk_buff *skb, void *buffer,
 
 	if (flags & XDP_TXMD_FLAGS_LAUNCH_TIME)
 		skb->skb_mstamp_ns = READ_ONCE(meta->request.launch_time);
-	if (!(flags & XDP_TXMD_FLAGS_TIMESTAMP))
-		meta = NULL;
-	xsk_tx_metadata_to_compl(meta, &skb_shinfo(skb)->xsk_meta);
+	if (flags & XDP_TXMD_FLAGS_TIMESTAMP)
+		*tx_timestamp = &meta->completion.tx_timestamp;
 
 	return 0;
 }
@@ -1090,7 +1107,8 @@ static int xsk_skb_csum(struct sk_buff *skb, struct xsk_buff_pool *pool)
 }
 
 static struct sk_buff *xsk_build_skb_zerocopy(struct xdp_sock *xs,
-					      struct xdp_desc *desc)
+					      struct xdp_desc *desc,
+					      __u64 **tx_timestamp)
 {
 	struct xsk_buff_pool *pool = xs->pool;
 	u32 hr, len, ts, offset, copy, copied;
@@ -1112,7 +1130,8 @@ static struct sk_buff *xsk_build_skb_zerocopy(struct xdp_sock *xs,
 
 		skb_reserve(skb, hr);
 		if (desc->options & XDP_TX_METADATA) {
-			err = xsk_skb_metadata(skb, buffer, desc, pool, hr);
+			err = xsk_skb_metadata(skb, buffer, desc, pool, hr,
+					       tx_timestamp);
 			if (unlikely(err)) {
 				kfree_skb(skb);
 				return ERR_PTR(err);
@@ -1170,10 +1189,11 @@ static struct sk_buff *xsk_build_skb(struct xdp_sock *xs,
 {
 	struct net_device *dev = xs->dev;
 	struct sk_buff *skb = xs->skb;
+	__u64 *tx_timestamp = NULL;
 	int err;
 
 	if (dev->priv_flags & IFF_TX_SKB_NO_LINEAR) {
-		skb = xsk_build_skb_zerocopy(xs, desc);
+		skb = xsk_build_skb_zerocopy(xs, desc, &tx_timestamp);
 		if (IS_ERR(skb)) {
 			err = PTR_ERR(skb);
 			skb = NULL;
@@ -1202,7 +1222,8 @@ static struct sk_buff *xsk_build_skb(struct xdp_sock *xs,
 
 			if (desc->options & XDP_TX_METADATA) {
 				err = xsk_skb_metadata(skb, buffer, desc,
-						       xs->pool, hr);
+						       xs->pool, hr,
+						       &tx_timestamp);
 				if (unlikely(err))
 					goto free_err;
 			}
@@ -1241,7 +1262,7 @@ static struct sk_buff *xsk_build_skb(struct xdp_sock *xs,
 	}
 
 	if (!xs->skb) {
-		err = xsk_skb_init_misc(skb, xs, desc->addr);
+		err = xsk_skb_init_misc(skb, xs, desc->addr, tx_timestamp);
 		if (unlikely(err))
 			goto free_err;
 	}
-- 
2.43.0

