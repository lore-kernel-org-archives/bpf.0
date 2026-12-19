Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797681920;
	b=SGC+Lad4l42WNy3TLJ/0miQ4RdJFSBZlE8bmweQw6UVXA4rpTuJmIh4zATDrfO+OAwFm
	 LLn+1LHBPEFWY83CS0P4lXh/fTD1iMKwLtVX199rqrULu3Gji3gIY1LlXIOfw/V3579D6
	 OzAd8v4CNQW6jiyN4cOyNJuOzBbV7tPKKbRHC0Jk571Xvzu674bWqTx4vGu1H35U6qB1E
	 D2lSBd8m7pCtxV4YFKOS/Bx+nIW4nxbB3LD+Mw/JO1+smbYtU4ZBSO7pyY2SvcEtan0QM
	 fVORHyIE6Cd1pg18ziMqIwyglzc+zz9iwW9D16lRfZN/c+aw8BRNuPVAOX0fhK7PMfQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797681920;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=h7UITwSOpH/jwHNKP8Rjlzww3zeR4JvkDfkixtaorsU=;
	b=Xg7wvCNx1eYrLCec7G4aqFGCPxCiARwpkDZl8x4u3BMfixMoxP8Qp3I9FTcngCH8n+q1
	 5nlKp8npbx5Zkd5zuTO6wXLuQsg0KcWI6nSBH2f6B4EwWqoEiHu9Gr7ykyjON+tqwfySN
	 lKZpyE4OnNZkTqizGaSOY+8m++fwHkk2lojrqB5W4V95N5GHWTYTd48t8udIO9bFQ64y/
	 HqHqsyRcJczarlpv1vwP3YcEEnojDanU2ggsBrc6dRMfazYc1KNrYe005wpxf6416o408
	 UKl6y4Tad3AQ0rI2MdAn+CYDslqcjtclKb5nxmiXQ5vtGQtFJodwe29WFV44UU5CAxQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PuFTX0V3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7A3E606A68E;
	Sat, 19 Dec 2026 12:05:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PuFTX0V3
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797681920;
	b=0CkmHqXx0rUqc6bDp212j865E9MhbL9f6w+6fI6EP5ryojnPNWjoSdhqWk5cx6txEOKZ
	 +rtk8NMcqPZgEmi+Wzop2BA09Z5hCopQwfVyW0rd9gc1MiZntVMztNsvYh8+xQbbKRdOK
	 v0e1lEJa+SYe77zeVi7LlJsMbOsPO0kDKqEfA03gfjHA73bnZuH3v/AyLeDiDR0hq2S6t
	 Sqx1Ah74RON2wL2PMYwa1PNTXCMzk/zAfLzVriAqR3I4QoA8zgFVFfRa+5+hmpiWaGjTz
	 ABxNKG01W+fpuvTPB1gKlF6RJF0QaP+m9o5kDhPbnIXudST2mSDaegEasCBt7hNavkg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797681920;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=h7UITwSOpH/jwHNKP8Rjlzww3zeR4JvkDfkixtaorsU=;
	b=h6mK+GwOsqkfANTKMh6Sag2bMu7ShNGowGs0JvGsTmDCHiZDgBf+qYGCXOryjXhXelem
	 zHWCsP9XZeGagBqRetpCIOrpDdPFkRX/m+PIigA481MCemgIEM0QUhhPIEqXwdt2cdUCV
	 qhwdd8T3rCr0P6eyq1Byo1rmiXa1t+imEXvJOuVfZ/V5eY4QvGi/JUmH0xnMLSFPi5dDc
	 B2SZUWStEFedlZxy8KrZanVutbTKQb6+jKitcHUGueoQ2r6K0c8nOjGaPfpj9K3gLSCOD
	 Ko2O2W6AJnhEq+gykPsDgGKM6bnpuS+MKvJsF7F+kPziFBplsu6CQxn4LIJdLtnY4/A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id F167D1F000DB;
	Sat, 19 Dec 2026 12:05:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797681920;
	bh=h7UITwSOpH/jwHNKP8Rjlzww3zeR4JvkDfkixtaorsU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=PuFTX0V3/zL0wCIVcCyz67/sc/0hwELkczos9MSqnolz2thfQNK3oatOEPIsMwZiy
	 a6a33ebbRxqMOmmENpS1wjC6AfLHnOpZM7UCio72ATcWO0UFk9mdQHhwse0RztwcC0
	 HvBM8Sn0ey37f7tYc2g3exDtL1lAYJns99JFg5pHoc5X5Ie9gnzhm/RLEpbdRscSUv
	 u1He3IGO4RpAJGYzBR5/HRlCZDJzaFS3O91eSzi78JBWfcsAFFfkXGoIPWZcfKh5xp
	 cFD4KR9jU7LM/4+eIw9IZmaj9GmX9eUVBW0ewyS8u3udPCdNuhoFFKjZ5NxRkIKb++
	 Sf5yDqjL4fy2g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7D44D5586B;
	Sat, 19 Dec 2026 12:05:18 +0000 (UTC)
From: Gleb Pesin via B4 Relay <devnull+dormancygrace.gmail.com@kernel.org>
Date: Sat, 19 Dec 2026 12:05:11 +0000
Subject: [PATCH net v2 2/8] net: ethernet: mtk_eth_soc: track DMA ownership
 per MAC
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
Message-Id: <20261219-mtk-eth-resource-fixes-v2-2-0723d5df86db@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797681915; l=3338;
 i=dormancygrace@gmail.com; s=netdev; h=from:subject:message-id;
 bh=kjuk/PNEBaw9JjaDfoYmDvm3lY+lqqnaMWgSndX8OMc=;
 b=/KOzSxx79x3tPmokZTKo5dmG/Yosjx0AaTV7+e12Fh8egmPYa3nlohwUS1po/o5jHgtNFFbL5
 JRy9L8lU8o5AViLYkbdgSfQgVkBhIKKaTbdniFGdhkR1r3mzNefl0v1
X-Developer-Key: i=dormancygrace@gmail.com; a=ed25519;
 pk=A9dcnfxBrYDlj5dPQTucdRt6lwNSvfpq1s18faLUrSk=
X-Endpoint-Received: by B4 Relay for dormancygrace@gmail.com/netdev with
 auth_id=1799
X-Original-From: Gleb Pesin <dormancygrace@gmail.com>
Reply-To: dormancygrace@gmail.com
Content-Transfer-Encoding: 7bit

From: Gleb Pesin <dormancygrace@gmail.com>

During reset, mtk_pending_work() stops the running MACs directly,
leaving IFF_UP set. When a reopen fails, dev_close() calls ndo_stop
again. A second stop can underflow dma_refcnt or stop the shared
engine underneath another MAC that has already reopened.

Record each MAC's reference after the last fallible step of open.
Check it before stopping phylink or dropping the reference. The
global count alone cannot identify the owner. The guard also covers a
close after a failed XDP reopen and an interface already stopped
during driver removal.

For stable backports, this patch requires patch 1/7,
"net: ethernet: mtk_eth_soc: allocate DSA metadata before
starting DMA", on trees containing c6d96df9fa2c. That commit
allocates DSA metadata after acquiring the DMA reference. Without
the prerequisite, an allocation failure can still leak the
reference even with per-MAC ownership tracking.

An independent review with Claude Opus 5.5 identified the extra stop.
With OpenAI Codex (GPT-6) I reproduced it in a host harness using
the driver's open and stop functions with stubbed PHY and DMA
operations. Failing the second PHY connection after reopening the
first MAC disabled both NAPI instances. With this change the first
MAC keeps its reference and NAPI until its own close. I did not
test the failure on multi-MAC hardware or run kernel selftests.

Tested-by: Piotr Kubik <piotr@kubik.pl>
Fixes: 656e705243fd ("net-next: mediatek: add support for MT7623 ethernet")
Signed-off-by: Gleb Pesin <dormancygrace@gmail.com>
---
 drivers/net/ethernet/mediatek/mtk_eth_soc.c | 8 ++++++++
 drivers/net/ethernet/mediatek/mtk_eth_soc.h | 2 ++
 2 files changed, 10 insertions(+)

diff --git a/drivers/net/ethernet/mediatek/mtk_eth_soc.c b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
index cb8cc2f33be6..0c4446d249d0 100644
--- a/drivers/net/ethernet/mediatek/mtk_eth_soc.c
+++ b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
@@ -3699,6 +3699,7 @@ static int mtk_open(struct net_device *dev)
 		refcount_inc(&eth->dma_refcnt);
 	}
 
+	mac->dma_user = true;
 	phylink_start(mac->phylink);
 	netif_tx_start_all_queues(dev);
 
@@ -3749,6 +3750,13 @@ static int mtk_stop(struct net_device *dev)
 	struct mtk_eth *eth = mac->hw;
 	int i;
 
+	/* Recovery can close a MAC after a failed reopen. Removal
+	 * can also stop a MAC that is already down.
+	 */
+	if (!mac->dma_user)
+		return 0;
+
+	mac->dma_user = false;
 	phylink_stop(mac->phylink);
 
 	netif_tx_disable(dev);
diff --git a/drivers/net/ethernet/mediatek/mtk_eth_soc.h b/drivers/net/ethernet/mediatek/mtk_eth_soc.h
index 88a9b3b23bea..2778bceeb577 100644
--- a/drivers/net/ethernet/mediatek/mtk_eth_soc.h
+++ b/drivers/net/ethernet/mediatek/mtk_eth_soc.h
@@ -1362,6 +1362,7 @@ struct mtk_eth {
  *			SoC
  * @id:			The number of the MAC
  * @interface:		Interface mode kept for detecting change in hw settings
+ * @dma_user:		This MAC holds a reference to the shared DMA engine
  * @of_node:		Our devicetree node
  * @hw:			Backpointer to our main datastruture
  * @hw_stats:		Packet statistics counter
@@ -1370,6 +1371,7 @@ struct mtk_mac {
 	int				id;
 	phy_interface_t			interface;
 	u8				ppe_idx;
+	bool				dma_user;
 	int				speed;
 	struct device_node		*of_node;
 	struct phylink			*phylink;

-- 
2.53.0


