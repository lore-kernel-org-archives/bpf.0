Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797599966;
	b=OpHLaAd0eqNmZ45GgGHUTu2yV+NXy5odCxby1JljRzf9tfG9eE/kZAxZ6ZrrWOV0buh5
	 CYnud6Bl1rzRMR8H8YjUa8vF7CGR1wixV1e8XfstkJwb2RTa7RNIWyYHb82fsVav96Zsi
	 5iqJZMoJiCz+2tdEO4WfWnDEz/GxGqYGLh7LPR/zSigzT10j76fkzNEZPn7DAAWy50/NG
	 AYIG3JZdhOjq7y4iGeA/zp50xrfy+BLW77DIyvi+bi4c7RK0/t+KlLSui/kJje5d6V7zt
	 deVbsrUwi+YMKFL9Fr5kmkfMTflXuXq8XKMPtFUmh2al1eMX5J098pQsP+L5hqJyJKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797599966;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=YDkGPdaEgyO7J/ofVOVIIX6HTpLSuBT1FaYEatycGhQ=;
	b=R9V9mPApQakPxlZB4f2p7tYR3BQDM8yzetHn4gCjpxMokJkK5Y7MRtjvaFqV1TpxmpuW
	 9TrnYTLRSRwqc0U/wzUKwisFSYey9X9Qxj4qYtubtuFJtvbawlVf8hYHZAQFyd0YmmNDA
	 6pyLuURYnJq4Q17HuTS/FUPYtthx8krw6NkNMHqpws5+6gToT19QzpaXIfJqC3YV26V8Y
	 IVX++oUJHQtSCD/uD12HcRBDTGf8gSz2ga1R/s8OE+7F8G3uXDYhxQKNObS3DSR1KWRXb
	 Gl11OJ2TNJjoTwTdwSRXpGOlEoM96jlu/d/daqDVTuosJ5xRZzi15pGg0B4AXVh3b0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=if5svWQh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29C56606A32D;
	Fri, 18 Dec 2026 13:19:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=if5svWQh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 428971F000DB;
	Fri, 18 Dec 2026 13:19:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797599966;
	bh=YDkGPdaEgyO7J/ofVOVIIX6HTpLSuBT1FaYEatycGhQ=;
	h=From:To:Cc:Subject:Date;
	b=if5svWQhAfOTT0/xseo/jQFr6sflKSyof07UfJy0yv3Uvxjsa84elA2wAR+Nt9YwV
	 +H73HOFvaC/GdIcPpCmhIXGmW6/bpteclYPqudHVi0t/XiU/f7shNNc9UYCfhszKLC
	 uoXHfREd5BDU0WRd2oJQQK1jfIXzGhSRJZkisAbiC6bdCkWWugfu/ce6SlwT/0JjJa
	 7aF066QUWzLs2lXZIGoTmTk8Uif3Kt81pAfvFbV+8tviQM4NAOXkBwg54hPlsn/tP0
	 LU6bb8BmfIgne1ut9aJ13tVlMVhBg9SR4JWxEkKQJE0eMHwYszUs056GNWQyTBhY01
	 jOWXzbDOvz34Q==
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
Subject: [PATCH net-next v2 0/5] veth: recover a stalled TXQ with dev_watchdog
Date: Fri, 18 Dec 2026 14:19:13 +0100
Message-ID: <20261218131918.595978-1-hawk@kernel.org>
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

Patch 5 lists four earlier fixes for lost wakeups in this path. The
latest are the ARM64 barrier fixes, commit 3eebbf8fa996 ("veth: order
rx_notify_masked store before __napi_schedule()") and commit
d8dc2869c0cb ("veth: order rx_notify_masked store in the veth_poll()
re-arm path"). This series adds a safety net for the whole class.

Patches 1 and 2 fix an offset bug in sfc (EF10 and Siena), as Jamal
suggested [2]. It only shows with the non-default module parameter
efx_separate_tx_channels=1. Then the driver applies its backpressure
(queue stop and BQL) to a netdev queue at or above real_num_tx_queues,
which the netstack never sends on. The bug has been there since v5.9.
The fixes carry Fixes tags, but target net-next, as the bug needs a
non-default parameter. They are compile-tested only.

Patch 3 limits the dev_watchdog() scan to real_num_tx_queues. veth
allocates num_possible_cpus() TX queues and uses 1 by default, so
without this patch each watchdog run reads one cacheline per possible
CPU. Sashiko spotted this cost, in a local run on an earlier version
of patch 5, and suggested this core change.

Patch 4 adds the per-queue timeout count to the NETDEV WATCHDOG
message, as Jakub suggested.

Patch 5 adds ndo_tx_timeout to veth, which enables dev_watchdog with
its default timeout of 5 seconds. On timeout, if the peer NAPI is not
scheduled, it schedules it with veth_napi_schedule(), the helper from
commit d8dc2869c0cb. Then it wakes the TXQ. A TXQ wake alone does not
help, because veth_xmit() hits the full ring and stops the TXQ again.

The series applies to net-next with or without the veth BQL series
from Simon Schippers [1].

Testing: in virtme-ng we starved the peer NAPI kthreads for 12 seconds
under a UDP flood, on net-next with BQL v10 and this series. The
watchdog fired twice and logged the stall. Traffic recovered when the
starvation ended, with no ping loss and no kernel warnings:

 veth_bql0: NETDEV WATCHDOG: CPU: 1: transmit queue 1 timed out 5501 ms (n:1)
 veth_bql0: veth backpressure stalled(n:1) TXQ(1) masked:1 state:0x311 xoff:0x1

The test cannot create a lost wakeup. NAPI stayed scheduled (state bit
0), so the handler only woke the TXQ. The full ring stopped the TXQ
(xoff:0x1), not BQL. The test is here:

  https://github.com/netoptimizer/veth-backpressure-performance-testing/tree/main/selftests

[1] https://lore.kernel.org/all/20261214164113.34508-1-simon.schippers@tu-dortmund.de/
[2] https://lore.kernel.org/all/CAM0EoMmdp2QQHJFMvY5oUND5g8cc3TCfa9Rw5-fHTa3QMR6cUg@mail.gmail.com/

---
Changes in v2:
- New patches 1 and 2 fix sfc, as Jamal suggested [2].
- Patch 3 drops the sfc paragraph, as patches 1 and 2 fix sfc.
- Rebase on net-next, which now has the ARM64 barrier fixes.
- Patch 5 schedules NAPI with veth_napi_schedule(), instead of
  clearing rx_notify_masked and calling __veth_xdp_flush(). The
  handler no longer clears the flag, so it cannot race with a producer
  that just scheduled NAPI. Simon, please check that your Reviewed-by
  still holds.
- Add Simon Schippers' Reviewed-by to patches 3 to 5.
- v1: https://lore.kernel.org/all/20261217225712.4006907-1-hawk@kernel.org/

Earlier postings:
- Patch 4 is veth BQL V7 patch 4/5 [3], with the new local variable
  first (reverse xmas tree), atomic_long_inc_return() instead of an
  inc and a read, and %lu like the tx_timeout sysfs file.
- Patch 5 replaces veth BQL V7 patch 3/5 [4]. That version only
  cleared STACK_XOFF and woke the TXQ, after 16 seconds. Paolo asked
  for a macro and the math behind the 16 seconds [8]. Patch 5 uses
  the dev_watchdog default of 5 seconds, so veth has no timeout value
  of its own.
- The recovery code in patch 5 started as net v1 patch 1/3 [5].
  Willem asked to send it to net-next, as it is not a fix [6].
- Simon Schippers took over the BQL series. His V8 dropped the two
  watchdog patches, for me to post separately [7].
- Patch 3 was new in v1.

[3] https://lore.kernel.org/all/20260612083530.1650245-5-hawk@kernel.org/
[4] https://lore.kernel.org/all/20260612083530.1650245-4-hawk@kernel.org/
[5] https://lore.kernel.org/all/20261130094000.2022376-2-hawk@kernel.org/
[6] https://lore.kernel.org/all/willemb.2df9ee67dfb4f@google.com/
[7] https://lore.kernel.org/all/20261208190531.72492-1-simon.schippers@tu-dortmund.de/
[8] https://lore.kernel.org/all/60c82009-790e-4be9-8651-309b14a6f55d@redhat.com/

Jesper Dangaard Brouer (5):
  sfc: fix core_txq mapping with efx_separate_tx_channels
  sfc/siena: fix core_txq mapping with efx_separate_tx_channels
  net: sched: limit dev_watchdog() scan to real_num_tx_queues
  net: sched: add timeout count to NETDEV WATCHDOG message
  veth: enable dev_watchdog and recover stalled peer NAPI

 drivers/net/ethernet/sfc/siena/tx.c |  3 ++-
 drivers/net/ethernet/sfc/tx.c       |  3 ++-
 drivers/net/veth.c                  | 36 +++++++++++++++++++++++++++++
 net/sched/sch_generic.c             |  9 ++++----
 4 files changed, 45 insertions(+), 6 deletions(-)

-- 
2.43.0

