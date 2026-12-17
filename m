Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797548245;
	b=asmtS+e5PQnHp9l16HaeAjcIuo78t/ZrHj0L0VL5tBxXHB7T6o2oRk4SUzC8BZxxX4Ub
	 u73vaLBYtWRQM4gwrGwmD+Kgl1mVJreMlxrQucZDt5Qv1keVJPNkt4XApqYFBBdxLOQMU
	 xeWk9k6Lkt/h/A1NVqXcOgMK/bugtU3/FLJsyZHuUe199jtCLPi9wO4rZT7IqVE3UCGpK
	 Lp/BFVGxNqwHZ+E4lMASx0PIN+Yl1bsdB69yXMuNmiKOueRdOvjNImZXvWMJZIUj4Mf9K
	 ExDdCZ1HpTiL0dIIzKgKnMBgQhE5ZRmVFII+sHy6Hvt8jVhY06UTvT1oPNrySSrX8xA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797548245;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Ab1DCNVzX+xZX66Sv6oGwlwOWPrWsXuEdXWCt/CWcAE=;
	b=e2gPxFk8r6R1QbTGw+wf+GxBnxjDxXWwuzHkCN2EXqVJYOSN8bRlyL++A4HHsw1zA7Eb
	 +2kT4swIbFAN2roDDCOLBC+O0nph3b7FPrJU02cM/9xV145h06dOlFgg38/MBX4sMMMLh
	 j9+bSUMaIoxU8j0eYu0XcKKdtuEehgPp0+eqCLxBcvVwt4lJecycPMBD2W0rIjEbg7PbJ
	 ahloycOtDpkEJj+UJ6fWDR/1IsPDPwVlWbMzZw+BPP+SEQ0vhd8awmXJ8zeylC9VfeHBQ
	 ZEd4BNURkhDX/HfXcliMFMq4SygJ+kzh9Fsi0hsgqE3fVX4wQuF6he8YzGpQcDSN1tQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EtldGl+J;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9DF9606A32E;
	Thu, 17 Dec 2026 22:57:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EtldGl+J
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 255271F000D9;
	Thu, 17 Dec 2026 22:57:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797548245;
	bh=Ab1DCNVzX+xZX66Sv6oGwlwOWPrWsXuEdXWCt/CWcAE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=EtldGl+J1wKzMpL1TJ4jUBRglEfpmRXw1qokzDgET1KCEyvdtQHmJn5U+f48qLGx+
	 unB3WTuAg1GFclqL5vw52tRgwjO9bIaQ7xV2r7SAUFFYI5v9sMZEDa6F39kij6c7o7
	 375pFV6LEXrscT0kcohtJRmTlRkNTriP8C5MEIeEZEwv9wtz8+zAqVkSMnKolumyJQ
	 serPwAo0GdAnzX0BdHw1WAHR8g88b3o0Nup+ZIeDRKuJ0PAy0OfD3uiuSLybNCoP2f
	 uS24HvR5Pr1esZYI3zaDlGeMnXxDyGmzCG0xK+Mz+HD2c8Q97LMWY3heQxKbQL8Tki
	 8HERLz2wBM7Lw==
From: Jesper Dangaard Brouer <hawk@kernel.org>
To: netdev@vger.kernel.org
Cc: andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	tianyi.gao@linux.dev,
	jhs@mojatatu.com,
	jiri@resnulli.us,
	willemb@google.com,
	ast@kernel.org,
	daniel@iogearbox.net,
	john.fastabend@gmail.com,
	sdf@fomichev.me,
	bpf@vger.kernel.org,
	hawk@kernel.org,
	kernel-team@cloudflare.com,
	simon.schippers@tu-dortmund.de,
	j.koeppeler@tu-berlin.de,
	toshiaki.makita1@gmail.com,
	mkroemeke@cloudflare.com,
	matt@readmodwrite.com,
	alex.austin@amd.com,
	andy.moreton@amd.com,
	linux-net-drivers@amd.com
Subject: [PATCH net-next 1/3] net: sched: limit dev_watchdog() scan to real_num_tx_queues
Date: Thu, 17 Dec 2026 23:57:10 +0100
Message-ID: <20261217225712.4006907-2-hawk@kernel.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261217225712.4006907-1-hawk@kernel.org>
References: <20261217225712.4006907-1-hawk@kernel.org>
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

dev_watchdog() checks every allocated TX queue, but only the active
queues can stall traffic. On devices with many unused queues, each
watchdog run does unnecessary work.

A device has two TX queue counts:

 - num_tx_queues: the queues allocated when the device is created.
   This number does not change.
 - real_num_tx_queues: the queues in use. The driver sets it, for
   example on an ethtool channel change. It is never larger than
   num_tx_queues.

Several drivers allocate queues for their largest configuration, and
use far fewer by default:

 - mlx5 allocates 8 TX queues per channel, one per traffic class, plus
   up to 256 queues for HTB offload on devices that support it.
   Without traffic classes and HTB, it uses one queue per channel.
   With 64 channels, it allocates at least 512 queues and uses 64.
 - bnxt allocates 8 TX queues per interrupt vector, one per traffic
   class. Without traffic classes, it uses one queue per channel.
 - veth allocates num_possible_cpus() queues and uses 1, since commit
   9d3684c24a52 ("veth: create by default nr_possible_cpus queues").

dev_watchdog() runs every watchdog_timeo (5 seconds by default) on
each device that has ndo_tx_timeout and carrier. It runs in timer
softirq context, under tx_global_lock, and reads one mostly cold
cacheline per allocated queue.

The netstack sends skbs only to the first real_num_tx_queues queues.
The core TX path (netdev_core_pick_tx(), netdev_cap_txqueue()) limits
the queue index, and netif_set_real_num_tx_queues() flushes the qdiscs
above the limit when it shrinks. A stopped queue there holds back no
packets. If the driver raises real_num_tx_queues again, the next
watchdog run checks the queue, and its old trans_start makes it time
out.

One exception: sfc EF10 and Siena with the non-default module parameter
efx_separate_tx_channels=1. They map each core_txq to its channel
number without subtracting tx_channel_offset, so the queues they stop
are at or above real_num_tx_queues, and dev_watchdog() no longer sees
them. That mapping is an existing sfc bug; ef100 subtracts the offset.

Scan only the first real_num_tx_queues queues.

Suggested-by: Sashiko <sashiko-bot@kernel.org> # Running on a local machine
Signed-off-by: Jesper Dangaard Brouer <hawk@kernel.org>
---
 net/sched/sch_generic.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/sched/sch_generic.c b/net/sched/sch_generic.c
index d2e0d20f3ba1..2caff3468c38 100644
--- a/net/sched/sch_generic.c
+++ b/net/sched/sch_generic.c
@@ -576,7 +576,7 @@ static void dev_watchdog(struct timer_list *t)
 			unsigned long trans_start;
 			unsigned long oldest_start = jiffies;
 
-			for (i = 0; i < dev->num_tx_queues; i++) {
+			for (i = 0; i < dev->real_num_tx_queues; i++) {
 				struct netdev_queue *txq;
 
 				txq = netdev_get_tx_queue(dev, i);
-- 
2.43.0

