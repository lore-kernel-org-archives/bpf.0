Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796824721;
	b=Z41iOqHbE7tEzQfQLPhH2DPUWmyUAzPbimvsF60HL22d/SL/nKUvFIML84lUH9WFoZ9l
	 oshVjL0u+zWJbDiuaUx91msmoUjy6nnRV+e1h2l3y0Bcrh2EzE2pir2OMHx49M8TXPAOr
	 w3Y4rs4gxkiKipvuoTEpAiKcSQ9yJPFssnY3wbkReWPaEkstBLBQihc+uOx4HUHZq/4VS
	 3w3dYAOiNyQNjALRAjTi1KFgcqOjirKzOCXUXPRBWzHYeBW5h3KEBm5wC3syl7wFAYuPz
	 3tRUYG42WbVHnce7tLiVJaUJCv+YeeF8/PMAT5OK5AwHhXYkn3cXE3pwravoHzhc3Ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796824721;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=F2oIfFrCGzumla30kuVE0M0kzHCgJPorKE0b5QKloYQ=;
	b=cGyszh1JfvBr7VSGu1BikMI12swhTHu5QSHGmlraG+ZC81v08CRyuzMbZSKgUSuI0GbK
	 g8VmvpuzseKjpD4iIT6K5vsRLzMexOQLncTVUhKuBfQyn6oGRYwkGgpL7iGdhJMMZZ3we
	 lKudHvrm4VJtN1jyL0x5PlGd3Zz0LnT5JxsaDJ1P313nQbQnGrRaEriAKFIwQuul/yN3q
	 3Apb0jDAjCVHFxFaomqnBOBjdVL5LHhyimMZLYFIGGD9N2Ca86O+5GY9O+6socS6Iu1aw
	 WSn9HTxZwbQ+tJ+e3QSDPrgSqz0NlfudqPF4ye0iwz2LPdcb/3n0/YgLLxdXxpyKdOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pbfmbcuf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EE42606A31D;
	Wed,  9 Dec 2026 13:58:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pbfmbcuf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 79CEA1F0092B;
	Wed,  9 Dec 2026 13:58:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796824721;
	bh=F2oIfFrCGzumla30kuVE0M0kzHCgJPorKE0b5QKloYQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PbfmbcufKaUfVD/wJGNmBAcfPDB1tenQSLIpqRhQiBk6NSspXbTLtzhuUjIMg/MTS
	 DFmfp3Tc+WibR73EJQ2wLPRglfCQeiCXjgeg7Nn3j6SnF1cwTenjPArH1UPcVYWSeS
	 T9NsILIYTiws34Vk9PiGx/ZJEPQ/ZDZqaVH22wyy10CIS0Yti3DQLW22lBEvHIR1TP
	 oduOv58o7lTLb6/GIYNi/kEeHxFdaCue9MZ10DiuHX+Cx4YGWVD3w/H27wzrVoNWYe
	 gvCrfVROL2BH9g2xwQxZ9oFPtPRMtio7K6+2B31brYO2lldawHYQ05BWo2NnlOeNnZ
	 f/2hvfH3wet9g==
From: hawk@kernel.org
To: netdev@vger.kernel.org
Cc: andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	ast@kernel.org,
	daniel@iogearbox.net,
	hawk@kernel.org,
	john.fastabend@gmail.com,
	sdf@fomichev.me,
	bpf@vger.kernel.org,
	mkroemeke@cloudflare.com,
	matt@readmodwrite.com,
	kernel-team@cloudflare.com,
	simon.schippers@tu-dortmund.de,
	willemb@google.com,
	toshiaki.makita1@gmail.com
Subject: [PATCH net v2 1/2] veth: order rx_notify_masked store before __napi_schedule()
Date: Wed,  9 Dec 2026 14:58:30 +0100
Message-ID: <20261209135831.191149-2-hawk@kernel.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209135831.191149-1-hawk@kernel.org>
References: <20261209135831.191149-1-hawk@kernel.org>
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

From: Marek Kroemeke <mkroemeke@cloudflare.com>

__veth_xdp_flush() stores rx_notify_masked = true and then calls
__napi_schedule(). With threaded NAPI, ____napi_schedule() sets
NAPI_STATE_SCHED_THREADED with a relaxed set_bit() before
wake_up_process(). An awake NAPI kthread in napi_thread_wait() sees the
bit with test_bit(), without the barriers in wake_up_process().

On weakly ordered CPUs such as ARM64, the rx_notify_masked store can
become visible after the set_bit(). The kthread can then complete a
full poll in between (masked is rq->rx_notify_masked):

  producer CPU                    NAPI kthread
  ------------                    ------------
  WRITE_ONCE(masked, true)
  set_bit(SCHED_THREADED)
                                  test_bit(SCHED_THREADED)
                                  veth_poll()
                                    napi_complete_done()
                                    smp_store_mb(masked, false)
  store masked = true lands, overwrites false

  any producer CPU, later
  __veth_xdp_flush()
    masked is true: skip NAPI

Now rx_notify_masked is true while NAPI is idle. __veth_xdp_flush()
never schedules NAPI again, and the ring stays full. We saw this on
ARM64 (Ampere Altra Max) with threaded NAPI and a qdisc on the veth:
the TXQ stayed stopped for good. veth has no ndo_tx_timeout, so
nothing recovers it.

Without a qdisc, veth_xmit() drops the packet instead of stopping the
TXQ. The stuck queue then silently drops all its packets, until the
receiving veth goes down or the last of XDP and GRO is turned off on
it. Kernels before commit dc82a33297fc ("veth: apply qdisc backpressure
on full ptr_ring to reduce TX drops") drop in the same way, with or
without a qdisc.

Commit 68468d8c4cd4 ("veth: fix races around rq->rx_notify_masked")
opened this window in v5.17, when it moved napi_schedule_prep(), a
fully ordered atomic, before the store.

Add smp_wmb() between the store and __napi_schedule(). It pairs with
the kthread side: the test_bit() control dependency in
napi_thread_wait() and the fully ordered try_cmpxchg() in
napi_complete_done() order the later smp_store_mb() in veth_poll(). On
x86_64 smp_wmb() is only a compiler barrier.

The ordering gap is in the threaded NAPI handoff: ____napi_schedule()
sets NAPI_STATE_SCHED_THREADED with a relaxed set_bit(). A barrier there
would also cover other drivers with the same pattern. This patch fixes
veth only, to keep the stable backport small. A core change can follow
separately.

Verified with herd7 7.58, with the LKMM of v6.18.65 and with herd7's
arm64 model. Without smp_wmb(), every test reaches the bad state:
rx_notify_masked is true while NAPI is idle. With smp_wmb() in
__veth_xdp_flush(), the producer handoff tests report Never, also with
two producers, with two polls by the kthread, and for arm64 with
dmb ishst. The tests and results are here:

  https://github.com/netoptimizer/veth-backpressure-performance-testing/tree/main/memory-model

Fixes: 68468d8c4cd4 ("veth: fix races around rq->rx_notify_masked")
Suggested-by: Matt Fleming <matt@readmodwrite.com>
Signed-off-by: Marek Kroemeke <mkroemeke@cloudflare.com>
Reviewed-by: Simon Schippers <simon.schippers@tu-dortmund.de>
Signed-off-by: Jesper Dangaard Brouer <hawk@kernel.org>
---
 drivers/net/veth.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/net/veth.c b/drivers/net/veth.c
index faa837acea7b..3429d5e6de13 100644
--- a/drivers/net/veth.c
+++ b/drivers/net/veth.c
@@ -306,6 +306,10 @@ static void __veth_xdp_flush(struct veth_rq *rq)
 	if (!READ_ONCE(rq->rx_notify_masked) &&
 	    napi_schedule_prep(&rq->xdp_napi)) {
 		WRITE_ONCE(rq->rx_notify_masked, true);
+		/* Order rx_notify_masked before NAPI_STATE_SCHED_THREADED.
+		 * Pairs with try_cmpxchg() in napi_complete_done().
+		 */
+		smp_wmb();
 		__napi_schedule(&rq->xdp_napi);
 	}
 }
-- 
2.43.0

