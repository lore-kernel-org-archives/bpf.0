Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797293556;
	b=iqnXb6kkXPLPBXPT0/MpJQFVsp5G6Vwx8D4Tp+tVjNW/J90sGpzmTcGYKtzonzo1J5g2
	 H2Dlpbdct3heOV+6x4wKCgemPeR+wqG/8e5/uS25HYweMjddq+3q7zri85sIhXcsiM5FI
	 nhdsRUCqefARUcwMehBBZrmMcjDEhGVTSdK61mN4hHbGnxrigchq32T4BlpsJiTZNvCLY
	 uzU3v0Z8UZZl8R5Hy25IpOKJDB9sjbgewahNrxExoKEW9rJMcDhFFlaVTpkvylaBTS3Dn
	 qjmd9wllyUntsQC87Ybl+LABaaqST4Yeloi8GRFz/k9Fs05SxLV1hZHzkllHqWQDCCg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797293556;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=onHg7nLYAp5pbkHsKvFasrIbGXAEq9/tIhXVlRJilxs=;
	b=GgxwxUF4SSWP+NpwIeGY08X7HxTkUpWaf/XxDaDwtl58CXDfGffw1d4tdWn2RbrL3ZlV
	 vKl7GECZ7k/PCWCAA3i3de41nYcdxgzCalaOXxf7CRT/7xn832uUpPnwwtpG72n8I5Hl8
	 G84lZF9vix3GTyyAub2qkR8YnohiLhzTh99bRwsPZ7VvhfvIV8rJeb9b9955cyq5wEwzz
	 pF1S5ukHyx3jT/NIiiP2FjeqtKRoGpmui+yKP6hOYTsH32hjrbFMhQj/tVm0bMUrjPfYS
	 yMQv1E8XmDkT68+eLKSHRwU5FWgJDefWQHtseoblFcf5PQCzbX1ARlhsYEbuYyNtfNg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l2jr2p7U;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A304F606A336;
	Tue, 15 Dec 2026 00:12:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l2jr2p7U
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797293556;
	b=p3OltX4hETu9vd09Cqw8aC+hLu92szZNSxAu4KPVIkgtgmNC/U2vATM5GIErtYlvozMZ
	 pTh9vNK6Cz8QS+LY/kY/EWhWmKPhM8ZHX5bxLUH3bApWx/+a+dYvl0G7Bx9tkYfHkn0qv
	 PzwD66dPUy0MUMpFPrnmH8Y/5sWz1yvK31R3DTUf6kbpBUI9DF2YDVuErJ9/7B1QV+PHc
	 Jky8ZyaB8yV1zUXc7rhIUMK8bWiR/YbM1GknUTlBuGhqOyx/6S+uj/SfEf4jZtN/e07Sy
	 +EtYmGmON1ALPGAJQgkicFTPaVgACw+9mUfK7kVBJava/C/OEQHtNUlxj1sk1Bu7/jQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797293556;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=onHg7nLYAp5pbkHsKvFasrIbGXAEq9/tIhXVlRJilxs=;
	b=TQmNMxn5BG555Q1k5fMi6EeH3GwJBF1+2SlOcpv2lE/5WyhXz++RpgLvyub5LHdbHGxn
	 rOft1Z2iMO4XXsm8f9HD8JKBGUZ6KZbMw4b+W9VuTnsbj7BdG3cFK5SP5dMZs5q16wb5V
	 ymyVZM6+3rMS2WzEeKuONul1mcccVwmFG+SV4O4gY2xRk9PhBLDGj9bODThmytyqDszTW
	 CPNJ6RWztbZ7VpjmSJk3oSzz195mi8hL/kOhDhMMi9Hca2swZtxsDVLCUiJGYxcCdGSJG
	 tIVRhcBsu2w4rswvBJC0fopvPdvjSYetfWlbVa9Xiqd6fpE6xuL5a95iW424uWb/RZg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 23A881F01566;
	Tue, 15 Dec 2026 00:12:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797293556;
	bh=onHg7nLYAp5pbkHsKvFasrIbGXAEq9/tIhXVlRJilxs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=l2jr2p7UJxOHNqjL8mwn/2K/SNwQASGq0qU+1s0X9usZmK8tXniVyHUnvU7XvwOb/
	 7PdGa96ViPfIe2vFD1MaV6PkpDpc7DxXSTEP0sMtkst3Blx8NWapztw8sZ5Eb+0oBN
	 QpsQ7cTHxlGwgCqxsczOP5gS7MduSUGy2e/+Xi8g+ZRqsHQ2bqajiLwngzSf9BouKI
	 TnNGH+ygVDTKrWm5Zg+fsa+piKSw7JwfqS0jIZz0QPaGAZ4c0gysPJ/Ncs/tVZI3ym
	 jPkkl627o9jJQ7r+s2ZiqNsOWoHzuu8rw06zkCwxYb5G5GdSMvjVoNmiC+NVpqM7yF
	 b08Kp8UtCwmew==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A0F6C53E33;
	Tue, 15 Dec 2026 00:12:34 +0000 (UTC)
From: Gleb Pesin via B4 Relay <devnull+dormancygrace.gmail.com@kernel.org>
Date: Tue, 15 Dec 2026 00:12:32 +0000
Subject: [PATCH net 2/3] net: ethernet: mtk_eth_soc: track DMA ownership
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
Message-Id: <20261215-mtk-eth-resource-fixes-v1-2-e5e84e87f940@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797293553; l=3050;
 i=dormancygrace@gmail.com; s=netdev; h=from:subject:message-id;
 bh=u1KAzBEV9/uFRiOVYy/UGxvHxAuMYy5WodmiVv2+o3g=;
 b=FnWWaCDvNRJjksPflKqrsGV21m7tLHV1m8C8/Jg0UUsod2xS9KJp94jLF1hprYqgwKmUxERsz
 RMFbXVdMq1dAXwWbOGYYW3Mkcq469MhbdWNZjhcoJoAgODhqmOJhpQM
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
global count alone cannot identify the owner. This also covers a
close after mtk_xdp_setup() failed to reopen the interface.

On kernels with DSA metadata allocation in mtk_open(), backport
the change that moves that allocation before taking the DMA
reference first. Otherwise a failed open can still leak a reference.

An independent review with Claude Opus 5.5 identified the extra stop.
With OpenAI Codex (GPT-6) I reproduced it in a host harness using
the driver's open and stop functions with stubbed PHY and DMA
operations. Failing the second PHY connection after reopening the
first MAC disabled both NAPI instances. With this change the first
MAC keeps its reference and NAPI until its own close. I did not
test the failure on multi-MAC hardware or run kernel selftests.

Fixes: 656e705243fd ("net-next: mediatek: add support for MT7623 ethernet")
Signed-off-by: Gleb Pesin <dormancygrace@gmail.com>
---
 drivers/net/ethernet/mediatek/mtk_eth_soc.c | 6 ++++++
 drivers/net/ethernet/mediatek/mtk_eth_soc.h | 2 ++
 2 files changed, 8 insertions(+)

diff --git a/drivers/net/ethernet/mediatek/mtk_eth_soc.c b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
index cb8cc2f33be6..e4061e150714 100644
--- a/drivers/net/ethernet/mediatek/mtk_eth_soc.c
+++ b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
@@ -3699,6 +3699,7 @@ static int mtk_open(struct net_device *dev)
 		refcount_inc(&eth->dma_refcnt);
 	}
 
+	mac->dma_user = true;
 	phylink_start(mac->phylink);
 	netif_tx_start_all_queues(dev);
 
@@ -3749,6 +3750,11 @@ static int mtk_stop(struct net_device *dev)
 	struct mtk_eth *eth = mac->hw;
 	int i;
 
+	/* Recovery can call dev_close() after a failed reopen. */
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


