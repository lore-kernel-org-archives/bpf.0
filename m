Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798552875;
	b=YTCr2Tq7mK3p+fYBAT/eEP8/X/30VQqwIwEx/jF43GITMGQKTAKh0GQuROYEgPiTllVM
	 lgcVwbRML+mcH2ex5FaxIdDnZTnyhlh3Np4yizYl7HhnPI85ZpLSIOGIB+luQiITw/WJ3
	 7lJY1TGighAQWUc+NSVdXYSL3RVb3CEP11viDNqvEnka4Zk7011wTm7fob1zHE/yrT8mL
	 ddk/4HFhv7P+ccJrIG3m8afxVEJMq1P20mXt0Iky5LITUDvPHLB1R64oyU4ZnTFTe2Men
	 EsjobcAtVIfQf/3+giKsx2RkRWAIDg5EXmvaxspIgfKORv+CmoDMn2GuPYOHZia7HNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798552875;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=SWs5viHWiABjD1WWDi1A3AAdK9Im6ia9ZL6F1wUus0s=;
	b=efVi7Q8l5Ce418n1mRBTNQGGBdbiiXsONZT3/AgtB0X1jUS3SZS/TX322Qpj5/qQJYS9
	 wJDNeCdDRY39NE3hdpQIYIG6PBeTttIEBMWurAf+Vj8l4GHAB2xX3hGsnZ4duMZFN1f7n
	 Z+LsK97UK98I8+4lL15fTBKWuEAIQjcusPoXRCAgArETgdKEu5HSrzcJq040EYJdlZFqC
	 VvKTGrN/+Mo6fdIuSHMTVZi4J68buQYP59cKfWw2yzUtHFos8lkqbfd5H73blppttetrI
	 4ghfyj+RLsly8XM5z7bx0p2aP6HPiKjL2IY9SrhOZil+AEp+PLaW3c73TfoHVhH1z9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fxFaZUrl;
	arc=none smtp.remote-ip=209.85.215.171
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F28F9606A683
	for <bpf@vger.kernel.org>; Tue, 29 Dec 2026 14:01:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F28F9606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fxFaZUrl
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-cd6028ff33fso3298215a12.0
        for <bpf@vger.kernel.org>; Tue, 29 Dec 2026 06:01:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798552874; x=1799157674; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=SWs5viHWiABjD1WWDi1A3AAdK9Im6ia9ZL6F1wUus0s=;
        b=fxFaZUrl3nUpTyvyJShhKDyl/xG0jCetshZxgYo3VGEHW4e/GzuD4S0nvApXN30Wkw
         bSpXsxw7HHjQfDRwjYUFJaD7PCeDStEVFd1889atpyQfvwuYEEdWnX8mKT24cm3pDYHx
         YfItr3vtoZ8DGdiHcL4ax1sQUbeWfePUUWJy7ujrWiWjcGUP+Lbywf+dQWen8bkDUCRB
         ykS+7kV7mm+nW/p2u04EU/UXZ3gdlqk7ugVBPPQZW2UDZ6m3xpqJ9OS4bYpuHc+xIPRH
         vHUfJHvph6/CCTOFyCDvzCJCyeNkYRsnbL3spgtE9sddwn7evECn0HQOJ0E5gJPvkKBm
         mQjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798552874; x=1799157674;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SWs5viHWiABjD1WWDi1A3AAdK9Im6ia9ZL6F1wUus0s=;
        b=WISdvcPm0lz3oUBs852YW946D0sBxReABBF4lCDgrUEWiOsUVWiPMmxgZ0EmpLV6Rk
         CDBuZnQUokiwrs5QSlzO4qCgjSs9Xx2juvFwqQPZoVuM0rEAks54b0P6sPA0GoYBtUjV
         kEHbTaeaPwjeE/7C2qNonFScAxmDGmXz05+XVb6S+BtkytGByHpN7/rNgE78DSpHp7+4
         DPFArqWK/QksWXJcn+BicprFwbW0VSfwcWOXxNCjHKa9Vg4LQQu3R2DEnU9uSYZe3yNB
         kWzh8wQ+EODs7QjleVVXMOY9BfA5RcDeBLotWzQQC4etoqFgxF74OulGPxF8kRlgglZR
         W2wg==
X-Forwarded-Encrypted: i=1; AL+hErHQ7nrlgTmlgYhs0Sn8u/Es08xSyvawomIFcIjs/4kdT2YeAS1CDiqUNHkca9ykiq1NwhY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEJDnSxu9VCaAdpE6ou6TeBl1h4ZFXQ7vpK0IDZXH8g7+ULYibV
	iT5wI6XpQycwkR3Dur+/QslMeUiQoWiXgZQ3yA+4vPAsuMxnAkeJ89QT
X-Gm-Gg: AZFdTZfClSgzwO0/Z+HuIYg+MfmuKcgbXKF9xQybnos+82eNuP+HFdgA7tsr7zjn7Ky
	pfAnR2wF1Mx0wk0YJNg6CkY7oYGeNzxTvw0Vy383yhIh3m1kc9t8BGQViq7njooKf++0eWRP5H7
	SB38Gt3409Z66F5O6JDBbSDWZj/jQRydx8Yu/hUH0Keb3+2ribfdTx2mBJk+AsmLGfPLItt/6lF
	Kgut3KNkVqvFGdCkDwMdfCNPqANn050UR1szK45rEIvQbAfhu2aaZnG9Z4z4Ds46De3fGJ06xoX
	InA5/49lMFvFg38jeM/tw+1mlrNeylPUV867T3KCjzQKvLEwevUhXgjzmw6a/J0Du5MeZltHnIl
	aoEmhh0K+kdN6ufC6WMO3RSPo9gjkz6QdCXTVVDwqqrsW8HwMCKY0HVmeyJd7Kotgs6lqxYjXNF
	MMoQWb8K+9dr6r6bqy6cwL/j6wcU9MqMNqaRD95bOqIoCW1GtZCzcWYOIOSlxcs/AlpuKJH3chc
	lnxWcdftFvoyteljQN7j1aHeSNVcxVMpto6KGM3SpYSVDf/OsnfZEv9hmZtDV04Bj3CFY7lFERT
	5GKQqM2C9ImXnzAhNz7MpaWAupRY0Wir9czgPb2hLdyK4WfBx7zj0jsl6FERtqGs
X-Received: by 2002:a05:6a21:918f:b0:430:f67:f72b with SMTP id adf61e73a8af0-430dca37bd0mr21321942637.21.1798552874176;
        Tue, 29 Dec 2026 06:01:14 -0800 (PST)
Received: from WIN-3OK2JT0I48R ([124.56.48.153])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce47a0ecf04sm5583962a12.28.2026.12.29.06.01.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 06:01:13 -0800 (PST)
From: Minjun Choi <sbfmt06@gmail.com>
To: Jamal Hadi Salim <jhs@mojatatu.com>,
	Jiri Pirko <jiri@resnulli.us>,
	Nikolay Aleksandrov <razor@blackwall.org>
Cc: Ido Schimmel <idosch@nvidia.com>,
	Jay Vosburgh <jv@jvosburgh.net>,
	Hangbin Liu <hangbin.liu@linux.dev>,
	Shmulik Ladkani <shmulik.ladkani@gmail.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	bridge@lists.linux.dev,
	bpf@vger.kernel.org,
	Minjun Choi <sbfmt06@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH net v2] net/sched: act_mirred: add an Ethernet header for Ethernet devices
Date: Tue, 29 Dec 2026 23:01:06 +0900
Message-ID: <20261229140106.657-1-sbfmt06@gmail.com>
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
MAC header offset is then the start of the payload. The receive handlers
of the Ethernet device take the payload for the Ethernet header, and don't
check that it is long enough. Two of them write to it:

 - The ebtables targets snat, dnat and redirect, if the device is a bridge
   port.
 - bond_handle_frame(), if the device belongs to a balance-alb bond that is
   a bridge port.

With a payload of a few bytes that ends at skb->end, a part of the MAC
address is written to struct skb_shared_info. It can overwrite nr_frags,
and skb_release_data() then releases whatever is in frags[], which is not
initialized:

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

Add an Ethernet header with zero addresses and the protocol of the packet
in this case. The bridge then drops the packet, because zero is not a valid
source address.

Dropping these packets in act_mirred would break setups that work today:
if an L3 tunnel is redirected to the ingress of a dummy device, the packets
reach the IP stack.

The bug was found, and this fix and changelog were written, with the help
of an AI assistant (Claude). It was tested in QEMU on x86-64, with KASAN
and with PREEMPT_RT: the reproducers for the bridge and for bonding do not
crash the kernel anymore. Ping still works between bridge ports with a
redirect to one of them, and from an L3 tunnel that is redirected to a
dummy device, with and without a macvlan on it.

Fixes: 53592b364001 ("net/sched: act_mirred: Implement ingress actions")
Cc: stable@vger.kernel.org
Signed-off-by: Minjun Choi <sbfmt06@gmail.com>
---
v2:
 - Fix this in act_mirred instead of the bridge, so that all receive handlers
   are covered (Nikolay Aleksandrov)
v1: https://lore.kernel.org/netdev/20261228115219.875-1-sbfmt06@gmail.com/
    "net: bridge: drop packets without an Ethernet header"

Dropping these packets in the bridge or in bonding is not needed with this
patch. The transmit side of bonding has the same problem without act_mirred,
and gets its own patch: "bonding: don't write to a missing Ethernet header"

The reproducers are not posted here. The maintainers of the bridge and of
bonding have them, and I can send them on request.

 net/sched/act_mirred.c | 29 +++++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)

diff --git a/net/sched/act_mirred.c b/net/sched/act_mirred.c
index 657dbc86c..01b8f0872 100644
--- a/net/sched/act_mirred.c
+++ b/net/sched/act_mirred.c
@@ -17,6 +17,7 @@
 #include <linux/init.h>
 #include <linux/gfp.h>
 #include <linux/if_arp.h>
+#include <linux/etherdevice.h>
 #include <net/net_namespace.h>
 #include <net/netlink.h>
 #include <net/dst.h>
@@ -251,6 +252,25 @@ tcf_mirred_forward(bool at_ingress, bool want_ingress, struct sk_buff *skb)
 	return err;
 }
 
+/* Give a packet from a device without link layer header an empty one */
+static int tcf_mirred_add_eth_header(struct sk_buff *skb)
+{
+	struct ethhdr *eth;
+	int err;
+
+	err = skb_cow_head(skb, ETH_HLEN);
+	if (err)
+		return err;
+
+	eth = __skb_push(skb, ETH_HLEN);
+	eth_zero_addr(eth->h_dest);
+	eth_zero_addr(eth->h_source);
+	eth->h_proto = skb->protocol;
+	skb_reset_mac_header(skb);
+	__skb_pull(skb, ETH_HLEN);
+	return 0;
+}
+
 static int tcf_mirred_to_dev(struct sk_buff *skb, struct tcf_mirred *m,
 			     struct net_device *dev,
 			     const bool m_mac_header_xmit, int m_eaction,
@@ -316,6 +336,15 @@ static int tcf_mirred_to_dev(struct sk_buff *skb, struct tcf_mirred *m,
 		}
 	}
 
+	/* Receive handlers of Ethernet devices rely on the Ethernet header */
+	if (want_ingress && dev->type == ARPHRD_ETHER &&
+	    skb_to_send->data - skb_mac_header(skb_to_send) < ETH_HLEN &&
+	    tcf_mirred_add_eth_header(skb_to_send)) {
+		if (skb_to_send != skb)
+			kfree_skb(skb_to_send);
+		goto err_cant_do;
+	}
+
 	skb_to_send->skb_iif = skb->dev->ifindex;
 	skb_to_send->dev = dev;
 
-- 
2.43.0

