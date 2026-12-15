Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797293556;
	b=fnE6c1reNMDOUxLlKI7xtb76A2/awOfY/SLlrdH5zbIoX8V+cEi4HAL8i6fFboiXOgpy
	 XPfHmRSKqSIfmzORjWKWmYtELL0DJtKES0uGM5fgxY2Hzcb6MdV/I3+P0wO4mIeIJJ6rN
	 HPEqC80FL5TUstm/II7vr7JkyxRNxqeBCoBwbC8fe9RFD7hKKh5XQ0jwIYCUvm+VREvBL
	 Eeda+/IyI11mSHAMVPAYijNE3rj4Lsv8wilOfRo17zJ6Nh+6EUewSB8mh3Y553FSzsGEl
	 QKgoepishAZCGVnHkaIESN0oWSVC2aTmmFpqSOU/wZpdf8Cd30sy6UVoF2WvxaFMrZg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797293556;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=h/rdE/9MOs3uvKw5k8YrehfAGVv6mWV6Mz37EmKnU7Y=;
	b=PuGMlKgsdOGA/lU2WxR5oV0815+jKspE5s/0SPB0y4073fnaUEH82zdz60NxfQiYtyUT
	 9j4XF2jbUG7tVSu7CDWTHV7JYl/tvgSvbe4tsFWiks0cLfZdKOS6Yjlr2rsgBs1xItPSH
	 iqrqlbrv6bpRifdRbum/zahv04KYBIqfkvMt4UOtzu2HTKTZ53JZoFFtORL/ReaZjNfPY
	 OgsLSJ7lEHYdlIt6p6ZECkoDcfhNkqm2uNQyl/B77PMzaYHkrpDktD3V5mA8MGqBonlbZ
	 3yZjZeRqnDDTRTZU1MkfK/QdIRhWd/+4ts/bQ5HfnNtzCNftyEjDT4wUFc0Jw6SBrWQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F8W0mb9B;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02B04606A326;
	Tue, 15 Dec 2026 00:12:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F8W0mb9B
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797293555;
	b=NVOl/pJpf0jvMkX/dh0FUJJxEqsS/s43/piTslYxSxGESN9JFDx/PAsrlOieGNPsKLZD
	 DjVI38cRxBbkCF/MGYUbblXqhrGSrSkprhcPVrrKLdFjUgsyYePL70g/bDoU6Djmik/NH
	 oAKSeiI6vEBoGyD4R2P8kBIeYutXMojhj9TFgXy0k9TwxQUAdTkI8j4JgkfnyIhIu8hHF
	 xHfFC/zQjrMqyKs+v6dxespqaNdOBwgwUgurodr5QshuWGx5DgE89SpTZrTMWIo1A1WqB
	 311PdpTnkmODLtTRISyFIAMMWiuEgYJsn0ngD2ESFVgoxTL3tQqL+FiLo8f/c86odbA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797293555;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=h/rdE/9MOs3uvKw5k8YrehfAGVv6mWV6Mz37EmKnU7Y=;
	b=KflpmsaaCyzwspMX1d88XHmR0hIPu12PqgufaG3Q3UJGikxuHFHljUOSYpXjKvx7mC3Y
	 5uoy7Cmn6YcBcWoO30Yy0dNwXki1TZgVHEP+qcaaJM8F3CKuANAMi9XnHCnY9g7NvpWRL
	 TgCMnNAQGD5KY5j1FINz58vV/yvaQyhgaFUsfFEOdBTPG4l64/rhdEZ2pFpfZ4sRCN5qx
	 Fx8txjvgOlgjvm5vugev1WMbD44dA7IjdAL/vtDa8q5O3iVWE69dKyHx1MeYtRb4oDZYm
	 KSAQGL1wcUjwK+qAK0SFSGcP0H4Wtbh3JWK5HB64QNPEaJD4KWhekGHuE/dnmlll4cw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D165B1F00936;
	Tue, 15 Dec 2026 00:12:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797293555;
	bh=h/rdE/9MOs3uvKw5k8YrehfAGVv6mWV6Mz37EmKnU7Y=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=F8W0mb9B37AtdcPxX/zzcg4QUVK0PKpgwUwBrN6MMqjuhmgm5Kc6WkcqcLLFFGGAy
	 Jwm9HB4fUvYzTm/ezB+vW9NakwZcLbDDl1LlzCmKirXylx1XKMVvR44aZStthh5qt8
	 o7CrU2uZvCBi/D8MP5Yhj686EsExzAW/fMG4qFKrAMXckqV2/PEov80lD1cPwFpBzn
	 ltAMO+eEzfBi6JOtP3VF5CxZB76NJl5X4YdvBvuQIvkufxQj+u0bZ0Gx1B7ZMP1ZQI
	 BZh1qdoWp4ecf0qD2OtCV96IWADYYQU2QdsOwDbl7FJ3jV3R+/MexFRf1UocuhSINN
	 Wm7S0Mx5oLegA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2BCEC53E26;
	Tue, 15 Dec 2026 00:12:34 +0000 (UTC)
From: Gleb Pesin via B4 Relay <devnull+dormancygrace.gmail.com@kernel.org>
Subject: [PATCH net 0/3] net: ethernet: mtk_eth_soc: balance resources on
 open and probe failures
Date: Tue, 15 Dec 2026 00:12:30 +0000
Message-Id: <20261215-mtk-eth-resource-fixes-v1-0-e5e84e87f940@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQrCMBQE0KuUWfvBhFKLVxEXTZzYr5hKkopQe
 nfTupw3wyzITMqMc7Mg8aNZp1iDOTR4Jwb97t0FkQXXP+bZPehLZaCKH4d4p+htA3u0nbGmlVd
 5CssodT7NyVP2KwltTzcEZ9mfsK4/+OiPQH8AAAA=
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
 Stanislav Fomichev <sdf@fomichev.me>
Cc: Frank Wunderlich <frank-w@public-files.de>, 
 =?utf-8?q?Ar=C4=B1n=C3=A7_=C3=9CNAL?= <arinc.unal@arinc9.com>, 
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 John Crispin <john@phrozen.org>, Michael Lee <igvtee@gmail.com>, 
 Stefan Roese <sr@denx.de>, bpf@vger.kernel.org, 
 Gleb Pesin <dormancygrace@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797293553; l=1262;
 i=dormancygrace@gmail.com; s=netdev; h=from:subject:message-id;
 bh=lKrpae04TDeciGX6A6ajjyd7HzHcG3rITB5WZbv1WSc=;
 b=fzJsU3vQPPbr0S2KJ3+r2BgoC86TmIdNgzVRqb4oUDaWpBdOK1/OwkpCIedGXh2w9w000fPhM
 rXl3dJ64s6FAOZi5kF2JeJU0zeaWrKlT39gFL3JZe06SRC2VOd/eERg
X-Developer-Key: i=dormancygrace@gmail.com; a=ed25519;
 pk=A9dcnfxBrYDlj5dPQTucdRt6lwNSvfpq1s18faLUrSk=
X-Endpoint-Received: by B4 Relay for dormancygrace@gmail.com/netdev with
 auth_id=1799
X-Original-From: Gleb Pesin <dormancygrace@gmail.com>
Reply-To: dormancygrace@gmail.com

A failed open can leave DMA running or stop the shared engine under
a second MAC. Allocate DSA metadata before taking the DMA reference,
then track which MACs own a reference so a second stop is harmless.
The last patch unwinds clock and PM initialization if MT7628 reset
fails during probe.

I built the driver for MIPS, arm64 and x86. Host tests exercised
allocation failures, failed reopens with another MAC up and failed
clock and reset operations using stubs. I have not injected these
errors on multi-MAC or MT7628 hardware.

OpenAI Codex (GPT-6) helped reproduce, fix and test these issues
after independent review with Claude Opus 5.5.

---
Gleb Pesin (3):
      net: ethernet: mtk_eth_soc: allocate DSA metadata before starting DMA
      net: ethernet: mtk_eth_soc: track DMA ownership per MAC
      net: ethernet: mtk_eth_soc: disable clocks on MT7628 reset failure

 drivers/net/ethernet/mediatek/mtk_eth_soc.c | 60 ++++++++++++++++++++---------
 drivers/net/ethernet/mediatek/mtk_eth_soc.h |  2 +
 2 files changed, 44 insertions(+), 18 deletions(-)
---
base-commit: 548a0565220f0d095aa203f03f0c84dd33f5cebc
change-id: 20261214-mtk-eth-resource-fixes-f48ebafb2e87

Best regards,
--  
Gleb Pesin <dormancygrace@gmail.com>


