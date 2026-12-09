Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796807415;
	b=Vm+k+kIoCvr0vTOL0GRaytZNuKG1gq2xZu11WCjqXFpn6GbNBEzHoy6Rir9VGSg4K9F6
	 KdWwjdte/fKiNOB0WrWSwDkFykTuZQelkh56TEi2RH5JrFciELbJoH1rCpSgfL9AjnSil
	 RZQN5bPfuIqoKKV5UUM73SOBDmhaFwJxhZWcowcjw6ZPSPH3dkHdgIXM8Q5UY3U+RmcjR
	 gKbRkIerT3Cexdyyo7zf6d+XMuMzu51zT8IfLaUqs4gXiMtcqoUM2GnbEraICcb2OsT0R
	 9rZCbqh5XttVPZBdqUK27pKQ6rCqNjpXjk0wYbwYag3n5OYjQAApumvkfQjFQaHSudQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796807415;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2mw8GRkDc8mb+jJPRwueTlh4PfBDt6RHlQPbkZPyDdQ=;
	b=1bKH3UDh7l/P3el3PyYJ050cK5UFkiXvF3LIGVYux+jxL4fCQIvyHRsRDpvmSo9/3c5D
	 iv98HYB8xe9JO4l77e2mnJmMUwcijb2PhZ0Cai5ZK58uO6lJrXU/wrBTkI5XyRXU+3xpj
	 kPl7xGTYLIvqTGymvlcLrPIkwsknIkDVDKzsFcCDBRdL57sG+rLVEZQDNQ6mIcp7mSH9h
	 /A0RXkPRgtJs/YgQADuwbBKEEQzxzj026osN6992cESXdsf97P+9piIMI/Re1DT+td+9w
	 m1IIZ1DgPj0VK2AGT6axVu5Sd8ytchkADsB/NlcdUyp2KYRE5nd0mHsTtYOiRFLLjrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I9RGXQkz;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80EF6606A33F
	for <bpf@vger.kernel.org>; Wed,  9 Dec 2026 09:10:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80EF6606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I9RGXQkz
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-389b2887035so782465eec.1
        for <bpf@vger.kernel.org>; Wed, 09 Dec 2026 01:10:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796807414; x=1797412214; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2mw8GRkDc8mb+jJPRwueTlh4PfBDt6RHlQPbkZPyDdQ=;
        b=I9RGXQkzCF8bN5LY3pDmRr+rXH0Ipv/kwRFNrlhOd0l6vYhheG85MXmCDOqKdp+Vtk
         Fwf8oUyGd5lURw/9eQ5yn/YmQZySVYEVnvcjPw21fpKIn60syEspuf7o8Cj+u6dhc9cy
         ISlRUxP2EmyJ4vAvixdNAF3YJtAsnj0/XROpXvieE7xxqQY+B0TkDAlbHUdrzjouajQh
         IXJA4S7AVHsC+5cmtfXw8z8t1UMkwjkpfSHd1d85IiYNiWghknpzpqVvsiEw/XAdSjEM
         4GCCnLSbr3W1a8ziZfuFIFI5GtG9Zy56sDMDZquYZ0zW/SriwlOkvg3qPLga9VgdlBAv
         lcaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796807414; x=1797412214;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2mw8GRkDc8mb+jJPRwueTlh4PfBDt6RHlQPbkZPyDdQ=;
        b=T5il9LKQwbT9wdbFJkDUxug1ve+eFsfSThvLyybJUoLd6WPSG1fdyCBABVio+/aQfZ
         IMKLi+KVHgWygfZ0lLDsLPfVTOYaYp9hDwvJZmQgrR7YDdy1R+R4t6cZq4GWH0qaAgVh
         O1yfeIHlm3oNPZU94yfU6bR469N+9n8Y1q9wqRwRfd61O50kkbgSGnQ+iXhamHmw8Q7L
         YOCwMIFU0v2CVfB2PBIIu3lRnTEx6a5lqUrcsE9Cg8TxMOhF+upsT1aQfKJIDhquZHdz
         Oy26OciCXJjfVSitJuANWpMmSsdXEGM8ZZvVSpLBq4KRmds4UQG7TOMEPd0Ln3xRCiy3
         pfUw==
X-Forwarded-Encrypted: i=1; AL+hErEKHpJ/TyGHGC8JDrynTgZGE4Wh1qWQMzvYSxBCX21Kvi3fNoef4NQwt3m3M7omuXtHi1c=@vger.kernel.org
X-Gm-Message-State: AB4q+uG/qgRINBMiWDhJvdy+tvae81gpl4FHdmQd7YN5NuRYV5CJ0SQO
	i0Opo+OsWvZijIDT29YNvKqzSy3PEvR+eWcdrPIuthJLGaKieoGmy0Mv
X-Gm-Gg: AZFdTZcRO+GyXds309+g5v031T+eE41v+r/AMHdiMINs1VTt9OpZnWmvmJJF6CrA2lr
	Dh3MyfddtGeTVqYPhOmcFArOJZ4mOj05GqYVF5Q1k7/+DDHe7NzZChIODm4LqLKWN5IxkdzZqya
	TlsQwKpkqCZD0hpHYhUxiISl20dDH/G+/8qf1EgJsYrd17B1b6nyFxdwcTBRn618eBKpBwHPq1n
	3hZp037W8ddeAuBJpN49Na0dFNUHy98pgemvV0q2ItjST7wh+ggeCGAw4Bm3IwjCxN2VEP3/iGe
	IAQCrgaHEd7HPPYb+h3xKB3RpwnnrhQS+pQmELheBxF1u29CnWUuALznFLJd3pqxcku3WwsMmtD
	T9HrWz/5mc6KoBNnS4jprwN57bNi2S/rcUT0keYwCVKnMXUzYHKQuN3+0EXd3F4n+NeSP2SRU0j
	mcMXaw1Qk3/WIcEl4QUmExxZfYaaTUepSyeZN4xX39P3Ia63jZAo2qIOW+u032LOaXilgd0VIaO
	+ejDx1m5Z93TTqie9wgDVcIzGE5hM/hsyDGN+7KGDqG8AgBDFYbhkMm5Vwtwry6VhFU5BQz29eo
	sRIpBUXln10+/HApqArzj02oLMdhWcrRfrDsMxWrK8RVyw4JHiKaQDm4TJIJxwmkLfbE3KtVgxL
	5AcqjQMOYEufw2eLZK8dn04OoBkX0+cXBcELwb0GrBuDrF+VKhD6qHDLbgmVgQnVgbfPfZ9X1Cg
	==
X-Received: by 2002:a05:693c:69dc:b0:386:a70b:75dc with SMTP id 5a478bee46e88-389bc54f4abmr2113766eec.11.1796807413671;
        Wed, 09 Dec 2026 01:10:13 -0800 (PST)
Received: from localhost.localdomain ([38.114.108.154])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befe690csm5812060eec.28.2026.12.09.01.10.10
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 09 Dec 2026 01:10:13 -0800 (PST)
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
Subject: [PATCH net-next 8/8] xsk: group the Rx read-write members of xsk_buff_pool
Date: Wed,  9 Dec 2026 17:09:33 +0800
Message-ID: <20261209090933.58563-9-kerneljasonxing@gmail.com>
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

