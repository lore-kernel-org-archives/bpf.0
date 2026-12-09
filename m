Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796807391;
	b=XZ17+LeLG3uEaKiSEnPnicXK8kG2XE6fEbop3xM2Er2doI5qK4Syq6rRKv/xVh0Jp3bb
	 nkSQ1OSNix+UVONOq5wo0XwblqKmP4Wbz2fvDY0Ivm2ZhaVd6okXflSy+2F7sKBDiLjKv
	 vx85DulY+86ilKK0xakzctjDA60vbmldcLDiKirhGRBS7OtF8R+FvhrbX+4Cf1Dq65txw
	 3O7qWRJGlplPy/+rgspYJDD19/J6JIkX2XoxgCN6tdwGARSjlG7nzsnVOtrq0UM3HeUTv
	 oxQxoEUaIGnXmxNOpomhnrw8ihu+VWR186bcz4kuFuKXgg2K2vwLWq7ps6ow3vva5Ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796807391;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=oUAz6DIWbabRdoRaZ6q68HSQB37CBrDWVM6f9v9zm+w=;
	b=IgrF4yEa/1YYQjnpYi7VIv2ynifSJu7JUTQQwpm8wOavfDr0Hf3+1vhfV4P96O8z/JxP
	 TEEP3XBMWHbzFbanyYibeOLEXB+vnWAiNvnojHo+2Vxf4zQZ2U3YLRZeq4QBb7NqVmEzD
	 5GU8e9Px7wUum7LlHajS3Pg5oHYwEB+urzA2BWpIEdMp81AswBpQksa/SsfNjmfKPnHyN
	 xY9KLAIAJmd9yFEGPFo/dfGQkDbRTxgMfxG83Z9Pz30MgfJ6LHUPrNRvYNYDVuOQIzgCs
	 dB+IrACRWcYDB3DwtToPH9uVhimEzd+gpxS+yUnA5STBBRuH7jSCIlfDIjnAkqFr9Ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="t5/KT38N";
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F013606A330
	for <bpf@vger.kernel.org>; Wed,  9 Dec 2026 09:09:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F013606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t5/KT38N
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-3869f03af6aso967644eec.1
        for <bpf@vger.kernel.org>; Wed, 09 Dec 2026 01:09:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796807390; x=1797412190; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oUAz6DIWbabRdoRaZ6q68HSQB37CBrDWVM6f9v9zm+w=;
        b=t5/KT38NqDoPEd7TPOSEUHhoQyxd/Vzd5ntpxl3/H1KyGf/phIwNKtcpI1J1vxwAtr
         k6qsDE6KITqILoJA7ywGeEcskQ4TexzWwG3gkMI3CYszsXS9B0BEOYmww8/Gt3GQibLS
         jodd0L7EwI450J6kimxTnFGm7zXkGklrAHE/5nWACSj/Nx7pp3bMqKrcn8doJ5aq7jt0
         1wAzhfcuMLWE5e91NVOwLSFFYqiRSA3AQDEhzfP/qQ1r/9HxIFqSRBHve2tOsgixHnxP
         7O9SPeOQVSv93Ow3Eskp1MA15CDPqTmMjOHBVgH2MxvBN2lOH3fIBB6pxIellciqPyMW
         VQpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796807390; x=1797412190;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oUAz6DIWbabRdoRaZ6q68HSQB37CBrDWVM6f9v9zm+w=;
        b=sL7hK4AoUXE3+zhE4QSK8EGJIDydYEoVmhr4RYmzho6Yb4jhLyho46NHwCdobkZ1ZU
         1zvnn6aAfR/P/SV1U3F3+VRV6tvy2/LxVKtWVvdTpd3LQXQhgzAkyXMBQkGouzIH+Tit
         JuQTKaIGlo7/mMZt6Tzsjf9W1xKJe/eaOKUWcGzCA0+qFknsCIFJhru8xhACH51GoWq+
         II113iKdexXexwADVSflTa7dREd+Xr1e3z2gED3YaMmvmNsf42w4uegWKxAfNx79HsUm
         iugoW2YaMjk8JWHSGfa5JteD7ilIzAul8ocsWGdqYBO9Gb3c4K53rSyZBDEYWGdZGB8w
         jm9w==
X-Forwarded-Encrypted: i=1; AL+hErFYa29dM4fKWO4v9v4GdMx9ZhAbJ3f/9RFBz6nEd+N0v3ZI0ZteiTKQW8TBSznZDNM4fyc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFv5zbx3h8EJFJiXlHvE74lsu57MCvshkNZncSIWiql6vb6yfAF
	Ue9wQP8K1CYW7YdtTv4EBONbIy5IvS7zB94Y3Ve2g0nlMd/lO+3XMgPx
X-Gm-Gg: AZFdTZfpv1Fo8nPdroK9EBXsjGlrQfrdVfG6nhpZIDmfOFpGm+ZeCFrl2xhL1uRWjV4
	z2jbqCCZjZRZlB6pr/SPOweKPHOIsZ7P2y2wfrUP+y0iZhv8fRNvioMF85Ofk0Duklc8LuL6XQ1
	pKseHt+CBsO4w16Q7na+EVRb7AkUJQ3Jdtp826YdMHrEOP9wxK89sPDHg650eYEo86JRk2p0TaA
	5nLw/sPxO6vvA8U/g/tYyx1GYMeIm+ijSQfFbfXt2N/W1BwPo/T/pCwd7jjKsdRapeWFL1A01Va
	6FWdK1OqGTFkxEwYbv/KgasjAbCe7VYQPmcBCQinyMh4wUIMbBpLOAvQXm3B6G7l/5r73prc0aJ
	k/emh42AHGxc39PCJmeMzjwOlPYhl+rUt2G5gaE0Jz4Uwr8wk6VdGYe5lHIQcIrAgSJJ5y/NNoG
	xNoFVYRmrMDEgSXtmastKyOUPzal/lC/jyeZWd+p9pS1QXKDsuHgZJXW0YEaWMX3VAj3bUtMKGX
	2iGrawBzP9mR9dWwpOKowUt/TuBDZWPlKFH4TZ5NQc6AE3BH3TpOmEDTdk8MtClGgr1PGJ3IxDK
	hPPJklZLXvRUUhXhAO0V7fP9TkXvi2j9Jjh5BmS/QwdkDwhwvlch9Ub1WZeUdQvKldcEeu/St5o
	UAOj6JstAiVYuuSz4IAaFOT/BwNsuvPJxC655hyMHDC20q6johiQgqpIzqffMV7ETHPc07vuE6A
	==
X-Received: by 2002:a05:7301:dd8e:b0:386:6685:1492 with SMTP id 5a478bee46e88-389abf362aemr5015483eec.12.1796807390238;
        Wed, 09 Dec 2026 01:09:50 -0800 (PST)
Received: from localhost.localdomain ([38.114.108.154])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befe690csm5812060eec.28.2026.12.09.01.09.46
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 09 Dec 2026 01:09:49 -0800 (PST)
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
Subject: [PATCH net-next 2/8] xsk: group control path only members of xsk_buff_pool together
Date: Wed,  9 Dec 2026 17:09:27 +0800
Message-ID: <20261209090933.58563-3-kerneljasonxing@gmail.com>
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

The "Members only used in the control path first." section of
struct xsk_buff_pool has drifted away from what it claims to hold.

Put dma_pages_cnt into control group because it is only assigned by
xp_dma_map() and cleared by xp_dma_unmap(), never read on the data path.

Temporarily move the following six members down into the data path
section, which will be reorganized in the later patch in terms of
performance. All of them are in fact touched on every packet or
every NAPI batch:
1. dev: xp_dma_sync_for_{cpu,device} and the dma_dev_need_sync()
check in xp_alloc_batch
2. umem: xsk_build_skb_zerocopy() reads umem->pgs per fragment
3. xsk_tx_list: RCU walked by xsk_tx_release() and
xsk_tx_peek_release_desc_batch()
4. rx_lock taken per packet in generic receive
5-6. free_list && xskb_list: both updated per buffer by
xp_alloc()/xp_free()

Now, we have a clear map of what the control path only group is.

Signed-off-by: Jason Xing <kerneljasonxing@gmail.com>
---
 include/net/xsk_buff_pool.h | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/include/net/xsk_buff_pool.h b/include/net/xsk_buff_pool.h
index 9fe60f94c9f7..c5fccc8fc222 100644
--- a/include/net/xsk_buff_pool.h
+++ b/include/net/xsk_buff_pool.h
@@ -44,26 +44,27 @@ struct xsk_dma_map {
 
 struct xsk_buff_pool {
 	/* Members only used in the control path first. */
-	struct device *dev;
 	struct net_device *netdev;
-	struct list_head xsk_tx_list;
 	/* Assigned pools, including deferred releases; ops protected. */
 	struct hlist_node dev_node;
 	/* Protects modifications to the xsk_tx_list */
 	spinlock_t xsk_tx_list_lock;
 	refcount_t users;
-	struct xdp_umem *umem;
 	struct work_struct work;
-	/* Protects generic receive in shared and non-shared umem mode. */
-	spinlock_t rx_lock;
-	struct list_head free_list;
-	struct list_head xskb_list;
 	u32 heads_cnt;
+	u32 dma_pages_cnt;
 	u16 queue_id;
 
 	/* Data path members as close to free_heads at the end as possible. */
 	struct xsk_queue *fq ____cacheline_aligned_in_smp;
 	struct xsk_queue *cq;
+	struct device *dev;
+	struct list_head xsk_tx_list;
+	struct xdp_umem *umem;
+	/* Protects generic receive in shared and non-shared umem mode. */
+	spinlock_t rx_lock;
+	struct list_head free_list;
+	struct list_head xskb_list;
 	/* For performance reasons, each buff pool has its own array of dma_pages
 	 * even when they are identical.
 	 */
@@ -73,7 +74,6 @@ struct xsk_buff_pool {
 	u64 chunk_mask;
 	u64 addrs_cnt;
 	u32 free_list_cnt;
-	u32 dma_pages_cnt;
 	u32 free_heads_cnt;
 	u32 headroom;
 	u32 chunk_size;
-- 
2.43.7

