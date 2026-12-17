Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797548251;
	b=ObQ8ksJQSiXPWP1mA95+E77+hsj/KVdNNGEdpOj/eadwHFJ92Jrpz+HaWR0ppdYblL6B
	 uKcSqNEiypWYzmTXbznUzQaeotQdHIgFn7qH/0atd8WpuhDomXtE/fcCyE6fVNeahiEGb
	 xDnvWNEmXdyE/gNLa9jITCfULAw2NC/Wi+sG+EPDrc/LT+O6p6XP1HAvBkpkpmOd8ZA9G
	 LjxA5LzIhCu1oROV4joWmh3Q5941sEkNAzWF9o/Mj85QV7KiZGgf/56ny2sLQOxIscrSG
	 sVwZnMelpiImbUmOBzwS1dFTzw+1j6UkBEt68iqqrK/vfUYp7+DseWWlf8iOOgYQALw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797548251;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Nthj5u/sTCqwR2NzmP3Skfg9vNo6BgkwLYPhDWrJSyQ=;
	b=jNtw3KbOkEYQsgZvWuf+3eAGqflF5p0zEyUtBsR3t5m7LKAZHnImSs3DywVgNRsS6kC2
	 XHUufQYdJO7VszGgt2dwu2pULFqQujVv7O+P0EUpPFyauYwV71ydyiq53kuPtj3UWCDTV
	 dun+q0kFcfiJsIUDwiFKOh+ME5cmSDcaoR5mYkxxJC1vOAs49spiFMdRURo4taSyp/Fov
	 UxGYmosScrO3rzEJ9Iz2H2bPU6mU/C3F3LWJzuKs8zmXP/0bYkdcqxQZ66GOceMrcAGCc
	 xWEBsofdTFw8t2aP9bbrpI6b5+4d7yhGYC6LMymb1Alqx46dTMTr1VJeBGNQbI3lIOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n0K9FVUy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66380606A31D;
	Thu, 17 Dec 2026 22:57:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n0K9FVUy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DDA771F000DA;
	Thu, 17 Dec 2026 22:57:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797548251;
	bh=Nthj5u/sTCqwR2NzmP3Skfg9vNo6BgkwLYPhDWrJSyQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=n0K9FVUy+0TG3e9o7g3Wbfv5x8WpfwVCZXaAWWU6YcpnNqbHaLqKu/Pmp+M8NVndw
	 TF4LrWawmYt96WNkNSWFSd/FXBz9HHFE+jGiyzZLF7TnT283MwGYTfdcR5rzjQ0yfZ
	 v6e9EopD9S2PpqPdI5HBGVgEHxOdvc7l14ivVOh0x7NSwcqXjrnMnVOAtPbCscygRW
	 xVr18hTL3901CYCrVx0oH8oN3kpN4ZlZZCNkjIIsYCtLCT2hWQ2muZf7TOUje5798L
	 UsyZtmYpVpscPGdtmysnHLn6QwrOZwTsTOQdz9Ra6+5NpIBxdyRtXvpEl2g5fbrIbU
	 N3igU/T9fl56Q==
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
Subject: [PATCH net-next 2/3] net: sched: add timeout count to NETDEV WATCHDOG message
Date: Thu, 17 Dec 2026 23:57:11 +0100
Message-ID: <20261217225712.4006907-3-hawk@kernel.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add the per-queue timeout counter (trans_timeout) to the core NETDEV
WATCHDOG log message.  This makes it easy to determine how frequently
a particular queue is stalling from a single log line, without having
to search through and correlate spaced-out log entries.

Useful for production monitoring where timeouts are spaced by the
watchdog interval, making frequency hard to judge.

Suggested-by: Jakub Kicinski <kuba@kernel.org>
Link: https://lore.kernel.org/all/20251107175445.58eba452@kernel.org/
Signed-off-by: Jesper Dangaard Brouer <hawk@kernel.org>
Tested-by: Jonas Köppeler <j.koeppeler@tu-berlin.de>
---
 net/sched/sch_generic.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/net/sched/sch_generic.c b/net/sched/sch_generic.c
index 2caff3468c38..b9442dff0185 100644
--- a/net/sched/sch_generic.c
+++ b/net/sched/sch_generic.c
@@ -571,6 +571,7 @@ static void dev_watchdog(struct timer_list *t)
 		if (netif_device_present(dev) &&
 		    netif_running(dev) &&
 		    netif_carrier_ok(dev)) {
+			unsigned long trans_timeout = 0;
 			unsigned int timedout_ms = 0;
 			unsigned int i;
 			unsigned long trans_start;
@@ -591,7 +592,7 @@ static void dev_watchdog(struct timer_list *t)
 
 				if (time_after(jiffies, trans_start + dev->watchdog_timeo)) {
 					timedout_ms = jiffies_to_msecs(jiffies - trans_start);
-					atomic_long_inc(&txq->trans_timeout);
+					trans_timeout = atomic_long_inc_return(&txq->trans_timeout);
 					break;
 				}
 				if (time_after(oldest_start, trans_start))
@@ -600,9 +601,9 @@ static void dev_watchdog(struct timer_list *t)
 
 			if (unlikely(timedout_ms)) {
 				trace_net_dev_xmit_timeout(dev, i);
-				netdev_crit(dev, "NETDEV WATCHDOG: CPU: %d: transmit queue %u timed out %u ms\n",
+				netdev_crit(dev, "NETDEV WATCHDOG: CPU: %d: transmit queue %u timed out %u ms (n:%lu)\n",
 					    raw_smp_processor_id(),
-					    i, timedout_ms);
+					    i, timedout_ms, trans_timeout);
 				netif_freeze_queues(dev);
 				dev->netdev_ops->ndo_tx_timeout(dev, i);
 				netif_unfreeze_queues(dev);
-- 
2.43.0

