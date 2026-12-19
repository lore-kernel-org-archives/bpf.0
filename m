Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797681920;
	b=D/+0j+CMI/lCjl7wp2kO04GHgwcLTdi9JNIp3/yE72NT2Pcp7gm/kWjJCh/iuOdSJdBb
	 fx5kJdIcz2huz9W5jFBtmbcAuAr+9J2DIzKIEm7Xd3zTmDOW2B1/UhBMaBZlyvGpq167n
	 WVf+w3uWntvfXrp62a0zd2FaHCLL0PAClJRLtdKsPG5/NgyL4IPSbwS6nk1YcfwAcaykj
	 RSigdKs8eoilE/mK+u3ulJb3SZ66qpPEtIsWfF1HZCy7s+QewNfaKMRna6YjPNmUW59XZ
	 /04PJ0mf5k5Z3NvAWoV+IurIDlJZXHoJRKUH4b3+sG6pmVCFQ/SMU0eEx8IK0ey8Wsg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797681920;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=/3stTEqiSEtZRv6gUQncXidi23wJ1u89BlvgNvxPEb0=;
	b=VRUonQoknU0gQ5zaNT/vYXO5XLzf9Wo2iQ9OkW9dE6+mQSwA7MYMcnwy+M9jgZNt55tK
	 z8aYy4n1MmPPR5+55ewwdT1lZx+oks25n1+mq9o+FX0+EfPzfpA2MkVCjUme0w2VDN72L
	 NT0jxcWcTB5JMz+UnsiqgNZ3+CJLIj8O6xHiak4+s80GqzyHb6JwJa+Mj6OX8X7XtCMa7
	 Qy4kH3Dp/xRoaEWOVuA/KKDoEc7k7SPJb+kcuFi4afLfZb/Yp9u0w+H2dzTt5e0YMSDTh
	 lE4tMb6b+yjajLMZTeR2FsycScoDWmhXyvfRho0CYy9ykxY79gNI12822ENoKmYKCwg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O750GfVP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56463606A33A;
	Sat, 19 Dec 2026 12:05:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O750GfVP
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797681920;
	b=RcJ2vkN5h4tyQUEvreegDGWJInev1Cm3xa42jqtPGjsT+mTrFuHr6Z/aXh5aYsTxwkQU
	 t86tG6hzaF+sJhSnwGW81wlv23dJ/IU6MZ77kDYlqV50fTyefxcubI7VkGPAQ7a2+QY1G
	 fZnhCxWl366p+4CnkJx/oQ59amT1qNqjZIFK/sHxu2IS5O7l0Qm1HNdJOxq0q794CpHKf
	 kw+AbPbDkgLzP7p/Nh6q0EzvsarkfB50oFtRYNSMPsO8AtQS5TQbPL9LLe8xTaqWS36XP
	 3LZqqIkJPjnAi517fHJ3kFX17N3FN6ii0nLosfxnxad9DEiw/917x0vbkxqFJcwgDXQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797681920;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=/3stTEqiSEtZRv6gUQncXidi23wJ1u89BlvgNvxPEb0=;
	b=Y12e/Bq4QugpJCSyAMpSspmtHLuu73Ryc+iBL7Ig3NDxTzDjh9RDdXhvwtnmArMwATJF
	 lVCji+rrFIReqWhb7E+xWs4PzGsmnW7WNRMFoMcmi2UIuv0dPGrAIpdUDzQLPiocWxFLC
	 UuR1ZTSPk9zwZr+SQXyfKxGkAICdufDw5I0+vvAHx0CyBgfVLI1cYEv4DTdmjZiTrm7yO
	 0u+J6d8dDUOpxwVscv8zlRvs37foDrzFqCZ+S2yS+P1puUE82XJpk8a8bxUZsZKHUMryD
	 nVSi65Ps/102VVILVWZLxeSVpKXK0SazUJRaAM69dgDQP2uK/Z0+cEJckAnK78DFurw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 716321F000DD;
	Sat, 19 Dec 2026 12:05:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797681920;
	bh=/3stTEqiSEtZRv6gUQncXidi23wJ1u89BlvgNvxPEb0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=O750GfVPWZ0et21vbeXtJNe97SqAuzkJaUFAaYCBR15vSozzI++rR5Z9xCAFIlf9b
	 R23Bd9vlonPLl0gzRux2N65RFcagVMbdZOW6AUblB11Q/r8VVJMSrgNnghblI08ry9
	 RNNwcujBqBG9ENQVvNW/RjCjhtC/w0uVB4iVJFk+oWYRe89l4+aKkfcLoIsxTSxDNW
	 8HWmkRu2SMlae0xLAMdhucE5vLUcb8QDFJh2tor2YhE7S8mFvfE6naTdLrvj5hpU/S
	 ahvOghR/s/hE4uO41xHD6UrosNd1ADILGeY/fuc0hNTnJU6gWj9IA49RhxzntyVOIA
	 2oTOSovZ642ow==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id EF70555873;
	Sat, 19 Dec 2026 12:05:18 +0000 (UTC)
From: Gleb Pesin via B4 Relay <devnull+dormancygrace.gmail.com@kernel.org>
Date: Sat, 19 Dec 2026 12:05:13 +0000
Subject: [PATCH net v2 4/8] net: ethernet: mtk_eth_soc: drain reset work
 before teardown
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
Message-Id: <20261219-mtk-eth-resource-fixes-v2-4-0723d5df86db@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797681915; l=2950;
 i=dormancygrace@gmail.com; s=netdev; h=from:subject:message-id;
 bh=PoExLSUMz3vraPiq7dD5scnQdrZfa9AsUEZK8VJw86c=;
 b=XsFLOkGoFhZuzKo70BTeku3hIQ8NvPYEhXMKTF8lOyTpOCVtvV8rf5R23SjA5hmY1TESSReB4
 0sYh7fjOa9MB3NCN0axr6GjpQh69ZAaAAee+n/+dXISBthtkHyoBAoP
X-Developer-Key: i=dormancygrace@gmail.com; a=ed25519;
 pk=A9dcnfxBrYDlj5dPQTucdRt6lwNSvfpq1s18faLUrSk=
X-Endpoint-Received: by B4 Relay for dormancygrace@gmail.com/netdev with
 auth_id=1799
X-Original-From: Gleb Pesin <dormancygrace@gmail.com>
Reply-To: dormancygrace@gmail.com
Content-Transfer-Encoding: 7bit

From: Gleb Pesin <dormancygrace@gmail.com>

The DMA monitor rearms itself and can queue pending_work. The TX
watchdog can also queue pending_work. mtk_cleanup() currently frees
the netdevs before draining either work item. A queued reset can
then reach freed netdevs or run after the clocks are disabled.

Disable and drain the monitor first, then the reset worker, before
unregistration in both remove and failed-probe paths. Drain outside
RTNL because the reset worker takes that lock.

An AI code review agent identified the teardown race. OpenAI
Codex (GPT-6) assisted with the fix and tests. A KUnit test with
real workqueues held both jobs running, then checked the drain
order and rejected new scheduling. The test used test-only work
callbacks, not Mediatek hardware. It passed 16 iterations in
QEMU with lockdep. Kernel selftests did not cover this path.
The fix was not tested on a NETSYS v2/v3 device.

Fixes: 7c78b4ad9bbd ("net: mediatek: move the pending_work struct to the device generic struct")
Signed-off-by: Gleb Pesin <dormancygrace@gmail.com>
---
 drivers/net/ethernet/mediatek/mtk_eth_soc.c | 19 ++++++++++++-------
 1 file changed, 12 insertions(+), 7 deletions(-)

diff --git a/drivers/net/ethernet/mediatek/mtk_eth_soc.c b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
index 71d1e05d4bc5..455235ce3c83 100644
--- a/drivers/net/ethernet/mediatek/mtk_eth_soc.c
+++ b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
@@ -4529,6 +4529,15 @@ static int mtk_free_dev(struct mtk_eth *eth)
 	return 0;
 }
 
+static void mtk_stop_reset_work(struct mtk_eth *eth)
+{
+	/* The monitor rearms itself and the TX watchdog can still queue
+	 * a reset. Drain both before taking RTNL, which the reset needs.
+	 */
+	disable_delayed_work_sync(&eth->reset.monitor_work);
+	disable_work_sync(&eth->pending_work);
+}
+
 static int mtk_unreg_dev(struct mtk_eth *eth)
 {
 	int i;
@@ -4563,8 +4572,6 @@ static int mtk_cleanup(struct mtk_eth *eth)
 	mtk_sgmii_destroy(eth);
 	mtk_unreg_dev(eth);
 	mtk_free_dev(eth);
-	cancel_work_sync(&eth->pending_work);
-	cancel_delayed_work_sync(&eth->reset.monitor_work);
 
 	return 0;
 }
@@ -5407,13 +5414,9 @@ static int mtk_probe(struct platform_device *pdev)
 	return 0;
 
 err_unreg_netdev:
+	mtk_stop_reset_work(eth);
 	mtk_unreg_dev(eth);
 err_deinit_ppe:
-	/* A netdev opened while probe was still registering can have queued
-	 * the frame-engine reset worker, which takes rtnl and drives the
-	 * hardware; cancel it before anything below is torn down.
-	 */
-	cancel_work_sync(&eth->pending_work);
 	if (eth->dummy_dev) {
 		netif_napi_del(&eth->tx_napi);
 		netif_napi_del(&eth->rx_napi);
@@ -5439,6 +5442,8 @@ static void mtk_remove(struct platform_device *pdev)
 	struct mtk_mac *mac;
 	int i;
 
+	mtk_stop_reset_work(eth);
+
 	/* stop all devices to make sure that dma is properly shut down */
 	for (i = 0; i < MTK_MAX_DEVS; i++) {
 		if (!eth->netdev[i])

-- 
2.53.0


