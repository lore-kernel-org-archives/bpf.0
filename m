Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796928764;
	b=Ah9C4IqjxquuoSAlGe5NJIfteoAP6ZiolrNogPjX6SSqwPNV2BZdjtdSXhQopYs6Zwd/
	 2wnkBe4scB06u4IjvzPDhHLpZ9hxI6rdGgRSBiTlpI8YNjAiQwHi7LCwCn2fyADjrZlHW
	 wzA8ktnMD5jnzRiA9cszhysNFWeU44dSLMayC3Yjku2k9kkr1mXui24fBHnOmJgvHLZSm
	 DHywbPR1r61KWQerhYDwKbOlucA/kMF3DsMytzweLAUFwGh4soLcSAlzlrfAbku29T/hv
	 m8kXvwucmhW0VHtgu5em5EuDk42YX91y1e08AawxoKNujVOHSj3c3bxnAPxDNUvSYdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796928764;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=2AFZXWnOOx9s514BDo9DvE+6VuXcPapPNYJD2Un9lHA=;
	b=KWUVQp+GW/c8FhcTZljD2R01oRvTSw87TDjB1kwehSwLw9GJy8KZB18Po9ONl8vIklwu
	 rfRYAa0M7VkqV56NB+Btgg5soxDHgmN7/5U/doTPeBrCmfUsvXsoG4O7siTyv5kJsnh6A
	 nwlbD1I48fpHqu5gRf+GBEl3Gu8uMBQISjuCbcmW2JN2TjGA25YnzfIBFpkuGbGF1GUqO
	 IyTe84vkfCvIifg00PyjmciTsvcd1qO4pmNSnrfRbnRGchnAyUdCW8QEaAdCrRbX8iA+1
	 LDohC6iPprBT0sgv2FTcQzS4sPRKPjNkythAbVcHJ8kG4mKQMiNS1S/98bzzJo0k8Sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cloudflare.com;
	spf=pass smtp.mailfrom=cloudflare.com;
	dkim=pass header.d=cloudflare.com header.i=@cloudflare.com header.a=rsa-sha256 header.s=google09082023 header.b=HarjGNyv;
	arc=none smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4962F606A31A
	for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 18:52:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4962F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cloudflare.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cloudflare.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cloudflare.com header.i=@cloudflare.com header.a=rsa-sha256 header.s=google09082023 header.b=HarjGNyv
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c5588e01920so225363666b.0
        for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 10:52:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cloudflare.com; s=google09082023; t=1796928763; x=1797533563; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2AFZXWnOOx9s514BDo9DvE+6VuXcPapPNYJD2Un9lHA=;
        b=HarjGNyvxWmN7imkuv3I8ujVsubUEjwKEGUIFvBgp5s1Ybkg09Se5SYUI7+Fkt5l3j
         RVliF4tdmEAlDMazEHHAl3pPpjbS78EKPrlZCAL8oLZlVyXWKRzsGMvx3rheYbsibOJO
         ktqffjn5g3bePux8kFFrMC6Om3tZrmmGhmuJLKo/pV6MwSAobKTa02LwMUe3bDh9EwBg
         r8WWH2GIcdLQEwD3gzY8GgO6hZp3dn1858/SWCl4kIZzy4FH6Fo1uh7CkBluWJI/PWah
         GdWUlxEXrU6mDVpw7G/1HeqzpRP02ORSi2DMbLScE9CsQod4I79LyGGlS75d/OhQ8nrm
         UDEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796928763; x=1797533563;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2AFZXWnOOx9s514BDo9DvE+6VuXcPapPNYJD2Un9lHA=;
        b=h0FNsWt/CLdqNtVc98qEeoF5RSWHosZHS2amhtawjpzdpIYlj032N6cWRNW/+YFfFE
         eDI73TXfzpyJJt9G0ABOaidOUBp/kiOuq9ewbpyz2rrjI92w242SkbPhCYkei0/S/w3Y
         emmlmOP55/44DCVtyAgAxjoDtUC0WUEjsELy+W6jUsi7fz2BoMo+PEukWrmV/t58HxIT
         aEZFgvF4MmXdvRPysNqrYgCHuKReUWdOdjgCvjLUEeCTcI+n1VPi2K7Xg4WjVOP79P+T
         e424Nn7GWLQn+2EUAO7aqjhw3PQKiBV2X9MOPIncYSdVcuj0l/1d4jk3jSUH3phdw2NR
         u70w==
X-Forwarded-Encrypted: i=1; AL+hErFwcSrTynUX0QdI5QpK+X/Lo8i2qB/d+R8VXJpO4M7BNyiVZyHcl+YQh2bvxAX5lag+SAo=@vger.kernel.org
X-Gm-Message-State: APuU4Z+kWNEsABtkYjDtkflzGYPtxbMektILKwjFI2xrodCrxO7QL70o
	TfldJKzS+sPiBOXJ/RDu63joJ6IT3eRgfWrtcc/WG+RJ12ReoCIRqPVlZPMbmkbyp+c=
X-Gm-Gg: AZFdTZeAnDir+kYEudBlt2+BCxzs3FKTOk72J4Tu/sN+5V9ChxwShxgl2021ipUMgsV
	h2XiKEM5enKHmrTWu9UTe9rejmACiYgkYAiGEe2W5Zf/y4I9o5RVYSCH49o1BQJlDeLatmE/wf1
	RSHF++jizx1+tMX24jr5B1ireltkt6mgZj6D2RUE+UBMJtz2KZmMKxJrcMiG4iyH1OJhvX8jPNk
	0j2Vz4PcmrE525sFwYR9lIbFZLVt5PYbPQJboLq2911frKETFOZI0vrGVIEr4mWodxXaXH/nI1d
	M8SnZYv+9tnhBGnN6rz+k9YyISvJijmXt4P9LXjk9fwjOUCJKahmeVI1lF/+q1jexGErjXR5ktg
	c3n9iCG7F//uJ54/Q+vG1eSqJljyMgN7J1lQi+wtE4WB6LBukHdXfONjRs7WLFeNwtIFjsNL7QJ
	XoRn4WYkPeqpxlsHRQpZj+UW1R2c/GgwjZyDguXdMmnav3WwLSjIP+sHrY7o0hGOzTLqOtq5buA
	rKxYCunbOwHd8xQxwiaWCljzW6gVzESCerEkk+lFfawH6/pOfso6w0GgKKnBpBUpGQB7u3fZ0pa
	1wus3sXVOAPkkSKxQoszFrgVCwevKfgze9r3S+OPq+WHeUY=
X-Received: by 2002:a17:907:c09:b0:c55:6402:456d with SMTP id a640c23a62f3a-c55d117d5f1mr8693666b.20.1796928762661;
        Thu, 10 Dec 2026 10:52:42 -0800 (PST)
Received: from L9JK9NPFH9 ([2a09:bac6:37ad:1e5a::306:b])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d096f0b8sm5239566b.38.2026.12.10.10.52.41
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 10 Dec 2026 10:52:42 -0800 (PST)
From: Tianyi Gao <tianyi@cloudflare.com>
To: netdev@vger.kernel.org
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	John Fastabend <john.fastabend@gmail.com>,
	Stanislav Fomichev <sdf@fomichev.me>,
	bpf@vger.kernel.org,
	Naman Gulati <namangulati@google.com>,
	kernel-team@cloudflare.com,
	tianyi.gao@linux.dev,
	Tianyi Gao <tianyi@cloudflare.com>,
	Sashiko <sashiko-bot@kernel.org>
Subject: [PATCH net] veth: wait for in-flight XDP before unregistering rxq with GRO on
Date: Thu, 10 Dec 2026 18:52:39 +0000
Message-ID: <20261210185239.38424-1-tianyi@cloudflare.com>
X-Mailer: git-send-email 2.56.0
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

veth_disable_xdp() clears rq->xdp_prog and then calls
xdp_rxq_info_unreg(), which sets rxq->dev to NULL. RCU requires a grace
period between the two steps. A NAPI poll may have loaded the old
program before it was cleared, and the program still uses rxq->dev. With
GRO off or the device down, veth_napi_del() calls synchronize_net() in
between.

But when GRO is on and the device is up, veth_disable_xdp() skips
veth_napi_del(), so nothing waits for a grace period. Then a program
that reads ctx->ingress_ifindex, or calls a helper that uses rxq->dev
such as bpf_fib_lookup(), dereferences a NULL pointer.

Call synchronize_net() in that case too.

Fixes: d3256efd8e8b ("veth: allow enabling NAPI even without XDP")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/all/sashiko-outbox-206173@kernel.org/
Link: https://lore.kernel.org/all/20260917185814.0f944e78@kernel.org/
Signed-off-by: Tianyi Gao <tianyi@cloudflare.com>
---
Sashiko reported this in [1], Jakub pointed out the same race in [2],
and I also mentioned it in [3].

I reproduced the race with pktgen flooding one end of a veth pair while
an XDP program was attached and detached on the other end 3000 times.
The program reads rxq->dev through bpf_cast_to_kern_ctx() and counts the
NULLs. It saw rxq->dev == NULL in 83 of 23.8 million runs without this
patch, and in none of 12.5 million runs with it. Tested on net at
08d0d57c8b4e in an arm64 VM.

On net at d7f2d9b6c7d0, which has the same veth.c, and on 6.12 and 6.18,
a program that reads ctx->ingress_ifindex crashes the kernel with a NULL
pointer dereference. With this patch, the same test runs without a
crash.

There is no selftest, as hitting the race needs a packet flood.

Naman Gulati's pending patch [4] changes the same veth_gro_requested()
check. The two patches apply in either order with git am -3. With [4]
alone, the test above still saw rxq->dev == NULL in 406 of 10.8 million
runs.

In net-next, commit 774a5a756d20 ("veth: refactor NAPI enable paths")
removed the last argument of the veth_disable_xdp_range() call after
that check, so this patch does not apply there as is. git am -3 and the
merge of net into net-next resolve it.

[1] https://lore.kernel.org/all/sashiko-outbox-206173@kernel.org/
[2] https://lore.kernel.org/all/20260917185814.0f944e78@kernel.org/
[3] https://lore.kernel.org/all/20261105143356.17062-1-tianyi@cloudflare.com/
[4] https://lore.kernel.org/all/20261210010619.2951903-1-namangulati@google.com/

 drivers/net/veth.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/net/veth.c b/drivers/net/veth.c
index faa837acea7b..e9227315ad9f 100644
--- a/drivers/net/veth.c
+++ b/drivers/net/veth.c
@@ -1226,6 +1226,8 @@ static void veth_disable_xdp(struct net_device *dev)
 
 	if (!netif_running(dev) || !veth_gro_requested(dev))
 		veth_napi_del(dev);
+	else
+		synchronize_net();
 
 	veth_disable_xdp_range(dev, 0, dev->real_num_rx_queues, false);
 }

base-commit: 08d0d57c8b4e3bb880f959d2ef94c67d4cce8a40
-- 
2.56.0

