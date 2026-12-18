Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797560239;
	b=dFBMQeHj/BzN4sa9FF7xoSiaEKlh8DywlYHcQbwt2Am04I3s+QzBc/YCpCQ+FV6WZjIZ
	 jVs4LNJFcJv4ZjKCtHAwtmcwxms3mINDY9WPL005o7SaWOGV9wYYin57CrSyU6TtO996x
	 OZC2pAInwivnuXW14RMbQ5pSByZXTGEDbK9a+Hf9pprPD9P5f89S5V7IvApvjvAbu00/C
	 Dxf8eLN+QYyPAGivCk88+h0Kh8WEKZGrC9O1KDl+9VCVmZ99a0wvLsI4dP1CRE/Omxxbw
	 pzJZTHdeGt9WrKvjrD3Ne/TdiNMP/RaqqzrJigs/KYQ9+okTElmGu12LYklT8ydlaPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797560239;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=iwIqMUfticCARsT1mZmtSA/3WrehpS5Vi2KmE7lR7/g=;
	b=YsLtkH6MlwPGp2GddtBVyCh+rpPksCqmnSAe6+B+kqEp0Wlq4zRTE+4x05TOEO99ppIQ
	 CKy9efs3eWpSrJedoORLSTa6S6J0xoA5nSVxz2vVVYf/UVDy1F39+Hmjn3XCxsRCg/Jfx
	 lLfidcqkcLohoXVNrWjVeMUDKEYnxGTavmPT6NbQF33G8B+fl6ArHDTh6TNz//jhEErqe
	 S81pKNbGCHFHMoOCLRj7aWKdjBjOF/4rVrJHxhTTBfbd6kUOezNyw+EfAdhycGWUUeAji
	 QfSAhSVIBbXpfPCPztYIMmm0Hk9fCwreY7IlsU2L7UbSRspFRHZztF5IG295HPQWbgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dU91eZdu;
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2A21606A336
	for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 02:17:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2A21606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dU91eZdu
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1b5d5f0ba39so1542648c88.0
        for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 18:17:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797560238; x=1798165038; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=iwIqMUfticCARsT1mZmtSA/3WrehpS5Vi2KmE7lR7/g=;
        b=dU91eZduNUG8yUg9+p5Hz08bETBHDasnaci97fHqyiqlRSIC/EOILI1b0fLzUef8Ww
         DTCqFUGpA1sVSIJCUO+dwxiEDiTruWRhwq31q5Jy1crt9hxVxeKf4vCa3FVw+U8wfBly
         uU4PUxe6i1uGD0deqm17wwY5ySR4dpHsim1gedoqZasvo+iKajqZQiFS7mQh7xqHzu5B
         WsqsKLvNgQAVsjZSZdOZpB98dHJrCRVzyafCuWYBZsoBg6FSv1IBpduZS3Uxv3bmG/oH
         2bXxtExa4nn9KKk/0DKnuiDKE9UJDv+N1HDFe9+Gs2Bc/GJP4k2l4et/snGTaB36ds/E
         5kdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797560238; x=1798165038;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iwIqMUfticCARsT1mZmtSA/3WrehpS5Vi2KmE7lR7/g=;
        b=EnjM1EUy3xJkkNVHXUN1Y5M2WL8B/i3R6UQq50KAJUuUoUdFmMDWLMtK1bOTJvtCEw
         jeDcHBlR6/nlW5lg51J94b1ksPkzy8KiJ5rmJvUb22df9Kr3IpJktME9aERz2yR/MFjG
         q5f88cll5YPSiH5gd2xQxp5v1E/uPwWPvo+NPRsAxygOzXJ71u5Ss3w+ZQav9F7ft4NC
         oOkSz4QexHnch9JzCWOxlXIJ4LXUzGIgPP9Pl77El8P+KJonOn15RE/NyMW3w30hbjrb
         CMjtcwoNGFKqgtquRZ3XwO0/4uNUFOnJYw2+bkyw5+zE+f2nab2XjeqmsjGH/BQfIid2
         KGxg==
X-Forwarded-Encrypted: i=1; AL+hErEbW469F41OJn6RkinZbvHLvrV9/9R4/svsTXHIoBobn8hq16GH4YDjg/yB7gSQ7WkH340=@vger.kernel.org
X-Gm-Message-State: AB4q+uH79mTUhfBcBipHeXq8p4BbXq0kD5+ZuhHmqVHwnIW2rQrjMZu3
	PV+FK/v0Bs2lKYvXXk1bShQ/NGg3ZI77AHFNTLP0SgarGcNpfHbz8pJ5WAXOWBOt
X-Gm-Gg: AZFdTZeG7YBPfAir+hz8BIcPKGfYGbFvYxk9GNzmFZ7y2/BpdiLCn+2V8QVcZGNmbw0
	ZNM1yS8g7ws9IVUBb4LySgaiknGhbaPz710PEmMs2o30xj3w3Twe461JE4pZheUO7qEpau/hhDo
	Q4YYDd5J/xHqS2rPXexi9CMKUMoJcZkk8ir6nZBvnlolrwCU03gt75nrYg+avXCgoQU4cWR/lLw
	99yC3D9s85QrfwarUsXhCwIayuqhxvgCRDpOseS9SNLcfT63nKzpglp9D9JKTuxiURI3pN0MCn7
	TxmPOzS03yoE5MLXYmTn/0c8F8dpDJ7RatP0Uj85ISAhPyeKCne90s7yraCiUCzUHILXqHYpDt5
	Qp2sCAhbRKgx/y8/gLBVoJS0JkuLSmw9JsLlxj1+sVDfatd4nF7OO5a5B31srjLWp6NX0EC9QJ3
	aL4IHwIBhuVdVdF3tLFew+GZd/9AN+BL8MUQTa5rP9fdBhj6ipoD91erTFWG/6r5CTHzIy+JG/+
	CrRZX+eqeeqIW+zyZWnJNPMjgJw/MjhFmj+lVl/IsyPTDWASr7x4tvyBjHnouTErUWs7pvfi3bx
	Cxxrkrw416W37pWU7xT/Xt8qVGI4E6D3RgVXi2krEgD94EVHAiqRvFm087VHqfb4d6OZYMp2Yvs
	NdDcaXobjf5Xs4TCbM27SFITRZ47Nx18OhOIQ5MdfdmtrCHdL0bHB0/jSTcMXMxZQie24suDbD0
	oLbwRtkVHPoHpd0vYokQ==
X-Received: by 2002:a05:701a:815f:20b0:1b5:4b48:b9ee with SMTP id a92af1059eb24-1bc09e4270dmr3483904c88.26.1797560237826;
        Thu, 17 Dec 2026 18:17:17 -0800 (PST)
Received: from localhost.localdomain ([38.114.108.154])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b784187b86sm21298690c88.3.2026.12.17.18.17.14
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 17 Dec 2026 18:17:17 -0800 (PST)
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
Subject: [PATCH net-next v3 7/8] xsk: put cq_prod_lock of xsk_buff_pool on its own cacheline
Date: Fri, 18 Dec 2026 10:16:44 +0800
Message-ID: <20261218021645.7963-8-kerneljasonxing@gmail.com>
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

In copy mode the skb destructor takes cq_prod_lock for every completed
packet.  Which CPU runs it is up to the driver: drivers that
skb_orphan() in ndo_start_xmit(), such as tun, loopback and virtio_net
without napi_tx, run it right in the sendmsg() thread; virtio_net with
napi_tx runs it from the sq NAPI or from virtnet_poll_cleantx() in the
rq NAPI; veth runs it when the peer consumes the skb, in a softirq
scheduled on the sending CPU. In none of these cases is it tied to
the Rx softirq of the bound queue.

The Rx softirq takes rx_lock and updates the free list for every
received packet, so the two must not share a line.  Nor can
cq_prod_lock join the zero-copy NAPI writers, next to
cached_tx_need_wakeup which sendmsg() reads on every call.

Give it a ____cacheline_aligned_in_smp line of its own.  It is not
made a group: there is nothing to group it with and no size to assert.

Signed-off-by: Jason Xing <kerneljasonxing@gmail.com>
Acked-by: Magnus Karlsson <magnus.karlsson@intel.com>
Reviewed-by: Björn Töpel <bjorn@kernel.org>
---
 include/net/xsk_buff_pool.h | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/include/net/xsk_buff_pool.h b/include/net/xsk_buff_pool.h
index e393ec631bb8..b176bafb0be0 100644
--- a/include/net/xsk_buff_pool.h
+++ b/include/net/xsk_buff_pool.h
@@ -100,6 +100,12 @@ struct xsk_buff_pool {
 	u8 cached_tx_need_wakeup;
 	__cacheline_group_end_aligned(xsk_pool_write_txrx);
 
+	/* Mutual exclusion of the completion ring in the SKB mode.
+	 * Protect: NAPI TX thread and sendmsg error paths in the SKB
+	 * destructor callback.
+	 */
+	spinlock_t cq_prod_lock ____cacheline_aligned_in_smp;
+
 	/* Members written on the data path. */
 	/* Protects generic receive in shared and non-shared umem mode. */
 	spinlock_t rx_lock ____cacheline_aligned_in_smp;
@@ -107,11 +113,6 @@ struct xsk_buff_pool {
 	struct list_head xskb_list;
 	u32 free_list_cnt;
 	u32 free_heads_cnt;
-	/* Mutual exclusion of the completion ring in the SKB mode.
-	 * Protect: NAPI TX thread and sendmsg error paths in the SKB
-	 * destructor callback.
-	 */
-	spinlock_t cq_prod_lock;
 	/* Own cache lines, as zero-copy multi-buffer Rx writes it per packet */
 	struct skb_shared_info sinfo ____cacheline_aligned_in_smp;
 	struct xdp_buff_xsk *free_heads[];
-- 
2.43.7

