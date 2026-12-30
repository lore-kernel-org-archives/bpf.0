Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798669758;
	b=JJ3/dHCVVEPCqNrtBWIYnoWowDxjzWziiCbJZzDVo7K3gP8TeynmFKq/crV2mqi26HLF
	 Ky/mbd2LKfpX7LRW5186xqDgWiAeQiVPjRyogpDErvYqJ1LT3RUvShdiZX+MlSPD3xtmt
	 XzaFEugo+zVPhfgvD/w0AtuS4YrF4zl4z5cONt0mPha9CWSKfo9QwqO1FB37Gglvk0RNg
	 CzufINGLy8CK6IoTUhAnyb9eQ82GV6Nq8zEKMa1Ah/WnQHrsxH1X7HRCUhyxIrAdMUbUc
	 v0a8GYiVe7TPwTZRQYZBL8PL9l82+IIUSI3ljkYqASiEWrGoseElI7rDZBuv1j5Pzaw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798669758;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=sqADsZ9H2ZkCps2xQRxi3Rj1ckgBIYV7mTizvTBzkWk=;
	b=LpPmmbsvYmwXgiilMS3B7SkMe0Rz5TSjJ48SYevLaP716dlUItY8ytnetgzSQ+b8/YPo
	 PDkTs4S/bdrYmRugZL6q/VScWjJKKCkrOt22fa8hTwl/O5uu/p26jnRaHnLHkBvmpw3W6
	 JbbA+PBaJCYWtbIQGlCDaM7Lz5aYTCxDfKo0kVSn6BVKw56Sr0+zpk81dSsH3BHND9puM
	 kkQZYmQ1W6s0PSqgonRA75JJ8EYi2hKzZ9mFUJkTcRpp4kWPqT+zzs0hF2b68K0x8VPYN
	 0Q75SAC+l2S65gca/Y7dcC7I2aHc4EWEncBt44cs1qstGZ5iJ2puS/ZCS9kJ4bxa7ow==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NFua0lID;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E3B8606A690;
	Wed, 30 Dec 2026 22:29:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NFua0lID
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798669757;
	b=2vd7CTb7hUso8RY8OI5BJqdMv8EoP0Pt+7TP+PYC01QclaRUbgssZgLtiNdYjgXPY2CQ
	 D8rl2iEd0jeEOkdsPix3TNvUOytGzU15Chf64I+zzKlpxWyoFc1jlS7jI/Y28kk+3qrGM
	 iE2psXOTnLAnUB0UpoygSxh7/+407GRWLKdvhs+yLS33s3/6JBUbbcT+rzxVX21qLXZJE
	 5XvqMdr681pTexqXqmhzo5aR7u7/Z7lTdl2c9+qedZysU/HyX5kfwJbo5L926krS9Qzrn
	 6VPr/iJuKHUbrBXgiptwfOGTfWneqgNUtpiItYbXjsA0XxG4z9VAQHxamjqb87AR40g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798669757;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=sqADsZ9H2ZkCps2xQRxi3Rj1ckgBIYV7mTizvTBzkWk=;
	b=kD9+2ctmpoyITHNEem6EWiUiW0FeeR1uju4xmH+JqEBTEqLqaS1zsVcyP7NT4f+W+LbC
	 LEwaUtG14A7Suh0L0klvq5zbV+n6Uem0leFr19kube2QKTOJK/wlLk2vBluaIQOwehjVB
	 Nyzi8rvKggZ7AibNkzRpJlcqWf/jOXxECaa8eqWJ7sxT9Cta7+rqsiPkglf+JHZqqsWgM
	 Y5x46FfLIuJnivS2VdIU1jga0RMVHzKMWqKztDo//RwHaBC9M9egB5z09PCg2LG78XPYb
	 AQJHwDnAc0UPglP0VJHV9AQwrqyz+a3LkRrzpKHM7MPFYEPpUS2LJhUrNZ3DCiVN9ig==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 187051F000DC;
	Wed, 30 Dec 2026 22:29:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798669757;
	bh=sqADsZ9H2ZkCps2xQRxi3Rj1ckgBIYV7mTizvTBzkWk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=NFua0lIDKGM+CI16ZG9cWCXqswpLRgpLGULVb+B3SIMtwhiXlMipDp+vaEF3W8Rbc
	 FnSiZuoQHLkfe0F7jIfQ8MdfzqMDITpWhoUgfnuoaLXlMjhqefpY5TynkCg8zQ9ee6
	 F03dxRg+A3DJxNzMbvp/R5PA2lrhXz3WJLhaEPj3YxDldkltTBXIJEcWoqHHRFDc/H
	 jx0w1rR/osIGe+qG4tFF1dkz/xwztm+H846fW4EDxK2tDNVl8dBGXpq2xANKPQDBki
	 G8YRZNOTqmGp4pt6v4PcfgfruDh8sEDpjy1rQ2r8kxSyzc8f7ASI8QrkJ3pb5uNdOO
	 mGsBpfkAwf1cA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 992E958CA8;
	Wed, 30 Dec 2026 22:29:16 +0000 (UTC)
From: Gleb Pesin via B4 Relay <devnull+dormancygrace.gmail.com@kernel.org>
Date: Wed, 30 Dec 2026 22:29:15 +0000
Subject: [PATCH net 2/2] net: ethernet: mtk_eth_soc: drain reset work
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
Message-Id: <20261230-mtk-eth-reset-fixes-v1-2-6c2f84c7ce3a@gmail.com>
References: <20261230-mtk-eth-reset-fixes-v1-0-6c2f84c7ce3a@gmail.com>
In-Reply-To: <20261230-mtk-eth-reset-fixes-v1-0-6c2f84c7ce3a@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798669755; l=3638;
 i=dormancygrace@gmail.com; s=netdev; h=from:subject:message-id;
 bh=8wbXDPP/h9i05fMqbcz6P1DL1q1bHlRdaOmxyVMsFQM=;
 b=zC1RC7xhD1Kg/I0vYeC8BRyi3y6nzDrrx1khEFmBUWGK7mBtDi71HRH4IeNnbkV9RoKQ6rw9f
 V8ba5RaKDu3De/n+h8AAeSBHh+Y8NY4p+Aaw8AwkXR2g5ERn5KXhfQS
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

For stable backports, disable_work_sync() and
disable_delayed_work_sync() exist only since v6.10. Replacing them
with the cancel variants is not equivalent: the TX watchdog can queue
the reset worker again until the netdevs are unregistered.

An AI code review agent identified the teardown race. OpenAI
Codex (GPT-6) assisted with the fix and tests. A KUnit test with
real workqueues held both jobs running, then checked the drain
order and rejected new scheduling. The test used test-only work
callbacks, not Mediatek hardware. It passed 16 iterations in
QEMU with lockdep. Kernel selftests did not cover this path.

On an MT7981B board with two MACs (Zbtlink ZBT-Z8102AX), with this
patch and the preceding one on net: five resets under traffic, ten
unbinds right after a reset and 50 unbind/bind cycles completed. The
kernel without the patches also completed them, so the race was not
reproduced there and the run only shows that nothing regressed. The
same steps were clean with the larger series this patch comes from.

Fixes: 7c78b4ad9bbd ("net: mediatek: move the pending_work struct to the device generic struct")
Assisted-by: Claude:claude-opus-5-6
Assisted-by: Claude:claude-fable-5-2
Signed-off-by: Gleb Pesin <dormancygrace@gmail.com>
---
 drivers/net/ethernet/mediatek/mtk_eth_soc.c | 19 ++++++++++++-------
 1 file changed, 12 insertions(+), 7 deletions(-)

diff --git a/drivers/net/ethernet/mediatek/mtk_eth_soc.c b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
index d6e9f1b1f23c..ae268d3fd430 100644
--- a/drivers/net/ethernet/mediatek/mtk_eth_soc.c
+++ b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
@@ -4532,6 +4532,15 @@ static int mtk_free_dev(struct mtk_eth *eth)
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
@@ -4562,8 +4571,6 @@ static int mtk_cleanup(struct mtk_eth *eth)
 	mtk_sgmii_destroy(eth);
 	mtk_unreg_dev(eth);
 	mtk_free_dev(eth);
-	cancel_work_sync(&eth->pending_work);
-	cancel_delayed_work_sync(&eth->reset.monitor_work);
 
 	return 0;
 }
@@ -5408,13 +5415,9 @@ static int mtk_probe(struct platform_device *pdev)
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


