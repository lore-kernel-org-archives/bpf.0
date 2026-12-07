Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796680202;
	b=BhPNFSF1jFublnuvFImSMlPA4cylrqkSAU7/kuR+fGKZtTZnkm9PV4MmP3ZE1y55yMtx
	 AaERWNkfY8Ck1h8Jr0gKRhszg3RT0TF+D2UdZd6ZjIPsHm3Z9pPZzJ2KUsfX/K9GQ+g+s
	 BO0kEkjnfDNcR2/WsBbDBBF04+p+vAopTy0j38iBPXBHGo6STvLMoKr8PrYYhOFFQKtj2
	 0zGLC7puQYhmMDE3KMdK5TsFFWsGJNmIWG1VwrVg51xpG/pCyGwW93nCG39ZdguoR4Fi5
	 6V+JA14moNOo7Xe6VJnD8JQhH4o7zesumjYxoNuPw2D/2AWJKq4dxvxhRRKdC1WdLeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796680202;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PLrM4WOzk5wm6WxSpNnXOsVHJ5uTZmQBWxIAN/Qgnrw=;
	b=PQ4IR+UTH1FygOSTiYusZq3SlzYqSbUIOvLSkMvRNs0OQElykjcS+vpLmkSEkIpuWqwF
	 KLSJQDcZymZm5E9NU30AFPaVwI6KM5QXuDKTKfcDkPuN18vY0NgDNlaDoNTlZm3ib+cu2
	 Jmc6TyD5IrZmAsFbiYsdpf5VnHMZQRMNxVBrrtxcb4CVwIljAbbAJoaqLAjZ1c2DctMBi
	 ULhKgBLFWNZ8piHBppt4z1crqhLhQSp23esz3vS/nWjyNlLhlMTtrNdVjzT8jAc4u9XlK
	 N91n7QwxquBEF/X1cF69Ecvyj/VYDb2SCg/qS9WhqB9nsojouOuD2LWArL1O95jhH+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KVotlyW2;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB966606A31C
	for <bpf@vger.kernel.org>; Mon,  7 Dec 2026 21:50:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB966606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KVotlyW2
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4a35a60499eso24381605e9.0
        for <bpf@vger.kernel.org>; Mon, 07 Dec 2026 13:50:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796680199; x=1797284999; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PLrM4WOzk5wm6WxSpNnXOsVHJ5uTZmQBWxIAN/Qgnrw=;
        b=KVotlyW2ePza1BjoneTndBkksZnDnNR0rdXzCsQe7WvCbHPgVuwhz7tTR4CrebAxCW
         0nK5L/SB7Jv9YSSm0ySwtleaT1dhBir4eR/tB0X4WYfgiowjjO1wH9b9jCdzqmGNll+g
         aqBXIHzi4aFvUI+yutSzlPQl9087Eje3XINwGNBL1H7fbBu3feUUFuU9EMoKCf+SnJ8A
         Mz2dUSVlmbqjEZsiUAJqlSdTaEZLyxEZAKZkDumo1YYRauZXMwmU/KYjyQgAJGKKSrvU
         POdhSrYV9bDJ9bjXKBzsHOcVkPEXrb6RWrDk0zimGMFMr/C4g9ZhXg/W9m1y+uhjpk0w
         PSqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796680199; x=1797284999;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PLrM4WOzk5wm6WxSpNnXOsVHJ5uTZmQBWxIAN/Qgnrw=;
        b=PN4EVfvsW6hnVitmoZbib0lK84eiXEAza1iLmLIHCTyNuSp+zGsdWsAxcEHXBnZEjq
         p7K4kYeuMbSdcJBwUPzlK9R0uB1EV7RjizkLuryf809VQkDKJjYZ9Qz9FF4nrk38XcaT
         zSLm9eCLeBlcKJpgkYSuNaTFc0rrJTSdWqBCNJmoHI88WEWtfdhtyRIoY4il5aRTy/JM
         asUeCtIxzr4aUqFYPXjkCAzo6gEw2+qfQk802L9oBxBvYaWk9lmMK+29C7A7HKct+ESl
         QaJgpCI1uF8ctM1MoEqaTmw4xDY0djltUh8GMYhiOIGyDmvLs8PIWjo4nNme8QDNczBG
         a4Mg==
X-Forwarded-Encrypted: i=1; AL+hErHjfnr4LplulIFmC4+KopO6orsaqzW6tRarsXFYEd11yIe4GdkQVfE/ccGiwjzDOlo4KoE=@vger.kernel.org
X-Gm-Message-State: APuU4Z9gWIWcQOY+4CEciqq7NwcaMXH2B1O+HF5+ZEJDMb3I2kIqjuaA
	RQBR6nGE/ZiHlT/VwZrNCEEiJnsD8h3EB+jSeBzb7Rnc4s4s8FFH9Air
X-Gm-Gg: AZFdTZeRUWIJbuxNWJvX9/3XYAxC3Q5qFceVNvk922fURbiQ9f7hn1qnIfJi31l6B5w
	O4jGlBtM8H83cWXw4nTpHImNK90NUhPuzZt7eCleZTmAKXYWjn8AtOPhLH76a+QGZxZlC9hE3G9
	t/HHqIBDc2FqrmrGDOtbWjDl6BT23zVgz1QnO6VEDWty75yov6twy9ghGEVnlRwyp0wG2a3ts+X
	WmVgGrLIA0+GgyD0gDYTQ2as1ToWomE0WSmESns40euPt01UvGa/MNUv6VR/NMia3x/tHGYp+CX
	h+RzhJ74jaZOTsULCjpv/IjGgkp806ZIAJoGyYIaaOXxKaaM9MjG3Pluor0uEne0EbfhQoG5Baj
	z5pSImUdyfRucOrjYjjFpd3nxfEjdYF7PHEPIorY9uLObefdbGtSVCqtRc9VT4/2bmRoYKHuKl0
	Dpx0y4bgf5I2pWcoft4Etlq78dhQlukAPRm+lEaeLKR16HNn5I6UPARKwhCM/eTmekWUCqhwy9D
	iUFtlqR3qEGXTt1G70aWREDlGBvGHj7Vo+kFzw5qn7OlEp61bRtUA0/L4TtZd0uVlcPUKvZsP0/
	5QFNth7J8Su8pc3POw00lahBrKeWVM6kiPEfklSjqdWLDg==
X-Received: by 2002:a05:600c:a0c:b0:4a5:1cf1:b7bd with SMTP id 5b1f17b1804b1-4bbeb8c97camr258414365e9.16.1796680198932;
        Mon, 07 Dec 2026 13:49:58 -0800 (PST)
Received: from turbo.teknoraver.net ([195.182.211.216])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06c51f77sm30631965e9.12.2026.12.07.13.49.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 13:49:58 -0800 (PST)
From: Matteo Croce <technoboy85@gmail.com>
To: Tony Nguyen <anthony.l.nguyen@intel.com>,
	Przemek Kitszel <przemyslaw.kitszel@intel.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	John Fastabend <john.fastabend@gmail.com>,
	Mohsin Bashir <mohsin.bashr@gmail.com>,
	"Nemo D'ACREMONT" <nemo.dacremont@dacremont.xyz>
Cc: netdev@vger.kernel.org,
	bpf@vger.kernel.org,
	intel-wired-lan@lists.osuosl.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net-next v5 5/6] e1000e: add XDP support
Date: Mon,  7 Dec 2026 22:49:43 +0100
Message-ID: <20261204204400.87468-6-technoboy85@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204204400.87468-1-technoboy85@gmail.com>
References: <20261204204400.87468-1-technoboy85@gmail.com>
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

Add support for XDP programs, with the XDP_PASS, XDP_DROP, XDP_ABORTED,
XDP_TX and XDP_REDIRECT actions, including frames spanning multiple
buffers.

The XDP program runs on the xdp_buff built by the Rx routine. When an
XDP program is attached or detached, the interface is reset, so that the
Rx buffers are reallocated with the headroom needed by XDP and mapped
bidirectionally.

As the hardware is always programmed for 2 KB buffers, with jumbo frames
enabled a frame can span multiple buffers, so XDP programs without frags
support are only allowed with an MTU up to 1500.

The device has a single Tx queue, which is shared with the regular
transmit path: XDP_TX frames are placed on it with the Tx queue lock
held, and the tail is updated once at the end of the NAPI poll. The
buffers are already mapped by the page_pool, and are returned to it on
Tx completion, which is skipped for XDP frames when polling with a zero
budget, as page_pool APIs can't be used from netpoll.

Signed-off-by: Matteo Croce <technoboy85@gmail.com>
---
 drivers/net/ethernet/intel/e1000e/e1000.h  |   9 +
 drivers/net/ethernet/intel/e1000e/netdev.c | 315 ++++++++++++++++++++-
 2 files changed, 319 insertions(+), 5 deletions(-)

diff --git a/drivers/net/ethernet/intel/e1000e/e1000.h b/drivers/net/ethernet/intel/e1000e/e1000.h
index 41c96edf1a9c..b11b0bb38d5e 100644
--- a/drivers/net/ethernet/intel/e1000e/e1000.h
+++ b/drivers/net/ethernet/intel/e1000e/e1000.h
@@ -126,18 +126,26 @@ enum e1000_boards {
 	board_pch_ptp
 };
 
+enum e1000_tx_buf_type {
+	E1000_TX_BUF_SKB = 0,
+	E1000_TX_BUF_XDP_TX,
+};
+
 /* wrappers around a pointer to a socket buffer,
  * so a DMA handle can be stored along with the buffer
  */
 struct e1000_buffer {
 	dma_addr_t dma;
 	struct sk_buff *skb;
+	/* XDP_TX buffer, returned to its page_pool on completion */
+	netmem_ref netmem;
 	unsigned long time_stamp;
 	u16 length;
 	u16 next_to_watch;
 	unsigned int segs;
 	unsigned int bytecount;
 	u16 mapped_as_page;
+	u8 type;
 };
 
 struct e1000_ring {
@@ -248,6 +256,7 @@ struct e1000_adapter {
 
 	/* Rx */
 	struct e1000_ring *rx_ring ____cacheline_aligned_in_smp;
+	struct bpf_prog *xdp_prog;
 
 	u32 rx_int_delay;
 	u32 rx_abs_int_delay;
diff --git a/drivers/net/ethernet/intel/e1000e/netdev.c b/drivers/net/ethernet/intel/e1000e/netdev.c
index 155dc8d32348..9926cd84ce21 100644
--- a/drivers/net/ethernet/intel/e1000e/netdev.c
+++ b/drivers/net/ethernet/intel/e1000e/netdev.c
@@ -664,6 +664,211 @@ static bool e1000_rx_populate_skb(struct sk_buff *skb,
 	return true;
 }
 
+/**
+ * e1000_xdp_tx_desc - fill a Tx descriptor for an XDP frame
+ * @tx_ring: Tx descriptor ring
+ * @i: index of the descriptor to fill
+ * @dma: DMA address of the buffer
+ * @len: length of the buffer
+ * @last: whether the buffer is the last one of the frame
+ **/
+static void e1000_xdp_tx_desc(struct e1000_ring *tx_ring, u32 i,
+			      dma_addr_t dma, u32 len, bool last)
+{
+	struct e1000_tx_desc *tx_desc = E1000_TX_DESC(*tx_ring, i);
+	u32 txd_lower = E1000_TXD_CMD_IFCS | len;
+
+	if (last)
+		txd_lower |= tx_ring->adapter->txd_cmd;
+
+	tx_desc->buffer_addr = cpu_to_le64(dma);
+	tx_desc->lower.data = cpu_to_le32(txd_lower);
+	tx_desc->upper.data = 0;
+}
+
+/**
+ * e1000_xdp_tx_buff - place an XDP_TX frame on the Tx ring
+ * @tx_ring: Tx descriptor ring
+ * @xdp: frame to transmit, made of buffers from the Rx page_pool
+ *
+ * Must be called with the Tx queue lock held, as the ring is shared with
+ * the regular transmit path. The buffers are already DMA mapped by the
+ * page_pool, and are returned to it on Tx completion.
+ *
+ * Return: true on success, false if there are not enough free descriptors.
+ **/
+static bool e1000_xdp_tx_buff(struct e1000_ring *tx_ring,
+			      const struct xdp_buff *xdp)
+{
+	struct device *dev = &tx_ring->adapter->pdev->dev;
+	const struct skb_shared_info *sinfo = NULL;
+	u32 i, first, last, nr_frags = 0, bytes = 0;
+	struct e1000_buffer *buffer_info;
+
+	if (unlikely(xdp_buff_has_frags(xdp))) {
+		sinfo = xdp_get_shared_info_from_buff(xdp);
+		nr_frags = sinfo->nr_frags;
+	}
+
+	if (unlikely(e1000_desc_unused(tx_ring) < nr_frags + 1))
+		return false;
+
+	first = tx_ring->next_to_use;
+	i = first;
+
+	for (u32 f = 0; f <= nr_frags; f++) {
+		netmem_ref netmem;
+		dma_addr_t dma;
+		u32 off, len;
+
+		if (!f) {
+			netmem = virt_to_netmem(xdp->data);
+			off = offset_in_page(xdp->data);
+			len = xdp->data_end - xdp->data;
+		} else {
+			const skb_frag_t *frag = &sinfo->frags[f - 1];
+
+			netmem = skb_frag_netmem(frag);
+			off = skb_frag_off(frag);
+			len = skb_frag_size(frag);
+		}
+
+		dma = page_pool_get_dma_addr_netmem(netmem) + off;
+		dma_sync_single_for_device(dev, dma, len, DMA_BIDIRECTIONAL);
+
+		buffer_info = &tx_ring->buffer_info[i];
+		buffer_info->type = E1000_TX_BUF_XDP_TX;
+		buffer_info->netmem = netmem;
+		buffer_info->time_stamp = jiffies;
+		buffer_info->next_to_watch = i;
+		buffer_info->segs = 0;
+		buffer_info->bytecount = 0;
+		bytes += len;
+
+		e1000_xdp_tx_desc(tx_ring, i, dma, len, f == nr_frags);
+
+		last = i;
+		if (unlikely(++i == tx_ring->count))
+			i = 0;
+	}
+
+	/* the frame is completed when its last descriptor is done */
+	tx_ring->buffer_info[first].next_to_watch = last;
+	tx_ring->buffer_info[last].segs = 1;
+	tx_ring->buffer_info[last].bytecount = bytes;
+
+	tx_ring->next_to_use = i;
+
+	return true;
+}
+
+/**
+ * e1000_xdp_ring_update_tail - notify the hardware about new XDP frames
+ * @tx_ring: Tx descriptor ring
+ *
+ * Must be called with the Tx queue lock held.
+ **/
+static void e1000_xdp_ring_update_tail(struct e1000_ring *tx_ring)
+{
+	/* Force memory writes to complete before letting h/w
+	 * know there are new descriptors to fetch.
+	 */
+	wmb();
+	if (tx_ring->adapter->flags2 & FLAG2_PCIM2PCI_ARBITER_WA)
+		e1000e_update_tdt_wa(tx_ring, tx_ring->next_to_use);
+	else
+		writel(tx_ring->next_to_use, tx_ring->tail);
+}
+
+/**
+ * e1000_xdp_xmit_back - transmit an XDP_TX frame
+ * @adapter: board private structure
+ * @xdp: frame to transmit
+ *
+ * Return: true on success, false if the frame must be dropped.
+ **/
+static bool e1000_xdp_xmit_back(struct e1000_adapter *adapter,
+				const struct xdp_buff *xdp)
+{
+	struct netdev_queue *nq = netdev_get_tx_queue(adapter->netdev, 0);
+	bool ret;
+
+	/* The Tx ring is shared with the regular transmit path */
+	__netif_tx_lock(nq, smp_processor_id());
+	txq_trans_cond_update(nq);
+	ret = e1000_xdp_tx_buff(adapter->tx_ring, xdp);
+	__netif_tx_unlock(nq);
+
+	return ret;
+}
+
+/**
+ * e1000_finalize_xdp - complete the XDP actions done in a NAPI poll
+ * @adapter: board private structure
+ * @act: mask of the XDP actions done
+ **/
+static void e1000_finalize_xdp(struct e1000_adapter *adapter, u32 act)
+{
+	if (act & LIBETH_XDP_REDIRECT)
+		xdp_do_flush();
+
+	if (act & LIBETH_XDP_TX) {
+		struct netdev_queue *nq;
+
+		nq = netdev_get_tx_queue(adapter->netdev, 0);
+		__netif_tx_lock(nq, smp_processor_id());
+		e1000_xdp_ring_update_tail(adapter->tx_ring);
+		__netif_tx_unlock(nq);
+	}
+}
+
+/**
+ * e1000_run_xdp - run the XDP program on a received frame
+ * @adapter: board private structure
+ * @xdp: received frame
+ * @prog: XDP program to run
+ *
+ * Return: LIBETH_XDP_PASS if the frame must be passed up the stack,
+ * otherwise the frame was consumed and the action done is returned.
+ **/
+static u32 e1000_run_xdp(struct e1000_adapter *adapter,
+			 struct libeth_xdp_buff *xdp, struct bpf_prog *prog)
+{
+	struct net_device *netdev = adapter->netdev;
+	u32 act;
+
+	act = bpf_prog_run_xdp(prog, &xdp->base);
+	switch (act) {
+	case XDP_PASS:
+		return LIBETH_XDP_PASS;
+	case XDP_TX:
+		if (unlikely(!e1000_xdp_xmit_back(adapter, &xdp->base)))
+			goto out_failure;
+
+		xdp->data = NULL;
+
+		return LIBETH_XDP_TX;
+	case XDP_REDIRECT:
+		if (unlikely(xdp_do_redirect(netdev, &xdp->base, prog)))
+			goto out_failure;
+
+		xdp->data = NULL;
+
+		return LIBETH_XDP_REDIRECT;
+	default:
+		bpf_warn_invalid_xdp_action(netdev, prog, act);
+		fallthrough;
+	case XDP_ABORTED:
+out_failure:
+		trace_xdp_exception(netdev, prog, act);
+		fallthrough;
+	case XDP_DROP:
+		libeth_xdp_return_buff(xdp);
+
+		return LIBETH_XDP_DROP;
+	}
+}
+
 /**
  * e1000_clean_rx_irq - Send received data up the network stack
  * @rx_ring: Rx descriptor ring
@@ -678,9 +883,12 @@ static int e1000_clean_rx_irq(struct e1000_ring *rx_ring, int budget)
 	struct net_device *netdev = adapter->netdev;
 	struct libeth_rq_napi_stats rs = { };
 	u32 ntc = rx_ring->next_to_clean;
-	u32 cleaned_count = 0;
+	u32 cleaned_count = 0, xdp_act = 0;
+	struct bpf_prog *xdp_prog;
 	bool strip_fcs;
 
+	xdp_prog = READ_ONCE(adapter->xdp_prog);
+
 	strip_fcs = !(adapter->flags2 & FLAG2_CRC_STRIPPING) &&
 		    !(netdev->features & NETIF_F_RXFCS);
 
@@ -710,10 +918,23 @@ static int e1000_clean_rx_irq(struct e1000_ring *rx_ring, int budget)
 
 		/* errors are only valid for DD + EOP descriptors */
 		if ((staterr & E1000_RXD_STAT_EOP) && likely(xdp->data)) {
+			u32 act = LIBETH_XDP_PASS;
+
 			if (unlikely((staterr & E1000_RXDEXT_ERR_FRAME_ERR_MASK) &&
-				     !(netdev->features & NETIF_F_RXALL)))
+				     !(netdev->features & NETIF_F_RXALL))) {
 				libeth_xdp_return_buff_slow(xdp);
-			else
+				act = LIBETH_XDP_DROP;
+			} else if (xdp_prog) {
+				len = xdp_get_buff_len(&xdp->base);
+				act = e1000_run_xdp(adapter, xdp, xdp_prog);
+				if (act != LIBETH_XDP_PASS) {
+					rs.packets++;
+					rs.bytes += len;
+					xdp_act |= act;
+				}
+			}
+
+			if (act == LIBETH_XDP_PASS)
 				libeth_xdp_run_pass(xdp, NULL, &adapter->napi,
 						    &rs, rx_desc, NULL,
 						    e1000_rx_populate_skb);
@@ -731,6 +952,9 @@ static int e1000_clean_rx_irq(struct e1000_ring *rx_ring, int budget)
 	rx_ring->next_to_clean = ntc;
 	libeth_xdp_save_buff(&rx_ring->xdp, xdp);
 
+	if (xdp_act)
+		e1000_finalize_xdp(adapter, xdp_act);
+
 	cleaned_count = e1000_desc_unused(rx_ring);
 	if (cleaned_count)
 		e1000_alloc_rx_buffers(rx_ring, cleaned_count);
@@ -763,6 +987,13 @@ static void e1000_put_txbuf(struct e1000_ring *tx_ring,
 			dev_consume_skb_any(buffer_info->skb);
 		buffer_info->skb = NULL;
 	}
+	if (buffer_info->type == E1000_TX_BUF_XDP_TX) {
+		netmem_ref netmem = buffer_info->netmem;
+
+		page_pool_put_full_netmem(netmem_get_pp(netmem), netmem, false);
+		buffer_info->netmem = 0;
+		buffer_info->type = E1000_TX_BUF_SKB;
+	}
 	buffer_info->time_stamp = 0;
 }
 
@@ -890,11 +1121,12 @@ static void e1000e_tx_hwtstamp_work(struct work_struct *work)
 /**
  * e1000_clean_tx_irq - Reclaim resources after transmit completes
  * @tx_ring: Tx descriptor ring
+ * @budget: NAPI budget, zero when called from netpoll
  *
  * the return value indicates whether actual cleaning was done, there
  * is no guarantee that everything was cleaned
  **/
-static bool e1000_clean_tx_irq(struct e1000_ring *tx_ring)
+static bool e1000_clean_tx_irq(struct e1000_ring *tx_ring, int budget)
 {
 	struct e1000_adapter *adapter = tx_ring->adapter;
 	struct net_device *netdev = adapter->netdev;
@@ -915,6 +1147,12 @@ static bool e1000_clean_tx_irq(struct e1000_ring *tx_ring)
 		bool cleaned = false;
 
 		dma_rmb();		/* read buffer_info after eop_desc */
+
+		/* XDP frames can't be freed without a NAPI budget */
+		if (unlikely(!budget &&
+			     tx_ring->buffer_info[i].type != E1000_TX_BUF_SKB))
+			break;
+
 		for (; !cleaned; count++) {
 			tx_desc = E1000_TX_DESC(*tx_ring, i);
 			buffer_info = &tx_ring->buffer_info[i];
@@ -1000,6 +1238,7 @@ static int e1000_rx_fq_create(struct e1000_ring *rx_ring)
 		.count		= rx_ring->count,
 		.type		= LIBETH_FQE_SHORT,
 		.truesize	= PAGE_SIZE,
+		.xdp		= !!READ_ONCE(adapter->xdp_prog),
 		.nid		= NUMA_NO_NODE,
 	};
 	u32 len;
@@ -1986,7 +2225,7 @@ static int e1000e_poll(struct napi_struct *napi, int budget)
 
 	adapter = netdev_priv(poll_dev);
 
-	tx_cleaned = e1000_clean_tx_irq(adapter->tx_ring);
+	tx_cleaned = e1000_clean_tx_irq(adapter->tx_ring, budget);
 
 	work_done = e1000_clean_rx_irq(adapter->rx_ring, budget);
 
@@ -5310,6 +5549,13 @@ static int e1000_change_mtu(struct net_device *netdev, int new_mtu)
 		return -EINVAL;
 	}
 
+	/* frames bigger than a buffer can't be handled by every XDP program */
+	if (new_mtu > ETH_DATA_LEN && adapter->xdp_prog &&
+	    !adapter->xdp_prog->aux->xdp_has_frags) {
+		e_err("Jumbo Frames not supported by the XDP program.\n");
+		return -EINVAL;
+	}
+
 	/* Jumbo frame workaround on 82579 and newer requires CRC be stripped */
 	if ((adapter->hw.mac.type >= e1000_pch2lan) &&
 	    !(adapter->flags2 & FLAG2_CRC_STRIPPING) &&
@@ -6575,6 +6821,60 @@ static int e1000_set_features(struct net_device *netdev,
 	return 1;
 }
 
+/**
+ * e1000_xdp_setup - attach or detach an XDP program
+ * @netdev: network interface device structure
+ * @bpf: XDP program setup structure
+ *
+ * Return: 0 on success, negative on failure
+ **/
+static int e1000_xdp_setup(struct net_device *netdev, struct netdev_bpf *bpf)
+{
+	struct e1000_adapter *adapter = netdev_priv(netdev);
+	struct bpf_prog *prog = bpf->prog, *old_prog;
+	bool running = netif_running(netdev);
+	bool need_reset;
+
+	/* with jumbo frames enabled, a frame can span multiple buffers */
+	if (prog && !prog->aux->xdp_has_frags && netdev->mtu > ETH_DATA_LEN) {
+		NL_SET_ERR_MSG_MOD(bpf->extack,
+				   "MTU too large for an XDP program without frags support");
+		return -EOPNOTSUPP;
+	}
+
+	/* the Rx buffers need to be reallocated with the XDP headroom */
+	need_reset = !!prog != !!adapter->xdp_prog;
+
+	if (need_reset && running) {
+		while (test_and_set_bit(__E1000_RESETTING, &adapter->state))
+			usleep_range(1000, 1100);
+		pm_runtime_get_sync(netdev->dev.parent);
+		e1000e_down(adapter, true);
+	}
+
+	old_prog = xchg(&adapter->xdp_prog, prog);
+	if (old_prog)
+		bpf_prog_put(old_prog);
+
+	if (need_reset && running) {
+		e1000e_up(adapter);
+		pm_runtime_put_sync(netdev->dev.parent);
+		clear_bit(__E1000_RESETTING, &adapter->state);
+	}
+
+	return 0;
+}
+
+static int e1000_xdp(struct net_device *netdev, struct netdev_bpf *xdp)
+{
+	switch (xdp->command) {
+	case XDP_SETUP_PROG:
+		return e1000_xdp_setup(netdev, xdp);
+	default:
+		return -EINVAL;
+	}
+}
+
 static const struct net_device_ops e1000e_netdev_ops = {
 	.ndo_open		= e1000e_open,
 	.ndo_stop		= e1000e_close,
@@ -6593,6 +6893,7 @@ static const struct net_device_ops e1000e_netdev_ops = {
 	.ndo_poll_controller	= e1000_netpoll,
 #endif
 	.ndo_set_features	= e1000_set_features,
+	.ndo_bpf		= e1000_xdp,
 	.ndo_fix_features	= e1000_fix_features,
 	.ndo_features_check	= passthru_features_check,
 	.ndo_hwtstamp_get	= e1000e_hwtstamp_get,
@@ -6808,6 +7109,10 @@ static int e1000_probe(struct pci_dev *pdev, const struct pci_device_id *ent)
 	netdev->features |= NETIF_F_HIGHDMA;
 	netdev->vlan_features |= NETIF_F_HIGHDMA;
 
+	xdp_set_features_flag(netdev, NETDEV_XDP_ACT_BASIC |
+			      NETDEV_XDP_ACT_REDIRECT |
+			      NETDEV_XDP_ACT_RX_SG);
+
 	/* MTU range: 68 - max_hw_frame_size */
 	netdev->min_mtu = ETH_MIN_MTU;
 	netdev->max_mtu = adapter->max_hw_frame_size -
-- 
2.56.1

