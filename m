Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797963897;
	b=k+naeeTodQeH/Ie317ZJqVnSDUrbKJ+9ZNQzwx0Y4rw3SjgIZ+x/nya/e8zibKhXl9H+
	 IlJwQEhd5N5mW1n/qLO9t8T6PeDv6mDwJFooq/X5btQEz9xGYjeq8pUVaXTTvipTle6Q0
	 eRwparIf/kYQHz5poktarTp6kNxlv3aUZ5jSFuDroiW2Ab/pKNgYEgMcZSjPWt3F5ZBdK
	 ppJ961YvMru7REX9VtG/4YrM5Q2mUIQwLIjzveU+FxCqd4uND+EPmnis8v6o6u7zOQD3Q
	 O1c/xMrohmEkTQlHag2d6HTtwJYnWKlehDX1sWe5rV8dEFwuAGwhX4d47VOTz0V+pcQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797963897;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=GBt3sjTI+ZhTzzll+T5Gw0vxgVlXM3gfNqyNNO3uCF8=;
	b=VshWqMBcPvj0FycpSOYsiP2mDoryZFd4ikanYz2k4eHOh8IjaJPtQf9vxN377SM0kl0i
	 T3Hk7yIvEXEJEJ+Cl/LvEkkiPxLnROy0xwSmdywHDI1Ty7vcTr45ef1fWQoqmAam7Ny7o
	 7I1G+rEM3apPBizFoOjqanplFx1pIeE0MA2PPYljpBiBa8lzoMlGPnZgf3fX96BIlgiAV
	 qRfj0fu2vhOX1bcUopMr6Izu5ImRopiaPud2g4oVawSA0SaegWy+l5vfoxu0ZAICbBGe0
	 TTAp2AkxISuYTSqs8HcNksLszZ19o/4+QvEPrtKo5Xsv+dV4B4GD3fgaEhy34TvJu4w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oKdll7xd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FA46606A31A;
	Tue, 22 Dec 2026 18:24:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oKdll7xd
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797963897;
	b=VghqUUJHcDf3mkj9TvJ+DeUPgwKS+X0nL7umlHWoZUGaiLJAS0u4biIF/vjRafrlQPGN
	 2rEeVt+LEtcEDgC49vAUsFv812ThQbWDSoz6764xp4E3DrQtR/zR0RAU1u2eXGBZQg+as
	 PnRoiV4raw4VXzIHsf1xNJPg9o4qcG6u0dp3ydv8rKqZ0coyf3huIYks0WeC6/8VCr12j
	 YBd5Eo8/WQWwaJQNOWaJj2KvFoWn4L0l1fuv6kD6F8TAqaNuyY+/ADwmH3RjWKoJKU88n
	 mnEx9PE2lZvHS1Rmy3AtbOYAXwyRNxUIm3IVt679N01QE7PAfl/f+FH9N0osweb7TQQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797963897;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=GBt3sjTI+ZhTzzll+T5Gw0vxgVlXM3gfNqyNNO3uCF8=;
	b=ux1IRIK9CRmd+yqeo0pUK2ctyal/zV1H1sbfDJfjSx5dkVI1em17H5LDlOwlXbXPz9ix
	 9aOoFw7VSkNr1NMFuni/o3VBEHRvZiEwbhRBchY0qogIyzj8nEgdosKInAe7So/qSWXI2
	 iFVWvLJ3aY/754q9ORXEw9TRohUw0oqtXMJR7IiClHV0qH++Pr7p0HHdllUd7uuI84KEi
	 OqYPly1LjYhz/intRMm4eee8+YYJ+ixc6rRv2vaC0nPg7XmmtzAOFR2uB+kO5F0TRRPij
	 5m+NpGyBFnLu22H+AEiqgJo7Q+lCjU+b+TDfzPYwn9pzqtPomwabj7VTQ0GQTJVQluQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B7FB81F000D9;
	Tue, 22 Dec 2026 18:24:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797963897;
	bh=GBt3sjTI+ZhTzzll+T5Gw0vxgVlXM3gfNqyNNO3uCF8=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=oKdll7xdJ8x5w3J0Pip23yjFCU2UthcRNVpWA/3bMY9bDd4K7U8Ppod/7DQT1KmNC
	 2bzxO82Rmk/LjkQXDdALH3aK81BYTgEogRYx08h851U7971A6YlrGWLXsKBadpn3CL
	 ORqIlxWdzbuul8OfvCY0bf8W/lQiFNwDZqyvvRHusebQX75H0z3eO+j1RhZ0AImoGR
	 oBkQ7C2czsTkpyHvpaA8mgxu0AdNxUtDjM8RlBLyENlW0d97ybzDsJuchNj6D0mG/5
	 x4qkg/P+Skcn9P2WTc5HcsKDIs/YLBtboscJxH5aS4V/PiNsqxet58xdO/vJBLALpt
	 m92gGKpglIPgA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E019956A16;
	Tue, 22 Dec 2026 18:24:55 +0000 (UTC)
From: James Sawyer via B4 Relay <devnull+james.jamessawyer.co.uk@kernel.org>
Date: Tue, 22 Dec 2026 18:24:48 +0000
Subject: [PATCH net] net: gro: do not inflate truesize of socket-owned skbs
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
Message-Id: <20261222-gro-truesize-v1-1-614dfc9f072e@jamessawyer.co.uk>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMwQrCMBAFf6W8swGzVUF/RTzU+FrXQyq7aRFL/
 92oxxmYWeA0pePULDDO6jrmCnHTIN27PDDorTJkK4coImGwMRSb6PpmYNvuuiP7FPcRNXkae33
 9dmdkFlz+0qfrg6l8R1jXD+JeI4t1AAAA
X-Change-ID: 20261222-gro-truesize-e334a9efc151
To: "David S. Miller" <davem@davemloft.net>, 
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, 
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, 
 Simon Horman <horms@kernel.org>, Alexei Starovoitov <ast@kernel.org>, 
 Daniel Borkmann <daniel@iogearbox.net>, 
 Jesper Dangaard Brouer <hawk@kernel.org>, 
 John Fastabend <john.fastabend@gmail.com>, 
 Stanislav Fomichev <sdf@fomichev.me>
Cc: netdev@vger.kernel.org, bpf@vger.kernel.org, 
 James Sawyer <james@jamessawyer.co.uk>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797963895; l=4957;
 i=james@jamessawyer.co.uk; s=20261203; h=from:subject:message-id;
 bh=kd4HY8Mb3VfbSpZ9q1ABmk0y/AXBZdG+wLx0sHC9FaQ=;
 b=bkJF1rOAsVbn+dM+yihYm+E2UAG9vNukzzqJgUvnF2qpWq+1r8I4MGf0/Ff9kc/3+JyDomLgR
 ubEr52x4UGFCJhe4mUAjPe7mcKYzOdTx4dZgjhAULwfXO0Uxo5nWLED
X-Developer-Key: i=james@jamessawyer.co.uk; a=ed25519;
 pk=97d0xHacZOmlJXs5Pj8Vv8mVWW2CBNhqBLMVT3VQjis=
X-Endpoint-Received: by B4 Relay for james@jamessawyer.co.uk/20261203 with
 auth_id=1733
X-Original-From: James Sawyer <james@jamessawyer.co.uk>
Reply-To: james@jamessawyer.co.uk
Content-Transfer-Encoding: 7bit

From: James Sawyer <james@jamessawyer.co.uk>

Since commit 5e10da5385d2 ("skbuff: allow 'slow_gro' for skb carring
sock reference"), skbs that still carry a sock_wfree() owner can be
aggregated by GRO, and the GRO engine is expected to leave the owner's
sk_wmem_alloc unchanged. When skb_gro_receive() steals the frags of
such an skb, it sets

	new_truesize = SKB_TRUESIZE(skb_end_offset(skb));

and moves skb->truesize - new_truesize onto the aggregate.

That assumes skb->truesize covers the skb head. It does not when GRO
had to pull headers into the head first: pskb_expand_head() only
updates truesize when !skb->sk (or for sock_edemux), so for a
socket-owned skb the head can grow well past what was charged to the
socket. An IPv6 packet carrying a few KB of extension headers, sent
from an AF_PACKET socket with a 14 byte linear part over a veth with
GRO enabled and a jumbo MTU, gets its extension headers pulled by
ipv6_gro_pull_exthdrs() and hits this. A debug print in this branch
showed, at MTU 65535:

	truesize=37760 new_truesize=65792 skb_end_offset=65216

delta_truesize then wraps. The freed skb uncharges 65792 bytes from a
socket that was charged 37760 for it, and the aggregate's truesize is
reduced by the same amount. Whenever sk_wmem_alloc is small enough
when the freed skb is released, the refcount underflows and
saturates:

  refcount_t: underflow; use-after-free.
  WARNING: lib/refcount.c:37 at refcount_warn_saturate+0xad/0xe0, CPU#0: napi/vv-65/221
  Call Trace:
   sock_wfree+0x1cb/0x490
   skb_release_head_state+0x13c/0x1a0
   __napi_kfree_skb+0x1a/0x70
   gro_receive_skb+0x7ba/0xaa0
   veth_xdp_rcv+0x6d0/0xb20
   veth_poll+0x201/0x7d0
   __napi_poll+0x9d/0x4a0
   napi_threaded_poll_loop+0x508/0x6d0
   napi_threaded_poll+0x253/0x300
   kthread+0x2cd/0x3a0
   ret_from_fork+0x3b6/0x5e0
   ret_from_fork_asm+0x1a/0x30
  refcount_t: saturated; leaking memory.

A saturated sk_wmem_alloc never reaches zero, so the socket is never
freed and it pins its network namespace. User namespaces let an
unprivileged user create the netns, veth pair and packet socket
involved, so this can be triggered repeatedly by an unprivileged user
where unprivileged user namespaces are allowed. In a test that created
and deleted 20 network namespaces running the trigger, about 18 were
never freed.

When the head is larger than what was charged, fall back to the
frag_list merge path. It hands the skb's whole truesize and its socket
ownership to the aggregate, as it already does when the frags do not
fit, so sk_wmem_alloc stays balanced and the aggregate's truesize stays
accurate. Socket-owned skbs with a normal head are not affected.

Reproduced on net-main (v7.4-rc7) and on v7.0.14 with KASAN, both as
root and from an unprivileged user namespace, and on a stock Ubuntu
7.0.0-48-generic kernel as root. With this patch the reproducer gives
no refcount warning and no KASAN report, no namespaces leak, and a
GRO fuzzer still sees TCP, UDP and tunnel aggregation with all stream
data verified. A reproducer is available to the maintainers on
request.

The bug was found with a custom GRO/reassembly fuzzer. The analysis,
fix and testing were done with an AI coding assistant (Claude); I
reviewed and tested the change.

Fixes: 5e10da5385d2 ("skbuff: allow 'slow_gro' for skb carring sock reference")
Signed-off-by: James Sawyer <james@jamessawyer.co.uk>
---
The reproducer (a short Python script using veth and AF_PACKET) will be
sent off-list to the networking maintainers, per
Documentation/process/security-bugs.rst.
---
 net/core/gro.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/net/core/gro.c b/net/core/gro.c
index c093fe388dfe..87aa28c47a9d 100644
--- a/net/core/gro.c
+++ b/net/core/gro.c
@@ -135,6 +135,16 @@ int skb_gro_receive(struct sk_buff *p, struct sk_buff *skb)
 		if (nr_frags > MAX_SKB_FRAGS)
 			goto merge;
 
+		/* all fragments truesize : remove (head size + sk_buff) */
+		new_truesize = SKB_TRUESIZE(skb_end_offset(skb));
+
+		/* pskb_expand_head() does not grow the truesize of a socket-owned
+		 * skb, so its head can be larger than what was charged for it.
+		 * Stealing the frags would then uncharge more than was charged.
+		 */
+		if (unlikely(new_truesize > skb->truesize))
+			goto merge;
+
 		offset -= headlen;
 		pinfo->nr_frags = nr_frags;
 		skbinfo->nr_frags = 0;
@@ -148,8 +158,6 @@ int skb_gro_receive(struct sk_buff *p, struct sk_buff *skb)
 		skb_frag_off_add(frag, offset);
 		skb_frag_size_sub(frag, offset);
 
-		/* all fragments truesize : remove (head size + sk_buff) */
-		new_truesize = SKB_TRUESIZE(skb_end_offset(skb));
 		delta_truesize = skb->truesize - new_truesize;
 
 		skb->truesize = new_truesize;

---
base-commit: 52ea7895c537e60cb3b6e15831ab729d3f9fac2e
change-id: 20261222-gro-truesize-e334a9efc151

Best regards,
--  
James Sawyer <james@jamessawyer.co.uk>


