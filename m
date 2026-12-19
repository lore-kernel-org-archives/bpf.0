Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797681921;
	b=OZe9hgQ46Bqj6r019TpKrK8Jc5keAwRhU0DwAPQOHleR92xbEty+QyZWokqj9KyAiPQN
	 18X4UTtw++g62ECs/xmB8m6fJHK73FJk4j6mSboBFhWRxIL3xgUSl9zwNwxaHkqVcEjKR
	 bwsg0Xp4FMTpQKIrdM/elZIjhze3C/JuUhPNJwaIjrZ3jc2pooA0AiUsZDuctY+GZWGXo
	 Z1Qy6xT2uxlayjAu+WWhplZdzc6axDwzVENUG+LBOQa6rQPVJFN+Tm74Z0lBlD+N7xhpP
	 eYq1ypVKINroBj5FjUHl923RnNbApSMu6jhRyLk0/B1Y1hIABBfwt5Xpu5Jvy+7XFJQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797681921;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=1WmP/tlmMh9o3UuYZg8dNxTUu4yt8d58rdGqZcZZF8w=;
	b=hXUJoYfAx2S5uXHt1nG+ZIYVdmVGrgtDPA1smoTgVK2MZ4R6QsP5/zPY88xQ78uYn3U7
	 /h3q7zYsTJeTenMReBOoMToKE721W8DgDwNHuaUjQCR4RQja7OWyEUrGI4vIwnnXWxOp8
	 4q/nqiQEzZg6p6NM0rsRS87L87Qacisqf52fWuwke8kqibktMRXclSqcP3wPbK16/8GNj
	 z+yBMj5GIf6a6hAU32WebQAiBOGPtoa0uNbyldMsPWZA34p7/LOFf7T08KUEu7H3S4RUt
	 qHVlZbL7bWYT0ND3Xa6XFaRdO0WYNAz9crq4KOTPBk1kCBtpqyEM+bpONtWoM0ETUBg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LpnGtjS3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9301660A2603;
	Sat, 19 Dec 2026 12:05:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LpnGtjS3
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797681921;
	b=DnXZKZNBcxUxnuBrgCm4g/3DAJaX3WxP7khY+eq0jehSsMoD4+Yxvo3/Q/YAJkhiSMWZ
	 zGJ/9DogKNzoaoWjOrG7slDfR1OJoJ/UbK6OC4WmTNV6NDqD5DEaXDvZU5YyZmy9PlV5A
	 MkWwLnOvwx//eGX0+0v8SzRc+nUYUdNvJBE3SzDcgiIasZeZamiRkuyTpsFYSiHXe7r4h
	 hHjocaTn6wda7q4GRNhnR+/EtxTD5LYFRXIRa1c84N9Hl+sQ9u2DNIZzAeDm/K0mJGi0H
	 Ja47VjDW3wVFvbrnjuMODICH8LkBFrV4oDW5+4usTGw4/Bv/8MNFNA+cuLw00UMcdhg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797681921;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=1WmP/tlmMh9o3UuYZg8dNxTUu4yt8d58rdGqZcZZF8w=;
	b=GiQt/l9UN2U/Gj74RgSD7HqAgPHdc2o+EId1sTwhM7m72g3rvjiL2Swfmb+AqmshgHmm
	 PsBAWs130TrZ9uXRgXBkCD944Uo+oR04BmICzdtWKq/9gMJVBkGFyh0O13tx0tMGj3dv5
	 2UaoIE/mcDwUjgpO3AEojBrqF8M5PbuofqQycQfBAgrPGKM19bFxWVPN2KRBUJZn5tevx
	 qs2oEZ/KDbqMZJNDFr7JPf84/BVJOKQ3nJmcqW80y6iFYy3qH2O5AHHoIA73/zszMmv99
	 fByVbrCO+fTSWhKeU2S4UbcZxuX+fNE8u9THMKVcwGE2IlvcoS8dbthTQI7VzBcgSRQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8259F1F000DD;
	Sat, 19 Dec 2026 12:05:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797681921;
	bh=1WmP/tlmMh9o3UuYZg8dNxTUu4yt8d58rdGqZcZZF8w=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=LpnGtjS3byjP5W/uWF+tEdpUit2O6uyw15DYEYU6tZbSPQjME9mttT6o0VQg1kRVv
	 7oJy3NaRTwYRqm391X+mx48FH0yex3KNktxdiabSNFUN8S/HGSofPlaHNF1z4O3rPs
	 6bNpXzH5n0aFcf8asnGwu+Ya1b5zrKJ0CLLvI5ueh3S9pGneTtiYBU9twgbr0+VJfM
	 Wphy+Fo4uOBVL+AWFqWR2gpxMUPTVqotopnylNdSG99wp7eqgi8l214B6+B6n4ooT3
	 jWy4m6m/qc06drOIelNDD2GO1B9SXVghgzZZVyYKDs9/wkcHn/c7ydNdsUVJPg6J1B
	 wx9lhehzkgFow==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A58155587F;
	Sat, 19 Dec 2026 12:05:19 +0000 (UTC)
From: Gleb Pesin via B4 Relay <devnull+dormancygrace.gmail.com@kernel.org>
Date: Sat, 19 Dec 2026 12:05:16 +0000
Subject: [PATCH net v2 7/8] net: ethernet: mtk_eth_soc: keep XDP programs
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
Message-Id: <20261219-mtk-eth-resource-fixes-v2-7-0723d5df86db@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797681915; l=4007;
 i=dormancygrace@gmail.com; s=netdev; h=from:subject:message-id;
 bh=/dCjqktKYDEX939ITopx2a40ugRt1/oqLVAapkwJUsI=;
 b=9t/rm/VCIggevNQaTcRkWs1hLRUKxVZFGmmEmlLhi0GQGSRm+ezSz+BKZVhj6moVGXxI7fBKp
 QzksEYQgrHgAE+GoEtwCGehaTFc40oJtCSBuaCTYFw1ikM6LqDKnvx2
X-Developer-Key: i=dormancygrace@gmail.com; a=ed25519;
 pk=A9dcnfxBrYDlj5dPQTucdRt6lwNSvfpq1s18faLUrSk=
X-Endpoint-Received: by B4 Relay for dormancygrace@gmail.com/netdev with
 auth_id=1799
X-Original-From: Gleb Pesin <dormancygrace@gmail.com>
Reply-To: dormancygrace@gmail.com
Content-Transfer-Encoding: 7bit

From: Gleb Pesin <dormancygrace@gmail.com>

Native XDP is attached to each net_device, but mtk_eth_soc
stores one program pointer on the shared frame engine.
Attaching to one MAC changes what runs on the other. The
netdev core tracks a separate program and BPF link for each
device, so the pointer also needs per-MAC ownership.

Move the RCU program pointer into struct mtk_mac and use the
RX source MAC to select it. NETSYS v1 has no page pool and
cannot attach native XDP; remove the unrelated program
check from its DSA setup.

An AI code review agent flagged the XDP reopen path. OpenAI
Codex (GPT-6) found this shared-program error while testing
the fix. In QEMU, real BPF links on two synthetic MACs showed
the same program ID on both with the old driver. With the
change, replacing and detaching one program left the other
port's ID unchanged. The test used fake hardware, and kernel
selftests did not cover this driver. No NETSYS v2/v3 hardware
was available.

Fixes: 7c26c20da5d4 ("net: ethernet: mtk_eth_soc: add basic XDP support")
Signed-off-by: Gleb Pesin <dormancygrace@gmail.com>
---
 drivers/net/ethernet/mediatek/mtk_eth_soc.c | 10 +++++-----
 drivers/net/ethernet/mediatek/mtk_eth_soc.h |  4 ++--
 2 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/drivers/net/ethernet/mediatek/mtk_eth_soc.c b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
index fc8ac7c73cbc..2dd3a3eb205c 100644
--- a/drivers/net/ethernet/mediatek/mtk_eth_soc.c
+++ b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
@@ -2146,7 +2146,7 @@ static u32 mtk_xdp_run(struct mtk_eth *eth, struct mtk_rx_ring *ring,
 
 	rcu_read_lock();
 
-	prog = rcu_dereference(eth->prog);
+	prog = rcu_dereference(mac->prog);
 	if (!prog)
 		goto out;
 
@@ -3637,7 +3637,7 @@ static int mtk_open(struct net_device *dev)
 	ppe_num = eth->soc->ppe_num;
 
 	if (!mtk_is_netsys_v2_or_greater(eth) &&
-	    mtk_uses_dsa(dev) && !eth->prog) {
+	    mtk_uses_dsa(dev)) {
 		err = mtk_dsa_metadata_init(eth);
 		if (err)
 			return err;
@@ -3706,7 +3706,7 @@ static int mtk_open(struct net_device *dev)
 	if (mtk_is_netsys_v2_or_greater(eth))
 		return 0;
 
-	if (!mtk_uses_dsa(dev) || eth->prog) {
+	if (!mtk_uses_dsa(dev)) {
 		/* Hardware DSA untagging and VLAN RX offloading need to be
 		 * disabled if at least one MAC does not use DSA.
 		 */
@@ -3807,7 +3807,7 @@ static int mtk_xdp_setup(struct net_device *dev, struct bpf_prog *prog,
 		return -EOPNOTSUPP;
 	}
 
-	old_prog = rcu_replace_pointer(eth->prog, prog, lockdep_rtnl_is_held());
+	old_prog = rcu_replace_pointer(mac->prog, prog, lockdep_rtnl_is_held());
 	if (old_prog)
 		bpf_prog_put(old_prog);
 
@@ -4365,7 +4365,7 @@ static int mtk_change_mtu(struct net_device *dev, int new_mtu)
 	struct mtk_eth *eth = mac->hw;
 	int max_mtu, i;
 
-	if (rcu_access_pointer(eth->prog) &&
+	if (rcu_access_pointer(mac->prog) &&
 	    length > MTK_PP_MAX_BUF_SIZE) {
 		netdev_err(dev, "Invalid MTU for XDP mode\n");
 		return -EINVAL;
diff --git a/drivers/net/ethernet/mediatek/mtk_eth_soc.h b/drivers/net/ethernet/mediatek/mtk_eth_soc.h
index 2778bceeb577..db6fb55bf8cc 100644
--- a/drivers/net/ethernet/mediatek/mtk_eth_soc.h
+++ b/drivers/net/ethernet/mediatek/mtk_eth_soc.h
@@ -1347,8 +1347,6 @@ struct mtk_eth {
 	struct mtk_ppe			*ppe[3];
 	struct rhashtable		flow_table;
 
-	struct bpf_prog			__rcu *prog;
-
 	struct {
 		struct delayed_work monitor_work;
 		u32 wdidx;
@@ -1365,6 +1363,7 @@ struct mtk_eth {
  * @dma_user:		This MAC holds a reference to the shared DMA engine
  * @of_node:		Our devicetree node
  * @hw:			Backpointer to our main datastruture
+ * @prog:		XDP program attached to this MAC
  * @hw_stats:		Packet statistics counter
  */
 struct mtk_mac {
@@ -1374,6 +1373,7 @@ struct mtk_mac {
 	bool				dma_user;
 	int				speed;
 	struct device_node		*of_node;
+	struct bpf_prog			__rcu *prog;
 	struct phylink			*phylink;
 	struct phylink_config		phylink_config;
 	struct mtk_eth			*hw;

-- 
2.53.0


