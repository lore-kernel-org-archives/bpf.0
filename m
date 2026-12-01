Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796157383;
	b=fhQ5eg0h9Npa/NXcJQ23W8hXViFoe36J1bijpe3G04xbY7TOLiWBTSz4X+ZW0aH84bER
	 lAJJiXtMlVEyDkJvGp2Fkt1EAFnuYGOZ6nN2Jw9W//cdc71CzmR9JbiqixA5/BdUlkJLp
	 /SYJ0DE+WSg915xbpoR51uICDn8Tn2vsjJoVMQjivrdI1ZV/DhxvVe8JCDy2elIn//h3u
	 6RiSHqBqCzuONxC/u5JvjrmsS1sGPnX9Tyd3TkNUWHcFptGAptaqSNdv3WmYY3H1dXGq8
	 2gaPxG7qRsHGPPukhX+uIFqVOa2Polpr+2XJ6Pr2DnQvj84pK6jHM8IrUjuyzauUSZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796157383;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=cgsDYilHEeioRNERz4vFwdvAjY5RLOOqOhDdy0nXptk=;
	b=SNK2ay8U+5bnLS9Y5mSgXA70WjRAlF7s2fMspMFLN/mewVfhvYuA4LFdGZBGbrqlbOJ2
	 MlVO5mYx0OVxYXGiK9NMVoygFZkZ91FJ6PXcMJZ6lNqsKJ78pegpVezcmegMPohiUCCzV
	 lgf2yNU+3fr19Cnp+A0j4jQD5iYuVNDEnScikfEEv4kC79r2qFm+u91iO0lOQbfXgYppI
	 wlvP0WsxgIYjxbVUik8O5oWaKZCvj07SJuSGWr3AUQS9rpYceYYzXOBo4sKfL63B6mNXG
	 CeOYFO1x4DapTIy5qXuYnvHUn4Tr2HJV97ZiZdfnKJbVChjvI3RmRVXDPw6wEluWYuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=blackwall.org;
	spf=none smtp.mailfrom=blackwall.org;
	dkim=pass header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=bE4CJs23;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EB60606A31A
	for <bpf@vger.kernel.org>; Tue,  1 Dec 2026 20:36:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6EB60606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=blackwall.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=blackwall.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=bE4CJs23
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4a9be758734so7810359f8f.1
        for <bpf@vger.kernel.org>; Tue, 01 Dec 2026 12:36:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blackwall.org; s=google; t=1796157381; x=1796762181; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=cgsDYilHEeioRNERz4vFwdvAjY5RLOOqOhDdy0nXptk=;
        b=bE4CJs23ptqpmPADmmtwaAJnBzINTfFRtenOPfRQHyu/tHeJcJGuLEPlRCEQs/oJHx
         9Ng56FRqGoLL3uF3qC2IlxWJW8pW6nZAz5tr5pfTR/HGHzWqtEylNU+1xTSWlUNSbx6B
         +vD9G4dA1f4WTdtNUWMNIvgRCNowpgEVS6mRafB9b1qQdyETS3/JtM6l0Mn5D2T05ogA
         ZoWFwI4WrG2pqEYawEAM6AgmKpNmr95n8ve4lYHgUeOdtDn+JkyiTALr8CQJ9KAvlpXv
         QyQ2o/f5CBKO2gJMeC1LKPkdzdlY+I4WzmXsrDbS4+GWe5bie2P/1VhCWraT0x4PvoDh
         TklA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796157381; x=1796762181;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cgsDYilHEeioRNERz4vFwdvAjY5RLOOqOhDdy0nXptk=;
        b=vKB4OyhBaDAkW+ILm4I9Lrvo77j8U4v53mo+7ktiTVMTukV/D/mxY22sgpY65kf/71
         NYih0ZMYOeCYTQi9THJl6OsnqgeuH38ysrfWyOTL0BK7c5+h59raH22kFhJGH0bCCRvd
         paicvk/iUWrmbjzTVIpz9or1FA2KxDbBoggqRzB4ue9wvjPj9ce8eqdg5SfV5Ub2y+uf
         88mLsHb4PGFSA4fRRjtsu1LdLi9hkIIXBMmEr7ZvZblnSef25hwrqtMKWfJjXwVFnQd7
         IcvWbe9R7bn+A/hZ48bWgXaLZYlZfL+rI0sXjvO2ef4F3QoUi6LpttlVohRkuKta3DGj
         0qiA==
X-Gm-Message-State: APuU4Z+enOYNZnrtsT8MUQHaxIEcsLVnQ3rPBwwc5CJXP5uTbVIVbUY9
	smOzTbSvkIT/7+4g9xry8ZeMfKKTpX3XBxLqXCC0ekdmZv3nLC+zMtoEHcrBQd7FlQr0jOy5X6A
	eMqPvKOSSgQ==
X-Gm-Gg: AZFdTZclRM4mjvLZwdR5Z+9i3F4VEsyT/NF54dtiv3WKvKwtCZrM5WqW6SpM2QkuAvZ
	MqpB0XaMiqkrloum7eRu2cdFCoCraSrN2OPGYsyBjG89Z6Jo7oN/eQ8oVz/7W4GoKSwio6lCEAo
	DFpibzsrtSwd7wNVi96jYCc6Fr/cy29+X9isXwcZhePZlFfvlp9QnrA9k/9WIbZJhHw04mlNPVB
	W8p8oM2l6JJrHRspwAtJjnN/WT9iGsXh/G4Dxvbr9XL2KkHnr09HN7wB0P7tJt1YceVX/Wg2Coe
	IeeKg6B+uUVZ/4VmGkj0FMhRF973BXKGsZfxPk4Z2Hbkuh9Hn1Bqzf2g19YJOcgu6hmNvwjobBh
	2NltVQZcKBzTbzbC/AYcvoMa/YKt7Jl2KBMyPQLe2CizLhWWb7SpRTpw7tLBIFU1x7LeqWuGO81
	tG6oI7yx4DP19BipV8Oab84xVqC7Hnjb2Kev738NI10OD4CgN7kwz4i9IA6dQB4unV8bt4xrV07
	xx7e6I5C4Hub8ilZtMVrpc+V7wbbgd1CQTt3xTyUIWh9OF2JS83qEXZSEy2FTZuo0Cu/wY5g3dD
	RyoXdlYtMS4sKP2j2ZGHNxF6mW7O+K0jR8iSsfHDG9YSDF0wnWI=
X-Received: by 2002:a05:6000:2902:b0:4a4:f208:6a46 with SMTP id ffacd0b85a97d-4b58a524c2fmr63538275f8f.13.1796157380327;
        Tue, 01 Dec 2026 12:36:20 -0800 (PST)
Received: from localhost (78-154-14-127.ip.btc-net.bg. [78.154.14.127])
        by smtp.gmail.com with UTF8SMTPSA id ffacd0b85a97d-4ab6a67f1b2sm67605501f8f.25.2026.12.01.12.36.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 12:36:19 -0800 (PST)
From: Nikolay Aleksandrov <razor@blackwall.org>
To: bpf@vger.kernel.org
Cc: Daniel Borkmann <daniel@iogearbox.net>,
	Nikolay Aleksandrov <razor@blackwall.org>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Alexei Starovoitov <ast@kernel.org>,
	Martin KaFai Lau <kafai@fb.com>,
	Joe Stringer <joe@wand.net.nz>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	netdev@vger.kernel.org
Subject: [PATCH bpf-next v2] bpf: orphan prefetched sk on skb_do_redirect
Date: Tue,  1 Dec 2026 22:36:18 +0200
Message-ID: <20261201203618.3146031-1-razor@blackwall.org>
X-Mailer: git-send-email 2.47.3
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

From: Daniel Borkmann <daniel@iogearbox.net>

A prefetched skb socket can be an RCU-borrowed listener or a SYN-cookie
request carrying a borrowed listener. Redirects can retain the skb past
the RCU section or carry it into another netns. Orphan prefetched skbs
before redirect so later processing can't use a stale socket.

A socket assigned with bpf_sk_assign is no longer kept across
bpf_redirect, including BPF_F_INGRESS redirects, so the receiving
stack performs a regular socket lookup as with tcf_bpf_act.
Programs that need the assignment can make it from tc ingress on the
redirect target which runs after the skb is queued.

The problem was found during reviews of patches that add bpf_sk_assign
egress support and is very easy to hit, here's one way:
 - TCP SYN arrives at tc ingress
 - bpf_sk_assign attaches the listening tcp socket
 - bpf_redirect sends the packet via iface egress
 - The listener closes while the packet is still queued
 - Releasing the packet accesses the freed socket

A resolved trace looks like:
 [   24.345648] BUG: KASAN: slab-use-after-free in sock_pfree (include/net/sock.h:2295 include/net/sock.h:3047 net/core/sock.c:2865)
 [   24.345657] Read of size 1 at addr ffff88810cdf1a12 by task swapper/2/0

 [   24.345663] CPU: 2 UID: 0 PID: 0 Comm: swapper/2 Not tainted 7.4.0-rc4-g7cd8495c0f16 #1 PREEMPT(full)
 [   24.345666] Hardware name: QEMU Standard PC (i440FX + PIIX, 1996), BIOS 1.16.3-debian-1.16.3-2 04/01/2014
 [   24.345669] Call Trace:
 [   24.345672]  <IRQ>
 [   24.345676]  dump_stack_lvl (lib/dump_stack.c:94 lib/dump_stack.c:120)
 [   24.345681]  print_report (mm/kasan/report.c:378 mm/kasan/report.c:482)
 [   24.345684]  ? sock_pfree (include/net/sock.h:2295 include/net/sock.h:3047 net/core/sock.c:2865)
 [   24.345693]  kasan_report (mm/kasan/report.c:595)
 [   24.345697]  ? sock_pfree (include/net/sock.h:2295 include/net/sock.h:3047 net/core/sock.c:2865)
 [   24.345701]  ? ip_rcv_core (include/linux/skbuff.h:1330 net/ipv4/ip_input.c:601)
 [   24.345704]  sock_pfree (include/net/sock.h:2295 include/net/sock.h:3047 net/core/sock.c:2865)
 [   24.345707]  skb_release_head_state (net/core/skbuff.c:1167 (discriminator 8))
 [   24.345711]  sk_skb_reason_drop (net/core/skbuff.c:1187 net/core/skbuff.c:1203 net/core/skbuff.c:1242)
 [   24.345715]  ip_rcv_core (include/linux/skbuff.h:1330 net/ipv4/ip_input.c:601)

Fixes: 7ae215d23c12 ("bpf: Don't refcount LISTEN sockets in sk_assign()")
Fixes: 9aa1206e8f48 ("bpf: Add redirect_peer helper")
Fixes: e472f88891ab ("bpf: tcp: Support arbitrary SYN Cookie.")
Signed-off-by: Daniel Borkmann <daniel@iogearbox.net>
Signed-off-by: Nikolay Aleksandrov <razor@blackwall.org>
---
v2: - target bpf-next (Alexei)
    - use Daniel's original patch that orphans all prefetched sockets but
      orphan before peer redirect and adjust the commit message,
      similar change was also suggested by Alexei in v1's review

v1: https://lore.kernel.org/bpf/20261130182424.2879469-1-razor@blackwall.org/

For Sashiko and the other bots since they will complain:
- Classic mirred redirects, bridge and OVS forwarding and tunnel
  decapsulation can also queue borrowed assignments or carry a prefetched
  socket across namespaces. Those paths need separate handling.

CC: David S. Miller <davem@davemloft.net>
CC: Eric Dumazet <edumazet@kernel.org>
CC: Jakub Kicinski <kuba@kernel.org>
CC: Paolo Abeni <pabeni@redhat.com>
CC: Simon Horman <horms@kernel.org>
CC: Alexei Starovoitov <ast@kernel.org>
CC: Martin KaFai Lau <kafai@fb.com>
CC: Daniel Borkmann <daniel@iogearbox.net>
CC: Joe Stringer <joe@wand.net.nz>
CC: Kuniyuki Iwashima <kuniyu@google.com>
CC: netdev@vger.kernel.org

 net/core/filter.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/net/core/filter.c b/net/core/filter.c
index ea20fd2be65c..b87e99ec7441 100644
--- a/net/core/filter.c
+++ b/net/core/filter.c
@@ -2565,6 +2565,9 @@ int skb_do_redirect(struct sk_buff *skb)
 	ri->flags = 0;
 	if (unlikely(!dev))
 		goto out_drop;
+	/* redirect may outlive rcu protection for a prefetched socket */
+	if (skb_sk_is_prefetched(skb))
+		skb_orphan(skb);
 	if (flags & BPF_F_PEER) {
 		dev = skb_get_peer_dev(dev);
 		if (unlikely(!dev ||
-- 
2.47.3

