Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797986058;
	b=MpmQxXF17k94jf3anqSnQcxel8+wbu2eziiJeczibM74k5NI9d4miVOSPW2WC9Gjt326
	 XAoODsLtaOUcXAU+LF0eyKnxXJTbjV8xw4Y6sEOoLJCDDgh17yaFLf1+hXG7+N6284V+e
	 idKn6SnJb9CGkdePQLqmrkR+QYyF/3jqpd1qA79/BZtuqImhfsAVFowsFSILpklRf+jJw
	 ozT3JyVJDli9DwxLbJwjmHHWJOMbWCcU6XpFw32+TPcBEi5TVHG+royrCD1qnWn3I1cAu
	 w7aArDMgOhRmNkeycp38KtD/tL/BlB8tmTcpFkgJ3Lb7OOrxCfyxff2QKCpLia9cTLw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797986058;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=fySdlBccIU5hsaLP1Rt9BNSYbLdHe1RfLvPN/OkqFhk=;
	b=pbN58GuyElZG5a7igffPBx1bB0sukeoGIb2eSIja/Jtws3OOopvxEjuns5CgNC13JN02
	 q6xedoG/izDehCjSIbxYZ86KqN4UhvsSjgE17L+AlZ52lt0UQl3rvZoSXaBSJSFktZcVa
	 cloyGqnzeUnEdphsVyzJ8OmvIKi9KUy6KFWKuWMD9zmo96VvrydaNWfSTuXUfyta4K/oF
	 9fxkrYmH9noKqzXTrwilp7FscSxUU6aAuUXsaMejOBosk4gzH3IduV4o7tevy2R+egWGy
	 0GPFwIlFfMKIlP8Bjz9GuxLv5jrrJPW/zq0cQp4t8Gw25nv2nR10Ic8opjdUQonWkcw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d0CpovBt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91E56606A339;
	Wed, 23 Dec 2026 00:34:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d0CpovBt
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797986058;
	b=AmTl5hjgTeytb5iqwOfJeAHrHMvLmAuYfHiSJVLKKEWqs7j+jP6ZSujdnvB5PLh3nsBY
	 Mr9xJYbIOmYVMYSX9HHPc8z78IkWgqGPJykmChYof2Sq9bRaWwjmPYXhiIVKpCTSV1J0L
	 UpBUWWw2gzeqS9sWPKCruMA3fta0C9JP1520ohYEbWr0MiX4M6mveGNkq1ZzDeqx7aX34
	 m3gboOFmyLVYR+VQKXtbSE9YSNnRANENzJi5n2E9/CxshyjAg9RGYd+CopCGNXGcf8E+E
	 Q8XPQISXBAvonZljCPoPu8teE1vrBGI1E9hvWPnL6XQeTxYVhT8rdB534oKbTCmxT4w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797986058;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=fySdlBccIU5hsaLP1Rt9BNSYbLdHe1RfLvPN/OkqFhk=;
	b=PnfiezMcnO1VRAyFHldWKglG7o32ljU8HvWEbbRul0GZiBw//gn/tEHFcV9cydKa4mlr
	 UNDSclKTtap7B6bbr3Ei/4zNfj5R4wCvTHWITgcb1eRy7oT7M+rh+mBIDgFQ1MQadFZKd
	 XRbB+liG9DSxGBjt56W6d7sltFcwxXZpFDyqFM9WxVvJXNv0Oqp+55lKKOR816mE3YA0z
	 tAKxvdO4+Aw3DYwPA+UGBLwIoK8eF18Q0bbL7y7CS1yKU8AVGlHM3//hV3HPMjoQwW8YJ
	 BqQ26Xw5Sq0ABl6m/ifPI8FCiA6z3EmPhK3mZlGgIHmVxiVwqLEEsqkYGbS7XZhMXnA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A636E1F000DD;
	Wed, 23 Dec 2026 00:34:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797986058;
	bh=fySdlBccIU5hsaLP1Rt9BNSYbLdHe1RfLvPN/OkqFhk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=d0CpovBttVp5Gf5Vp66AWL0DKKZNEpn3tCVUN6uMh1iATLCCMTGYUNZcoXQxudmQh
	 AOa8h1bBxCFdTldRW2dnWOLjlWwY38ItYUrRwpEN//d9Ll+Xh14eqJlrS5T2umMkWC
	 QwLGmy73K2NVT7KAhp+x1PLmknXxpViN9Iw6gPLmRq4LfqHGo/+8YLYz6vTYGSW/mR
	 sQkp8nqnE0f6PVWreeYysQHw1dRQZMWmfUrUHHb88UUSNTdxd/dUhVnk6gZjDxLGtd
	 tfYpbPb+q6VD46OREO69LUvLT80RHht+hMXYz3S0aVhofHswxujZzabmv1JSYPuX+8
	 Xa+e9Mus7xB5w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 33A9F56C7F;
	Wed, 23 Dec 2026 00:34:17 +0000 (UTC)
From: Gleb Pesin via B4 Relay <devnull+dormancygrace.gmail.com@kernel.org>
Date: Wed, 23 Dec 2026 00:34:12 +0000
Subject: [PATCH net v3 3/8] net: ethernet: mtk_eth_soc: disable clocks on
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
Message-Id: <20261223-mtk-eth-resource-fixes-v3-3-1d01af3e6104@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797986055; l=1877;
 i=dormancygrace@gmail.com; s=netdev; h=from:subject:message-id;
 bh=RbMbUWAZPOMB3C7bfCByLgAJD6Ko1AidSa7Qib/FfN8=;
 b=AT7QycrBIY52/oqzFNTYwnZxgl/z5Q8/CflorCg8+hnruOvFNX8+9uaBKJ3P3b7m4VyJ5Y9WN
 3aMVAIeOvMRBPAsCc5JBok/yy6/nu+Zj4G996zw8kyNS2Tff+h3Wm5K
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
index 8880416632ec..cb237372aef1 100644
--- a/drivers/net/ethernet/mediatek/mtk_eth_soc.c
+++ b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
@@ -4200,7 +4200,7 @@ static int mtk_hw_init(struct mtk_eth *eth, bool reset)
 		ret = device_reset(eth->dev);
 		if (ret) {
 			dev_err(eth->dev, "MAC reset failed!\n");
-			goto err_disable_pm;
+			goto err_disable_clks;
 		}
 
 		/* set interrupt delays based on current Net DIM sample */
@@ -4358,8 +4358,12 @@ static int mtk_hw_init(struct mtk_eth *eth, bool reset)
 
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


