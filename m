Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796493100;
	b=WJ0Wt0KsrQW/6/1ODFNi5vy2ir+KFqEztxx8H3Q1Lqkisl8+ZHQva10ewNnb4jFUf8e2
	 pPFcK2242gDAlJU02SLdcqwrbzwZ+uoGUX6n6YMB4dnrvz4eBAN20514aAUVT1WdNY3d5
	 kJktxGEJfeKZaHNS22wjSlJuAvCtQV819UTRxjP4EAy+MDGVwwDDzCqosuV65HUjJ89ke
	 NT61TLOFyIl9tv+BsLKid1gZQhIDA0XI3uGLYkk5RnsY5geLVm6IXxgMmG7ysF0/0JOK2
	 6cuCgmZGUCJvTe4piOtMmeQBqmmECsr5zzmBVTPzqEYPvvvfB+walW3aSbQhdSg1SSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796493100;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8eiaxcgLiEUSxDjSFjBTtnkB9Y4TnMe+SOhOip1oEBs=;
	b=DXPZ1jdVXSWPO9CFoOdCvWcLgxw/itxhHT4pjyapxhAgbdLM/P12NJltoDxbXzy16Zhl
	 L7LutTrMbTYZgFleVCpkNcRybNwn8YSiVUp0kZAOSOvCX5RPHXfxntH1/EeaPk777G/AW
	 i3W2Jp971S0hVnA+T8iaQ/NPN1W79I9mD5snKJE61+qpFgXES2OpqN+6ZljaUxm7z2b4C
	 QV61uGcEvkkLS+y0RHP9rI4hVrajMfpQS1DTtG3NjZl1fq3g6OJ/bZJxI1fAZd5VS1fho
	 U1JSAk+udZoo9tmBCd8rxXaSLCG/Yp9jJ2KQSQj8sb6QN4Cj4ZO3apaXnUfzzMgDqBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=ZqAG9fbH;
	arc=none smtp.remote-ip=209.85.222.44
Received: from mail-ua1-f44.google.com (mail-ua1-f44.google.com [209.85.222.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79142606A31F
	for <bpf@vger.kernel.org>; Sat,  5 Dec 2026 17:51:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79142606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=ZqAG9fbH
Received: by mail-ua1-f44.google.com with SMTP id a1e0cc1a2514c-990703f817fso1068576241.1
        for <bpf@vger.kernel.org>; Sat, 05 Dec 2026 09:51:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1796493098; x=1797097898; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=8eiaxcgLiEUSxDjSFjBTtnkB9Y4TnMe+SOhOip1oEBs=;
        b=ZqAG9fbHCPym1wVRB3ncBCQb1wQ3+n94EbFT4q8iIwDUZUGefGn6y069Ib8VhdrhtQ
         UKqWy2swWRZdUToZnCHrVHPwzaWmy/uJ7gXYyemamTAGnlhHBfhBsXNLwhMJWZcIBjSI
         QL3CGGY5V0y3T9LVYVeWCrDWcwRPX2MRFsZlw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796493098; x=1797097898;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8eiaxcgLiEUSxDjSFjBTtnkB9Y4TnMe+SOhOip1oEBs=;
        b=fV7DJuFxYwklmjDVMJA4SzJ5JRbhdiWBfF9VsuE/AgWyZtGsurX48Yg0KS3Qq6Witp
         qDjLwlQdBXmoFWCbCX8VifkofTPAiFtPXUfq+tapQx/5ejzg0KodScnd5sk14JQ1vJob
         B2lLQfxw4dRbATEUFpxVRdHX34tn0cJqt9VXqufHIEpsWnbndTgQrQ4lAo3Qr6LDnRZu
         f+kJJPe5DaDq2hxhoFByu6SRnHFrIN1ntQ4BMqofHxwFV+fN0KlBkur5PCGyjmY8vDia
         L2rCwCHnn8mVktrz/KIRacp6zt75niZu82kXHK+o+/qEDMpVUxg3kuUtQNXU9brZAey2
         yARQ==
X-Forwarded-Encrypted: i=1; AL+hErHL0l1Zstdw/X9RreJOV6aGRlZIQ22OUdhDj+55NqgEtRZ+XewAHhZGg+2OhtkrjW5up9o=@vger.kernel.org
X-Gm-Message-State: AB4q+uFoP7wnYmurjQQBaHtkh6Po+Eu5Mo4rTDTQYYNh55EDiWwqvjhr
	ZUueq+OV5xPEeUtRl6e8uMi/69BJCwW6GlY9iH6DGKfm6BeQsScHOZG7xh+rPTfWiA==
X-Gm-Gg: AZFdTZflnh7VEIaaLeTjYM5+rnhRWyzMNjGd1nJY2eQRedifvd7w01AzJ80CpAQO2BA
	LgeuAIZnMLkT2jNj53H16/Kev3ySHMV437pGyd3Nl2ZfPgUCqA5T5xuNjJRf3v+kOV9to8L3tcm
	ToWxR9pKiV3PGiMYLkphfd0rz3PFUAK2VpSr1cUH/uDHdm/sBSeR0l882urBraMTaTSUBU71Xh1
	p7TPqcTtguBsd9gWd5TDJleKXJ//LizhgKbF+GdQi2Fv1B5z311NOJBELsVNykrOMn+siL1myJB
	sSSwlCv8KT5wQ1oDleDIOj+kzjRocAE7U6Hr5jUdhOo5PHMc0jD1rJIc7MDXoP39ew+s0HPwhpl
	vqPctu19XXNnaQJm3JxdmJEL9ywMKMzWlJFjp/IDDgY+xAGfzcj40G2JW88E37lrNr+9aWlv3o9
	9p6kQRSNgYU6zXeJTRFT8Wj9BSweQlHXlYxS1KHdfy+57QAGUe8Mj+PHOhS9SJz2d7Cih2758OG
	ZXu3Yu/a6j9gz6mH/JO6irS9xq+d7fT0medvC1G3CexylHy61J7wLvwggMwoyrHIcXYafH4Oyvw
	o+uGYJHogOGwplgC9Oa7662GZgfucIW85iivpv1AUfLxCnzaAUDHssrnfiU6btFIut8nMfXIOij
	SdsYAAq3A8HmyVGioMbCD1HuXz3j4IO1pKWCbarqSqVjaVGkNSX4yd40DfSRNabmKiPF/quBK
X-Received: by 2002:a05:6122:390f:b0:5e6:82ca:c551 with SMTP id 71dfb90a1353d-5f01d110f31mr5315538e0c.22.1796493098259;
        Sat, 05 Dec 2026 09:51:38 -0800 (PST)
Received: from tg.tail33bf8.ts.net ([174.94.23.9])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f01d3bf4d6sm3140992e0c.10.2026.12.05.09.51.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 09:51:37 -0800 (PST)
From: Jamal Hadi Salim <jhs@mojatatu.com>
To: netdev@vger.kernel.org
Cc: Jamal Hadi Salim <jhs@mojatatu.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	bpf@vger.kernel.org,
	Alexei Starovoitov <ast@kernel.org>,
	Jiri Pirko <jiri@resnulli.us>,
	Victor Nogueira <victor@mojatatu.com>
Subject: [PATCH net-next v2] net: neighbour: skip the stale dst lookup for a redirected skb
Date: Sat,  5 Dec 2026 12:51:14 -0500
Message-ID: <CORE-J9UK.v2.r0.20261205124820-1@mojatatu.com>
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

Alexei Starovoitov suggested guarding the re-lookup in
neigh_update_process_arp_queue() with the skb's device instead of changing
every producer that steers a packet to another device. This is that guard.

The issue:
neigh_update_process_arp_queue() re-looks the neighbour up from the skb's
dst, because shapers, eql and sch_teql can output a packet through a
different neigh object and it has to be reinjected at the top of the path.
A packet steered to another device by bpf_redirect_neigh(), or by an nft
"fwd ... device" rule, is parked on that device's neighbour while its dst
is still the route that named the device it arrived on. The lookup returns
the neighbour of that route, so the drained frame leaves the parking
device with the arrived-on device's source address and that route's
neighbour as the destination.

The Fix:
Skip the lookup when skb->dev is already neigh->dev; the parking neighbour
is the top-level one in that case and can reinject the packet itself. The
condition never consults dst->dev: teql still takes the lookup because
there skb->dev is the master, not the slave's neigh->dev.

Some context:
A route for one device is a normal thing to find on a frame that leaves
another one; bpf_redirect() and mirred have always produced it, and the
packet has to keep it for the xfrm, tunnel and lwtstate consumers further
down. lwtstate, NBMA tunnels, the route realm and ICMP errors are
unaffected, and the fast path does not change.

Conditions to recreate the bug:
Two network namespaces joined by two veth pairs, va/vb in the first and
va_peer/vb_peer in the second. vb_peer carries no address, so the
neighbour for its side stays unresolved.

    ip netns add ns1
    ip netns add ns2
    ip link add va type veth peer name va_peer
    ip link add vb type veth peer name vb_peer
    ip link set va netns ns1
    ip link set va_peer netns ns2
    ip link set vb netns ns1
    ip link set vb_peer netns ns2
    ip -n ns1 link set va address 02:aa:00:00:00:01
    ip -n ns1 link set vb address 02:bb:00:00:00:01
    ip -n ns1 addr add 10.10.0.1/24 dev va
    ip -n ns1 addr add 10.1.0.1/24 dev vb
    ip -n ns2 addr add 10.10.0.2/24 dev va_peer
    ip -n ns1 link set va up
    ip -n ns1 link set vb up
    ip -n ns2 link set va_peer up
    ip -n ns2 link set vb_peer up
    ip -n ns1 neigh replace 10.10.0.2 lladdr 02:aa:00:00:00:ab dev va nud permanent
    ip netns exec ns1 nft add table netdev t
    ip netns exec ns1 nft "add chain netdev t c { type filter hook egress device va priority 0; policy accept; }"
    ip netns exec ns1 nft add rule netdev t c fwd ip to 10.1.0.2 device vb

One packet to 10.10.0.2 egresses va and the rule steers it through vb to
10.1.0.2, whose neighbour is incomplete, so it is parked there with va's
route. A cls_bpf program returning

    struct bpf_redir_neigh nh = { .nh_family = AF_INET,
                                  .ipv4_nh = htonl(0x0a010002) };

    return bpf_redirect_neigh(vb, &nh, sizeof(nh), 0);

in the same hook produces the same park. Making that neighbour valid
drains the queue:

    ip -n ns1 neigh replace 10.1.0.2 lladdr 02:bb:00:00:00:cd dev vb nud permanent

The single frame that leaves vb_peer carries 02:aa:00:00:00:01 as its
source and 02:aa:00:00:00:ab as its destination instead of vb's own
addresses.

Setup needs CAP_NET_ADMIN in a user namespace of its own (unshare -Urn);
the payload itself does not.  The bpf_redirect_neigh() arm is a
higher-privileged alternative; the nft route above is the minimum.

Fixes: 13a43d94ab02 ("neigh: Convert over to dst_neigh_lookup_skb().")
Link: https://lore.kernel.org/netdev/DMX7RM93TMGR.AXFN4YJ55REF@gmail.com/
Suggested-by: Alexei Starovoitov <ast@kernel.org>
Acked-by: Alexei Starovoitov <ast@kernel.org>
Signed-off-by: Jamal Hadi Salim <jhs@mojatatu.com>

---
v1 -> v2:
- say what the guard actually tests: it is skipped when skb->dev is
already neigh->dev and never consults dst->dev, so teql still takes the
lookup because there skb->dev is the master, not the slave's neigh->dev.
- add the Fixes: tag for the drain's dst-based re-lookup, and carry
Alexei's Acked-by.
---
 net/core/neighbour.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/net/core/neighbour.c b/net/core/neighbour.c
index 887d2e35cd04..219dc89716f8 100644
--- a/net/core/neighbour.c
+++ b/net/core/neighbour.c
@@ -1334,9 +1334,11 @@ static void neigh_update_process_arp_queue(struct neighbour *neigh)
 		 * the packet in the output path.  So what we need to do
 		 * here is re-lookup the top-level neigh in the path so
 		 * we can reinject the packet there.
+		 * When skb->dev is neigh->dev 'neigh' is the top-level one.
+		 * dst can be a route via another device after a redirect.
 		 */
 		n2 = NULL;
-		if (dst &&
+		if (dst && skb->dev != neigh->dev &&
 		    READ_ONCE(dst->obsolete) != DST_OBSOLETE_DEAD) {
 			n2 = dst_neigh_lookup_skb(dst, skb);
 			if (n2)
-- 
2.43.0

