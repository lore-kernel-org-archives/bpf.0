Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796797464;
	b=qFsvm+R9GilQBJDKGyjVWEFDXNOcHfF4acBBVKC5daN+7Y7GDGKtOydRgU9qKrAhKc6P
	 HVx+98vcOlvp1504Y5mQPDdiz0YVyix2eDXB3hh0/oxnVltzZ86832EMMfBmQj8sXGCK6
	 SKMVwG4zxzdFbhcvvFD+AKDtitvt+129JCfzR9TIYbbGF9c8824z6Jvw0E6TTyGOktMu9
	 GjO0bNQZIfpmW9LIQsbBydAns0r6g1dWXcqlFOFIk2dOtNCsILvIpVd3/27yx/75Ui2y7
	 w+6IlvRY9/SiBeIUdiSyB/kS4SHicpdMlYMsN/llXv9we513UgeHlRJ6UbRnPwpK6VA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796797464;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=vWROA82h6SWfPKyI6b5fLl0/DSbN6PXR8Med7udAK3Y=;
	b=u+TGfPZzBY5ITxkB60zNeAfxJGow1P+oJ3f+JCyG6vsH3y4Wukq12BEl50HhjBL9qici
	 IR1YbhJ2OVPDBE7IXNWYPcNVCmuAF9LtrTnpk315CvcFGI0ec2Ws03T4kHAN5YqnrnHWl
	 DGxgl+giUHxIvM20j/bcyxYAn3gs1tJSHYKKkphg2Zcz57F8K5BE7ew6dM/e8j1BMCoQD
	 Jl/G59qEE1dHvKF6SGe4FTDoFU0eNKH4a/xmaJsU/nB+3TkdJ6WKTU9oBT7BGXLJcPsYo
	 4Bg9ZwMTihyYKvhSuLcAYqxadCiFLJUZ/B31yCFRWt4vsmY9Yucxz+a214j3QBxGc+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OOeKoDYl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81830606A335;
	Wed,  9 Dec 2026 06:24:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OOeKoDYl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C711A1F0092B;
	Wed,  9 Dec 2026 06:24:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796797464;
	bh=vWROA82h6SWfPKyI6b5fLl0/DSbN6PXR8Med7udAK3Y=;
	h=From:To:Cc:Subject:Date;
	b=OOeKoDYl4btp59IfEENXFi+6vNQQudUDAoIxwupnTuPgZm5QjZ1RW8RP/QI83uM2E
	 FkdejVPATn9SrZk1Ilu5thC1hsXspqkSGPatKMVQgDMPpSCcGZzM+9FW0WYw/2bEgw
	 fjESvA1Z1tEh8S5XeYMAt/+AgKBj9HF710iaFBQQISt52aylDCNlO6b13GrKd0zf7+
	 R7lLoVfURf2PIv7D/M7J2qIem5ZIuCQYvfbUGErKLerDBBG6OZwrrCxJjiMjXEfvj/
	 1X3OGEda3+EeCXbENjr5lx/qarIvV5plWm+bDEalso5lxF4yFfSoKw9KB+wwPKETKj
	 X2St0hG8uPFUg==
From: =?UTF-8?q?Bj=C3=B6rn=20T=C3=B6pel?= <bjorn@kernel.org>
To: Magnus Karlsson <magnus.karlsson@intel.com>,
	Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	John Fastabend <john.fastabend@gmail.com>,
	netdev@vger.kernel.org,
	bpf@vger.kernel.org
Cc: =?UTF-8?q?Bj=C3=B6rn=20T=C3=B6pel?= <bjorn@kernel.org>,
	Stanislav Fomichev <sdf@fomichev.me>,
	Simon Horman <horms@kernel.org>,
	Jonathan Lemon <jonathan.lemon@gmail.com>,
	Jason Xing <kerneljasonxing@gmail.com>
Subject: [PATCH net v2] xsk: Annotate the lockless accesses of cached_need_wakeup
Date: Wed,  9 Dec 2026 07:24:14 +0100
Message-ID: <20261209062415.1395606-1-bjorn@kernel.org>
X-Mailer: git-send-email 2.56.1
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

Drivers set and clear the need_wakeup flags of a buffer pool from
their NAPI, while sendmsg, recvmsg and poll read them without a lock.
Currently, the RX and TX flags share one byte, and all accesses are
plain. RX and TX may run in different NAPIs, as on igb with separate
RX and TX vectors. Then the helpers of one direction read the byte
while the other changes it, and two updates at once could lose one.

KCSAN reports the race with igb in zero-copy mode:

  BUG: KCSAN: data-race in xsk_clear_rx_need_wakeup / xsk_poll

  read-write to 0xffff0000ca569ba5 of 1 bytes by interrupt on cpu 0:
   xsk_clear_rx_need_wakeup+0x6c/0x90
   igb_clean_rx_irq_zc+0xac0/0xb28
   igb_poll+0x7ac/0x20c8
   __napi_poll+0x64/0x218
   net_rx_action+0x2c4/0x670

  read to 0xffff0000ca569ba5 of 1 bytes by task 328 on cpu 2:
   xsk_poll+0x14c/0x2e8
   sock_poll+0x158/0x180
   do_sys_poll+0x520/0x8a8

  value changed: 0x03 -> 0x02

Keep each direction in a field of its own, with a single writer, and
access the fields with READ_ONCE() and WRITE_ONCE(). Poll reads each
field once. The TX flag still starts set at bind, also in copy mode
and for drivers that never clear it. The ring flags are still set
before the cached flags, as before.

Found with KCSAN on igb in QEMU, with a zero-copy socket whose FILL
ring runs dry. Without this patch, a run gives 103 reports, or 257
with RX and TX vectors on different CPUs. An AI review of v1 found the
plain reads it left, which still give 3 reports there. With this patch
there are none, and the AF_XDP selftests on igb and veth are
unchanged. Not tested on hardware.

Fixes: 77cd0d7b3f25 ("xsk: add support for need_wakeup flag in AF_XDP rings")
Signed-off-by: Björn Töpel <bjorn@kernel.org>
---
Changes in v2:
- Keep RX and TX in separate fields, so that the helpers of one
  direction do not read or write the other's, and no update can be
  lost. Read them with READ_ONCE() in the helpers too (Sashiko).
- Say how the race was found and how the patch was tested.
- v1: https://lore.kernel.org/netdev/20261207160128.3797634-1-bjorn@kernel.org/

 include/net/xsk_buff_pool.h |  3 ++-
 net/xdp/xsk.c               | 27 +++++++++++++++------------
 net/xdp/xsk_buff_pool.c     |  2 +-
 3 files changed, 18 insertions(+), 14 deletions(-)

diff --git a/include/net/xsk_buff_pool.h b/include/net/xsk_buff_pool.h
index 02e89350faf9..cc2bb8aaff45 100644
--- a/include/net/xsk_buff_pool.h
+++ b/include/net/xsk_buff_pool.h
@@ -85,7 +85,8 @@ struct xsk_buff_pool {
 	u32 tx_zc_pending_descs;
 	u32 xdp_zc_max_segs;
 	u8 tx_metadata_len; /* inherited from umem */
-	u8 cached_need_wakeup;
+	u8 cached_rx_need_wakeup;
+	u8 cached_tx_need_wakeup;
 	bool uses_need_wakeup;
 	bool unaligned;
 	bool tx_sw_csum;
diff --git a/net/xdp/xsk.c b/net/xdp/xsk.c
index c01e7087020f..0318e02e8e0c 100644
--- a/net/xdp/xsk.c
+++ b/net/xdp/xsk.c
@@ -56,11 +56,11 @@ static struct kmem_cache *xsk_tx_generic_cache;
 
 void xsk_set_rx_need_wakeup(struct xsk_buff_pool *pool)
 {
-	if (pool->cached_need_wakeup & XDP_WAKEUP_RX)
+	if (READ_ONCE(pool->cached_rx_need_wakeup))
 		return;
 
 	pool->fq->ring->flags |= XDP_RING_NEED_WAKEUP;
-	pool->cached_need_wakeup |= XDP_WAKEUP_RX;
+	WRITE_ONCE(pool->cached_rx_need_wakeup, XDP_WAKEUP_RX);
 }
 EXPORT_SYMBOL(xsk_set_rx_need_wakeup);
 
@@ -68,7 +68,7 @@ void xsk_set_tx_need_wakeup(struct xsk_buff_pool *pool)
 {
 	struct xdp_sock *xs;
 
-	if (pool->cached_need_wakeup & XDP_WAKEUP_TX)
+	if (READ_ONCE(pool->cached_tx_need_wakeup))
 		return;
 
 	rcu_read_lock();
@@ -77,17 +77,17 @@ void xsk_set_tx_need_wakeup(struct xsk_buff_pool *pool)
 	}
 	rcu_read_unlock();
 
-	pool->cached_need_wakeup |= XDP_WAKEUP_TX;
+	WRITE_ONCE(pool->cached_tx_need_wakeup, XDP_WAKEUP_TX);
 }
 EXPORT_SYMBOL(xsk_set_tx_need_wakeup);
 
 void xsk_clear_rx_need_wakeup(struct xsk_buff_pool *pool)
 {
-	if (!(pool->cached_need_wakeup & XDP_WAKEUP_RX))
+	if (!READ_ONCE(pool->cached_rx_need_wakeup))
 		return;
 
 	pool->fq->ring->flags &= ~XDP_RING_NEED_WAKEUP;
-	pool->cached_need_wakeup &= ~XDP_WAKEUP_RX;
+	WRITE_ONCE(pool->cached_rx_need_wakeup, 0);
 }
 EXPORT_SYMBOL(xsk_clear_rx_need_wakeup);
 
@@ -95,7 +95,7 @@ void xsk_clear_tx_need_wakeup(struct xsk_buff_pool *pool)
 {
 	struct xdp_sock *xs;
 
-	if (!(pool->cached_need_wakeup & XDP_WAKEUP_TX))
+	if (!READ_ONCE(pool->cached_tx_need_wakeup))
 		return;
 
 	rcu_read_lock();
@@ -104,7 +104,7 @@ void xsk_clear_tx_need_wakeup(struct xsk_buff_pool *pool)
 	}
 	rcu_read_unlock();
 
-	pool->cached_need_wakeup &= ~XDP_WAKEUP_TX;
+	WRITE_ONCE(pool->cached_tx_need_wakeup, 0);
 }
 EXPORT_SYMBOL(xsk_clear_tx_need_wakeup);
 
@@ -1449,7 +1449,7 @@ static int __xsk_sendmsg(struct socket *sock, struct msghdr *m, size_t total_len
 		return 0;
 
 	pool = xs->pool;
-	if (pool->cached_need_wakeup & XDP_WAKEUP_TX) {
+	if (READ_ONCE(pool->cached_tx_need_wakeup)) {
 		if (xs->zc)
 			return xsk_wakeup(xs, XDP_WAKEUP_TX);
 		return xsk_generic_xmit(sk);
@@ -1489,7 +1489,7 @@ static int __xsk_recvmsg(struct socket *sock, struct msghdr *m, size_t len, int
 	if (xsk_no_wakeup(sk))
 		return 0;
 
-	if (xs->pool->cached_need_wakeup & XDP_WAKEUP_RX && xs->zc)
+	if (READ_ONCE(xs->pool->cached_rx_need_wakeup) && xs->zc)
 		return xsk_wakeup(xs, XDP_WAKEUP_RX);
 	return 0;
 }
@@ -1512,6 +1512,7 @@ static __poll_t xsk_poll(struct file *file, struct socket *sock,
 	struct sock *sk = sock->sk;
 	struct xdp_sock *xs = xdp_sk(sk);
 	struct xsk_buff_pool *pool;
+	u8 need_wakeup;
 
 	sock_poll_wait(file, sock, wait);
 
@@ -1520,10 +1521,12 @@ static __poll_t xsk_poll(struct file *file, struct socket *sock,
 		goto out;
 
 	pool = xs->pool;
+	need_wakeup = READ_ONCE(pool->cached_rx_need_wakeup) |
+		      READ_ONCE(pool->cached_tx_need_wakeup);
 
-	if (pool->cached_need_wakeup) {
+	if (need_wakeup) {
 		if (xs->zc)
-			xsk_wakeup(xs, pool->cached_need_wakeup);
+			xsk_wakeup(xs, need_wakeup);
 		else if (xs->tx)
 			/* Poll needs to drive Tx also in copy mode */
 			xsk_generic_xmit(sk);
diff --git a/net/xdp/xsk_buff_pool.c b/net/xdp/xsk_buff_pool.c
index 5ec092f7cb6f..2e8e8891b0f9 100644
--- a/net/xdp/xsk_buff_pool.c
+++ b/net/xdp/xsk_buff_pool.c
@@ -202,7 +202,7 @@ int xp_assign_dev(struct xsk_buff_pool *pool,
 	 * for supporting drivers that do not implement this
 	 * feature. They will always have to call sendto() or poll().
 	 */
-	pool->cached_need_wakeup = XDP_WAKEUP_TX;
+	pool->cached_tx_need_wakeup = XDP_WAKEUP_TX;
 
 	dev_hold(netdev);
 	/*

base-commit: 8a1263432522e04e3e56b2af6925cae8ab271566
-- 
2.56.1

