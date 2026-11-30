Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796063080;
	b=jlW39ayXh/8+fK8NbmUrDKCuu3oeEPW6hcj2/JCxAmcAF2HO96opNQ5WNl0M7tJyWU/L
	 Sj1PoY9VCEjGYcBLqgJNhwDHZxSrZLP2nBQi8UopOZxiPiPQ+LHrdO504w1ftSLoN1OS2
	 tSlhHUTUe0L9DexNnmpQnr0CuGo0sviFLB8DcOPLRNwSgw2iAt9U+McnTj2r7blvAvTNR
	 jHOHh/fG13T9n6dRhMM4akfGf1Rr7Ek6HE3ccvwY88e5/u70qUnPEFz2auyG/goYbkimY
	 pJhbvJkKc+cu2eutnfX84/JDjlDrKMz6aFXT6FVbG2sw2CKKRSVdIwMjgbL26YuRz9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796063080;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=GICZLWlllc999lDF+42hGfwN3H0+D2aqzWrbgOp7AlI=;
	b=rIizQkmpc3TDybRm7Ti0fPR+xEXaLGulZX+Si1pSpJf0FQScFWgloxtiTJD88lyIijbD
	 jNBV4UYzuGQwARsdKj43shIsJvKx+o6jJZuFrhDNny78mnQBOKE1qcOj52op+2ZvqqkQL
	 bxqGu56F0aol/PjPvtS2ExkK7FHsnG2P1eUiMlQ5Ta45wTN2y/4OYzIGsoedVsyEFMw51
	 f3PrgjJmn9DVGfpDLHolEmRGXMuKWQ8tk+Uh186mMTw85uyAzIUfPwYQXCdIuR/wQ0aJJ
	 8LlSxJVUZT4TIOIi1eWHMWgX50Lt4NIXT30Jq/+a45lEPjfNtGuHSFmCln9Kt7Nqz7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=blackwall.org;
	spf=none smtp.mailfrom=blackwall.org;
	dkim=pass header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=hz40U6K9;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04A21606A31C
	for <bpf@vger.kernel.org>; Mon, 30 Nov 2026 18:24:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04A21606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=blackwall.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=blackwall.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=hz40U6K9
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4b79502c27aso109026435e9.1
        for <bpf@vger.kernel.org>; Mon, 30 Nov 2026 10:24:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blackwall.org; s=google; t=1796063078; x=1796667878; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=GICZLWlllc999lDF+42hGfwN3H0+D2aqzWrbgOp7AlI=;
        b=hz40U6K99FGAK90+EqjuH7EX4dpdfM4eWXvYi6a/txBDYRNerFkxV31s6NNNzj7k6m
         evXNsN6KSqOlkDpzh5PCiEQQwR+8K1IavR8rctZt6jQ7tIOJWgf43EOvtTZK6eVfzqjD
         Y672oqQQpTjKXZElt0185eddU51zplG7PahS70hrmdyid0wzG2Kum0h0/Od+3BWXGlHA
         eNP3aHwBaZOyro51Q6brqd/7AvE1MBKBxi4ii6HEtecNXmwx1bdZvVGIoMauBi/rNxFp
         8makuAk1711YLyYXPlQnJJDDnBAJqjPAQzQrcjnfBeyuv4iT+fb5ydtDbw7nwB1YW7nF
         X2lg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796063078; x=1796667878;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GICZLWlllc999lDF+42hGfwN3H0+D2aqzWrbgOp7AlI=;
        b=2ewR7Bv1+5JlCeS3Cst8zdsGsFTA2nESGEwg4MJgAtekN5kq85OSHgPJ9I/RWrKRuz
         KDEuVSKDLmqfVOroAYasVulxjf/WaqwOX+7g4q6YhiF3Md5OFLRzCsUlCqPH7S7cjzOY
         fbrHFgI9D/yUC+4zZqqnCcRh9s1iroHjkyanHy62V7wTOWeJV58BuDa1EM2/NznVWhAe
         OkBRcaMTgyj3mINH+8woMsYe9gTzUnEjPJUigmaj4l2gMW8Yjjk5E6ed2SrEK91/RsJS
         VbMU4+Nz4s8ByWiwIHK291Gr+yg0T5syLcfKIw8hjUdx1SZlfv+dWgGiPcFrbsEMSVRR
         7qjg==
X-Gm-Message-State: APuU4Z/qJg62yBnoAShPzV9XdmY00Tava4PNvarRoso8VMdntJMtbVwt
	vRD9xL+OmYuJZ+NbMNidEhgePqD/otzPOgyPkadSux73Hfj8Pa0BhklNOpwzK3nKlPW0YeVAweR
	dO6AFh7RpxQ==
X-Gm-Gg: AZFdTZf0j5tWCNqm4leMpBAX2n4CdEmM8vCgUlbfDTXhEb7+VK8HrZtCfjLwTipzXFK
	UCB5yc5vH42pJw8PvSyk/6nsTnr4aSsmwVSM7YITREJSRSRPtdII+bltHqFV5wn9G8Y6MePAIzC
	C9AM8+L5TBCY3unXXx9JGumUmasA1QAx4E/VlgPWd31ROVJPI/ZrQEbQLQMxYM3AvVTeANzy9jb
	dmYuazK5NnFhkdthdSEAy3PxYt/nDxKrlUPxHeXsk1LbYSOhRSOcqohisg/Dg1bfhx89KWhhVxL
	sJPFm/nS9jCkK7tUbXC/SRMbcX9eU8JhXk+r0/cR9qSw2e7UOh9a17h+t/3zkJXSrfRD14TUN5z
	+mZ25yAIg25XWLG4LMqA4JIbtV+t5tnCRxZM57rsCHcv54GN2OsqB/oD5yYf35HaUD5KPNR2uAy
	/35jFztqToe0n4iHpRtfVjKhBnLV+DjJaHyA4YI892e0McGEgFNUnW+BcxROzc3CckIFitz7ZqC
	8S9u72slTmuixv5kn1WkzBsX/CrXRSaMisUKmyVn/Aenh2QzV2c6NX6nR+h6fi46QybdQ/fyPwd
	7tmvr5q41NGezwZKOFIf0dkBb+iSiNOov60uKjYBaRSKeqg4dEo=
X-Received: by 2002:a05:600c:3ba4:b0:4ba:493b:3401 with SMTP id 5b1f17b1804b1-4bb8880abafmr827028265e9.9.1796063078117;
        Mon, 30 Nov 2026 10:24:38 -0800 (PST)
Received: from localhost (78-154-14-127.ip.btc-net.bg. [78.154.14.127])
        by smtp.gmail.com with UTF8SMTPSA id 5b1f17b1804b1-4bb853a9687sm1060929825e9.10.2026.11.30.10.24.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 10:24:37 -0800 (PST)
From: Nikolay Aleksandrov <razor@blackwall.org>
To: bpf@vger.kernel.org
Cc: Nikolay Aleksandrov <razor@blackwall.org>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Alexei Starovoitov <ast@kernel.org>,
	Martin KaFai Lau <kafai@fb.com>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Joe Stringer <joe@wand.net.nz>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	netdev@vger.kernel.org
Subject: [PATCH bpf] bpf: orphan unsafe prefetched sockets in skb_do_redirect
Date: Mon, 30 Nov 2026 20:24:24 +0200
Message-ID: <20261130182424.2879469-1-razor@blackwall.org>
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

tc ingress can attach a prefetched socket that is borrowed under rcu.
A sync-cookie request can also carry a borrowed listener. Redirects that
queue the skb can outlive that protection and peer redirects can carry
the assigned socket into another netns.

In skb_do_redirect keep the assignment only for tc ingress-to-ingress
redirects within the socket's netns when the skb already owns a reference
to a full socket. Orphan other prefetched assignments before forwarding so
the receiving stack can perform its normal lookup.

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
Signed-off-by: Nikolay Aleksandrov <razor@blackwall.org>
---
This patch was taken out of the bpf_sk_assign set, re-worked and re-tested.

For Sashiko and the other bots since they will complain:
 Classic mirred redirects, bridge and OVS forwarding and tunnel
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

 net/core/filter.c | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/net/core/filter.c b/net/core/filter.c
index ea20fd2be65c..9e7d6c03e542 100644
--- a/net/core/filter.c
+++ b/net/core/filter.c
@@ -2553,6 +2553,21 @@ static struct net_device *skb_get_peer_dev(struct net_device *dev)
 	return NULL;
 }
 
+static void skb_redirect_prefetched_sk(struct sk_buff *skb,
+				       const struct net_device *dev, u32 flags)
+{
+	struct sock *sk;
+
+	if (!skb_sk_is_prefetched(skb))
+		return;
+
+	sk = skb->sk;
+	if (!skb_at_tc_ingress(skb) || flags != BPF_F_INGRESS ||
+	    !net_eq(sock_net(sk), dev_net(dev)) || !sk_fullsock(sk) ||
+	    !sk_is_refcounted(sk))
+		skb_orphan(skb);
+}
+
 int skb_do_redirect(struct sk_buff *skb)
 {
 	struct bpf_redirect_info *ri = bpf_net_ctx_get_ri();
@@ -2565,6 +2580,8 @@ int skb_do_redirect(struct sk_buff *skb)
 	ri->flags = 0;
 	if (unlikely(!dev))
 		goto out_drop;
+
+	skb_redirect_prefetched_sk(skb, dev, flags);
 	if (flags & BPF_F_PEER) {
 		dev = skb_get_peer_dev(dev);
 		if (unlikely(!dev ||
-- 
2.47.3

