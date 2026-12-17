Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797548240;
	b=ALC9tHJJ2Slxe30fP9PwJgA6hDt7LWAmpzlUJnGcbnPzjVw6CVG5csuFGep5TyLubxzr
	 VS+nKM6ouIJ6dmmjumAXLZ/0+UXThbqHpOiVZl0GvLUw1ePNsorqW9JC4tHC8YREdJDLb
	 YqAkAtc3ZDwaejhjLsTzNx6tO3wklRMm/z41ofVY6D306lGHYDeRZduCpjs6uG/tAFZTd
	 taEQ0NirXCehim6i1cHxYUKjCK9QWJJtdzs1bqInaTCePEljyhnc8qc4ec+pOWm92Pn7c
	 LIkJQpyGI6J+/Ytq/wqbk6sVo221ujS0Np2efs0SXUzNdiVkT+cExWcE+prv4fX9m5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797548240;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=k3KSR7lZDfwpITb1bbb0YlQFaj8rgfF1m+Tc47uz4jM=;
	b=f8nNA6spVem6s0/oC77hkanLR+K5IMkyBRD9XpVgmpEAOGJgyL7JQPDT5ZYbDPBNIzXf
	 Orqn+mETNs0ke/AVd3OB+/AsyVi9C0ni2tHc1i3mL2tekT2TrKG0Mz0rCyApW1iwSXCSX
	 pOEWDuolwOXnrabN8u6k4N5Y9p0FzTremq21uQlRcrNAHzfdsMJ/ShacqTEDJTSiaybZZ
	 2oRHOxpzk3vvmvzIPSW8UfRJU1l90tkRhPwxs2S7nvcZh/bISx7Cij2JaHL/QXU5xtCJT
	 1kuGtMt/a2ZL7D1fBtNIq9Udmlg93OSo/wIwczyE8bRgW+y0azUS95Q815ozrjg18ZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LLeriLaf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27D10606A31D;
	Thu, 17 Dec 2026 22:57:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LLeriLaf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5F5041F000DA;
	Thu, 17 Dec 2026 22:57:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797548239;
	bh=k3KSR7lZDfwpITb1bbb0YlQFaj8rgfF1m+Tc47uz4jM=;
	h=From:To:Cc:Subject:Date;
	b=LLeriLafrBbR5TXxSr8EcuoIQFbeK4Ne5jOOha6oA2D7mkUlF5A4lwUxtIxiLIuUA
	 heLXMHXg7TNfU7Ep7qAJg1hAKbzb32EGZ8Pmj0iHdnZL2N5lC/YCRKmbWMxHf8KBcE
	 iLe5z7Ol+hO8GdykZXyXlBTeHluRueVbECW4lR1jJeqTSzHo0Z8BcrWZYmKQyVQhJ1
	 jJ7me1P3Q1whPgXpybqGNSX8Xdkmeh6teVEFjnZ1Y5FWlq0LCdfLDDa6OUB0Gm6N+i
	 iwm/M1+RDX6DCmk0E87Qh9//LjibpDLvEX4V62e4FLWh1oIu9MLmjJiNznCA9DJkut
	 Dnb4aGP/d/Dfw==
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
Subject: [PATCH net-next 0/3] veth: recover a stalled TXQ with dev_watchdog
Date: Thu, 17 Dec 2026 23:57:09 +0100
Message-ID: <20261217225712.4006907-1-hawk@kernel.org>
X-Mailer: git-send-email 2.43.0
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

Since commit dc82a33297fc ("veth: apply qdisc backpressure on full
ptr_ring to reduce TX drops"), veth stops the TXQ when the peer
ptr_ring is full, and only the peer NAPI wakes it again. If a race
loses the NAPI wakeup, the TXQ stays stopped for good. veth has no
ndo_tx_timeout, so nothing recovers the queue, and nothing is logged.

Patch 3 lists four earlier fixes for lost wakeups in this path. The
latest are the ARM64 barrier fixes in net, commit 3eebbf8fa996 ("veth:
order rx_notify_masked store before __napi_schedule()") and commit
d8dc2869c0cb ("veth: order rx_notify_masked store in the veth_poll()
re-arm path"). This series adds a safety net for the whole class.

Patch 1 limits the dev_watchdog() scan to real_num_tx_queues. veth
allocates num_possible_cpus() TX queues and uses 1 by default, so
without this patch each watchdog run reads one cacheline per possible
CPU. Sashiko spotted this cost, in a local run on an earlier version
of patch 3, and suggested this core change.

Patch 2 adds the per-queue timeout count to the NETDEV WATCHDOG
message, as Jakub suggested.

Patch 3 adds ndo_tx_timeout to veth, which enables dev_watchdog with
its default timeout of 5 seconds. On timeout, if the peer NAPI is not
scheduled, it clears rx_notify_masked and schedules the peer NAPI.
Then it wakes the TXQ. A TXQ wake alone does not help, because
veth_xmit() hits the full ring and stops the TXQ again.

The series applies to net-next with or without the veth BQL series
from Simon Schippers [1].

Testing: in virtme-ng we starved the peer NAPI kthreads for 12 seconds
under a UDP flood, on net-next with BQL v10 and this series. The
watchdog fired twice and logged the stall. Traffic recovered when the
starvation ended, with no ping loss and no kernel warnings:

 veth_bql0: NETDEV WATCHDOG: CPU: 1: transmit queue 1 timed out 5560 ms (n:1)
 veth_bql0: veth backpressure stalled(n:1) TXQ(1) masked:1 state:0x311 xoff:0x1

The test cannot create a lost wakeup. NAPI stayed scheduled (state bit
0), so the handler only woke the TXQ. The full ring stopped the TXQ
(xoff:0x1), not BQL. The test is here:

  https://github.com/netoptimizer/veth-backpressure-performance-testing/tree/main/selftests

[1] https://lore.kernel.org/all/20261214164113.34508-1-simon.schippers@tu-dortmund.de/

---
Earlier postings:
- Patch 2 is veth BQL V7 patch 4/5 [2], with the new local variable
  first (reverse xmas tree), atomic_long_inc_return() instead of an
  inc and a read, and %lu like the tx_timeout sysfs file.
- Patch 3 replaces veth BQL V7 patch 3/5 [3]. That version only
  cleared STACK_XOFF and woke the TXQ, after 16 seconds. Paolo asked
  for a macro and the math behind the 16 seconds [7]. Patch 3 uses
  the dev_watchdog default of 5 seconds, so veth has no timeout value
  of its own.
- The recovery code in patch 3 is from net v1 patch 1/3 [4], without
  its watchdog_timeo line. Willem asked to send it to net-next, as it
  is not a fix [5].
- Simon Schippers took over the BQL series. His V8 dropped the two
  watchdog patches, for me to post separately [6].
- Patch 1 is new.

[2] https://lore.kernel.org/all/20260612083530.1650245-5-hawk@kernel.org/
[3] https://lore.kernel.org/all/20260612083530.1650245-4-hawk@kernel.org/
[4] https://lore.kernel.org/all/20261130094000.2022376-2-hawk@kernel.org/
[5] https://lore.kernel.org/all/willemb.2df9ee67dfb4f@google.com/
[6] https://lore.kernel.org/all/20261208190531.72492-1-simon.schippers@tu-dortmund.de/
[7] https://lore.kernel.org/all/60c82009-790e-4be9-8651-309b14a6f55d@redhat.com/

Jesper Dangaard Brouer (3):
  net: sched: limit dev_watchdog() scan to real_num_tx_queues
  net: sched: add timeout count to NETDEV WATCHDOG message
  veth: enable dev_watchdog and recover stalled peer NAPI

 drivers/net/veth.c      | 38 ++++++++++++++++++++++++++++++++++++++
 net/sched/sch_generic.c |  9 +++++----
 2 files changed, 43 insertions(+), 4 deletions(-)

-- 
2.43.0

