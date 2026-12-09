Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796807387;
	b=Z/qPVoRVecDxlot5t/px2AH9stSceuLjtvSZMFMDD563hp4R1ula5wsFQ+LJfY4CmpUu
	 8DxWSRIToaUTi6GP3GE3TqBRt1m8Sb+l2akYG5/sckPqbtENw1ZbxY6aWX+KfRZQb4sI4
	 4lnAsdT49K6TU9r3BfS9mYGcxVT1hVJoQf0OexSoLXo4shffhlOqldnfaKBY5P259RGD7
	 zupvnLzKXLwPNTCkKBzPNDKJtDzTKX5ZClwzPkIr8et1hm7Mrv9viiofcTbJuQpY4zarc
	 s2BRLIPpXGbrWLWD8gqfksdV8hnREhDgRXrO6W3mT8ffO5ijseFwDWW21rf9KNeg5Mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796807387;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rmv8nlg0LRM7jHCC9SHMyAfd178YxLAsEFUl5Nt3DvY=;
	b=dpogHEJQbG6Q//tRBNdCptiBiKR8Kl4heg/jMgNpVxO7cBI7J2xq5ZujM6JW+4mgsIbJ
	 TPKvBs5N9BTtDxdtMP07zBkwMezBcy4KjJ1WxQ588cpD0DRc2BRQ8IlDNppNAa/l5ifdV
	 0BrhRM7suNF2tJGnvfph6TBxAyu3Rl5r6eriIcUAlYS8hlkVlJ3wzyCrOG7hDaEf2PDOb
	 WZWbD+e+9lRQzvLExASRgY5eCnh8+iqF/bwKB6sGSDiG1ViDMQFUdGYXjfC5T0IhiWeys
	 0O8drmch7QS5kyIFl4ObOpXw8Qso7ZA6khZjmZIicgljso8pIa8tu2FjhKtvSlORAgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Dwubbx8j;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BEE1606A31D
	for <bpf@vger.kernel.org>; Wed,  9 Dec 2026 09:09:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BEE1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Dwubbx8j
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-386ab9ab619so1186897eec.1
        for <bpf@vger.kernel.org>; Wed, 09 Dec 2026 01:09:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796807386; x=1797412186; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rmv8nlg0LRM7jHCC9SHMyAfd178YxLAsEFUl5Nt3DvY=;
        b=Dwubbx8jC13cVy5CvSV8EMz+1tBnwZ1RGHP9p1F8Mj5uXTIl92O8MdChRtgHh7H4e8
         APVkKhdxdS7F4/qsyYhVh9YwGbewe24MDmQUvKOmFnZsfk+WQvYJPyuMvMO+jyAx/NDy
         tDFvnp+PNXZGVjiP9wNr8Ym5H9pYFeptZJqHwAPkL0qr0mA16Baaq6fwovpMibxy/8jd
         F6NNmBI4UKUVtouiMlY74foAsUxS4fkINQOVq4mg382WgX73x4hvaJ8lYD78wO9TszN0
         YjaNsUlIrSvcV762kTAIiXOyAwqw5elCZwxxWx9oO2IDGdueu7Lj7SuwCO3LGCCyXZRx
         hItA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796807386; x=1797412186;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rmv8nlg0LRM7jHCC9SHMyAfd178YxLAsEFUl5Nt3DvY=;
        b=dspB8/CQFo3HJT7nU6ubmj+D+2uW8sHIb8l2UGv/gf9dcAnuRh3Z9Q7LWXcI9TdkXe
         iy8/uYkZST5/8QOFF5sTIbv5ire7mDhsUFcyxVFSh/h8tawAmNX3Dj8W4JRfPUO6Tn5L
         vQ+m77px0GN98r/FMtHshf59U/xqzphVL6ruzUyeHx3OS54OyKliA9wXaFyQHhHtc3Fv
         zyKtaVN4loC2eKemV03ZMjzNw8lyqemb+CVjBnjuBXTfo81gqyXeVLFD3d52lOVCrBHU
         DfrCP8HInjM+WhBQ8A3GDsT+YSJekXaodFx+V3tGAOq2ylBL5PG/tycEE7n760JmAi87
         KLmQ==
X-Forwarded-Encrypted: i=1; AL+hErHlkkOVtI1GjyBfYeZPjAuFGqMddHGRtIzzb5y1Bb6OUGpSp8xbD9x9MVB2I8lU6tR7Rxs=@vger.kernel.org
X-Gm-Message-State: AB4q+uGeh6rc7ME1fknMzEEod6ewz+iZRJKqu50iJ9951bwYDxgCNWP0
	SOvZ9hCGV8NMxKC4OkoMPuR34Xxrzo4FN2f2pBxCUJcIh3ucuuQFNYeh
X-Gm-Gg: AZFdTZeCn73x1FxWLbXYTa95j2W/81Flij2CrW+d33aOt+OOTC23MjFC96rOg0stznO
	lwd3H/cAQmGIvkwqR79vCguJHj8PRSfq7VvBEh6nprnsxXpjzc3wfs8yqfjDy9KrLmC5oGicsYf
	5LoXCh+jm6o8r+E3uet+/ChnbmfXQJHuOuGtkUNyD+y0I3kmviNGwjM8gzGUI8iGo3V3LFCLvHG
	hMLQ6aQw2a9BuvmCiQP5b1F2Z+pEUjBjtEHZnWFzppTnOtGPZqtFBhsRLewaCyYAUC/eVANofp7
	4gag+Oyo8QyHbCh5A21zl0y/ZE5oZ9862GbHxIwKLcpnAjNi9zgCw4RU0Fk9UErsvV0f5NOgkG2
	Tt66/Dad8+eU/1/DAU/OMDrLE+UXbYVhLPFfHtRphFU4mNGSYXNJflT38Ut2zb1G6YRhzIR8b9x
	zTcoaw19Cc1i9fKWJFPbkU6RE8dGex/oNxRXZif9sUuLj6MrN/xEuzfLEbyBrM+EaDAOq6kUe95
	lKIpwNeg+B22Y9dDK5YN11NqVOm79iXG5/eKRDdveVhx0BOJ/pjAAbwH3Ln8JuMDai+V7SaywX/
	b0xHVkJ68metAP0ITem557/xiShpuaRArfxStkrLg2F3Q3XPdUJ7TYK++YV0kDnnHMGs0xc+H8+
	40ZLCD4vdVN046wL2deO49tc7I8OGWv+gFuP5NyZn5dvPe1E1gyfCoh25dOxoNWh0dhVv44nEQQ
	==
X-Received: by 2002:a05:7301:7d11:b0:37b:e01b:9f15 with SMTP id 5a478bee46e88-389bc376e1emr2042079eec.24.1796807386203;
        Wed, 09 Dec 2026 01:09:46 -0800 (PST)
Received: from localhost.localdomain ([38.114.108.154])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befe690csm5812060eec.28.2026.12.09.01.09.42
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 09 Dec 2026 01:09:45 -0800 (PST)
From: Jason Xing <kerneljasonxing@gmail.com>
To: willemb@google.com,
	magnus.karlsson@intel.com,
	maciej.fijalkowski@intel.com,
	sdf@fomichev.me,
	bjorn@kernel.org,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org
Cc: netdev@vger.kernel.org,
	bpf@vger.kernel.org,
	Jason Xing <kerneljasonxing@gmail.com>
Subject: [PATCH net-next 1/8] xsk: drop unused control buffer fill helpers
Date: Wed,  9 Dec 2026 17:09:26 +0800
Message-ID: <20261209090933.58563-2-kerneljasonxing@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261209090933.58563-1-kerneljasonxing@gmail.com>
References: <20261209090933.58563-1-kerneljasonxing@gmail.com>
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

When checking the users of pool->heads_cnt and pool->heads[], I noticed
xp_fill_cb() can be removed.

xp_fill_cb() and its xsk_pool_fill_cb() wrapper were added by commit
b4e352ff1169 ("xsk: add functions to fill control buffer") for the ice
XDP hints support in AF_XDP ZC mode.

The only in-tree user disappeared with commit 93f53db9f9dc ("ice: switch
to Page Pool"), which moved ice over to the libeth_xdp helpers.  Nothing
calls the helper anymore, so drop it together with struct xsk_cb_desc.

Signed-off-by: Jason Xing <kerneljasonxing@gmail.com>
---
 include/net/xdp_sock_drv.h  | 17 -----------------
 include/net/xsk_buff_pool.h |  2 --
 net/xdp/xsk_buff_pool.c     | 12 ------------
 3 files changed, 31 deletions(-)

diff --git a/include/net/xdp_sock_drv.h b/include/net/xdp_sock_drv.h
index a40ad3f90f13..cb81f5fdc95b 100644
--- a/include/net/xdp_sock_drv.h
+++ b/include/net/xdp_sock_drv.h
@@ -16,12 +16,6 @@
 				 NETDEV_XDP_ACT_REDIRECT |	\
 				 NETDEV_XDP_ACT_XSK_ZEROCOPY)
 
-struct xsk_cb_desc {
-	void *src;
-	u8 off;
-	u8 bytes;
-};
-
 #ifdef CONFIG_XDP_SOCKETS
 
 void xsk_tx_completed(struct xsk_buff_pool *pool, u32 nb_entries);
@@ -83,12 +77,6 @@ static inline void xsk_pool_set_rxq_info(struct xsk_buff_pool *pool,
 	xp_set_rxq_info(pool, rxq);
 }
 
-static inline void xsk_pool_fill_cb(struct xsk_buff_pool *pool,
-				    struct xsk_cb_desc *desc)
-{
-	xp_fill_cb(pool, desc);
-}
-
 static inline void xsk_pool_dma_unmap(struct xsk_buff_pool *pool,
 				      unsigned long attrs)
 {
@@ -427,11 +415,6 @@ static inline void xsk_pool_set_rxq_info(struct xsk_buff_pool *pool,
 {
 }
 
-static inline void xsk_pool_fill_cb(struct xsk_buff_pool *pool,
-				    struct xsk_cb_desc *desc)
-{
-}
-
 static inline void xsk_pool_dma_unmap(struct xsk_buff_pool *pool,
 				      unsigned long attrs)
 {
diff --git a/include/net/xsk_buff_pool.h b/include/net/xsk_buff_pool.h
index 02e89350faf9..9fe60f94c9f7 100644
--- a/include/net/xsk_buff_pool.h
+++ b/include/net/xsk_buff_pool.h
@@ -12,7 +12,6 @@
 
 struct xsk_buff_pool;
 struct xdp_rxq_info;
-struct xsk_cb_desc;
 struct xsk_queue;
 struct xdp_desc;
 struct xdp_umem;
@@ -142,7 +141,6 @@ static inline void xp_init_xskb_dma(struct xdp_buff_xsk *xskb, struct xsk_buff_p
 
 /* AF_XDP ZC drivers, via xdp_sock_buff.h */
 void xp_set_rxq_info(struct xsk_buff_pool *pool, struct xdp_rxq_info *rxq);
-void xp_fill_cb(struct xsk_buff_pool *pool, struct xsk_cb_desc *desc);
 int xp_dma_map(struct xsk_buff_pool *pool, struct device *dev,
 	       unsigned long attrs, struct page **pages, u32 nr_pages);
 void xp_dma_unmap(struct xsk_buff_pool *pool, unsigned long attrs);
diff --git a/net/xdp/xsk_buff_pool.c b/net/xdp/xsk_buff_pool.c
index 5ec092f7cb6f..971aa5bbc983 100644
--- a/net/xdp/xsk_buff_pool.c
+++ b/net/xdp/xsk_buff_pool.c
@@ -130,18 +130,6 @@ void xp_set_rxq_info(struct xsk_buff_pool *pool, struct xdp_rxq_info *rxq)
 }
 EXPORT_SYMBOL(xp_set_rxq_info);
 
-void xp_fill_cb(struct xsk_buff_pool *pool, struct xsk_cb_desc *desc)
-{
-	u32 i;
-
-	for (i = 0; i < pool->heads_cnt; i++) {
-		struct xdp_buff_xsk *xskb = &pool->heads[i];
-
-		memcpy(xskb->cb + desc->off, desc->src, desc->bytes);
-	}
-}
-EXPORT_SYMBOL(xp_fill_cb);
-
 static void xp_disable_drv_zc(struct xsk_buff_pool *pool)
 {
 	struct netdev_bpf bpf;
-- 
2.43.7

