Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797560242;
	b=KwCSMovTTOJapYwzKOJRd8n6SAM37laUL8D3OKxqohvd/bT3ML5+laixqixZBNvK7mEJ
	 m4GQbI4ejDmUWDF6wrVOiS9zfavK3AxXk1mLrdWaLWTHZHk7Dtl4YyCxVU07buwQ20kze
	 bVarofUAM08Ppz+dAm8VRxFrkWEdLFUk1ruVdim3ZfoNffxO3S1RPeKR8bJe1Ld4dv62d
	 q19Wp132Q/5jLOpdKfM8bj7y13Gs/ZJo2e6Y0QozQlWHj9SV7A5ossWE24GY6OC+0dAk7
	 5VeF3EpX+wAYcKgvJwX++agfGAYHJVfcfyIn89V42yQ0ieCp0hMZFM9g1BZzlbnpyBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797560242;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=6elo+jH1rOx2jfyeiFAQIns4BQsJGqXromiPTx4OiXs=;
	b=p0g/jIUo5mKt08vURg6BRrwwgJSn4fI4QRyIMoulcCHw5TPSX5i2/glOwnyEjkIZtvJY
	 KSm9hURtEQdsh5SKA8Z9iXS3U+UUoSO5Pe8PjlVEPCDGLdfP8mbE9iDxmTeaLUKVhSZpu
	 jJQtX27VsMohXfLv9Oy2KIPc3e1nuAm0tsW4Iv0jCikv+lFY9sAydu1vVaWlgwxKbyOwt
	 XwyRqPa552d4XJ2wp6On94PN6HIjtgcf14CgifgXeSIw48Wb8wtUbOpdWMcmLADT+4tzq
	 JonzWTCv/cEO5K0qxkis5u4aObwUptuC8yz+ZVjcLNMYNh7T+OlSWH/cbmlmrOQbjxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hhl+zQa5;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18061606A32C
	for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 02:17:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18061606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hhl+zQa5
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-3282db206d3so3620142eec.0
        for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 18:17:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797560241; x=1798165041; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6elo+jH1rOx2jfyeiFAQIns4BQsJGqXromiPTx4OiXs=;
        b=Hhl+zQa5nNxEMOzuvD1O5JwqV/Rm8jfRRzLcfWCtIU74OKNgl8YoU3ECdWTjxuiY2N
         Vgtw88yHTuRAHc7X91e39WqVE1dLjtVQxulrP3b4W9WcRlv2UjZq3CQtDFQnKktSMoC2
         mya3+zwTiCt+gjBNlGxCXY7XDKkTAeMDCDGlQN8ThrsPzo5kyApc/PgrGcEi8gsLacFw
         9pA/RQ3auVwUm4EsHVUE1/xnnU417w7BGCoqpUDKgsSZsL9okw+lGNcLe7V0w/t+nkXO
         uyoBgnvH8Dy1QWLGvlkhH8sGIX6gg95WWpkZdlKbnqYuITopH7QDPnYg3pxrLyavtYGX
         aUTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797560241; x=1798165041;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6elo+jH1rOx2jfyeiFAQIns4BQsJGqXromiPTx4OiXs=;
        b=1RCQf9pxg6qptiehgSumXSPgTfuBaWXf+kMy2lJ0q95pF0AIH6x5xraXHP1a5HfSwB
         5V0YQNHLhcw/gFpwPwlrlUhEZL3WhTQkQfNmh44pQvnhacMPyYz5nCK0DE8GuQB2Ma/U
         i7L3t8ZGAOuoMKzx2UtxMF99v/bPnjd5XQj1J5GecVJudZMKyzZJCBwMDV4EjyZ5A0ey
         Yc4Ed9OvG1N1wUIX83m4+hNIyf3Msn+gzVJSjp6e4wPFDq7ezV8TyvQh/RFSLTJvZx54
         8beiznW5c+sYiBfhkjDycjSVWv8/LoRcMKnY3UyIlzL7ugk8Z08pK8qiMUWtD5WTivUN
         dS0w==
X-Forwarded-Encrypted: i=1; AL+hErEom0bCo+XCVImrG5KwgHyuBWwI2/xGXwIIB+L4GYo0cSAC/YgqM+bRSLijTm1oMP9AW8I=@vger.kernel.org
X-Gm-Message-State: AB4q+uFZx7iWx2/zv95gjnYHjxNAoKgbzKc8Q/3nUNL5ygF033z3L2IZ
	ovDMHTJhFZ5b8wUSvFEzxq8ijA+pKUvzMDPIV/lWordKyamuvSQSfj6w
X-Gm-Gg: AZFdTZegoM7czO7RwXVjGN3cAAiy25KcnaMfw7J7YTkQ7gmU7FdF5mz2XsfXuvkZpvc
	CGgMAZAsWAppW9FtMG403mLiXATQOLRSoA/jmyWG7UKBMeV/k6qGIsVv7/j6WMpdT4PDRnjZlE4
	0q7mpPF7zrUxXHph2cfan2VgsSGRzgdxcoaUB6apZmtW9rKLwA0pod6SubwmfhgyuHEGL/iADfi
	iGESPmeynptgpG5Aept8LX4kkq1HuhXsCTKWjqFlo0DMologlJIT2Vd9BzCKzwYJloyd5keTMkh
	1jhtDTsayScS70AqsfaZiIQmFFb/C2QLEtMG1gJ6mEoejCxecarD+u3Trymd6eSOk7EDIs+ReGs
	qOMpxCWPCL6L9J3Kwna0bu3jM4ZOX8WpPPnILuUoTmjeZk7jScZyuWMfo1LowUsttn1dZKVvEfB
	uH3cprI4assWsTmix+giacb1HdhopTO0fNo573LQxqiHnozAZgtrq7185RkBtnmWMtZWUKG/8cJ
	3HZnhN284irbIxqpm0N2CQiMDL+FxnyoJ5LRa8+jZ2SruJo8D+n76zMrF6sQMiaZSOOqeYFBURM
	pK6O+ZkFzm44zjDbjDeGESaz/K6lskV/EkqBW82HlFzNW6y6jKGmEDRgRlCKOsYTy1o6w0TYEOB
	X0Qco4zklL+lY5Msu08QAWtki5KuDme2Hun5jTOa73e8I8x3DP1vwxplNqaN0ehpuAfqrTqptgB
	9I9pzV2Louc5s6VivcgQ==
X-Received: by 2002:a05:7301:6783:b0:389:cbb7:257f with SMTP id 5a478bee46e88-38a72628b8emr4577404eec.26.1797560241100;
        Thu, 17 Dec 2026 18:17:21 -0800 (PST)
Received: from localhost.localdomain ([38.114.108.154])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b784187b86sm21298690c88.3.2026.12.17.18.17.18
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 17 Dec 2026 18:17:20 -0800 (PST)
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
Subject: [PATCH net-next v3 8/8] xsk: group the Rx read-write members of xsk_buff_pool
Date: Fri, 18 Dec 2026 10:16:45 +0800
Message-ID: <20261218021645.7963-9-kerneljasonxing@gmail.com>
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

The Rx path updates free_list, free_list_cnt and free_heads_cnt in
xp_alloc(), xp_alloc_batch() and xp_free(), and takes rx_lock in
generic receive.  xskb_list is updated by the same path when handling
multi-buffer packets, by xsk_buff_add_frag(), xsk_buff_free() and
xsk_rcv_zc(). Together they are the last unsorted members of the
data path section.

Mark them as the xsk_pool_write_rx group.  The two list heads go first
so that the 4 byte members pack behind them without holes.  sinfo, on
its own cache lines, and free_heads[] stay behind the group as they
have the same writer.

No size assertion is made for this group as rx_lock changes size with
the lock debugging configuration.

Signed-off-by: Jason Xing <kerneljasonxing@gmail.com>
Acked-by: Magnus Karlsson <magnus.karlsson@intel.com>
Reviewed-by: Björn Töpel <bjorn@kernel.org>
---
 include/net/xsk_buff_pool.h | 8 +++++---
 net/xdp/xsk.c               | 7 +++++++
 2 files changed, 12 insertions(+), 3 deletions(-)

diff --git a/include/net/xsk_buff_pool.h b/include/net/xsk_buff_pool.h
index b176bafb0be0..ebb13ba92ef7 100644
--- a/include/net/xsk_buff_pool.h
+++ b/include/net/xsk_buff_pool.h
@@ -106,13 +106,15 @@ struct xsk_buff_pool {
 	 */
 	spinlock_t cq_prod_lock ____cacheline_aligned_in_smp;
 
-	/* Members written on the data path. */
-	/* Protects generic receive in shared and non-shared umem mode. */
-	spinlock_t rx_lock ____cacheline_aligned_in_smp;
+	/* RX read-write hotpath cache lines */
+	__cacheline_group_begin_aligned(xsk_pool_write_rx);
 	struct list_head free_list;
 	struct list_head xskb_list;
+	/* Protects generic receive in shared and non-shared umem mode. */
+	spinlock_t rx_lock;
 	u32 free_list_cnt;
 	u32 free_heads_cnt;
+	__cacheline_group_end(xsk_pool_write_rx);
 	/* Own cache lines, as zero-copy multi-buffer Rx writes it per packet */
 	struct skb_shared_info sinfo ____cacheline_aligned_in_smp;
 	struct xdp_buff_xsk *free_heads[];
diff --git a/net/xdp/xsk.c b/net/xdp/xsk.c
index f5497e1e934b..f1a85c593000 100644
--- a/net/xdp/xsk.c
+++ b/net/xdp/xsk.c
@@ -2375,6 +2375,13 @@ static void __init xsk_struct_check(void)
 	CACHELINE_ASSERT_GROUP_MEMBER(struct xsk_buff_pool, xsk_pool_write_txrx,
 				      cached_tx_need_wakeup);
 	CACHELINE_ASSERT_GROUP_SIZE(struct xsk_buff_pool, xsk_pool_write_txrx, 16);
+
+	/* RX read-write hotpath cache lines */
+	CACHELINE_ASSERT_GROUP_MEMBER(struct xsk_buff_pool, xsk_pool_write_rx, free_list);
+	CACHELINE_ASSERT_GROUP_MEMBER(struct xsk_buff_pool, xsk_pool_write_rx, xskb_list);
+	CACHELINE_ASSERT_GROUP_MEMBER(struct xsk_buff_pool, xsk_pool_write_rx, rx_lock);
+	CACHELINE_ASSERT_GROUP_MEMBER(struct xsk_buff_pool, xsk_pool_write_rx, free_list_cnt);
+	CACHELINE_ASSERT_GROUP_MEMBER(struct xsk_buff_pool, xsk_pool_write_rx, free_heads_cnt);
 }
 
 static int __init xsk_init(void)
-- 
2.43.7

