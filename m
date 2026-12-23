Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797986058;
	b=xJvB0OeucM6KeIwRlluf1OC9R3SEI6URWfYfgCOUQKkahC3M8+ppqv9UGnmTT+bVCPxr
	 og/yftj+BqQrt7xF7BugdqFphCnrLKquAVPVCy7WZ5bqosW8wUNajYLxZtiiWHQuInOR9
	 MpECmOr6yka2tCMNw5lxSlFsSRAFcfbM/aYuN1BQ15wBcTH4zznjvk/J2DeyEkkrvNSNi
	 DAKMqR2v855sKJ4kcWrw0XUfKmKD5M6fI9qNBMj5Uj/k/1LvSHoZW+O+uzIlssuuhEWw6
	 cnPdqfd5O8+NTpfqLeDPLkoZQu/bEU4G3i9ZeaR+QcSExanH4GDrwrMXqjMNioGsWMg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797986058;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=5qMvJH/+tPbVLB8AV9gijqjNR66fTJuTEwKo+lOK8fg=;
	b=d/SxSTEAnst3Ozr8/25YDQjR+hH03jQLAJSEhQhJWpVTPabwcStpHLTAe538d+qo8Fdo
	 aHtZY88WBsbgqkW4Ewi8rbUzg3rqqjG9D019GrJ8nMxqgl98/x7HFjVYzB2jSGtEqu659
	 5Ek2ApJkr5bfofT5KJ34CA1cZojHa6taUws0TsRK690tSAs7Q0/hYgSlwPyS3C7DdI4NU
	 3bHWjugSQm1Yp+wm5DIi6TaotdlovMDAAKmGc4IPs8tHGdny2YZoGw0zge8JjXsAuwrJM
	 LRXrjPXksWKGvywQGMp3UbxGUbRYp2ywFw3LLXa/BcycUFBrTGAbR4KkZw0e2CdZqAA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jOgSTl6b;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F26A606A31A;
	Wed, 23 Dec 2026 00:34:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jOgSTl6b
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797986057;
	b=ut6Lgqvbfyf9vA24fj1wqbfXo8E1Nsi204CP1eqYyObGmqXQ+XSbQrR04WqUQObEMKUz
	 MJ8rs0WXrs9kLz2mHb+FtkJaWTuPyXa663s204FBybTEjrV7rvTZlvYFVwswhFmlwPoTw
	 floqTCCcdJO4Tfh9UE2QlO/kMC8PmT9Qs5L/2sS6UVadrsKnB1+NLhZuc7AKt+TPviv1g
	 z0b64XWZoB/ZorrNgX+bYSQXE9qvuAS/o6q73z1ZFlzvuWEmEMcEsV7uW3LPyDYE5g2p+
	 exQDT5fDJ3ZZVK7mTal4qYDjNVpvNh0SN41jHHFZgG11dGZOQqmrP1UZwtQxQA0zgSg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797986057;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=5qMvJH/+tPbVLB8AV9gijqjNR66fTJuTEwKo+lOK8fg=;
	b=KZIa9upoP6G9pVflh/q8LTbGnhBqMJFthyarrT6BNi1FYeSgTLM5EgN9RCEvzeE5r44f
	 WeBrVmbqXYAHVJNJWDXERyEE8CY+ZAW9YPIxLyXbpeiQ+Vm435lMgLYyPceg0XAOH7Z62
	 8QP0Ow6BTTLuli887wHPqXMZ7S2C/2D4ffUxTXH6e7F7YDzl1PsAAlLIgfhBfGyRjHdbj
	 yRgLBGjS09b6jvxNbqF0REMRsXeLRkjFHBctm7oUlpBH0F7ZrgjIGr/4cWxaZvBiu1HTn
	 7XabrEKf4/gwkMERiVSCXhqkwyRAC8eMGYbqelZhZYUU5USibQMaGk4K9ayuHbWCCag==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 212671F000DA;
	Wed, 23 Dec 2026 00:34:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797986057;
	bh=5qMvJH/+tPbVLB8AV9gijqjNR66fTJuTEwKo+lOK8fg=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=jOgSTl6bXVE4ES1hotMQEbhmuqzVYLToQsNajAhefaovwJKud6S++UfCw4/JYh0uV
	 0/LUXflOVLCGzmVM4mkOZ9kejuEQhsdi30oU2Ou0xSwHwZ7SPLMgUzX7MALq5yujig
	 SbRyteMUufLf/iBoZFnf0WiaEMyO/tbl0xV3s6FMUukCdQNLSNlD0NxH4zlwyuaPFf
	 PGsk3uB0FAanyy68edJFW+BZc1r4B/yPL4CklEWjjT07FzY25WD6gh7FnwuPk57MQM
	 Rlz2F8M2mJCXEMgIBnpb1Ffesl8Z22F1hDGOmvn4k1RfNOZAVb4NXPb2ZEBQYw7CJC
	 jHmniXXBlKVEg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 762EB56C74;
	Wed, 23 Dec 2026 00:34:16 +0000 (UTC)
From: Gleb Pesin via B4 Relay <devnull+dormancygrace.gmail.com@kernel.org>
Subject: [PATCH net v3 0/8] net: ethernet: mtk_eth_soc: balance resources
 and teardown
Date: Wed, 23 Dec 2026 00:34:09 +0000
Message-Id: <20261223-mtk-eth-resource-fixes-v3-0-1d01af3e6104@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3XQwZLCIAwG4Fdxct64JbZaPe17OB6ABptdW3YAO
 7vj9N2l6MGLR37Il4QbRA7CEQ6rGwSeJIof82HzsYLfwE7+yt0RRk5weoTxar7ZphwD5MT2ejw
 zSrcEVNFWkapxSD/Iqcf83F+DZSwUurplo50hbndLcS8x+fBf2k+qdHoSzTtiUlghN9zW2XD7u
 vo6D1oua+uHMuFEr8z+LUOZqXa06ZrOtdvOvDJzdoyOjCbo0fbLZt45saIvn/knUBERzPMd1qz
 84T4BAAA=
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797986055; l=2714;
 i=dormancygrace@gmail.com; s=netdev; h=from:subject:message-id;
 bh=EioN8apVWg1fp7B9dQpctyVvCacBMsTNshRCad6cDKA=;
 b=/7/m6Hte/4zJsIr5hogh69nmIa0nFwaz6IbdGkF4ezQSBf/RcBCnxDCeumdvD3KVzW77PNH/E
 y1CI+ayzLz5AtWNpdEF/CvC5vJGvYBYnlI8sZ+XJtwvbhWdomWYA1vF
X-Developer-Key: i=dormancygrace@gmail.com; a=ed25519;
 pk=A9dcnfxBrYDlj5dPQTucdRt6lwNSvfpq1s18faLUrSk=
X-Endpoint-Received: by B4 Relay for dormancygrace@gmail.com/netdev with
 auth_id=1799
X-Original-From: Gleb Pesin <dormancygrace@gmail.com>
Reply-To: dormancygrace@gmail.com

Fix error recovery and removal with shared DMA rings. Allocate DSA
metadata before DMA starts, account for each MAC's ownership, unwind
clocks on failure and drain reset work. Close the MACs together and
replace XDP programs per MAC without reopening devices.

Patch 8 keeps a failed MAC off the shared ring. In v3 the completion
path checks for stopped queues before taking the lock. The XDP path
rejects a busy ring early and rechecks under the lock.

I tested with two synthetic MACs, BPF links and KUnit under QEMU
with lockdep. I also used a WE826-T2 RAM image with local MT7620
support. This hardware cannot exercise native NETSYS v2/v3 XDP.
I have no hardware XDP performance or WED client results.

An AI review agent identified issues with recovery and locking.
OpenAI Codex (GPT-6) assisted with the fixes, tests and changelog.

Changes in v3:
- Rebase on net after 4b307e743f96. Keep notifier teardown in
  mtk_free_dev() and queue registered MACs in one RTNL section.
- Skip page_lock on TX completions with no active stopped queue.
- Pair stop and completion barriers and recheck before wakeup.
- Restore an early XDP busy check before the locked check.
- Correct the reference to patch 1 in the second commit message.
- Link to v2: https://lore.kernel.org/r/20261219-mtk-eth-resource-fixes-v2-0-0723d5df86db@gmail.com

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

 drivers/net/ethernet/mediatek/mtk_eth_soc.c | 214 ++++++++++++++++------------
 drivers/net/ethernet/mediatek/mtk_eth_soc.h |   6 +-
 2 files changed, 124 insertions(+), 96 deletions(-)
---
base-commit: 1652daa01848c9abdb134ff73fcaa2b8dff9e647
change-id: 20261214-mtk-eth-resource-fixes-f48ebafb2e87

Best regards,
--  
Gleb Pesin <dormancygrace@gmail.com>


