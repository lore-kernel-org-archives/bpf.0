Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797681921;
	b=kD44+vXhzhlOVkKIC1fGis/eHdZqDot/InFh6tnLUKcOCNCu0ECXZhto1GyJtcxOJhCK
	 VC9bBRYpttJIiwg+2PDlOfxdvSCZm7/e39pqg0+i8vNrHimaXIJpt8oi98XPFUcXVDlIr
	 /mwcbTJPLnnA1u7FXIbS58m8p0zDSmlatdcU4DDsVx+CAL/aDJXE8qQmgbrMjiTCRpRWo
	 Hu3+f5lolH3r4TesXOHQAs7n6V7gEgYvJ6PXOJP3obLNncBPS+fUyTFueyqL6DaR5RiMk
	 9ftNqYnErlu9vUV/JMa5qSZbAKrcqOAZ7KzwxHedIV37I4prtAEx43abVpEJ/h07CDg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797681921;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=zy1GGdoXi08VYSuEO+WGN82GvTpIql/wR9Sm9QCz7LE=;
	b=26S983Ms3bMALnWBCLIjKmJHk7PXMz/G201rQWyHLDVRgLoJVHngF3nVoAdqJAC8/3LQ
	 MCxENm7aS1UwnMeM4ixhKUZ4va9pGq30PbGVEYwep+cqB8cyPOcQObxhBqjygBW4oz2EV
	 96bNdClz0RIxwWPOOkhD4Aj7+5lQKiRwYuCZ9ajRQm40Wymu11pNvBacQ21ESOXdsVOeZ
	 i/ebxC3OqfNGEW2zVT8FIyrGmAnzLka1+2wFK6cev3w52Mr/JqkTlHo7iAYdUjWl8jDiC
	 BTASjGCX5RMwpm8HBmZ8LRltQHfQl5sdVwsVEPhMF5qh3MlGFFP3+iWNU7i61qE2RoQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="c/+3/FTr";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42C19606A6AE;
	Sat, 19 Dec 2026 12:05:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c/+3/FTr
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797681921;
	b=hK5bROs69jtXPAIL2qmeU97w6UV4GcPROgof383ikVTmf8zQ0a8VrSRnD9jm+99Etk/w
	 MdtbfQ9Ggd+qY89ccMfrbmDVHDCQXV9Qz+7xvf+npTQCz4gB159qz0W+EjwmxXthP21ee
	 OiJSGCTeGGnS9xVaVbptBVl1cn5rL6lOmS1KOvIafbAz2uj3+Uk79Cj/lDGCCIRLwAjkn
	 ZSmjHkaB8KZmUg7juWF1FF+NdjaPcfM9IhwlRvRpcpT+Qt6bpmySNoAa9iNnbyoocna8k
	 QqtKyF1vf73xD7es+I+vu2UNnhITePA4mGdisle8kh2y9s3I4nNUd6vKaJ+gHCiST7A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797681921;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=zy1GGdoXi08VYSuEO+WGN82GvTpIql/wR9Sm9QCz7LE=;
	b=n+ANB0LqW1sw6N2vABpslIzADBjT6z9rc1oU8Z4CTSmOOslll1Tz8f/l10TBa3rljtRy
	 c023Dzh0CP6d5ggyiYhubT+zJ3Ik9w0/I7j9FVRnlNSXHnQGDP4XeRT+imzyafI8AFi4U
	 JDPbhPID6aWo7MdUb1LHFPKcQX/ss+Em4NeOHe48Q1Q57wFWwjyPDZzq5Epoz/1KGaUB/
	 AC6WLWoYTXZ3hmnFED4hlbDKLfGJt79HU3yQEykDv12dOa2VbRcqBfceqVRcjxfbaQVa7
	 PRxMOa2NFKUrqrOcTrIeTGQjFHrf+Yd2RlW/WN/bIrA7X3QmX9g/tmohh8r10I2XUYg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 036B51F000D9;
	Sat, 19 Dec 2026 12:05:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797681921;
	bh=zy1GGdoXi08VYSuEO+WGN82GvTpIql/wR9Sm9QCz7LE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=c/+3/FTrNbtK+BzbDqNt34RfnhqHTij1pt4wUzxzG8drdKGCbd7NmF7KS44SDUyo3
	 bNMsU7SKqWfC0ytM09XOFzYTqIHKmxzHExCJA5FfyJYSsHsP/KS0Wq8cegs3OshSCp
	 4vCjqUUS69hxp4NRkPKpLXCcNMYTTsZPucgRRZ0jLGIxz+2Kv2V1u7lzcstapYZye8
	 HgceAt0GS2tBnVNnOEJnN7UxgBgaSJ4zLVmccgQ4KqFmwdvJGfKQRz3j4cbIFHpaYO
	 fYpR/yVLvU+jpKHLX3fM4LHnPKaUF/OuKgwzB8owzwKgQ+T+qpXx8y9UhAD1RiQKXt
	 zmxtu4uJT1uaA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 36A1C55877;
	Sat, 19 Dec 2026 12:05:19 +0000 (UTC)
From: Gleb Pesin via B4 Relay <devnull+dormancygrace.gmail.com@kernel.org>
Date: Sat, 19 Dec 2026 12:05:14 +0000
Subject: [PATCH net v2 5/8] net: ethernet: mtk_eth_soc: unregister MACs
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
Message-Id: <20261219-mtk-eth-resource-fixes-v2-5-0723d5df86db@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797681915; l=4008;
 i=dormancygrace@gmail.com; s=netdev; h=from:subject:message-id;
 bh=H8QUoID4zHJPfVrVo01ZrvAhDa2rWnmCpcc/3TCKkiQ=;
 b=1TakdOSsfIJdqsNBXjFYueztu2xodAPKySGjhbcJohKCjiTPeYwe0sX/qBKWN13sRNJijr1yE
 L3oXUZa3PHoAjZhx6Wftp9D/NoaeqShrZj6BtAeho/LMTIe8fD+FG5b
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
Keep notifier removal outside RTNL, since that API takes RTNL
itself. The check for registered devices is valid here because
the platform driver owns their registration until removal.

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
 drivers/net/ethernet/mediatek/mtk_eth_soc.c | 45 ++++++++++-------------------
 1 file changed, 15 insertions(+), 30 deletions(-)

diff --git a/drivers/net/ethernet/mediatek/mtk_eth_soc.c b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
index 455235ce3c83..5c3b3f0d776a 100644
--- a/drivers/net/ethernet/mediatek/mtk_eth_soc.c
+++ b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
@@ -4538,8 +4538,10 @@ static void mtk_stop_reset_work(struct mtk_eth *eth)
 	disable_work_sync(&eth->pending_work);
 }
 
-static int mtk_unreg_dev(struct mtk_eth *eth)
+static void mtk_unreg_dev(struct mtk_eth *eth)
 {
+	unsigned long present = 0;
+	LIST_HEAD(unreg_list);
 	int i;
 
 	for (i = 0; i < MTK_MAX_DEVS; i++) {
@@ -4550,13 +4552,16 @@ static int mtk_unreg_dev(struct mtk_eth *eth)
 		if (MTK_HAS_CAPS(eth->soc->caps, MTK_QDMA))
 			unregister_netdevice_notifier(&mac->device_notifier);
 
-		if (eth->netdev[i]->reg_state != NETREG_REGISTERED)
-			continue;
-
-		unregister_netdev(eth->netdev[i]);
+		__set_bit(i, &present);
 	}
 
-	return 0;
+	/* All MACs must stop before ndo_uninit masks shared IRQs. */
+	rtnl_lock();
+	for_each_set_bit(i, &present, MTK_MAX_DEVS)
+		if (eth->netdev[i]->reg_state == NETREG_REGISTERED)
+			unregister_netdevice_queue(eth->netdev[i], &unreg_list);
+	unregister_netdevice_many(&unreg_list);
+	rtnl_unlock();
 }
 
 static void mtk_sgmii_destroy(struct mtk_eth *eth)
@@ -4567,15 +4572,6 @@ static void mtk_sgmii_destroy(struct mtk_eth *eth)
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
@@ -5439,28 +5435,17 @@ static int mtk_probe(struct platform_device *pdev)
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


