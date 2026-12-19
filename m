Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797681919;
	b=rlHEZioSuZhx26ZDSy6iX72OyGV0dZmIx1Lh9rTjylasj8Js+JxX0JaMe9v72fjT4tUA
	 niDBJCxxq62IuAgGmz6Uyo370MH8xtvmcB/zSlluJorpcbN8zKHGAkg1Iqz0kzxw3EHvM
	 8OBVZzxnIYqArAbKgqELazjRQiZy5N46p9Agwp1Wy/S7WmUGvMOxgYGSOb9HBcxwf8YA+
	 hVsdQlu/KfaP+AeTvD9b6w6hgP4eWWTJUexw4bLnCKMXCSUtGVlXqTlbCxPoh3j1Gcwin
	 gWtKFrRbEaW83ohVrj/eDaOvx2x2nWdAmGux1EMXtq5aNuE5oJ21xBsjLrPPSDptqkw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797681919;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=A7jhmSNhXaV2zJCVeK2aH5x39kJ7gXpO3OwoRRrFGXg=;
	b=bgSyd5/KCNBvpsEHo6IDlGjvTpv97rI5+ihjtGCp4EZftndd6U276FOINdTPhKpfKWFa
	 fDmIBaSDLx3qWV8DRVnM5WdaTdNYXXUpWmWJ/pP8yFBnUftM/7JSovq14Sx1PRMn7KZ6a
	 6tLKWHQaUvH7xkLQmrt+JQMVjEEsgbRfQA77afwrGsxmMYkoP8kZkNgF+52BlNq5FbSM0
	 yQmM216ML4NpSOHg/ZD+OpsfjIAhkxtQY4ALg50IUPITO/7Gj+3x1Rk+Q6V4sVG5YHGPj
	 1OBdR2W+pfLANvt7RZ9+WRdqSikOaVggu12v9esyD9zxv7fmoJP7YgB9UaFO7+YBTQw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CukD3vOW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C50E0606A32F;
	Sat, 19 Dec 2026 12:05:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CukD3vOW
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797681919;
	b=GvxpSDx0VbOM4YHIwG8QLj/Z1Ug4i7H/4sv8/Yu00mRPZ4Nyb4AS6caZ/dB8FY9LB0in
	 hWHdXSrvk1zseueIWZa96fnOCeY6uxJiV4in+odDk2yqR6cp0ORPUUle//J1XkGS4G/kQ
	 dsEF23I0Aj9898HZ/DDI+HarNpX/0kIgVFGoUT4ea8cPxRVVaz6sy38ffVEjnrt+2OZU2
	 Pnw2VGKa61Mt8NMpkkocLfBnlA9VeGNbba29MIU3cYM3cDEjWJHYm89r6IfUwA7ScSgWC
	 081/LtN7uw6KjN3BEw5g42TjD2gxBK2Wh7i50On7phpRzvxdJ49Ls9/g5FOaUxQfzrQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797681919;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=A7jhmSNhXaV2zJCVeK2aH5x39kJ7gXpO3OwoRRrFGXg=;
	b=d5k5Jy3MInWyGxx5VNlUOeaBE1PLRPY+A0ZS7rUv2eQ8dqSUYsmfkWWRGszoeOjl6zSs
	 j91me5ISFd6d27mHjJt2jAdovxWErDoz0cZXw2oV+HXeeYtdH8AQZ2xTLXWs7s13MD180
	 DJ1y5z7WIQfHQziffT/mP7X5PTDO6NpjHF6psrO+iA9E8oVkhYn/9UGEHESd/yf4fS9Fj
	 1jRo5bwDiAi8T+ii4PFrI3m2+btPipWwiUflh4sxWuGDW7oq64Z6rwVJFuuPMEi0S4py3
	 qlgShAswjOk3jnRctFrqbF/91uuin6atgTqiVTFE/TiaxAajJzQGmF/qPkTMjp+i+pA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A86681F000D9;
	Sat, 19 Dec 2026 12:05:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797681919;
	bh=A7jhmSNhXaV2zJCVeK2aH5x39kJ7gXpO3OwoRRrFGXg=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=CukD3vOWb+nyfNtz9ZRMOnPTMIQ4nRpgpDqSq9naAcboKXOaWyFdE9OweBPnGdurB
	 lMoJ6SNpuKgEIQ3VjgRCHf78c2LhjgxZsTPgeqFswSLPs/UDNXq+Ot6GN41AkyYmI4
	 n8Fujv1im0AuywaHBTMT5GnG+pZdUjsMl6Mxga+vhJ/AeWtHjwr6Y6UJ4bcJZiKgBp
	 DzxeUJZfRl8iOQfxmz+moxkoupGCN/3ZIsFyKojR4I6WAgMh/3BTotuQzn8OvSU/ol
	 8Rg06iuVl4wEoFesD8XcczHAyscMnPOxjAwZiwnuw1E6jlg0B2wE0Jd55aQhL5dW2Z
	 c58MApP9EvzCA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 05FD555867;
	Sat, 19 Dec 2026 12:05:18 +0000 (UTC)
From: Gleb Pesin via B4 Relay <devnull+dormancygrace.gmail.com@kernel.org>
Subject: [PATCH net v2 0/8] net: ethernet: mtk_eth_soc: balance resources
 and teardown
Date: Sat, 19 Dec 2026 12:05:09 +0000
Message-Id: <20261219-mtk-eth-resource-fixes-v2-0-0723d5df86db@gmail.com>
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
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3WNQQ6CMBBFr0Jm7RjaFEVX3MOwgDqFUaGmLURDu
 LulunX53595fwFPjsnDOVvA0cye7RiD3GXwdGT4lboLjBSg/kI/tTfSIWKASHTfjB0hXzcgc3k
 QUigcwh0p9BjP7eQ0YVKhUSW1jWkllcftuWcfrHun+VmkpZ+i+KeYBeZIBZUqOsxJ5VU3NPzYa
 ztAva7rB6czUQ7TAAAA
X-Change-ID: 20261214-mtk-eth-resource-fixes-f48ebafb2e87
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797681915; l=2489;
 i=dormancygrace@gmail.com; s=netdev; h=from:subject:message-id;
 bh=QZ2EFxh0Tp0ZRYVJ1/QHI21KcKzfbRU4makIH+RwOMI=;
 b=g73Na2+j0lv1P35nLhI0qboazfKRoxlsJREJLc8pkTpklfp9Ro6wgDfiu05IeFAEcBXmEM49l
 IGnCZYU/pG0A0IFuNVZw688ms3lXV9Y3xfNv3ewtNmeSSmEMt0ZQRqK
X-Developer-Key: i=dormancygrace@gmail.com; a=ed25519;
 pk=A9dcnfxBrYDlj5dPQTucdRt6lwNSvfpq1s18faLUrSk=
X-Endpoint-Received: by B4 Relay for dormancygrace@gmail.com/netdev with
 auth_id=1799
X-Original-From: Gleb Pesin <dormancygrace@gmail.com>
Reply-To: dormancygrace@gmail.com

Fix resource ownership and teardown in mtk_eth_soc after feedback
on v1. The first three patches retain their earlier fixes. Patch 2
also documents its stable prerequisite and the removal path. Five
follow-up fixes address reset work, multi-MAC removal, XDP
program lifetime and TX ownership.

An AI review agent identified the races and open failure. OpenAI
Codex (GPT-6) assisted with the fixes, host reproducer, kernel
tests and this changelog. QEMU used real BPF links on two
synthetic MACs, plus KUnit with real workqueues and lockdep.
The shared ring and fault paths were also checked with host
stubs. MIPS, arm64, x86 allmodconfig and allyesconfig compile,
and sparse reports the same warnings as the baseline.

The WE826-T2 has a NETSYS v1 frame engine. Its RAM kernel was
used for repeated remove and rebind with traffic on the DSA
ports. The native XDP changes apply to NETSYS v2/v3 and had
no matching hardware for a performance or WED client test.
Kernel selftests did not exercise these driver paths.

Patch 2 retains the Tested-by from Piotr Kubik, whose report
covered the same recovery change.

Changes in v2:
- Clarify the stable prerequisite for DMA ownership tracking.
- Drain reset work before unregistering the frame engine.
- Close all MACs before the first ndo_uninit.
- Remove XDP stop/reopen and scope the XDP program to each MAC.
- Gate TX and XDP redirect on the MAC's DMA ownership.
- Link to v1: https://lore.kernel.org/r/20261215-mtk-eth-resource-fixes-v1-0-e5e84e87f940@gmail.com

---
Gleb Pesin (8):
      net: ethernet: mtk_eth_soc: allocate DSA metadata before starting DMA
      net: ethernet: mtk_eth_soc: track DMA ownership per MAC
      net: ethernet: mtk_eth_soc: disable clocks on MT7628 reset failure
      net: ethernet: mtk_eth_soc: drain reset work before teardown
      net: ethernet: mtk_eth_soc: unregister MACs together on removal
      net: ethernet: mtk_eth_soc: update XDP without reopening the MAC
      net: ethernet: mtk_eth_soc: keep XDP programs per MAC
      net: ethernet: mtk_eth_soc: gate TX on per-MAC DMA ownership

 drivers/net/ethernet/mediatek/mtk_eth_soc.c | 184 +++++++++++++++-------------
 drivers/net/ethernet/mediatek/mtk_eth_soc.h |   6 +-
 2 files changed, 100 insertions(+), 90 deletions(-)
---
base-commit: f35ff5412227ea4c0bd0a6f59a5d865ed55a4835
change-id: 20261214-mtk-eth-resource-fixes-f48ebafb2e87

Best regards,
--  
Gleb Pesin <dormancygrace@gmail.com>


