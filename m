Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797681921;
	b=ymBcLhwJ4qEqLakglK9oCCNHEvYHoNlMOG3xtW8YCXkfSVbCQy2lOIdJenEPlZMWZHLg
	 y1/6bTUfBbi5H5JAasmFG8bzRyfF951MOjgWrkUPeS3DN6iE/FweGIqcWEUDS1Jq27XnG
	 49VhcIz4LBCAfwlTmAGE/ucDPD+raBW8ICa/QRp+PKI3RQar29hbjJIjFRl04WEW5E2oS
	 TGGdGrKQjhgV3ESKsdoxPPHlBqHgGrGbhSP+ZMeu+IMTPYw3Q8S4uvsPpVIUpnvcobADE
	 7IrC0v33/Bjz+v2RzVtKEhBFZjiT6pGJDvz7BJVVYDtWNjFQsklTBCiC5PnniT9vKIw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797681921;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=PhWIUXj80+Xn4QEt+EBsj2BEoI7J3mU6y6PZMXVjMNc=;
	b=yICEM/6pijbgpYaZG2y/wI+brP2h9HFKq0zdGD+UgoXvwpk0EvPvOMMtQDwP1EbWxnsA
	 yud663HYoTtIBFilsy/6i1H4sZJKajgEYYJgo7S0QwjqoctiF0srfScTlvlIJtcT589j6
	 KwGVXKwEjo6h46wHrAJ/7tVDM6SQtV8hsIhwRHbExLfsYw3AgM0cJb4ghmKQEnZaGqlgG
	 DrdZgAGakVk+CO4gtAW+5X0wvvPsF9iERuU47Q6x6Xiv3GN4zeaGRK/s3yRAGnmMGe4du
	 gSGmlleY4syhkeojx6CktjkTEJ4RRNqzRRtP8GZaAGgVSypsPYGDRvR2lYKz151DXNQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kddlE8Ud;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E36EF606A693;
	Sat, 19 Dec 2026 12:05:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kddlE8Ud
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797681920;
	b=IgLQGNdqQ09WIm4e8G9a7DkpjudrmIwik/LEuU1DWSwjScQMHvJaQTBFOtC5VK8755zy
	 4GST1agqY1U50/hezwMLCNLGRsU0dJd7SJKQVSVPf7Fp1rq2hdRJcBlz1RC+UYJpUwBZY
	 coEBLJ9uORiMAWCOuBX6ezUOwVylIba426hpnSw3PdF83rus7ySrB/TAFzqwRcngO9gIX
	 ePtB3zDZPjuDd+cvmiZcw9tmOX/P0TYZZD8rw35sikDMsRmjCGVlyzsufcLnD4yvEIiKe
	 rxxoTxSCnY2tPrb71AhhXGXqyRdVFCPNDpMIuUxo4vicmlToJOrwqKFYin6y/ZZ4nHA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797681920;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=PhWIUXj80+Xn4QEt+EBsj2BEoI7J3mU6y6PZMXVjMNc=;
	b=TEtZCPkj+br6w2M2cCqFvyIBMm8dPMmBYBsSPzvU1WfsSn6srd8/F8EKZKhp4XOoY+o1
	 AYZbFrb+cMSVawIhXoqWS98AxGjvpaXIp4cWWNTiHvwEuzSiF5v4MID+1m4+z/L3TEXr/
	 n/nYp1gY1DCYJc2Tvwn7OEhBOCdPAy6j2i2abTXfscltvXJpE2YtDm2BNU4kzH6BRVfo3
	 3DuZhTGPQxWkvzu/C0XcjsQCoAvjJuB2h2SVEJ1M4GZv9R8hJOhu9huIazRZjHmaJx0Ri
	 OgziG6O22/NcKIdsHR+61IlLyvJtDBooj4aTIXAPerAnvqAdFhwKyP4oLF3Pm8fL7gg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 072671F000DE;
	Sat, 19 Dec 2026 12:05:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797681920;
	bh=PhWIUXj80+Xn4QEt+EBsj2BEoI7J3mU6y6PZMXVjMNc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=kddlE8UdTmgTMhiYIdaFEdDVraoXFsC79DaXZnT4Kd3lOxzEG1Rg8bMQEwlJvyzPF
	 6ST5hGu+rkGtOxojScEJYhUrvu5caVv/mnNukcmcUVsVyiOvc8B/uVgVtncgdXPZSc
	 1EIdOuXPmCOQxzZh8Oa2Me3URgjJJE05h23JeLP+akgosTtw8rvmDXZOGfIlfIJN8y
	 X8BCcdYOVYdGFJlWPFJprK0jNg9+Jav6F8KQlC3i3aP1VaHFGZWCpnflmc52y71aI4
	 4llIG+cAkiMzn7wUmxIkqZk+dJxXCCqlXIcFpY3lgXtCT2gbJjjZv1IjeAXcxnW8tb
	 rExTXYwgd8V7g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6EAA75587B;
	Sat, 19 Dec 2026 12:05:19 +0000 (UTC)
From: Gleb Pesin via B4 Relay <devnull+dormancygrace.gmail.com@kernel.org>
Date: Sat, 19 Dec 2026 12:05:15 +0000
Subject: [PATCH net v2 6/8] net: ethernet: mtk_eth_soc: update XDP without
 reopening the MAC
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
Message-Id: <20261219-mtk-eth-resource-fixes-v2-6-0723d5df86db@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797681915; l=3360;
 i=dormancygrace@gmail.com; s=netdev; h=from:subject:message-id;
 bh=NZt/TKBGRGUFpLQOwGASugt0TPQ67rXGJzSBvHghnKc=;
 b=P9jAxPBiV64EnNhSLWhDYwB4XZIZaKEomcNwqqJShS0z+9PhkLgVwWOGTS82l6e97woXzOYWw
 Xo6BKSdw2CiB5BFjo93QpSb4tICPwLAxvKxHAWPTX7iQs2nQvKbe6wo
X-Developer-Key: i=dormancygrace@gmail.com; a=ed25519;
 pk=A9dcnfxBrYDlj5dPQTucdRt6lwNSvfpq1s18faLUrSk=
X-Endpoint-Received: by B4 Relay for dormancygrace@gmail.com/netdev with
 auth_id=1799
X-Original-From: Gleb Pesin <dormancygrace@gmail.com>
Reply-To: dormancygrace@gmail.com
Content-Transfer-Encoding: 7bit

From: Gleb Pesin <dormancygrace@gmail.com>

The page pool is shared by the MACs. mtk_xdp_setup() stops and
reopens one MAC when enabling or disabling XDP because the pool
DMA direction depends on the presence of a program. If reopen
fails, IFF_UP remains set while that MAC has no DMA ownership.
A sibling MAC can keep the shared ring alive and wake that
port's TX queue. If the last MAC later closes, XDP redirect
may still reach an already freed ring.

Create page pools with bidirectional DMA mapping from the start
on NETSYS v2/v3. Program changes can then use RCU replacement
without stopping either MAC. Reject native XDP on devices
without a page pool. Detach succeeds even if the device has
subsequently changed MTU or HWLRO state.

An AI code review agent reported the half-open state. OpenAI
Codex (GPT-6) confirmed it with a failing-reopen stub and
IFF_UP still set. A QEMU test with real BPF links attached,
updated and detached programs while two synthetic MACs were
up. After this change no stop or reopen occurred. The test
used fake MAC hardware, and kernel selftests did not cover
this driver. No NETSYS v2/v3 hardware was available. Using
bidirectional DMA for ordinary RX traffic needs hardware
performance testing.

Fixes: 7c26c20da5d4 ("net: ethernet: mtk_eth_soc: add basic XDP support")
Signed-off-by: Gleb Pesin <dormancygrace@gmail.com>
---
 drivers/net/ethernet/mediatek/mtk_eth_soc.c | 27 +++++----------------------
 1 file changed, 5 insertions(+), 22 deletions(-)

diff --git a/drivers/net/ethernet/mediatek/mtk_eth_soc.c b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
index 5c3b3f0d776a..fc8ac7c73cbc 100644
--- a/drivers/net/ethernet/mediatek/mtk_eth_soc.c
+++ b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
@@ -1900,14 +1900,14 @@ static struct page_pool *mtk_create_page_pool(struct mtk_eth *eth,
 		.pool_size = size,
 		.nid = NUMA_NO_NODE,
 		.dev = eth->dma_dev,
+		/* A sibling MAC can enable XDP_TX while this pool is live. */
+		.dma_dir = DMA_BIDIRECTIONAL,
 		.offset = MTK_PP_HEADROOM,
 		.max_len = MTK_PP_MAX_BUF_SIZE,
 	};
 	struct page_pool *pp;
 	int err;
 
-	pp_params.dma_dir = rcu_access_pointer(eth->prog) ? DMA_BIDIRECTIONAL
-							  : DMA_FROM_DEVICE;
 	pp = page_pool_create(&pp_params);
 	if (IS_ERR(pp))
 		return pp;
@@ -3796,35 +3796,18 @@ static int mtk_xdp_setup(struct net_device *dev, struct bpf_prog *prog,
 	struct mtk_mac *mac = netdev_priv(dev);
 	struct mtk_eth *eth = mac->hw;
 	struct bpf_prog *old_prog;
-	bool need_update;
 
-	if (eth->hwlro) {
-		NL_SET_ERR_MSG_MOD(extack, "XDP not supported with HWLRO");
+	if (prog && (eth->hwlro || !mtk_page_pool_enabled(eth))) {
+		NL_SET_ERR_MSG_MOD(extack, "XDP unavailable on this device");
 		return -EOPNOTSUPP;
 	}
 
-	if (dev->mtu > MTK_PP_MAX_BUF_SIZE) {
+	if (prog && dev->mtu > MTK_PP_MAX_BUF_SIZE) {
 		NL_SET_ERR_MSG_MOD(extack, "MTU too large for XDP");
 		return -EOPNOTSUPP;
 	}
 
-	need_update = !!eth->prog != !!prog;
-	if (netif_running(dev) && need_update)
-		mtk_stop(dev);
-
 	old_prog = rcu_replace_pointer(eth->prog, prog, lockdep_rtnl_is_held());
-
-	if (netif_running(dev) && need_update) {
-		int err;
-
-		err = mtk_open(dev);
-		if (err) {
-			rcu_assign_pointer(eth->prog, old_prog);
-
-			return err;
-		}
-	}
-
 	if (old_prog)
 		bpf_prog_put(old_prog);
 

-- 
2.53.0


