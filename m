Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796674128;
	b=TwPxTtmPsIcVoO3GrBQ4gYJxTF8OHK/HUaQ73/gBqvGIG8huNEnIfcO6OnKzJhpGNCxL
	 ihLJFhiH3VXFY1GMNwq4kaqhxYhLK04S27a91y6huIq9MB8tf/itwKIGcT+C9T+dgt900
	 otOb/2V5t3N8bgRzwHspJErZzFtjjGMRyaN9vJnkowaMjwPJX8rpdoOB7vElA+r4sUdwY
	 H7LmV1srOVNBS6uacZ454PgvSoC6xATECP1J7dlgMSk117J/Jp4piHGzQz6Vq5f0S2GRA
	 ecYHaremKV6YbkbEWCroShXLRLm4ywfGNDMBox6Ges9TOvxhNr0yBGRzUuSCkDuXkpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796674128;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=zKQAv56T4jJ1XZo5UTxCoUlTsgLsjPu/PhUIpEbb8ik=;
	b=T6lrj92N9knG9iTsAWUUrQlkzDfSvrTpsyuqYedZ+hXp7EHGFn1aEnwPB9MEoNvTyxfT
	 ZG5PC7BaYukjVpyAtIt59HHy9IdvWTMeHXFi3q7pTuHj+3fYE0N/fCYPSjxxHH/2/Rq4E
	 sjcQ6lkr/2ZXa7urvrcMmhcgsZplLfVK1IQLOCc7dO4A/MjlifOPxn6IxtxcN52w94dZz
	 DdgPH5soJTXx5m4cG8JbEIVekk8D1dTJI+OhmyOFGxQXSCrPEzX3yH88SsKHi8R+BKYwq
	 Gum7X4N6J4fGgE6/ah0LsA/g6wD0np1EWouM67G/qEvkN/XwWQrcH6ZWDzxdd77VbIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--tavip.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lUstODLp;
	arc=none smtp.remote-ip=209.85.215.197
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7CA7606A687
	for <bpf@vger.kernel.org>; Mon,  7 Dec 2026 20:08:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7CA7606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--tavip.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lUstODLp
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-ce1405fb451so1087954a12.3
        for <bpf@vger.kernel.org>; Mon, 07 Dec 2026 12:08:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796674127; x=1797278927; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zKQAv56T4jJ1XZo5UTxCoUlTsgLsjPu/PhUIpEbb8ik=;
        b=lUstODLptwPbq/BRlUJSjxadd+m7QMkjqf00p9NpVygbKlAYYMfqpt+fX7LpMk8qVb
         eNjtXxgzhRzPKj0ppOgn2eDkKXaaADt9/kd4gD/NioVE1rJnDPxEHAh8HiNzoYsaa2jg
         /OPsbjPq0x2Dg+yZ184qomwwA/47NFKUEZ5BPsvDVILrmoNq90i/ZNFlxtDXveJ0CaPk
         izQHa8/tLIcaUBmrXWnXiTmG5vLPVq32tI8TeqvIJlr+C4AHaEfdNrWxF1R0KnA9TirA
         XrdRy9jh22KzKgLt1z4RMFpar612ccTbePQEi17IMslw9x+IWC4sCLsbl5XMiFUCugma
         iTzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796674127; x=1797278927;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zKQAv56T4jJ1XZo5UTxCoUlTsgLsjPu/PhUIpEbb8ik=;
        b=V+cx39G/vi0YxTRWK0EEaoUdufkfgpdJK7FoZcL6TnOi3Cx9iRn5F88RgiSv+tYWep
         6SCc4x2KMfcEFftA6owhCdsLAcN3YbqX37ybauYc/dhBL7x3pnCumVuISBvhOff1/JE4
         RH8tS0tUE+8Y7kZpWqFJi3lEJvaN/W3n/j8EIE8L0pZj/tVzkA3P2CIcEkXj6Iak4m6a
         ZLNRkYCA3z1mtrUK0IErX9xkzlC5fpyLzRlCbCzjJ8L6M1UUrJfx7aEBP5+OAyxDTJGX
         S3wl83GJdLmSgD9gnueZKOabilGCq9kNffa3dTP5kw1XsSmX7EPSOmJE94bPmkla+tqp
         InDg==
X-Forwarded-Encrypted: i=1; AL+hErGZroOIl+VxuNEKF/Lt+96CdgrvCljz14DVj2+tzfbhWbjrnKauk2EhlNYDRzoy3z+JZ44=@vger.kernel.org
X-Gm-Message-State: APuU4Z+nv12gHCflbpLhfpYMMw/9XVc3CefYlDqYCqBIQsD/3T1RFJ32
	Szv0wPOxfFatuRYPNRu8jY5yVqzz781z0z/Bth1jFxYCJTqtT12pfZH15gnw+zhPIA9Io40+Eeu
	vWg==
X-Received: from pgcjt10-n2.prod.google.com ([2002:a05:6a02:8b0a:20b0:cd8:baff:81d8])
 (user=tavip job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6a21:7014:b0:3e2:9187:4679
 with SMTP id adf61e73a8af0-4156222394cmr11290927637.53.1796674126870; Mon, 07
 Dec 2026 12:08:46 -0800 (PST)
Date: Mon,  7 Dec 2026 20:08:37 +0000
In-Reply-To: <cover.1796673102.git.tavip@google.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <cover.1796673102.git.tavip@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <76a7f6f628d3deb77380244fc3a4ad7c939c7b0a.1796673102.git.tavip@google.com>
Subject: [PATCH net v2 1/8] net: gro: free skb on napi_frags_skb() header pull failure
From: Octavian Purdila <tavip@google.com>
To: netdev@vger.kernel.org, "David S . Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>
Cc: Mina Almasry <almasrymina@google.com>, Stanislav Fomichev <sdf@fomichev.me>, 
	Kaiyuan Zhang <kaiyuanz@google.com>, David Ahern <dsahern@kernel.org>, 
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

