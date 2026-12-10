Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796946516;
	b=B5I5rmnVktaSzoS5HXxttcfpQLnybguYaxLQPkeSfenRm+uqrcFO5S4leMoqYNrcqg9p
	 sKkUqwfFHs3+pCK2dLZQ/8fV3ymC4+TJC50a8GPEIDFNQHk9wHLWmwZh4y3iPPx5kbdBc
	 tc7kx+W2RLYbc80KsdlW5u6+wCa/aD+L550Y90i7Lm6I+0mCwYCNaFGpR1bRVz/LKSnQt
	 4xVfRB8vMG/k/MS9+tXQ5gjiIJ+HInFgXM3kqvIe2hxpZFxf2iZwTI4OiJ7L01h+SNl/S
	 ha87qef5/hYNjtEcNwe5OgZRBmnRKbw5AL4og7yI5HZpbVCJcknJUBOMUFby/wr7qcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796946516;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=c3+kRK4jVF+ETFWmbppe7XlDMZkELitNES5kxerkRSA=;
	b=DqgFopJyUYQchoRxprF4SssOnyLMed8ds55VPotze0HyykvPCEWCjfKR0xAE1p7t1I/V
	 GOC3GsM81D28jfIDC2ZmcoGOeMeEBMn9KHmPYd2qCTAksKxvOs7cfalp49ZzsopFhH3RH
	 zwCq54la0y8gvtbf1kxazOYKFjl75Z8IT18lPFELjAL42wpIQoc2Tn8XG4Vs5p+9yy5x1
	 mI/dVZO23oP+pNDcwdZVolpZ+zWHpCR6OmXtEMcezk4jfhTuwmdIuB0R5qHb1PvIRe9ze
	 BZJ2sGItP8uHIeiqKF7g6wON+S0LJgcOFuoS3bqlDSEXLjNJyk8IvnTjmZxBGK/BP3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XeOcPLxP;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63F7E606A31D
	for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 23:48:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63F7E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XeOcPLxP
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f05b465cd1so466265ad.3
        for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 15:48:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796946516; x=1797551316; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=c3+kRK4jVF+ETFWmbppe7XlDMZkELitNES5kxerkRSA=;
        b=XeOcPLxPB31OqKPE6iEAp59r0pvQdjCh0ETmPCr34A6y02Fx4eoijrYKxOn/48JYM+
         Wp1szJck/FAqev15XYSLt1pIPoHzgRnRIiH+MTQvUA1kMnqyCwyg+v43g4xzT/34zR7y
         C27jCgKcPMt1q/6K7fgxQXchOoPrwIP6TxpbjWxD4ks6Ei5hPDl428cFMLh0hik5rkN+
         PNts8J2QukCzK7U0+tOU4cA/L9g4jAD3jqRMh3Ksha+G0TJ3wnGZsKLyIUKx1BHGaAtO
         gmJnQz7EJMaoe9hnyOtE0diUAefS54017dnagvSNweF5NzmfkD6ybdPn31Vor9zfunUt
         i5ig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796946516; x=1797551316;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=c3+kRK4jVF+ETFWmbppe7XlDMZkELitNES5kxerkRSA=;
        b=g2rQPiPuE+G+WUue9t99Zosy9Mr8/GAvBkjqchmiHts7y/keNIPEaor1LpabRimXK2
         so6KUWVOSgV4T/exvot1j45t0O+792JnetijhHH+loKz57jf+GBxEETsIulvAihGMIAk
         BgHwbcqrnblwMgobS95+05xrmmm/Ws+X4yVhgTxnDVpMkwZmFLDlmU0Wjp6eNDmYb+zY
         HWrslKzwkdtyFEJ4MM20pLRIt8BK3EQpqYTu3XUgHhjTUVcOA1lDeHRGhvJv/eTzh3h5
         80AU5stXmEhlWNGqhk+7GGCUmbNZpcWqHd9bg1j6yuelrzucfWWPj3Ii+AeCy9m1Ez3B
         kkYQ==
X-Forwarded-Encrypted: i=1; AL+hErF7pA/UItWQ416qYbLndD5YN2gtqJ9uTd64tN3+0fZCdqAkQzaB9C/dCg2PjWajn9WV+lM=@vger.kernel.org
X-Gm-Message-State: AB4q+uF9ivTtrBTD4DIv/Fg+RZ2l2GTQIsHNB+kasqsiQTiOzsHSwFVv
	fVM4pIg6btYPU8VyYknEc8fwh1b2vbbkG1QZWNCGrkTHNbP5+8Rfc24S
X-Gm-Gg: AZFdTZfWpFSkE1hRJ/PN7pQZbsxDRDgRwVblcpTH/sUOyaDeRDyZhz2C8fE9pN+Zbuc
	kwRbWD9qyQlPIean57UZSvGi/ss2I5vwmYy9eiHv4yBLwD9ulzYvVEQALNXr23WFDJHn4urK5/0
	n++ivwLgQiRbInN8n6XEDmY+cIhki/grMX/Ad1YDywymd7quwgoNjnCubs9amrevoUPUR6hkngS
	leDsYNLAjBmUoOoSlxSiDy+VDqgiatRUOkAfmzih/KUhlMBtzYjbWw7cvSMQSGEizNGK7GnXJVK
	IKqI8mJS2xYDNZQphKnfWl8Z7qgnNSkAm7bKD9gjh8JP4xpOXrfrPM+VLzJGBFcBpaiAjrZZmTb
	ApkZK8enPurI2DoIrGqKbuXu1xvkpUKPdH//OZ2oj/bKA2AwH2uvNukRad0MNCKcyDJc7fFY5T5
	ZzSsR40oZPnq2buRXAJlqN1W0RRVl6nZjqBlzspcSnma1TMCof3s16E07cBBSGbgA3arXHmwwon
	TW3WbIVIqKfAihMhsTFYpcCl4zVKAswz42+Oka3hGD3Qpt6VYiVivvABIDoC057q8xkA86rYE2a
	li7/Y7WJL5wwbBD10ZueOw3bi2VKX3u4sqTK8GHOtIxNKyyCy+Ar03aAkJKD9J2nal9wChXq/pA
	W1kEjWhLiz9P2NVGp92X/x452maze90yRYOOc0qU=
X-Received: by 2002:a17:902:fd90:b0:2dd:ad73:5b68 with SMTP id d9443c01a7336-2f47bb20690mr7812255ad.24.1796946515819;
        Thu, 10 Dec 2026 15:48:35 -0800 (PST)
Received: from bogon ([43.128.120.24])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9a44c6sm3031585ad.52.2026.12.10.15.48.28
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 10 Dec 2026 15:48:34 -0800 (PST)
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
Subject: [PATCH net-next v2 6/8] xsk: group the members of xsk_buff_pool written by the zero-copy NAPI threads
Date: Fri, 11 Dec 2026 07:47:41 +0800
Message-ID: <20261210234743.71506-7-kerneljasonxing@gmail.com>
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

In zero-copy mode the NAPI threads write three members of the pool:
the Tx NAPI thread updates reclaim_descs and tx_zc_pending_descs in
xsk_tx_commit_batch() and xsk_tx_completed(), and both the Rx and the
Tx NAPI thread flip cached_need_wakeup through
xsk_{set,clear}_{rx,tx}_need_wakeup() at the end of every poll.

The group is called txrx rather than tx because of cached_need_wakeup:
on drivers with separate Rx and Tx NAPI instances, such as virtio_net,
the Rx poll dirties this line while the Tx poll reads reclaim_descs
from it.  The application also reads cached_need_wakeup from
sendmsg(), recvmsg() and poll().

Move them into a xsk_pool_write_txrx group on their own cacheline.

The group uses the _aligned() markers so that its end is padded and
the Rx members that follow start on a fresh line.

Signed-off-by: Jason Xing <kerneljasonxing@gmail.com>
Acked-by: Magnus Karlsson <magnus.karlsson@intel.com>
Reviewed-by: Björn Töpel <bjorn@kernel.org>
---
 include/net/xsk_buff_pool.h | 10 +++++++---
 net/xdp/xsk.c               |  8 ++++++++
 2 files changed, 15 insertions(+), 3 deletions(-)

diff --git a/include/net/xsk_buff_pool.h b/include/net/xsk_buff_pool.h
index 614e357ea670..a05ee71edb5d 100644
--- a/include/net/xsk_buff_pool.h
+++ b/include/net/xsk_buff_pool.h
@@ -92,6 +92,13 @@ struct xsk_buff_pool {
 	u32 frame_len;
 	__cacheline_group_end(xsk_pool_read_rx);
 
+	/* TXRX read-write hotpath cache line */
+	__cacheline_group_begin_aligned(xsk_pool_write_txrx);
+	u32 reclaim_descs;
+	u32 tx_zc_pending_descs;
+	u8 cached_need_wakeup;
+	__cacheline_group_end_aligned(xsk_pool_write_txrx);
+
 	/* Members written on the data path. */
 	/* Protects generic receive in shared and non-shared umem mode. */
 	spinlock_t rx_lock ____cacheline_aligned_in_smp;
@@ -99,9 +106,6 @@ struct xsk_buff_pool {
 	struct list_head xskb_list;
 	u32 free_list_cnt;
 	u32 free_heads_cnt;
-	u32 reclaim_descs;
-	u32 tx_zc_pending_descs;
-	u8 cached_need_wakeup;
 	/* Mutual exclusion of the completion ring in the SKB mode.
 	 * Protect: NAPI TX thread and sendmsg error paths in the SKB
 	 * destructor callback.
diff --git a/net/xdp/xsk.c b/net/xdp/xsk.c
index d942c9fb901c..5d67824d63b4 100644
--- a/net/xdp/xsk.c
+++ b/net/xdp/xsk.c
@@ -2291,6 +2291,14 @@ static void __init xsk_struct_check(void)
 	CACHELINE_ASSERT_GROUP_MEMBER(struct xsk_buff_pool, xsk_pool_read_rx, chunk_shift);
 	CACHELINE_ASSERT_GROUP_MEMBER(struct xsk_buff_pool, xsk_pool_read_rx, frame_len);
 	CACHELINE_ASSERT_GROUP_SIZE(struct xsk_buff_pool, xsk_pool_read_rx, 36);
+
+	/* TXRX read-write hotpath cache line */
+	CACHELINE_ASSERT_GROUP_MEMBER(struct xsk_buff_pool, xsk_pool_write_txrx, reclaim_descs);
+	CACHELINE_ASSERT_GROUP_MEMBER(struct xsk_buff_pool, xsk_pool_write_txrx,
+				      tx_zc_pending_descs);
+	CACHELINE_ASSERT_GROUP_MEMBER(struct xsk_buff_pool, xsk_pool_write_txrx,
+				      cached_need_wakeup);
+	CACHELINE_ASSERT_GROUP_SIZE(struct xsk_buff_pool, xsk_pool_write_txrx, 16);
 }
 
 static int __init xsk_init(void)
-- 
2.43.7

