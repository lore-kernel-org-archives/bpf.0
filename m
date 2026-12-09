Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796785627;
	b=Cvbnc2JuAhJ6dCUzrKninIIzgp35XbnHDusO4BHGAEqRfx7uEOl3LWakR6Q5xUXRdpXJ
	 gXJEtugouV+EigChLbLpQtsYhWc35LfjiD5DQKqKp5f3iOOESZ+PTGF30hSBCu/TygAO1
	 xfxBZ2snLNYUOaZ35ifQsZTryptcNTdSZPWERH7h57UWz3ElNpYFPfXQjpnQTV1G9kkQB
	 6/Kv5fGeysiwODIfSmXfYGMKs4NK00Swvg9LA7S01UJnVmGqU2o7WwFCQUYijB0t9fJE2
	 fE1Bqz5H8S/XLhOtPfwadNdCIP7y5OLfVVI3PTvH3ilbHErhmswEwiPQGLS9VTDqc7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796785627;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=0dWlEBYUHU8YutJ2/2RWzothnhck5WWXYg7FvTKOzVU=;
	b=iZDqWQvrfKa2WSl2Z7MBgcfn34GIV59O/53iOcttWsI+du+U6UuSF1dKhlLoj1elIz/a
	 GxSkra4K3d8i++J3XlGcN7BhR6wi/6NDoxRQ+bp9bQTMzp2KEgwPH022iUKWHAdU3JoXv
	 PI+8PBvsivwLLLh+zwe0NWrCya2XtZmFF7iJ9OJETNxPeNsfx8wVzPr6bJcc1oqVCKKKu
	 9EhuEsNdOIiNbzOF87m1hCve1uIXGMe65ChLLBF2p0a2LGCMu8WrxVXRJ9fuBsXGkxj4r
	 P1CkjE3NScKosVkbd11GSHZJdBK8abRwiiyUYlLnZGIoumBGtWMw5SnlfPIJCw4/mjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--tavip.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gAf6L5QH;
	arc=none smtp.remote-ip=209.85.215.199
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5412606A33C
	for <bpf@vger.kernel.org>; Wed,  9 Dec 2026 03:07:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5412606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--tavip.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gAf6L5QH
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-cdd77f53db5so226932a12.2
        for <bpf@vger.kernel.org>; Tue, 08 Dec 2026 19:07:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796785626; x=1797390426; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0dWlEBYUHU8YutJ2/2RWzothnhck5WWXYg7FvTKOzVU=;
        b=gAf6L5QHB1Bjr5CA2M528/aivFzSeepuHddRMGAnpPZyEOe6Z5zdpJKbqJzNuj+dcw
         4G8eLO426BOED1YF9Ug+BI2aCRMpExDns66OOAI9gPV1Clar57bVFWSIESkhHLsLX1CJ
         +Atds/oUjAtBhmu7APqnuxAcQLhVjZY3bzAzjIf+97vyC+cSQxuLrUzJQqOLhHuRVmN/
         wQ8U3QpgST38XTEMQ2niYGXndMrNTLNOj7SGmIyVoxy3iT3TcbtnNRVuaequ45Db/Ebj
         SjPI/b4CtIUZei6TiWFIsVRSCHzl0TMexM6LQwTCgme3+omYESx8B9uAuPgGuQaj+Xqp
         TxwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796785626; x=1797390426;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0dWlEBYUHU8YutJ2/2RWzothnhck5WWXYg7FvTKOzVU=;
        b=thlPRp/7f4U32EbtbXuoYwv/LZ2j5QnP+qTydTwRfSJStfiD6mWRwPZ2fYTm71lFRf
         8QukDob2lQnID6KpqkU1wWrPycUCRF/ls+xA8sA6fzv2JFbYW2qEfkHoecUT9ddSSeDV
         S567zt9w53RuLbeAZux7TuqbbibJwQSEXCsV3kejXAdj5DxgOUCXMPf5x2uCM08NBX4P
         xFWlcepgWyP7bHPI8owQ0fswviQ2d74CwkmZCt1hzSWeJjGQLdetboWlnh4F3uQR/4Rz
         /xUzg9VvnijLY2kAiC0kyvryWmQeFcpt53JaqBMxqTA52CFAVqSGlw/Qj+2BLao/uAnW
         wXvQ==
X-Forwarded-Encrypted: i=1; AL+hErGCpjaP9VODltwU50/BCuDGSxL2Mbu56SjXny78DUZNtSkQFd6DczZo3HFrZELbjRWRAJM=@vger.kernel.org
X-Gm-Message-State: APuU4Z/JO1PJb0uKMWQB0FMRqeunFt6UA4v+m4K6fgM7O2Q6pE83LvUB
	in4WOBHaNF2L67OUf96xbylJN4+BZFusMcyY6NSTt0a34MpuKaxTs4oq8xhr6fhNqGxoRgcbllJ
	jlw==
X-Received: from pgbn13.prod.google.com ([2002:a63:590d:0:b0:cde:bc05:128e])
 (user=tavip job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6a21:a98:b0:3fb:5869:81e9
 with SMTP id adf61e73a8af0-41c5b6cff06mr1568721637.27.1796785625708; Tue, 08
 Dec 2026 19:07:05 -0800 (PST)
Date: Wed,  9 Dec 2026 03:06:57 +0000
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
Message-ID: <cd72ed5131e75918d1c86c6deed85e7bbdf1de2f.1796769075.git.tavip@google.com>
Subject: [PATCH net v3 2/8] net: gro: reset unreadable and pp_recycle in napi_reuse_skb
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

Drivers using napi_get_frags() and napi_gro_frags() cache and reuse the
fragmentless head sk_buff on napi->skb whenever incoming fragments merge
into an existing GRO flow. napi_reuse_skb() resets per-packet metadata
on the cached skb before the next napi_get_frags() call, but does not
clear skb->unreadable or skb->pp_recycle. When an unreadable or
page_pool-backed skb is cached and later reused for a readable or
non-page_pool packet (for instance on a shared NAPI instance or a driver
mixing readable and unreadable descriptors on the same NAPI), leaving
those flags set leaks stale state onto subsequent packets, corrupting
readability checks and causing skb_gro_receive() to refuse GRO merges
due to mismatched flags.

Reset skb->unreadable and skb->pp_recycle in napi_reuse_skb(). Also free
skbs with skb->head_frag set via consume_skb() instead of caching them
on napi->skb: napi_get_frags() always allocates slab-backed heads
(enforced by napi_get_frags_check()), and skb_free_head() only recycles
skb->head into a page_pool when skb->head_frag is set (for instance via
tun IFF_NAPI_FRAGS with generic XDP skb_pp_cow_data()), so rejecting
skb->head_frag protects page_pool-backed linear heads from being freed
through the buddy allocator after clearing pp_recycle without an extra
page_pool lookup.

This issue was found by code inspection while developing per-socket
devmem RX and reproduced and verified with the accompanying net_test
KUnit tests.

Fixes: 6a5bcd84e886 ("page_pool: Allow drivers to hint on SKB recycling")
Fixes: 65249feb6b3d ("net: add support for skbs with unreadable frags")
Signed-off-by: Octavian Purdila <tavip@google.com>
---
 net/core/gro.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/net/core/gro.c b/net/core/gro.c
index fb730017fd3ba..9cbd79e99a61e 100644
--- a/net/core/gro.c
+++ b/net/core/gro.c
@@ -681,7 +681,7 @@ static void napi_reuse_skb(struct napi_struct *napi, struct sk_buff *skb)
 {
 	struct skb_shared_info *shinfo;
 
-	if (unlikely(skb->pfmemalloc)) {
+	if (unlikely(skb->pfmemalloc || skb->head_frag)) {
 		consume_skb(skb);
 		return;
 	}
@@ -697,6 +697,8 @@ static void napi_reuse_skb(struct napi_struct *napi, struct sk_buff *skb)
 
 	skb->encapsulation = 0;
 	skb->ip_summed = CHECKSUM_NONE;
+	skb->unreadable = 0;
+	skb->pp_recycle = 0;
 
 	shinfo = skb_shinfo(skb);
 	shinfo->gso_type = 0;
-- 
2.56.1.987.g2ec0ab4260-goog

