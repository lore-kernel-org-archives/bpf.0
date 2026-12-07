Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796659296;
	b=EH/2UKs5zCLI700VqOJNxSCNgT0ZsUey9oGG8ac3p7ddqtXOnH2XKfCt2HrenB0P7WK4
	 mc+KrTvY4mLDWQbk8b9EY0eRJA+mdxlBU/QjocasMyR1cTAR1PAk+2bQ0W+vWiLgSXZR1
	 Bs4Dw9cL4Cn4qnZVbvV+OFop/0UbHrPB5G3FMTBbeeH+BeDCFfdyqWy973nHrt/TF9vGv
	 AeZT+cx+vpvsEycVc9BQp9e1tid5HbW1XrhMVT0uTJIUS57ptFFrGShJi5DVbPvsFLNF4
	 G1i6PxxVZE8cZMfEJhr0ewR1adyddICLJPTDaEwI5FE6KD2eu6sKXdmGJiboitEAXdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796659296;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=rvC6An4HEB400wnD4wLafOmkIAc+mtURPWs7a0yuj/I=;
	b=pS79vs4UaHT69Kdgc4xs23HgTNqoRVKEdCCi4n78xdHqIApsaVy8HsbyIC2Pa6Sot7tF
	 rsiYZ13WwtPvXfSTuO4IEYWgttZDP4giEidXrfBWWhEYbhMIKVaFXcobGemF8CO6w3evi
	 SZDwOl/zNW111e9kAVzDeDMW9dDWzR/b3zwudwhdqv1IR9gGyRY0U/1EKT/2EbMSLrd+h
	 5B6BRM5dMMEhQ2JfrakXrnYBwCyr10h3VrZEH/XEryd0FX5yx7eSdFtoNI/KJilO2Peix
	 PjigpOsHXg4o6iyHLT8tZpW97OmdijaH3Znv6kAk5TXFPJIW++uB0n4EUkysoJ7iqzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E1ks6nhM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C44E606A322;
	Mon,  7 Dec 2026 16:01:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E1ks6nhM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D429C1F00A15;
	Mon,  7 Dec 2026 16:01:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796659296;
	bh=rvC6An4HEB400wnD4wLafOmkIAc+mtURPWs7a0yuj/I=;
	h=From:To:Cc:Subject:Date;
	b=E1ks6nhMZNW6/cLdcIQmhzpdjQYsEYE4A8+39oE4y2EkAGJo776npwPFTmwfWZUis
	 1vgbkicX4MsUmoAanb6Irxc2uMFA8jvUBrHZIKkRKUmYce99ajhQeHrAFttJSXP7pP
	 +yLnxFB/fOH7zqCuWRzlajR+gvgy4aK7U/5X8YHrSHnTvCp+R9Yzuk9rbUwT1+Asp0
	 RoLMpd9XRnFudNrpowNDUbhQSdgxsa0BhnBWDo0RqKcWVUneFMuzHfIiLFY/MidTBr
	 ot4+fxO0bfQailjs6uxwxSQBx/cHenHcEHee+CAsiOCSI/anPYIRuBj7ndxnt7RjSY
	 mVpDV0AoMMsGA==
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
	Jonathan Lemon <jonathan.lemon@gmail.com>
Subject: [PATCH net] xsk: Annotate the lockless accesses of cached_need_wakeup
Date: Mon,  7 Dec 2026 17:01:26 +0100
Message-ID: <20261207160128.3797634-1-bjorn@kernel.org>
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
their NAPI, while sendmsg, recvmsg and poll read them in the context
of the application, without a lock. Currently, all of these are plain
accesses, so the compiler may tear or repeat them. Poll reads the
flags twice: it may test one value and pass another to the driver.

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

Write the flags with WRITE_ONCE(), and read them with READ_ONCE(), once
in poll.

Fixes: 77cd0d7b3f25 ("xsk: add support for need_wakeup flag in AF_XDP rings")
Signed-off-by: Björn Töpel <bjorn@kernel.org>
---
 net/xdp/xsk.c | 23 +++++++++++++++--------
 1 file changed, 15 insertions(+), 8 deletions(-)

diff --git a/net/xdp/xsk.c b/net/xdp/xsk.c
index 48a835e53518..df195d31e11f 100644
--- a/net/xdp/xsk.c
+++ b/net/xdp/xsk.c
@@ -54,7 +54,8 @@ void xsk_set_rx_need_wakeup(struct xsk_buff_pool *pool)
 		return;
 
 	pool->fq->ring->flags |= XDP_RING_NEED_WAKEUP;
-	pool->cached_need_wakeup |= XDP_WAKEUP_RX;
+	WRITE_ONCE(pool->cached_need_wakeup,
+		   pool->cached_need_wakeup | XDP_WAKEUP_RX);
 }
 EXPORT_SYMBOL(xsk_set_rx_need_wakeup);
 
@@ -71,7 +72,8 @@ void xsk_set_tx_need_wakeup(struct xsk_buff_pool *pool)
 	}
 	rcu_read_unlock();
 
-	pool->cached_need_wakeup |= XDP_WAKEUP_TX;
+	WRITE_ONCE(pool->cached_need_wakeup,
+		   pool->cached_need_wakeup | XDP_WAKEUP_TX);
 }
 EXPORT_SYMBOL(xsk_set_tx_need_wakeup);
 
@@ -81,7 +83,8 @@ void xsk_clear_rx_need_wakeup(struct xsk_buff_pool *pool)
 		return;
 
 	pool->fq->ring->flags &= ~XDP_RING_NEED_WAKEUP;
-	pool->cached_need_wakeup &= ~XDP_WAKEUP_RX;
+	WRITE_ONCE(pool->cached_need_wakeup,
+		   pool->cached_need_wakeup & ~XDP_WAKEUP_RX);
 }
 EXPORT_SYMBOL(xsk_clear_rx_need_wakeup);
 
@@ -98,7 +101,8 @@ void xsk_clear_tx_need_wakeup(struct xsk_buff_pool *pool)
 	}
 	rcu_read_unlock();
 
-	pool->cached_need_wakeup &= ~XDP_WAKEUP_TX;
+	WRITE_ONCE(pool->cached_need_wakeup,
+		   pool->cached_need_wakeup & ~XDP_WAKEUP_TX);
 }
 EXPORT_SYMBOL(xsk_clear_tx_need_wakeup);
 
@@ -1378,7 +1382,7 @@ static int __xsk_sendmsg(struct socket *sock, struct msghdr *m, size_t total_len
 		return 0;
 
 	pool = xs->pool;
-	if (pool->cached_need_wakeup & XDP_WAKEUP_TX) {
+	if (READ_ONCE(pool->cached_need_wakeup) & XDP_WAKEUP_TX) {
 		if (xs->zc)
 			return xsk_wakeup(xs, XDP_WAKEUP_TX);
 		return xsk_generic_xmit(sk);
@@ -1418,7 +1422,7 @@ static int __xsk_recvmsg(struct socket *sock, struct msghdr *m, size_t len, int
 	if (xsk_no_wakeup(sk))
 		return 0;
 
-	if (xs->pool->cached_need_wakeup & XDP_WAKEUP_RX && xs->zc)
+	if (READ_ONCE(xs->pool->cached_need_wakeup) & XDP_WAKEUP_RX && xs->zc)
 		return xsk_wakeup(xs, XDP_WAKEUP_RX);
 	return 0;
 }
@@ -1441,6 +1445,7 @@ static __poll_t xsk_poll(struct file *file, struct socket *sock,
 	struct sock *sk = sock->sk;
 	struct xdp_sock *xs = xdp_sk(sk);
 	struct xsk_buff_pool *pool;
+	u8 need_wakeup;
 
 	sock_poll_wait(file, sock, wait);
 
@@ -1449,10 +1454,12 @@ static __poll_t xsk_poll(struct file *file, struct socket *sock,
 		goto out;
 
 	pool = xs->pool;
+	/* Drivers change it from their NAPI */
+	need_wakeup = READ_ONCE(pool->cached_need_wakeup);
 
-	if (pool->cached_need_wakeup) {
+	if (need_wakeup) {
 		if (xs->zc)
-			xsk_wakeup(xs, pool->cached_need_wakeup);
+			xsk_wakeup(xs, need_wakeup);
 		else if (xs->tx)
 			/* Poll needs to drive Tx also in copy mode */
 			xsk_generic_xmit(sk);

base-commit: 229a3df3965f65d673a40b89433518812091eee5
-- 
2.53.1

