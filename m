Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797986060;
	b=4KEPVVSgUCzlVyV7OVl+4HSY8+r35GylUIgdXwI4FR3XcztRThz51R3ia6Os1CwQcnXS
	 Y+ALO7qJCxb16COS+PL8r30pQ+cWLq26PlRG3EkKdQYxaJsI+EfgNNfWNc1JwgQhwFOyZ
	 yvubEC/WpVifQ4yhREOLN4Xv4nrWHfwlztvkal2hqTgME3gmE65KaozzuccE2XOXPRUUr
	 JgIWpWpF0B3lCYkp8d/WxucSvBbfVNa5zj0lm8SEuBC7y77FOiWz1eZrYE/9v3T9+6zwg
	 NY4vSvza39r8p3ajTEMXbNCPGQkkVvzDJ0RAuJVRQ3cy0nffWwx3gFT2GkHPcbR4amQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797986060;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=2w7QWnn9/fbbPMA4f6mLpPI+ueg1RfGPomJ8SyGvsPU=;
	b=lc0Pc1BlQ0QfNJhlcMHhHv4Io7ARpSYaPsjLyiLzGa8gTaHRI3jrf9HGOD8YlNZRxxZI
	 hUZeFDdvJn2ooIFqSsD8ackuC27z8JvuoRDYLlzaqU9ul2fdK2nemfiQWR5Dnx3rcSXDY
	 yF1do9ny8HdTuDOOy3MZE5WAn2WPZqHqaWloTSk24/xynNiHWvI7rPbRO0bO6XcB8kKcA
	 mFTjrOv8RK+PS/twQA8WUGJwTzka42oNUWK3ocX9lAXiUjV1u+hzLJe6emGzL1dn25TJh
	 iVnk685NHc4G96N47aixAKk/bBVublHOFrsHanALaMMQwDCM1y2IJx75SaZmW5u079Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jve6j4n4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35C9960A260A;
	Wed, 23 Dec 2026 00:34:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jve6j4n4
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797986059;
	b=hiB2xxdsIcaoRflLBJZQWM4XFCkQ/HmLakPh7t7dGTDvRkgCeKtpWc6Zn20GB282ugc5
	 G89UNYE5usOCRuOOzPGVaqBtLdHjZKsYIXrT0GoSO+nbmZsGjNP1j+PZtUxqfE6jZtCOI
	 fn1iibOXNMNHJ5mNSnEYhYQWyWkfdakgqWSiHWH9Ov1LNwCiziSVM6t80XbX2Ngx3syMP
	 vXRagPRqBTqQV6VZ0PC91xZhJEqJtCYmozq3PlAAH9Cq6G92C1SIfdkUDlgC3RBoUYK0Y
	 fiPuX0iBM97D5TSmO54tjD35eIXfmVlriF12MWqTfuZz7UVdBl7BfGZj4EMbti+kWSA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797986059;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=2w7QWnn9/fbbPMA4f6mLpPI+ueg1RfGPomJ8SyGvsPU=;
	b=3LKX3N/MmiDTWD//ZJ/ENrnO2VJNzckOUAJwuIWD6wQvhMxv/7RnSzd0q/WUQWKbyP1T
	 mvT4znCB08DLZEFkNDnIBgJ2i/eqMQHSiwraMc7QaSE+5qelYKQClf3qgfr/B0R0X9OOi
	 LpW6PdSvj5kT/WA8riieUAeUk1qkefxxU6yMM5nedqL8PyIVVzNWoiK0y5twOdz4pENl0
	 43eJU9j3wQ8a9aOhJgu1vRIac1HadeM4xZJXoAr7fnr+4sMlB+ZNnb1hQpXppp3nioaH2
	 z8KBLb02GrJTUy3HQltJYVkDIYuwUgTqkY3ylNB8UPAuM2U2d9keCZeRAg1VH5jIysQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 039201F000D9;
	Wed, 23 Dec 2026 00:34:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797986059;
	bh=2w7QWnn9/fbbPMA4f6mLpPI+ueg1RfGPomJ8SyGvsPU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Jve6j4n4DVKiw8yqoKkfXEF/pL6WwEU0kMn/GxceTq1ncKz1OzqX2pcbgHUkfbT9L
	 SWNxo3aYgvO7rwXVKQa0xaminOXQnxGCAiOccjACrIP9uogt+YVS3CcxaKl8ZUiDI7
	 91JRUqhJn7hxf7sIU5Z3TwyUZyR244JX3jCu+y6Qr9H/Rjs6dfRjFNB7nLNi0lelKZ
	 toHcmIhFnSSZsBJ2GjHywhvULH+1CMxgMpUqeizn5CkfZsqOoFF3fEd1cIzjKlY1T1
	 UXZU5ZXWkUydnXnU9RXNrnUuhw803o1w0JMW7HMe+MOC+a6cGUjdwmpNwTb2RuLF0d
	 JMSrIyZ8YSdqw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 20FBD56C8F;
	Wed, 23 Dec 2026 00:34:18 +0000 (UTC)
From: Gleb Pesin via B4 Relay <devnull+dormancygrace.gmail.com@kernel.org>
Date: Wed, 23 Dec 2026 00:34:16 +0000
Subject: [PATCH net v3 7/8] net: ethernet: mtk_eth_soc: keep XDP programs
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
Message-Id: <20261223-mtk-eth-resource-fixes-v3-7-1d01af3e6104@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797986055; l=4007;
 i=dormancygrace@gmail.com; s=netdev; h=from:subject:message-id;
 bh=PB8B2wKYYa6wyrfomE8tI1s5MpV7v9SSXlvS9qwM+SI=;
 b=1oYAjlYO4Eql3kKuyHL1kn523zGLwQmU+WkofEEmO3a9MLBSXRYm2KizJcqqWuy51XXLG//nE
 rVMtSIvlaTfDghd95/bM5GlBdUJLVLHfMyuL6nyv6n5e+zY0+dCztUW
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
index f8d36e0271d3..503651209071 100644
--- a/drivers/net/ethernet/mediatek/mtk_eth_soc.c
+++ b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
@@ -2164,7 +2164,7 @@ static u32 mtk_xdp_run(struct mtk_eth *eth, struct mtk_rx_ring *ring,
 
 	rcu_read_lock();
 
-	prog = rcu_dereference(eth->prog);
+	prog = rcu_dereference(mac->prog);
 	if (!prog)
 		goto out;
 
@@ -3656,7 +3656,7 @@ static int mtk_open(struct net_device *dev)
 	ppe_num = eth->soc->ppe_num;
 
 	if (!mtk_is_netsys_v2_or_greater(eth) &&
-	    mtk_uses_dsa(dev) && !eth->prog) {
+	    mtk_uses_dsa(dev)) {
 		err = mtk_dsa_metadata_init(eth);
 		if (err)
 			return err;
@@ -3725,7 +3725,7 @@ static int mtk_open(struct net_device *dev)
 	if (mtk_is_netsys_v2_or_greater(eth))
 		return 0;
 
-	if (!mtk_uses_dsa(dev) || eth->prog) {
+	if (!mtk_uses_dsa(dev)) {
 		/* Hardware DSA untagging and VLAN RX offloading need to be
 		 * disabled if at least one MAC does not use DSA.
 		 */
@@ -3826,7 +3826,7 @@ static int mtk_xdp_setup(struct net_device *dev, struct bpf_prog *prog,
 		return -EOPNOTSUPP;
 	}
 
-	old_prog = rcu_replace_pointer(eth->prog, prog, lockdep_rtnl_is_held());
+	old_prog = rcu_replace_pointer(mac->prog, prog, lockdep_rtnl_is_held());
 	if (old_prog)
 		bpf_prog_put(old_prog);
 
@@ -4384,7 +4384,7 @@ static int mtk_change_mtu(struct net_device *dev, int new_mtu)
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


