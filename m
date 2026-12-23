Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797986060;
	b=hd5gySGaq8d5sFNmeHipvlDFxjsajG57E12NB2mMkGdHKCW6QCY7SYEX1JKbmikiVsOy
	 ZXCNGUTia7sJ8gWTSiUouF4X6Fqukjf1t9MEabs9nSVzAhCK17tvqDn39A4tILOCq61ac
	 InpQHcSRQfCX8MUsoHm3TOqCZpbevMobTj3CfhWNFYLWF2tHnb0+XrET2ekhY6PUSqx53
	 xLNSXF0q829s7G7YAV01JHKcefs3KHtULw8HYV4XBSwzKxRbrlRsXGHAe0krerQAUx8oQ
	 XuxMrM5QabRlAZKqSaFWj4nDORd5FYCiDBKEzSNxTrRFK+l8ChMSScyR/r9nJs+i/eg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797986060;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=DIksOxsds/UZo6ixliIbqaGVW7byAO0JwMG4qnyfnGo=;
	b=iIOaO6nBwzBzj3E0QhtS/lq4lBH3Y1AZXUVStkijK1T2nq02KMYeQ1pD4VnVcbcgQJ0H
	 rLtUh9867rSGzhtJFkp2MbOT3N7b/Lfs8YW2bze3G9zb2C8T0UBen8V3+6Ix3Vy4T5Tbx
	 qZMVXfxJK/q8A5nX1qMmBFRI1bMhwh7xJW3Fc7gZWib2KGmdIzrliCuVcGYzT7nYeKgLa
	 gUAD8SjnBTeqbScKIt1EHLYhKtuGGUqcQj6nns9TdDXVYwYWxap2pz7I2rWHcPYYflf7H
	 E+bX6sRFXAbDUWTCg2CNc9gYgu40Z3HoxKTB22l4jMe/o/9ISNnspoy/5bkB/v0CfZg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EULxL0r3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17FA360A2603;
	Wed, 23 Dec 2026 00:34:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EULxL0r3
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797986059;
	b=W5YltajDX6pYg/7rLTQWN5fs/wtlPzn2+wjOvpYpzeckNIWR7HO7X5EFEQOoH6BplcOa
	 4Z/5rdsy6vglr4TFD449cxW3KjZL+p+ef4QM0dGTJaeFB1IyFC64zXuEb2CQaLZR9ZS5D
	 i/XYdNJxXiDRy97lRGIIdd++edUSSksooeVSh5uUzyz29um4mxDGMEZuJkUg5T+fK2b2+
	 WGHk+9TCwF9pvyGmp23sS/Fgs0SNTiKX1X2EDszC7Ts8kE3bn+83omhL8RR+BHJ9yI0PC
	 2jhBXkXu7jV8whHPpCn0Bc2D5rhsbKQoLYM8UQxVMwYhIOFCMkeFaA4PpycBkoyM1Gg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797986059;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=DIksOxsds/UZo6ixliIbqaGVW7byAO0JwMG4qnyfnGo=;
	b=b9hrzvHKcNlf5ROVUYQPujZPVrEfLGRRQmFOB6K6CEjSu6i1Guc576LxN03WbQJSs4Db
	 9h96avfB5uN20WszjHh0LFnwkKt9b+4zrxieLcTE9XFHGrCC4EJxo8sCbFm0ZP9girUB3
	 mortAB1aj1TTR8BrXM7tmqTFUY+zXdNea2uSNkdP7tQaxFPBxpAzq/XAJSHXBq0qVobrL
	 9kDEzgCc6H/8Y3+nyWUOUsRajyly6SQcWc+LsRfixjqPP4ZfWaLfFwHEItWaKZHJMAcXt
	 r8xv03T7V3YPyMdmfev8h2mcPPm9ppDi/XKS0YjgqPSksIkpLDW6Kt0Za0GnHbEkcjg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 06A911F000E7;
	Wed, 23 Dec 2026 00:34:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797986059;
	bh=DIksOxsds/UZo6ixliIbqaGVW7byAO0JwMG4qnyfnGo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=EULxL0r3PbSWLzqSTvD6qph+RvWLgWW6NkDeN5kgAmkesUzgKuVbu+BnwUyat71iE
	 iQmp+CRvGdfaA9c7u+tdzUn+dkwUWxsRzyFxLybniG3t2kGM1z+4PMT4eP4Vpg+I9X
	 dIAbBH0sqhD6jOYFiK/MkY2dZKN3PE9K+b5XrZfjaLxBv9mlSi2KYasorilBl0A8Qt
	 +oxRXI9qYYnh8DBV7L50JZm9ewDk4phQkqJA1x0+R+xZ1DPtNGM2eVQr/fxsIf4jFF
	 gjsBFL7e+gNgXoIeKZAAkbzQR3tBJDvFX6mmjaKb1uqLADeZ/TV1NAIMSjn3CGIIen
	 GjFjIblCmCLQA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 57E8F56C92;
	Wed, 23 Dec 2026 00:34:18 +0000 (UTC)
From: Gleb Pesin via B4 Relay <devnull+dormancygrace.gmail.com@kernel.org>
Date: Wed, 23 Dec 2026 00:34:17 +0000
Subject: [PATCH net v3 8/8] net: ethernet: mtk_eth_soc: gate TX on per-MAC
 DMA ownership
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261223-mtk-eth-resource-fixes-v3-8-1d01af3e6104@gmail.com>
References: <20261223-mtk-eth-resource-fixes-v3-0-1d01af3e6104@gmail.com>
In-Reply-To: <20261223-mtk-eth-resource-fixes-v3-0-1d01af3e6104@gmail.com>
To: Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Russell King <linux@armlinux.org.uk>, Alexei Starovoitov <ast@kernel.org>, 
 Daniel Borkmann <daniel@iogearbox.net>, 
 Jesper Dangaard Brouer <hawk@kernel.org>, 
 John Fastabend <john.fastabend@gmail.com>, 
 Stanislav Fomichev <sdf@fomichev.me>, Sean Wang <sean.wang@mediatek.com>
Cc: Frank Wunderlich <frank-w@public-files.de>, 
 =?utf-8?q?Ar=C4=B1n=C3=A7_=C3=9CNAL?= <arinc.unal@arinc9.com>, 
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 John Crispin <john@phrozen.org>, Michael Lee <igvtee@gmail.com>, 
 Stefan Roese <sr@denx.de>, bpf@vger.kernel.org, 
 Piotr Kubik <piotr@kubik.pl>, Gleb Pesin <dormancygrace@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797986055; l=6030;
 i=dormancygrace@gmail.com; s=netdev; h=from:subject:message-id;
 bh=WUFugzGSU5BafqyLvZrGLhmHzi4gtPvTskE9TtrvzHg=;
 b=c8YYZuG8zrUu9Wer2HeVZxIP+LRbT62sLfOfjoRsCmQt3z+N6/0KwJGTRXUK0m1RtIpz4oZsJ
 /+O3ZOC4Nl0AbReW7RZEaMhrn/mdIRkm3gRAJ+ghvbPAq0D7W+CKU/u
X-Developer-Key: i=dormancygrace@gmail.com; a=ed25519;
 pk=A9dcnfxBrYDlj5dPQTucdRt6lwNSvfpq1s18faLUrSk=
X-Endpoint-Received: by B4 Relay for dormancygrace@gmail.com/netdev with
 auth_id=1799
X-Original-From: Gleb Pesin <dormancygrace@gmail.com>
Reply-To: dormancygrace@gmail.com
Content-Transfer-Encoding: 7bit

From: Gleb Pesin <dormancygrace@gmail.com>

A reset can stop one MAC while another still owns the shared DMA
rings. If the stopped MAC fails to reopen, mtk_poll_tx() can wake
its queue from a completion on the other MAC. The core closes the
failed MAC shortly afterwards, but TX and XDP redirect can run
before that close. The failed MAC must not submit through its
former ring ownership.

Set and clear dma_user under the page lock used by both TX paths.
Check ownership after taking that lock, before touching TX ring
descriptors. Wake only queues belonging to MACs that still own
DMA, under the same lock. This also keeps a stopped sibling from
making mtk_queue_stopped() report a full active ring.

An AI code review agent identified the half-open TX risk.
OpenAI Codex (GPT-6) assisted with the implementation and tests.

Reject a busy XDP ring before taking the lock, then check again
under the lock. Avoid taking the lock on completions unless an
active queue is stopped. Pair the stop and completion barriers so
a concurrent completion cannot strand a queue.

Fixes: 656e705243fd ("net-next: mediatek: add support for MT7623 ethernet")
Signed-off-by: Gleb Pesin <dormancygrace@gmail.com>
---
 drivers/net/ethernet/mediatek/mtk_eth_soc.c | 64 +++++++++++++++++++++--------
 1 file changed, 48 insertions(+), 16 deletions(-)

diff --git a/drivers/net/ethernet/mediatek/mtk_eth_soc.c b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
index 503651209071..191791221789 100644
--- a/drivers/net/ethernet/mediatek/mtk_eth_soc.c
+++ b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
@@ -1773,7 +1773,7 @@ static int mtk_queue_stopped(struct mtk_eth *eth)
 	int i;
 
 	for (i = 0; i < MTK_MAX_DEVS; i++) {
-		if (!eth->netdev[i])
+		if (!eth->netdev[i] || !READ_ONCE(eth->mac[i]->dma_user))
 			continue;
 		if (netif_queue_stopped(eth->netdev[i]))
 			return 1;
@@ -1787,12 +1787,23 @@ static void mtk_wake_queue(struct mtk_eth *eth)
 	int i;
 
 	for (i = 0; i < MTK_MAX_DEVS; i++) {
-		if (!eth->netdev[i])
+		if (!eth->netdev[i] || !READ_ONCE(eth->mac[i]->dma_user))
 			continue;
 		netif_tx_wake_all_queues(eth->netdev[i]);
 	}
 }
 
+static void mtk_tx_stop(struct net_device *dev, struct mtk_tx_ring *ring)
+{
+	netif_tx_stop_all_queues(dev);
+	/* Pair with mtk_poll_tx() so a concurrent completion cannot
+	 * miss the stop while we miss the newly freed descriptors.
+	 */
+	smp_mb();
+	if (atomic_read(&ring->free_count) > ring->thresh)
+		netif_tx_wake_all_queues(dev);
+}
+
 static netdev_tx_t mtk_start_xmit(struct sk_buff *skb, struct net_device *dev)
 {
 	struct mtk_mac *mac = netdev_priv(dev);
@@ -1815,12 +1826,13 @@ static netdev_tx_t mtk_start_xmit(struct sk_buff *skb, struct net_device *dev)
 	 */
 	spin_lock(&eth->page_lock);
 
-	if (unlikely(test_bit(MTK_RESETTING, &eth->state)))
+	if (unlikely(!mac->dma_user ||
+		     test_bit(MTK_RESETTING, &eth->state)))
 		goto drop;
 
 	tx_num = mtk_cal_txd_req(eth, skb);
 	if (unlikely(atomic_read(&ring->free_count) <= tx_num)) {
-		netif_tx_stop_all_queues(dev);
+		mtk_tx_stop(dev, ring);
 		netif_err(eth, tx_queued, dev,
 			  "Tx Ring full when queue awake!\n");
 		spin_unlock(&eth->page_lock);
@@ -1846,7 +1858,7 @@ static netdev_tx_t mtk_start_xmit(struct sk_buff *skb, struct net_device *dev)
 		goto drop;
 
 	if (unlikely(atomic_read(&ring->free_count) <= ring->thresh))
-		netif_tx_stop_all_queues(dev);
+		mtk_tx_stop(dev, ring);
 
 	spin_unlock(&eth->page_lock);
 
@@ -2008,6 +2020,14 @@ static int mtk_xdp_frame_map(struct mtk_eth *eth, struct net_device *dev,
 	return 0;
 }
 
+static bool mtk_xdp_tx_busy(struct mtk_mac *mac, struct mtk_tx_ring *ring,
+			    unsigned int nr_frags)
+{
+	return !READ_ONCE(mac->dma_user) ||
+	       test_bit(MTK_RESETTING, &mac->hw->state) ||
+	       atomic_read(&ring->free_count) <= 1 + nr_frags;
+}
+
 static int mtk_xdp_submit_frame(struct mtk_eth *eth, struct xdp_frame *xdpf,
 				struct net_device *dev, bool dma_map)
 {
@@ -2026,14 +2046,16 @@ static int mtk_xdp_submit_frame(struct mtk_eth *eth, struct xdp_frame *xdpf,
 	struct mtk_tx_dma *htxd, *txd;
 	void *data = xdpf->data;
 
-	if (unlikely(test_bit(MTK_RESETTING, &eth->state)))
-		return -EBUSY;
-
 	nr_frags = unlikely(xdp_frame_has_frags(xdpf)) ? sinfo->nr_frags : 0;
-	if (unlikely(atomic_read(&ring->free_count) <= 1 + nr_frags))
+
+	if (unlikely(mtk_xdp_tx_busy(mac, ring, nr_frags)))
 		return -EBUSY;
 
 	spin_lock(&eth->page_lock);
+	if (unlikely(mtk_xdp_tx_busy(mac, ring, nr_frags))) {
+		spin_unlock(&eth->page_lock);
+		return -EBUSY;
+	}
 
 	txd = ring->next_free;
 	if (txd == ring->last_free) {
@@ -2597,9 +2619,14 @@ static int mtk_poll_tx(struct mtk_eth *eth, int budget)
 			  &dim_sample);
 	net_dim(&eth->tx_dim, &dim_sample);
 
-	if (mtk_queue_stopped(eth) &&
-	    (atomic_read(&ring->free_count) > ring->thresh))
-		mtk_wake_queue(eth);
+	/* Pair with mtk_tx_stop() after returning descriptors. */
+	smp_mb();
+	if (mtk_queue_stopped(eth)) {
+		spin_lock(&eth->page_lock);
+		if (atomic_read(&ring->free_count) > ring->thresh)
+			mtk_wake_queue(eth);
+		spin_unlock(&eth->page_lock);
+	}
 
 	return state.total;
 }
@@ -3718,7 +3745,9 @@ static int mtk_open(struct net_device *dev)
 		refcount_inc(&eth->dma_refcnt);
 	}
 
-	mac->dma_user = true;
+	spin_lock_bh(&eth->page_lock);
+	WRITE_ONCE(mac->dma_user, true);
+	spin_unlock_bh(&eth->page_lock);
 	phylink_start(mac->phylink);
 	netif_tx_start_all_queues(dev);
 
@@ -3772,10 +3801,13 @@ static int mtk_stop(struct net_device *dev)
 	/* Recovery can close a MAC after a failed reopen. Removal
 	 * can also stop a MAC that is already down.
 	 */
-	if (!mac->dma_user)
+	spin_lock_bh(&eth->page_lock);
+	if (!mac->dma_user) {
+		spin_unlock_bh(&eth->page_lock);
 		return 0;
-
-	mac->dma_user = false;
+	}
+	WRITE_ONCE(mac->dma_user, false);
+	spin_unlock_bh(&eth->page_lock);
 	phylink_stop(mac->phylink);
 
 	netif_tx_disable(dev);

-- 
2.53.0


