Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797986059;
	b=vcF880D90D8pyudNteQg/hDvCa/zikbCbLY4RcQv9RQB/JXQz/npWN7sxsp7RdQVF3ft
	 PXbiQemC55xr0IpQBsjEe+DzBOTC/jQBytXLuWo/1U9ibPBUQc4rSkgc4E2Wot0mknt6e
	 PS4QaoSfTQkeV7L85cqYgBH67D4c4MJ4mphlISD75xvPnyrI27hyCu4CR/RRSrstO0HAU
	 BA11lvYzzIyFa2V4O8IZ8c3VOnegrxy4aHHMQRiQAV+3405iPzDaajTsPa5zjWnZmhekJ
	 40FzY8HcpcxihR3hulr1BshKsjy/2ucdAXceZHCUKETnkhXr1mgQxaS7uh/kYNvmWhA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797986059;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=WPI81DnA0a/8J8G3kLgp+bjuAjqwr9l41ZW/Lws41RI=;
	b=o5LnCNQEy2IMHc8GDmZr+5PzUIcUjrCF9OY+WS1sTBRuZZZMTbRP4zrF3Z9YnAX2zJg7
	 sJILBZ3+rDKj3wr4DKFaQ30FaFSx0eJZTeXxsLYnW+F72GcJrQPSaZf9ecttYkScysmRV
	 nJef91U1/X5xcTZ8b87dnuedFf3Dp8s96/oDSlUeUE55QafdJwpjZXfwiHt+1sOlIHskM
	 apFHvzyVRrr/FEVsm/fb6OtQeCHZti9o4zEIuIacI+1BCScOwFNgCKAWn5KNx8VlDTgiz
	 9b3n30qw7bJhuWJXxdV5Vk2xFOGgWH6z860wid2UpjNDSHyZjmf8tEolHMixzPcMkMQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GsddyhLG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56F9E606A698;
	Wed, 23 Dec 2026 00:34:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GsddyhLG
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797986059;
	b=J+ji0z4qxXbIOHvx4qJSb4NgWTl2YmwgQa4Ww1ubWBxEm2sS4ZakSQumg2suhniMbVFj
	 3zw0DAhQO3nNdOqABIY8ieOnRCSQMWJSEh1MQHJVdjQ0SPzyI1JmwVUB3ltxYLdGKY/K1
	 kIdIkz3Vc6vg4RvJeqNh7KzBTrn5uydVF79p0qDJW+qXHi2k16tLrfPgqZk8UDCE1Ol2g
	 Tt/qaY4HDa/19rxL0KRRi99b6Qcj4D0K9tsXX7L1OC4XPFyWWFv/joH4LndTeRAtHI/Vm
	 GJ8QGSxVHuVDfX6R4/TGyk0eqogHxAZFDXBCQ6V31oxBmObJfiDfeIh4WKfrMamfwJA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797986059;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=WPI81DnA0a/8J8G3kLgp+bjuAjqwr9l41ZW/Lws41RI=;
	b=BTcaochxWVvWFvpznD2jq1jnJpYZ6cW2/WoP37hPoz8iUXuazV1tLAfKezHoCZWcl0dV
	 P6AYuDRApa+t5IqNSgptBe3cp8mvE0kNtxTQcAwEXlPXh6oESeZum2ND/YZB5MVdwlzAz
	 U+NuXGL7mGe+r514z4ZQAweiDLwKA4zX0J7d3GiVYmJO8yT/slFk7IS7K/Hv0nECh3yzl
	 AYQ+81fztdAjqZxS9NWIHGTgIy95xqMvSCiU3eIyEx3ERM5Gfxh1pWhwYzn/fOMkLGEez
	 BJtMAMRDeo9uaQN9vwK1rf0K1V2F6iPVOSy0etM0RIU2VPHxUf0iOzEB8UAB58B/v6w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3219A1F000DB;
	Wed, 23 Dec 2026 00:34:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797986059;
	bh=WPI81DnA0a/8J8G3kLgp+bjuAjqwr9l41ZW/Lws41RI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=GsddyhLGszuuhyBcB0B32d8eEgJ798o72A6LB/mgVh8qd398FmG2RR1l3T+VfbkHQ
	 1u7LanoheHhzWBJeBiesHls+dcUAOLN5IVS+M04yQgMu9lcXJ6eY3MQTEKueLhiKXr
	 i99Yz/jt2X5PS0dOrsH+jGBKW4fAGh+sNpzG/2EE11+DoyhW6Eu64js61XYPXzuOSw
	 dXadL3wbl/BYptTHCKXBmN1Rr3M+VVue4iVUnbKg98upTn3ODdly040rDXwuwwk8kz
	 1GP2Vv1JYIR3WhjMHWaFA+sISXj5tJJDi9Bh1XridkbPbymrs6UjZmTNhTsZCIjupK
	 uIgr7eX6rl4sw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B455D56C77;
	Wed, 23 Dec 2026 00:34:16 +0000 (UTC)
From: Gleb Pesin via B4 Relay <devnull+dormancygrace.gmail.com@kernel.org>
Date: Wed, 23 Dec 2026 00:34:10 +0000
Subject: [PATCH net v3 1/8] net: ethernet: mtk_eth_soc: allocate DSA
 metadata before starting DMA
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
Message-Id: <20261223-mtk-eth-resource-fixes-v3-1-1d01af3e6104@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797986055; l=4049;
 i=dormancygrace@gmail.com; s=netdev; h=from:subject:message-id;
 bh=srlQ0sIF9vrCRCe8vaRAfR8hMApBdu0lXAhvdEcuoZE=;
 b=Jg2Uk3RyWF5XGxvNjk5JrOcO9hJFDn7uM+AZIqWQ8LcuUnna/Y4R5BlOJ8HrN1EX3TPCAhDvT
 8eIu4YkWwyJBlkPgRFbX6HpxmOpQy+DNB+GL2rcMEEV+ggVfP3TnT46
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
index 2acadebb036e..31f056ff75ee 100644
--- a/drivers/net/ethernet/mediatek/mtk_eth_soc.c
+++ b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
@@ -3571,6 +3571,28 @@ static bool mtk_uses_dsa(struct net_device *dev)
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
@@ -3629,10 +3651,17 @@ static int mtk_open(struct net_device *dev)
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
@@ -3695,22 +3724,7 @@ static int mtk_open(struct net_device *dev)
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


