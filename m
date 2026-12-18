Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797599991;
	b=pBFlz+ZMNY6vKE6QAl2L4w0PlYJg2qdUJZr2rMz77CpFq6876ghc2PWOclzgfG9oWKuR
	 IylhP4ArgZwLNuet16TtMjvsmzUNXRfccg8wQiwPKmAif+tttWl+cnyFmFoc/Zr5L1nxV
	 uWv2ySp8xKNnWgQp2NBb4bUkBfhap3vhtGNG1Q3rqOmbCtZCos+24IX0dT1XRtge8VIPD
	 ekMEFGQqmRrcwVoYvxsIBhViizxNtg6gNUGMxbMb5ORSQsPgsrYYIkdiSII0utun51eXH
	 jRc2lljAfQ3oNXZ36XSMfO6yqiYdlkcyMO9slLJGb4qI7jzGmt0kBtbLsKzVqf3I/JA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797599991;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=O6Wsip55mfoKcfT4HVeLyYPen0cVXlwe2tepoexGXo0=;
	b=dBqss5PYACFj3cTk/79keYpLeCFCYp2RAjXQXYyx9wQz+TPbhRNClePe7DZtvMXaPKHh
	 PZcJ7NdnbKyTqHyH6FP7Nwn2ddrHyn8uvsS4LfkfK9dhfnbSDOyykkkk6mBY8Okf3tylX
	 DwlbMUO27d3j3eqpplSGrr2NbvhtbTx2T4WRme/fgNS6axTNOFMdFys7nfOedIbZQK324
	 1pIc6Yrg95zIikXMUuKRyssxh72rA0+RbhiuG+NZDuQLgDEXwMf6gXhp0e9X3gKZYdbje
	 zXdNAsk0vzOV+16k4tjBKqDnqsbvHJnk7UG/IwDr9dP2WSwEowXQeTnVRUaaBaZCdpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j0us6NOp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6186C606A337;
	Fri, 18 Dec 2026 13:19:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j0us6NOp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 199241F000DB;
	Fri, 18 Dec 2026 13:19:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797599991;
	bh=O6Wsip55mfoKcfT4HVeLyYPen0cVXlwe2tepoexGXo0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=j0us6NOpcDmNwDBBRaNV5MUN20M5zdC839nynCxHq65WV1DIevXHi/lsksPFQh0Gr
	 HBtsa/LDxOBQeVlg6IFEDKr591GfJb/yj4jBMHqemwrKwa0S0K97IzoZB72TpnEagx
	 uWcTC6OYSBPgNgDjOyK4OoCKdxfzwGUrYfrqQfExpzxJe+USOiG/bZi66tZgg3H0Jl
	 Oa2DTBWd9Jsit0A1kS3taIxdHJr7Imo/CFKw2koBGKJbfJ5N2PCzZJsXjlJS1qSTam
	 sN45+diFtaKcyM1IwYr2xuMwOSLsXoUQ5goTsg+hetKSpaheXe9cGpSJ1CCxBZ2mw+
	 XIYtg4wboR1SA==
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
	linux-net-drivers@amd.com,
	ecree.xilinx@gmail.com,
	habetsm.xilinx@gmail.com,
	ihuguet@redhat.com
Subject: [PATCH net-next v2 4/5] net: sched: add timeout count to NETDEV WATCHDOG message
Date: Fri, 18 Dec 2026 14:19:17 +0100
Message-ID: <20261218131918.595978-5-hawk@kernel.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218131918.595978-1-hawk@kernel.org>
References: <20261218131918.595978-1-hawk@kernel.org>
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
Tested-by: Jonas Köppeler <j.koeppeler@tu-berlin.de>
Reviewed-by: Simon Schippers <simon.schippers@tu-dortmund.de>
Signed-off-by: Jesper Dangaard Brouer <hawk@kernel.org>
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

