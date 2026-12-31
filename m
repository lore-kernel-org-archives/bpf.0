Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798731494;
	b=L1u3L2T5oKympUtQPj59+1RU2niMFraietXAx6c38uKHlYLY8q+7L7TiS/QJSfgzVOef
	 DdyvlncBeq+bJdW6Rd6lkv0hIVgUOgSbeJfpXfKOQ3MrJSXFteIziMpDznSudC/xik0gW
	 yvztUuPXtU1ezdrTFnICNB7p4EVqF4mFOiQjHjBvV/L5L9g1kGhPmOx8XxJkyCxgT6hmS
	 GhLXI33DjKTtd2UBroHOdpaWBMCwCvbbHIN05WbTiXp2iIwFHhFIZxQmaXK68Ss677D7H
	 /V6ChWtC5lEx0F2Yk7a2bdOhaK4cKFLjfvXIoHgK4HmR7u4NerUbvVZZoLqd4AX5VjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798731494;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=DIYZKF0ow+2HY5XPI4moIv2mEQTcf/qMxP8xf5UfoqM=;
	b=StK/PgxnmDVkLEouUhuZXHnG5yjqDL+xoS7o/lOO7HISDyMy3yj63dMYumKeJyK4cPD1
	 DKDek2AXcScCKCYLfR8eur6WVxmQwoMFcojJ6wcxf6v5wdQkvYd7CPS14CRcmRFFsZ6VM
	 nocwyyOclXlUigGSPuXeXo1S8r99ubS9EWn05VlFbCZzV6zOOkQSL1KbXbfxYEOY2ZeJJ
	 gZx068QHlaBjGBU+KQLPoWYvo2j9CQo+f1I2gm34058Erc24u1HYMLVXmEzu0c3aDkZU+
	 vk7v9TPRjgvutr6fsDOpG8zXacTc+TPvyykxdMfct9l2H4RhwL5OcACf9g9AuhY5j6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FgC7gomo;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B22D606A697
	for <bpf@vger.kernel.org>; Thu, 31 Dec 2026 15:38:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B22D606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FgC7gomo
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4efcbe2087dso5265776f8f.3
        for <bpf@vger.kernel.org>; Thu, 31 Dec 2026 07:38:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798731493; x=1799336293; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=DIYZKF0ow+2HY5XPI4moIv2mEQTcf/qMxP8xf5UfoqM=;
        b=FgC7gomoPqOmDjo9yPjohR5M9KluTaakH9QUH+tu/fDVuPsyoO/SBGv5vibcNh3ugU
         27T92Y7ECDYj2Z8pS4FoZnmtIUy7pvSPmYX58vUolAzBynV0hoZ+uK7kD+t88AAFvRRz
         Eka/yeYlNSWylNsW2E2fqfcCrRJCACbspjm8yj5pp5xPSFbFc1Nu0uNH/TIKXGBEdpK7
         w+3G5zgqKitoZLQ2yYuoh9rB/aYnRSnrNl4HP25XeMmAHclp+NNr3a7v7QZ8wJ3gpuHI
         LljBQGNET8AX5EQB+EPpwwX2a+5b2MQB6YMaA2y/q85O3ZndWL41gnSTUKzTk5zxWuN7
         2cOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798731493; x=1799336293;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DIYZKF0ow+2HY5XPI4moIv2mEQTcf/qMxP8xf5UfoqM=;
        b=1gwO03rjRPZ9feJozSr5ZCOf3mxTW4LTAfnSeX3wvCy/lAAUUzBTXRf8i3lGPUlivu
         NTOLQc7aqInxPU5zWZXT67OJBEXP/WHd32Eo7HMH7BikX7rpiI6BFQnxJS7+9LcdBXu4
         Tz5+kQnX0IPU6kVxumCjkMP7qYKIQHp0LSHGORIYdfbniWZ9phe0I6wpW92jKTbHI8qt
         R8L5WJIQjasL9WtW9VoHurydB23DEbuF0uoFTcg+xZIDglb4OkD4dF/pmA/P+OzqQ3if
         3zuIPdlRgb/mgQivTOAuvIYILaWa1iZI942M8QR91jNb3fYD9smG0lwu5D/z4OACBSIm
         1lsw==
X-Forwarded-Encrypted: i=1; AL+hErEeJcjqMogl6D3WTD/rynoLFkS0qDscpACCjys5YHyNOSNzYGzIC4S74SmxMCVuXeBEmLM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHDE1d2xL8fb5kB9O24rIybOJIwJ0Haih8P+B7F5+UpjKJGMvvt
	zMRHuywao67UkLcEdfWg1RDo9l0hPf3ijerpHyMI0PFNiaYbSTxhdDSH
X-Gm-Gg: AZFdTZdhVMBZuoexnWk3PcMizY5aDpdx9M+p/L1udwevDFMVcJH3LpH8TBuoXIA4CEh
	RmaTiQA752kaJqnnxOUyoAt7ZGV9pKjeMLCRwzYNyAMZIWJBgzToquXrJAp1mtyOYkt4th2ozMs
	+FNp39xD7vrx789ZFPVLz58MIsf8v8jlV5FSixwQkIQ27G3wLdNgUv8zS0GinzZ98TxYKMNDEVq
	cYs1DFeDb4EXKGF+SmLO+8m80T9kg2m9j49hyLG9bE9ikV6gVnCTahgKI4mdpQ0JD1ChvHkkL5p
	t7aBqJgdChOXcoM+XihD/GzzzHsETpxKnqPty/4MB3mvGeLbcK2hoefwC/kuF3T++KMf6xuhL1g
	2QH7u9eiYNxTHvlmapQjQtjNYtw21sc5T/X7TOeySiNdsb48iwF1Eown+mFY0VIHEBty74c9shf
	jeOAKuOd0teO/Y2k85ZE7Qd8i7ZeiKM6L9NTFSMAKdovqhZoLFmn7smrUVQloJ4p5e+tZmiF5RJ
	uJXiKVSSIgU+tZTpc6jzm4mjbbB4Pk6OWbfegfMDu51y5QfLnuUnX3GkDIJ1qcl/KCH2a1Vjziv
	h5edIEe65a7OReD8V04d0afJsGePwG+gCEJeSCYkOApWrE/yQsneV/E9qb2inZ0TrnyQ1S5Ys9J
	nRMR/efKihXf7ad5v20DHmA==
X-Received: by 2002:a05:6000:1868:b0:4a6:bc53:2466 with SMTP id ffacd0b85a97d-4effbcba6f2mr47869928f8f.16.1798731492596;
        Thu, 31 Dec 2026 07:38:12 -0800 (PST)
Received: from fedora.router.cpe ([178.252.165.162])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff8a077ccsm64134390f8f.26.2026.12.31.07.38.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 07:38:12 -0800 (PST)
From: Nima Shirzady <shirzady.1934@gmail.com>
To: Nikolay Aleksandrov <razor@blackwall.org>,
	Ido Schimmel <idosch@nvidia.com>
Cc: "David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	bridge@lists.linux.dev,
	netdev@vger.kernel.org,
	bpf@vger.kernel.org,
	Nima Shirzady <shirzady.1934@gmail.com>
Subject: [PATCH net] net: bridge: orphan a prefetched socket before forwarding
Date: Thu, 31 Dec 2026 19:07:34 +0330
Message-ID: <20261231153734.410780-1-shirzady.1934@gmail.com>
X-Mailer: git-send-email 2.98.0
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

bpf_sk_assign() can attach an RCU-borrowed listener to an skb at tc
ingress. Such a socket is held without a refcount and is only valid
within the RCU read-side section.

The bridge rx_handler runs after tc ingress, so an skb that carries
such a socket can enter the bridge. For a unicast forward, and for the
last port of a flood, __br_forward() forwards the original skb rather
than a clone; br_forward_finish() -> br_dev_queue_push_xmit() then calls
dev_queue_xmit(), which queues the original skb past the current RCU
section. The skb, and its sock_pfree() destructor, can then run after
the borrowed socket has been freed, i.e. a use-after-free.

setup_pre_routing() already orphans such an skb ("Must drop socket now
because of tproxy"), but only on the CONFIG_BRIDGE_NETFILTER path; the
native forward path does neither. skb_do_redirect() and act_mirred
orphan a prefetched skb for the same reason, see commit 47a06e426ed8
("net/sched: act_mirred: orphan a prefetched socket before redirect").
A clone never carries a socket (skb_clone() clears skb->sk), so only
the forwarded original needs orphaning. Orphaning earlier, before the
rx_handler, would break local delivery, which consumes the assigned
socket synchronously within the RCU section (br_pass_frame_up() ->
netif_receive_skb()); __br_forward() is the single point on the
forwarding arm that every non-cloned skb reaches.

Orphan a prefetched socket before forwarding, as the sibling paths do.

Verified with KASAN (generic): a cls_bpf filter on a bridge port
ingress assigns a listener to injected SYN frames via bpf_sk_assign()
with no action attached, so the frames continue into the bridge, which
floods the unknown-unicast destination to the second port with the
original skb. A plug root qdisc on that port buffers the forwarded skb
indefinitely. Closing the listener, waiting out the RCU grace period
and then releasing the plug frees the skb afterwards; without this
change KASAN reports slab-use-after-free in sock_pfree() from
skb_release_head_state(), with it there is no report.

I investigated this issue with the help of an AI assistant. Prompted to
sweep the forwarding paths that can carry a socket prefetched by
bpf_sk_assign() for ones the act_mirred fix did not cover, it identified
the native bridge forward path and drafted this change; the KASAN
reproducer described above was also written with its help. I reviewed
the analysis and the patch, and verified the fix on a KASAN kernel
myself.

Fixes: 7ae215d23c12 ("bpf: Don't refcount LISTEN sockets in sk_assign()")
Cc: stable@vger.kernel.org
Signed-off-by: Nima Shirzady <shirzady.1934@gmail.com>
---
 net/bridge/br_forward.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/net/bridge/br_forward.c b/net/bridge/br_forward.c
index 321e634955..e2d70637e3 100644
--- a/net/bridge/br_forward.c
+++ b/net/bridge/br_forward.c
@@ -14,6 +14,7 @@
 #include <linux/skbuff.h>
 #include <linux/if_vlan.h>
 #include <linux/netfilter_bridge.h>
+#include <net/sock.h>
 #include "br_private.h"
 
 struct br_fwd_dst {
@@ -110,6 +111,11 @@ static void __br_forward(const struct br_fwd_dst *fwd,
 			kfree_skb(skb);
 			return;
 		}
+		/* A socket assigned by bpf_sk_assign() at tc ingress may be
+		 * held without a reference, don't let it leave the RCU section.
+		 */
+		if (skb_sk_is_prefetched(skb))
+			skb_orphan(skb);
 		br_hook = NF_BR_FORWARD;
 		skb_forward_csum(skb);
 		net = dev_net(indev);
-- 
2.98.0

