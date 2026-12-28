Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798458773;
	b=GM0J9XNwlzt2v8YunYjGdqqJtoIpB8DOrajPNfRG4vEtYdRA/PxzrykpXuuFeW/orlsy
	 RuSpAEKD0PJVXlwZuCQTNAuEmGkg/mjBO0wnybJPgVA12Ul31bMqQxz3SaMQ/EGp2of69
	 QbngR1UQ6ULRsJJ0+aTrHhCsKixiPNrISoxA07g2w8+IQ8Bxhnv9kzOYGxmiQ8hTr6JPf
	 43IeVmk+A2aNkbYilaG1mYRk4963hP5jG+vzrAqzT4qAS7wL26f00/6iF1MgDstDUXnD6
	 XLJaR8PzbeZzA0t4cVBspchvohI6+yjAoXOhw18+SHPmYrJoroBEl7zmmM8pnKx4NkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798458773;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LEpqvrXP+k2x0cEyiKobLSPsyg6lZbs2V0NmWWfbrWk=;
	b=GFxRFUewIoYkjEeb7X0YVli4m7up5BILOtEdogGL0TI/otQUe8PWjbmIRy8ye32fWtex
	 L9Mis00Z4J+I/29xYLXb0YDFvNVL03zaj7JDrx9o5D/mOtxbK6pIfq7CE7PYdyLXTRATr
	 ztTjgzuxcxOKHPU6P8WO2L6G/pDKBe/ZN83o1RjMGkIky3iTRIoKuhgEPxwN8RnG/U3Gq
	 0tITacPmeUMxjVR7z35UhaiUVJRqsw5nlmWvRb4+Ri4BPD3hdhOEaGsRIoJZNrMphU/ld
	 U7sjVbG+3RpvRTraby125vpCtuOSJvEt9Aqiq55bXhRdlAfQMThyFHDMgGaD+lkqZpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c67yqfDO;
	arc=none smtp.remote-ip=209.85.216.51
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5024606A684
	for <bpf@vger.kernel.org>; Mon, 28 Dec 2026 11:52:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5024606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c67yqfDO
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3b9b78c0fffso3311057a91.2
        for <bpf@vger.kernel.org>; Mon, 28 Dec 2026 03:52:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798458772; x=1799063572; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=LEpqvrXP+k2x0cEyiKobLSPsyg6lZbs2V0NmWWfbrWk=;
        b=c67yqfDODhrt46UltLYxqKFaXMYsxGNrh6VTgIn8cmZsnfRc81GywpvExfWDhH2z3z
         8kZVva1jggHUiIelQ3ahtg5+qp/NQup3Em/Tn3QEc0C6Pn2rQh3kqMSZr4RVag54cpfW
         IE5nt0L7MaY598rbgOXhgH0xMHBwcKwkG3YG2jP6mnHbIsj8+vIJFgJyD63zISq/JuQI
         lO9ua86g15M5P52FV/XmqRRCnuf7IOJGRVqX84VJEsFAkaq/3bEyIabDWhNpN578yGiA
         2PgwYsGCzvcaPcXZJWbKdVCEXjXP7iVpFgx59X57mS8srPgGniYEfO78xeb/Lwasmhp4
         Iezg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798458772; x=1799063572;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LEpqvrXP+k2x0cEyiKobLSPsyg6lZbs2V0NmWWfbrWk=;
        b=ZP49oYyZowdWA/5Xe8EpsUNcYThhch+Q6VWhLSCWZf+FaMKCy2RtW1jgIVwlraZjRm
         sDmqYj6riQ+0GG5f2/XpHg92YbuzgA0aQ1WqrxFbOeTLoz61aFl56fe8xyT5qRk/2B3c
         cLZjtVJJCTLxqXMiOOhKBPYcW8YzBpO0qWuDa/b4GOd2BzoUhBNALgSRBy4qbEaLvgd1
         A7LjnUx8/jU/qixjVTGkZoPiDbsT1ST4wYUA4Qgl7rDW9Ggyy1PoONUhv8ZKisU00gfv
         P6dwfd1V9YRyUyHOkXl5GikKZhWA6mhzfxrsuteSyyKPnevBMW7ut62VhvLVT/2ThEd6
         A5jw==
X-Forwarded-Encrypted: i=1; AL+hErGxx0fxeGSViiXrUliRGyzVHpe+lZ4K4gzr0u24/ykxSXBlmnKa75LknmvWtoy8Gra0P44=@vger.kernel.org
X-Gm-Message-State: AB4q+uE/JfKdDzy4Ujf12si+VB57z2uEdc5S0UBDdzA7xqPqu5E5nmcO
	vSZeOA0oRHFrwmaDfhb0ylT+NdHN18jZ9oFnkgndN9gF1qujLqP0e+cQ
X-Gm-Gg: AZFdTZfWEIV38vjzI9wie9TrLRUN6i9Zur5hD3pc9f3aLbweApUnFLcH7SjmrURW0Ey
	dwjtE2/kbSZOIe5DizlmTgLlvRD4Ok2VMLzStnGaMsKYJfRahrjQ1bhWqZQ1GV8x9NCARnikCF/
	I43FOW1BA9FZPLalhJtYgv0gVtnQO9SxSLU4++u1t7cVQBHnCvuP7LjHMK6STk7MZPaVhUag3xa
	IWUzdOEHhfxV8XZ01AEonp4xhvPCdnYDAJxQg7wsW6EeuYkJi9L84PCc+zEpwAzlJoeQYN4A0em
	Fz5bZI5Iq5lcQ7WOY1THGhjlGW0Kla6ND97VyBLroHHxYOmlXpt3OXqIVjXsNqdQt2klU1qd/q1
	FdO+xHWSUKzz2V/o3yXV3LZuQ+LRapd4y4hVttO/Ydgam3XDlle9cOTBnVFl7ho+P0dqriR3W/s
	b9sv5Mz2/sg7SSYVF1vwYwLPU8mix/yG/A7Afv0qw69583Ngo2w86kxlYgwtySJjmHhjkKjvN+m
	Ka+Y7YDGicWFT61vat0tl8TfOAoz0askwRChg3z0lJq4f3I90LPlyDKYDqnlBOjWVS/CA/k22g4
	IKkmq5A0J1gbJiLwn5GgXxlElzftGr7TLzomDzRjCSG/dB4TzKis39o/Ja3+OQznLJ3xQiMCtNK
	AIaT4TlyWuPQ=
X-Received: by 2002:a17:90a:a115:b0:3b9:b6a7:5e93 with SMTP id 98e67ed59e1d1-3bbbb8e34a0mr11593281a91.59.1798458772078;
        Mon, 28 Dec 2026 03:52:52 -0800 (PST)
Received: from WIN-3OK2JT0I48R ([124.56.48.153])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc23208203sm19938280a91.15.2026.12.28.03.52.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 03:52:51 -0800 (PST)
From: Minjun Choi <sbfmt06@gmail.com>
To: Nikolay Aleksandrov <razor@blackwall.org>,
	Ido Schimmel <idosch@nvidia.com>
Cc: Jamal Hadi Salim <jhs@mojatatu.com>,
	Jiri Pirko <jiri@resnulli.us>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Shmulik Ladkani <shmulik.ladkani@gmail.com>,
	bridge@lists.linux.dev,
	netdev@vger.kernel.org,
	bpf@vger.kernel.org,
	Minjun Choi <sbfmt06@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH net] net: bridge: drop packets without an Ethernet header
Date: Mon, 28 Dec 2026 20:52:19 +0900
Message-ID: <20261228115219.875-1-sbfmt06@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.2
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

act_mirred can redirect packets from a device without link layer header,
for example an ip6gre tunnel, to the ingress of an Ethernet device. The
MAC header offset is then the start of the payload. If the Ethernet device
is a bridge port, the bridge takes the payload for the Ethernet header,
and doesn't check that it is long enough.

The ebtables targets snat, dnat and redirect write to that header. With a
payload of 8 bytes that ends at skb->end, ebt_snat_tg() writes the last
four bytes of the new address to struct skb_shared_info. One of them is
nr_frags, and skb_release_data() then releases whatever is in frags[],
which is not initialized:

  BUG: kernel NULL pointer dereference, address: 0000000000000008
  RIP: 0010:skb_release_data+0xc8/0x200
   consume_skb
   dummy_xmit
   dev_hard_start_xmit
   __dev_queue_xmit
   br_dev_queue_push_xmit
   br_forward_finish
   __br_forward
   br_flood
   br_handle_frame_finish
   br_handle_frame
   __netif_receive_skb_core
   netif_receive_skb
   tcf_mirred_to_dev
  Kernel panic - not syncing: Fatal exception in interrupt

An unprivileged user can do this in a user and network namespace.

Drop packets with less than ETH_HLEN bytes between the MAC header and
skb->data. There can be more, a VLAN device with reorder_hdr off leaves
the tag there. bpf_redirect() and generic XDP also check for the header.

The bug was found, and this fix and changelog were written, with the help
of an AI assistant (Claude). It was tested in QEMU on x86-64: the
reproducer does not crash the kernel anymore, and ping still works between
bridge ports, with snat and dnat rules, and with a VLAN device as port
that has reorder_hdr off.

Fixes: 53592b364001 ("net/sched: act_mirred: Implement ingress actions")
Cc: stable@vger.kernel.org
Signed-off-by: Minjun Choi <sbfmt06@gmail.com>
---
The reproducer is not posted here, I send it to the maintainers separately.

act_mirred itself can't refuse these packets: redirecting packets without a
link layer header to an Ethernet device is a normal setup, for example from
ppp to ifb.

 net/bridge/br_input.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/net/bridge/br_input.c b/net/bridge/br_input.c
index 74f8436dd90..4ec5b150ad0 100644
--- a/net/bridge/br_input.c
+++ b/net/bridge/br_input.c
@@ -361,6 +361,12 @@ static rx_handler_result_t br_handle_frame(struct sk_buff **pskb)
 	if (unlikely(skb->pkt_type == PACKET_LOOPBACK))
 		return RX_HANDLER_PASS;
 
+	/* act_mirred can redirect packets here from devices without an
+	 * Ethernet header.
+	 */
+	if (unlikely(skb->data - skb_mac_header(skb) < ETH_HLEN))
+		goto drop;
+
 	if (!is_valid_ether_addr(eth_hdr(skb)->h_source)) {
 		reason = SKB_DROP_REASON_MAC_INVALID_SOURCE;
 		goto drop;
-- 
2.43.0

