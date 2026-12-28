Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798445406;
	b=SW0l9ADHeSk+YD0ibdprm/tN77zS7+2aUTM2qAJUs/nJPfdqyf04R9PMqhWb7gPTf6IB
	 7KqDGo2cFPVqPOYQQSCUI4E8Sq+DpGNtJ2ME1uA8Qx87pjnN+qiwfRp+ITODB6apRvhVt
	 fpMCVxYZajGh/GplFOPMsr4t0Qc4d9TWZnRtvVxk+/BcanReQGFncpMdYfzRVq9c+Bnb9
	 pC3/44nkpdM9MNJiKPgp8TLKLFTeiv7tXAgECMVMHPrCzSVOkSuAnQlzgGRKnMXP1nOqt
	 /MOVhs44+ffrGLpbo5RdIO5+pB0MsaQsYZttKV6mKMJFRZnZmaTCBk9deC0uamLqf2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798445406;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IAnGGlaozPQvUGHJQlK7PjGKUsyNL57WYLwTk4O35Dg=;
	b=HvIFGOqXIceJd/JF8Yh0U/0lpATV7RI5kgk0TxOjdmpWSei+3OnFWEv06zobPq3OxFZj
	 9MTJ9KX4lZpT0ckdF4jGTwniveZkK2A7E8w8zmcCVJtqqfUI0qnGHDCOI6AoqhcAUyMzo
	 xCxQPu4QY2Knjo44oHO9GS0oBJ1mjvaHrGC5Jf9tIrOkIYvUXjWQXm9c8FftV7gtMyA0u
	 L7szATZrWJgxr1/mncRcZMMJsMX1sPMj0h7i4/7SJ2QYm1WvlikZ4W26l07as5q2j6ZHY
	 qrsj590I4aEdVXmK2Jbll7qVu/WvI3jQG58Yq/yMN7QhGcgW3MtvR11O85KkQQH5nkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rgwzX0Lw;
	arc=none smtp.remote-ip=74.125.227.198
Received: from mail-pi2-f6.google.com (mail-pi2-f6.google.com [74.125.227.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08137606A683
	for <bpf@vger.kernel.org>; Mon, 28 Dec 2026 08:10:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08137606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rgwzX0Lw
Received: by mail-pi2-f6.google.com with SMTP id 41be03b00d2f7-ce3c846dcccso1362476a12.0
        for <bpf@vger.kernel.org>; Mon, 28 Dec 2026 00:10:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798445405; x=1799050205; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IAnGGlaozPQvUGHJQlK7PjGKUsyNL57WYLwTk4O35Dg=;
        b=rgwzX0LwQQCvCkSJIgqML+prgvdWjApBV1Dt7etY8BJ2nqnhsXps58NIJfHwrHphuK
         eeW5j6U6VwaWcX6D9o9rxXKOxy0/fW2qxXLK/rHEfNvamW/PV1Bqnn2EhJENdslLRvn4
         HSg7WO1AFopNsBzM4A6PLtENnYNYsXj85UvXZH2WgNj20YOfVTpNXzIxudoPYVEKrF9O
         7yBCpHhc1eqSTkhObOlczgxcoDvbKxd6gmbBP9MoXs0cYQQYR9/jsx4k9IsRbsC+DHB/
         stnq0CfdVLucewxoNwos/KB6ppWx69PKrlpwJjBlsIJWsa/n1ftfA8ufK46/CDDn/8xx
         I5Sw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798445405; x=1799050205;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IAnGGlaozPQvUGHJQlK7PjGKUsyNL57WYLwTk4O35Dg=;
        b=upYMmHhB4Y9OViTlzeBnj25kKeUWx3w2ZHJl2iTxux7hjj0l51h5SoY5JlxN7Q4gah
         5MZAUHzR0xBGYFY7n/7j4hDAnOlI+6ACnQ3ctwJjPfA4xpSeoV646rZX+kaCwAankXu7
         AshHFx7kOMKgl2Cy8o+cUVkbFnDb7DKw33soI9SScAEjfaVNwa+aGgJZalmK7ahZxKDY
         9eD2SlORoH6FGqmY/Lk1AO/LkfXXeDhZCP0GLacA+gtoTqSyDpDlpsUghXfu4zClb9Ur
         ZhwOT3y5PAi05BNdLHJMY1tqbz8lyHUBxqOZnZYRhO0DztrLldxSemGIqA0uAEEuYaUC
         NIlw==
X-Forwarded-Encrypted: i=1; AL+hErH/OV86YO5xsDPezK8NgCTOyDkHnhaOqH2u24LjKotRqjXd8utwi3wzcdXeX31epK27uA8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFPQXVTCQNpeni+VSBY9aoLzW0iv4NqiOr9q3Y36tIh1WwvL0Bk
	T5UKvpKpolfnWuai8CSEDeHefId2jaMkQhzNpbWIkKd3VB9LS2KpPTsK
X-Gm-Gg: AZFdTZfDPGCFvWtjg6l8Z+IFXARUUwqT6NqOCv+FkURpnt8LPPjINO7L+2ipY688CCM
	B8H3xPVSQzqS24XhZZpCxDSV1jHM4gFHLRo45eiFnNI8Q4KRtzP0x1wSEmGxTWukZV1wguuMwjc
	afAZAgW0XdFQBWpW8npohOXjBvTsuvWqUR2YHlyFuo9kUPU6Ah449YTCE6SLDJkkapMmQoSST42
	u1MhkDYWbRwJgbdewYYlkfjSWbMhqStIOAZunIPNEJYRLg4mFozFDSBXQrRILCwtv6Es2eZey39
	MQBY3PM2iHVk0+v1qLotya85X1y9N+1cFhUg5fMrBMTy9o8Uneutv/gJYrvtfBw55wxbjXONOE+
	RX4l/gQPgmdN6XG8DRKiPjPf7Ue1dQhiTbl6ZeZ8sGFSARfnYLgrV20gT1U3NJXQvWLHWNCQ5Q5
	FLB6PhBd97eQMriNbInUT65wX+YTsjBxb+2iJaBM/WTBmQ0XVwrWRJDJcRWxr4IAE8CZ53bkJIX
	UnDMyCH/285qh1DNI0Q0Gg1sIfcxbqeMg/lte0uVs4W3SK/exZA3tzRtjLoaKpXiKaJp+eoNaIP
	22OmVeLNAa2PuTLGg1JwBn3ct0HiTlRzUiiBAYYnBv112k3tb31sT+Dt/dCS
X-Received: by 2002:a05:6a00:929f:b0:8e1:4716:937d with SMTP id d2e1a72fcca58-8f274e0254dmr15500425b3a.34.1798445405231;
        Mon, 28 Dec 2026 00:10:05 -0800 (PST)
Received: from amax.cluster.local ([115.233.223.43])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246264551sm19529339b3a.30.2026.12.28.00.09.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 00:10:04 -0800 (PST)
From: l1za0.sec@gmail.com
To: joshwash@google.com,
	hramamurthy@google.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	ast@kernel.org,
	daniel@iogearbox.net,
	hawk@kernel.org,
	john.fastabend@gmail.com,
	sdf@fomichev.me,
	martin.lau@linux.dev,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	song@kernel.org,
	yonghong.song@linux.dev,
	jolsa@kernel.org,
	emil@etsalapatis.com,
	ihor.solodrai@linux.dev
Cc: jordanrhee@google.com,
	nktgrg@google.com,
	maolson@google.com,
	eddiephillips@google.com,
	kees@kernel.org,
	jeroendb@google.com,
	pkaligineedi@google.com,
	willemb@google.com,
	liuhangbin@gmail.com,
	toke@redhat.com,
	horms@kernel.org,
	netdev@vger.kernel.org,
	bpf@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Haocheng Yu <l1za0.sec@gmail.com>,
	Yihe Zhang <l1zao@zju.edu.cn>,
	stable@vger.kernel.org
Subject: [PATCH v2 1/3] gve: free XSK buffer when DQO redirect fails
Date: Mon, 28 Dec 2026 16:09:24 +0800
Message-Id: <20261228080926.1415359-2-l1za0.sec@gmail.com>
X-Mailer: git-send-email 2.30.2
In-Reply-To: <20261228080926.1415359-1-l1za0.sec@gmail.com>
References: <20261228080926.1415359-1-l1za0.sec@gmail.com>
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

From: Haocheng Yu <l1za0.sec@gmail.com>

On a DQO AF_XDP zero-copy queue, gve_xsk_done_dqo() records a failed
xdp_do_redirect() and returns to gve_rx_xsk_dqo(), which only returns
the buffer-state descriptor to the free list. When the core has left
the XSK buffer owned by the driver, the UMEM frame is leaked. This
happens when xdp_convert_buff_to_frame() cannot convert the buffer, and
when an XSKMAP redirect is rejected before the buffer is queued.
Repeated failures can exhaust the receive buffers.

Release the XSK buffer on redirect failure. A failed redirect does not
always leave the buffer with the driver: paths that converted the
buffer, or xsk_rcv_zc() failing because the XSK receive ring is full,
may already have returned it to the pool. xsk_buff_free() is safe in
that case because xp_free() ignores a buffer that is already on the
pool free list.

This change does not cover the page copied by
xdp_convert_zc_to_xdp_frame() for a non-XSKMAP redirect; that copy is
owned by the core and is handled separately.

Reported-by: Yihe Zhang <l1zao@zju.edu.cn>
Fixes: c1fffc5d66a7 ("gve: implement DQO RX datapath and control path for AF_XDP zero-copy")
Cc: stable@vger.kernel.org
Signed-off-by: Haocheng Yu <l1za0.sec@gmail.com>
---
 drivers/net/ethernet/google/gve/gve_rx_dqo.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/google/gve/gve_rx_dqo.c b/drivers/net/ethernet/google/gve/gve_rx_dqo.c
index b4dbfb1ba..349b42d60 100644
--- a/drivers/net/ethernet/google/gve/gve_rx_dqo.c
+++ b/drivers/net/ethernet/google/gve/gve_rx_dqo.c
@@ -687,8 +687,10 @@ static void gve_xsk_done_dqo(struct gve_priv *priv, struct gve_rx_ring *rx,
 			goto err;
 		break;
 	case XDP_REDIRECT:
-		if (unlikely(xdp_do_redirect(priv->dev, xdp, xprog)))
+		if (unlikely(xdp_do_redirect(priv->dev, xdp, xprog))) {
+			xsk_buff_free(xdp);
 			goto err;
+		}
 		break;
 	}
 
-- 
2.51.0

