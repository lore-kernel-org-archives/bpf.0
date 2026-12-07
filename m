Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796652783;
	b=l7hj0G3S0MFSOGJ2rUJyiBsoxZRxN6ZUbLnnmEQ9TPmrO4ntYexjbwo2Ai5Rf9TY75QN
	 SG69hz5fx7GvLyXm2e949HeETYHZtIA8K9vaDcaDgtNTifudJFgQ6rmvxLmiP0sENBkWa
	 puLLZENIoi+gFjb6u1nn0xAI7E7SKDNjGdOS7tuyzxTpRsRZeG/snydYA5ncKiG82c3EJ
	 A2lO+us/3zq+ueFCrjXQz+dwoLLkfRgz2YAvJh/mO5TtZl9TLZgH6vzLzzPXTJ5nafDpL
	 +CruRPCiqW+8Hakrrvu25CkfXOhhQKUZ5qB1gEByx7LKBf7kBoqAF2I1SsBWISO007A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796652783;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=uNlqwsLCB42Kr2vukPN+6VwBIIXwPU5+nbgDgHkJ5+0=;
	b=aOB2ApPqLI/HWUVras/09JlUM0C9cwbYpBLUfOE58GVLVEVP+obzXwsp0+DZlIjYm2ie
	 sc2PLEiFyy8mtkV/M8UlB8yxYo78UMtgB5wL1jzRHXGt0LKt29BYZs5L6G6aJu5kJ2Qex
	 j788xCy8NbYvfp+zal/o+Sq5CQmVuNihXs+w9sgONe67PVX756kkJVKRo1rYhHiem0Otp
	 Akh90am60jOoRv8KqjGDm/tZHE9+sWDY7axa1/GSx67l1vXeZvnAu107v3VaXmbqfriVv
	 5dkwJjbifDQ/qbQvE0FL0Q0KiT9sp5l6BQQVL+doB8f4+44hUY/owHqN0kUWtCaTZvQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AtxkN4Q+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDD2A606A321;
	Mon,  7 Dec 2026 14:13:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AtxkN4Q+
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796652783;
	b=G1oXxN5zm9EgQIMn/FeVKnv3xRFQLBcRddQexa8H6GcUrT4KPZI54+5fw2vZ+PE9ivCT
	 Ij/tvSGKmeCripmGNZqGRtWVUnarJHwj2a3v71jsGAeKvYn3s5V8XqREavmF2NTAZPkFT
	 9MdCFxu9tx7YHICiQp0YLVrhRHDVuBgGE0hfrmF83k9Dv45GBHIqiKbOgP3ocLjncgMYe
	 RU8a8jk610CpUE7SDtHCFUyCa3gdUUJHVRhp2oPt4y0lfPWgQ12R9AHiTpVGl5Une+xz8
	 FpbcdCA0Voimocui9jkWZQJLPqXNMeaVME+V1vfeGY1m8NcyPvFSKlIhnW2Y4dHc/Zg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796652783;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=uNlqwsLCB42Kr2vukPN+6VwBIIXwPU5+nbgDgHkJ5+0=;
	b=jSpCoAmmXthEBpCAvDuFYhjxklT0sM4XQFtiLwgRIATMxO5dNzKwvTNZsZHdujQfxrW0
	 Icbq3OgvGlaQATK+kAYMdts4FhXP2J5D4kze56IvVXbLI6U59WhY3Pf0chCrSsIxEgzHz
	 3JMvFL4o469AaX75ILpfKKVnDHllXVDc+WWcX6osHMF2Kx3Cx665cgUYpCcnjVmScemAs
	 8tEFAfagjxPssxTK0UifpzY8LidNptPMvglFhoRaXZPpHRUl9i33Cz4PRvU1cWzaXL/3v
	 uXzDh2ndIOwP1MNxCsO9Y+zL8Ij2dTv9Kr8pqFNIqqjpy7hcw9uQsrekgD9RTKJQHGg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A46A81F00A12;
	Mon,  7 Dec 2026 14:13:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796652783;
	bh=uNlqwsLCB42Kr2vukPN+6VwBIIXwPU5+nbgDgHkJ5+0=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=AtxkN4Q+jMpKkKuQfaeHi3qu86/BuVwbKieIzMe+lWL2BxymF14owA+G6Dr0qucUw
	 ZvfcZX7IgaBSoqRmQl3NWc0zQAHgJOa+I9e8cmvqyw0d5u19XAwIGuxsXtaUvtY36V
	 vEtOe0NdfSuQRQHGoUshqy5b3ojfMQgZCITR+Tn2lKgRzFLpPMD6dVAq3u1Nj5HE2+
	 3WBLepeqstu+2P0B3G22Qt0yUrXWvTZ7sHjbuZM0L0UX9du2BCc/zK8z0MsKNdWkth
	 MgSUyuKqvYgjD7vkSsr19hXCJwog3CMH9E5iYRytwtHFLCS8Bhxq5pShEkM1tL2EdJ
	 5OrfjzuGjU2JA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0343D50D5A;
	Mon,  7 Dec 2026 14:13:02 +0000 (UTC)
From: Florent Carli via B4 Relay <devnull+fcarli.gmail.com@kernel.org>
Date: Mon, 07 Dec 2026 15:12:39 +0100
Subject: [PATCH net v2] veth: disable preemption between the NAPI mark and
 its wake-up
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
Message-Id: <20261207-veth-napi-rt-v2-1-8f018a24ae21@gmail.com>
X-B4-Tracking: v=1; b=H4sIANa+FmsC/1WNwQ6CMBBEf4Xs2TVtxSKc/A/DocIWNpFC2qbRE
 P7dpvHi8c1k3uwQyDMF6KodPCUOvLoM6lTBMBs3EfKYGZRQWipxwURxRmc2Rh9R2lY3NzuSNDX
 kyebJ8rvoHuAoQp/DmUNc/adcJFmqn63+tyWJEoV6tkLY5ip0c58Ww6/zsC7QH8fxBbtgtPatA
 AAA
X-Change-ID: 20261203-veth-napi-rt-1f9678fde1a4
To: Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
 Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, 
 Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
 Jesper Dangaard Brouer <hawk@kernel.org>, 
 John Fastabend <john.fastabend@gmail.com>, 
 Stanislav Fomichev <sdf@fomichev.me>
Cc: netdev@vger.kernel.org, linux-rt-devel@lists.linux.dev, 
 bpf@vger.kernel.org, Toshiaki Makita <toshiaki.makita1@gmail.com>, 
 stable@vger.kernel.org, Florent Carli <fcarli@gmail.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796652781; l=6661;
 i=fcarli@gmail.com; s=20261204; h=from:subject:message-id;
 bh=c4Sa5LTm2jzU47sJHlTdZa4dts3eBeJXwH2rLP7aLiE=;
 b=k9TrhwWRMqTD0xJgxHvEkKZNbjzA0gHcEWs5upFRuNNkRjs5TyswD+fEjHHGF3v//nfbE9XUR
 zNGaiybxOfmCFa4rYusblalmgFaQlAjLNywpV+68YLCyxi9zh0lQvck
X-Developer-Key: i=fcarli@gmail.com; a=ed25519;
 pk=LtXAbmnVRRI6IWayDMMvVruZ5HRJ3iDEu1u1zxGXq1Q=
X-Endpoint-Received: by B4 Relay for fcarli@gmail.com/20261204 with
 auth_id=1740
X-Original-From: Florent Carli <fcarli@gmail.com>
Reply-To: fcarli@gmail.com
Content-Transfer-Encoding: 7bit

From: Florent Carli <fcarli@gmail.com>

On PREEMPT_RT the callers of __veth_xdp_flush() are preemptible: the
BH-disabled sections of the transmit path leave preemption enabled
there. A producer can be preempted after napi_schedule_prep() has
marked the peer's NAPI as scheduled, before __napi_schedule() wakes it
up. Every later producer then sees rx_notify_masked or
NAPI_STATE_SCHED set, queues its packet in the ptr_ring and returns.
When the peer runs threaded NAPI, its thread then sleeps until the
preempted producer runs again. The other producers do not block on a
lock, so priority inheritance cannot shorten the wait.

A low priority producer can thus hold the packets of every higher
priority producer of the same veth for as long as it stays preempted.
Keeping RT and non-RT traffic on separate interfaces helps and leaves
a case open: a packet that reaches the veth through the per-CPU backlog
is transmitted by the task that runs NET_RX on that CPU, which can be
an ordinary task even when the packet comes from an RT one.

We traced this on a real machine, with periodic packets delivered
through a veth whose peer runs threaded NAPI to a real-time reader on
an isolated CPU, and a nice 19 test sender: the sender was preempted
for 4.33 ms, the peer's NAPI thread was not woken during that time,
then was woken 4 us after the sender ran again and polled 23 packets at
once.

Mark and wake with preemption disabled. preempt_disable_nested() does
it on PREEMPT_RT only; elsewhere the callers already run with BH, and
so preemption, disabled. __napi_schedule() takes raw locks only and
masks interrupts itself, so it is fine to call with preemption
disabled on PREEMPT_RT.

This covers threaded NAPI. Without it, __napi_schedule() leaves the
poll to the softirq of the producer's CPU, which normally runs when the
producer leaves its BH-disabled section: a preemption anywhere in that
section can still hold the packets of the other producers.

Reproducer, in a PREEMPT_RT guest of this tree (4 vCPUs, each on its
own host CPU): a veth pair, the peer with GRO on and threaded NAPI,
its thread SCHED_FIFO 50 on CPU 2; a SCHED_FIFO 50 task sends a
timestamped packet every 250 us from CPU 1; a nice 19 task sends
100k packets/s on the same veth from CPU 3, where a SCHED_FIFO 10 task
runs in bursts; a SCHED_FIFO 60 packet socket reader on the peer
measures the delay of each periodic packet.

Each kernel ran on two sets of host CPUs, 600 s (2.4M periodic
packets) per burst length. Packets delayed over 1 ms on set A / set B,
and the worst delay:

  bursts             before                     after
  1 ms every 1.2 ms  98 / 102, max 2.3 ms       0 / 93 (*), max 0.64 ms
  4 ms every 5 ms    2105 / 2024, max 4.1 ms    0 / 0, max 0.74 ms
  10 ms every 12 ms  2241 / 2035, max 10.1 ms   0 / 0, max 0.62 ms

(*) all in a single stall of 24 ms, which was not traced.

To check the window itself, the test kernels also took a parameter
that delays 50 us between napi_schedule_prep() and __napi_schedule()
(not part of this patch). With the 1 ms bursts, over 480000 packets:
29671 over 1 ms before, none (max 0.58 ms) after. With the delay and no
bursts, both stayed under 0.31 ms.

Tested on this tree: the reproducer above with PREEMPT_RT, and
tools/testing/selftests/net/veth.sh in a 4-vCPU guest with PREEMPT_RT
and without it (PREEMPT, PROVE_LOCKING, DEBUG_PREEMPT): all 60 checks
pass. Without PREEMPT_RT, packets sent through dev_queue_xmit(),
dev_direct_xmit(), pktgen, a tc redirect, XDP redirect and XDP_TX raise
no lockdep warning either.

Fixes: 948d4f214fde ("veth: Add driver XDP")
Cc: stable@vger.kernel.org # 6.12.x
Signed-off-by: Florent Carli <fcarli@gmail.com>
---
Notes (not part of the commit message):

- Guest runs with the patch showed rare stalls of 13 to 24 ms, including
  the one in the table. Two of them were traced: a vCPU showed no
  activity for that time, which points to the host.
- v1 was also tested on the system where we hit this: the Debian 7.3.4
  PREEMPT_RT kernel with only veth.ko rebuilt, and a nice 19 task
  sending 2000 packets/s through the same veth as the periodic packets.
  Without the patch: 6 late (3 over 3 ms) and 2 lost periodic packets in
  30 min, the first after 14 min. With it: none in 60 min.
- The reproducer (a small C program and the scripts that build and boot
  the guest) can be posted if useful.
- The analysis, the reproducer and this patch were prepared with an AI
  coding assistant (Claude); I reviewed and tested them and stand by
  them.
---
Changes in v2:
- Use preempt_disable_nested() (Sebastian).
- Limit the comment and the commit message to threaded NAPI, where the
  patch helps (Sashiko review, Sebastian).
- Drop the veth_poll() hunk: with threaded NAPI the thread re-schedules
  itself, so a preemption there only delays its own NAPI (Sashiko
  review). The helper goes with it.
- Cc stable from 6.12 on: PREEMPT_RT cannot be enabled on x86 before,
  and preempt_disable_nested() does not exist before 6.1.
- Explain why separate RT and non-RT interfaces leave a case open
  (Sebastian's question).
- Also tested without PREEMPT_RT, with lockdep and DEBUG_PREEMPT,
  through eight transmit paths (Sebastian's question about a
  preemptible ndo_start_xmit).
- New numbers: in the reproducer, the bursts no longer keep one fixed
  phase against the nice 19 sender.
- Link to v1: https://lore.kernel.org/r/20261204-veth-napi-rt-v1-1-02b900f75067@gmail.com
---
 drivers/net/veth.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/net/veth.c b/drivers/net/veth.c
index faa837acea7b7ec14445ce54708bb4dd2b9d7fd7..05dcade3c02a353da27865a9cecb0cf255bc54d6 100644
--- a/drivers/net/veth.c
+++ b/drivers/net/veth.c
@@ -303,11 +303,18 @@ static void __veth_xdp_flush(struct veth_rq *rq)
 {
 	/* Write ptr_ring before reading rx_notify_masked */
 	smp_mb();
+	/* Once napi_schedule_prep() has marked the NAPI, the other producers
+	 * leave the wake-up to this caller. On PREEMPT_RT the callers are
+	 * preemptible: with threaded NAPI, a preemption here would hold the
+	 * wake-up back for all of them.
+	 */
+	preempt_disable_nested();
 	if (!READ_ONCE(rq->rx_notify_masked) &&
 	    napi_schedule_prep(&rq->xdp_napi)) {
 		WRITE_ONCE(rq->rx_notify_masked, true);
 		__napi_schedule(&rq->xdp_napi);
 	}
+	preempt_enable_nested();
 }
 
 static int veth_xdp_rx(struct veth_rq *rq, struct sk_buff *skb)

---
base-commit: 90ae4042bd9f35a9098d14b1a12a43df9b326e2b
change-id: 20261203-veth-napi-rt-1f9678fde1a4

Best regards,
-- 
Florent Carli <fcarli@gmail.com>


