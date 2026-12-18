Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797560219;
	b=Na7jpSB5P2ZZxNoJbb5ENMnLDDfrkssgwS0g2PAA25xErqM/SSc+QBUkJ2chTrRTcuqn
	 AlzRwwK+0ZXWaFCKfzDIP0sgwwltFQFmOBU8Rdf5clhMJ6k1fbVvs+5zSkeH88caVjEbH
	 6X1SD8kHV6DB7YdQoQf4z5zDTCa5icysao3OhIup/dLNMBplXrMDCas87rDPo9wInQvmp
	 Dwfr9LRQCW2XPkCBW2JrkRPM1mLYN2z6jt7cAffKa9foCdQkstlMTJe40N84MDpK43uB8
	 HPYCC09T0e8MHdSuPyJiVeKEsXbd/8EhOf+oWpsR0Mi0ymwJ7dFifAxtp5mysTp6BXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797560219;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=i7hVXFztvy+3pDDofG+SYy02mRs1noNGwCCYpTycmHc=;
	b=AglCS3cuITmTnh5p4/xthjZV2QG9bxwMFi3kNIaM8Qu1h55eA3JlCANxJz8OIcXi9eM8
	 1tXwFS6PMc+k/YD4E6ZDgZngCCz0wsIDKWtxWXyhAghSQ9fiz/3VG2x6K41mQOvJCkxMR
	 PIO6U1daq+nkOMt5weEeU35n2yPPfM1Qi9IEdYBgbFru4lkOC1Xrq0qYVmUX7bEVLEcsH
	 4NxEqJyA4Sr6a3ALc6VBc4mu3o3whUYQagR0WYAOaj6RtfJCiYkCmd0wUuSOftOJ07tq6
	 mxVv6wjcHsRIPrqHrAn1EnTwbPVFPqtGwdldvVqDM9nCltkuNqX2PhdfgF+jwKZSisA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LqkEoJt0;
	arc=none smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0460606A32C
	for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 02:16:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0460606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LqkEoJt0
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1b5ffcf160dso1270998c88.1
        for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 18:16:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797560218; x=1798165018; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=i7hVXFztvy+3pDDofG+SYy02mRs1noNGwCCYpTycmHc=;
        b=LqkEoJt0WWBo23GFy3fFV/aUjT1iVVC2NdmBsE8G0vKNLtDMjdaYOSMOZN6b1qIuTH
         umR7RcfpFXXz5+6tkT2rksCCTU8czJ/4ow2WadeYKG3a6cm3WP3DRMXb8T7HGDtZvfPh
         BTS2ezk8iv6dsExIwSgsu4Tge/xZrFovBPD/jqF3kafeC/vXV14CxyYIE4o++fzRTZMs
         pv4Zl6nkgJ2jQaeEHGydspDdZj5uUDAKHWo6UyB+l3VdiUJsP2RemLiPBAIbVgFs3Yfg
         iV9Irr4JAvKRGJqUGHYNgi/yijzz65E/4HWe+qnTcVfJAGW8rmZsLE4/mpttIneHrPYy
         6vLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797560218; x=1798165018;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=i7hVXFztvy+3pDDofG+SYy02mRs1noNGwCCYpTycmHc=;
        b=zjZblFshC2t6iWiY4Ay7w6zbW5fE1jk9ZEI8KaHv0UuZ46P27EWbpBMA7ITWGWvz2N
         oIz4No8FQQfy5WOQo7Rcj/aJrIIKTLvHSXYoVAYrKVofLK1hihKGadBsmDfL0WY1OPKz
         FNW/juGlV2aG4/rt9b5fOg6qOXnO/SzIF5WQleL2yL6kWVzEoObFCzAI+fcfWbOOFaE6
         pWL/6rR5A8HJIPygt0gWOm+C+jt8lOaJ4Um0EPG+XNYJ0aDZtI5OWpr+AmbpVP5LcdOW
         /k/X0CSbg9chR/9B6bTpu0gOlDKIUk0FEo923BH3rDEwTZLRvS27YUkfTF9tywmDQzDj
         MhLg==
X-Forwarded-Encrypted: i=1; AL+hErEOWxfA8yVO93wHB5MdU/f6+fGRZRc3zrh5uV7QyU+m8YClFzqJH4OtVuY/Zsb2trBWwtg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFzNx61eEAprxjnacONM1DFickhPwTWBPWOOVdEwEf/1bXTdLbM
	ScjGd6thtV8Ad5rCTqFTB4ctQhymCArNMnb8StlmsOqDGLOMW1Z/iNlg
X-Gm-Gg: AZFdTZdAvulKfuNbc8rYjND7irFw677P20A4gLvFvgdOUoFs/OedeaOjUitsPv6VrzM
	KsAS60wYhyfZ+SqPo8HB60tP7W7ydtMwkgmaHGDWzdsw/O05Ebw6XIYNnq3UZaICkkf/D5ypEhO
	i/iQA2zaQpDYiQs69dQSNOIKV+CV0hVAcqigj1W+Ks7rTt9iWcIA27y9RcPVtZKq+yCs62gADBG
	SNyIFSYJ2ZZTbhWc0og8AVH/kXaDuVfhQ/UTV7Cd0Ct/Xa/jMawHOs6i51USX1uSQuav6p/dFHW
	yAdS+H0zpURoz9C6gJM5DuqUDqdaDs46KYa7h0jQzM5Wbz66epsjPZXFPpz/4zo5ppkkXEZERpw
	i2VmZdjO6DICRrkMV2NMJD719idiPzD9T1cBdSt1JIBcX6GFafFNyZ0vw/F1HUb+xEaf7QnS030
	FS+OEAZ7ZHYv27pWWKnpid9/eFoun0FcSJJKTXqz6y9KIqOXZT/kT+q7F8REh15bmAE43r6vxGC
	GNuTh/SNdWa4SqF4GOekVSqOdEqJEbA9vbsAnxnHY2HPN7X/zY35kNhfXqZBeJMaP7+6SYt94Oe
	uiAMGwBRIKK2NoCHuqxJ42I7rYygLu0y9gX3wItws4owdmOzzQMGgw3sg8MumAnZ9Trl08YOe2j
	2mD5nLeuZBIYVgjp94woL8sb7J9otJYiGqnxzzcKdLPzeLEY+B1c9UhfoGpUY5GCse1GCkr2FhL
	HWNjsNipimFadZI13M6rmt/4l/UxhRkLCCF5iIdVg=
X-Received: by 2002:a05:701b:4660:10b0:1b7:7fa4:6976 with SMTP id a92af1059eb24-1bbffe31bbdmr3601336c88.0.1797560217881;
        Thu, 17 Dec 2026 18:16:57 -0800 (PST)
Received: from localhost.localdomain ([38.114.108.154])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b784187b86sm21298690c88.3.2026.12.17.18.16.54
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 17 Dec 2026 18:16:57 -0800 (PST)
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
Subject: [PATCH net-next v3 1/8] xsk: drop unused control buffer fill helpers
Date: Fri, 18 Dec 2026 10:16:38 +0800
Message-ID: <20261218021645.7963-2-kerneljasonxing@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261218021645.7963-1-kerneljasonxing@gmail.com>
References: <20261218021645.7963-1-kerneljasonxing@gmail.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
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
Acked-by: Magnus Karlsson <magnus.karlsson@intel.com>
Reviewed-by: Björn Töpel <bjorn@kernel.org>
---
 include/net/xdp_sock_drv.h  | 17 -----------------
 include/net/xsk_buff_pool.h |  2 --
 net/xdp/xsk_buff_pool.c     | 12 ------------
 3 files changed, 31 deletions(-)

diff --git a/include/net/xdp_sock_drv.h b/include/net/xdp_sock_drv.h
index 4026d6eaa72f..fcccbf5c55ee 100644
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
@@ -429,11 +417,6 @@ static inline void xsk_pool_set_rxq_info(struct xsk_buff_pool *pool,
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
index 266ec0f6162e..c27fb62f8687 100644
--- a/include/net/xsk_buff_pool.h
+++ b/include/net/xsk_buff_pool.h
@@ -12,7 +12,6 @@
 
 struct xsk_buff_pool;
 struct xdp_rxq_info;
-struct xsk_cb_desc;
 struct xsk_queue;
 struct xdp_desc;
 struct xdp_umem;
@@ -145,7 +144,6 @@ static inline void xp_init_xskb_dma(struct xdp_buff_xsk *xskb, struct xsk_buff_p
 
 /* AF_XDP ZC drivers, via xdp_sock_buff.h */
 void xp_set_rxq_info(struct xsk_buff_pool *pool, struct xdp_rxq_info *rxq);
-void xp_fill_cb(struct xsk_buff_pool *pool, struct xsk_cb_desc *desc);
 int xp_dma_map(struct xsk_buff_pool *pool, struct device *dev,
 	       unsigned long attrs, struct page **pages, u32 nr_pages);
 void xp_dma_unmap(struct xsk_buff_pool *pool, unsigned long attrs);
diff --git a/net/xdp/xsk_buff_pool.c b/net/xdp/xsk_buff_pool.c
index a1951582e5f7..67275d194840 100644
--- a/net/xdp/xsk_buff_pool.c
+++ b/net/xdp/xsk_buff_pool.c
@@ -138,18 +138,6 @@ void xp_set_rxq_info(struct xsk_buff_pool *pool, struct xdp_rxq_info *rxq)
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
 	struct netdev_bpf bpf = {};
-- 
2.43.7

