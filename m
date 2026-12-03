Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796332163;
	b=RZWJ3s1lTqwiUYOrE9NlpcBi3foIM3w+MGfGf2Pb5HF1cD3FnPrLGRf+A3fbVz5hjEUr
	 LDaAeqbxoGRXfBomQxBAq97r1QQat2a1NxgvZbSZ0zk7Bbgf8y8DjqH8cws+XbNCFyMGB
	 sWf4EpumQ4kCJMq2a+26DO6JOuFFzng6Lmssm/wwVdZZcAxzoi0kFR/HgRN276+BjaRlA
	 oQCIt4uvCC4xpie2MaOnjjKuLLa88U/JlO/Iluj6efvhI5AX4cv0q13m8bhlxXV60Puit
	 +otCePK8LF6255QXaEMdGeToLIoRvJrAHCEUIpkHBkoxBWzHpPoltAVqGxgO/i2FJBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796332163;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=0KyHO/V+qRQ/qev3y1LkVDX0gWWFtlEflcI9w1Rfd5I=;
	b=HAJA97IQN5w4pO7+Jt3nVN83dEOQbHgfKZpH2+azEUlCrdHgd99YVjge7cjOvZeNTmsQ
	 fTm+o1/Rrw0eLtk32E622aIuUVi8L7+LK27/ChtI+vJo5svJ9RrvUWRGogkV0ck871Aa3
	 IA+G+79H7Gekbhzs9FgEXesYnWGus2XT1zVmzbT2llokTKvS34uazDnpscjfWkmRUTIHU
	 ZsUsa9jD+1L+9UHcinj2IOOfGdua+6RxbHCRiKFngAmQ0R/HPNzGCumYYzKInksEUnPSk
	 pex3aKR5d46RJ5Nf8Cf/AKdFe6sBVTRSs2qpqv+7uzgoNTGJDNd7h3duJ/D/r/GZRhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--tavip.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CS4AUCk1;
	arc=none smtp.remote-ip=209.85.214.199
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B329606A687
	for <bpf@vger.kernel.org>; Thu,  3 Dec 2026 21:09:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B329606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--tavip.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CS4AUCk1
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f18f603e67so1559465ad.1
        for <bpf@vger.kernel.org>; Thu, 03 Dec 2026 13:09:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796332162; x=1796936962; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0KyHO/V+qRQ/qev3y1LkVDX0gWWFtlEflcI9w1Rfd5I=;
        b=CS4AUCk153zXjQ/0XH6eK/pMLsFLTLgbi1L2FMIMAy2b3O1/HOhGGQchum9vB6SPdz
         TQUqTcFsB4eCNiXKBRu2yx0JmCfKZt6ZbP1RuwcX9omUQoawx6Mt+sdND+JeFSwzkPv0
         753VpOj5n2laWeTWZuQ1n4JUoh+6lLxZr1blbV4FX4NIdSggDfkQvcRDinC0KQS2ISz8
         +ChX6WT4o0x+vmTyq5psyIWpw7JFsIOn4YsAQ/0dnJB6Rryiom3rkusumdhrHvJP1zYR
         lrJ5Xa9fwT/2uWvDIGVGzpvmQ9UBC7W97f0Z2Nw1NO6gGXmxUKGGF9p3f0E3NFYKFR7Q
         bnSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796332162; x=1796936962;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0KyHO/V+qRQ/qev3y1LkVDX0gWWFtlEflcI9w1Rfd5I=;
        b=Xg03Upuu+dseGpJFt/sjQ3CDOjQnW2/XOCZDzhQzdWhy4apPP2tTZqTBocqPjkbBEk
         j+ehx3OxD4Uvfetny2i/RrDAzIYK9gh9pGbqtpzcV5w2cDn9jC8TGqNwvHOxIFM/wCgC
         xDkG6beXCAtLG470hTy2S7jOaGHH9N/8iilJdh6rt/8JjRn50B0FM6kNjI9btT8Ivh6f
         exOflkRe+XBb7D6Wdk/g6IDHXIz5mt8ZymTGbeChb8gFh9xvkrqH3E3k+COjovb8wIdq
         Djs6fjPLxav4H6es8H0f0BVArWcGGuuhvc/cHAblC09SJgZftWbwuXQ6u7mAUtFvOuPr
         B5Vw==
X-Forwarded-Encrypted: i=1; AL+hErGMKL8j9Hjr4KdyxE2AOtjgiji8U6kCN3aGRoWTzIVCkmcGeBZg5HPDw54V12JHn8Rx1hA=@vger.kernel.org
X-Gm-Message-State: APuU4Z+sirHuBtRcBt1OLYaTBjOYLabO2aSzUfNkUh4YJshDT471stm2
	Enbe+biiqXOfNBMX36SKx6NZwjRGWMc+q0jiZcvHVQpm4Ev2+YbwJePaYeAJIdrQ/Q2nuhmHu+G
	jCg==
X-Received: from plpo1.prod.google.com ([2002:a17:903:3e01:b0:2f0:fe7f:9bf5])
 (user=tavip job=prod-delivery.src-stubby-dispatcher) by 2002:a17:903:3c0c:b0:2ef:dc41:8a2d
 with SMTP id d9443c01a7336-2f197079e14mr23981495ad.3.1796332162048; Thu, 03
 Dec 2026 13:09:22 -0800 (PST)
Date: Thu,  3 Dec 2026 21:09:11 +0000
In-Reply-To: <cover.1796329894.git.tavip@google.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <cover.1796329894.git.tavip@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <41de63c5230452217a068a60a554a4d50b6ce616.1796329894.git.tavip@google.com>
Subject: [PATCH net 01/10] net: gro: free skb on napi_frags_skb() header pull failure
From: Octavian Purdila <tavip@google.com>
To: netdev@vger.kernel.org, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, Neal Cardwell <ncardwell@google.com>, 
	Kuniyuki Iwashima <kuniyu@google.com>, David Ahern <dsahern@kernel.org>, Ido Schimmel <idosch@nvidia.com>, 
	John Fastabend <john.fastabend@gmail.com>, Jakub Sitnicki <jakub@cloudflare.com>, 
	Jiayuan Chen <jiayuan.chen@linux.dev>, Sabrina Dubroca <sd@queasysnail.net>, 
	Shuah Khan <shuah@kernel.org>, Mina Almasry <almasrymina@google.com>, 
	Stanislav Fomichev <sdf@fomichev.me>, Kaiyuan Zhang <kaiyuanz@google.com>, 
	Ilias Apalodimas <ilias.apalodimas@linaro.org>, Jesper Dangaard Brouer <hawk@kernel.org>, 
	Matteo Croce <mcroce@microsoft.com>, Herbert Xu <herbert@gondor.apana.org.au>, 
	Edward Cree <ecree.xilinx@gmail.com>, bpf@vger.kernel.org, 
	linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

When skb_gro_header_slow() fails to pull the Ethernet header in
napi_frags_skb() (for instance on an unreadable net_iov fragment without
a linear header, or a short/malformed packet), the skb still has its
attached fragments (nr_frags > 0, data_len > 0). Calling napi_reuse_skb()
on this error path caches the dirty skb back onto napi->skb without
releasing or clearing its fragments, leaking attached fragments and
corrupting length metadata for the next napi_get_frags() call. In
addition, napi_gro_frags() passes the resulting NULL skb straight into
trace_napi_gro_frags_entry() and dev_gro_receive(), dereferencing a NULL
pointer.

Free the skb with kfree_skb() in napi_frags_skb() on header-pull failure
so attached fragments are released cleanly with their original recycling
state intact, and return GRO_CONSUMED in napi_gro_frags() when
napi_frags_skb() returns NULL.

This issue was found by code inspection while developing per-socket
devmem RX and reproduced and verified with the accompanying net_test
KUnit tests.

Fixes: f55720680080 ("gro: Fix page ref count for skbs freed normally")
Fixes: 1d11fa696733 ("net-gro: remove GRO_DROP")
Assisted-by: LLM
Signed-off-by: Octavian Purdila <tavip@google.com>
---
 net/core/gro.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/net/core/gro.c b/net/core/gro.c
index 1241b23d66efa..fb730017fd3ba 100644
--- a/net/core/gro.c
+++ b/net/core/gro.c
@@ -776,7 +776,7 @@ static struct sk_buff *napi_frags_skb(struct napi_struct *napi)
 		if (unlikely(!eth)) {
 			net_warn_ratelimited("%s: dropping impossible skb from %s\n",
 					     __func__, napi->dev->name);
-			napi_reuse_skb(napi, skb);
+			kfree_skb(skb);
 			return NULL;
 		}
 	} else {
@@ -805,6 +805,9 @@ gro_result_t napi_gro_frags(struct napi_struct *napi)
 	gro_result_t ret;
 	struct sk_buff *skb = napi_frags_skb(napi);
 
+	if (unlikely(!skb))
+		return GRO_CONSUMED;
+
 	trace_napi_gro_frags_entry(skb);
 
 	ret = napi_frags_finish(napi, skb, dev_gro_receive(&napi->gro, skb));
-- 
2.56.1.915.g69d5ec7298-goog

