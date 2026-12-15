Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797293557;
	b=R8k+N31KC/ADzAcN40bzZFtMs8ek/7Fqx4tGkxFb4JrACm5pCtir8d6jPX4N2k35vWDc
	 cVedaCvLLiCB4F5qIpVos9FNGCTwCa45vaMgZsHWHkhsIkJegwrYy7SdQwzvjLzmKjdVw
	 8KXIbiHhxAEGjahS5upqDO4OLHp//NIXlr95rRzCpYBDxjArnmeA7knp86B4IQDjb2NPt
	 v9Y8Dqv5vTftM/ZCh+gcPIMRunwKkanirwgbiuKBsGM8woPaAqrAFFejo1CzAQMC8nTpF
	 gk6sz4BQMuTbEZGDlDrcXrwOiixntldgOB7Rp5Pky85PPBK+YbcTAcumlGIRdOvz9kQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797293557;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=N3y7VNksifHi2su2geMeDsHgGsFMRsfp/wXMAx55v6U=;
	b=FtQwLnwOr98XNbEi+FPf714GlakFb34nvLZGGPL/y9WnlzYf5oWQu7YPx0dRlLcp5njd
	 vnQhSb0WKaVH6HyaDrp+zhuuxiNKUEsofC6zTajZ+4ZNgpvAGsmGg2XXdruSpLFSmVyak
	 Gn0hmq8k/irfdWM3nMgCbRmEQGBIJFMHrgeo1PRrSkqsx/YZK1EkniZxHGf6BNhYOf5IJ
	 zrEfNiwkMkz8KN6aO4Rm/1DaK1C4MTk6pSo+CS5q4uQOL57yhfoip0qkskbm/AtTua/La
	 ZA4VuYFe5oN1jSL2et1eEgUlq59xRfORZG1hQwMeCTJvueczMQzvuqlu22duyy+Pj5Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="F/eoOR/9";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4310E606A681;
	Tue, 15 Dec 2026 00:12:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F/eoOR/9
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797293556;
	b=PMhbappjxQwOiREl749ksiV+MkZTTPWE41fpIIHPhffirm329NfrBZc4SZ+R7rIqii7W
	 eHGVfLFao82CqPOD610NpsInFWNEBtFv4k2ynljzyrtzCUyVurbLL9E+8uzjGhnYew7cg
	 DQGLPVm4X4KXWu6yvFupPYCnp3GnkCeaXuoa1Su19aBh/dxUl5u/0mEv3t1fevFZM0v0H
	 dNj3TFDsX1gknkpKxCgLXldz8+EYw5eRCVYH7VFgpU4u6TgkZlpdr8CBIjYKCV7SAfAyl
	 c9bNAutXhUFnnH7qOCHF5tySsu6E1XgFLErw4xCYjAPRgUtZL8qaw/jKgVhEjsefV6w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797293556;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=N3y7VNksifHi2su2geMeDsHgGsFMRsfp/wXMAx55v6U=;
	b=MjUoLc+bg0DoJejGl1ofHpn5EMvT5zxDA4Ngyig2JUWU8OKuAlWaKX9gUDIqjQr/dYKz
	 g3sWyjxcHJ2qbuA8VjYyRc3Sj5+IPYLHc00+x9e4LoOHwxT6C/SMAp0vlbwLNuRkroq3+
	 sm2bbfU5NGKiiMNAZFRttrDnoGgVzzSrI/goNFZyRboRGNixV9wTKH+Ox+/I0qDhK9FWm
	 WE5z7+Hvff2yDu2SXt/cieUQlcYW9Mj6Jmf2TShCFTX0uem/sZuHf5YYkeX1atclnURli
	 3hzNsXqSr8k71jFGXksnBamNMFYf42VcuX1YHPOQTAzwfplA/brDdUeTOQCjC3lN+ww==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5BC391F01567;
	Tue, 15 Dec 2026 00:12:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797293556;
	bh=N3y7VNksifHi2su2geMeDsHgGsFMRsfp/wXMAx55v6U=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=F/eoOR/94JgaG2rKDzg2lv+iQkk+rwel2liPU/e1Eg/Z5sJFesCInyacIekAO304Y
	 QvIuVacrvDHb7OqEV5Ts47OWqLq+E2M0Wpj+Sycl/q5+Lwgqd2iV6XQEWsjsgc0mvi
	 Kdn876ju0WrRHYtgD4Dw8Oqa5m5THcZ+e5vy/U0AZ+8fLK5XhP1ZCcPyOH7+fcHAHC
	 L0UbE4aLOUZKrt5B7tLfSY8p2FmwpPAOY4HzyCKPh5zHqy8TJ97jlbQ/KlSTBidRox
	 yuzVJBR44wzLPGVeO8GAxIHWGFTrHKJE6ifhJlcbuYkMaCnM7pEGawnbRtYnbGdMX4
	 Az/KJd3lftSEA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D94D053E37;
	Tue, 15 Dec 2026 00:12:34 +0000 (UTC)
From: Gleb Pesin via B4 Relay <devnull+dormancygrace.gmail.com@kernel.org>
Date: Tue, 15 Dec 2026 00:12:33 +0000
Subject: [PATCH net 3/3] net: ethernet: mtk_eth_soc: disable clocks on
 MT7628 reset failure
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
Message-Id: <20261215-mtk-eth-resource-fixes-v1-3-e5e84e87f940@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797293553; l=1877;
 i=dormancygrace@gmail.com; s=netdev; h=from:subject:message-id;
 bh=lzKBZNwEd7ieuCXSLFzV9gbA/dzigNhGRY9H5yBfvSY=;
 b=O2wp0FbVTsgRDmcYZNweR7KNmDxiUGsr06H/olVtyffbSrsWMmeoPZsrcmhiKX8e2oEWAzqc5
 2mgUjeZC0DdBmbZqEVLeOQfQo6lZestmTVM9cjK+7GyswnZLdsrINoU
X-Developer-Key: i=dormancygrace@gmail.com; a=ed25519;
 pk=A9dcnfxBrYDlj5dPQTucdRt6lwNSvfpq1s18faLUrSk=
X-Endpoint-Received: by B4 Relay for dormancygrace@gmail.com/netdev with
 auth_id=1799
X-Original-From: Gleb Pesin <dormancygrace@gmail.com>
Reply-To: dormancygrace@gmail.com
Content-Transfer-Encoding: 7bit

From: Gleb Pesin <dormancygrace@gmail.com>

If device_reset() fails during probe, mtk_hw_init() drops the
runtime PM reference but leaves the clocks enabled. Probe skips
mtk_hw_deinit() when initialization fails.

Unwind the clocks on this path and clear MTK_HW_INIT when undoing
initialization. mtk_clk_enable() unwinds its own partial failure.
Leave clocks and runtime PM alone during a running device reset.

This came up during independent review of the MT7620 RFC. OpenAI
Codex (GPT-6) helped isolate the failure path and prepare the fix.

With stubbed PM and clock operations I injected clock enable and
reset errors into the probe path. I also checked that a failed
runtime reset keeps the original resources. I did not test these
errors on MT7628 hardware or run kernel selftests.

Fixes: 296c9120752b ("net: ethernet: mediatek: Add MT7628/88 SoC support")
Signed-off-by: Gleb Pesin <dormancygrace@gmail.com>
---
 drivers/net/ethernet/mediatek/mtk_eth_soc.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/mediatek/mtk_eth_soc.c b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
index e4061e150714..0074b3cb2365 100644
--- a/drivers/net/ethernet/mediatek/mtk_eth_soc.c
+++ b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
@@ -4179,7 +4179,7 @@ static int mtk_hw_init(struct mtk_eth *eth, bool reset)
 		ret = device_reset(eth->dev);
 		if (ret) {
 			dev_err(eth->dev, "MAC reset failed!\n");
-			goto err_disable_pm;
+			goto err_disable_clks;
 		}
 
 		/* set interrupt delays based on current Net DIM sample */
@@ -4337,8 +4337,12 @@ static int mtk_hw_init(struct mtk_eth *eth, bool reset)
 
 	return 0;
 
+err_disable_clks:
+	if (!reset)
+		mtk_clk_disable(eth);
 err_disable_pm:
 	if (!reset) {
+		clear_bit(MTK_HW_INIT, &eth->state);
 		pm_runtime_put_sync(eth->dev);
 		pm_runtime_disable(eth->dev);
 	}

-- 
2.53.0


