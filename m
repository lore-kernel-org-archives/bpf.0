Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797560223;
	b=q+7JBo4thKIC2SQh04SkhBHzyzJ7WIEt1wxXIPj2BrtQkSVNHX3g4u/e4PCbL+JO8p62
	 QjN1MHs5NtC0L0N0gybnSKK6Ae6WVqjwOG8ZAKDFrriPKatIlMiMbnOE9WgbUtFe71kxP
	 WyoFZak2TQvSpdEllHd/ePTwBIa8An/Qf333EaM8FifuULXiPuAFFm2cZ/NuyJt5BsPni
	 3cG3zxBQ0xLxe5M2V3WblCWKSKaNV6tekBLT/LQNlEzfyqk5IB5Zi6VT88U30+Oy7VTbh
	 btXz5gAdxfXkIMR2leN05jxNH5oQOzPUaMN4O0ZNEEeX7qGGD8SIw/2LjwsbliIvevA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797560223;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=UJhxZR+TAFqbvg7MDLnnxUSdSXyv3RR6jytr+e5BhkM=;
	b=sniJOaItpTxGGhgn8fe9gifHi+gnCWOsGzUP7C8dF35sSOYASJC2u5hd7ah1FedwZzJf
	 xuCrayx3nddVRtXSdT81OvA7cN6Qccyxn+B6Sg+jkpuQ8Uk04FQmizWaLlsvAcBYVxrCe
	 o0EM93sc9z6EMRNzjo8ijs9qaUo3jJPigsuQYSpOLghJerZ7YYKr//NDW88aNk8Mpb0uC
	 KKbnJ375Wd2lHxgBSFKt9bvRVrf+5enMOShERE9lgYVxRtZ7/4qEH2O40FmYzEkbPEXYb
	 wvC1j5BPgKt8i267y+ov3cpCMiX7TXuYBEwrkCuA1eONl9qJE77tQwlAkhTPD/FSNyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TScVqo7U;
	arc=none smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53869606A32D
	for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 02:17:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53869606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TScVqo7U
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1b5ffcf160dso1271030c88.1
        for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 18:17:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797560221; x=1798165021; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=UJhxZR+TAFqbvg7MDLnnxUSdSXyv3RR6jytr+e5BhkM=;
        b=TScVqo7UOoHSPCJunxzLuO3eTWnx0lJG5zMnaZg0zmtd/kAZeFQOtAc49VQaLndqYw
         oD5QA8FAmyTqUpwcTcYorC+2NROS9CFn1SJS6HPhEpyu3DJRJQdhlGyRqhdDRUlJa2qg
         zsvQ9rjQJrAfLJ29Uhb1NxgRC5y9DezsO3Wda2iO8J7+rV/wk2/Fd3IW2h1u82RdMeES
         nA+03N4VMQ8gubHvCE6Cr3Czb3FGtaWCKU+5p4XSbKeZYnon7Oljut/4LOJRD5ifhr1Q
         mkeRLiiCjZr8fqem9h0r/8FNpAa3qHhImL+FqpGqr7/4bhP9jJTe49kX+2l/fjFFlo2d
         me+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797560221; x=1798165021;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UJhxZR+TAFqbvg7MDLnnxUSdSXyv3RR6jytr+e5BhkM=;
        b=HBotjbub0Tp6EzMxT5Wz+QZDFWJyOHEOjmsf8JwBvQ0zNFfHCr49TsTrDzRsmrpnEQ
         5xgLex0VIKz56DBJli0HwrFP0zY0xWQe9/MaVUr8wtataH6OfqsrTL/zjTvSszlKwzxY
         6TMGYfuVWDQM0RkyWlx1ALowbtawhdZREgVjSqOvktMNL/F+4fSBr9ziTVfH/bWpGNI1
         2dwlVaDDcgeERPHeFZMsfGkrxxI/e7CUGdqKYrfJhowoHA0fiWjZMpwONQTxnW/74oEk
         S6HNR4+8kGdnkwl0L3l8VK34FH3Qm69Nbx0MeEUsei6uZleG520mHJGquO+UYT6Lbbi8
         Amvw==
X-Forwarded-Encrypted: i=1; AL+hErEVzychG3jnBywWzKQwhk4VPt2Au5XP3B0CKebMP6yQzR1saGlkP+R4z/E+z9x8/QX72N4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFVdlZIpcS179+tKc+h4XFCI+RdeFR1klRMLoDxAyUQbIh5IHdF
	Ctt2Dw3TE1OOiAlCL4WrdpBelqBRWf0ffOfcPpl7wjIG1R+CccJddizc
X-Gm-Gg: AZFdTZe1u5gRGp5ZC+d7MA4T90J5Upr19BamnViDH7dO+Sn+iFhpYpCYiPNkW5LiCMB
	pSXUaUF3JPtoY6FivjjrRMKDB8HFg+TLUVeeTGbA8VY5y3nfPZMbu1VZKAjo9OUr0cnvGQMJMFO
	l6C/dGELbyX1ODai26N8WkDYdz0jtcrbiysPJ3d0fwyZdprttKC8D29E7j9LVQUyrDW3MPC0wJU
	kdravbdysQiIPGwWkpdYEmiOiY6S3MZ6eE/BAW+A95uw7L2xLxLFOYMhfTf3dIsQzILsi2P5aQK
	j6f3NwEqiuB1m5w6c8tuJy0815yVtRJrmUkUSrRx6/gs7/QYp9QMAZEirxVveEK8BaBgOfP1vay
	B5XjpcBwfgNniRs0W28XC1VS7xxI4VA+lr+LOne4FjSk8tn5yNsD3jQOBgkD9og63rjL/WzT+uU
	l4pdpd1vqYtjd/SozLWCbgY2il7j2gVyB8XClaFehyrZdHY56mTeXON0uHOzUgWhs2N9p0j/PgP
	aABw+kIHj4mhDhdng4kQuTnUUSghx1hFxkaq0PehOpgrQp2d92pzllwHafGaW/YakoMHA0Bmr6a
	2H/bgfy4J1P53pSLbQHcgg8bKRXIwpH8wNMCBg0d3K++dYeToI3n/QN7SvyZaBmDecctRsPsl0W
	8qyVNjbzgxlnAcZvsD8UlaGdZli0Q7tglz+CguSRa06tGSknQ+68c+2a/DsNwPZV039vbK2sk/8
	WpWWZB31CM3sulbCKywA==
X-Received: by 2002:a05:701a:cc61:10b0:1ba:9ee4:113f with SMTP id a92af1059eb24-1bc0b0a866fmr3566864c88.19.1797560221256;
        Thu, 17 Dec 2026 18:17:01 -0800 (PST)
Received: from localhost.localdomain ([38.114.108.154])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b784187b86sm21298690c88.3.2026.12.17.18.16.58
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 17 Dec 2026 18:17:00 -0800 (PST)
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
Subject: [PATCH net-next v3 2/8] xsk: group control path only members of xsk_buff_pool together
Date: Fri, 18 Dec 2026 10:16:39 +0800
Message-ID: <20261218021645.7963-3-kerneljasonxing@gmail.com>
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
5. free_list: updated per buffer by xp_alloc()/xp_free()
6. xskb_list: updated per buffer by xsk_buff_add_frag()/xsk_buff_free()

Now, we have a clear map of what the control path only group is.

Signed-off-by: Jason Xing <kerneljasonxing@gmail.com>
Acked-by: Magnus Karlsson <magnus.karlsson@intel.com>
Reviewed-by: Björn Töpel <bjorn@kernel.org>
---
 include/net/xsk_buff_pool.h | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/include/net/xsk_buff_pool.h b/include/net/xsk_buff_pool.h
index c27fb62f8687..172282bc19e2 100644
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

