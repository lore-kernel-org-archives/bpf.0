Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796785626;
	b=P/Hzk4JKiu4XTPL6AJatGLFsrFQ1V1/Sw51wJHBmsk6inGfY2BTZgpewuqNu7Lo6+vZn
	 aT0AknvzG8qE3CHhXLHf0lQQkSEUS6IJhHT4XPPWCQFyEL+NK8s7JEvjekwkjw2nbIVVX
	 /CDo49+uVSRka9o/U4xxp8MEt0Me93dHmq5CwUkp6CDQNwlBp5nqsg6gNMbWk5xEgfaaK
	 zH+6+Inx8P7Rprxqr9rqYZgpTnH0hjjmt4o6VXLOblrg+ApeU2mpT/sq7TF7JHkKufo7F
	 XAABp3P+DTCRfR30zX8VvQnauAe6KUYP/n6Pu0LXllek3Hc6ttvovBwkLBfYj7Otxyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796785626;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=jT/QrLqSXm2OqYhyzlZN5YWdjGctQIq8ZuSFvfPg15g=;
	b=dGLIeuZGtxGezEpOI4JJqRU8jxZWfWRseOJYwwUs8iNyLVYHn/sDh6JonHpO6sr0DEs4
	 s9zP9M3QwTHZ1BSLWcaoh7mU/th0rnP+PBS9hGclsEcPj1awRH1tA6jH0g6UP6qQYBQUR
	 js7pxl/xFxam9z7uVMmq2NLjko+QNEz8P41CzEniHfyz8SRjfIyQeU+bCDMifJwiD8XTx
	 QXWmglCMmzkaNO9YeWsRTTAs3rPEQTtGnb0N5mJZ1PbvunrY78vgfiCnV0a82E7Tt/tup
	 9ZfB8U6T6If+I4ZweOYExWID2hkDN6bGk9v+SxTPIywRHTVF00tutPUdtPqi8F6iRvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--tavip.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mt6VTX20;
	arc=none smtp.remote-ip=209.85.216.69
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1223B606A32F
	for <bpf@vger.kernel.org>; Wed,  9 Dec 2026 03:07:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1223B606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--tavip.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mt6VTX20
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b5361fb600so395331a91.1
        for <bpf@vger.kernel.org>; Tue, 08 Dec 2026 19:07:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796785625; x=1797390425; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jT/QrLqSXm2OqYhyzlZN5YWdjGctQIq8ZuSFvfPg15g=;
        b=mt6VTX20FHLiu8STsSfhJqBaUCckQYRIzfFgEAfRRLEM5wZEUyG8SwSelF71AzVQQi
         A7qQuNPoqSoMyKnZ2cMWHfgIwrVZW7oE4UmlJaz71uXDHozVr7egID/6R7c+twMWJjig
         5ngyv77SWObei/Igu/IwGXqX39F9rrLo28cIy98/EE8tY6mjd7WeVRs8O9O3u1UJcu4H
         vbNebyy1y5gbElV8C101mQTSpBKjIIo3PLePjx62elFjWs33xzi+asA04HD9ztimlPWE
         8ibSgbx9VIWosYktDzRcqn3DdHQskdBl/O1NXhFXxgVIcfAP34+dco5/jZ2jbqAwVo77
         ElAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796785625; x=1797390425;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jT/QrLqSXm2OqYhyzlZN5YWdjGctQIq8ZuSFvfPg15g=;
        b=daLjiV/HPlGwEGTwJj+sxXBDBsJJR5MUy3OIexSEoh7IBdkUPJ2El4aAqOQ+01Aje8
         kETTBUMkJPHmBk6mPtLHPW8oC9yBT7+7tWkJqFXpiaKGz0is5klTD3+es1Oe8ASZkGiy
         1SfEbqznimxlGMLh3N7yaGmyLLN2QQ6cCUS2wBJRzTJCsjZiu7XDr6iOVsmxJBz0xPtc
         5Y4qXv0CKC9QhrTteEKD10w/w9i4Qp8YLXn0HJrRUubtuqmd7UDlPofDVWgPIbwoiiaf
         XFjk65W/D1Npemuh54q5m3Xey0Ls7sP64iASJwjVhFYlqepE0UKVVEN4BHt7nKtV0Drl
         XdXA==
X-Forwarded-Encrypted: i=1; AL+hErHkPboDlTjlYxORWrYeS6TS8xVr0+rBK86vSueVVFMRzZE5Cl7bBMDvUB6TmES1rlPec9E=@vger.kernel.org
X-Gm-Message-State: AB4q+uEIrU2QoKc8trhm9lrRhyJfnP1mQsGkfCB1vtjhp/0SMW3Gi8rO
	CYeaxERBw9pewyX4vCvAn/YEgGtuJ3bSpiS6NjuUwBqacc151QXJRTt3x9zAV/DrXeqA1mvxpfu
	McA==
X-Received: from pgil7-n2.prod.google.com ([2002:a05:6a02:8587:20b0:ce1:68cc:1a06])
 (user=tavip job=prod-delivery.src-stubby-dispatcher) by 2002:a17:90b:4b83:b0:3b3:b36e:8c40
 with SMTP id 98e67ed59e1d1-3b86f38ca92mr1788162a91.62.1796785625015; Tue, 08
 Dec 2026 19:07:05 -0800 (PST)
Date: Wed,  9 Dec 2026 03:06:56 +0000
In-Reply-To: <cover.1796769075.git.tavip@google.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <cover.1796769075.git.tavip@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <93c980a80fcfc2bbfc445b8551488e3a9a3ea357.1796769075.git.tavip@google.com>
Subject: [PATCH net v3 1/8] net: gro: free skb on napi_frags_skb() header pull failure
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
Signed-off-by: Octavian Purdila <tavip@google.com>
Reviewed-by: Mina Almasry <almasrymina@google.com>
Reviewed-by: Narcisa Vasile <narcisav.kernel@gmail.com>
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
2.56.1.987.g2ec0ab4260-goog

