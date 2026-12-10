Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796946484;
	b=Pn+DFm/FNRWNytNx99bEgZ6xXSMaO2c2OfC2e9S6pZjwkG7wu/fcFylEvuOp/jmUeiKc
	 tYNnTje6ALnAFHifEmC1KAsHoYvYLRgr4X4sBOgi0j/xA2khKZi1YDbYV74xZGXH3rgax
	 gxgUyp2SKmDW+Wt+t1/T0NBxN3ooKnpN9rCqNTTPNfiDQ6TqKpOZWh/4ZXlCok3QB2OoF
	 AVmHAT7AyDk9WmNagFDra0sKswccOZJzmQCTTJ9lNk9X/KqmNaD/eWiE+TBKuiGq/JYNK
	 pzqE17TlmcKB830uAzAm32KSBVb5lVFgCdajYAyefLbMIch0x6w78zCHl+TyEno5yYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796946484;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=mUITz6MSS5mOS9X4V9uorwFatQf1Rgn5fBxNFBAPo7o=;
	b=i6y50mKm8tW/EylxJJiLOIOk847k2t/i3g5fkaPa5i5tRvlbehrfl+ry9YlPXZlccQ3E
	 ZKKtVfrLnx3Y181BqlbMOxRZixDRpwXrjG7pWOIggq29UOOwbRGYeuNkeSQiB/wpCc+lO
	 zvXvscmPQpPBm8q0JlL8SR9ho28BFvm/kAkRWGn8/6pfPvmELlF42pG1oMRD89OLmrtzW
	 p2bJi3Hq02S90HwK0dXSPXho2cFcUeGEP7b7Wjcv5LzRTGZKXp8vZJ1EXA9KrdGxQgoka
	 G9cohFQ3kqYxjVAfFiSAhH8LyA2KXyJF4R6ovbJDiwoo1Cvp72x6Vq11TVftszSFLZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mKtJ89jA;
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E39E606A327
	for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 23:48:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E39E606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mKtJ89jA
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f0426a65e0so374605ad.3
        for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 15:48:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796946483; x=1797551283; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mUITz6MSS5mOS9X4V9uorwFatQf1Rgn5fBxNFBAPo7o=;
        b=mKtJ89jAcQR9nfCN1t7ztHc4h/+rqBRjOCKxDSlO90QZ00qwD9GqE1P1JT5MxSWU3e
         Wz/Rkm7r6YYisUdhlKHQhOmSEhEvr8fbYmewWB+yG/0SavuEt6g+kgmqAygyicK45ozU
         4Mh/pbNc28FSFXBlPqv8gjwUf0VV9Aw9ZiMHunwS1CxTl9yEUiXZHBVZ8eSdsHmx4K6t
         Wf1FJhl1XVFbSIzsumC0pumrUlZlrIOHNtSEEWeRS9nQGP5xomDEl6NEPwaoDitO4KpH
         sGtJTrFFWcpSrF4XZH4kKz/5gezcpe/2dQRNmfO1JXqoRtuc2S/RKEI4+YIkBqmyMSVo
         4MLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796946483; x=1797551283;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mUITz6MSS5mOS9X4V9uorwFatQf1Rgn5fBxNFBAPo7o=;
        b=WgVKSISPlffW1EOtGQiML6F64fljss4FDcsRuIp1rrXKQg2+JvGMKDGs1jCwb+csoY
         /lY14m7L9NWSM5NX+moUraRp3IBSme6NFk7MxgtPclEKUaegPPG0tZco6aei8D8XC91D
         gflVizU1ssglXb6CMQZjrjYl19YV1PtrBqPKjOQYfnazfI8hRr8fyv+YpLq61l9QYIFj
         NBtfxpFqdOsaHHytq1+7C/spGPwblBHtQ/7RKF9IQxSrmi27pIEIrfdwNCkpIcUE/SCz
         lHQE1vSr5kcJhvnJgluNHJHBXeRhPLQ9ODZ1df5aFobpZcDFG/Aa+3FqncADDUVu9Cje
         AzPg==
X-Forwarded-Encrypted: i=1; AL+hErFMVkGbzdgIVg8wXH2viAAzcl5bURZ5wkY03ntwybUU3++jNDCWd0A4KDwL5qA1jCV0Jvk=@vger.kernel.org
X-Gm-Message-State: AB4q+uEJvabQhJd7gw92ucLuJq3qB0/lObrLAtQZf5fteEsl2AiNLw6N
	gv/Z7kMJVVQNVcBwiz0/FVVdWMBp3xyyuoLxVKXTqCLxjD0cEURnt3xb
X-Gm-Gg: AZFdTZe9XCVQ+gDRX5LKbAXdGYn7O3gW7MomFEgPNEUJ/n6+oPuxpfeEON9yzKUjI0b
	hk8C4rc2p67v8z9g1xLlzy/HqNxH079pIVr0AIY99hiwKCxL9HuaSlqa36nsv4Ms5VjA/znfGHW
	Uz6pHLiPxvZCN76PgL6uG/KC+zrKQzMLu3EeuaGMs7NbWABzNMVQpnRsu1XVIk0ePjnVQOVOwV/
	jmrF3nU50HkxJ3EL+r4dyOjv/LWx15sPLRHy1qyz4/frsaZno+WhycjKBw5Z1ARzoqCTAodN1s2
	NY4A/hIvu8kf8aoHGb9GbWHzX7pLXiYJg65/19q0xMJdGgFDkEXLM8MZzsOaeZuShKRpMRx27Iw
	au3ogLjbfuzL/vLnvMuvR5OaL+T+c18/GD1JDE84WIkEiQ9ibhfWG365nO4GanKJnIabin3Zpiv
	vDsVJo17G+PT+UZWZev5eKFKuXdjQyx6r05jMQBayZ/MKQUKsO/CfFr9tLVpCwUzduQrPNqNJO9
	OYiJ94c8xxhAXiE0wE1PuDUeWpw2SifXbxMRA+b/lbo8ssyLTUcqd4x7q6kreoAZwcALvcSLf+3
	M+Vv62i0FNW0pQRGp9NvDXUra4Jxka0Pe5T1Lgj2MgQTGgAalDVCs3XJuL5rplOM8EPL7GkC+3A
	G5V2Ajw+PDGIyfYcEPCS+gG/TlHrZ1rxDaQCY4M0=
X-Received: by 2002:a17:903:8c7:b0:2e9:7dda:bfc7 with SMTP id d9443c01a7336-2f47bb2abfbmr7447165ad.66.1796946482899;
        Thu, 10 Dec 2026 15:48:02 -0800 (PST)
Received: from bogon ([43.128.120.24])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9a44c6sm3031585ad.52.2026.12.10.15.47.57
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 10 Dec 2026 15:48:02 -0800 (PST)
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
Subject: [PATCH net-next v2 1/8] xsk: drop unused control buffer fill helpers
Date: Fri, 11 Dec 2026 07:47:36 +0800
Message-ID: <20261210234743.71506-2-kerneljasonxing@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261210234743.71506-1-kerneljasonxing@gmail.com>
References: <20261210234743.71506-1-kerneljasonxing@gmail.com>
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

