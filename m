Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797986060;
	b=nvwkl3eBigLUCSEvkFceRbkafX3Dx60RLV/Pb6igc6KsM+pkZVStJYtpJTDARJf5SVNQ
	 HwGYFqrlITb8ZiUvcwnOO8ojv5iXKcVqw2zLAoWrkjc6KwkJdQp/FXdf3DSk1prqWOOXf
	 lkB72hqnzbD9Lj2fWfWZQ0h8H2cbE7Fxil2FvxW1BC1csirzCUAfmGnqQ3yJ8I0xP1alC
	 rKsI775ylOnKww5eByBnwwOrr4en0APpuvC4YfLnzUZXm7XZzSMKf5Hmxd7hhQFnzpjky
	 11LrDKyJY3jMRNkAGWKqg3hV1MmNqzx27HgO133NJTVw3LmCL6WrOPV3woVBpOK2AaA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797986060;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=yRY3e+WeSbDBrlYdxowa9MWBecqlnb2gXYgDt+eQvv0=;
	b=wFTYehg9tHissUccdvuOhIdmBgTfdUB6auYcmBlj+E2T5mO2dP5oFRhNUSSRXPBoA/Az
	 5MyajhmPQcOKuuxkhrPolINx+rEu3VtYvZTZab8xfS3TdESryAb0mUPxAlTCBAjILFgtw
	 HhaRk/q8neVW+AHqeANwzbEoa4o8yJqfmCxY2REznoPG9Phi/yI7AUEhMW+vPkPZ3jYn4
	 nP1IwHGSCcDzTVeTDs3tTr0sBFpjDrbARgQP5+fxElZ93FaCkf7oZGoSJLn7di48n8hs/
	 LdLZ7tFrRGQgifzk6POqXbEZnVh+OGnPG6qlKzJN9j2yNoHHJUJH0K+cEFFzElOUuUg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e+V7SKm8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3579660A2609;
	Wed, 23 Dec 2026 00:34:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e+V7SKm8
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797986060;
	b=T1TvGm3JhME5EjfzTogItrRyScwYs9MnNQ/vnoR0XXC0RmumcACnWN6WZ7KhJS6E7DTb
	 OyI8BtOv+XBqHOJd7lvQQPgIl22jRz0ukX9HDxWuuZeeF3g2Yw3c2TDc5r+Vx0SCTHzxg
	 Y2KFvBRwHnvCsDip+KzT219l0nCZsTyFPRlPkZMET8fZ6MKHSCwJEeoyWDvRZZ8Veak/+
	 Mw/AcMZBd0Q3TE616djuWJQEHKDl2XOp6++rvbFCCCdcDAEqVHO3QOWIkKUxHjdLHyzy/
	 JM1i82leRRyoqMnx0IbdJCLxgQ1hrMXJhm3FF6CNkAZ1RrP7XDqeuMclD/+vB47j38A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797986060;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=yRY3e+WeSbDBrlYdxowa9MWBecqlnb2gXYgDt+eQvv0=;
	b=AXlfEVFf9EM3bAr/xvH5SvKs9pSM+xZ+baK3rU5i+KVDAXqbk1ef99DlxffLhqN+5C+r
	 Fur47UJZl6eBl7zme3HadvI4iyEKMlfRR1ufn628DwnhEJ7rFuhULN+8MTO0O3FEWbD/A
	 y4W0weATBAkzL0IMII+Xg+vesewaPPeVqeR0bJcqQ44PA1JCtI2wUNv4xssF9Rs6Nzjr4
	 Fv5jbwa9We1zJphTRnSbck9JEiLTtqZLIsvHHMD9ES6qUQcgS3v8VOGP9Kp4fDSeq7ipu
	 EOyOiDzgfOiqWBH8kLXM7J0OjqQDvwtqYoUOk/A/bGayYQcv3+iDio325oG2hem8SCg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 636D41F000DA;
	Wed, 23 Dec 2026 00:34:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797986060;
	bh=yRY3e+WeSbDBrlYdxowa9MWBecqlnb2gXYgDt+eQvv0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=e+V7SKm85pltsuzoOQaQIJHl13oQ+dtBWTkgReXoaGN1V/YOgNMnClKnunWcG9SCS
	 lMMA/DlrodAfX3LiK0j1MqOkCUAglroF9GrEGrVhfem4c7K4o5dLKkfgqq3tmqYM7L
	 HEAOfrK+kJwFC2L3qM5n7lcr6kVORUYVDS7DNEUZgs2HXoL6Y5dGqTEAVjQaS+6S3E
	 m2imdpW9aUaP4glkrvP6hagKsv/H2MQ6VUV98WiaZVSEvgAj5wvZcF0ViJJ0GotjSo
	 apQWUXYHEsDBn+aiClKhPiat50tsThqc8YBWfs70sUuIi1FmMhRvkmcJp1ANzQpYWG
	 T2nzajz9TXr/Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A75EB56C87;
	Wed, 23 Dec 2026 00:34:17 +0000 (UTC)
From: Gleb Pesin via B4 Relay <devnull+dormancygrace.gmail.com@kernel.org>
Date: Wed, 23 Dec 2026 00:34:14 +0000
Subject: [PATCH net v3 5/8] net: ethernet: mtk_eth_soc: unregister MACs
 together on removal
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
Message-Id: <20261223-mtk-eth-resource-fixes-v3-5-1d01af3e6104@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797986055; l=3609;
 i=dormancygrace@gmail.com; s=netdev; h=from:subject:message-id;
 bh=IMOi5qmG7V7nkViNfPqHz3TuHDhHOMo9p0yQFcqIbmY=;
 b=3zanSq4mj/+OPdgYXRoLUazKiVvW9xsGd/e9VqIXHRL+tCOEk+KmaswKJn607qB9fylKH8Aec
 r9Y/Ba8FtfUBm/VX8ygAKH1pCcx5mb6JBJRdH5N3GWXUT62ExrTV7uv
X-Developer-Key: i=dormancygrace@gmail.com; a=ed25519;
 pk=A9dcnfxBrYDlj5dPQTucdRt6lwNSvfpq1s18faLUrSk=
X-Endpoint-Received: by B4 Relay for dormancygrace@gmail.com/netdev with
 auth_id=1799
X-Original-From: Gleb Pesin <dormancygrace@gmail.com>
Reply-To: dormancygrace@gmail.com
Content-Transfer-Encoding: 7bit

From: Gleb Pesin <dormancygrace@gmail.com>

mtk_remove() directly calls mtk_stop() and
phylink_disconnect_phy() without RTNL, then unregisters each MAC.
The first unregister runs ndo_uninit() while a sibling may still
be using shared DMA and IRQs. A concurrent reset or userspace
link change can also overlap the direct stop.

Drain reset work before teardown. Collect the registered MACs
and unregister them under RTNL in one batch. The netdev core
closes every MAC before running ndo_uninit() on the first one.

An AI code review agent found the race. OpenAI Codex (GPT-6)
assisted with the fix and tests. A KUnit test registered one
to three synthetic MACs with every combination of active ports
and checked that all were stopped under RTNL before the first
ndo_uninit. The test ran in QEMU and used mock MAC operations.
A ZBT WE826-T2 test exercised unbind and rebind with a RAM
kernel, but this board has only one frame-engine MAC. No
NETSYS v2/v3 board or active WED client was tested.

Fixes: 79e9a4143852 ("net: ethernet: mediatek: fix issue of driver removal with interface is up")
Signed-off-by: Gleb Pesin <dormancygrace@gmail.com>
---
 drivers/net/ethernet/mediatek/mtk_eth_soc.c | 46 ++++++++---------------------
 1 file changed, 13 insertions(+), 33 deletions(-)

diff --git a/drivers/net/ethernet/mediatek/mtk_eth_soc.c b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
index a9926a29e062..5fb4631b2a4d 100644
--- a/drivers/net/ethernet/mediatek/mtk_eth_soc.c
+++ b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
@@ -4563,21 +4563,21 @@ static void mtk_stop_reset_work(struct mtk_eth *eth)
 	disable_work_sync(&eth->pending_work);
 }
 
-static int mtk_unreg_dev(struct mtk_eth *eth)
+static void mtk_unreg_dev(struct mtk_eth *eth)
 {
+	LIST_HEAD(unreg_list);
 	int i;
 
+	/* All MACs must stop before ndo_uninit masks shared IRQs. */
+	rtnl_lock();
 	for (i = 0; i < MTK_MAX_DEVS; i++) {
-		if (!eth->netdev[i])
-			continue;
-
-		if (eth->netdev[i]->reg_state != NETREG_REGISTERED)
-			continue;
+		struct net_device *dev = eth->netdev[i];
 
-		unregister_netdev(eth->netdev[i]);
+		if (dev && dev->reg_state == NETREG_REGISTERED)
+			unregister_netdevice_queue(dev, &unreg_list);
 	}
-
-	return 0;
+	unregister_netdevice_many(&unreg_list);
+	rtnl_unlock();
 }
 
 static void mtk_sgmii_destroy(struct mtk_eth *eth)
@@ -4588,15 +4588,6 @@ static void mtk_sgmii_destroy(struct mtk_eth *eth)
 		mtk_pcs_lynxi_destroy(eth->sgmii_pcs[i]);
 }
 
-static int mtk_cleanup(struct mtk_eth *eth)
-{
-	mtk_sgmii_destroy(eth);
-	mtk_unreg_dev(eth);
-	mtk_free_dev(eth);
-
-	return 0;
-}
-
 static int mtk_get_link_ksettings(struct net_device *ndev,
 				  struct ethtool_link_ksettings *cmd)
 {
@@ -5461,28 +5452,17 @@ static int mtk_probe(struct platform_device *pdev)
 static void mtk_remove(struct platform_device *pdev)
 {
 	struct mtk_eth *eth = platform_get_drvdata(pdev);
-	struct mtk_mac *mac;
-	int i;
 
 	mtk_stop_reset_work(eth);
-
-	/* stop all devices to make sure that dma is properly shut down */
-	for (i = 0; i < MTK_MAX_DEVS; i++) {
-		if (!eth->netdev[i])
-			continue;
-		mtk_stop(eth->netdev[i]);
-		mac = netdev_priv(eth->netdev[i]);
-		phylink_disconnect_phy(mac->phylink);
-	}
-
+	mtk_unreg_dev(eth);
 	mtk_wed_exit();
-	mtk_hw_deinit(eth);
-
 	netif_napi_del(&eth->tx_napi);
 	netif_napi_del(&eth->rx_napi);
-	mtk_cleanup(eth);
+	mtk_free_dev(eth);
+	mtk_sgmii_destroy(eth);
 	free_netdev(eth->dummy_dev);
 	mtk_mdio_cleanup(eth);
+	mtk_hw_deinit(eth);
 }
 
 static const struct mtk_soc_data mt2701_data = {

-- 
2.53.0


