Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797710424;
	b=Zhdk5MgArdp+8TBObcNRHgaGFRGGN52UFalu/SZtzWsXBRSjplmm0B85cgxDNtRZvxaj
	 twGXlcdbelPQ+Obm4/Da3IhA3n2UyEkjXpWbB56EsVK2lVMJ4aypl0cQW4W/kouXPm54z
	 J+QIVdUrMkkT1DhGC6rE16XCJDOqy8j2kMZfzscyH2bTwXag1iXNpP5/dJ4fOVfzcrIHF
	 Db9yJEnJG97ldBuY3eoCqmRcJWmPTl1z8Y1OwNZp9gxb06QuIQuOKrgGQ6u09H2hrR4FZ
	 ZhlHtKycv+Ise3XFbfyP2zjTeL+HzLwo3+rXAUVW6W27mtbNbnPnh4sK1FvNIihexUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797710424;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=6iNCBnFtembBo5s03sIO6k9iaU0CsMzyHjy8ClFfFKs=;
	b=fZIcS754FNr6oRRo3mRvFsHm+2BotUqcaTewG8V3tg7wzSCtFpx4rPF2e+Ou6IemaQVy
	 uJTuaNu1umwe8izT9k/z5b0TIB1YLqCvpBgca6qPU0nw6RkatBPLnYSosJM9zeGpICv07
	 e8GuqCspHHXIUV5WVYFhxUs2MTQEMhyXtYQWdSukISqXRFsehrhcCjR093hNUwqUcUjR2
	 ja4YMW4NX7e3G5VjdgqmMZVk3QxdjrpuMcwnzNEoPyA5kkesnWP8iWAgwCnTd6oM3dTKw
	 Pskx9kueO8nAm8xAV23/xhtiMPsCFx7BnEMvYkJDTRNRg8ty0EONZqm1LYAJS1ORtVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W2OEUXYB;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF731606A332
	for <bpf@vger.kernel.org>; Sat, 19 Dec 2026 20:00:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF731606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W2OEUXYB
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bd8154f27bso24964315e9.0
        for <bpf@vger.kernel.org>; Sat, 19 Dec 2026 12:00:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797710422; x=1798315222; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6iNCBnFtembBo5s03sIO6k9iaU0CsMzyHjy8ClFfFKs=;
        b=W2OEUXYB9XQj2lXd8WQSDxY5gOPPhhUINEqMN6/Amp4MpuvPLkHb39b+9rZ+Ou4hlt
         oLhb47sm3xmtHT6y830KzGxwDovfs7YhkQ8EcZR35aH9ZaISBmVbs4R6Tquqw5Yp7RAA
         52SVaCKpgOenlO5AwzVDqFt8AFicFJAF103hmX99K2KNVu/iCwcS5gHwJxv5bDYZlte5
         hmuGFysUKusBcmc4MRyCPyrFYQCWfJMcjrtIQbE/xUjP23pRTZ2j7OmU6pob8P05XJcc
         v4Q6r6pgj1+1L5nJh4v9YzM1ETS44k1oODpHmxYgKUoKCnRhEqvg3LjUxolqR9CI9LRL
         vXvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797710422; x=1798315222;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6iNCBnFtembBo5s03sIO6k9iaU0CsMzyHjy8ClFfFKs=;
        b=PU0qizsOYI0CUNYiS3GhSlAyToGkdoRtQrUo3BaPkslshZZWyifeU0h9XXPBwBgwkT
         i8oOori9a82C9b475zGe1wYILj7ohQSBTJR+1ai1UWezVvDJF/pBhc4IQHusV4Ip4/Hc
         zY4Ovy+2iE7oS7zdGAtQNADJvpX/HCIbSS3qSPgmJZv6FAOWovZAjU0VukJ0+vIaqxl7
         pTSjqwHSlvgv+Q8pc7w44uHmoKSYHnSXQ8wL2yJ1WUtfkGfodO+9svKREqFkVFICzAqP
         A556ACxXUfjMP/Apqy90mLgt5Yo+h7gisCeTS+1mg1AHpLIedYlecoLY6jw+IDsYD6l2
         YI2w==
X-Forwarded-Encrypted: i=1; AL+hErHCoMjzCx/hvz5/L3tObdhJaQfqgxqSAq5BpJRHlN377kye76ZFAccqLKlehZ7QETvVLqw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGVvp35jAqXnvjFVgYiGbPekdhyDmFhdU+e64jaYMEZYDgGSmAZ
	yDgcx8NjNcSkKcl1P49aRSduYAdxVd3yvndKz95FsyOs0CuqaV1Wf+w3
X-Gm-Gg: AZFdTZczJtzNOuewZrK1gzCPABfNSdC4h5WfuKqoabCv2pm6PP3VJhOc8jpekUmxO3U
	W083f33zL0PIUiCBD7yliJPlOt7t1En4KFgDr1GZ1KjKUveoS+5btPZhdHQxi7K8O7Kd/HNHQnS
	CEID9arnkc40vZD1VcwEU3McS9rC1COKVB5Xy+ZA/ye82sD6OLlSy86ORB6Xdclo08we7bzv+kb
	mmcTVlKF0MXoCdCgnwealQTWGEDzmrFqFmpfFfY6vO6+A3h6FxyYWDHQeWmJB0MWfvBAaZk+0v+
	TOnQ77ec/XYeM+5ePAShQOR6qcjGpqzf0T6fI0XMZxwlQJM7XVS/ISieRByNi8ZG6IZ/17FJRFI
	sDq+8Kq+9HOyejGS8Dx8ytwQNt2k7XheYC/RoJikQndjWcoerCcsqsPV84b8/5S5dMhVpbH8spl
	wibufceUVvDvf7fHz1X8JWGK/AG71d32EdYpJNlm6poRL/Tx/zCGvzcTEEh4o2NP6M39jlFnp/G
	ifTIz9gPc0KkteeWdeDv43AyxlvgmOjjnzj1z4cgb9n1mi+IyJ8XxTcbsK74GXpKEKIt3XRT2lG
	0IcDZ/oK1D3IrWXUepR0aagyK8/q9hvPesl7yf8OtXchutcgBJHGkA6am6E7OhSRgO4PQvfyppf
	lA9MWMqk2da3Dcqk5ypMddtczHkMb
X-Received: by 2002:a05:600c:c171:b0:4bc:2bfe:978c with SMTP id 5b1f17b1804b1-4bdb258b2a6mr38930335e9.26.1797710421816;
        Sat, 19 Dec 2026 12:00:21 -0800 (PST)
Received: from fedora.router.cpe (mail.yektanet.ir. [81.90.152.2])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5f32ab1sm39951755e9.3.2026.12.19.12.00.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 12:00:21 -0800 (PST)
From: Nima Shirzady <shirzady.1934@gmail.com>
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
	Nima Shirzady <shirzady.1934@gmail.com>
Subject: [PATCH net v2] net/sched: act_mirred: orphan a prefetched socket before redirect
Date: Sat, 19 Dec 2026 23:29:47 +0330
Message-ID: <20261219195947.111145-1-shirzady.1934@gmail.com>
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

act_mirred reinserts the original skb, rather than a clone, when the
redirect action can be reinserted (dont_clone); that path is always at
tc ingress. tcf_mirred_forward() can then queue the original skb past
the current RCU section: dev_queue_xmit() for an egress target, or
netif_receive_skb() for an ingress target, which can defer it (e.g. via
enqueue_to_backlog()). The queued skb, and its sock_pfree() destructor,
can then run after the borrowed socket has been freed, i.e. a
use-after-free.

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
Signed-off-by: Nima Shirzady <shirzady.1934@gmail.com>
---
v2:
 - Use my real name in From and Signed-off-by (Jakub Kicinski).
 - Correct the forwarding path in the comment and commit message: the
   reinsert path is always at tc ingress, so the original skb reaches
   dev_queue_xmit() or netif_receive_skb(), never netif_rx() (that path
   only carries the egress -> ingress clone) (Sashiko AI review).

v1: https://lore.kernel.org/netdev/20261211204225.478672-1-shirzady.1934@gmail.com/

 net/sched/act_mirred.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/net/sched/act_mirred.c b/net/sched/act_mirred.c
index 1c98e4d81e..4795489676 100644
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
@@ -297,6 +298,17 @@ static int tcf_mirred_to_dev(struct sk_buff *skb, struct tcf_mirred *m,
 			goto err_cant_do;
 	}
 
+	/* The reinsert (dont_clone) path is always at tc ingress, and
+	 * forwarding can queue the original skb past the current RCU section:
+	 * dev_queue_xmit() for an egress target, or netif_receive_skb() for an
+	 * ingress target, which can defer it (e.g. enqueue_to_backlog()). A
+	 * socket prefetched via bpf_sk_assign() at ingress may be an
+	 * RCU-borrowed listener held without a refcount, so orphan it before
+	 * forwarding, as skb_do_redirect() does. A clone never carries a socket.
+	 */
+	if (skb_to_send == skb && skb_sk_is_prefetched(skb_to_send))
+		skb_orphan(skb_to_send);
+
 	/* All mirred/redirected skbs should clear previous ct info */
 	nf_reset_ct(skb_to_send);
 	if (want_ingress && !at_ingress) /* drop dst for egress -> ingress */
-- 
2.56.1

