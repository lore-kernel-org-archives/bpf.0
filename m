Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798555460;
	b=ldsI3OT7MxhxdQs5QhlVkJdERPXrXGDd2PIyVy90qS02x5b/geMZ0xxnjQJF1lnxhxh6
	 sjYz8QOdDvwFSE3WJqr2OHXD8tAyhs5gcY4bd0xew66IxUlhjVYb1s5rq2D04TBctJy06
	 sg+ei/0mX8DMQRaM2GaguEZJsr+M/C+tzdf8dh8rDiuAbdzqfLULFqWgaRyNIrSXO+e3T
	 M+f6WaZXv2QcJsK1EQ3J9rQNlUw55zo16psAteuHBp2AJvnsmRyGHSkHHmaG0XJFULuOv
	 ksyMoIbaWedUUrH7KE2trL/BqvG9mL3IiRBOAhfI5KxYnU8QvQxzuwCr6WtF5BTaJCg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798555460;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=BxYXyw1CllwsRQJHYkkYQN9BAoQhAfZ74Am0DGXI6I4=;
	b=fbr5SdDvmN1TPZs5WQ3E18rvzyER5OTStXoeIFlpKoD6oyyLvNBvuZp7iDVA6fF1wyRM
	 7ArRjpD8MfbGtQ8/b7d1/AfMRyUQ6QHM/9BrQk4paaOek37LhE4BdQrRJAH0USbAh7pFs
	 uspYitysdsIHSWcKDBaWnac1NrcjC2bQP8itN5Wflz16Z6ZJhKIEOVTpHYNQxhg+UXFWt
	 P4C0relYInGpluq2YI9GfDjkk1wXPH8Wc0fTRL7huXQnS0Kzu8XoScIhxxy1EFKawBdch
	 BihEN6xgfEXAu7/Ao9nEo1qcSlcNhjmBmIEtLuTcBE9owqiSqnyx6buftSJv9r/pv3w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FV0fbkGP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11BAF606A31F;
	Tue, 29 Dec 2026 14:44:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FV0fbkGP
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798555459;
	b=B0kbbCji1DW74Wd67wWwvZ7cj6wHyHALg20BOqzAp9R7Ad2y6h0ojj1eqKKH9yev116o
	 8s15w+T1npfD8lcKqm3AjAL5HiC641xags7PbTm0yfyw8TqACkzl4MM1nlfXsZ9rf3Xmm
	 a5MJMtUOJr60xTmzUwXLfsv/MjaemfGoZo10+o/qMpk2BymwG/I9ASQm5Y4/TQquao73p
	 q0eWWKN0+13/Ka8efbVnBuhcw7r/UhcCDh6hw/EoP/bRkgJulSsO8xVQRBF3IDQ+DsAiM
	 OtbvZZVpciDaF+s9VawOkRkgk3g2BISsod22eE2hEAlFuvtVXKsjmAno0pCY/agRpxg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798555459;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=BxYXyw1CllwsRQJHYkkYQN9BAoQhAfZ74Am0DGXI6I4=;
	b=iaiEJ2H7qigPZlMjICKmSRs5+kvpghZgJKSYXB30jbSmds2yeI0sZgLIeiu2DaUoxYQ+
	 U8YJE8EqQ3ntfsZAW8FbpgOnjZpY/bfvM6se78NZU4xEOaOcpCyMp8DsoHsyfPSrrUDN9
	 hukUtG2ef/4KYC+B6cf0pZUjT60GcUzXHi642bvIWZeUxxQLpIIxMLC0bbVSm7LPlwTpy
	 B8vY8+2UjsUcBCJUjehNBGD9MUXTjoFhx9UkLLPLpAopao7wvaemHgxVR5/2a1MxaJW7P
	 0Ug+01N7XiE9KMo/8U3MTF1vxWAkbvvDVB4zrTD3Of8/aouvcd97I6QP9fa4jEfKKRQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id EC1CE1F000D9;
	Tue, 29 Dec 2026 14:44:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798555459;
	bh=BxYXyw1CllwsRQJHYkkYQN9BAoQhAfZ74Am0DGXI6I4=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=FV0fbkGPh2L+1lTEW5t90RwMSOOYJHrCpga5X3WbRr/pb5GiewkcC9Sp1cdfQGxII
	 SbZyd7C7zE1PvHblNP+FNUcZmxPpdpIPc03EAxf9rqpyNWeOSVl+U5ioZbyt7xYFav
	 K8oDCVgL2IBGGHhLtkaE2BPEn3tPBNfnk2/RXNPJRmM/PwyCc2B1/8lvu7Tf3Atcey
	 xj7EXPgDOnZhzIsgVV3TgYIg+ZBPEbFVf3RPPiz3v+G0T3u8nwvKDIVv8nF+AVoGl1
	 eZ+h8nAut++P4tsmX1ljxyraKBtif5/kfJAsdJThf0Q4g9MkpEtgOTQORONO0pLhW2
	 C3p8wogJ13MKg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7C361586EC;
	Tue, 29 Dec 2026 14:44:18 +0000 (UTC)
From: James Sawyer via B4 Relay <devnull+james.jamessawyer.co.uk@kernel.org>
Date: Tue, 29 Dec 2026 14:44:17 +0000
Subject: [PATCH net v2] net: gro: do not inflate truesize of socket-owned
 skbs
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
Message-Id: <20261229-gro-truesize-v2-1-b507997b07dc@jamessawyer.co.uk>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/22NwQ6CMBBEf4Xs2RK6IAZP/ofhUMsWipGabkGR9
 N8FvHqcyZs3CzB5SwznZAFPk2XrhjXgIQHdqaElYZs1A2ZYSkQUrXci+JHYfkhQnheqIqPlUcI
 6eXoy9r3rrjBQgPpX8njrSYdNtGGd5eD8vJ9Ocof/+ycppChl0RhdmeyEdOnVg5jVayafapeOd
 6hjjF9LV3bGxwAAAA==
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798555458; l=5849;
 i=james@jamessawyer.co.uk; s=20261203; h=from:subject:message-id;
 bh=GoJX838PSUOFuz1o1jmb6ao88VMHJ0TjYgkHlEH7GmI=;
 b=JvSZkh/KkXCrOZuVd23Ej5F1rXqVVHuCNew373KbNeDQwh+IfViVSOipjyJ4AAkIotWsDHzh8
 d+GFaZOzYz4AxhKzFvaYJKLr6DBDYb2TSFVfnxaFx7YoZSSg932QfTa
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

The wrap is the extreme case. If the head uses up only part of the
charge, delta_truesize is positive but smaller than the payload that is
moved, and the aggregate is undercharged. When TCP coalesces it,
skb_try_coalesce() warns about delta < len.

When the charge does not cover both the head and the payload, fall back
to the frag_list merge path. It hands the skb's whole truesize and its
socket ownership to the aggregate, as it already does when the frags do
not fit, so sk_wmem_alloc stays balanced. Socket-owned skbs with a normal
head are not affected.

Reproduced on net-main (v7.4-rc7) and on v7.0.14 with KASAN, both as
root and from an unprivileged user namespace, and on a stock Ubuntu
7.0.0-48-generic kernel as root. With this patch the reproducer gives no
refcount warning and no KASAN report, TCP trains of such packets no
longer trigger the skb_try_coalesce() warning, and a GRO fuzzer still
sees aggregation with all stream data verified. A reproducer is available
to the maintainers on request.

The bug was found with a custom GRO/reassembly fuzzer. The analysis,
fix and testing were done with an AI coding assistant (Claude); I
reviewed and tested the change.

Fixes: 5e10da5385d2 ("skbuff: allow 'slow_gro' for skb carring sock reference")
Signed-off-by: James Sawyer <james@jamessawyer.co.uk>
---
The patch only covers packets that GRO merges. A single packet whose
headers GRO pulls while a socket still owns it keeps a truesize that is
too small, and TCP then still triggers the delta < len warning in
skb_try_coalesce(), with or without this patch. That comes from
pskb_expand_head(), which leaves the truesize of socket-owned skbs alone.
I left it out because it needs a different fix. Suggestions are welcome.

v2 was tested on v7.4 with KASAN. The namespace leak test was only run
with v1.
---
Changes in v2:
- Also take the merge path if the remaining charge is smaller than the
  payload (Sashiko).
- Drop the claim that the truesize of the aggregate stays accurate.
- Link to v1: https://patch.msgid.link/20261222-gro-truesize-v1-1-614dfc9f072e@jamessawyer.co.uk
---
 net/core/gro.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/net/core/gro.c b/net/core/gro.c
index c093fe388dfe..a529d2dbec94 100644
--- a/net/core/gro.c
+++ b/net/core/gro.c
@@ -135,6 +135,16 @@ int skb_gro_receive(struct sk_buff *p, struct sk_buff *skb)
 		if (nr_frags > MAX_SKB_FRAGS)
 			goto merge;
 
+		/* all fragments truesize : remove (head size + sk_buff) */
+		new_truesize = SKB_TRUESIZE(skb_end_offset(skb));
+
+		/* pskb_expand_head() does not grow the truesize of a socket-owned
+		 * skb, so what is left for the frags can be less than their size,
+		 * or even negative. Keep the skb and its whole charge then.
+		 */
+		if (unlikely(skb->truesize < new_truesize + len))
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


