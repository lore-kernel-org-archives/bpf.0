Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797560232;
	b=iY483jqvytw/x51zlwMETCt0lwOCrt9nG20d5Tqj4+TY0mJx7fCe0EyCefPkzJVMNMCZ
	 WfcVL2OxZ3PwB/RXvWtgZOMpwF1ZRYiFDUZhVf0qsRzNdCDDfnOUJVZ2XNZDFcJPbe830
	 b1a+wIXiOR7QYjxr12qjLhoQcyWf4dhQZWNx19opkAZOscRRhO73QrDUMiQwPPNCD0kN2
	 hHORuC8S/7b9PXMsXPWzFmiY2aP2t6gQKzzjRwwIviH7FvU10yJwt38AI5OrDgLavRA1A
	 sa7SxsrE7SKxHKpxN1+AB+mJCtUhNTOPEBJ39gnmAv835MRUHSiQWDF5ge9EsJgJgXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797560232;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=jVT5szGJ9juFbBsVXhVIBuyVGNFGo9l6vDvkPfphx5I=;
	b=DwrR8uxj1mbK6yCR4cKiUXZIhC3pBmROQHMzyNcD7dQ41dvkqb5RDGYo59umIyPuHhJT
	 QH+3/wAZCBW1vGibDmr1qqP8mTbs6KfyXFhmzMiR5VU4ckxSkELImxmP+pJlR0XDXv3TK
	 hbPYSPXM6VN3Snsp08w/s3huvuNCM6+B3M4y6QJh+xGCweRt20cdBiMwiAv/nn7ZT3l1f
	 9zSevqgWN7izhaJe7bvz9Lqlfv84Vey1yEPAXK8HU5+4VkZNC+55zBD7evStaA8p6N2PK
	 hxX8tL5KAhpJKlEwjZvs+A3PANPM6t1agBQQMmYF3ygDO5O0a66C3CzY2tuDuT+417Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YEG+hQF3;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BF2C606A32C
	for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 02:17:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BF2C606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YEG+hQF3
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38a2dca7d39so2223331eec.0
        for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 18:17:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797560231; x=1798165031; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jVT5szGJ9juFbBsVXhVIBuyVGNFGo9l6vDvkPfphx5I=;
        b=YEG+hQF3UHhvJV1zoO3oniyikwOx4O3cdnbcKX2OX0j/F5C0XKFDn7ctlawkhmfavB
         hyptluOpBAB6whPpJ41D1ESaUeXWCaR6MN8/oCIeUl2KyFnZ7JECBkwIHaSCMHF4kd0X
         hzsJWuL/3YgZ4OOROpA/OYLr2QzScsJ6NXdME64va9pVF+NA3CpmtaGkcpzJrBmgFh3H
         ELt3P+uj3zvJM4ujLCr3eNu5UQAqjZA7VHEUQvBS3QuJrRSvWglUdCIIXX3TqwzFcajg
         SCKYE9uq6LaC578J+MuHWEUt7WXYzHUQkbt4MOP1zx7WY4HoXQZuEjRSFiyIE5qngEpg
         AuQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797560231; x=1798165031;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jVT5szGJ9juFbBsVXhVIBuyVGNFGo9l6vDvkPfphx5I=;
        b=TNRKQYWIrPosh0XkxGbx8THSOvCYMChRx7f53aTizXUPkj6xFgyROIhgUCMdhs93Mk
         AiE6fNONyeott6kd3/y4eFd04ofaGmCcqtbY29a+47XsK1NfTdoFQ6k9NWrpBeHGEJms
         +ihFRcMGJhGp/jRGPLXXTY6dDdv83HspKzXFyaOZwqIi7o1eI/i6K6d8sNl1w3wkBIFD
         Rhk5JrF6D/1ck6eDrVOt2IqH5DYrVELl2DsPolHCc7Y34ISAN4sN0YQOf7/N0+EbiTLY
         u1q4hN/SYGZgbQwVDtZJfFSe347TqnIcotXxKkg/RoxsoO+Pcz2M4Ku3s5qgxkubQpAP
         z0FQ==
X-Forwarded-Encrypted: i=1; AL+hErG6VX4NL1T4N0YqGHrRYvDzdYa+0Xxwp0JbEs1rWUJ5xLxqykJFQvTNigEw0xIMbcmZEhE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFJQ+GhMPpGOkV1h4KhTBM5QFgU+3zWjOBdunIud9qFa2roYwMl
	HK1fF4/DKFFHU5/v/QN7ekDplNihhy3PXolveriadcvVjV65KtOhxBjK
X-Gm-Gg: AZFdTZd95LzqYEBI7I7udBeArg4I43afttCyPp7N8m0uWqBF+jebCQt0wIFKHU9/5ud
	S9nmCJ07vvHMsF1pBA7VkEw5cSiE+BCsI/cGdG1CIgpgn1wBD2ymBNiNaLuEpHFZ4dCwFM2iWO1
	awl3yIWPPdqw2OtFkwP16YMNxg+Jev3enEyeA58vXkkAhFFKW2cFBDs4uVRJ90EebJWx54vKf9m
	WpPenw6+5ZfCw0Zthzi1vE4slDMaI5g/A5+kdsUjc6GToPi8Xhb3qgdgMBGgAWbxE0nypefEM7L
	uNrmMn9oncJgUmtm53+KIOQ4lCmpzOk7aaQB5H+cKxLVGgP4P17ZEM5x9lZpj+ck4V9rbKS5uTX
	9fj03qc4yb5LL5U0WViBwSOFFOJrZKhCoubDlBli0/E/sxOz6NkOePDRlMMKefdzlrp5k67mADX
	CVuXH7WlMrSyMmC9HU+Q8jjznDJ6Uv0aTJ3FTVyBSFbvKuSgAA9+QBslEvJaPdTa4riO6D4+5Uk
	Vq0jFOUkr9We3Gs2K0zCbjrQIuu2JM8F9fcH2fd0ic8nADgczUhOw90htk/ijm7JHPj++UlpMVb
	9g1dYChLGBskv/mpY6TyTddznnywzHe43T4pNIiQokpV5BH//QoG/S3DPSzCfLa5878vQymGLAz
	N+7z2otTKRPqUWWwoVxtVW1pxLpgv5+m0Pgwti8BgAF3wc5G7RHgYPI7A6nCeg9H5KfILyB6VMr
	kknKsHcB+sUsN/SJiAUg==
X-Received: by 2002:a05:7300:1159:10b0:389:c27a:e550 with SMTP id 5a478bee46e88-38a7262296emr3155319eec.25.1797560231135;
        Thu, 17 Dec 2026 18:17:11 -0800 (PST)
Received: from localhost.localdomain ([38.114.108.154])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b784187b86sm21298690c88.3.2026.12.17.18.17.08
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 17 Dec 2026 18:17:10 -0800 (PST)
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
Subject: [PATCH net-next v3 5/8] xsk: group the Rx read-mostly members of xsk_buff_pool
Date: Fri, 18 Dec 2026 10:16:42 +0800
Message-ID: <20261218021645.7963-6-kerneljasonxing@gmail.com>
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

Collect the members that only the Rx path reads into a xsk_pool_read_rx
group:

  - fq, heads, chunk_mask and chunk_shift are read by xp_alloc() and
    xp_alloc_batch() for every buffer handed to the driver, chunk_mask
    through xp_aligned_extract_addr(),
  - headroom is read by the same allocation path, by xp_get_handle()
    for every received buffer and by __xsk_pool_get_rx_frame_size()
    in xsk_rcv_check(),
  - frame_len is read by xp_dma_sync_for_cpu() and
    xp_dma_sync_for_device().

All of them are set up by xp_create_and_assign_umem() or
xp_assign_dev() on bind and never written afterwards.

Signed-off-by: Jason Xing <kerneljasonxing@gmail.com>
Acked-by: Magnus Karlsson <magnus.karlsson@intel.com>
Reviewed-by: Björn Töpel <bjorn@kernel.org>
---
 include/net/xsk_buff_pool.h | 17 +++++++++++------
 net/xdp/xsk.c               |  9 +++++++++
 2 files changed, 20 insertions(+), 6 deletions(-)

diff --git a/include/net/xsk_buff_pool.h b/include/net/xsk_buff_pool.h
index 0c8a5b9eb89f..2d1b39203932 100644
--- a/include/net/xsk_buff_pool.h
+++ b/include/net/xsk_buff_pool.h
@@ -82,18 +82,23 @@ struct xsk_buff_pool {
 	struct list_head xsk_tx_list;
 	__cacheline_group_end(xsk_pool_read_tx);
 
+	/* RX read-mostly hotpath cache lines */
+	__cacheline_group_begin(xsk_pool_read_rx);
 	struct xsk_queue *fq;
-	/* Protects generic receive in shared and non-shared umem mode. */
-	spinlock_t rx_lock;
-	struct list_head free_list;
-	struct list_head xskb_list;
 	struct xdp_buff_xsk *heads;
 	u64 chunk_mask;
-	u32 free_list_cnt;
-	u32 free_heads_cnt;
 	u32 headroom;
 	u32 chunk_shift;
 	u32 frame_len;
+	__cacheline_group_end(xsk_pool_read_rx);
+
+	/* Members written on the data path. */
+	/* Protects generic receive in shared and non-shared umem mode. */
+	spinlock_t rx_lock ____cacheline_aligned_in_smp;
+	struct list_head free_list;
+	struct list_head xskb_list;
+	u32 free_list_cnt;
+	u32 free_heads_cnt;
 	u32 reclaim_descs;
 	u32 tx_zc_pending_descs;
 	u8 cached_rx_need_wakeup;
diff --git a/net/xdp/xsk.c b/net/xdp/xsk.c
index b2585b534c20..fc1e9883f7e2 100644
--- a/net/xdp/xsk.c
+++ b/net/xdp/xsk.c
@@ -2356,6 +2356,15 @@ static void __init xsk_struct_check(void)
 	CACHELINE_ASSERT_GROUP_MEMBER(struct xsk_buff_pool, xsk_pool_read_tx, tx_descs);
 	CACHELINE_ASSERT_GROUP_MEMBER(struct xsk_buff_pool, xsk_pool_read_tx, xsk_tx_list);
 	CACHELINE_ASSERT_GROUP_SIZE(struct xsk_buff_pool, xsk_pool_read_tx, 42);
+
+	/* RX read-mostly hotpath cache lines */
+	CACHELINE_ASSERT_GROUP_MEMBER(struct xsk_buff_pool, xsk_pool_read_rx, fq);
+	CACHELINE_ASSERT_GROUP_MEMBER(struct xsk_buff_pool, xsk_pool_read_rx, heads);
+	CACHELINE_ASSERT_GROUP_MEMBER(struct xsk_buff_pool, xsk_pool_read_rx, chunk_mask);
+	CACHELINE_ASSERT_GROUP_MEMBER(struct xsk_buff_pool, xsk_pool_read_rx, headroom);
+	CACHELINE_ASSERT_GROUP_MEMBER(struct xsk_buff_pool, xsk_pool_read_rx, chunk_shift);
+	CACHELINE_ASSERT_GROUP_MEMBER(struct xsk_buff_pool, xsk_pool_read_rx, frame_len);
+	CACHELINE_ASSERT_GROUP_SIZE(struct xsk_buff_pool, xsk_pool_read_rx, 36);
 }
 
 static int __init xsk_init(void)
-- 
2.43.7

