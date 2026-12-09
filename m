Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796807399;
	b=Dh93JvhzU3kgW0Mpg3ljAdbh34J4PPZKQqUzqY9y+pkd9nlzs4tFbcNU++vWHLQ3bQYN
	 jfbq2wr3KsWvFn6R52uj5VramLUuLqkVIRaKlIiqvUxo4lBANcBAyUL0JkRamAYvTC5uK
	 iiH2eZApCUqpc2XJyOlSFGw/c/UWIKju2Dib+iBiuc30qVc9WNRBozXkvJaPYXQTk4siq
	 iuatoaIfFw+PsKrkRbr1IyRl8BlNAAoJiRc/zgQImbD7BXQBZqJ87X8QqikFItl0pfUpE
	 xOTFi8BZrQi9+/D9DQo71Fn9YWQmNQt6wcTSRCqnkEI7lrUqs3mKXgrmMh7RXjgOsUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796807399;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2UP91J/cf/F+UDwTksHCwJ6IC2UNWzJVYRL+RO/NSr4=;
	b=gPY2N9ux7BwsCQmOD9Vhk8W6KtTdILl+P5RPzxdgcA1viL/XruLmCWWVrzftD2UC7d3f
	 xzxTc/U7MQMCJ9EzrJHHBe64tHwN1webjMo7Wad/S9oQ5y3HSBFvqP7wC6mW0a19cwJkA
	 0bKb7Sc9iV+5AjcmyCDp4F7SOJG7OOlPJgcMnukWz91lwUinPCa7TecrOkpmTUr+iHYx1
	 omaIqP5xMYOR3neD/zio3Q7k4kxlOtwMHBqCkhhEPU7+gjJDX6wHBzr49Vk5KShGpx8P/
	 kNIEdF/X1EhWfA8uL7ZF4+7NgOXWqHy1IqkITZlXwao8G6GJ/AGEoa8L0ywECuyHRXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lr6N9dV2;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 981D4606A330
	for <bpf@vger.kernel.org>; Wed,  9 Dec 2026 09:09:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 981D4606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lr6N9dV2
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-386ab9ab619so1187173eec.1
        for <bpf@vger.kernel.org>; Wed, 09 Dec 2026 01:09:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796807399; x=1797412199; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2UP91J/cf/F+UDwTksHCwJ6IC2UNWzJVYRL+RO/NSr4=;
        b=lr6N9dV2t/khyc2JGD7Bu15p+4o31kTOXAfWk935RmNr1nogD8/fBqoeJpNEVzktWf
         g776TojbjjVV3giWIcYSBIfcYCqIzeFKHfFG2/tKh8sf2bnWa+qQ950a5tOoPqUMqh0g
         ciFPalvcijfr//2D4Q0piJjNdQXvgVCmuFG/H2/+KtA/cYvvjUvEz5EN4wFbh+afYUGe
         YiFrsRwwBjbYVhdWk/a5ExXsv2cz9x23fOSmAV3wfF/QuwaQJ0Zpty00w0GlbLQWxFaY
         tNSR4H1M96e/GAJhSHHUZHtFlCVlzq7lrFOCcY86R3YrR7igginYqHJOtuIeTM+fnToV
         nsFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796807399; x=1797412199;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2UP91J/cf/F+UDwTksHCwJ6IC2UNWzJVYRL+RO/NSr4=;
        b=v9eTFdhnFoPYI2Iq85RfnBpyf9/K9l+3N+9O+wTc8XwBPtA6CV71pdWwJMI449ZtWs
         i8eiT7Rmd8a+6amdUAs1YJIarj8+fncgsZYVNspVPFlvrH+KLHTWWS5irDmIEBDc00C+
         1/88PvcAkawF9OYMFlTdWYR0Fg6STvjFwDFHB4Uv0+AEyNVj/2sSw/mWd32g4BaAz4cl
         mpTQw2TPIV+ampshuUNFl8XPfDEFVYy5EZNqcA5x+ygezLvHaUjvMMogBq1q8BzUdibG
         TRe/AWpPtOaOlN5XSfYea+/SqYyFqBk7XVBzIPZlxJWlfoYQjnVtWF4RcjTopIS2t13K
         sBLw==
X-Forwarded-Encrypted: i=1; AL+hErHWmGcZL7n9ppBg+pRPRZsvO3kJX6lfXrBW8HFBRpGlraJhTUGF4gKurTKgJWqs5IHzYho=@vger.kernel.org
X-Gm-Message-State: AB4q+uG8jE/w/rUPceJ5+LZIFgOlArobypfIV/EXLhzb1f5QJPRWYnxt
	cSr2ZsLPPUeZIFsEB406h5JldngdFN+UlBefPv3/ao862JtFe5r9kQfn
X-Gm-Gg: AZFdTZc32rdbVp/TRM+VPVLn9UTIZJhMze9VSv13YZNYcpIyYjuMsgQjumcBKK2tIIV
	sCj4t9ejYu/l9Bp/YPbMFXQ0YqW0gKls84wOaV4qkBuNpBBWXuCTlKwMQdz6x5eTFW1YtxqfMjA
	YYDE8imBRRUgo35rp79OPILtrPWuBxUYflfZ/gjOJyJOCfWfVnHcHq1KUbm61IRkSp1eK30dumI
	X3D61btZsn1KyOdXYgstfrd61an4YwxwSxZ9yeX5XGLxnvcPd2/GXCnKMR3woDWqZerkZYlCiuL
	rF0zw5Q5t4CM9nzXCKH3cSCD4QI8kqKSzMHoojcJJiPlh/F9tSm/ZTHhTt8doMsyvXadTIYboGe
	7nq0GMLn8uuVbdmpNbIZ1uyrSAPTSqYZ5Vs9ftVAzWw4MqOaRJmlSoVvPP+ESuFd2JengVdKZou
	nXF3EMmIqDbvpkHy/QpmmXwv8xJnWvMaCXIMx+06AmilukXb/Qkd1otlFHhrjLFExmJgvPo2k5x
	Ecd6ldvZa9/qEndEVZd8ZgfvoMKnQ9K6LhSTWMd7tUNn7maIWMiU4YLQZ6elSH8NTijjkrDZpPl
	mO+HPD8i/Ag/6rbqWoJ6Uh7uthmzCBdT21nte3xka0xpjdnn7cofHZWWJB9ZR4dxvIF9zVAgiJm
	Cm+1NOEEe6UN8AFkL0mePrAKGNZeFa1wZBho1B3ZGBpwM/fbSp+AwswA6Ka/wfis1mk2/W/BFJA
	==
X-Received: by 2002:a05:7300:214a:b0:389:c077:ce9 with SMTP id 5a478bee46e88-389c0770e6bmr1764763eec.10.1796807398634;
        Wed, 09 Dec 2026 01:09:58 -0800 (PST)
Received: from localhost.localdomain ([38.114.108.154])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befe690csm5812060eec.28.2026.12.09.01.09.54
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 09 Dec 2026 01:09:57 -0800 (PST)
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
Subject: [PATCH net-next 4/8] xsk: group the Tx read-mostly members of xsk_buff_pool
Date: Wed,  9 Dec 2026 17:09:29 +0800
Message-ID: <20261209090933.58563-5-kerneljasonxing@gmail.com>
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

Collect the members that only the Tx path reads into a xsk_pool_read_tx
group:

  - cq, tx_descs, tx_descs_nentries and xdp_zc_max_segs are read by
    xsk_tx_peek_release_desc_batch() and xskq_cons_read_desc_batch()
    in zero-copy mode and by xsk_tx_completed() on completion,
  - tx_metadata_len is read by xp_validate_desc() for every descriptor
    and by xsk_buff_get_metadata() in the drivers,
  - tx_sw_csum is read by xsk_skb_sw_csum() from __xsk_generic_xmit()
    in copy mode,
  - the list head of xsk_tx_list is only modified on bind and unbind,
    the Tx path walks the list under RCU.

None of them is written on the data path.

Signed-off-by: Jason Xing <kerneljasonxing@gmail.com>
---
 include/net/xsk_buff_pool.h | 16 ++++++++++------
 net/xdp/xsk.c               | 10 ++++++++++
 2 files changed, 20 insertions(+), 6 deletions(-)

diff --git a/include/net/xsk_buff_pool.h b/include/net/xsk_buff_pool.h
index 3e836b608e20..a1a3ed23b4ee 100644
--- a/include/net/xsk_buff_pool.h
+++ b/include/net/xsk_buff_pool.h
@@ -71,28 +71,32 @@ struct xsk_buff_pool {
 	bool uses_need_wakeup;
 	__cacheline_group_end(xsk_pool_read_txrx);
 
-	struct xsk_queue *fq;
+	/* TX read-mostly hotpath cache lines */
+	__cacheline_group_begin(xsk_pool_read_tx);
+	u8 tx_metadata_len; /* inherited from umem */
+	bool tx_sw_csum;
+	u32 tx_descs_nentries;
+	u32 xdp_zc_max_segs;
 	struct xsk_queue *cq;
+	struct xdp_desc *tx_descs;
 	struct list_head xsk_tx_list;
+	__cacheline_group_end(xsk_pool_read_tx);
+
+	struct xsk_queue *fq;
 	/* Protects generic receive in shared and non-shared umem mode. */
 	spinlock_t rx_lock;
 	struct list_head free_list;
 	struct list_head xskb_list;
 	struct xdp_buff_xsk *heads;
-	struct xdp_desc *tx_descs;
 	u64 chunk_mask;
 	u32 free_list_cnt;
 	u32 free_heads_cnt;
 	u32 headroom;
 	u32 chunk_shift;
 	u32 frame_len;
-	u32 tx_descs_nentries;
 	u32 reclaim_descs;
 	u32 tx_zc_pending_descs;
-	u32 xdp_zc_max_segs;
-	u8 tx_metadata_len; /* inherited from umem */
 	u8 cached_need_wakeup;
-	bool tx_sw_csum;
 	/* Mutual exclusion of the completion ring in the SKB mode.
 	 * Protect: NAPI TX thread and sendmsg error paths in the SKB
 	 * destructor callback.
diff --git a/net/xdp/xsk.c b/net/xdp/xsk.c
index b6eae5d912ae..cf4b2e34e50d 100644
--- a/net/xdp/xsk.c
+++ b/net/xdp/xsk.c
@@ -2272,6 +2272,16 @@ static void __init xsk_struct_check(void)
 	CACHELINE_ASSERT_GROUP_MEMBER(struct xsk_buff_pool, xsk_pool_read_txrx, unaligned);
 	CACHELINE_ASSERT_GROUP_MEMBER(struct xsk_buff_pool, xsk_pool_read_txrx, uses_need_wakeup);
 	CACHELINE_ASSERT_GROUP_SIZE(struct xsk_buff_pool, xsk_pool_read_txrx, 46);
+
+	/* TX read-mostly hotpath cache lines */
+	CACHELINE_ASSERT_GROUP_MEMBER(struct xsk_buff_pool, xsk_pool_read_tx, tx_metadata_len);
+	CACHELINE_ASSERT_GROUP_MEMBER(struct xsk_buff_pool, xsk_pool_read_tx, tx_sw_csum);
+	CACHELINE_ASSERT_GROUP_MEMBER(struct xsk_buff_pool, xsk_pool_read_tx, tx_descs_nentries);
+	CACHELINE_ASSERT_GROUP_MEMBER(struct xsk_buff_pool, xsk_pool_read_tx, xdp_zc_max_segs);
+	CACHELINE_ASSERT_GROUP_MEMBER(struct xsk_buff_pool, xsk_pool_read_tx, cq);
+	CACHELINE_ASSERT_GROUP_MEMBER(struct xsk_buff_pool, xsk_pool_read_tx, tx_descs);
+	CACHELINE_ASSERT_GROUP_MEMBER(struct xsk_buff_pool, xsk_pool_read_tx, xsk_tx_list);
+	CACHELINE_ASSERT_GROUP_SIZE(struct xsk_buff_pool, xsk_pool_read_tx, 42);
 }
 
 static int __init xsk_init(void)
-- 
2.43.7

