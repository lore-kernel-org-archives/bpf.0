Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=129.217.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797266538;
	b=d66qYoP3nbnMK4r70euIm3H2HddZUnUJ2GX7/R1oMIxEzs7PIRnWcFbLPHtOlYO+Kf9s
	 epJrZjvztMVMy9ytSiNH6ocYUGaGn2kSE80bjUPWwosrTee9EcGR8wu9WNMPQxtQ1i0Kt
	 yfpPNt79ijY3qiNmNRxShP0CVZgvrUCnISvK5QvCe1a9wf4WWcyLaOKRmuWfi4nLCWArL
	 S+Yp3RcM0MeASFJI6bu/rKEoF9f9gHJYlWsaytzfWJw0GV1Dacz9IeYRDG4rK0ByWcVVU
	 o6CBeCgwaCrR+I7hTGdy5/pWhg9ls7FjsoKs4oG4j272eldQTQFetKP9DcmLNwEHGFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797266538;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=qMbCPOGoHOl2F8slcX/Vg8G3CwkLBfL0W20Lz/8lXSg=;
	b=Vm74kmFkOZ55ZPgJBLVFNEP9lTmDFEgjEY1/I3R9v/Ljpb9VNfbAAJkUcc4E9CUSdQ3t
	 AIf9q/Wzg8omPT3XHPz8o17Sl+gQU9ySLnmEN+NV1EHJ99+KFSYckEH796qkjM7Er1M5M
	 R3GzdG3eIGcDRkxpvwxJbynFcv6Qx7LigAUbYrlpayf/gJNYLFKFeDm1twuF1jagq6dR7
	 Ev+UWO6bIXnBwKH2E3W4E8ReADV3CdvZ9IGosSRos0xi0d0/Mvy+BtU+BE92ijoyfM0mI
	 LhN9YfCFLatvZV508TOQlefws6bWQIJjcY1m+jARf3GQ5CspSxykX+jFYLkUzLAtdyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=tu-dortmund.de;
	spf=pass smtp.mailfrom=tu-dortmund.de;
	arc=none smtp.remote-ip=129.217.128.51
Received: from unimail.uni-dortmund.de (mx1.hrz.uni-dortmund.de [129.217.128.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD0F1606A6A1;
	Mon, 14 Dec 2026 16:42:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD0F1606A6A1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=tu-dortmund.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tu-dortmund.de
Received: from simon-Latitude-5450.fritz.box ([129.217.186.90])
	(authenticated bits=0)
	by unimail.uni-dortmund.de (8.19.0.13/8.19.0.13) with ESMTPSA id 6BEGfdT2027513
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 14 Dec 2026 17:41:39 +0100 (CET)
From: Simon Schippers <simon.schippers@tu-dortmund.de>
To: netdev@vger.kernel.org
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
        kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
        horms@kernel.org, corbet@lwn.net, skhan@linuxfoundation.org,
        rdunlap@infradead.org, akpm@linux-foundation.org, ast@kernel.org,
        daniel@iogearbox.net, hawk@kernel.org, john.fastabend@gmail.com,
        sdf@fomichev.me, j.koeppeler@tu-berlin.de,
        wang.zhan@official-ui-1649037318.cn-north-1.elb.amazonaws.com.cn,
        david.laight.linux@gmail.com, linux-kernel@vger.kernel.org,
        linux-doc@vger.kernel.org, bpf@vger.kernel.org,
        Simon Schippers <simon.schippers@tu-dortmund.de>,
        Chris Arges <carges@cloudflare.com>,
        Mike Freemon <mfreemon@cloudflare.com>,
        =?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>,
        Breno Leitao <leitao@debian.org>, kernel-team@cloudflare.com
Subject: [PATCH net-next v10 0/4] veth: add Byte Queue Limits (BQL) support
Date: Mon, 14 Dec 2026 17:41:09 +0100
Message-ID: <20261214164113.34508-1-simon.schippers@tu-dortmund.de>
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

This series adds BQL (Byte Queue Limits) to the veth driver, reducing
latency by dynamically limiting in-flight packets in the ptr_ring and
moving buffering into the qdisc where AQM algorithms can act on it.

Problem: veth's 256-entry ptr_ring acts as a "dark buffer" invisible to
the qdisc's AQM. Under load the ring fills, adding up to 256 packets of
unmanaged latency before the qdisc sees congestion. Mike Freemon
reported this at Cloudflare and showed that a ptr_ring of 30 entries
made fq_codel work dramatically better, and Chris Arges wrote the
reproducer. Jesper Dangaard Brouer wrote versions 1 to 7 of this series.

Solution: BQL stops the queue before the ring fills, pushing excess
packets into the qdisc where sojourn-based AQM can drop them. veth
completes packets one at a time, and reporting every packet to DQL
drives the limit down to two packets. So DQL gets completion coalescing
for software interfaces: completions are collected for a per-queue
window (byte_queue_limits/coal_usecs, 100 us by default on veth) before
they are passed to dql_completed(). dql_completed() is unchanged, so
hardware drivers are not affected.

Outlook: tun and tap also complete packets one at a time, and BQL for
them, using the same DQL coalescing, is planned as a follow-up.

Results with fq_codel and threaded NAPI, in a VM on isolated host CPUs
at a fixed frequency, over 10 alternating boots per kernel. iptables
rules in the peer's netns slow down the consumer, and ping measures the
RTT through the same qdisc:

                                   unpatched           BQL
                                   RTT avg  RTT p99    RTT avg  RTT p99
  one 64 byte UDP stream,
  3500 rules                       13.1 ms  13.4 ms    0.79 ms  1.02 ms
  pktgen, 1000 rules               3.25 ms  3.69 ms    0.24 ms  0.30 ms
  pktgen, 100 rules                0.38 ms  0.44 ms    0.19 ms  0.25 ms
  two UDP streams, 100 rules       0.60 ms  0.69 ms    0.30 ms  0.68 ms

With rules, pktgen and the two streams lose at most 3.2% throughput.
Without rules, pktgen loses up to 1.4% packets/s and iperf3 up to 3.3%
throughput. Patch 4 has the details. The benchmark and the commands for
these runs are at
https://github.com/simoschip2000/veth-txq-wake-bench/tree/main/veth-bql

Patch overview:
  1. net: dql: add completion coalescing for software interfaces
  2. net: add dev->bql flag to allow BQL sysfs for IFF_NO_QUEUE/lltx devices
  3. net: bql: provide support for dql coalescing for software interfaces
  4. veth: implement Byte Queue Limits (BQL) for latency reduction

Cc: "David S. Miller" <davem@davemloft.net>
Cc: Eric Dumazet <edumazet@kernel.org>
Cc: Jakub Kicinski <kuba@kernel.org>
Cc: Paolo Abeni <pabeni@redhat.com>
Cc: Simon Horman <horms@kernel.org>
Cc: Willem de Bruijn <willemb@google.com>
Cc: Chris Arges <carges@cloudflare.com>
Cc: Mike Freemon <mfreemon@cloudflare.com>
Cc: Toke Høiland-Jørgensen <toke@toke.dk>
Cc: Jesper Dangaard Brouer <hawk@kernel.org>
Cc: Jonas Köppeler <j.koeppeler@tu-berlin.de>
Cc: Breno Leitao <leitao@debian.org>
Cc: kernel-team@cloudflare.com

---
Changes since V9:
  All changes except the rebase and the new results are due to the
  Sashiko review of V9.
  - Patch 1: only store coal_step_shift when it changes, so that most
    flushes skip the smp_mb().
  - Patch 1: in the hold path, read jiffies only when the step is 0.
  - Patch 1: in the hold path, only move last_reap forward, and only
    while stall_thrs is set, so that it cannot undo the last_reap set
    when stall detection is enabled.
  - Cover letter and patch 4: new results of V10 against net-next
    5522001ea087, over 10 boots per kernel.
  - Rebase onto net-next.

Changes since V8:
  All changes except the line wraps and the rebase are due to the
  Sashiko reviews of V8.
  - Patches 1 and 3: after a flush stores a larger step, re-read
    coal_usecs and stall_thrs behind an smp_mb() that pairs with the
    sysfs setters, so that a step reset by writing coal_usecs or
    stall_thrs is not lost. Describe this in both commit messages.
  - Patches 2 and 3: document that dev->bql must be set before
    register_netdevice(), and that IFF_NO_QUEUE and lltx devices also
    need it for the coalescing sysfs attributes. Name veth as the first
    user of dev->bql in the patch 2 message.
  - Patches 2 and 4: wrap two lines that exceeded 80 columns.
  - Patch 3: also reject writes in the store of byte_queue_limits/limit
    on devices with coalescing, as its 0444 mode can be changed with
    chmod.
  - Patch 4: document in the ABI that veth counts packets in
    byte_queue_limits, and in the commit message that qdisc bulk
    dequeue then takes no more packets than the limit allows.
  - Rebase onto net-next, which now has commit ff60ff141a3c ("veth:
    disable preemption between the NAPI mark and its wake-up").

Changes since V7:
  - Simon Schippers takes over the series from Jesper.
  - Move completion coalescing from veth into the completion cache line
    of struct dql, with the new dql_completed_batched() (patch 1) and
    netdev_tx_completed_queue_batched() (patch 3), so hardware drivers
    are unaffected. V7 patch 5 is folded into patch 4.
  - Read the clock only when the completions cross a step of limit/16
    to limit/8, instead of for every packet.
  - Use BQL sysfs (byte_queue_limits/coal_usecs, per queue) instead of
    ethtool tx-usecs, which fits better now that the window is in
    struct dql. byte_queue_limits/limit is read-only on such devices.
  - Add the missing smp_rmb() before completion. Without it, a weakly
    ordered CPU could read a stale num_queued in dql_completed() and
    hit its BUG_ON().
  - Drop the watchdog patches (V7 patches 3 and 4), which Jesper will
    post separately.
  - Patch 2: mention lltx in the subject and kdoc, no functional change.
  - Patch 4: at teardown, report the charges of the drained skbs
    through netdev_tx_completed_queue_batched().
  - Patches 1, 3 and 4: add Co-developed-by for Jesper Dangaard Brouer
    and Jonas Köppeler.
  - New benchmark results in the cover letter and patch 4.
  - Rebase onto net-next with the recent veth fixes.

Prior versions:
  V9:
https://lore.kernel.org/r/20261213103051.48342-1-simon.schippers@tu-dortmund.de
  V8:
https://lore.kernel.org/r/20261208190531.72492-1-simon.schippers@tu-dortmund.de
  V7: https://lore.kernel.org/all/20260612083530.1650245-1-hawk@kernel.org/
  V6: https://lore.kernel.org/all/20260527135418.1166665-1-hawk@kernel.org/
  V5: https://lore.kernel.org/all/20260505132159.241305-1-hawk@kernel.org/
  V4: https://lore.kernel.org/all/20260501071633.644353-1-hawk@kernel.org/
  V3: https://lore.kernel.org/all/20260429172036.1028526-1-hawk@kernel.org/
  V2: https://lore.kernel.org/all/20260413094442.1376022-1-hawk@kernel.org/
  V1: https://lore.kernel.org/all/20260324174719.1224337-1-hawk@kernel.org/

Changes since V6:
  - Patch 2 (teardown): rework veth_napi_del_range() to drain the ptr_ring
    and balance the peer txq's BQL/DQL by completing the outstanding charges
    via netdev_tx_completed_queue(), instead of netdev_tx_reset_queue().
    dql_reset() races with a concurrent producer, whereas completion is the
    normal single-completer path and is safe once NAPI is gone
    (synchronize_net()) and the producer has stopped charging BQL (it
    observes rq->napi == NULL).  Fixes races reported by sashiko.  The
    peer txq is still woken to clear any leaked DRV_XOFF.
  - Patch 2: document the lltx/DQL locking model at the BQL charge site --
    veth is lltx so the stack skips HARD_TX_LOCK; the ring producer_lock is
    the single-producer lock for dql_queued() (1:1 with the peer txq) and
    the peer NAPI in veth_xdp_rcv() is the single completer.
  - Patch 3 (watchdog): add a VETH_WATCHDOG_TIMEOUT_MS #define for the
    tx_timeout value instead of an inline magic number, and expand the
    math behind the value (64-packet NAPI budget * 250 ms/pkt = 16 s)
    in a comment (Paolo).
  - Patches 2+5: add Co-developed-by for Jonas Koeppeler.
  - Patch 5 (coalescing): flush when n_bql exceeds dql.limit to handle
    BQL starvation.  Removes the empty-ring STACK_XOFF check (and its
    smp_rmb) -- the dql.limit comparison handles it more directly.
  - Patch 5: at teardown, also complete the coalesced bql_state.n_bql
    pending from the last NAPI poll, on top of the patch 2 ring drain.
  - Patch 5: mirror tx_coal_usecs onto the peer in veth_set_coalesce() so
    a veth pair always coalesces symmetrically; the completion path reads
    its own device's value.
  - Patch 5: use WRITE_ONCE/READ_ONCE for tx_coal_usecs (Paolo).
  - Patch 5: init bql_state before napi_enable() to avoid race (sashiko).
  - Patch 5: tx-usecs=0 handled as normal path, no special case.
  - Patch 5: n_bql type changed to uint; explicit if/++ instead of
    implicit bool-to-int addition.
  - Patch 5: call veth_bql_maybe_complete() on every iteration for
    accurate completion intervals with mixed XDP/non-XDP packets.
  - Patch 5: reject tx-usecs above half the tx_timeout watchdog in
    veth_set_coalesce() (return -ERANGE) -- the coalescing window delays
    BQL completions, so an over-large value could trip a false watchdog;
    half the watchdog leaves a generous margin.

Changes since V5:
  - Drop patch 1 (OOB txq fix) -- applied to net tree by Paolo as
    08f566e8f83b, already in net-next.
  - New patch 5: time-based BQL completion coalescing via ethtool
    tx-usecs (Simon Schippers).  Resolves the throughput regression
    Paolo flagged on V5: per-packet completion forced DQL to limit=2,
    causing cache-line bouncing between producer/consumer CPUs.
    Coalescing batches completions on a configurable time threshold
    (default 100 us), letting DQL discover a higher useful limit.
  - Patch 2: use __ptr_ring_check_produce() instead of open-coded
    ring-full check (Simon Schippers nit).

Changes since V4:
  - New patch 1: fix OOB txq access in veth_poll() when veth peers have
    asymmetric RX/TX queue counts.  XDP redirect can deliver frames to
    an RX queue index that exceeds the peer's TX queue count, causing
    an out-of-bounds netdev_get_tx_queue() access.  Found by sashiko-bot.
  - Patch 3 (veth BQL): wake stopped peer txqs in veth_napi_del_range()
    to clear DRV_XOFF after NAPI teardown.  A concurrent veth_xmit()
    can set DRV_XOFF between rcu_assign_pointer(napi, NULL) and
    synchronize_net(); with NAPI gone, no veth_poll() clears it.
    Guarded by netif_running() to skip during device close.

Changes since V3:
  - Drop selftest patch (patch 5 from V3) per maintainer request.
  - Rebase on latest net-next.

Changes since V2:
  - Patch 2 (veth BQL): fix syzbot WARNING in veth_napi_del_range():
    clamp BQL reset loop to peer's real_num_tx_queues.  The loop was
    iterating dev->real_num_rx_queues but indexing peer's txq[], which
    goes out of bounds when the peer has fewer TX queues (e.g. veth
    enslaved to a bond with XDP attached).

Changes since V1:
  - Patch 1 (dev->bql flag): add kdoc entry for @bql in struct net_device.
  - Patch 2 (veth BQL): charge fixed VETH_BQL_UNIT (1) per packet instead
    of skb->len.  veth has no link speed; the ptr_ring is packet-indexed.
    Byte-based charging lets small packets sneak many entries into the ring.
    Testing: min-size packet flood causes 3.7x ping RTT degradation with
    skb->len vs no change with fixed-unit charging.
  - Patch 3 (tx_timeout watchdog): fix race with peer NAPI: replace
    netdev_tx_reset_queue() with clear_bit(STACK_XOFF) + netif_tx_wake_queue()
    to avoid dql_reset() racing with concurrent dql_completed().
  - Cover letter: update CoDel fix reference to merged commit in net tree.

Jesper Dangaard Brouer (1):
  net: add dev->bql flag to allow BQL sysfs for IFF_NO_QUEUE/lltx
    devices

Simon Schippers (3):
  net: dql: add completion coalescing for software interfaces
  net: bql: provide support for dql coalescing for software interfaces
  veth: implement Byte Queue Limits (BQL) for latency reduction

 .../ABI/testing/sysfs-class-net-queues        |  22 ++++
 .../networking/net_cachelines/net_device.rst  |   2 +
 drivers/net/veth.c                            | 104 ++++++++++++++---
 include/linux/dynamic_queue_limits.h          |  49 +++++++-
 include/linux/netdevice.h                     |  66 +++++++++++
 lib/dynamic_queue_limits.c                    | 108 ++++++++++++++++++
 net/core/net-sysfs.c                          | 101 +++++++++++++++-
 7 files changed, 429 insertions(+), 23 deletions(-)


base-commit: 5522001ea087422dccd05018e1b7ec9dc1060cd7
-- 
2.43.0

