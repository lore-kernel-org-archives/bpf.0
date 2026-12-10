Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796946530;
	b=gOY/fPkADmXwYF+vS+ujv8LS2OCxFX4sCmlCQ5WqRlvvLpEYBie0RxbGZlEfL3uqGVjY
	 uaR7X5mfmDwg0DhnUt7yvf55yeMPT9pI4vGlu5d/D5bq43Vyh/tlC0VKHxO04kz4EnydX
	 sYEno5KUvmAkO0wwPf4F4SrBlJ6NhkfDZiUNx6uqCRTsxErYPR+SRZPcVnZbkdgxHiGWA
	 tJiP/Dw/X67yIPVp4Q4J2apXbvLRW7snom/hfLut6nelB058OoIwrd4t7n/Coq4oYeG39
	 niaR6ma3GoA6lCc2Q327W96R7yZC6duKW5yUKVsZkfpYmwuxtfJLoa2GxaLaeT9Hm+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796946530;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=9+3IlzpnNx8FQk4bBgwsyHGRYVuj5xSMuaZ+BtJO7Y0=;
	b=nSUQtfq3gxkQR3YkV+7JlbuCFhuSoqncIjIgFBFtxxA7fv5O9UpY2Imap44Fj+85Yd8h
	 gCP2P3rldapOsjmjUQKLMfLiFWFmHita/QL2qp/RG5LLZe2WHz+6PrXlKWiLKOadlTIBR
	 zfM7zOv8ekfTcko5Y3vR4hyzf+5by6RcZ1tE3tmrNg94KH48QFqbm8h1+w64fYH7kD3xF
	 rDI+LtfVm/xAkYMb3d6/d2o5rOElXH2ZRhb6qlAnegix/PUvjabsXGPttF153fkalgQBK
	 jS4HAUJ1dPqaeOQQM9iwV1/N62ZV/HE1YG4zfHtV/ilVZFX626Qj83dHuNgA+5a66nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RhPG0qm0;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9C02606A68B
	for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 23:48:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9C02606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RhPG0qm0
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f11330e550so1628235ad.0
        for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 15:48:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796946529; x=1797551329; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9+3IlzpnNx8FQk4bBgwsyHGRYVuj5xSMuaZ+BtJO7Y0=;
        b=RhPG0qm0rVvw9/5wJb89KeFFXBHSUlJ0bBfKXROmOPSnxc1GYfHsNUeJPezKzfppc6
         VA6Wbwa+5VvBnF9rPlhvCMhMZMrgCjq+eBBv63y6nHFDofLDAXblFozPU+Qy5vgLlNiu
         vOJqGTKlSxbZWzg/tNVHnFb50QtaxfysBMWtlWTrTTXzmDP3u9KksYmDS7YfBPlYj2oN
         mLbHIp+7M2QwShFK+lc/aCB2nbZyIRhBThcKOI8gD12ouuhUvKPeQAyuBdTMYa9jw7vT
         5he2ajGe6BKy0+j2tqi+jkoYQKzENPJXT9kVdvyZpbJ0ksAULqOocsH8HDjh2DEKsSrS
         9vYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796946529; x=1797551329;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9+3IlzpnNx8FQk4bBgwsyHGRYVuj5xSMuaZ+BtJO7Y0=;
        b=ct+n3WZfDH6yYxAxUeqWMcWDE5SiD+Sg4Vrh5kFdOqtUvD8TziwJUWpXLwJzELR4FW
         KAJ3Uf/y6DGWWqk62xugaavuPVKsfMDvC//J/FzEMGwB93NvEs5rYPC5n0kRLK4nGk1R
         bn7BSejw9+lYxnKK9iA30G1aTGI/uQM6s8nZ1CnNdIUh2nY+ocRnL+ZEXyjd5F7gRkfp
         bMp0ZikiimBe+75xvn+qhU2SVqu6Z+IwLIBs1DMCg413yydcbyJ/lYwVuMdfz2R6zQ6C
         JsLHgg/udRfrPUkpmDDbBpKy4+kDaCeSdbgkvZsJgEyk/fB+20dqMSQd9F9bqrcQJZVx
         717w==
X-Forwarded-Encrypted: i=1; AL+hErHer2un8S7eo1zAqlnJmRv3pJoLHnpkrYYkOkBAebW0VtjRDWkYPGkPrlUOSVcu3eiB24M=@vger.kernel.org
X-Gm-Message-State: AB4q+uFzg94loR8gJ4HI3hGJddgwG4tshvObjtyE90wTSa4cFhKJD60y
	AoJyJ3SYxxBS3YgAx1+yL8Sld9g5utS9GwkIK9G6LcLfDlke+LiNJCWb
X-Gm-Gg: AZFdTZdmXuiUAc/Dv305MQQma8UuEPTI/X6xh7TaZ0TkU6WI64ZQ4176+yuOkrEPj9z
	w3H5tJohNN4Q7uPnxk1OoliynTpHQ/8XK/hes3+8N0xBcQMeR6APusUsOLZtfNtAfonnBcP2GIe
	gmYyDrWX13kicWKey8cP3qEBaIXv73QSOB38MfaFIYgcFc5Nrp66RIfXI8Xo1G2zhEkhEwSHdfL
	UBfPksomk6dnBcBGZFmK1UbynlKwVlhTdN1EbAQmsnHMme6RGFpieMzGzUzcrww2dcGxgva63Bw
	Ckh8HrNk3yiFs68vMNkl8kJLCU2qxuNOxZJA9qWKPAPKlOCIJFl4AGAlmyFX8060B2+1LAU8cRk
	z9chnpuEtDaTwb5+4Zv4/43euxLoQILk2rkbPGVpdlPKEZLp/d7XqlJBL1uuNi9pnsnKLuYpAcF
	xhAAwyoNZVS3IlavtEWqwyC3PnYQXIXOPAxyB6b8NnOsPsYyyKa3BmWYJRjQQkZ7UuXT9h1czln
	8t740uDUnIGKRXkknu61x27ufzGt96JHFGbmTSEqX5yWY++4CzlWlWyzNtH31fydEIfSbe+W2yK
	6CUpYF49lvM5zNsAiSX7cEzYneSFFAH///QIhzZSLC39u1KvYasVuavo3C/sBPxUGXcrXENMxT7
	gWB8fHVGysq01KWbm862XRX0BNWspD+0QtoHN8G3o1x3raPYE9SLHed/KJLoV
X-Received: by 2002:a17:903:166e:b0:2e9:4b65:369f with SMTP id d9443c01a7336-2f47bc531f5mr7828745ad.34.1796946529045;
        Thu, 10 Dec 2026 15:48:49 -0800 (PST)
Received: from bogon ([43.128.120.24])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9a44c6sm3031585ad.52.2026.12.10.15.48.41
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 10 Dec 2026 15:48:47 -0800 (PST)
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
Subject: [PATCH net-next v2 8/8] xsk: group the Rx read-write members of xsk_buff_pool
Date: Fri, 11 Dec 2026 07:47:43 +0800
Message-ID: <20261210234743.71506-9-kerneljasonxing@gmail.com>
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

The Rx path updates free_list, free_list_cnt and free_heads_cnt in
xp_alloc(), xp_alloc_batch() and xp_free(), and takes rx_lock in
generic receive.  xskb_list is updated by the same path when handling
multi-buffer packets, by xsk_buff_add_frag(), xsk_buff_free() and
xsk_rcv_zc(). Together they are the last unsorted members of the
data path section.

Mark them as the xsk_pool_write_rx group.  The two list heads go first
so that the 4 byte members pack behind them without holes.
free_heads[] has to stay the last member and follows the group without
padding as it has the same writer.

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
index 5e0dd5992209..a46ec6e1cb32 100644
--- a/include/net/xsk_buff_pool.h
+++ b/include/net/xsk_buff_pool.h
@@ -105,13 +105,15 @@ struct xsk_buff_pool {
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
 	struct xdp_buff_xsk *free_heads[];
 };
 
diff --git a/net/xdp/xsk.c b/net/xdp/xsk.c
index 5d67824d63b4..35664d58693e 100644
--- a/net/xdp/xsk.c
+++ b/net/xdp/xsk.c
@@ -2299,6 +2299,13 @@ static void __init xsk_struct_check(void)
 	CACHELINE_ASSERT_GROUP_MEMBER(struct xsk_buff_pool, xsk_pool_write_txrx,
 				      cached_need_wakeup);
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

