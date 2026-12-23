Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797986059;
	b=V0NsC6lDYufpwGWhjuw9t2DL9uUOvDBSlThC08NrQwK7ATOBSVxuoFNuNX9WmtJkl7mG
	 40AYxCBc0N/vyaOcMedzVl+lkPrQk+7EkNgCd1P+2Xp5ATIoqrfgjTr59b8q2Shry65uO
	 yFsd95lKpQU24CTvkvjZC2+ZBXMPuqctlBiHZqYnekLSnmrx1NuJlgsRfAkg3jouPBJtf
	 ctAKSMGxs6C+0vPvfd9aRwN6+U5HcDQHuFBOuEjIHLz6W0oRzdYyE0labfIQAUOJMP5V+
	 UysmQqDsL30ySEK3EJXfXVLqoYdYa1YogzMZhSVEX27oxITQEHhzKPYRfbuomjG/65g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797986059;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=I+Yzfrnw6l/t99a/1nF8L7tBmmN/DfmPMA7Q4KU/ias=;
	b=y6I71qfHIJ8z9SZjbUWqOrwP1Z7D2cTdbRUJevV9VDjay2eqqf6m5dog3GdxY0IOqJb/
	 XOgtKhwljaOP1iT6B7007yWC4fAV2zOeDMSlz/jl8hyuTnk0vHllsVOZGFTO3vy0kRDUj
	 +QwfG7PaYs++s0LzwdAEBFJQflMmP/DOTcfIGVenG7ZS2ik/3waD6SOg8ne0dVD6TPvTo
	 Ns3P0qZIYB9EgjoKIY2vdvUnZ0IEUfrhy4Ks1j2P69lSM4qzIJQIxdRr8uQvIqtJr0ySk
	 ebVvK7mpovBu4VGyHE3wc3UrDBCQS7rThcZzH+8RoQ+n9Bn4/o1omL5KQyMCavcHu7g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K7qv+xmM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 381E5606A690;
	Wed, 23 Dec 2026 00:34:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K7qv+xmM
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797986059;
	b=ddLAzVdXvOV2Qs4LyoOBkLmtuSQO6Q3tFTalap0/8LA0stpNffyPcqwtkTcKetli1jzK
	 F8A23924HGVrXq8qp1bh+OuQhKm+USUVrYRu0UVoYVnHEh1iqklUcE3OorARitrpaGCPP
	 o3PTnls1frTdYSNIg851L3dWTczu2BeZi7d8YcThOfaGftUkvrE1Noo3X3AX0eQKEfiZn
	 uYl7dBFMx1kpBtVEjefkRMAQWa5srkP+OrLd2OpaBVKbCMKubprd7ydFFwqe/ryDNzjEj
	 xT55EkKK8W0Zwcpq2K81/332JGBBORe/3HXNcFtmlxbbWbKNgvEu3JSDCQJwcHhm+ew==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797986059;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=I+Yzfrnw6l/t99a/1nF8L7tBmmN/DfmPMA7Q4KU/ias=;
	b=Gqy9JSprOpZk2XbX1Bm9kJ0iuZrqxLN7WJOrx894QhJod7xpCTWvVi0ohOIAxcdO3geo
	 MI8vLlkucHHCgKKmoFqAUCbXTnutJ/xxL+1+wNU1JZ0vZ6/hda+BLbUU5hHfweaAx16/Z
	 My/yN660zSjr7sVTa0HuB+0bp7FSGX2O9Za0PHdpqc7LjM6UYbL9Xffq0k8rp9v2s6UIT
	 DPgZLrhjpiave37oOq4w4/dHs/Js/u2kQs2lXFEPPdOhDzr+dh4TRmSpmpuE0zwLQGSfh
	 yxrfZlrkQCJ7GALJb+J7gG0hVl8j+tuoNNwTSQpUIW6yiJ2ar23j+IRRlaHnh/1VGoA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 6D12C1F000DC;
	Wed, 23 Dec 2026 00:34:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797986059;
	bh=I+Yzfrnw6l/t99a/1nF8L7tBmmN/DfmPMA7Q4KU/ias=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=K7qv+xmM0xEudFUGddjt7wVMhnNZ6y+rQIHmIb44gqrXkZkoRqcY9WH+t2xzSLpiE
	 t21shjYEAifCPUObtZwrcO5WKGymPj5lpapOxxx8sNDN3DPQOVM0RvSOBvxV2JbZPL
	 xM40Z9pZxVfso07JcZaGKutatwmtDHM1NLcFW+iW6f9WiYcO2P7qrPy9gB9lnOsc+s
	 ZfJIGgKDcMlmPCql2iYp9dBn43n4RXOKF2M5EIGIENxThDcCfMvnwGh6La8h6a8vxv
	 eU4r5GFs5eyVutOPijL3ivhVl75LgQLn/kKcBeVaOr3Gdi+iGNV/Nt+8LQCmCDugu/
	 r28XtkQsGE1dw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id EF13256C7B;
	Wed, 23 Dec 2026 00:34:16 +0000 (UTC)
From: Gleb Pesin via B4 Relay <devnull+dormancygrace.gmail.com@kernel.org>
Date: Wed, 23 Dec 2026 00:34:11 +0000
Subject: [PATCH net v3 2/8] net: ethernet: mtk_eth_soc: track DMA ownership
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
Message-Id: <20261223-mtk-eth-resource-fixes-v3-2-1d01af3e6104@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797986055; l=3348;
 i=dormancygrace@gmail.com; s=netdev; h=from:subject:message-id;
 bh=eGrirOh00YaCrfURFlEWRMRulmi+iDkcBsBlGpu/kPo=;
 b=fUU4Z0JXXIoB23gX7r6pBxI0MMtKR7SdusHtZm4bfA5R204URmw+YqfZeStRe0Zatp6lS6D3W
 TyjRIUWaMnhDiLU4WDqAd7RwN3BCg6hp0RC692f/UDZtJQsjYpT7oQm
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

For stable backports, this patch requires the preceding patch,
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
index 31f056ff75ee..8880416632ec 100644
--- a/drivers/net/ethernet/mediatek/mtk_eth_soc.c
+++ b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
@@ -3718,6 +3718,7 @@ static int mtk_open(struct net_device *dev)
 		refcount_inc(&eth->dma_refcnt);
 	}
 
+	mac->dma_user = true;
 	phylink_start(mac->phylink);
 	netif_tx_start_all_queues(dev);
 
@@ -3768,6 +3769,13 @@ static int mtk_stop(struct net_device *dev)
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


