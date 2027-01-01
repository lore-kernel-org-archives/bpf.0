Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798766563;
	b=yFcRMt56x9HgkwLUORstn3jaoYSCpRqnM77DxHW2KPsK91SRcz+W0OPxGikBE1qHOzJ3
	 FTY8fI3HIGZ4xMZi3ZVXAm6NjOm0JkBM0d8P2nLhPsdchYjAGuykd7bou43P0rq/lLWkL
	 NJplkTVq28rC3bbOFmNyho7nX+5DT2UjoiTj6Q17h2E8yQBgeQ3NZefB4olDk588u8dOa
	 1WPLiHadbp/sxsFNJZCfeI1SQdZSspRfpxyKfB7vycE0ERikZ9U7xM2HMc47A+/BkidCS
	 Rk0MkMmlPD3Qu0tS1fnK52IAmTCofUG+PEOV6DqGsx8jE0C3dPwR3MxZwd4xRG5MI+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798766563;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=FgRo2Tr8j5UQm59cvDzrEj8solY3Nqy85TLd0ksb4Wc=;
	b=pO3xe2Hj/gFlYuzTMDzBqX1LfSCBKzEg9Kle+CkfrU3Zus31leoJtBHLE5YWEKmcNIup
	 nmnPqNrocA422lIg/XDteHgl8dreWXvzF2syV8ye0hI1alzYQ7s7fhTkDRWsTmpwShbZF
	 LuqvH3yxsw+Fi+zIDSgnVdcxJ0VNYOC+wnlbDom1cA0JOYwWYo8P+kDr+IBL8EzZThHl2
	 hYu2dRg3BRqUMUYrG++2vo8r9fwomJd0KKi58zA7LEMXr5Nz3IEknCC9bJTq78n644WLm
	 Rui7yYql4qqPJvqmrn8LWmimbRmXmc1f40bRWProdyDtwfwFkQTsaaMSk82V+dr290Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g5GKfUFB;
	arc=none smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79138606A31F
	for <bpf@vger.kernel.org>; Fri,  1 Jan 2027 01:22:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79138606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g5GKfUFB
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8f2384e6587so3362132b3a.1
        for <bpf@vger.kernel.org>; Thu, 31 Dec 2026 17:22:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798766562; x=1799371362; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=FgRo2Tr8j5UQm59cvDzrEj8solY3Nqy85TLd0ksb4Wc=;
        b=g5GKfUFBM3YONKmFO2wrwBsrRY8ypeGPWay+LBFdvH6DX23pEJP+W4yaSWQhF+3MNY
         AgxfoIciQVcXjHJ+K7rq1mxqtyjlOxoaac9peVmB/53lMyZeOMVeliERziO4P33swPHp
         HCA+azNh5PbWKGIAOXl3vSQw7FLdeyRkyNw41k8csQ+Uz6Hf08NT9jxk1GJNGq14pvyI
         11pyksmbbdIcV9tG1BImNWs4C7m1lr4zO/O3QmRcP8x2NURm1qiowzXnU2rsORjmL1p2
         dxFIl+tBz2KaGQTobILUYPIjeMN8j5vgZu8R9D0qjSHLFhAWA42H7ofYWqZ2IkKU0kSA
         lS1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798766562; x=1799371362;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FgRo2Tr8j5UQm59cvDzrEj8solY3Nqy85TLd0ksb4Wc=;
        b=khuw+zIkM8NwSqyLuXuy4px1bfJisCt6++QIUcKe42mhE2Ol/r1d3pIpN/TpkITCSk
         GoYUTZvlNaAmRGQwJ5m3UOvO4c2xCgnQmOmB5HGZccyI/JIPhMfpGzhCefVoy8kfgufZ
         TtObrSztXqNZzdYk7/fp0goESgrImTm6ubmAuD2U4xAPGby+UJ/aY37Wrz2K46mtkKhv
         8fRioPXtbR28TsE/r7VHbxiG3Y61dNTWqNcViNLcnEQ0cXdETn6dniXcKNNHskvl/uYn
         EDJhI3S6UMrCF5ZZ0ba75U88paQ6e9F/djCq+Gf/Cy7rELKpX6QIi92wO8MErliq4D2O
         M5Hg==
X-Forwarded-Encrypted: i=1; AL+hErGYGuiP4b6W12TDvz1UbdO1PXgWTd2068bOhlLMnC0PWQ3tr90wGSOHpED714ed/cg/uK0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGiyCkoWH4oXrIKxfcrbL5XbrGiwvolHWi16e0xYgshxMfyoMb1
	R0rGFkwVUJE1qPY99JkGM3beOTmS9ETBte2ELnS68abmTYHklgP0U52PY3WWpgMt
X-Gm-Gg: AZFdTZdcCZewqgPa8zvKGKLv/alWY7QDwBdfirxakkKmiUH8eK28lC1/OwwSh1Vf7zU
	l8wKIPbCVmNJuoopUa3f9HP3T3Vzd6f7iAIEeM5Cb3OvhB1ApEUee88WHdOdkNP6kYJvp31ubo+
	WAoP2z3uSZWOYkKJo8bpq4KR1nlgcu0zYrCPRy5k/kBNxL80GaAqHGocNB+exuCaBwBn8KRXHWy
	FE2RUVwqwhfdzpArXlW8Lh5ps+pxwXJv/AwtL0JvksfcMveQq1SoKJEk6gcNycOFb9T2VOcDItF
	4IxYmArINC4oHagsWFQBw6Mqux/k3CsgBgB18eTaTZcudKj8xryF1hXewX0p9gb6ydfFlbt2jaK
	dQiefhfQsLpQ4QXN9iLls6xrge59JVAJ3EFXXiuQz1tGI3EDqlaA/qn5lOtChb6HHiOy7TeQJSG
	w1ckvEKI4Q3Yt9XxD5xRWVu4FR1/4imL1adBZ/OuAnjzL2SCz9mTAdXxsDQvf5shq7jFxkleV/G
	sXEYxNJGCsKDucrJQyowsSjqUIvJMoEcYf70DKaG0foBl/+1k3HRapFxL5p74bTurEDlUYUZHhJ
	NORZoFh142yanucMi2NYw9GzrAR+1jj6CHeNF4Jow2h3rh+0GeyYIE79sADa83NP6g==
X-Received: by 2002:a05:6a00:98f:b0:8ef:f4b:c49b with SMTP id d2e1a72fcca58-8f274e27fa0mr23319286b3a.45.1798766561790;
        Thu, 31 Dec 2026 17:22:41 -0800 (PST)
Received: from WIN-3OK2JT0I48R ([124.56.48.153])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24628e3edsm28258512b3a.45.2026.12.31.17.22.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 17:22:41 -0800 (PST)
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
Subject: [PATCH net v4] xsk: don't expose the TX metadata address as a hardware timestamp
Date: Fri,  1 Jan 2027 10:22:34 +0900
Message-ID: <20270101012234.713-1-sbfmt06@gmail.com>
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

Fixes: 48eb03dd2630 ("xsk: Add TX timestamp and TX checksum offload support")
Cc: stable@vger.kernel.org
Acked-by: Stanislav Fomichev <sdf@fomichev.me>
Signed-off-by: Minjun Choi <sbfmt06@gmail.com>
---
v4:
 - Add a comment about odd addresses, and the Acked-by (Stanislav Fomichev)
 - Move the note about the AI assistant below the ---. The code is the same
v3: https://lore.kernel.org/netdev/20261230183650.896-1-sbfmt06@gmail.com/
 - Use a separate destructor for packets with a timestamp, so no bit is
   needed (Stanislav Fomichev)
 - Keep only the check for odd addresses from v2
v2: https://lore.kernel.org/netdev/20261229140122.707-1-sbfmt06@gmail.com/
v1: https://lore.kernel.org/netdev/20261228121924.1200-1-sbfmt06@gmail.com/

6.18.y has the same bug, but the code around it differs, so this patch will
need a backport there.

The bug was found, and this fix and changelog were written, with the help of an
AI assistant (Claude). It was tested in QEMU, on x86-64 over veth and virtio-net
with KASAN and with PREEMPT_RT, and on 32-bit x86 over virtio-net and e1000,
with single and multi-buffer packets, in aligned and unaligned mode.

 include/linux/skbuff.h |  5 +---
 net/xdp/xsk.c          | 61 +++++++++++++++++++++++++++++-------------
 2 files changed, 44 insertions(+), 22 deletions(-)

diff --git a/include/linux/skbuff.h b/include/linux/skbuff.h
index 4ad79de78f0..c4199d4e3c0 100644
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
index 1e9f243de05..801f792a650 100644
--- a/net/xdp/xsk.c
+++ b/net/xdp/xsk.c
@@ -836,7 +836,11 @@ static struct xsk_addrs *xsk_addrs_alloc(struct sk_buff *skb)
 
 static int xsk_skb_destructor_set_addr(struct sk_buff *skb, u64 addr)
 {
-	if (IS_ENABLED(CONFIG_64BIT)) {
+	/* The lowest bit marks an address that is stored directly. So store an
+	 * odd address in struct xsk_addrs, because
+	 * xsk_skb_complete_tx_timestamp() needs the exact address.
+	 */
+	if (IS_ENABLED(CONFIG_64BIT) && likely(!(addr & 0x1UL))) {
 		skb_shinfo(skb)->destructor_arg = (void *)((uintptr_t)addr | 0x1UL);
 		return 0;
 	}
@@ -918,22 +922,40 @@ static void xsk_cq_cancel_locked(struct xsk_buff_pool *pool, u32 n)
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
 
@@ -946,7 +968,8 @@ static int xsk_skb_init_misc(struct sk_buff *skb, struct xdp_sock *xs,
 	skb->dev = xs->dev;
 	skb->priority = READ_ONCE(xs->sk.sk_priority);
 	skb->mark = READ_ONCE(xs->sk.sk_mark);
-	skb->destructor = xsk_destruct_skb;
+	skb->destructor = tx_timestamp ? xsk_destruct_skb_tx_stamp :
+					 xsk_destruct_skb;
 	return 0;
 }
 
@@ -962,7 +985,7 @@ static void xsk_drop_skb(struct sk_buff *skb)
 
 static int xsk_skb_metadata(struct sk_buff *skb, void *buffer,
 			    struct xdp_desc *desc, struct xsk_buff_pool *pool,
-			    u32 hr)
+			    u32 hr, bool *tx_timestamp)
 {
 	struct xsk_tx_metadata *meta = NULL;
 	u16 csum_start, csum_offset;
@@ -991,9 +1014,7 @@ static int xsk_skb_metadata(struct sk_buff *skb, void *buffer,
 
 	if (flags & XDP_TXMD_FLAGS_LAUNCH_TIME)
 		skb->skb_mstamp_ns = READ_ONCE(meta->request.launch_time);
-	if (!(flags & XDP_TXMD_FLAGS_TIMESTAMP))
-		meta = NULL;
-	xsk_tx_metadata_to_compl(meta, &skb_shinfo(skb)->xsk_meta);
+	*tx_timestamp = flags & XDP_TXMD_FLAGS_TIMESTAMP;
 
 	return 0;
 }
@@ -1073,7 +1094,8 @@ static int xsk_skb_csum(struct sk_buff *skb, struct xsk_buff_pool *pool)
 }
 
 static struct sk_buff *xsk_build_skb_zerocopy(struct xdp_sock *xs,
-					      struct xdp_desc *desc)
+					      struct xdp_desc *desc,
+					      bool *tx_timestamp)
 {
 	struct xsk_buff_pool *pool = xs->pool;
 	u32 hr, len, ts, offset, copy, copied;
@@ -1095,7 +1117,8 @@ static struct sk_buff *xsk_build_skb_zerocopy(struct xdp_sock *xs,
 
 		skb_reserve(skb, hr);
 		if (desc->options & XDP_TX_METADATA) {
-			err = xsk_skb_metadata(skb, buffer, desc, pool, hr);
+			err = xsk_skb_metadata(skb, buffer, desc, pool, hr,
+					       tx_timestamp);
 			if (unlikely(err)) {
 				kfree_skb(skb);
 				return ERR_PTR(err);
@@ -1153,10 +1176,11 @@ static struct sk_buff *xsk_build_skb(struct xdp_sock *xs,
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
@@ -1185,7 +1209,8 @@ static struct sk_buff *xsk_build_skb(struct xdp_sock *xs,
 
 			if (desc->options & XDP_TX_METADATA) {
 				err = xsk_skb_metadata(skb, buffer, desc,
-						       xs->pool, hr);
+						       xs->pool, hr,
+						       &tx_timestamp);
 				if (unlikely(err))
 					goto free_err;
 			}
@@ -1224,7 +1249,7 @@ static struct sk_buff *xsk_build_skb(struct xdp_sock *xs,
 	}
 
 	if (!xs->skb) {
-		err = xsk_skb_init_misc(skb, xs, desc->addr);
+		err = xsk_skb_init_misc(skb, xs, desc->addr, tx_timestamp);
 		if (unlikely(err))
 			goto free_err;
 	}
-- 
2.43.0

