Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797021753;
	b=xflz/yenKJKFyppr+yMzR+GY4V0juSesFjuMArY5F5hg8Mtqh/JJQ9EFeXbJXeiB5srk
	 rX5AzxI1EsxZ1pzTyvkNqb6H7ciVPd9l77VAgMH/MZMmEytHy7dfHfHGz76S6q0AYXFL0
	 0awgUgVuaoOkNQs5ofI5EVHIamcodM8ELFWF5xXA4Jaf/P0xxmai5+WXg+fMs2eLYy1zq
	 XzzIz68Sj3fT0Ok+d+nVb4t057ScY6BDOtUlRe1Aua/1fCXSmLk5JI+SYY87wRLLJ9dTl
	 XKzP5G1zrRhpiaoTLyvuaW+RTw8WlWEbbKrcomasUF9GsvowBVZLR4uCYPxyyQGxG0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797021753;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=QGCnXJCOUftLOMqjPZXDZivQF2KYWkuYclysFR7zFcY=;
	b=xO5M3SHegGklNhzpSYaREftmZZ/wMt55qK9tEpDLaWDCCP+0ZKwcmj6M+uNX+0rO1C8k
	 5jro9Ky6/GBRYHZIyB8QdLc/ZlhDKsEOsxHkiuSKgHo+MXQR2W1pm2nkxStZtS6oixf5g
	 KfOMelhQCC+wx0rmm2IZfG4h3mvfcATJYJuxNGp2TKqaHNZVQKBr0UJWebSqBFB6v27nn
	 yT6lEonUHs+UrqSwOFFNxjLsQ6gept8QzXl7a3fAmNkseVWXMZfEGa8ix4cDQDw0Cj8kh
	 vn4Z/li3O2FpJGQkMXQ7GCK25X11YOXBPc3C6Zk1DQabGKUNJzDUwMMCJAtdzdR5Fdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BDJzmBwW;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A306D606A31D
	for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 20:42:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A306D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BDJzmBwW
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bc31b98c91so1701825e9.2
        for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 12:42:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797021751; x=1797626551; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=QGCnXJCOUftLOMqjPZXDZivQF2KYWkuYclysFR7zFcY=;
        b=BDJzmBwW74CdHj3sfG0YYm9S65pTPPDg0J8qwiuL1pBb1ExuHQKqrfHhvQfWBd0xmd
         QbBzJ0GBX9zl4mY/YPGRGb4VgD8T1b44V0iVoKcdvcnlfz/ThWmiKqn3Uvc/yApNaMBU
         saJio8SIuIbzchZe/vs1LXLRT4pOlOIrFNs3mlbt2vUUFiXYXZpMgAMO7J/69S8aPRzK
         mdve0gP1GCAMVwONESJKTnKkoHcNzH13Is6/vCOwFBoLsHpfbK45lga/+Y7tjiuEUqRB
         hQXg99XPw47L5wF/IMd04y8BF7g1ikBzgZDghC04yDi51X1pquYZ6Jgua3n6SNmvvRy3
         aywg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797021751; x=1797626551;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QGCnXJCOUftLOMqjPZXDZivQF2KYWkuYclysFR7zFcY=;
        b=zbV2rviXeoZBlKRewJ+CCw1Pqh2jNHzug5QrIwrridsxm7IkF9KhP/lBFyHgASjm2w
         lNxlJCMxNx3cy15C1Y8pzP+Zg6PaFBOQySXjLV6MzG+4lpGTNY3ausrrS+lSn+3+2HyY
         O7u9bKDRuz4pvRJXaHQrh6Q3BSTKXPG0H4Jyo8n1UoLEf+D1/ckesCmQ7T6+inh+j01V
         tL4u9HQIR+gA62CPI0GzOWyZ6PJFdtoCdbyScm/oiNdlz2tO/UtL4P5Fyj8yqGkuNPvn
         beS/Vzjzi9yZ2+yX4MW3OPoRchzngaoQZB4xCRakT/soQjpXW3UY6ga8djQOqfOBWZvd
         +itA==
X-Forwarded-Encrypted: i=1; AL+hErG1xd66B63YMbHQdqANbeb5VZsrf9GjixtO6ybJtMmwG2DhyOwKOh+kbhbCaZYV95exBdY=@vger.kernel.org
X-Gm-Message-State: APuU4Z/G/EduS2WFEmlYf7FVDBmhJnSL6NxP+rZH9PqVRRCwymyH5EMe
	gC142CTsGdOlsT3Qh2pJlHpM00UKEJSUAjGJZc2TXHuMUyBtfuS1M+wO
X-Gm-Gg: AZFdTZecO1rF0Eb7YXd+Div01YFOa/ZTVpjBL1HhwTqrQgak8YtkKu4386vt+BmN9rS
	pyl2z03Ncq0cGmsv3i21x1DwAKY15TK1/nQvs6EYfnt82LAWfAn+y5zSDgHppg/C+h0cnQaOHK/
	falXTruOgvLEnqlECOrsZSw/ToNVmT2gAo8zEe/f24TtnO9jc1H76fgwPY0deoRMPHZ2dA1lWhT
	8twz5TXlugRDDRCb4nWYUnrQGGno7H7rTK6VeyDw5J6gOUMFt4YaMxZ0EcK5LCi1+qQFs+/vMgG
	l+8aI4QeePf3ItPWTxp69EFAkkf+T0dEVU+4HuSLk5pxdTVNYacliAeJqm7sL0S6t4Qx4YwheYq
	LUIl3Xuo2aD5omL4bGlX0eKQFt4uTScam8IptD8TAeDDVQppQKAya36ztk0tY8tt1X5SnURd6Py
	md8CQXTrP602FsgVaI0ahlgZqR98ooqAQgQEtWCXqKJ5eKU5a+jXRFdgyzZpVyiVnRdN29Nmr6F
	dJR+2zTtX+LsUN0i5QlDg/4S+u+xGvlMX3U7UC3A1ZrK5DsxynhAp40uxhRVT2BPr1uuxA8ruYH
	+1NYnK3deOl2laz8aNxSLm9Xm7CsqmOYNLLVOguQAFfzBep4li3661We7ie3q61KE7QGOWsgna8
	LNzQZG/d3O81NHZgwEtp9bMpPJ+h6
X-Received: by 2002:a05:600d:15:b0:4bc:245f:67ac with SMTP id 5b1f17b1804b1-4bc27a3df80mr76691115e9.30.1797021750785;
        Fri, 11 Dec 2026 12:42:30 -0800 (PST)
Received: from fedora.router.cpe (mail.yektanet.ir. [81.90.152.2])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7acc02sm73007035e9.14.2026.12.11.12.42.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 12:42:30 -0800 (PST)
From: shirzady1934 <shirzady.1934@gmail.com>
To: Jamal Hadi Salim <jhs@mojatatu.com>,
	Jiri Pirko <jiri@resnulli.us>
Cc: "David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Nikolay Aleksandrov <razor@blackwall.org>,
	Alexei Starovoitov <ast@kernel.org>,
	netdev@vger.kernel.org,
	bpf@vger.kernel.org,
	shirzady1934 <shirzady.1934@gmail.com>
Subject: [PATCH net] net/sched: act_mirred: orphan a prefetched socket before redirect
Date: Sat, 12 Dec 2026 00:12:25 +0330
Message-ID: <20261211204225.478672-1-shirzady.1934@gmail.com>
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
Content-Transfer-Encoding: 8bit

bpf_sk_assign() can attach an RCU-borrowed listener to an skb at tc
ingress. Such a socket is held without a refcount and is only valid
within the RCU read-side section.

act_mirred reinserts the original skb when the redirect action can be
reinserted (dont_clone), rather than a clone. tcf_mirred_forward() can
then queue that original skb: dev_queue_xmit() for an egress target, or
netif_rx() for an egress -> ingress redirect. The queued skb, and its
sock_pfree() destructor, can run after the borrowed socket has been
freed, i.e. a use-after-free.

skb_do_redirect() orphans a prefetched skb for exactly this reason, see
commit 23eac23279b6 ("bpf: Orphan prefetched sk on skb_do_redirect"), and
the tc bpf action orphans one when its verdict is not TC_ACT_OK. The
mirred redirect path does neither on the reinserted original. A clone
never carries a socket (skb_clone() clears skb->sk), so only the
reinserted original needs orphaning.

Orphan a prefetched socket before forwarding, as the sibling paths do.

Verified with KASAN (generic): a cls_bpf filter on loopback ingress
assigns a listener to SYNs via bpf_sk_assign() and chains a "mirred
egress redirect" action to a device with a plug root qdisc, which
buffers the redirected skb indefinitely (netem cannot be used for this,
it orphan_partial()s the skb at enqueue time). Closing the listener,
waiting out the RCU grace period and then releasing the plug frees the
skb afterwards; without this change KASAN reports slab-use-after-free
in sock_pfree() from skb_release_head_state(), with it there is no
report.

I investigated this issue with the help of an AI assistant. Prompted to
compare the tc/bpf forwarding paths that can carry a socket prefetched by
bpf_sk_assign(), it identified that the mirred reinsert path, unlike
skb_do_redirect() and the tc bpf action, does not orphan it, and drafted
this change; the KASAN reproducer described above was also written with
its help. I chose the approach, reviewed the code, and verified the fix on
a KASAN kernel myself.

Fixes: 7ae215d23c12 ("bpf: Don't refcount LISTEN sockets in sk_assign()")
Cc: stable@vger.kernel.org
Signed-off-by: shirzady1934 <shirzady.1934@gmail.com>
---
 net/sched/act_mirred.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/net/sched/act_mirred.c b/net/sched/act_mirred.c
index 1c98e4d81e..2505967334 100644
--- a/net/sched/act_mirred.c
+++ b/net/sched/act_mirred.c
@@ -19,6 +19,7 @@
 #include <linux/if_arp.h>
 #include <net/net_namespace.h>
 #include <net/netlink.h>
+#include <net/sock.h>
 #include <net/dst.h>
 #include <net/pkt_sched.h>
 #include <net/pkt_cls.h>
@@ -297,6 +298,16 @@ static int tcf_mirred_to_dev(struct sk_buff *skb, struct tcf_mirred *m,
 			goto err_cant_do;
 	}
 
+	/* When the original skb is reinserted (dont_clone), a redirect can
+	 * queue it (dev_queue_xmit(), or netif_rx() for egress -> ingress) and
+	 * outlive the RCU protection of a socket prefetched via bpf_sk_assign()
+	 * at ingress, which may be an RCU-borrowed listener held without a
+	 * refcount. Orphan it before forwarding, as skb_do_redirect() does.
+	 * A clone never carries a socket.
+	 */
+	if (skb_to_send == skb && skb_sk_is_prefetched(skb_to_send))
+		skb_orphan(skb_to_send);
+
 	/* All mirred/redirected skbs should clear previous ct info */
 	nf_reset_ct(skb_to_send);
 	if (want_ingress && !at_ingress) /* drop dst for egress -> ingress */
-- 
2.56.1

