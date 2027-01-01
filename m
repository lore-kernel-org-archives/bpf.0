Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798807282;
	b=k3ZBwuwdyEwBG6J72WcvMKJWC1Fid2Da+i215UT+yeG3sfQBcL+h+JuLuC/Ie/v80jUr
	 1WlPVqq83SeXbQ40TN0nVyIJl0T4aEVlKD4ZvouhxfSQ6RwO8aeLRlfgu/p55/byudiIj
	 v2TrPn3OjX9t1Xn/7c27o9PSMjjJ3tGwTH6pDn3jH1G9LU/q7emO9aEa88A573ANHR0mv
	 J47BJ2Rv+GMyiWKrFZeQBHskrUk0CjAAgtcWONpzGXmS/6RvX+Cw/pCgFCKYTAfI17LPH
	 uxfHezUZdCvSSKZ7mXmNvPoLr6apvMd5So805dCDUNzcTZRvnNQaDQpULdh4t0AvM9Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798807282;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=twDBBp9mYB3hytZAaMmmxmiu+dG8m2OzMCKpTMiKl7I=;
	b=eD0ledwiRSx7q3o7GANgLa74+vKCYIsO6fRBH/fYlW5CajOcjD3k+7UY4BCcEi+lgKoY
	 PAWpcjfsTnuSZ3TguH1qJYIPMOzfBBsy9G/XioGLTQMw8GzTchp2YB4e8SKOnHPUKacNz
	 6kOqJIK2Z0dcLO6qkv3ixNSkRgAi/nhdH3yOi9Q2U779p42S2PLL4Mkma1Ifk2nayJpFV
	 sLqp/cUq3qno6Bd6BS3UgFaWAAbLO0rSBv6cQK89JOqbp2a0fC/RJPlwH0Lq6AhzhbCCE
	 jQqYOO2Ol2noLPDuXm7n9JlCKArkoILgw902HRY0YnoAWSSy1+ZjfCLXda4JzV9CfTA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gbz6Wg9x;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC7F9606A31F;
	Fri,  1 Jan 2027 12:41:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gbz6Wg9x
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798807282;
	b=3PzUb2xoc6T7DnhB16kfRrL4YyhP9llD99gRs9ldYPKQllIbULLmrBGLW/p1EQqLd4lg
	 fSK4i/bf4/gVA0eBkYGVJ9V9NxPQbj5O8mdIqWKO0hgWc53/E2QJi2UKSI5o3euDSDWkO
	 rDUlbeBRPz7nEmJFWzishG1lLm5MFDp+QnB5mlkuamam4CdkhWXHCtJHmO6zzPiJoSoKx
	 1MYTrlf+sdpNBDyDzVCY6ZvomtkfpST9KASXCDKoUpY4AiOXNPImpP3FWpiV9jw6m+v6x
	 Y6o91dyKlRjWeFV3O6WTe7EPt+vMSsQzmkuNhGImwFG6a4ileJi+Jj3mWWDm1A+qlyg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798807282;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=twDBBp9mYB3hytZAaMmmxmiu+dG8m2OzMCKpTMiKl7I=;
	b=R+F0MpPsVa60/1Jn2KCxHhvBeR6gDut3yRNVw56pNZwFKSO+lkDMsLaX+rWjhnDIS5F6
	 s/ebbtN186r3POISUeawK6pPehy7gT3vpvqJHMDRVpiJ7quGs45711eQeSnmu0RiDG/sp
	 W3InWLvg3lyfNSL7p0QwbKvkG6TiOBKPD/BT38Td+bvx8W10qnHmZFHgoZpDwG9jU5nTg
	 dSkKTr0hvrzZsWIRKM1FWwu+dRB1yuaPGOqyDvuGzaJFJZnqzIWUEz4yNmV6GJYc66XGc
	 WlhLODR4lGKM2Cy3B+jhNUl4nP5ZNc3Okx7cWRvhJeqDCNo+rLEsalaqXT/Tv6JwWSA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id CFC581F000C4;
	Fri,  1 Jan 2027 12:41:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798807282;
	bh=twDBBp9mYB3hytZAaMmmxmiu+dG8m2OzMCKpTMiKl7I=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=gbz6Wg9xuvHlg8WmOA0ehZv4JY1N3wY/PofPs6X4+0JagQvGmWXlpjEevizQePgG4
	 N6SXKoB48VJ9EQjYBmht6ZxZWELkWqyBblRwHykYJ0dtvDncRlK8CfRKFF0y0WcVmq
	 OLkjkxUdwzorfojFbYCTUbVheJMReL2GGtmISrGXfXuloLQnfWT/TwXCW8EBzGSh9n
	 131lkqo38B/UmybgeNg0JilaQfoVBEOsbjoInFduaIwwgEESYYmJGuDXFU4pvj+Rak
	 EePlnVovTURmbrP/QUvbo4jALx1QeJIuTZFJEq92S9gvxMs55duBiQrdH4L/msCUSj
	 UZ9GXyhVuJWTw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 285F155094;
	Fri,  1 Jan 2027 12:41:21 +0000 (UTC)
From: Liangchuan Mi via B4 Relay <devnull+dev.miliangchuan.cn@kernel.org>
Date: Fri, 01 Jan 2027 20:40:18 +0800
Subject: [PATCH net] net: ethernet: mtk_eth_soc: fix multi-frag XDP frame
 leak on full ring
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
Message-Id: <20270101-xdp-leak-v1-1-d9cfe4068cc8@miliangchuan.cn>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/yWMQQqDMBQFryJv3UASKKm9inShybP+tqSSaBHEu
 xvtcoZhVmQmYca9WpH4kyzfWMBcKvihjU8qCYVhtXXaaKOWMKoP27e69d01OFrja4eSj4m9LOe
 qQeSEx1/muXvRT8cE27YDNLqAS3EAAAA=
X-Change-ID: 20270101-xdp-leak-8fb5d7e21c97
To: Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
 Jesper Dangaard Brouer <hawk@kernel.org>, 
 John Fastabend <john.fastabend@gmail.com>, 
 Stanislav Fomichev <sdf@fomichev.me>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 bpf@vger.kernel.org, Liangchuan Mi <dev@miliangchuan.cn>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798807279; l=3187;
 i=dev@miliangchuan.cn; s=20270101; h=from:subject:message-id;
 bh=H/s+pJz+FexI2cmXDpq6gXFrTO619+Chx/Qt/OfhPfk=;
 b=dFr4u6nTqXDLKJdg+n3J+iXPUMnKsPbY9nYQbUyx8HEuo6JhN0CvA9QAWwhjIyDaO67ylmZIq
 fFPKWHi/EHBA+3PNCBTWhTElZ63IVmmavUKbUzo5Zwt9/a3N/N8Srgb
X-Developer-Key: i=dev@miliangchuan.cn; a=ed25519;
 pk=+9Yjm0wuDRgNIPif15kZBhzWU2hx206ikhmnzqqKqYI=
X-Endpoint-Received: by B4 Relay for dev@miliangchuan.cn/20270101 with
 auth_id=2073
X-Original-From: Liangchuan Mi <dev@miliangchuan.cn>
Reply-To: dev@miliangchuan.cn
Content-Transfer-Encoding: 7bit

From: Liangchuan Mi <dev@miliangchuan.cn>

Unlike the regular transmit path, mtk_xdp_submit_frame() checks for free
TX descriptors before it takes page_lock. Suppose CPU A and CPU B both
pass the check when there is only room for one complete frame. CPU A
takes the lock first and uses up most of the free descriptors. CPU B is
waiting for the lock and does not check again once it gets it, so it
starts filling descriptors although its frame no longer fits.

While mapping the fragments, CPU B reaches last_free and jumps to the
unmap label. err is still 0 at that point, because the earlier parts of
the frame were mapped successfully and nothing sets err to an error when
the descriptors run out.

As a result, the frame is unmapped but reported as sent. The caller does
not free it because the return value is 0, and the driver has no record
of it because it was never fully queued, so its pages are leaked.

Return -ENOMEM instead, as the check for the first descriptor already
does.

I was trying to use XDP to make traffic between USB and the Ethernet
controller more efficient. This bug was found during that work. While
searching for related information, I saw that the netdev review bot had
also reported it, see the link below.

The bug was reproduced in an arm64 QEMU guest with an emulated MT7988
Ethernet controller. A loadable kernel module called ndo_xdp_xmit() from
two and three CPUs, with two or three fragments per frame. It also slowed
down the reclaim of completed frames to simulate high load and keep the
ring nearly full. The driver itself was not modified to reproduce it.

Before the fix, 433 of the 1.67 million frames reported as sent were
leaked. With the fix, no leak was seen in 1.61 million frames. This was
not tested on real hardware, and the kernel selftests were not run.

An AI coding assistant found the bug and drafted the fix and the tests.
I reviewed the fix line by line. I wrote this commit message in Chinese.
An AI assistant translated it into English, and I checked every line of
the translation.

Fixes: 155738a4f319 ("net: ethernet: mtk_eth_soc: introduce xdp multi-frag support")
Link: https://lore.kernel.org/179825201933.179043.249855429178679129@kernel.org
Signed-off-by: Liangchuan Mi <dev@miliangchuan.cn>
---
 drivers/net/ethernet/mediatek/mtk_eth_soc.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/mediatek/mtk_eth_soc.c b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
index 2acadebb0..38746c184 100644
--- a/drivers/net/ethernet/mediatek/mtk_eth_soc.c
+++ b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
@@ -2057,8 +2057,10 @@ static int mtk_xdp_submit_frame(struct mtk_eth *eth, struct xdp_frame *xdpf,
 
 		if (MTK_HAS_CAPS(soc->caps, MTK_QDMA) || (index & 0x1)) {
 			txd = mtk_qdma_phys_to_virt(ring, txd->txd2);
-			if (txd == ring->last_free)
+			if (txd == ring->last_free) {
+				err = -ENOMEM;
 				goto unmap;
+			}
 
 			tx_buf = mtk_desc_to_tx_buf(ring, txd,
 						    soc->tx.desc_size);

---
base-commit: a3aa9c4fb37098bc972a552399045aedb911300c
change-id: 20270101-xdp-leak-8fb5d7e21c97

Best regards,
--  
Liangchuan Mi <dev@miliangchuan.cn>


