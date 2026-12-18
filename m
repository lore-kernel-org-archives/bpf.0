Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797560229;
	b=X7CZKrFVvh6IX+4AM4aWi9aF/iosc0J3L6utNhfaR3UaB4dJuRDvx+yaMmCFicilMaX8
	 Yi6OpfhEH9+g7y1H18rEdOZ3BNIQ/adxn0R9PpU1w5piWh+HSQxKixreC4MNPQFS40yMC
	 J6BvQIsUaZcKayNpHqR/sf+QPUsWjeCdUSbs131YCeed7Pw4srxMZcejQ9eVx6VBxULRK
	 pH12fFzxsh7p31z/Qfw4Q29/aOH/eByfaetrfA1VNSiaXGNZrIKRN3l0XGY/LffsJfXCo
	 p+3NVzXvMMpVYznCGPal37FqZq9FKY172pS644SexN75ZbaUMYUoJGlAmVZzyWUVU2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797560229;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=0rbV93ExRc4Mhjf28VvhSVFLnwn66LTd9QWaMpBKpJ0=;
	b=mP3NQ9gEn/WvdawNyuJj0g4Xf6m+qptXgHMqPMVpeJJEQXlCaik6hqzj2IMOP8mjvvxA
	 ix6Nhi3QV2Eo1/GzFD/NJry3ReKYJtAWyg0uhWQpfhTH0KEt6UJZgj2ByD5Xw4aJTSDhb
	 hkmyk6drF/fI8ZQqfWbB4F1k5ylR7ZVYl2qfI1YKnlQbPaf9zlF1Slkj5FbQHfwUmUXLX
	 C58cgJpRqyg5Z3Yrj6sVM9t35HQLSisJGe7vyJXRZblisp9lC80f/fAyCm2ldR1d0cCvJ
	 X6sKSjUkZOvFdSiJfhtMa/GRyNblx+mFHPi0OnxtGKrNAsEm4CUyIEnylUTljmJWG4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GcT6LMc8;
	arc=none smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE07D606A331
	for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 02:17:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE07D606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GcT6LMc8
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1bbf8d5afe9so831643c88.0
        for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 18:17:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797560228; x=1798165028; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0rbV93ExRc4Mhjf28VvhSVFLnwn66LTd9QWaMpBKpJ0=;
        b=GcT6LMc8O8DfaWAUQt8AlmvZ6mvIrF2EuJD2TFxMoi4hZIT2ry1WmnbKT0NmNGGR2y
         zmOUpYw2W9E9sOdNuiBBB3uil1IHKeqAG78CWYAxqomwsjJVN65fxhxw077sZ/Nd5qIt
         h8vYkEZ1c97TnVf3qsKBT0DJqY37lf0i3qoTLB64EYv6I0JuGEwUV1+seFB7YaB3gkct
         eCYvjd/EJIaz2uf801bclmm8BosT+2iEUAV4cXxx8AczlnX2zfK5fR/ZS9zICJcT+3c8
         ViZbdMfJO+Y/tLZ6ffhWVkV7teGm0ofvUctcJJJ+nY3zXPKyR5cLqDFnyFtavmSAVl4o
         hyPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797560228; x=1798165028;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0rbV93ExRc4Mhjf28VvhSVFLnwn66LTd9QWaMpBKpJ0=;
        b=G6WRNOMQstMwRs2RwNQPt7SgFwpS7hHJo9tkmygeiTamyvj0KsedvWYyx1tdahKhwB
         Slghi0IwS/uF7K1RkXV48ZYj3nTO9a4mzLqxLLOXGtmL+Qns7kXWOSmF1Zn2/Vbzz5ed
         uoIFxSlaflutpe4eIJ1y3Ki/vo7LWZ3ltONpBwXDxy7iRxSlpSB3zTmtSxbCFeZHKcZ+
         j/E+4tnvzE+jMF8MxOCdU22naNdR3ccpdsB68Tb+ImKq28mj2pRgLmeOesagR5tf7zIk
         dyJbJq5fe0yjsW0Sq85s8C3++Mo+tdsGHck8EXY8DM2pe2ygAALhHKrjX/1oyY1DJrrb
         Yx1Q==
X-Forwarded-Encrypted: i=1; AL+hErHKJuopxF36EH9D2RsNlCGi/YcciitSjxP9Eft7NyUL5N+wgll1CX3pCB5lKJJsGm0Wk3U=@vger.kernel.org
X-Gm-Message-State: AB4q+uEQCMT/TUW3x4px+3NGT+x+rugdKCmPbWzjZBSVXIcE3FZGUyXM
	cxaeWH7ljZfBQtBTn3hpJktxRgQZczFBoWi5vsAfWBvhNRUxkpOi3wEu
X-Gm-Gg: AZFdTZfOBX97AaObpc/VshfvAs2oge93Fkju8TwuscaiVEowMraPD4wXXuBbqzLHqcY
	7SS/d3iAw6GYaxvGSTF9h03aN00DihoO/PcwG4daamluITpKDima6pz1qvSwX8gx7AenA5bRgtD
	nrONOD0RHialEDTxGPn7mgzbirXBuanigqe50gPcPqaHibOxUs/nu91j1gQXzMKGMLXcEYXvOHk
	n2N4dasVlngYogMjrj3evDCpiEGK4tHUj1lbXRDYwmnICqzznetn8vehaGIWCUF0oo28MDVYo+N
	KZCiuEa58UmbtDgjbJIJJLlTjF3jYmgs35QzLthcyKvDaP6aHMEpNn4CSIfRuBG5a+Utk1RlvYc
	C7+aY6pH8B1B6B2Q4pV+zG5CNQ9r1EK1lOTVwrJK+0Ipe3eEO1R+6wfjkcgDhiIFyV2yigxlH5r
	Eb9LEfPcFdSolLGF/NANxXNyDuCD/1JcVmCI9m+Izrn2Ld3PCi3n3LRNr4SNBv6pIMaZoas0j5p
	Go5+Sx5g0YflSPC2Aqh6/xUIiqvxNqjmeascDKjYunUzm+Rf2c/ztw5/Gb5m0RtThTt8uFeSapU
	81n/hoLWMqu9wi5BY9yLeyFWNl1e9dzvEko7vrfC2Nc6/BS7BPmVprA4je8u9bQZx78PC3N77IO
	/E88lHcUlx35cZRvmPEw6xXojmTu9kK8OOAHEHgJpJECFpJ7EwJEAmKXOC4nX1GqblZJZbpXffJ
	qxWO8cKH9L8/6De8xL+A==
X-Received: by 2002:a05:7023:d212:20b0:1b5:6e71:3f0b with SMTP id a92af1059eb24-1be982dae67mr570528c88.18.1797560227895;
        Thu, 17 Dec 2026 18:17:07 -0800 (PST)
Received: from localhost.localdomain ([38.114.108.154])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b784187b86sm21298690c88.3.2026.12.17.18.17.04
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 17 Dec 2026 18:17:07 -0800 (PST)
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
Subject: [PATCH net-next v3 4/8] xsk: group the Tx read-mostly members of xsk_buff_pool
Date: Fri, 18 Dec 2026 10:16:41 +0800
Message-ID: <20261218021645.7963-5-kerneljasonxing@gmail.com>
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
Acked-by: Magnus Karlsson <magnus.karlsson@intel.com>
Reviewed-by: Björn Töpel <bjorn@kernel.org>
---
 include/net/xsk_buff_pool.h | 16 ++++++++++------
 net/xdp/xsk.c               | 10 ++++++++++
 2 files changed, 20 insertions(+), 6 deletions(-)

diff --git a/include/net/xsk_buff_pool.h b/include/net/xsk_buff_pool.h
index baecd6e1fb8e..0c8a5b9eb89f 100644
--- a/include/net/xsk_buff_pool.h
+++ b/include/net/xsk_buff_pool.h
@@ -71,29 +71,33 @@ struct xsk_buff_pool {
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
 	u8 cached_rx_need_wakeup;
 	u8 cached_tx_need_wakeup;
-	bool tx_sw_csum;
 	/* Mutual exclusion of the completion ring in the SKB mode.
 	 * Protect: NAPI TX thread and sendmsg error paths in the SKB
 	 * destructor callback.
diff --git a/net/xdp/xsk.c b/net/xdp/xsk.c
index 665d7d588c9f..b2585b534c20 100644
--- a/net/xdp/xsk.c
+++ b/net/xdp/xsk.c
@@ -2346,6 +2346,16 @@ static void __init xsk_struct_check(void)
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

