Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797681920;
	b=g3d686DBssxBVQiXNndjNggKiIriJ3ASONonq0Z9a7esCBe56mbNElKYVw8nhuTFEpnU
	 3SpTdUq5xs7uRQR4HRR7RFBRQ4hPYhxSu/H5SeRVvNQkdsagzSdQLiyLBRuYhkH9Th0ec
	 3kuZgccULxQCwdSvVTFThJAdK/Sa37xVmy8P0C15zaAthnDfaaJC8NkPoo/vjZrYhwUJm
	 91GnH+1D4y8wHHOBpWQ29NnHz1A5OtSqQ+2J3VmNuCIraG7gLYhr7qHvEHhGp43wgTl2n
	 Mfz0R91c59lyppXL76rV4v5zTayv2od+UXuud1mFe3R7FDmOdrmE0hI0+Qraeozf5DA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797681920;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=mMwAoN+PQ3QLbL0k40piPdmV8+ltu4AqcG0Ya7+CEeY=;
	b=goF2hCUQHQLMXg1V8Tz8gdEQDQaoCW0W2NUWO/N2ALM9JoS2EEa4mD7I21xC6lC94X18
	 eWELhqzwlBqG9piphQBdtCNLYBRdKfn62K4Ld+wH/25PLimhlardkqzaM//OxuOHAJA6N
	 t7hSXa1PcldmqmnP6XPpDnLTmIGzz48y81e7mnbFyTBJuoTnN67TFOc/XzaywNMkAeh6D
	 VYy8JfuEoCF53/HRkpNKU5AbCsCQGweCYYKv++nJ74uPeVxqc4kvuGP8PWV2G/asedrCQ
	 Oxs0S68cyX0TakB1tWHQ7dsbk5fffnUQsS3xsJESpNxYZUNpYzmbUTaT6FMQSA4B11w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GwF6JTX7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41B05606A338;
	Sat, 19 Dec 2026 12:05:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GwF6JTX7
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797681919;
	b=XSZgy5x3fv3/EetSAWMn+YN8mhfHrxJp9RkWIji80Lb4Z4Cz5HPUIW8c9ztj4JfJL/i3
	 U32Jwnk0gUrh09S5n5hBRSoSdRq8QOMhUSBI9tb0VCpK08d+pHiibFMgcACt72Jmrm/ok
	 Y1QKkA/2OrJspeyqjYJ4M7r6ZgRU34NXTRus5Zjpx+TpeqG1LdC0ipe6mnNEIJ6JlrpzU
	 B6PaumIuYd1HnNrYNi+JqvKxI/pfzXqJWOIhqwpEoPfUNDwNTYg+xmJ8Hu09CKYbJb9jy
	 MSsoP6/qio+d8fUSEJvpIU06KWAzqaP6/dEHqB0AzKJt9g3UT1I+KCsCx/963/zz5ZQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797681919;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=mMwAoN+PQ3QLbL0k40piPdmV8+ltu4AqcG0Ya7+CEeY=;
	b=SwMhs6fs9IqvqH5KqPXRcU79TwaofzGuLjWeu5Bxd8TXJoaENxSwj9vfgY5vEv1d8Lpq
	 FQ+MggefAK+M+ipZvSBh2d7z6p1/g2lCY3F1G+cPqTrQ6sUs7hSVz7Rexa1YPwnz9JC4l
	 SdX8lGPykyGj7kuynWr5ZqxlntRrs8su9i592MKtPtsAHeuoCNqRVdJQHuyWZnDHey8y/
	 IUkOi+wUfLYr0FZoHWa/1JW2qABi/Irdm/7yFlDp6iwDY6wPMb8rGjCxoo/xOoTrDrtU9
	 4bKnEDuW7GmiJ+bkZEsQ/5VPwiEkjQ//dkOlxbMCm4ZoG9S/0z0fGQ4nuvGqbp9zrvQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 372231F000DC;
	Sat, 19 Dec 2026 12:05:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797681919;
	bh=mMwAoN+PQ3QLbL0k40piPdmV8+ltu4AqcG0Ya7+CEeY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=GwF6JTX7tUES9+TLXMHS9uX56frawZ8Cpcm6ELekN0NR7FaDleP2Y/e4OnBWfFZ9J
	 Hgxg1ccBVzegdbrvpb+6goAcm/Y2uNzYJNqddmnBPJ4d1h3AZ3RQnX2mHmPDCqhj7j
	 HyWnolQcP9ED99RDaaiWu7nPRVuO942W3ohLQFNAZGwNwx4aQ2+q9VdZO1g7ZN42mP
	 CbkvOgDKnl6e8X0fwnjLWKeOvc5QmHQhK72BmDvD7cMlc0iHeNWS/oZCc/XCYl4jB8
	 hS36cYB0HXoRg81UWWsXNjdDbVYKzH1RCIeJp+hSUlQueVHx3OouZLbqwkxc09q6Lt
	 SPp0KdRkJfABA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B6CE65586F;
	Sat, 19 Dec 2026 12:05:18 +0000 (UTC)
From: Gleb Pesin via B4 Relay <devnull+dormancygrace.gmail.com@kernel.org>
Date: Sat, 19 Dec 2026 12:05:12 +0000
Subject: [PATCH net v2 3/8] net: ethernet: mtk_eth_soc: disable clocks on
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
Message-Id: <20261219-mtk-eth-resource-fixes-v2-3-0723d5df86db@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797681915; l=1877;
 i=dormancygrace@gmail.com; s=netdev; h=from:subject:message-id;
 bh=h2jIpPPya5/W3FEZ/7K6i8oL9MI/K6cqxaOZ/7rL3+4=;
 b=Gp00wGVYGdYGRI3tnaq7VkKBwkKNBwepUyS9SN6+oSd0dQdTyAt6/o0i7vbOCwN5O+sOuNzjw
 EVOgERQkbgvCKMGpvfquri3DvuNZo+VdoGQD+pxNLCy/Fg+gYTE5dlc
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
index 0c4446d249d0..71d1e05d4bc5 100644
--- a/drivers/net/ethernet/mediatek/mtk_eth_soc.c
+++ b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
@@ -4181,7 +4181,7 @@ static int mtk_hw_init(struct mtk_eth *eth, bool reset)
 		ret = device_reset(eth->dev);
 		if (ret) {
 			dev_err(eth->dev, "MAC reset failed!\n");
-			goto err_disable_pm;
+			goto err_disable_clks;
 		}
 
 		/* set interrupt delays based on current Net DIM sample */
@@ -4339,8 +4339,12 @@ static int mtk_hw_init(struct mtk_eth *eth, bool reset)
 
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


