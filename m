Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797560235;
	b=GpRm7zV8HYRUSiwuege4hERartZ2MjBb2zn2pSL6vSVjZUArAcaaXa1jDr9ZuaspUz63
	 B2D3lMoGgtuwkt5gb+CMQXDhWsmKRgQ+O//sc4jAd+3Le6PJgHBVAM+Bhv4BqwpSR5LWF
	 CDmGeegQBKawxx6YdKOfFIMuokiF0wP79m/xg9l3TIjHRnAhpE5mBnzw2BYMI6SdZ929P
	 QK1r2UsGE3h3fCXP9yaNag+Qz0TBWmYQ219hpEEWDO83dezNFbCWYP2SOPSdw+2BeEUjI
	 QWFBI3Ylf1ls0rRpcR1n4sUBaGw/OibUY7Ied35II7nhVO3Uo8tEoOJNB257oIv9Gvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797560235;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=7fBekO4cJzxswXYrD/9Fz3r2MPFjyPsg5BluKGIKibA=;
	b=gpjdSv2majEnDt1lWHnz9/Iojjx8gZutKF4vTWGlnTVpMR5jHmd5dVyoh9UYjx+jaIXb
	 VsGzg4uthrI74+4djNW76jN/pgf7XmQ4HoFUI9mKr8Qp8f/uD4B8sEz/Eea8toN/0tBzw
	 efnzCq4yhXZo+xse/E8ZGrIJK0op+HMm9xuzt/wpAQp74k0PwbnObGcrq+rk3kXIpt7xx
	 qEAmU7mlB6dihr4YHoIE+4J9M3IQ6SwZcEvPkt84wQUjG4SAoaH+aNZQ2hWrhCN40Dkr0
	 sgyVyV3Ptr6/UFiEmqeAtfFMLugzTDk/Ye66RaNy98eY0sNnnmFnk7Q2+62rHeY9XZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fGBUo20X;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E672606A32D
	for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 02:17:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E672606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fGBUo20X
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38a4e434818so175459eec.0
        for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 18:17:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797560234; x=1798165034; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7fBekO4cJzxswXYrD/9Fz3r2MPFjyPsg5BluKGIKibA=;
        b=fGBUo20X/cZ9TaV2HPMn22rJPgWNxc8Xxo78rdhZVTFJRtnmFb9RHVkg03MF/ijgD8
         5VtYEq+xYI9tXUhtSvwOsqPW+0JBIPaCBopaOuAdvi/JEjCSuJbnsIcrvR4NleHNys9I
         b3ja2TqjTaPKJLDlMliNStdHi4WL+q0CZqpHGLJzQgV5tjtKd16JT/io39wHimkWuWM2
         QpDN1uXholxr6+NMNzt56cKQUXVYHG4JoSFHpexQB50bN/8YZ5JQBg3FomleNuriQp9B
         M7IiCqiB63IvgS6ADvF8sc3Sd2gHiul1XLtvPbM2YT3G6I2zC8MTDBlNPS8LqBy8/Ceu
         Ee5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797560234; x=1798165034;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7fBekO4cJzxswXYrD/9Fz3r2MPFjyPsg5BluKGIKibA=;
        b=2BdhR2NMs6TuxvsOZko7h4AdIw8ecne63wQMSin/Qnpx0wGOJdqL2zjGFfTHohwokz
         lX+4wzXHMr8coUHZ6LDz+R9IasF9nHto8wM8bZfG0nSbXZ1zkWAv0hRglwHvZhN4xLMi
         pzGEy6TnAqowiGIfoKq/SboGJBpoWjYC9P8MaACQcuSqUVZjfgGmhShqBN/EUdd/Q/Cf
         eAxWYxeIpvAfApaAyHWEJHM2y6TDYfL49RKgc/0vpm6dgEE61TnZqQb2kZfns+IoUxq9
         1s97SZb4sIR93ZfRrrQgpHv1mldKX6CoBEq7JmYQaBFbQvlBUAm7MS10mXdK5IWumUG0
         iZYA==
X-Forwarded-Encrypted: i=1; AL+hErF5QXARurNtKgWBlamviXJXj5acpOEaQJNsfRB/63UTZULta/VpzDn3ylBPIfpg0kaNAx8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGHZIF2+tH787hMttyJpDBeI/9QdpPSamrUABrnZsHaWEg6e//1
	uLgMwCcrWGRhmet+HVbnsW8/jMHsGbEOw1hiWQL3Xxic5A6WcmQNVy5+
X-Gm-Gg: AZFdTZdeRDPRwEIlPbgjblobWd8sVMCrU++rZzHQXmKkuzVl4ezW1riGWhGvHDcNVtW
	Kgyug1JZW4idGyy0g//j5dJFrkAR9kpD/uGEyEto1/pMNRu64PPyouvbPCPrI09XqWsU8l8yXJ6
	yaL6ssJu/udE5vJUIbU5ZHdeKnwoTB8r2yJfN4Q+vO+JaCkYSApR/1zGrXo+xb0UExp15N5/0Vl
	sYXjxRdKET3xHQTr4o3ye4LB8zILHdErHnxAt6aWLTc+3vtXkOorsf/UIb0Lx6lsdTMZscCg4f/
	doEueyCsbSaf5GrOlgxI38GifuZ9yUzGnmpcFjWOmzuR4KEY5vaoMHb/t0hVgzXLGWCeftO1YBZ
	JkRl57Bq3tAz/ZRELXTDg8274HQeAAOlcXKDja951LAzrp7A+k54vDT3MRGonKikfK0jea2/Dd3
	eInEVY/wrbWnwc/8nycg3/sa61uLjAWqPEvLO4tvCh4tIidjdI/Az5UhVMZOeTbWuncRanOrByT
	ANbFxRlwEnDuZWTwt1GTQ8VcPOyxvNFM4kVhoXK4hNw4y3kshcx3OUrJ6Ev1r/NzeKcRcuRIVc3
	PaRaUYXSj5zzQ+RvLhShxJRlj5af/i52/q0aztNULS4nZpalNRt1BlOXXyJjArmw8IYzlkqqQe/
	1xmoaB+IwXml1PB/37ZfdztwaEbuDHcWRohhtY1+b6M5J48eJpQKxMc9aTh/gL3PN1IWx89uybd
	5qAgksXuRCuQvNzKbx+A==
X-Received: by 2002:a05:701a:cca2:20b0:1b7:7a07:a1d0 with SMTP id a92af1059eb24-1bc0b48208amr3643978c88.15.1797560234419;
        Thu, 17 Dec 2026 18:17:14 -0800 (PST)
Received: from localhost.localdomain ([38.114.108.154])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b784187b86sm21298690c88.3.2026.12.17.18.17.11
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 17 Dec 2026 18:17:14 -0800 (PST)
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
Subject: [PATCH net-next v3 6/8] xsk: group the members of xsk_buff_pool written by the zero-copy NAPI threads
Date: Fri, 18 Dec 2026 10:16:43 +0800
Message-ID: <20261218021645.7963-7-kerneljasonxing@gmail.com>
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

In zero-copy mode the NAPI threads write four members of the pool:
the Tx NAPI thread updates reclaim_descs and tx_zc_pending_descs in
xsk_tx_commit_batch() and xsk_tx_completed(), and the Rx and Tx NAPI
threads update cached_rx_need_wakeup and cached_tx_need_wakeup through
xsk_{set,clear}_{rx,tx}_need_wakeup() at the end of every poll.

The group is called txrx rather than tx because of
cached_rx_need_wakeup: on drivers with separate Rx and Tx NAPI
instances, such as virtio_net, the Rx poll dirties this line while the
Tx poll reads reclaim_descs from it.  The application also reads
cached_{rx,tx}_need_wakeup from sendmsg(), recvmsg() and poll().

Move them into a xsk_pool_write_txrx group on their own cacheline.

The group uses the _aligned() markers so that its end is padded and
the Rx members that follow start on a fresh line.

Signed-off-by: Jason Xing <kerneljasonxing@gmail.com>
Acked-by: Magnus Karlsson <magnus.karlsson@intel.com>
Reviewed-by: Björn Töpel <bjorn@kernel.org>
---
 include/net/xsk_buff_pool.h | 12 ++++++++----
 net/xdp/xsk.c               | 10 ++++++++++
 2 files changed, 18 insertions(+), 4 deletions(-)

diff --git a/include/net/xsk_buff_pool.h b/include/net/xsk_buff_pool.h
index 2d1b39203932..e393ec631bb8 100644
--- a/include/net/xsk_buff_pool.h
+++ b/include/net/xsk_buff_pool.h
@@ -92,6 +92,14 @@ struct xsk_buff_pool {
 	u32 frame_len;
 	__cacheline_group_end(xsk_pool_read_rx);
 
+	/* TXRX read-write hotpath cache line */
+	__cacheline_group_begin_aligned(xsk_pool_write_txrx);
+	u32 reclaim_descs;
+	u32 tx_zc_pending_descs;
+	u8 cached_rx_need_wakeup;
+	u8 cached_tx_need_wakeup;
+	__cacheline_group_end_aligned(xsk_pool_write_txrx);
+
 	/* Members written on the data path. */
 	/* Protects generic receive in shared and non-shared umem mode. */
 	spinlock_t rx_lock ____cacheline_aligned_in_smp;
@@ -99,10 +107,6 @@ struct xsk_buff_pool {
 	struct list_head xskb_list;
 	u32 free_list_cnt;
 	u32 free_heads_cnt;
-	u32 reclaim_descs;
-	u32 tx_zc_pending_descs;
-	u8 cached_rx_need_wakeup;
-	u8 cached_tx_need_wakeup;
 	/* Mutual exclusion of the completion ring in the SKB mode.
 	 * Protect: NAPI TX thread and sendmsg error paths in the SKB
 	 * destructor callback.
diff --git a/net/xdp/xsk.c b/net/xdp/xsk.c
index fc1e9883f7e2..f5497e1e934b 100644
--- a/net/xdp/xsk.c
+++ b/net/xdp/xsk.c
@@ -2365,6 +2365,16 @@ static void __init xsk_struct_check(void)
 	CACHELINE_ASSERT_GROUP_MEMBER(struct xsk_buff_pool, xsk_pool_read_rx, chunk_shift);
 	CACHELINE_ASSERT_GROUP_MEMBER(struct xsk_buff_pool, xsk_pool_read_rx, frame_len);
 	CACHELINE_ASSERT_GROUP_SIZE(struct xsk_buff_pool, xsk_pool_read_rx, 36);
+
+	/* TXRX read-write hotpath cache line */
+	CACHELINE_ASSERT_GROUP_MEMBER(struct xsk_buff_pool, xsk_pool_write_txrx, reclaim_descs);
+	CACHELINE_ASSERT_GROUP_MEMBER(struct xsk_buff_pool, xsk_pool_write_txrx,
+				      tx_zc_pending_descs);
+	CACHELINE_ASSERT_GROUP_MEMBER(struct xsk_buff_pool, xsk_pool_write_txrx,
+				      cached_rx_need_wakeup);
+	CACHELINE_ASSERT_GROUP_MEMBER(struct xsk_buff_pool, xsk_pool_write_txrx,
+				      cached_tx_need_wakeup);
+	CACHELINE_ASSERT_GROUP_SIZE(struct xsk_buff_pool, xsk_pool_write_txrx, 16);
 }
 
 static int __init xsk_init(void)
-- 
2.43.7

