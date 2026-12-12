Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797042562;
	b=FVfksgdcNU5FjQx2UsvpwaSnBBdHHY9/KpXlvGuwXc+TBE+BAdcmoLbON2Tlr/XF1NFC
	 QKmIf3qatkGEfj3r14okf1rQ89NaA4beNSfnZ7l3dMBWLN5ngQaUc7oHdWA8xLrPt5xcB
	 3LiTf77Sxhf+WaGAMRm6d70HWZxfXPN78PgZV4L7MSyQBQRccdoIInRD3H7dTUuIKcv53
	 LKwaw/0N4zxk+F4PIXwcu7mYJAJhds7fp1JvEQwPAyJEu1Ni3qGsPL/tWU0RHMgSZ+6Ba
	 QgShlgOpBidbkDIo68mSMnR83kXT9hWhNJAAoF7SScyIYjJstq7fpaBNcnHwE7SycDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797042562;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=Tm09ey57EAEc67bkiszzjHZCbrpOtwgdvakl1mNwZ9U=;
	b=L0sA3uGA+XsczGUpf/C5xB7GYrg7AbU2SWQucpWObQcZ7V6vRUMAkxLze8mVVhl6Jp76
	 sgJ9ndNNjykR5ohkCDkjgDwwpTKd5hHmXFG7CWZb+9yC8EbKxp+yayK+HWqqLZjnLtEzB
	 tcscBKWapXbadi3QDHsVXKKg+ePZWcfRzy1rZkCmQIcoeUvSOLJlHwPTowL5JXYF5fukJ
	 nPsDrnXT6fBIIBpwUb31TtVC4Gq3Ld8UZ3o5zuSJ81JUOX8P0HT6sO0j3t63JAznH1/rk
	 KigMZL5hTxF4BOoKs+XpSlvvmNHfSFlGy1+udP9+TqcZ4Htxd9J6JKzo6RHs7rJRCdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--tavip.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=iOJsEBCf;
	arc=none smtp.remote-ip=209.85.210.198
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BEFD606A695
	for <bpf@vger.kernel.org>; Sat, 12 Dec 2026 02:29:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9BEFD606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--tavip.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=iOJsEBCf
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8e0a705db8dso991136b3a.3
        for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 18:29:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797042561; x=1797647361; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Tm09ey57EAEc67bkiszzjHZCbrpOtwgdvakl1mNwZ9U=;
        b=iOJsEBCfHZkKS4jpHq66vi+rwGIZw86xjAgz5ZIHb9t47eWxfHwLfuLHNXHTDJUKLY
         lT/LtCpd2peW9CL0+8fDYP/3k4lAVWh1lpISpMGKVxsrSaoc/p90LJX2HTwJlTnN24rM
         FdxyvTFFJshtFtLRhL4285R/9tT+aXyk6Hb/OElItwYGng7azMTy377abqfcLgV8EmD4
         u9Hywmrp/FxFYj5fSekB0LADGay4bfwL/bQ+9XO1t1/3qN7Djt5jywtsP6DxuVEJF3I+
         KVR9gk1baR5hdRJoLFckIUHwUrz3eardcoJbt2MsjXMYb/8/Bh7SLUkE9eT2/+Av7yP6
         ZTgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797042561; x=1797647361;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Tm09ey57EAEc67bkiszzjHZCbrpOtwgdvakl1mNwZ9U=;
        b=gGRZ9EpFlWHdC+4AgKcfb6iIIAkwqS9Hi+Rrq1tOTZ4MbT/+RNI6CJ6FcLP8/AUFOI
         ZGfe/rEc8EuIRDpIv7gwBX7vqiE3Aad7gnjAxA6kW8eoFoR++X87iZ7L2E03FD+Uc/Wb
         iJCRF2yNG3/ubgOHT49qmCYypOHUQM00vdfkjuF5x7055sEDAP6eV9tnd94474q7PKu6
         eb3V8gE93el2/8rMa1LyNmHeMSeqItOCbwv5hWQ2iaTNYEoiv2ZEPTZfZ9sG8iTG9B1E
         08q98gxoldq5XQtjspqRutMJ6v9ve7lQf49OAEnxuLrqTRHus4yQH6Uht840prurSpzE
         Z0ag==
X-Forwarded-Encrypted: i=1; AL+hErFHbDWTcKXjkOsq+zynsIya5Z299FGsAgTQpzGpZgCW12SE+lel9yqds/lbJgPmI4xU/DY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFdQeOB+fn11BZnEFXouBS+ICwpN+fPR2XqHIbzQUa6vNVz0s0n
	pujIybxdxfwdsZzY7nUeC4zgSpc3xjvutxUyYE+h2ZDtbJJHvJWaIzLbh6gTbQ5mc/OEuVR0yy+
	ycg==
X-Received: from plkn9.prod.google.com ([2002:a17:902:6a89:b0:2f1:456d:641d])
 (user=tavip job=prod-delivery.src-stubby-dispatcher) by 2002:a17:903:8cc:b0:2e8:422e:19c5
 with SMTP id d9443c01a7336-2f49f55a4a9mr3478585ad.55.1797042560827; Fri, 11
 Dec 2026 18:29:20 -0800 (PST)
Date: Sat, 12 Dec 2026 02:29:12 +0000
In-Reply-To: <cover.1797037761.git.tavip@google.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <cover.1797037761.git.tavip@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <e8ff684b9f20497e40363fd4cdb2bb0c454608a0.1797037761.git.tavip@google.com>
Subject: [PATCH net v4 5/9] ipv4, ipv6: reject unreadable skbs in
 ip_frag_next() and ip6_frag_next()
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

The IPv4 and IPv6 slow-path fragmentation helpers ip_frag_next() and
ip6_frag_next() copy payload bytes into newly allocated fragments with
skb_copy_bits() and call BUG() / BUG_ON() on any non-zero return.

When an unreadable net_iov skb from a devmem or io_uring zcrx RX queue
enters slow-path fragmentation -- for example an unfragmented DF=0
datagram forwarded onto an egress device with a smaller MTU, or a
reassembled datagram whose geometry or cloned state bypasses the
frag_list fast path -- skb_copy_bits() returns -EFAULT and immediately
panics the kernel in softirq.

Check skb_frags_readable(skb) at the start of ip_frag_next() and
ip6_frag_next() before allocating or emitting any fragments, returning
ERR_PTR(-EFAULT). All callers (ip_do_fragment(), ip6_fragment(),
nf_br_ip_fragment(), and br_ip6_fragment()) already check IS_ERR() on
the returned skb and cleanly free the datagram.

This issue was flagged during automated review (Sashiko), reproduced
end-to-end on unmodified net using fbnic_qemu with ncdevmem by
forwarding a DF=0 TCP packet onto a 576-byte MTU egress interface
(kernel BUG at net/ipv4/ip_output.c:725), and verified with the
accompanying net_test KUnit tests.

Fixes: 65249feb6b3d ("net: add support for skbs with unreadable frags")
Signed-off-by: Octavian Purdila <tavip@google.com>
---
 net/ipv4/ip_output.c  | 3 +++
 net/ipv6/ip6_output.c | 3 +++
 2 files changed, 6 insertions(+)

diff --git a/net/ipv4/ip_output.c b/net/ipv4/ip_output.c
index 94a40e7ed534e..b7a3eb80f7d68 100644
--- a/net/ipv4/ip_output.c
+++ b/net/ipv4/ip_output.c
@@ -680,6 +680,9 @@ struct sk_buff *ip_frag_next(struct sk_buff *skb, struct ip_frag_state *state)
 	struct sk_buff *skb2;
 	struct iphdr *iph;
 
+	if (unlikely(!skb_frags_readable(skb)))
+		return ERR_PTR(-EFAULT);
+
 	/* IF: it doesn't fit, use 'mtu' - the data space left */
 	if (len > state->mtu)
 		len = state->mtu;
diff --git a/net/ipv6/ip6_output.c b/net/ipv6/ip6_output.c
index 55aacec894bdc..be2ef5f4d16e8 100644
--- a/net/ipv6/ip6_output.c
+++ b/net/ipv6/ip6_output.c
@@ -818,6 +818,9 @@ struct sk_buff *ip6_frag_next(struct sk_buff *skb, struct ip6_frag_state *state)
 	struct frag_hdr *fh;
 	unsigned int len;
 
+	if (unlikely(!skb_frags_readable(skb)))
+		return ERR_PTR(-EFAULT);
+
 	len = state->left;
 	/* IF: it doesn't fit, use 'mtu' - the data space left */
 	if (len > state->mtu)
-- 
2.56.1.987.g2ec0ab4260-goog

