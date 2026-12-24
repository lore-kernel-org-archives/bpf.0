Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798142571;
	b=OheLXphR4hO8ZPef6AWJ8D55H0Hv4NThAIYY6CduFzR041KNSjRhdo4x1S6nC1fuMY9p
	 e69pmnsbgZGl8T0Bm1VxpoB/w0ySNMFmWmlbBMT/Jkm/+OW8ac+kL4eCyFeX8btFfpXOI
	 aiN/92zXGaWiH0wDK5tC+ugN/NihL26DSWt1ACZUSAfssB16aQ0klFZlnkv+evBqfVC3q
	 WQfC4ConTEoWkqitRc/MR6fGo0FSfrslPwPpwtqdi/ug7RtAUM/PlHtCl6tAUG3z5kMP0
	 CZcHqu2K39H8eEG7SK2QAyNz4og86uMdqnG1nHWBbRtoZvKxmL7y71mvp4Bp8K2n1Vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798142571;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=JnFb62u2UI75FlZw48Vzdf4MjQm85tJB5KgIoYMW7jc=;
	b=ziJs0TIuZaICXEnyy3/VyHCj7Cc5xdVh/qWUPg+I2WLbmL8vuVexY0/h6mgmJwqMYTQh
	 A/CwADh/0GMxQCT/LsQM0M+Fj4ZTs76WbDeu9RmnLhbdvh+6N9QWOtnE1tIt3sqgkRUcH
	 3oK8mv/JmmydmjS0rg6ZzjqBNFPfCMgRKnzWPfgg6LyHZXnDIygmtu6VY5c7fgbZ8p2RX
	 ctWc5LcJKvuq7K7UFmt+/QL8w9aQNdmmpS24h7e0IuHbTHUDy4O6AB7aB8StRkrhZQ7M9
	 icpOreSMGWXgmtyi3JVlEo5pJdGeJj3OdfAw5oP9X+jPY31mo0ZTMpejsiY9tkzo1YQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=asu.edu;
	spf=pass smtp.mailfrom=asu.edu;
	dkim=pass header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=CxhBGso3;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72C7F606A320
	for <bpf@vger.kernel.org>; Thu, 24 Dec 2026 20:02:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72C7F606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=asu.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=asu.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=CxhBGso3
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38aa42d64daso5046575eec.0
        for <bpf@vger.kernel.org>; Thu, 24 Dec 2026 12:02:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=asu.edu; s=google; t=1798142569; x=1798747369; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=JnFb62u2UI75FlZw48Vzdf4MjQm85tJB5KgIoYMW7jc=;
        b=CxhBGso3+cV1eXGkzDadKU9vvYDs4CRYr1DzmAHA5DhcF0CQrjjYrW42ZA+Wr5wLuO
         dyQPMUWX8mNG5N8EuGu3PA4Z96bfL5o361H1vNkaV1DEfdHXo08TNkB1mO1id+VYqiun
         YoSqdRhb2UEGmQv3a2CSEmqm9mEbPQd/MSJaypVc4ESBFklsX6IMS1qbbJRq2aSgK9Of
         3zY7UWrc1z6dTcehRsqMctGOf1mG7STCDNKbyUT92EmZguIXTTIF760eOcdYvDEd4q+f
         9peEXhDFFZtZNFCjj/9JXvSw1mwg99CH1EMTgfMPtIOjjfp5hWapN1cnhYHtk8uh/4VQ
         4skA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798142569; x=1798747369;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JnFb62u2UI75FlZw48Vzdf4MjQm85tJB5KgIoYMW7jc=;
        b=GNRFFjTRfTUAFR2rrkjhmZ8BVZAi9xWCElAALFHgMub24iRnyzwz6ypacpTVwMjLdN
         0kyljuK1hp576qS+hBaTvMecnYgJIeO952QkBkKdZI0m6NPEs3XfTHAorDnwOtD6Z2sO
         f4yBT6Zh//bWoVHVv6rovhhrSjbCUqT77VXUEP0cZ8V/oiI2h7JKMECO7sNEp1EyApuq
         z928gUnk/VkXZk++GuOTKNJHvJLuQBxRnlH5vbZOXa9Waj8DqLuq9F/HzWDHmgCCXDwT
         Rj39qjV8HWF89TTYNY+MO+0pL/1bQHqOQXpBE4Y77AGdeimdXP3ji7wdhB9OUCJHnR2j
         7EyQ==
X-Forwarded-Encrypted: i=1; AL+hErEO83v27ErIEEnAeg1C6pYJePL8UiKDH4wQwSmzjs1C54nhIyCxh5Q+c8rNt/1Ac6yU+kY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGAlJiEHJT4JiJdkDrpi5MoJUcnj/9iLaqYGPegx8nHG7j4hQiM
	u1RT5B3wcFv8QUC+BpKixEIXt0vY00cySdJoGcS7ug0BoTYrzylnkkmsn8+syKKmLVZ+EnKnpGL
	hmXLcdw==
X-Gm-Gg: AZFdTZfKpYsYksQI6FSPndGEI93bPNrsM+I78c9TSUgVeoT5Ljvd2tMxtUB3zPLFsI2
	VM7s7bnVkuhzQL3LrfYPcoa8tOYSbomGHEgJ8a9d+BU6L6jXqKn+g+ihhz5PWwUy+TFqkGrGwxe
	n6T2JhV0f0FCM227Q20VlATO6qKKUAlEukM93sTIdZUrpAC8YX2QL5+72iTD4Sx/7r1W+iaZdIw
	AVFCnjr0uXTwA61NybfbsRRWSYUPr4uqFUj4kTKFgf8cQm9F9v3gUu3xelhUz2Tu8Z71FO2sflb
	kTtmrYDa0LUIbKF1Gis1nYk1RJMK88KAFWXE0KCQQZd/UPeWxr+rehVcD8VMy+4ZNR9u0Vlpapq
	l/+FKd+sV5LG0BRJJdZO33A61dFZnbxGM3+Go4qOe8zNVGnPDVskZbAqyqVAD3ultuTGYs0T90y
	vFv68ZcD56nRaSTxsivbM1H51qhyTNQRH9U9Wv8vW8R5CR/PoTWasq0AUXDS3D6A58V3+QlYu2t
	y+Kb4TDKip/I3akDVI3Qf6yHq4iVNxIi0quoBDXo6NxDp+ZFF81aDReRus6bDps8kY8t2rRkNkm
	drkAYx+COBGwV9XMDptxve52aGv+hH04vvhHvFZ9WPQnsSAqAu0Sb8KU6FBzvhRtFjCNKM5+IqQ
	2majo95yVrh0=
X-Received: by 2002:a05:7300:6d08:b0:38d:13b:21d1 with SMTP id 5a478bee46e88-38d013b2501mr12119990eec.17.1798142569454;
        Thu, 24 Dec 2026 12:02:49 -0800 (PST)
Received: from p1.. (129-219-8-28.nat.asu.edu. [129.219.8.28])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d075e9350sm18668934eec.23.2026.12.24.12.02.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 12:02:49 -0800 (PST)
From: Xiang Mei <xmei5@asu.edu>
To: "David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>
Cc: netdev@vger.kernel.org,
	bpf@vger.kernel.org,
	co+b15c0f113eb02dc8@bugs.sh,
	Xiang Mei <xmei5@asu.edu>,
	stable@vger.kernel.org
Subject: [PATCH net] net: bound the header offset growth in __skb_vlan_pop()
Date: Thu, 24 Dec 2026 13:02:47 -0700
Message-ID: <20261224200247.3827792-1-xmei5@asu.edu>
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

Each __skb_vlan_pop() advances skb->mac_header by VLAN_HLEN, and nothing
bounds the number of pops on one skb: ovs_nla_copy_actions() tracks the
MPLS label count and rejects an OVS_ACTION_ATTR_POP_MPLS once it hits
zero, but it keeps no such state for OVS_ACTION_ATTR_POP_VLAN.
mac_header is 16-bit, so at 65536 it wraps to 0 while skb->data still
sits 65536 bytes past skb->head. key_extract() then stores the truncated
offset and pushes skb->data back to skb->head, so skb->len covers the
uninitialised headroom and an OVS_ACTION_ATTR_USERSPACE upcall copies it
to userspace.

Commit b10c986f1769 ("net: prevent receive header offset overflow
during decapsulation") bounds this where packets enter the receive path,
but internal_dev_xmit() calls ovs_vport_receive() from the transmit side
and OVS_ACTION_ATTR_RECIRC takes no netdev hop, so neither reaches that
gate.  Bound it at the producer, which also covers act_vlan and
bpf_skb_vlan_pop().  SKB_MAX_RX_HEADROOM rather than U16_MAX is the
limit the receive path already settled on, leaving the stack room to
pull headers without overflowing the offsets.  All three callers just
propagate the error without interpreting it, so -ERANGE needs no caller
change.

A 65526-byte frame with 16368 pops wraps the offset, and the upcall then
reports a length 64 bytes (NET_SKB_PAD) past the frame, carrying heap
content in front of it:

  ntag=16368  frame=65526  d=65536  EXECUTE=ok  OVS_PACKET_ATTR_PACKET=2048
  OVS_PACKET_ATTR_LEN (true skb->len) = 65590
  head+0000: 60 fd c0 21 80 88 ff ff 00 00 00 00 00 00 00 00
  head+0010: ec ff 00 00 00 00 00 00 ec ff 00 00 04 00 05 00
  head+0020: 04 00 05 00 04 00 05 00 04 00 05 00 04 00 05 00

head+0 is a direct-map pointer (0xffff888021c0fd60) and the repeating
04 00 05 00 is nlattr {nla_len=4, nla_type=OVS_ACTION_ATTR_POP_VLAN}
from a freed sw_flow_actions, not frame data.  One more pop on the
wrapped skb trips the WARN_ONCE() at the head of __skb_vlan_pop():

__skb_vlan_pop got skb with skb->data not at mac header (offset 65536)
WARNING: net/core/skbuff.c:6921 at __skb_vlan_pop+0x79e/0x960, CPU#0: exploit/200
CPU: 0 UID: 1000 PID: 200 Comm: exploit Not tainted 7.4.0+ #32 PREEMPT(lazy)
RIP: 0010:__skb_vlan_pop (net/core/skbuff.c:6921)
Call Trace:
 skb_vlan_pop (net/core/skbuff.c:6970)
 do_execute_actions (net/openvswitch/actions.c:187 ...)
 ovs_execute_actions (net/openvswitch/actions.c:1630)
 ovs_packet_cmd_execute (net/openvswitch/datapath.c:705)
 genl_family_rcv_msg_doit (net/netlink/genetlink.c:1116)
 genl_rcv_msg (net/netlink/genetlink.c:1196 ...)
 netlink_rcv_skb (net/netlink/af_netlink.c:2591)
 genl_rcv (net/netlink/genetlink.c:1220)
 netlink_unicast (net/netlink/af_netlink.c:1342 ...)
 netlink_sendmsg (net/netlink/af_netlink.c:1927)
 __sock_sendmsg (net/socket.c:798 ...)
 ____sys_sendmsg (net/socket.c:2711)
 ___sys_sendmsg (net/socket.c:2768)
 __sys_sendmsg (net/socket.c:2800)
 do_syscall_64 (arch/x86/entry/syscall_64.c:61 ...)
 entry_SYSCALL_64_after_hwframe+0x76/0x7e

With the fix the pop is refused with -ERANGE and the upcall carries the
54-byte frame.

Cc: stable@vger.kernel.org
Fixes: 1a37e412a022 ("net: Use 16bits for *_headers fields of struct skbuff")
Reported-by: co+b15c0f113eb02dc8@bugs.sh
Signed-off-by: Xiang Mei <xmei5@asu.edu>
---
A PoC triggers the leak on a stock latest upstream kernel.

1a37e412a022 predates __skb_vlan_pop(), but the same unbounded mac_header
advance was already in openvswitch's __pop_vlan_tci() when that commit
narrowed the field to 16 bits, so the overflow dates from there.


 net/core/skbuff.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/net/core/skbuff.c b/net/core/skbuff.c
index 5562950060c8..3d014312c376 100644
--- a/net/core/skbuff.c
+++ b/net/core/skbuff.c
@@ -6924,6 +6924,9 @@ int __skb_vlan_pop(struct sk_buff *skb, u16 *vlan_tci)
 		return -EINVAL;
 	}
 
+	if (unlikely(skb_headroom(skb) > SKB_MAX_RX_HEADROOM - VLAN_HLEN))
+		return -ERANGE;
+
 	err = skb_ensure_writable(skb, VLAN_ETH_HLEN);
 	if (unlikely(err))
 		return err;
-- 
2.43.0

