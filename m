Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.239.133.36
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433818;
	b=QoScbDMtfPosA5D8eRGOxdXBIDQJf1wZ4GbxVInf8YLoqJKad7sGEWO3GxF2yO5qOxoy
	 e0j/G0qV40JQYeI5hlQ53unm6ytunwK+DvFRi8YlI6i0QQ99Povddv84yq8SrYkfNL2Iw
	 eulvPYrAMiBzAnj5gNRorWYTaDiv9StjHd2wfyhBfFsmd4xWjcYs1F7KgEBVnS44SMt0N
	 EsCChwGbphGs8vv4aa6Z+RTuonu5HJ70/C3MLdhRgU2c3fgvEXMIvLtCAWpNbPYVm9A54
	 TH72K6VhHkIb+G5Y22rtUud6h1Gf9Ib62PlqTLgu/9W2NF7PBYmKQwL3zPFrb4C/0yA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433818;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-Authenticated-Id;
	bh=6k+W2ZWKXSjKtZVShU2sGUCao38oGW0WdFVzuR2GMZE=;
	b=1RuIuNXyF1hAEz1OnkZOafUN5df0FEcN/EHMJyC5EsMBT+/l4LJd1c3tLRIZGG0oo6ci
	 Ab3BzihKCtBQSGYPCWm8LjKLNiBDuD542lzQ2BrpLCyDLtMyB6/o53xShmhikgypF1s8M
	 ZeVHtO/gL90Xvej96QakceB/8ttG6ErENy50Kf2GI3FmN//fUjphMujN13ncskYsra2cX
	 kYUUWfz1Wh7be1qsLbg42nerwaLoYmekYUlfGsuWefp3zK7xpRXAqb2pU7wbg0n5Om29S
	 hBDEQGoiqDLI0p3bzwDp+iQ3iNkvQALYXNVQJ38XooYAvjYoBR/5e4FY4gRIi8Ruk1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kubik.pl;
	spf=pass smtp.mailfrom=kubik.pl;
	arc=none smtp.remote-ip=213.239.133.36
Received: from mail-e681.seohost-mail.eu (mail-e681.seohost-mail.eu [213.239.133.36])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6245606A322;
	Wed, 16 Dec 2026 15:10:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6245606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=kubik.pl
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kubik.pl
Received: from static-46-238-236-132.awacom.net ([46.238.236.132] helo=localhost)
	by h84.seohost.pl with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.99.5)
	(envelope-from <piotr@kubik.pl>)
	id 1xdqdq-00000002IZ9-3dBA;
	Wed, 16 Dec 2026 16:10:06 +0100
From: Piotr Kubik <piotr@kubik.pl>
To: Gleb Pesin <dormancygrace@gmail.com>
Cc: Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Russell King <linux@armlinux.org.uk>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	John Fastabend <john.fastabend@gmail.com>,
	Stanislav Fomichev <sdf@fomichev.me>,
	Frank Wunderlich <frank-w@public-files.de>,
	=?UTF-8?q?Ar=C4=B1n=C3=A7=20=C3=9CNAL?= <arinc.unal@arinc9.com>,
	John Crispin <john@phrozen.org>,
	Michael Lee <igvtee@gmail.com>,
	Stefan Roese <sr@denx.de>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	bpf@vger.kernel.org,
	Piotr Kubik <piotr@kubik.pl>
Subject: Re: [PATCH net 2/3] net: ethernet: mtk_eth_soc: track DMA ownership per MAC
Date: Wed, 16 Dec 2026 16:08:53 +0100
Message-ID: <20261216150853.3120865-1-piotr@kubik.pl>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261215-mtk-eth-resource-fixes-v1-2-e5e84e87f940@gmail.com>
References: <20261215-mtk-eth-resource-fixes-v1-0-e5e84e87f940@gmail.com> <20261215-mtk-eth-resource-fixes-v1-2-e5e84e87f940@gmail.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authenticated-Id: piotr@kubik.pl

On Tue, 15 Dec 2026 00:12:32 +0000, Gleb Pesin wrote:
> MAC keeps its reference and NAPI until its own close. I did not
> test the failure on multi-MAC hardware or run kernel selftests.

I tested patches 1/3 and 2/3 on an MT7988 board with two running
GMACs: one with a fixed 10GBASE-R link to an external switch, and one
USXGMII port with an Aquantia PHY and no link partner. The kernel is a
vendor 6.18.60 tree with the two patches backported. Its mtk_open()
and mtk_stop() differ from net (an RSS block and early returns for an
Ethernet mux), so this is not a test of net itself.

A test-only change makes one step of the reopen in mtk_pending_work()
fail once, and a local debugfs trigger starts the reset:

- mtk_open() of the second GMAC returns -ENODEV in place of the PHY
  connect. Without the patches, the next transmit on the first GMAC
  oopses in the TX path (pc in mtk_tx_map_set_txd(), a vendor helper
  called from mtk_start_xmit()) and the kernel panics. With the
  patches, the first GMAC keeps passing traffic, the second one is
  closed, and "ip link set <dev> up" opens it again and attaches its
  PHY.

- mtk_start_dma() returns -ENOMEM. Without the patches, the kernel
  prints "refcount_t: underflow; use-after-free." and then
  "refcount_t: saturated; leaking memory.", and the next ifup of the
  first GMAC panics in the same place. With the patches, no warning
  appears, and the GMAC passes traffic again after the ifup.

The code of patch 1/3 runs only on NETSYS v1, so this board does not
exercise it. Not tested: the XDP path, mtk_remove(), NETSYS v1 and v2
SoCs, and a real allocation or PHY failure.

An AI code review agent found the same fault in November, while it
reviewed a local change to the frame-engine reset. The fault was then
reproduced on the same kind of board with the same fault injection,
and I had a local patch with the same approach, so I dropped it in
favour of this series.

The test of this series was done with Claude Code (Claude Opus 5.5)
under my direction: it ported patches 1/3 and 2/3 to the vendor tree,
built and flashed the images, ran both cases with and without the
patches.

Tested-by: Piotr Kubik <piotr@kubik.pl>
