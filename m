Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796946491;
	b=Hfj9/61MlKHiI9FIckSqjNJm3S+pCvSwr0jYzulZ9hQUKzj2xhMQAD+n7MWyEv/QEHev
	 Pfbsnl3N++2iRFBt1FuojveDo5VS+wp4lp0BMji5Je9MqZCewgPh6lylLCcuqJjyz6HUH
	 7meE3O4X5TboFisyKVMciPvnnqQGN0O6BK5AZrzblg22/mDc6OLyw0JgQhPu1r3Tn/aAW
	 GFZTSc/l6zzn6EDxO4uK86bzRHFHNdAbt9cOKs5CCeH8fXTPZUjD7ztoJZzQmFfsXZOOY
	 OK/m2wjX6F+V90wgpV1vqWOt1tL/nkYZy3LHud4DNLVj4kdbXq+49IzAusQK+BTxlyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796946491;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=m3o4Xlo1PgW1GQ0xXfwHX7LaqD7gdUpsJ6SN5bCpzkk=;
	b=RizYXygtIeX/3IDHRPH3phujrmVbAWB9bJB75Qd6Uo6RbB+Fb03cWrVIB/63k5glGX19
	 flVAUaB7ti5JnIybdxVyITvCCanfpTqJyQ1JmBw0OMuCEmAKSYIVI6eINvShKce9N5RjD
	 SWdW4Io2IFcXVsYN604E+jt87oT7YGBToYBveWastf+KR+YVNwOtgHImDrF1h5Pjc9+QN
	 tSd0e/LgNgARc0FS9uAH60/UgK75rkIJcr0szDYJ6WCWCr0NIn7AOzDDlM4tqcMDiDb/A
	 Z3xAZ6x+VOnalhNjI+SU9sbiX62+Lx0XMfSt4miSzdbhjYu30Ud00hH6cTFseIfSlsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e5Z3CuN1;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CDFF606A31D
	for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 23:48:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1CDFF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e5Z3CuN1
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f03920c477so2172515ad.2
        for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 15:48:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796946489; x=1797551289; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=m3o4Xlo1PgW1GQ0xXfwHX7LaqD7gdUpsJ6SN5bCpzkk=;
        b=e5Z3CuN1urKeWkGiZIIz1LBU7+ejuxgG0JryaxNKwVmMfXQb4J8Pehv8R2HeW/+HHY
         PdZWxfp4BvFI1jcHA5SpvSHY1gKDDXOGwFcyD3+ymdz07OU5cY1840iBl4/DQMLtxBmz
         8JfJIrIAIux/onKYmPLks2kO74rMigfDgW3X+AeqQUusXvjW1HdLYiAx5kwQCQYWTJCX
         tHRqAcMBgfszBsOSlvXlSQ3YGI8kp1MKQxpT1kDlRaJ7y3gpt47BgBZLj87CxLgIfnOD
         LVCmlrTIgW4JG2WELeFJHrN0YajXtDrmWWM4BWZ96IjCi90zwYSLAZTp4wz64tmN1YJH
         mpkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796946489; x=1797551289;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=m3o4Xlo1PgW1GQ0xXfwHX7LaqD7gdUpsJ6SN5bCpzkk=;
        b=sP0gmXEjzzaPefrl7F8mpt1VDO8y15Vv5vWDaRPFla1F3DgvtdHQjwoj/NdI/Eo20k
         XICyWnMgzvZt1Q+vlAvsXh68ns76qYw3uaCvRHWMSFru2PrPt5EsJ6X2c9iGv1rMGQc3
         HjPeYTJFvdYP0D6C1RoMbHjc64yA3Ixl7YHruJaIjfENACl+0n1BaNJnjneY9VkOhXsV
         qJ+2UE5X+CrTCubVo/Mf7Wng95bOswa0P/pH5xcZtvCuGIzSFmJdxSwP2AhzOjm63hyA
         a6T/rHG8JiZi4RchEd8r8gBYeTFhJlrs9kNxOKlQAURnYh8L5Gld1aDIpEtK9R749HKU
         mc5w==
X-Forwarded-Encrypted: i=1; AL+hErGSFapCQvnF6FOsXjzK6gw0UVgoQbi308ehYsW8gcgGgoUNqwHYg/iHPfFDOHYPPTOpl5Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uEpl1vcpbCzx3Rf2cpuQzpfGeE/aDa+rQXsvrFVxjhlbndwM9l7
	CMFM1rTfBQBttGL63MJ9EFuEZKUmP8jJS2giLmJFHo9g42BUmN+1NycJ
X-Gm-Gg: AZFdTZe/8OazCynt+nprqtP6PSUSKObtASU5nr6CWS5nsBt6IGpDwErsRcYc1eH5sko
	FGyrfv6skwt4D2fw0eHvrNmwWcHZCC/FZ9vYuqQsbFTnB27bMfi3R8a3wZSL/ce2UKeg2WfMN30
	eOHnRqQj/q/kBWqkfhRw1Uf+IQsw4bYLJLSpzR4hLeOwDp6CW9IEfJRjUG1x2EShYVjeQHk4rJ2
	DhGjqjEuoMrlRU8tkPgctKgv91jvvgTZUKfjDyT+kxCx+pJ5rwuck8sMjfUjnmRDf0IbUuRsPGK
	mSiekpz9iFNJs8pifgrmPlepjGr4AhGGFL1k0eS4w/MZQjqoBh0e5gHaz45Ose8NGTMdYw2UPqT
	p2xDCDQsgbqT93N17GqVA7eNJbM2kMyPXxYCwHTuOH1t5qpjh3aAFXCTl23+xL9QNUM9/jx6rwz
	4WHRom5FoiOKbQ9CglBg/HQvc3hHnuVxbaFkejTY0/wYdP9EdRDUheiW4pPNwwjKppMIinRpMNp
	5ST+XPAwmIoxuh46sZE9/quVh42ZcTIJLCLedofttNismzZCmiDE+mfvIV+jLF3+MhbZSB0xWvi
	h1/vB2OQPziTBlOwzmNU1sFa2cZF2/EBUxqJGR++9Q2n11GhgGzyA9IoHQ4eK85Bgg4sQ+qRUbx
	XFuL7WCRv8d5Ohcd8b+WUbENBi5RbCpxrvCbYnn8=
X-Received: by 2002:a17:903:1ae5:b0:2ed:1cf0:4cda with SMTP id d9443c01a7336-2f47b587829mr8797475ad.8.1796946489384;
        Thu, 10 Dec 2026 15:48:09 -0800 (PST)
Received: from bogon ([43.128.120.24])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9a44c6sm3031585ad.52.2026.12.10.15.48.03
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 10 Dec 2026 15:48:07 -0800 (PST)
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
Subject: [PATCH net-next v2 2/8] xsk: group control path only members of xsk_buff_pool together
Date: Fri, 11 Dec 2026 07:47:37 +0800
Message-ID: <20261210234743.71506-3-kerneljasonxing@gmail.com>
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
index 9fe60f94c9f7..c5fccc8fc222 100644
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

