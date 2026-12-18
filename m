Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797599985;
	b=dlxZ+qwho67IHIWjdTUZKXNfk392CuhZ2w3kjG84V81+IFkXFh1od27YKJ6G/z9Lm+qV
	 abIDpzZE3pOr+ynK/rAxl7zpRDrKQ5n0VM6Yx0lF6E4B9Ez3S3vidDoycD2NnCSzPfVSQ
	 BTKqlerNhf4fh8MINMECqj/z9OvpyhdMVroE7wLRamb1lgS4tEL+xnAO1TxCR4wFJ2WLd
	 e/8+p2uU9keNxZb6SE56YjIe8IpF0qW+JRLreYxrU6UqUDqg3djiv5vM2170fWcC4US5t
	 T8SDeBADjzXYi0Ab/HyojonjRonJ5By4+0sR80qkqSp2s9lqQifM7+4JhKQihFqh89Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797599985;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=LqohmiiGnnpp68+PQNXzpSNV4yChXttuhwDhuZ3H5Bk=;
	b=Dg5a2nLHXq/bp+nncfVMYZv2ZSyWswXQi07FB4YJr2GhxKJVevtN3BGA3Nlv9i65+Cil
	 mzE7vZrPlGyMquSYS/9YNVQguCJsrhbjwm2rWKoEIIwJFu2jfGtQ0Y/YDqOdEuwAEl6Wq
	 fDNqaohgkWqqorfs3cYRv2KN7V7SzbFKX7DwzoT+Mm2WIY0NLIv/eBgUxAH7plAzlzSgb
	 CnunVaYyctNCalvEPo035C35X5HjjK3VC/zcxFwG3zn8A9+lqjq8sTF8bb2Y22Y7MpqsJ
	 1cpAkuztX48ow6dD90Qiy3JA1RjjY14bjGAEM8bWt1q8gLaYeJidGqkrZT4ZX4ZI3gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OHRHAQNh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CC21606A33E;
	Fri, 18 Dec 2026 13:19:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OHRHAQNh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DED381F000DD;
	Fri, 18 Dec 2026 13:19:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797599984;
	bh=LqohmiiGnnpp68+PQNXzpSNV4yChXttuhwDhuZ3H5Bk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OHRHAQNh+nli6jkwvjxtAq/wxlFM9S5C6o4s8nmW3EMGY1jcYg9hgoOLNG8QVhqdL
	 ZhvWFCnAyZQSTKWh9n5xM4H4QMIYxxq0NkHutH2FLIJyk8vVXLI5B76tbby8P12dpV
	 4OavPBy3XvHHjVJE8kHToE30f2ru4oHuBo0gTeCT1H50ayi0HTK4Zarr4imBrU9YU9
	 PdK0Iys2D7xgxd+ycgIgzfk0bPvLRM9t/yKuLV0i/AxEce3q7CLr+tPrXwNKzyYxFw
	 c47ypxFo462ZoiFPWmtRs1jT7EMjwKdIe9kVdExD/HDApiaJTtagXLApprMvWo2b4w
	 Vcv6VKKdXvkLw==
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
Subject: [PATCH net-next v2 3/5] net: sched: limit dev_watchdog() scan to real_num_tx_queues
Date: Fri, 18 Dec 2026 14:19:16 +0100
Message-ID: <20261218131918.595978-4-hawk@kernel.org>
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

Scan only the first real_num_tx_queues queues.

Suggested-by: Sashiko <sashiko-bot@kernel.org> # Running on a local machine
Reviewed-by: Simon Schippers <simon.schippers@tu-dortmund.de>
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

