Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797681921;
	b=yDpTb9vfm9p8TpWb0EUZX+Is6J1kB9Mw1fwljYa9EeP13oa4jheeZN3I48pH+wcfV9wT
	 GIuCiDbbJ6uSt/2dSJMqDnScSh7BRT+72TCKXBObKvVQU3BYPiMkq3r5VBIFMQLIfJo5/
	 kHUAGzZfjwMcIWiQf+ST05frDbkNP18tGjU/Ur4QabeI2CiTvagcCQPLtlivYVBtnsAmK
	 2xxObaE8jUFQ0kJAgiohR5Ng2s+oxHYAD59z5VAo/UBx4Qq4C4YbREa+04ymiXBLev8Qg
	 Vvu2WqTLRillxzaKVn9nylPaTa+W7nJVTeuLMMIlfjgEZIMSpILgaiU/2oGTW+EpseQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797681921;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=mi9ZXUagf0vKanBmexFLdtp21AvFZf8BYzs0NUSg+q8=;
	b=1coBiXMzxdbce0offA62FIZx+ktUTwi4NxgP44Ft/BapNQSp6tdqBAefXNbwhX3vP4rh
	 yuDAQxTLTMOnyiBebayzngAo1CmU3Ax+dNSQ7sf1goh0t3czm3hJkbfNMkoPddp15Zve5
	 BZs+1UtFWS4MSBUUGY+gBUfm1QkhvcsKU+SnS8bUr0AXSdnkod8fftZubRiO1BNzzBDhf
	 IDn+rY9LwywdN04bqyZxKktzWoOY+EFWykrqn2czCEpMZ30hepIY7UEZiFib/dKOQDoLb
	 x/HO9PHBhFK4WEqhh1/ByHvkV36ao89tagK1AtKOcBqsH6x6Y71orQM0ABpqTL/JQpA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="ZW/624g0";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0D5560A260F;
	Sat, 19 Dec 2026 12:05:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZW/624g0
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797681921;
	b=YOptD8+LjPgHI5tMfjKWC9UkrD5RzSICsGTg+Dh3TFhn8yXEitWpGRJvLH5Pf1Twuedv
	 DrNv4RoTSpDxi7zcCWn1r7Z8VyowcoV5CoY6jh7JUMtzL42CkxDSmEWB61aEkzdMl6CAW
	 RN7jbSm265V+5WAyT7I4xwTX1TtpxcxM+4lhyXVV3RwA86H+umz9NKamM1ZaGKCVayBzf
	 p7ZuvTKwkNdC4x+W1f4iTx4gaMaeS46kSp4XVgMXpcvD5l7FCtEb0ddwjvByHds1I5A6z
	 qhJ8QehQgsrlWv0OcPDa/fW3OiUjrOK3EdQnu98dy7yQTYMw4tUZ7EDLJn+DuGYvPug==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797681921;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=mi9ZXUagf0vKanBmexFLdtp21AvFZf8BYzs0NUSg+q8=;
	b=Wwr4ROoxDJWcE46Zmjnasz0W3mwtTGWbsJVYAwQZ2R3UB0AD+1oxAU1Q44jvZX5orqwZ
	 AyAPRcoQRxP0ZA1OdZVv4jvUkWdK/cdjFiBl0Ww/5OD8wKMihp6BXhv5V3KRSa6j/8HD/
	 3MTkud9eXRYsUYOlOdG8wXcB+19vXOVlRC71Trji/HdEOsa3mCgxglLqkJd9d4VQQF2FY
	 xZtIZPl1Gpr2JFOMSSMKb/nxcFsokZzG87tkXiAN2ysx9EaunZogEP0cdXzKoc+V6zo/l
	 t35YsjwzvidRMmiAeEo9HaVw+ql8hmma6Qk5UCx4qvKrzG5dC5/GoDwMmSV3rFMtERw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 84E1A1F000E4;
	Sat, 19 Dec 2026 12:05:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797681921;
	bh=mi9ZXUagf0vKanBmexFLdtp21AvFZf8BYzs0NUSg+q8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ZW/624g03YDjicG6ao8d/I3e/qlbrHq7Ce9vGcTqUUOTMBkqT4t6QrX3LPwyr5cs+
	 IFZVAAGlj2WLwKbsKkcVqXd9W5Gu52kqIAnaeA35qsKd6lZMTa+l76ILyKC9TDtgN4
	 gOWhy2ZYjzKP8HXK0SDeamV8rt4zsTAuZh354nb4lA+lU07GBtAEwHoWttHVsHngn3
	 OheYG8+4hGNbgmzxg8pvP2JqBrMBNycxfpBhLNqZGwu8O0zlHctZT/yhuD8DpnG3nF
	 6qdaUkorB5Mm5ZDkHZqYnEl9ix2GSk+WT7ah1QR1UGpXgN/XGSomfe9cWrb/yfUKr9
	 HCJBDxmcjCUrw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id DE9D455882;
	Sat, 19 Dec 2026 12:05:19 +0000 (UTC)
From: Gleb Pesin via B4 Relay <devnull+dormancygrace.gmail.com@kernel.org>
Date: Sat, 19 Dec 2026 12:05:17 +0000
Subject: [PATCH net v2 8/8] net: ethernet: mtk_eth_soc: gate TX on per-MAC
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
Message-Id: <20261219-mtk-eth-resource-fixes-v2-8-0723d5df86db@gmail.com>
References: <20261219-mtk-eth-resource-fixes-v2-0-0723d5df86db@gmail.com>
In-Reply-To: <20261219-mtk-eth-resource-fixes-v2-0-0723d5df86db@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797681915; l=4363;
 i=dormancygrace@gmail.com; s=netdev; h=from:subject:message-id;
 bh=ut8Ts17XaHY2m2Z+qOnh24l5692+vFG8Uwc+x/+GbWA=;
 b=bYs6EB3r9jtEzbCI+PZ1FMUK4EhEfuhnjzQ7MX8aHeVNOZtfxAz1nR8mWnC7Fjy1gzD2c80gz
 BA9tF0dwS4uBiICVhsrLxrbbsVNN0zHOTe+6JI2FduRnZA0GNHX4gLQ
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
A KUnit test exercised both TX entry points with and without
ownership, using a synthetic empty DMA ring to avoid MMIO. QEMU
ran the test with lockdep. Kernel selftests did not cover this
driver path. The board test used an MT7620 WE826-T2 RAM kernel
with a single MAC; multi-MAC NETSYS v2/v3 hardware was unavailable.

Fixes: 656e705243fd ("net-next: mediatek: add support for MT7623 ethernet")
Signed-off-by: Gleb Pesin <dormancygrace@gmail.com>
---
 drivers/net/ethernet/mediatek/mtk_eth_soc.c | 31 +++++++++++++++++++----------
 1 file changed, 20 insertions(+), 11 deletions(-)

diff --git a/drivers/net/ethernet/mediatek/mtk_eth_soc.c b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
index 2dd3a3eb205c..5c01c8bf796b 100644
--- a/drivers/net/ethernet/mediatek/mtk_eth_soc.c
+++ b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
@@ -1755,7 +1755,7 @@ static int mtk_queue_stopped(struct mtk_eth *eth)
 	int i;
 
 	for (i = 0; i < MTK_MAX_DEVS; i++) {
-		if (!eth->netdev[i])
+		if (!eth->netdev[i] || !eth->mac[i]->dma_user)
 			continue;
 		if (netif_queue_stopped(eth->netdev[i]))
 			return 1;
@@ -1769,7 +1769,7 @@ static void mtk_wake_queue(struct mtk_eth *eth)
 	int i;
 
 	for (i = 0; i < MTK_MAX_DEVS; i++) {
-		if (!eth->netdev[i])
+		if (!eth->netdev[i] || !eth->mac[i]->dma_user)
 			continue;
 		netif_tx_wake_all_queues(eth->netdev[i]);
 	}
@@ -1797,7 +1797,8 @@ static netdev_tx_t mtk_start_xmit(struct sk_buff *skb, struct net_device *dev)
 	 */
 	spin_lock(&eth->page_lock);
 
-	if (unlikely(test_bit(MTK_RESETTING, &eth->state)))
+	if (unlikely(!mac->dma_user ||
+		     test_bit(MTK_RESETTING, &eth->state)))
 		goto drop;
 
 	tx_num = mtk_cal_txd_req(eth, skb);
@@ -2008,14 +2009,15 @@ static int mtk_xdp_submit_frame(struct mtk_eth *eth, struct xdp_frame *xdpf,
 	struct mtk_tx_dma *htxd, *txd;
 	void *data = xdpf->data;
 
-	if (unlikely(test_bit(MTK_RESETTING, &eth->state)))
-		return -EBUSY;
-
 	nr_frags = unlikely(xdp_frame_has_frags(xdpf)) ? sinfo->nr_frags : 0;
-	if (unlikely(atomic_read(&ring->free_count) <= 1 + nr_frags))
-		return -EBUSY;
 
 	spin_lock(&eth->page_lock);
+	if (unlikely(!mac->dma_user ||
+		     test_bit(MTK_RESETTING, &eth->state) ||
+		     atomic_read(&ring->free_count) <= 1 + nr_frags)) {
+		spin_unlock(&eth->page_lock);
+		return -EBUSY;
+	}
 
 	txd = ring->next_free;
 	if (txd == ring->last_free) {
@@ -2579,9 +2581,11 @@ static int mtk_poll_tx(struct mtk_eth *eth, int budget)
 			  &dim_sample);
 	net_dim(&eth->tx_dim, &dim_sample);
 
+	spin_lock(&eth->page_lock);
 	if (mtk_queue_stopped(eth) &&
-	    (atomic_read(&ring->free_count) > ring->thresh))
+	    atomic_read(&ring->free_count) > ring->thresh)
 		mtk_wake_queue(eth);
+	spin_unlock(&eth->page_lock);
 
 	return state.total;
 }
@@ -3699,7 +3703,9 @@ static int mtk_open(struct net_device *dev)
 		refcount_inc(&eth->dma_refcnt);
 	}
 
+	spin_lock_bh(&eth->page_lock);
 	mac->dma_user = true;
+	spin_unlock_bh(&eth->page_lock);
 	phylink_start(mac->phylink);
 	netif_tx_start_all_queues(dev);
 
@@ -3753,10 +3759,13 @@ static int mtk_stop(struct net_device *dev)
 	/* Recovery can close a MAC after a failed reopen. Removal
 	 * can also stop a MAC that is already down.
 	 */
-	if (!mac->dma_user)
+	spin_lock_bh(&eth->page_lock);
+	if (!mac->dma_user) {
+		spin_unlock_bh(&eth->page_lock);
 		return 0;
-
+	}
 	mac->dma_user = false;
+	spin_unlock_bh(&eth->page_lock);
 	phylink_stop(mac->phylink);
 
 	netif_tx_disable(dev);

-- 
2.53.0


