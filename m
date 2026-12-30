Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798655818;
	b=tloe5lKJ0QEQbG+0SRaR05rv0KKyw8CKLJiLmN6JMNSjjBZ9Q8eipMDWOWPqH3N4TOvP
	 U+WRnrNYTEpJLldZ8pfzOKrU4kHwwI+INNoNimDMqZtUi8GhIt2tnyomHr2JYBtIWgEZe
	 a+ElklEzU3t7b8MDy4C3woqFIimqRmX4gb4ILzdHSDGXu2q+syEOWS4ZC+re8K8D8z1ij
	 3dcXCQ5FIw4SLxc/zVZGLRWwE33Jge8el/NxfORj9nOwRv97VesV2RgYiYqd+w/Gr0P2v
	 ySRCcOXEl9dmNhfuOHHzhLnt0NQW0HvZjmiSCU07NTrM9zJQoof8fC6BpnVay7rTUgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798655818;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=1yAHK/4RrnnKwQmY8aK+tb50pwiPvNDgkh/w5gd9Wq0=;
	b=Cfs3kDKVzAt69ZfzA9R2JMOPBBL5qBqL3qqLZ+W2g1uxitF51nVNKnMyJ3S4TY9ZDcM+
	 hvad4cJVO7uNK9Zl/2ERyt+ysqoXOV9lxGfBjWwhr4QPybCU81Cm8Lru9diZHsV/ZpugT
	 7pBFwZG0Jc6hdN9M7FxyKCw+hIIgnsSGoX0pg6PdhsuJRTReOl3GepDrPF/wDug5dqb5P
	 d25HELWcjfqy69HA/5R+MSAZazey3Me2kGDmW1fqJyMlA5bsJNhRB9FV9YO9864fIg+W4
	 milpmJZxntQCS2+gd0vvprQiJqw47HpMDVVcbiUebuHqoBnMMjX9Cb2CvqHEvsgkKCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=emv02h5R;
	arc=none smtp.remote-ip=209.85.215.178
Received: from mail-pg1-f178.google.com (mail-pg1-f178.google.com [209.85.215.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 720A5606A683
	for <bpf@vger.kernel.org>; Wed, 30 Dec 2026 18:36:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 720A5606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=emv02h5R
Received: by mail-pg1-f178.google.com with SMTP id 41be03b00d2f7-ce1a838a5b6so4177598a12.1
        for <bpf@vger.kernel.org>; Wed, 30 Dec 2026 10:36:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798655818; x=1799260618; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=1yAHK/4RrnnKwQmY8aK+tb50pwiPvNDgkh/w5gd9Wq0=;
        b=emv02h5Rd2QugorsB+dN02zueezhShS5T0U5Bi9IiXeQKUeUmNUd738l0TkCGu7bPk
         i+5aiFXIWHSCDVfifdU+gBks0AmVNlwUaWOTYBQDEirdLZjwvp9AHXxDEcSzEMUzlyrr
         Jtgpwz5jtKJ6A0je/Hd0fHWie7CH+zbMwKSkktjHWynyndVm95tmSoQnQE5paVDyjiIN
         jW1agI+u09vs6OG7NR3VhJP3FKaC4yTgdG5pBy/M26Wz6EeTf85DpmCSPvsu1EnzsuLm
         tHIgQl/qA/A5c4CTCRaonW5QdbyNy0erPBOS4Jes8r6nhweMGxDKlz8tdmKP8sHBZ57c
         s6OA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798655818; x=1799260618;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1yAHK/4RrnnKwQmY8aK+tb50pwiPvNDgkh/w5gd9Wq0=;
        b=RneBstSeIO274zizdx+5kSYxbgyqyQvESZNB2bRqCsnt4CgDnyE/rexqgUhoP3usEB
         CpltcyI9a05QQnZNy4kS/1Y4aT6XFcw6JrZPHkqo8gOzkmjJWOc3BIorJ73IwxZJhgiQ
         ++gBb20C+uCdHpTkq6u06PCBk5WzuGMR+X4IyqaYQk79S1eg0IUt7XvU7qMjwdI4HUHU
         Cls2n3TFObCHsZAKyDfJS/B06RomFhRRicHtrtrXTZ5gf2nesQfw+sTmL4R1cmdhYO8r
         hBfuXpVupqKDlUIEYEcdQTNqICLsTnf5u+8IC88tHkVDqHkGjsofQLtsIKEw8xb5TVOC
         X3fw==
X-Forwarded-Encrypted: i=1; AL+hErHZkOxlsTp+h+qqHAY2bwl8vN0qsn0YBMmCu9dBQb3o3ePTj0/ks20KrOcPIBL/ivILs/k=@vger.kernel.org
X-Gm-Message-State: AB4q+uEcF2uKjxLxBzHTFUU9QiR9uOFmiA/mjBiM2voLvIJD+N9U4WDA
	2nx9IiN+02LdX4QCryDfLy0c+CqIsxmToc9v3tysMLaLwl2PjMlZFfla
X-Gm-Gg: AZFdTZegYaNXjCGPO6MENWQjg5YBqR4mXyU0FNBGB+qIJDwUw/8DEi7d2GLDy0rgbDq
	cqFCtITOfnVa9403mWz2Lr5+x2yZuhGmCwDzN29Ks1+EcveaVvOMxG7apcRaHfF8PZe4piYwU5i
	2Ki1S7Op2dZpctLRQKB8a+wkS+d9kFya6WR37i9nAJv2RN5yRaVcHdTdR63j23Gb+MWRx/k6TmF
	xu7YeRROihEB01WEg91nqna+buHJfXsX7W4TkjDW33GemAxNPtPodOBBbAy0VJkYvSR0AsB/GUE
	kzJvR/jSNyX6ru3ujbe5YGgsSQhWJLQil+bFiporqH6AMbnKirixD9C1zaOv7rrJMenf53LP+Nh
	AAejB3MQifiJGOjAXNMvwzQ2bbzYeDF7/8Enia72I+hkogslXfa9USTnotSjeCM/msquy4rOId/
	eYVtULPILUO7tjvHfuqOxtsMC2AryCLeiC1tauyvGR4l9+17Cn9T1GNjQKOZduXViVq4OsKlMD7
	FwGatetePvbySe9jTMURDy/7VRvUGISA3DvwxC2l6koK5IqkmU49YwiBBulTI3B+Pk3GHo6fDqx
	yx4/3zLVnj2n5FFE4Sbt7wN0FAUUEVrFVS8XanlyYkJ6edEjMdhsY5WnhD1Puv+fBQ==
X-Received: by 2002:a05:6372:4592:b0:42e:e47:ee2f with SMTP id adf61e73a8af0-430dd323d34mr24150596637.33.1798655817694;
        Wed, 30 Dec 2026 10:36:57 -0800 (PST)
Received: from WIN-3OK2JT0I48R ([124.56.48.153])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce47a0ecf04sm7741001a12.28.2026.12.30.10.36.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 10:36:57 -0800 (PST)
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
Subject: [PATCH net v3] xsk: don't expose the TX metadata address as a hardware timestamp
Date: Thu, 31 Dec 2026 03:36:50 +0900
Message-ID: <20261230183650.896-1-sbfmt06@gmail.com>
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
but calculate it in the destructor. Packets with a requested timestamp get
their own destructor for that, so nothing else has to be stored. The
hwtstamps field then stays zero.

On 64-bit, destructor_arg holds the address itself, and its lowest bit is
a flag. An odd address loses that bit, and its timestamp would be written
one byte too low. So store such an address in struct xsk_addrs, like all
addresses on 32-bit. The completion ring then also returns it unchanged.

The bug was found, and this fix and changelog were written, with the help
of an AI assistant (Claude). It was tested in QEMU, on x86-64 over veth and
virtio-net with KASAN and with PREEMPT_RT, and on 32-bit x86 over
virtio-net and e1000, with single and multi-buffer packets, in aligned and
unaligned mode.

Fixes: 48eb03dd2630 ("xsk: Add TX timestamp and TX checksum offload support")
Cc: stable@vger.kernel.org
Signed-off-by: Minjun Choi <sbfmt06@gmail.com>
---
v3:
 - Use a separate destructor for packets with a timestamp, so no bit is
   needed (Stanislav Fomichev)
 - Keep only the check for odd addresses from v2
v2: https://lore.kernel.org/netdev/20261229140122.707-1-sbfmt06@gmail.com/
v1: https://lore.kernel.org/netdev/20261228121924.1200-1-sbfmt06@gmail.com/

6.18.y has the same bug, but the code around it differs, so this patch will
need a backport there.

 include/linux/skbuff.h |  5 +---
 net/xdp/xsk.c          | 57 +++++++++++++++++++++++++++++-------------
 2 files changed, 40 insertions(+), 22 deletions(-)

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
index 1e9f243de05..28584aa7a1c 100644
--- a/net/xdp/xsk.c
+++ b/net/xdp/xsk.c
@@ -836,7 +836,7 @@ static struct xsk_addrs *xsk_addrs_alloc(struct sk_buff *skb)
 
 static int xsk_skb_destructor_set_addr(struct sk_buff *skb, u64 addr)
 {
-	if (IS_ENABLED(CONFIG_64BIT)) {
+	if (IS_ENABLED(CONFIG_64BIT) && likely(!(addr & 0x1UL))) {
 		skb_shinfo(skb)->destructor_arg = (void *)((uintptr_t)addr | 0x1UL);
 		return 0;
 	}
@@ -918,22 +918,40 @@ static void xsk_cq_cancel_locked(struct xsk_buff_pool *pool, u32 n)
 	spin_unlock(&pool->cq->cq_cached_prod_lock);
 }
 
-INDIRECT_CALLABLE_SCOPE
-void xsk_destruct_skb(struct sk_buff *skb)
+static void xsk_skb_complete_tx_timestamp(struct sk_buff *skb)
 {
-	struct xsk_tx_metadata_compl *compl = &skb_shinfo(skb)->xsk_meta;
+	struct xsk_buff_pool *pool = xdp_sk(skb->sk)->pool;
+	struct xsk_tx_metadata *meta;
+	struct xsk_addrs *xsk_addr;
+	u64 addr;
 
-	if (compl->tx_timestamp) {
-		/* sw completion timestamp, not a real one */
-		*compl->tx_timestamp = ktime_get_tai_fast_ns();
+	if (likely(xsk_skb_destructor_is_addr(skb))) {
+		addr = xsk_skb_destructor_get_addr(skb);
+	} else {
+		xsk_addr = (struct xsk_addrs *)skb_shinfo(skb)->destructor_arg;
+		addr = xsk_addr->addrs[0];
 	}
 
+	meta = xsk_buff_raw_get_data(pool, addr) - pool->tx_metadata_len;
+	/* sw completion timestamp, not a real one */
+	meta->completion.tx_timestamp = ktime_get_tai_fast_ns();
+}
+
+INDIRECT_CALLABLE_SCOPE
+void xsk_destruct_skb(struct sk_buff *skb)
+{
 	xsk_cq_submit_addr_locked(xdp_sk(skb->sk)->pool, skb);
 	sock_wfree(skb);
 }
 
+static void xsk_destruct_skb_tx_stamp(struct sk_buff *skb)
+{
+	xsk_skb_complete_tx_timestamp(skb);
+	xsk_destruct_skb(skb);
+}
+
 static int xsk_skb_init_misc(struct sk_buff *skb, struct xdp_sock *xs,
-			     u64 addr)
+			     u64 addr, bool tx_timestamp)
 {
 	int err;
 
@@ -946,7 +964,8 @@ static int xsk_skb_init_misc(struct sk_buff *skb, struct xdp_sock *xs,
 	skb->dev = xs->dev;
 	skb->priority = READ_ONCE(xs->sk.sk_priority);
 	skb->mark = READ_ONCE(xs->sk.sk_mark);
-	skb->destructor = xsk_destruct_skb;
+	skb->destructor = tx_timestamp ? xsk_destruct_skb_tx_stamp :
+					 xsk_destruct_skb;
 	return 0;
 }
 
@@ -962,7 +981,7 @@ static void xsk_drop_skb(struct sk_buff *skb)
 
 static int xsk_skb_metadata(struct sk_buff *skb, void *buffer,
 			    struct xdp_desc *desc, struct xsk_buff_pool *pool,
-			    u32 hr)
+			    u32 hr, bool *tx_timestamp)
 {
 	struct xsk_tx_metadata *meta = NULL;
 	u16 csum_start, csum_offset;
@@ -991,9 +1010,7 @@ static int xsk_skb_metadata(struct sk_buff *skb, void *buffer,
 
 	if (flags & XDP_TXMD_FLAGS_LAUNCH_TIME)
 		skb->skb_mstamp_ns = READ_ONCE(meta->request.launch_time);
-	if (!(flags & XDP_TXMD_FLAGS_TIMESTAMP))
-		meta = NULL;
-	xsk_tx_metadata_to_compl(meta, &skb_shinfo(skb)->xsk_meta);
+	*tx_timestamp = flags & XDP_TXMD_FLAGS_TIMESTAMP;
 
 	return 0;
 }
@@ -1073,7 +1090,8 @@ static int xsk_skb_csum(struct sk_buff *skb, struct xsk_buff_pool *pool)
 }
 
 static struct sk_buff *xsk_build_skb_zerocopy(struct xdp_sock *xs,
-					      struct xdp_desc *desc)
+					      struct xdp_desc *desc,
+					      bool *tx_timestamp)
 {
 	struct xsk_buff_pool *pool = xs->pool;
 	u32 hr, len, ts, offset, copy, copied;
@@ -1095,7 +1113,8 @@ static struct sk_buff *xsk_build_skb_zerocopy(struct xdp_sock *xs,
 
 		skb_reserve(skb, hr);
 		if (desc->options & XDP_TX_METADATA) {
-			err = xsk_skb_metadata(skb, buffer, desc, pool, hr);
+			err = xsk_skb_metadata(skb, buffer, desc, pool, hr,
+					       tx_timestamp);
 			if (unlikely(err)) {
 				kfree_skb(skb);
 				return ERR_PTR(err);
@@ -1153,10 +1172,11 @@ static struct sk_buff *xsk_build_skb(struct xdp_sock *xs,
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
@@ -1185,7 +1205,8 @@ static struct sk_buff *xsk_build_skb(struct xdp_sock *xs,
 
 			if (desc->options & XDP_TX_METADATA) {
 				err = xsk_skb_metadata(skb, buffer, desc,
-						       xs->pool, hr);
+						       xs->pool, hr,
+						       &tx_timestamp);
 				if (unlikely(err))
 					goto free_err;
 			}
@@ -1224,7 +1245,7 @@ static struct sk_buff *xsk_build_skb(struct xdp_sock *xs,
 	}
 
 	if (!xs->skb) {
-		err = xsk_skb_init_misc(skb, xs, desc->addr);
+		err = xsk_skb_init_misc(skb, xs, desc->addr, tx_timestamp);
 		if (unlikely(err))
 			goto free_err;
 	}
-- 
2.43.0

