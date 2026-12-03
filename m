Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796332165;
	b=Ogk9t4tsX2B7nnjbvVQU57oGiQ3mtUpEvf8+W30oHdUqzkGWk6IFrZLCxzDfoEN82DJa
	 025pgJYmwMdmvX4JIxZaQKChx1yI35q/LSR4+gUxanKUcbYFaPp3mGiNd43S0omyKgTVs
	 kRLe2wnGY8C7TgRQ2afE8LvAIhOka6egH0xeJg8PJHdRBB0mBo2dA/5EU13ftRt7AAspN
	 aFbyubvi8ckq013I1yoen1R74QWsx3HukTRM/ob8hdDo6UPUtqkOjXBVGmVHR5dEaIVh6
	 HZormui+LR9KA2Wed/BmoaoyBrnqII0VMuMfr1IJJ04BA3bdd9YduxYDbfxQOQP652w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796332165;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=Yce54bLoCgqDmhEnXJB3/Iiu/x+u7mPGFbhwW8xW5W0=;
	b=zGfHMz9fwXsvol3aNJ9OCC/+0sU1CYUfwywE17B+lOEmxmgNxe7GS4WDygZl7hjHhdyz
	 ughylHAAzjTsDZ/QHwHhf1SfJgy8ebGm9oizJw+mO3yT0ZpPVFr1dQhDH59GVq+NK9gN8
	 gxjpcHfVwYMVxbl0rzIGk0D8XINpOFT9yxUFncn4cuQHL7ty5WegYiQCPWdXmqPdmmdSu
	 JBFamQWXNFI8ETDa2GEixK4VioMJmzcqSvlTooSe0CtYgUHIeqyH+kwo8PJaX7c1Xrj1o
	 OdcWAdchM/oNerxaIZEgEi2phTRtIigI8MhSUumhcZ+0HCBV9crw/wH566kh0UCZ9aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--tavip.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gKHK0yEI;
	arc=none smtp.remote-ip=209.85.160.71
Received: from mail-oa1-f71.google.com (mail-oa1-f71.google.com [209.85.160.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70D41606A69F
	for <bpf@vger.kernel.org>; Thu,  3 Dec 2026 21:09:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70D41606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--tavip.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gKHK0yEI
Received: by mail-oa1-f71.google.com with SMTP id 586e51a60fabf-46dade0d7cdso238642fac.1
        for <bpf@vger.kernel.org>; Thu, 03 Dec 2026 13:09:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796332163; x=1796936963; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Yce54bLoCgqDmhEnXJB3/Iiu/x+u7mPGFbhwW8xW5W0=;
        b=gKHK0yEIF8ez7lzXzO6hrB7oxJrKigJvaYkCEeRBFsGiKPtv/372SQEzF95HV3Utf3
         WPVszjQTTlcLq5x+9463Px/vj4UYXZCNC2LHtf/1Of83vZLBA70iFd27laiaTTrYltN2
         Uphg41EgvJ3kNm410nsBWlWbwCKmq/2/795Ogtso4j8Wvy5JyFhjW/rwwKeT+R7FVL+o
         V2K0RI3pYBw2wcxXYSGcs/EIt20oQ1FdYPIvn1xYTZ9IWCqeoF6Wb7dpXtoIBYHOZPsU
         0UGpzVg+VIRrbhLOJeF09rPRdoOkIqqo5zTIJBi7kYDutuggE9JNGYnfoEmzFAPdNB2c
         j9LA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796332163; x=1796936963;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Yce54bLoCgqDmhEnXJB3/Iiu/x+u7mPGFbhwW8xW5W0=;
        b=W9R/VBgFKrmZ9Gp0X+H2j+yBPbrHcn5s8XgnjVKNCd2F5fUuDwEFsQ/eOLAKPdTeeX
         sX7q950Cw7t24hhCdnmIYafbkOTmLS1MRyi0A8aGDeUsjhJMdE30UDugIN7YIcw3opI/
         RTW3RIj93XzPJL6j0260TiS4pEpiIB/Gbt3bYyXEn9PmwTcra8p/FIzVrt3L6PrKIcz0
         YR6WOrUmHEjH7xlfUI7BxP/uMTDErbKFpXAAjSfKhCgoGsBZJxGsDxzzjiLA9v93owcV
         urDLaejHojwXE9BOrPpmty59BXyE2AclY9GhhuOctt5atjN5jHR5ZDdGp5DvlpJNxvN2
         WECA==
X-Forwarded-Encrypted: i=1; AL+hErHRA6dJqVyc/OLblF6PlW9qjB/hxhZrhwKNEgG+CfP0YLzN64UEjMlOlue2oLwMoxOAErI=@vger.kernel.org
X-Gm-Message-State: APuU4Z+JtzIhITka1Z4OOBCjvhdR9mGUkdL3xxRKIOZloadoDj7M/+Ka
	JSWcY05L4vCc4Huv3eBlHB8XrbEPA2r33edEYC64gjYRxbNmh/A/659cHWB6jbebH6UmSffRJ9B
	3cg==
X-Received: from ilben9-n2.prod.google.com ([2002:a05:6e02:5109:20b0:522:8039:f8b4])
 (user=tavip job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6820:c0cf:20b0:71a:f794:49ab
 with SMTP id 006d021491bc7-71b39538a2bmr29203339eaf.61.1796332163178; Thu, 03
 Dec 2026 13:09:23 -0800 (PST)
Date: Thu,  3 Dec 2026 21:09:12 +0000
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
Message-ID: <808e0a7c2cbb252654d1d55368858b774cf48853.1796329894.git.tavip@google.com>
Subject: [PATCH net 02/10] net: gro: reset unreadable and pp_recycle in napi_reuse_skb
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

Drivers using napi_get_frags() and napi_gro_frags() cache and reuse the
fragmentless head sk_buff on napi->skb whenever incoming fragments merge
into an existing GRO flow. When an unreadable or page_pool-backed skb is
cached and later reused for a normal readable packet (for instance across
queue reconfiguration or shared NAPI instances), leaving skb->unreadable
and skb->pp_recycle set on napi->skb leaks stale state onto subsequent
packets, corrupting readability checks and causing skb_gro_receive() to
refuse GRO merges due to mismatched pp_recycle state.

Reset skb->unreadable and skb->pp_recycle in napi_reuse_skb().

This issue was found by code inspection while developing per-socket
devmem RX and reproduced and verified with the accompanying net_test
KUnit tests.

Fixes: 6a5bcd84e886 ("page_pool: Allow drivers to hint on SKB recycling")
Fixes: 65249feb6b3d ("net: add support for skbs with unreadable frags")
Assisted-by: LLM
Signed-off-by: Octavian Purdila <tavip@google.com>
---
 net/core/gro.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/net/core/gro.c b/net/core/gro.c
index fb730017fd3ba..c1d07bca1b4eb 100644
--- a/net/core/gro.c
+++ b/net/core/gro.c
@@ -697,6 +697,8 @@ static void napi_reuse_skb(struct napi_struct *napi, struct sk_buff *skb)
 
 	skb->encapsulation = 0;
 	skb->ip_summed = CHECKSUM_NONE;
+	skb->unreadable = 0;
+	skb->pp_recycle = 0;
 
 	shinfo = skb_shinfo(skb);
 	shinfo->gso_type = 0;
-- 
2.56.1.915.g69d5ec7298-goog

