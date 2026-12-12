Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797042558;
	b=BAaDlnAlZ7HvBS0joM1/OFcizpnifLi3N8+BrVW4G0FZQzMqFDoP4vpdXK3XOhBjaLw8
	 UNV5dCY7ur55tNnRpEv2prcOOmaZfqmIDbe6/g+WMNB3m0Vtzr/+tBwKpzR96JLhUHSJT
	 0bfWXU3+gRaZ52O/3ST4WC/xvADCa/6Ocxgo8BKB31HAwI1a6lqMYR85BVfemXgHux11W
	 KOjkMjHwsa/0RAWqdkAs5QUVGlg1CkLU+FyWxe20Qwn77+93IvG+SA4QkVVm74lWdEWvM
	 RO6JJzb5uQ6/EOR9T0b3JyZn78TFGDfR41AFnpZ8PoN2W1LxegDNyovXZ9EARlnQpoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797042558;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=uDORjeghpLK8ETVHHb0f3gUf7Czb1bXwvH1R+jMDBRU=;
	b=NwwHlZ0TdtAa16lKOqT9r2wFdUyAcq7MoZibYB3DKhRA0O+4lpfDd0aYTYgimQw3u9dq
	 ilv82x29pxT+yY1mMgszJxEQY2i4Bnb7dmus2xOM0eGxRpC0GcocyuE5d2SRdXwwu/znj
	 nsuLoTHal4RXVIPNXWoGVdu/m2y1qcbJmoiPNrIqN1PlrX8hg/K/5n9OaCiuYJv8oQMv9
	 fR2mQFSrqypDXhUgZWtMY6jcw37ZcsArksbrA3gaK82TNjctjF3RyA7je8aC6GybaFnAN
	 Z2ttlTKlIZEOLKzELqmcxOFVeLd/sTW0/jsDG2pz1nZZsgVqJ9OgiWFjqQpnrOXmcvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--tavip.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="N/4JVHyd";
	arc=none smtp.remote-ip=209.85.216.69
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E497606A31A
	for <bpf@vger.kernel.org>; Sat, 12 Dec 2026 02:29:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E497606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--tavip.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=N/4JVHyd
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b44bcdb096so1542267a91.2
        for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 18:29:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797042557; x=1797647357; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uDORjeghpLK8ETVHHb0f3gUf7Czb1bXwvH1R+jMDBRU=;
        b=N/4JVHydxUrtyDtAw863XjHOUrrcgUHNhSNPfwSH58eTw7woDM4dRzgU4JM8Lvp88K
         17jQth6Y2qdV1rZxIkN1GagsNyjYWcS1N+xOQTKeiwfOlyvn992Raz6LVwW0mF9UC+HU
         QkSAjmtHctUd5MA3R50zw5rfCkR/IYKbNFpQeZwT+IK7u4vLZdE25M6Yv1627Pufg8FB
         kithYQwlVK9ZlH6/qFFkvohGN4MORE0n01mppMdsn3OlrmKwgvGLuuVbrjIzMURvu5iW
         /JjlqcR6R/g+HzOkwwzauMCj745sGTDnejQNs3D0iPE6MEqv4dedpBV9MZAGlSQa8psD
         L0VQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797042557; x=1797647357;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uDORjeghpLK8ETVHHb0f3gUf7Czb1bXwvH1R+jMDBRU=;
        b=nGhmtB7d4rOkI1N+9iqYhiQYyAvrwFK5Gx1/qtwXZSYdkaKQgVWl76WkhoZFUciJgB
         657iA1T/vf8PB3kfVo0k+TjnboQ5Mr203+CwhVHEb97h1sQu1x6TaSC2r14JpIGIvWB4
         IGefGspiovn2mSf5vierxByuSdcaZob+drelpoIsr6SDF4sKexfmOV5L8uS9y1dC89KU
         PMsbkCaQ2CwOAHXoyDJEEFLnUufzhjqPH4SHrh5cmumQ0VIV9+hb5gLsRwS78AK+ZKHd
         x0uMxGtebSZzrb3EUuBMT2NeqFFe/3BLYKwf9T8FU/7j4MxPZil/CzL70JWy3mDxeNtb
         Xtrg==
X-Forwarded-Encrypted: i=1; AL+hErEscLOoVPM/TvganwXF3iQQafqqS1CSP30hy5q5U1VZdOaYwWLoSAvG04l6e2eNRjGdoMI=@vger.kernel.org
X-Gm-Message-State: AB4q+uH2kTgWojbFjA9ER2MmNgJY6DSxgwEOdxpqVSNxKxiw61m2Thfd
	TVq5c84fag7gBd0uag66NK5xQj5QgGuD8TtB1wL8W4uo+F/d33O+zszxjVPWmEcCFgGjtjeWPJH
	B+g==
X-Received: from pjnh19.prod.google.com ([2002:a17:90a:8313:b0:3b1:c68:58da])
 (user=tavip job=prod-delivery.src-stubby-dispatcher) by 2002:a17:90b:2f46:b0:3b0:9882:9e5e
 with SMTP id 98e67ed59e1d1-3b8ba7eb4e8mr4018123a91.18.1797042557345; Fri, 11
 Dec 2026 18:29:17 -0800 (PST)
Date: Sat, 12 Dec 2026 02:29:07 +0000
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <cover.1797037761.git.tavip@google.com>
Subject: [PATCH net v4 0/9] net: fix unreadable net_iov skb handling across
 networking paths
From: Octavian Purdila <tavip@google.com>
To: netdev@vger.kernel.org, "David S . Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>
Cc: Mina Almasry <almasrymina@google.com>, Narcisa Vasile <narcisav.kernel@gmail.com>, 
	Stanislav Fomichev <sdf@fomichev.me>, Kaiyuan Zhang <kaiyuanz@google.com>, David Ahern <dsahern@kernel.org>, 
	Ido Schimmel <idosch@nvidia.com>, John Fastabend <john.fastabend@gmail.com>, 
	Jakub Sitnicki <jakub@cloudflare.com>, Jiayuan Chen <jiayuan.chen@linux.dev>, 
	Sabrina Dubroca <sd@queasysnail.net>, Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
	Jesper Dangaard Brouer <hawk@kernel.org>, Herbert Xu <herbert@gondor.apana.org.au>, 
	Edward Cree <ecree.xilinx@gmail.com>, bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Device-memory TCP and io_uring zcrx bind RX queues to page_pool memory
providers whose net_iov fragments cannot be mapped or read by the CPU.
While standard TCP devmem traffic uses flow steering onto isolated RX
queues, several networking paths either propagate stale skb metadata,
mix readable and unreadable fragments across shinfo->frags[] or
frag_list, or attempt to map or copy payload fragments on the CPU when
unexpected protocol traffic or socket options interact with unreadable
skbs:

1. GRO pull failure, reuse, and fragment readability mixing (patches 1-3):
   napi_frags_skb() calls napi_reuse_skb() while fragments remain
   attached on Ethernet header pull failure and napi_gro_frags()
   dereferences the resulting NULL skb; napi_reuse_skb() leaves stale
   skb->unreadable and skb->pp_recycle state on cached napi->skb heads;
   skb_gro_receive() / skb_gro_receive_list() do not reject merging skbs
   with mismatched readability; and skb_gro_receive()'s head_frag branch
   can splice a readable struct page into pinfo->frags[] alongside
   net_iov frags.

2. IP fragment reassembly and slow-path refragmentation (patches 4-5):
   inet_frag_queue_insert() allows mixing readable and unreadable
   fragments in the same reassembly queue (leaving head->unreadable
   clear while chaining unreadable fragments onto head->frag_list, which
   panics in __pskb_pull_tail()), and inet_frag_reasm_prepare() omits
   clone->unreadable on the wrapper skb. On egress forwarding,
   ip_frag_next() and ip6_frag_next() call BUG() / BUG_ON() when
   skb_copy_bits() fails on an unreadable skb.

3. Generic skb helpers, skmsg, strparser, and kTLS (patches 6-7):
   __skb_to_sgvec() and __skb_send_sock() assume CPU-readable paged
   frags; skb_try_coalesce() can steal a readable struct page from
   from->head into an unreadable target skb's shinfo->frags[];
   sk_psock_skb_ingress_enqueue() and strp_recv() livelock on permanent
   unreadable-frag failures (and strp_recv() can chain skbs with
   mismatched readability onto head->frag_list); and tls_strp ignores
   skb_copy_bits() errors in WARN_ON_ONCE(), advancing lengths over
   uninitialized pages.

Patches 8-9 add KUnit regression tests in net_test covering GRO pull
failure, napi_reuse_skb() (both regular and page_pool-backed heads), GRO
readability mismatch and head_frag handling, IPv4 defrag rejection and
uniformly unreadable reassembly, ip_frag_next()/ip6_frag_next(),
skb_to_sgvec(), skb_send_sock_locked(), skb_try_coalesce(), and
strparser, verifying page_pool and dmabuf binding reference counts
remain balanced.

Verified with net_core KUnit tests in QEMU (34/34 pass) and end-to-end
on fbnic_qemu + fbnic-mock-fw + ncdevmem for both the mixed-readability
IPv4 defrag crash and the ip_frag_next() forwarding crash.

Tooling disclosure:
An LLM coding assistant was used during code inspection and drafting the
fixes and KUnit tests. All patches were reviewed, edited, built, and
tested by the author.

Changes since v3:
https://lore.kernel.org/r/cover.1796769075.git.tavip@google.com

- Patch 1: Unchanged (carried Reviewed-by from Mina Almasry and Narcisa
  Vasile).
- Patch 2: Code unchanged; clarified the reachable tun + generic XDP
  head_frag/pp_recycle path in the commit message (carried Reviewed-by
  from Mina Almasry and Narcisa Vasile).
- Patch 3: Retitled to "net: gro: prevent mixing readable and unreadable
  frags" and gated the head_frag splice branch on
  skb_frags_readable(skb) so unreadable head_frag skbs with linear
  payload fall through to frag_list chaining instead of splicing a
  struct page into pinfo->frags[] (Mina Almasry). Carried Reviewed-by
  from Narcisa Vasile.
- Patch 4: Adopted uniform skb->unreadable across frag_list (Mina
  Almasry): replaced frag_list propagation and skb_recompute_unreadable()
  with IPFRAG_MIXED_READABILITY rejection in inet_frag_queue_insert()
  and clone->unreadable = head->unreadable in inet_frag_reasm_prepare().
  Dropped the validate_xmit_unreadable_skb() hunk from this net series
  (with uniform frag_list readability frags[0] can no longer be a
  readable struct page, and net-next already modified this function in
  commit c4466d2c3e77; any remaining frag_list forwarding check will be
  followed up on net-next). Dropped Reviewed-by due to redesign.
- Patch 5 (new): Reject unreadable skbs with ERR_PTR(-EFAULT) at the
  start of ip_frag_next() and ip6_frag_next() instead of hitting BUG()
  on skb_copy_bits() (flagged by Sashiko, reproduced on fbnic_qemu).
- Patch 6 (was 5): With uniform frag_list readability enforced, removed
  skb_send_sock_readable() and replaced it with an O(1) skb_headlen(skb)
  range check in __skb_send_sock(); checked !skb_frags_readable(skb)
  once after the linear head copy in __skb_to_sgvec() (matching
  skb_copy_bits() and running before sg_is_last()); refused coalescing
  unreadable skbs with linear head data in skb_try_coalesce() so
  from->head is not stolen as a struct page alongside net_iov frags
  (flagged by Sashiko); and rejected mismatched-readability appends in
  strp_recv() with -EFAULT. Noted the direct sockmap ingress __SK_PASS
  oops in the commit message. Dropped Reviewed-by due to code changes.
- Patch 7 (was 6): Cleared strp->anchor->unreadable = 0 alongside
  shinfo->frag_list = NULL in tls_strp_read_copy() (Mina Almasry).
  Carried Reviewed-by from Mina Almasry and Narcisa Vasile.
- Patch 8 (was 7): Added netmem_unreadable_test_gro_head_frag() KUnit
  test for the head_frag guard in patch 3. Carried Reviewed-by from
  Narcisa Vasile and Acked-by from Mina Almasry.
- Patch 9 (was 8): Updated IPv4 defrag and strparser KUnit tests for
  IPFRAG_MIXED_READABILITY and mismatched-append rejection (verifying
  page->pp_ref_count balance), and added ip_frag_next() /
  ip6_frag_next() and skb_try_coalesce() KUnit coverage. Dropped
  Reviewed-by due to test changes.

Changes since v2:
https://lore.kernel.org/r/cover.1796673102.git.tavip@google.com

- Patches 1, 3, 6: Carried Reviewed-by from Narcisa Vasile (unchanged).
- Patch 2: Simplify the napi_reuse_skb() head guard to
  skb->pfmemalloc || skb->head_frag, since napi_get_frags() always
  allocates slab-backed heads (enforced by napi_get_frags_check()) and
  skb_free_head() only page_pool-recycles when skb->head_frag is set
  (Sashiko).
- Patch 4: Add skb_recompute_unreadable() and call it on frag_list
  detach in ip_fraglist_init() / ip6_fraglist_init(), after trimming in
  ___pskb_trim(), and after carving in pskb_carve_inside_nonlinear() so
  stale skb->unreadable does not remain on readable skbs; compute
  clone->unreadable from clone's frag_list in inet_frag_reasm_prepare();
  and validate all shinfo->frags[] (not just frags[0]) in
  skb_devmem_xmit_dev_ok() (Sashiko). Drop Reviewed-by due to code
  changes.
- Patch 5: Simplify skb_send_sock_readable() fast path to check only
  skb_frags_readable(skb), avoiding skb_shinfo loads on linear skbs and
  frag_list rescans on readable frag_list sends (Sashiko). Drop
  Reviewed-by due to code change.
- Patch 7: Guard skb_gro_receive_list() return values in
  netmem_unreadable_test_gro_mismatch() against creating a frag_list
  cycle / double-free if a regression occurs (Sashiko).
- Patch 8: Wrap line >80 columns flagged by checkpatch; skip IPv4 defrag
  tests if net.ipv4.ipfrag_time < HZ, flush and lock the socket before
  asserting strparser test state, and set head->unreadable on the
  synthetic frag_list test skb (Sashiko); add KUnit coverage for
  ip_fraglist_init(), pskb_trim(), pskb_extract(), and frags[1] devmem
  TX validation.

Changes since v1:
https://lore.kernel.org/r/cover.1796329894.git.tavip@google.com

- Patch 1: Carried Reviewed-by from Mina Almasry (unchanged).
- Patch 2: Avoid reusing skbs whose linear head itself is a page_pool
  page (e.g. tun IFF_NAPI_FRAGS + generic XDP skb_pp_cow_data()) so
  clearing pp_recycle cannot free a page_pool head through the buddy
  allocator; drop Reviewed-by due to code change.
- Patch 3 (new): Reject GRO merges across mismatched readability in
  skb_gro_receive() and skb_gro_receive_list() (suggested by Mina
  Almasry).
- Patch 4: Instead of rejecting mixed-readability IP fragments (which
  could drop datagrams for io_uring zcrx consumers), propagate
  fp->unreadable onto head->unreadable when chaining onto frag_list in
  inet_frag_reasm_finish(), copy head->unreadable onto clone in
  inet_frag_reasm_prepare(), and update validate_xmit_unreadable_skb()
  to handle readable frags[0] plus unreadable frag_list members.
- Patch 5: Pre-validate the requested [offset, offset + len) range in
  __skb_send_sock() before sending linear head bytes so partial prefixes
  are not transmitted and -EFAULT is not masked; drop the upfront
  !skb_frags_readable() checks in sk_psock_verdict_apply() and at
  strp_recv() entry, guarding instead the cold skb_linearize() and
  !pskb_pull() failure paths and propagating head->unreadable when
  strp_recv() appends to frag_list.
- Patch 6: Handle skb_copy_bits() errors generically across tls_strp
  via ERR_PTR propagation and strp abort (with no explicit
  !skb_frags_readable() checks in TLS), and clear skb->unreadable on the
  freshly allocated readable copy in tls_strp_skb_copy().
- Dropped v1 patch 6 (TCP-MD5 / TCP-AO) and v1 patches 9-10 (devmem.py
  selftests for kTLS and TCP-MD5/AO) to revisit separately per review.
- Dropped the obsolete Assisted-by: LLM commit trailers in favor of the
  tooling disclosure in this cover letter.
- Patches 7-8: Verify pointer equality on napi_reuse_skb() reuse, add
  tests for page_pool-backed head_frag non-reuse, GRO readability
  mismatch, mixed-readability IPv4 defrag + validate_xmit_skb_list(),
  spanning skb_send_sock_locked() with zero bytes sent, and strparser
  frag_list propagation / mid-message pull failure; synchronously kill
  and drain fragment queues on error paths; use kunit_skip() when
  CONFIG_STREAM_PARSER is not reachable.

Octavian Purdila (9):
  net: gro: free skb on napi_frags_skb() header pull failure
  net: gro: reset unreadable and pp_recycle in napi_reuse_skb
  net: gro: prevent mixing readable and unreadable frags
  inet: frag: reject fragments with mismatched readability
  ipv4, ipv6: reject unreadable skbs in ip_frag_next() and
    ip6_frag_next()
  net: skbuff, skmsg, strparser: reject unreadable frags
  tls: handle skb_copy_bits() errors in tls_strp
  net: kunit: test unreadable net_iov GRO handling
  net: kunit: test unreadable net_iov defrag and skb helpers

 include/net/inet_frag.h   |    1 +
 net/core/gro.c            |   20 +-
 net/core/net_test.c       | 1109 ++++++++++++++++++++++++++++++++++++-
 net/core/skbuff.c         |   13 +-
 net/core/skmsg.c          |   18 +-
 net/ipv4/inet_fragment.c  |   13 +-
 net/ipv4/ip_output.c      |    3 +
 net/ipv6/ip6_output.c     |    3 +
 net/strparser/strparser.c |   10 +
 net/tls/tls_strp.c        |   65 ++-
 net/tls/tls_sw.c          |    9 +-
 11 files changed, 1223 insertions(+), 41 deletions(-)


base-commit: 035e8551018552be3eb2fd78c886a0f09d24363e
-- 
2.56.1.987.g2ec0ab4260-goog

