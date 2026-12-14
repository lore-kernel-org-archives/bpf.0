Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=52.26.1.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797289208;
	b=hJUkDTQ86LXEkk2WcAv9q9t25b38GWxu7MzJfTxbHCMNc2SrzAF2jG9tut0PO00RVgFe
	 rGEmkwuHWDLd0mdLWH+XtnM+uqCoqR07ohDCJjtXu0JHS1f/tMYjU8XZ2kouDETiLUIRW
	 i+7QWBcAIBf1bsQ1mNB1xYwjdlXjPrluNhXSjwUcJASgmZx/Dr1ZgwDLQsoDJlZzBuKlb
	 AB5qluBFnH2Xn9pV7kgTjw4QIJuAKNt3ihrcvoRqxsahy3l7WpJcyL+JtZwoITOIatkMf
	 wqgoHNCU84dTio4PeOo4yUlFcg2If32XUaboaExvVbcWFK3jDtjfiBUa8tFAE36GCSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797289208;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=thVWuILMrB7b9J7ckwUZKJNMNYCKMb97gxYfK7a4Gmw=;
	b=HJeHXMKFx27uYtjrOr0DB8zIoLc5bvfxYQ5YnALsnvO6kmTkFtuWz4Vyi+U6vZcXWRhs
	 lP6cCiGREShUI6vGVIIizj2MpLpSLjv4Ci14fWobPcDjBIEaVj1+3HZk9ugYiGqdiBhap
	 1cI+UtXzl1PqJDa/NCgVn9U9auMw8GyIT1ObHqacGWL2wPfva95kCh31tlNMPyuWggEff
	 xr1aNuOPzlj0VocBXu31877E89IuL0PoUvRYuzbzcr0GFHEZ/XlF374Prs2FMXkYYCeqS
	 yiGeNxkP7XWRhIulxJZRc1aUOYW7uhkeiOEg3pMz6Eafm1K+gUJSlCK7IKqWA6yDUpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=G9WNtFw4;
	arc=none smtp.remote-ip=52.26.1.71
Received: from pdx-out-006.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-006.esa.us-west-2.outbound.mail-perimeter.amazon.com [52.26.1.71])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A06B606A31D;
	Mon, 14 Dec 2026 23:00:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A06B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=G9WNtFw4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1797289208; x=1828825208;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=thVWuILMrB7b9J7ckwUZKJNMNYCKMb97gxYfK7a4Gmw=;
  b=G9WNtFw4diKAeImJ0I/cB/LU+KX8jDAUWZkIonagOUSbWsZ7kvLmZtJk
   W6QJKyyqSJbESgspqzFUjGvpJU41+Zk2YEp7o3XVAE7WG0BESvRXVKWaB
   BUYjUp6N7f8wsoOc3M3SulMihXQQQx5KGuztrjGUXuy0sNPpBKHO+GUTN
   c4tbSvYs84EBevIqLHtWHMddha3xGcpGPetL9XetEPg8RjCd+fxdU7qQX
   xKWIqYzsX8bwTjss3FxOSz0leUbxYj1TMC2jwKGv0rPy+OKUchoqT++ZB
   ryMqFe6bFH5IBv8Qe6pzs87H+xm5kA0iKlABo3gbELC4tRCQrX2761z3P
   w==;
X-CSE-ConnectionGUID: YtmgMFeBTWaN7clYsQKeCg==
X-CSE-MsgGUID: ozQI3oPEStmDmC34D1+17w==
X-IronPort-AV: E=Sophos;i="6.29,101,1794873600"; 
   d="scan'208";a="37021813"
Received: from ip-10-5-6-203.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.6.203])
  by internal-pdx-out-006.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 23:00:01 +0000
Received: from EX19MTAUWA001.ant.amazon.com [205.251.233.182:24034]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.58.158:2525] with esmtp (Farcaster)
 id cc28b404-be36-4867-8804-bf230f88db0f; Mon, 14 Dec 2026 23:00:00 +0000 (UTC)
X-Farcaster-Flow-ID: cc28b404-be36-4867-8804-bf230f88db0f
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWA001.ant.amazon.com (10.250.64.204) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Mon, 14 Dec 2026 23:00:00 +0000
Received: from dev-dsk-aarnahmd-2a-95203392.us-west-2.amazon.com
 (172.19.38.251) by EX19D001UWA001.ant.amazon.com (10.13.138.214) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57; Mon, 14 Dec 2026
 23:00:00 +0000
From: Aaron Ahmed <aarnahmd@amazon.com>
To: <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski
	<kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
CC: Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann
	<daniel@iogearbox.net>, Jesper Dangaard Brouer <hawk@kernel.org>, "John
 Fastabend" <john.fastabend@gmail.com>, Stanislav Fomichev <sdf@fomichev.me>,
	Simon Horman <horms@kernel.org>, Willem de Bruijn <willemb@google.com>,
	Alexander Lobakin <aleksander.lobakin@intel.com>, Maciej Fijalkowski
	<maciej.fijalkowski@intel.com>, Tony Nguyen <anthony.l.nguyen@intel.com>,
	Przemek Kitszel <przemyslaw.kitszel@intel.com>, Lorenz Brun
	<lorenz@monogon.tech>, <netdev@vger.kernel.org>, <bpf@vger.kernel.org>,
	<intel-wired-lan@lists.osuosl.org>, <linux-kernel@vger.kernel.org>
Subject: [PATCH net] xdp: make room for skb_shared_info in xdp_build_skb_from_zc()
Date: Mon, 14 Dec 2026 22:59:59 +0000
Message-ID: <20261214225959.31720-1-aarnahmd@amazon.com>
X-Mailer: git-send-email 2.47.3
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
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWC004.ant.amazon.com (10.13.139.246) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)

napi_build_skb() puts struct skb_shared_info at the tail of the buffer,
but xdp_build_skb_from_zc() sizes the buffer with xdp->frame_sz, which
only describes the XSk chunk and leaves no room for it. With a large
enough packet the copy overwrites the shared info with packet data.

This was hit on an Intel E810 (ice) with AF_XDP zero-copy, 2048 byte UMEM
chunks and MTU 1500, with the XDP program passing full-size TCP frames to
the stack:

Oops: general protection fault, probably for non-canonical address 0x36316e6f6d6d6f43: 0000 [#1] SMP NOPTI
RIP: 0010:skb_release_data+0x7d/0x120
Call Trace:
 <IRQ>
 sk_skb_reason_drop+0x4c/0x120
 ip_local_deliver_finish+0xdf/0x100
 ip_sublist_rcv_finish+0x80/0x90
 ip_sublist_rcv+0x19c/0x230
 ip_list_rcv+0x122/0x150
 __netif_receive_skb_list_core+0x295/0x2c0
 netif_receive_skb_list_internal+0x1c2/0x300
 ? ice_clean_rx_irq_zc+0x528/0x760 [ice]
 napi_complete_done+0x79/0x190
 ice_napi_poll+0xf7/0x290 [ice]
 __napi_poll+0x2a/0x1e0
 net_rx_action+0x131/0x2f0

Make sure the headroom, the copy and the shared info all fit, growing
the buffer if needed.

Fixes: 560d958c6c68 ("xsk: add generic XSk &xdp_buff -> skb conversion")
Reported-by: Lorenz Brun <lorenz@monogon.tech>
Closes: https://lore.kernel.org/all/20260512152658.2818805-1-lorenz@monogon.tech/
Cc: stable@vger.kernel.org
Signed-off-by: Aaron Ahmed <aarnahmd@amazon.com>
---
Tested on an Intel E810 with the ice driver, AF_XDP zero-copy, 2048 byte UMEM
chunks and MTU 1500: panics without this change, runs without a panic with it.

"xsk: respect tailroom for ZC setups" (1ee1605138fc) is already present and
does not cover this case, as it only reserves tailroom for multi-buffer pools.

 net/core/xdp.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/net/core/xdp.c b/net/core/xdp.c
index 1d679e8fd..dc421a61d 100644
--- a/net/core/xdp.c
+++ b/net/core/xdp.c
@@ -740,15 +740,22 @@ struct sk_buff *xdp_build_skb_from_zc(struct xdp_buff *xdp)
 {
 	const struct xdp_rxq_info *rxq = xdp->rxq;
 	u32 len = xdp->data_end - xdp->data_meta;
-	u32 truesize = xdp->frame_sz;
 	struct sk_buff *skb = NULL;
 	struct page_pool *pp;
+	u32 truesize;
 	int metalen;
 	void *data;
 
 	if (!IS_ENABLED(CONFIG_PAGE_POOL))
 		return NULL;
 
+	/* frame_sz leaves no room for skb_shared_info, make sure it fits */
+	truesize = max_t(u32, xdp->frame_sz,
+			 SKB_HEAD_ALIGN(xdp->data_meta - xdp->data_hard_start +
+					LARGEST_ALIGN(len)));
+	if (unlikely(truesize > PAGE_SIZE))
+		return NULL;
+
 	local_lock_nested_bh(&system_page_pool.bh_lock);
 	pp = this_cpu_read(system_page_pool.pool);
 	data = page_pool_dev_alloc_va(pp, &truesize);
-- 
2.50.1

