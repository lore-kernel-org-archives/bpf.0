Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798669757;
	b=FodbWM9XdPDOZYFw08VQP8SBp0BqLvuNCIx++Jtyuxyby2W+K01EmH6eIUUt725c7AJY
	 CBjxQ9Qi+u29/VtE5L4Ws6X27UHNTE0V1ToeDBvMztIcjwG5e6DXZT7xqcZGqCHXKovaa
	 T6UR7mdgHP7YyJWdCDQevckVl2xLGzUnVz/9vvhl/4ZQimLsHyEFX2pzVRjuT5BM7gtSM
	 qMMm5YZSLMqvUl8KPeYap94TGxoEEVmxb/8aznHqgKZVmsc91l0bgsiwGlpms8Vail/NL
	 JGlBDBqUtoM1OCcfoi+fX3NK8u37kXYLgdJyZz8soGc2aOSinimdgVgZ4c5aoZz6lzQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798669757;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=HRqDxMpFBLHIr/PwhoyM64H0ETTTp/5BGrwGXb9jvqE=;
	b=1WBjBJUROalBSo6G3wRj2yVLsPx9etzhaQatNGvtkb/IKnHQvMZ4VkpB7vTU/F+koNNI
	 RQMZyZnwYDigE6aff23F27iYueLIpE9OA3u8N6/t0ez7I489XI0DKWrYH7AmVh/Y5/MjY
	 7LAUsmB6hh4GjMmULpOYKY4soBD1ShWs7LZV8wveA/7Gkdisqb9+lJJC9SQhVVWiU19D7
	 qLyrpkmQZFVBNMvfOUT7Ezkp/mzngW2PgkCDMcMLN3Tqt6lwLkapVnf+dDCYFl1dsfM4N
	 RQOlPub1+024cQIK10n6ibc9h3zeKjGpDKUnppjGWjqJ3zwMZAHBE6tCtBsRALLas6A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aA8UHN2V;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BF73606A683;
	Wed, 30 Dec 2026 22:29:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aA8UHN2V
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798669757;
	b=p+Mjo8YH/jiFRO4ivfN79IXFfpPK1h/kR3U/R0XQi2m+fCSa5GOssdsPRbqGdjxl8o1e
	 T50OgLkVv9vX5h9KR28wFhSlWRSdDS2D2BMEtHWjItJWEq1s9myl01q8LyfI3YpcHXFlT
	 2dSj5H7yEuBnDEZSFDGRuYIJvFh7qsuVLbAh7yefFvcyWzGdj8l3fxmaeSJRwjmFW+8fN
	 vHlfpe2bWdVLcD/gYhu9nScd9EhefwzVnETumUI/5OKMxv3rvMDCEZ4WAWcimnZtUXpjs
	 y7o6ZUbza6Ffa50lHWw9dXNabwRZgR8yjYBHxsIfQ0lxYyLnNn8bgF+CQPGS8R77OCg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798669757;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=HRqDxMpFBLHIr/PwhoyM64H0ETTTp/5BGrwGXb9jvqE=;
	b=jc3NN3RIO/pG7OUiQttG2+ULEW/JB1d6T/MavxrjXx1QrfhMWwhJdUzUdrCsdEaZidpt
	 KBuK+PMlwI0Pco1oJFeawhHkf+uMXp7iwB2GZlJE171QWfZEj6YXOJ5k+mGWKcph5SOFQ
	 iEN/mAFDMl2WFcn0EXKmrEGfRYOQvwnqxiGso3l8Vd4BFnccUCn4GWFn25OQR3kgEshz8
	 Gyfx86wTngsANZHBwEN6lcCG6bpIPgB3DuRrbA//U71aZc/FXLxYFpC6gh4JNNN5MFB87
	 FgK+XhV6qnGr3BKDAnXCxPpQrm8s1agRKkszHfubGyxE9dItCquXNW0sMaf57HxNuBg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id CB4261F000DB;
	Wed, 30 Dec 2026 22:29:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798669757;
	bh=HRqDxMpFBLHIr/PwhoyM64H0ETTTp/5BGrwGXb9jvqE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=aA8UHN2VK2OciFWtXssjSrsBY1slIcSEKb+Rj4tso24dngXofByjX41Vgi5k9g77T
	 7pZ48C6j9bzcgBJX05uLyCVy3L3Ke1y1SdtR2Fb7s4PBL1WQ/HZnysagxcaUe9dmhN
	 thDMzs3tGpdCGJOejic1UWgHYUkFAeva1KFaMd0ZqeV/27v+805G7Wywq/qlys/kmS
	 YrTPcgTao2gttu8+4a1ZqRJyttQd8ct855DexpDNN+IwGhw4RMDkwm6CVfnH44Pl8Q
	 soqc9qK4/AjHzdokXLor4+wayEgwxC7H3YKaMc/JkB0W4fov2cLah63uNS9NuoUx6J
	 v3/Mnohlu/T0w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5922658C99;
	Wed, 30 Dec 2026 22:29:16 +0000 (UTC)
From: Gleb Pesin via B4 Relay <devnull+dormancygrace.gmail.com@kernel.org>
Date: Wed, 30 Dec 2026 22:29:14 +0000
Subject: [PATCH net 1/2] net: ethernet: mtk_eth_soc: disable clocks on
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
Message-Id: <20261230-mtk-eth-reset-fixes-v1-1-6c2f84c7ce3a@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798669755; l=1877;
 i=dormancygrace@gmail.com; s=netdev; h=from:subject:message-id;
 bh=iSb4BCUFGJ5cwCgx/gDRwEY1aYp8TrLNve3/km+Cx0I=;
 b=zUy2q/jkIxDfwA4w3CYNqaUs2bJBm6xgADWr4bxxmP/2XtZCiRkodHjHsSUav+eoUqaPcWvv4
 tHQwlaNzd89CUgcdARaI2YvVL4vmOGQLN50jsDnRbe3EhUEAgw3fuFg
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
index 2acadebb036e..d6e9f1b1f23c 100644
--- a/drivers/net/ethernet/mediatek/mtk_eth_soc.c
+++ b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
@@ -4178,7 +4178,7 @@ static int mtk_hw_init(struct mtk_eth *eth, bool reset)
 		ret = device_reset(eth->dev);
 		if (ret) {
 			dev_err(eth->dev, "MAC reset failed!\n");
-			goto err_disable_pm;
+			goto err_disable_clks;
 		}
 
 		/* set interrupt delays based on current Net DIM sample */
@@ -4336,8 +4336,12 @@ static int mtk_hw_init(struct mtk_eth *eth, bool reset)
 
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


