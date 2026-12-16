Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797464419;
	b=fkqFGH5jFTIL8gXSUfIl9Id48hGCXDVuu3nzyEIvP89FKbs1iYEpWgRGsZ0qaXkOkkBD
	 pdBov5NEn7xu+s0mDGBCb5La8i6BQYhg2lLg5zonLUoAnS+2UuRMS8ZZo4lnwlrITEpab
	 jWx0Mq0kzV9JBHHqMDOdhctAFifaqmw6uBsQ/tTIESgunVSZjU88u8e1uWyAeGLH/7k2g
	 wRjV1kiE/v6NdjT7LaVb7erfyefzYJ3Moxcw7GtQO1UfyboDlJk+dn9KN11NRuWGHH7Mq
	 o7IBHEKy382IMRl0Y0+kLR2Z+t5SZSv3NBAnne0/4iCl1dqvzM7YLEPzN9IkTsg8TOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797464419;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5NY3COGz3slk9p0EWDD7JD+tLOkKwhQXc3tgdKQDw3w=;
	b=xLWYMY/EsFIQ20yb44wBQYHA8Qy5FnOyHEAxzlF1CP2983Il0tEyIaNL7gvUTLT1lg7T
	 ErdU5knoBrZtayACpcMQjI92e9eCdr85iPXcq1sX1wlfphmlkGMVttyxbTYpvnCXGsyEd
	 xaLPB/rlN9jXtwUbTJX847amqVI1O2y4uLYBUWB8o2Y7h9J1X+yAIkhgb53kHc13iYrvu
	 P9uZQdvALEDWIV2ofliJ2K0ry1d1jnMMA7gSxCoQNUo0AW+8ZBWL6ORLP2pqnQd3aGK/x
	 ekXBamTaAx0iU3KmjJMzZRAE9KouGtdPxO38bET3nxSdGaM79xcYM/AG6qy6vY1bOBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cloudflare.com;
	spf=pass smtp.mailfrom=cloudflare.com;
	dkim=pass header.d=cloudflare.com header.i=@cloudflare.com header.a=rsa-sha256 header.s=google09082023 header.b=Mb6KPFq5;
	arc=none smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 293C6606A320
	for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 23:40:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 293C6606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cloudflare.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cloudflare.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cloudflare.com header.i=@cloudflare.com header.a=rsa-sha256 header.s=google09082023 header.b=Mb6KPFq5
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6bab377105dso127125a12.1
        for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 15:40:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cloudflare.com; s=google09082023; t=1797464417; x=1798069217; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5NY3COGz3slk9p0EWDD7JD+tLOkKwhQXc3tgdKQDw3w=;
        b=Mb6KPFq5eoiHn/TMK/1fpwj0qK8R8UQfENtWmQkNrtl4jvQSCO9IOYHkVlTYoRpJa7
         zaaJbqU2rPhh66IlR/WYjEAMKeUDFWE+UgvcIIBaBhiCLmUJlMr93d/sqLPbkzgDh1EH
         UUDHi/Lca+NdoRVh8Y6mkCsWI5atN5/63TKXKILU2N2L7cC7WWaCzsyl6Lx4hec8kkUc
         rYO1/Ck6CYaeBQZ96Rf15Ct3e1DGM6JJesyrYIVHdv1x6LDevqTebFISKgq6BkSpX517
         Vi1g00RBaw2TChK1yQEhn8T1K0lfISLAXYgHpwo+uQDYozEMVAqx0QOQECW0iU0aDpDY
         URoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797464417; x=1798069217;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5NY3COGz3slk9p0EWDD7JD+tLOkKwhQXc3tgdKQDw3w=;
        b=HIbl9qSTOIPjQMLfvtmrVw6dBjmACvk3yBX3xSQlVSyEcr719G4bKtCNXuxAsCI49V
         mGbnYEMSn5COWtv/rM5mvdNOcqu0AYWTNrVV5NXw/9hvCmjeCn1NTJUm+tul+7yEMDN2
         psFPLXBsJQWZr7ldR2Phu69SLtY+tZU3MTaN5wyUBkZDlRrz3lRgbqYswO3Ml+76EXhP
         sh6NoXK/6bbYLV/cUT85VIquLUwTbcQiMzXVpCFUSvAAC7bdN2CxdNHhvTqAx75PvPNq
         x2NHImG5I4cLGthrZCqG5sSG9KVCkvndc3KFXe97Et/lLIpqRVd7jnKQZ3N12Jq+Ih2i
         PVSA==
X-Forwarded-Encrypted: i=1; AL+hErGx08XiAhlJ22rEEf0UgaN5Fon39CwnirnhD0uDZZW7i/qEzYc3E8jZyaR5FMpL2jCqTSQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHQW+vyqQbQDmkC4LqD+zT0XNcpdqqVcbey2uNHmo/uKOT4bEWO
	kLZby0V4bPlcjWwp30dJ4Z/JZXf8ZX56dphO/9USnOkb9myfo6bA+MQXzRgw7K0OF/g=
X-Gm-Gg: AZFdTZczaVmGQrl4LKcGIla6NFHU2E6WM1Jo2Izc4CenijJhbno9WJDK3MEjFrZJesp
	Tgpkj0g9cxvXHuf27oFlM8IBKwfhfdWobJ5MF1f1OQknSQ2YpW0STHMpg3+gAB9KL75ZZhoPsqm
	pfAM1eaJx+ed3M9gnKcgG+yrBEFtvYdtIp4UmNSFjBSIbS7MT6rXtSnsC1ZkTo7MSk9r4iz+egi
	lxsQHgcj5tpxVs2OpF1y5nMoYH9Jkmx+Gklsi/MvVgaTDrbBGye+DSdevghNLqBLS8PZMakhKjU
	78b7jbrobn2cHWzHH39md7QNpsuDarzUNOFuqlaCEcVxIL3aWkaNo6d0uA6ya+pVe8eoHAoLPL2
	NssYg5T/pZ75mhIe53tEJefYjd5aq6QNcrfRF4EsqMDCaz8wJ+4jVN9QMbNH5s7YX9yxWjVYEcc
	b0lbA+jHbG0clwS7RYd6bc6I78PYH339GuIe450Tf2xJoqBW9BTFI0i0rZNY/KDkiEGq9olNV5m
	oqtWQ1ePbmDIGUATJVwgF3ZXvtY9fjyfiGPKa1tKwdNt4jcVwzRSx2iD/QzbyfGyHngUUQHdfHM
	OOos9UpSS4jzHEDoDwRf7HHy0rh42C76+WTChfkINpPP9Invz2Ns5tyYUlPqnRMtW7HI
X-Received: by 2002:a05:6402:270a:b0:6bb:d5d7:8c50 with SMTP id 4fb4d7f45d1cf-6cb35866284mr68299a12.7.1797464417594;
        Wed, 16 Dec 2026 15:40:17 -0800 (PST)
Received: from L9JK9NPFH9 ([2a09:bac6:37ad:1e5a::306:a])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805b28675sm2215923a12.20.2026.12.16.15.40.14
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 16 Dec 2026 15:40:17 -0800 (PST)
From: Tianyi Gao <tianyi@cloudflare.com>
To: netdev@vger.kernel.org,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Eric Dumazet <edumazet@kernel.org>,
	Willem de Bruijn <willemb@google.com>
Cc: "David S. Miller" <davem@davemloft.net>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Simon Horman <horms@kernel.org>,
	Josef Bacik <josef@toxicpanda.com>,
	Shuah Khan <shuah@kernel.org>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	John Fastabend <john.fastabend@gmail.com>,
	Stanislav Fomichev <sdf@fomichev.me>,
	bpf@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	=?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@redhat.com>,
	Slawomir Stepien <sst@poczta.fm>,
	Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
	Ilias Apalodimas <ilias.apalodimas@linaro.org>,
	Jakub Sitnicki <jakub@cloudflare.com>,
	kernel-team@cloudflare.com,
	Tianyi Gao <tianyi.gao@linux.dev>,
	Tianyi Gao <tianyi@cloudflare.com>
Subject: [RFC PATCH net-next 1/4] net: keep skb_shared_info aligned in skb_pp_cow_data()
Date: Wed, 16 Dec 2026 23:40:05 +0000
Message-ID: <b40aa9b7afa24b6aeadf1dedd2db890aabac7ea7.1797463846.git.tianyi@cloudflare.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <cover.1797463846.git.tianyi@cloudflare.com>
References: <cover.1797463846.git.tianyi@cloudflare.com>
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

napi_build_skb() puts skb_shared_info at the end of the buffer, so it
sits at data + truesize minus the aligned size of skb_shared_info. The
buffer from page_pool starts aligned, so skb_shared_info is aligned
only if truesize is a multiple of SMP_CACHE_BYTES.

skb_pp_cow_data() sets truesize to SKB_HEAD_ALIGN(size) + headroom.
page_pool aligns the start of each fragment, but not its truesize. So
truesize is a multiple of SMP_CACHE_BYTES only if headroom is one. All
callers pass XDP_PACKET_HEADROOM, which is a multiple of
SMP_CACHE_BYTES, so skb_shared_info is aligned today.

A following veth patch passes the headroom that an XDP program left.
After bpf_xdp_adjust_head(ctx, -14), this headroom is 242 bytes, and
skb_shared_info is no longer aligned.

Align size + headroom together instead. For XDP_PACKET_HEADROOM, the
truesize does not change. The truesize also stays within PAGE_SIZE,
because max_head_size already keeps size + headroom within
SKB_WITH_OVERHEAD(PAGE_SIZE), which is a multiple of SMP_CACHE_BYTES.

Signed-off-by: Tianyi Gao <tianyi@cloudflare.com>
---
 net/core/skbuff.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/core/skbuff.c b/net/core/skbuff.c
index 07405863676a..0f54e2b6066f 100644
--- a/net/core/skbuff.c
+++ b/net/core/skbuff.c
@@ -975,7 +975,7 @@ int skb_pp_cow_data(struct page_pool *pool, struct sk_buff **pskb,
 		return -ENOMEM;
 
 	size = min_t(u32, skb->len, max_head_size);
-	truesize = SKB_HEAD_ALIGN(size) + headroom;
+	truesize = SKB_HEAD_ALIGN(size + headroom);
 	data = page_pool_dev_alloc_va(pool, &truesize);
 	if (!data)
 		return -ENOMEM;
-- 
2.56.0

