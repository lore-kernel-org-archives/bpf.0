Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797293555;
	b=XRb+eh4DvIymO9RTDbji3qyT90fog8uxS+JvBNEihiVlxZwWdagEp/WkCOSPGiEBXnHA
	 hYdk6MSnBZtAUz2qJYrgeERCcbnrwJB1kYS8/GkbObDiGtY1wYzoOs0yHEVBeuzxSuv2o
	 BXhSgmt9zkser0s4tBVz7M4p0QoA2scL5WLfDto1mvt9zIau5H8FuI/h/t+LELR19U5EO
	 X5ejJB6KiGYonGAUAAC09C2BYahG7RdiwMF1V11nkussiSqoAZCKnA5e5pbPrt5mNWPNv
	 g0GG+UIX8clRqa4S8ZL0iMmWiq8pAxNBACrJ+7DYCzVamQ53OkURVyMIfib0Isk9c/g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797293555;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=tykChJpF3ni7LzABwhTr186w30DOZ/V2bLvyX73SxcY=;
	b=umRWSzsXjnW4905UXmijH3s0RBNxMx04ByPMuozqOMVjvXqMrNTQnzl7Mnp6MnP3J2GN
	 5LSu0ACXq1637OX2Ct+KQy55V2xU67OwR/ycvYgEF8UlFT+bNNV8kVIJw6yzCbV1Bzptd
	 TwHGpRS64gzSONWehAB2/mvhEvwmrNIb5mn2HO2fIOPlsyFxVS1RUxzlHxC1a79/z03yC
	 QzcU2nIKaY0lWBpJxZseoDt+hVbgsw3tGdclt2bI23fsUgHcIxhMLcYdAx6w+ZlICCuXL
	 g584R4ntiiB1FuHhiFKQq1rEwHT7nnBQfWD2OvfZrE2QcQlLIw0FrWXhYlWqjKbPYMg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZQnNJ9HX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6DA6606A31F;
	Tue, 15 Dec 2026 00:12:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZQnNJ9HX
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797293555;
	b=c5IPecTCbQ3W3q4BTKPZQ8YNJM0c+XDAksI1X91UoqYMZpR3pK4VZiqNxe1RMt94m+Bv
	 UrJuY0T0BhKNDBoKTd93zPn4wiGyhiUBs8EUSKYJUJdoZWJOKQUrs/j5FznTvOhkp7oMJ
	 31JKmDahC1C/BQaCJXvZNP8gYvM9Q1ZaIQ2ov6UkMHF6Dq7+LYbrgwhHrFc/9q5bTDIz7
	 E7PILf2nd3muYjL9pah5XwNiNewK8TkBOuK8uDAKWIdbl97o8P89YXSF9ZgUS/cuCTkWo
	 QyySUvIvEXk1zdfb3k0UqIrRCaDGczHpeE3q9V4w3JZzxln9NyenFTb2BEURLn5SidQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797293555;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=tykChJpF3ni7LzABwhTr186w30DOZ/V2bLvyX73SxcY=;
	b=KKIgKX/OCvyDrTss1vePVI4aV7OcOtPGbrzAcCkbCGjHTDMpAgYqWX8mD044xHELYulk
	 NoGThVNzRPgC6yVEPPLwJNnuHoQTmLgY4PnJemaIfZLFkcu1OypHlns+tFgzTNoBGxf0h
	 kSIPO5JF0+kFy/7wttaqz4EQR5LjmVDSj24YACpFsGzakCUb93sRuZg7uC2DtKtZtYEG9
	 jAXPiAOz+U8u0TPZhhd8ms6h7ByNNm2hBtXN4rQd8BLS5bVjkg5PzK9DB8jla5m079ggw
	 S1tIf/g1819taAgruk9PdjSZD2WFCICG98CUg9vc31+Oe8M8H5XS/16kA1HSqea/UVA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E47751F01565;
	Tue, 15 Dec 2026 00:12:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797293555;
	bh=tykChJpF3ni7LzABwhTr186w30DOZ/V2bLvyX73SxcY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ZQnNJ9HXWbE/Iva/n1ijL/gDLxLLqKRLrCbc0McctKKUV/bh0OnUGuBdIzwskok8K
	 quyC2qDYT7ziG7z9D55r7KxI4q/MqSsFHBsYG0qycqPCfWmB2VAA+HTlqbBkYxeo+x
	 LuuSnG01TFqeMU05pqa9ilVk7kbNStabPHpXY2OxiWFJDJvsoVejecwKGcpaJxyHTW
	 bnvEV/nWaMrTSBtbs+U/wALnnvqAUi6BH17ju4+bPvcn5WXJVyp1xe8B8/kUxl8mbv
	 2AbbhiBHdFTxZJu4yLmSH3vhOtBkt9bcyH9JiB6Z8vSysCg1vJyq7quEGq/MCiRB2F
	 fiBMaGIn9g5/Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6DD0653E12;
	Tue, 15 Dec 2026 00:12:34 +0000 (UTC)
From: Gleb Pesin via B4 Relay <devnull+dormancygrace.gmail.com@kernel.org>
Date: Tue, 15 Dec 2026 00:12:31 +0000
Subject: [PATCH net 1/3] net: ethernet: mtk_eth_soc: allocate DSA metadata
 before starting DMA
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
Message-Id: <20261215-mtk-eth-resource-fixes-v1-1-e5e84e87f940@gmail.com>
References: <20261215-mtk-eth-resource-fixes-v1-0-e5e84e87f940@gmail.com>
In-Reply-To: <20261215-mtk-eth-resource-fixes-v1-0-e5e84e87f940@gmail.com>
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
 Stanislav Fomichev <sdf@fomichev.me>
Cc: Frank Wunderlich <frank-w@public-files.de>, 
 =?utf-8?q?Ar=C4=B1n=C3=A7_=C3=9CNAL?= <arinc.unal@arinc9.com>, 
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 John Crispin <john@phrozen.org>, Michael Lee <igvtee@gmail.com>, 
 Stefan Roese <sr@denx.de>, bpf@vger.kernel.org, 
 Gleb Pesin <dormancygrace@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797293553; l=4049;
 i=dormancygrace@gmail.com; s=netdev; h=from:subject:message-id;
 bh=aRW462MoP7f8o8MTcGjQL3aReHZqKTYB7914qjlMNaQ=;
 b=xp1Ha3+VVHazeYiNFIqn7XJbl3Xx3um2K+FHvMz8oJrvh+sbdbSa5BSDWQVP0Pyn0sPVqxjrM
 76IVcVYwh9qBKIiVQsygj9VNB1H9L3KCj0D+hM/dhxf1E56QpsosvTH
X-Developer-Key: i=dormancygrace@gmail.com; a=ed25519;
 pk=A9dcnfxBrYDlj5dPQTucdRt6lwNSvfpq1s18faLUrSk=
X-Endpoint-Received: by B4 Relay for dormancygrace@gmail.com/netdev with
 auth_id=1799
X-Original-From: Gleb Pesin <dormancygrace@gmail.com>
Reply-To: dormancygrace@gmail.com
Content-Transfer-Encoding: 7bit

From: Gleb Pesin <dormancygrace@gmail.com>

On NETSYS v1 with MediaTek DSA untagging, mtk_open() can fail to
allocate a metadata destination after starting phylink and the TX
queues and taking a reference on the shared DMA engine. A failed
ndo_open does not set IFF_UP. Closing the interface therefore does
not call ndo_stop to release the PHY and the DMA reference.

If the PHY is still attached, a retry can fail with -EBUSY. On a
fixed link, the next open can take a second reference and leave DMA
running after the last close.

Move the allocation ahead of the PHY connection and DMA setup.
Keep the existing per-engine cache so a retry can reuse the entries
allocated before an error. Leave the register writes for interfaces
without hardware untagging in their original place.

The MT7620 DSA RFC included this change. Split it out to fix the
failure on existing NETSYS v1 devices.

I found the failure during code review with OpenAI Codex (GPT-6),
which also assisted with the fix, tests and commit message.

I compiled the driver's open and stop functions in a host harness
with stubbed netdev, phylink and DMA operations. On NETSYS v1 with
MTK DSA untagging and no XDP, fail each of the seven allocations
in turn, retry the open, then close all open MACs. Repeat with a
second MAC already up. Before this change all 14 cases left a DMA
reference. After it all 14 balanced. I did not inject faults on
hardware or run kernel selftests.

Fixes: c6d96df9fa2c ("net: ethernet: mtk_eth_soc: drop generic vlan rx offload, only use DSA untagging")
Link: https://lore.kernel.org/r/20261213-mt7620-dsa-rfc-draft-20261208-v5-3-04f79bebed10@gmail.com
Signed-off-by: Gleb Pesin <dormancygrace@gmail.com>
---
 drivers/net/ethernet/mediatek/mtk_eth_soc.c | 48 +++++++++++++++++++----------
 1 file changed, 31 insertions(+), 17 deletions(-)

diff --git a/drivers/net/ethernet/mediatek/mtk_eth_soc.c b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
index 6c8b039fad41..cb8cc2f33be6 100644
--- a/drivers/net/ethernet/mediatek/mtk_eth_soc.c
+++ b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
@@ -3552,6 +3552,28 @@ static bool mtk_uses_dsa(struct net_device *dev)
 #endif
 }
 
+static int mtk_dsa_metadata_init(struct mtk_eth *eth)
+{
+	int i;
+
+	for (i = 0; i < ARRAY_SIZE(eth->dsa_meta); i++) {
+		struct metadata_dst *md_dst = eth->dsa_meta[i];
+
+		if (md_dst)
+			continue;
+
+		md_dst = metadata_dst_alloc(0, METADATA_HW_PORT_MUX,
+					    GFP_KERNEL);
+		if (!md_dst)
+			return -ENOMEM;
+
+		md_dst->u.port_info.port_id = i;
+		eth->dsa_meta[i] = md_dst;
+	}
+
+	return 0;
+}
+
 static int mtk_device_event(struct notifier_block *n, unsigned long event, void *ptr)
 {
 	struct mtk_mac *mac = container_of(n, struct mtk_mac, device_notifier);
@@ -3610,10 +3632,17 @@ static int mtk_open(struct net_device *dev)
 	struct mtk_mac *mac = netdev_priv(dev);
 	struct mtk_eth *eth = mac->hw;
 	struct mtk_mac *target_mac;
-	int i, err, ppe_num, mtu;
+	int err, ppe_num, mtu;
 
 	ppe_num = eth->soc->ppe_num;
 
+	if (!mtk_is_netsys_v2_or_greater(eth) &&
+	    mtk_uses_dsa(dev) && !eth->prog) {
+		err = mtk_dsa_metadata_init(eth);
+		if (err)
+			return err;
+	}
+
 	err = phylink_of_phy_connect(mac->phylink, mac->of_node, 0);
 	if (err) {
 		netdev_err(dev, "%s: could not attach PHY: %d\n", __func__,
@@ -3676,22 +3705,7 @@ static int mtk_open(struct net_device *dev)
 	if (mtk_is_netsys_v2_or_greater(eth))
 		return 0;
 
-	if (mtk_uses_dsa(dev) && !eth->prog) {
-		for (i = 0; i < ARRAY_SIZE(eth->dsa_meta); i++) {
-			struct metadata_dst *md_dst = eth->dsa_meta[i];
-
-			if (md_dst)
-				continue;
-
-			md_dst = metadata_dst_alloc(0, METADATA_HW_PORT_MUX,
-						    GFP_KERNEL);
-			if (!md_dst)
-				return -ENOMEM;
-
-			md_dst->u.port_info.port_id = i;
-			eth->dsa_meta[i] = md_dst;
-		}
-	} else {
+	if (!mtk_uses_dsa(dev) || eth->prog) {
 		/* Hardware DSA untagging and VLAN RX offloading need to be
 		 * disabled if at least one MAC does not use DSA.
 		 */

-- 
2.53.0


