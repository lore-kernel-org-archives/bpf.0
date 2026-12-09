Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796824717;
	b=QU/6xidIubpPsrFXZorsteTdw/UY+ErH+mvayHEHUeQsnF3g7VIIRtJDPcCDNQ9ZWRj4
	 KAp1cQLV4Z9kSlh8VtN+Mphnj6Y0wjJrbaT6EkFfgZfuRFaYXLYC1afJ0QU7oMQ7kRXgj
	 //Dd3AMaxctyBnAezKtbm+OQBl24/Ct9mX+v1TFGhe50ct6K5n+taHNLLLJyeOOWr4snz
	 49m9WJGDw+uGxa4hnw8YHtecF9I/ghrWD5Ly4TRTdFR6W/OsY7J0aLIE3LwzlI053n+Ws
	 /1m/ornG/J+EhJ72uXk6BszuBdzq2l0oMkWQwCuZkwEqJj/bL/82AN8gUpWOxJAs8mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796824717;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jSNhhmHiUx1jpUd1vr0h3S23Y7M+mDag6jkx9f+vz+c=;
	b=FCFNvu/UTiA+KYxNFIe+jA+FyAmULhTLIgVRbUuPyOhY3FsbFSqFSIuTemdCiitTZ4bR
	 J/wswq0F1FtYEue3xuUuZixx02FuueFRLjaUwCeF1vooTQBGl7WKPNKojLRQZjkUYhRDj
	 ukGSB7KvASToyQYfyo6wI4tg/wLlF60A1v9xigAyN+Dpf+iLSUhG+cuNOX0kwMQr/BAZ+
	 zP8XV6ApbECSS8hQb4813+I8zdvN1uBCG97Yra0D2Y3+6m3vgWRwSMyUQHKEuMz1lNn2f
	 GzdzcqgRQVVTSUQJy0hrfoOqs0Y2A+9ZBsiuqbF0VXzHTFYXOdskT0aOI+IDFGNCtBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="hCb1i/DD";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47B03606A32D;
	Wed,  9 Dec 2026 13:58:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hCb1i/DD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 913261F0092B;
	Wed,  9 Dec 2026 13:58:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796824717;
	bh=jSNhhmHiUx1jpUd1vr0h3S23Y7M+mDag6jkx9f+vz+c=;
	h=From:To:Cc:Subject:Date;
	b=hCb1i/DDmNR3z6P0OsnNUlLHgIHGHxl17VwrXJNFQ6OEfqLTyq8S24Jtav6ejMhD+
	 vbIpOs25fy2WPpFFnL4oTdAP98Jhdp0/9IXBu0nSN7q9FuPBzdLS1bubB4pw39TOnS
	 W7Ll46k4jb/RXePGCysa+G8+EXfMVxXLl6WcxS6GDMzPzuXywq5oj7LKDRVCVjApoi
	 pBpLDQYRARHJ4QtXNfxLIbO1O8dL9NtFAhGspyFuVSLH+tIrW/WUw8v1Y4mULjbKya
	 WVwTtq6FfcTtVuE+fl68DMVb7U2f1YjDc2tmiEn9bH45+etiTSmfb7gYtrdIS1EV9P
	 5HGxmlcnpgpUw==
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
Subject: [PATCH net v2 0/2] veth: fix lost NAPI wakeup with threaded NAPI
Date: Wed,  9 Dec 2026 14:58:29 +0100
Message-ID: <20261209135831.191149-1-hawk@kernel.org>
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
Content-Transfer-Encoding: 8bit

From: Jesper Dangaard Brouer <hawk@kernel.org>

On ARM64 servers (Ampere Altra Max) with threaded NAPI, veth TX queues
can stall permanently. The peer rq has rx_notify_masked set while its
NAPI is idle. Producers then skip scheduling NAPI, and nothing drains
the ptr_ring. With a qdisc, the TXQ stays stopped, because of commit
dc82a33297fc ("veth: apply qdisc backpressure on full ptr_ring to
reduce TX drops"). Without a qdisc, veth silently drops all packets for
that queue.

The cause is a missing write barrier. __veth_xdp_flush() stores
rx_notify_masked = true, then __napi_schedule() sets
NAPI_STATE_SCHED_THREADED with a relaxed set_bit(). On ARM64 the second
store can become visible first. An awake NAPI kthread on another CPU
then runs a full poll and stores rx_notify_masked = false, and the late
true store lands after it. Commit 68468d8c4cd4 ("veth: fix races around
rq->rx_notify_masked") opened this window, when it moved
napi_schedule_prep() before the store.

Patch 1 is the fix: smp_wmb() in __veth_xdp_flush().

Patch 2 adds the same barrier to the re-arm path in veth_poll(). That
path can only race when a socket busy-polls a threaded NAPI. The patch
moves the schedule sequence into one helper, so both paths share it.

herd7 litmus tests back both patches, for LKMM and for herd7's arm64
model. Without a barrier, the bad state is reachable. With patch 1
only, it is still reachable through the busy poll re-arm. With both
patches, no test reaches it. Tests and results:

  https://github.com/netoptimizer/veth-backpressure-performance-testing/tree/main/memory-model

Testing: selftests/net/veth.sh passes in virtme-ng on the net tree.

---
Patch 2 has a context-only conflict with net-next commit 5c959d1a51fd
("veth: wake the peer txq in the middle of the NAPI poll"), which
changes a comment next to the re-arm hunk. git am -3 resolves it.

Changes in v2:
- Drop the dev_watchdog patch, it is not a fix. It goes to net-next
  separately (Willem).
- Comment what smp_wmb() pairs with on the kthread side (Simon
  Schippers, Willem).
- Drop the watchdog reference from the patch 1 changelog.
- Add Reviewed-by from Simon Schippers.
- Rebase on net.

v1: https://lore.kernel.org/all/20261130094000.2022376-1-hawk@kernel.org/

Jesper Dangaard Brouer (1):
  veth: order rx_notify_masked store in the veth_poll() re-arm path

Marek Kroemeke (1):
  veth: order rx_notify_masked store before __napi_schedule()

 drivers/net/veth.c | 28 +++++++++++++++++-----------
 1 file changed, 17 insertions(+), 11 deletions(-)

-- 
2.43.0
