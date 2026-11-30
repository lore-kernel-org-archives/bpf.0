Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796024656;
	b=vYKlgnwAneAfNS8mKdQSWTeWI8ai43Jzdk0St6lvVtoG28uwPan60P3BZ1Tk6lm3tyYe
	 s4zkG/uPNel7St0Ijx7s8mLruUoOGPbq6CSWTP1MJdF5REWrpXhxUSbLKrbhsLrQJONkl
	 0/sABYkPvQhrjiYOgYH1TP0l50bFGB8Hk2OJs83VdAB+XnRU+uyz04GTfJKeJAG3hmTd+
	 FD88zf5dHUaCxpBF1EG9fJqbUlxGFaLVz2KyWqFxB/ezgrOIBVr8cX4d60YQbfMTXy15y
	 kYR0lSpwrFzjXDG4UvwsaHR9EZWY4bUt2yT8fRjuWPdMkFq0MZ4wFdPbc1BvoAtgiRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796024656;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=AGzArNwmKp6sTjxRBAccjpa7hvnacMZ6r03r3PiM6ac=;
	b=sNz2MnC6YvfkKXMHMxQnb09SxqVKL/xY449k8KwtAHRlX+IPAI20cFYg28sDoEfzYvI9
	 rBc/0xS08ShnqZiXsiC0P+QWcuYoGfRj+9qsrlkXIL9ENJNcEb5CG6saoM0zhPV5i8gUC
	 92Iw4QDiE+cWcQ7NvURTNBRrRoFzIUOdujfLUuyThOdgC0qZWcDG6DQoCeKOZHICoDs0W
	 K8RXrdDgTcOEuLOmD4S5oc+82hOs2QaSQW+v9Pxsj/YCs99JEcJsOe1/GEbfRPxpr1NFW
	 bfojMW/Edg9EgTEjYwGwUd2Ih5YyHa3EVBVDomFr/3ev4OPhb4sCDgperoGj7tFTpwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p9tAYMCj;
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70793606A325
	for <bpf@vger.kernel.org>; Mon, 30 Nov 2026 07:44:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70793606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p9tAYMCj
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b09a83d12aso7177671a91.2
        for <bpf@vger.kernel.org>; Sun, 29 Nov 2026 23:44:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796024655; x=1796629455; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=AGzArNwmKp6sTjxRBAccjpa7hvnacMZ6r03r3PiM6ac=;
        b=p9tAYMCjDnYpHQ0tKX4DHt1RM4LRSj2Ze9AOZpa3sk9dIlfNxuBHit9LKjB3JpFwpd
         ffRfzYPkV5xHeNclO0ctnMkMhW4mLPIivHzdfw6N8EwgHsmlzu+IBvMa+jEKUrg4L8Q4
         RIIZASfQ9QqX/zTn2I0zG8X7oGSMtdtg1jePSF3dL4gQRkrPkWrRgEv8dTBVuem8IFqc
         c+YLPZaGdmpjuB864FCWf+ZUwdnj143x78YxYYvmyalUvZlveulkZTrcJblkhQo0gGdD
         WIQm2g7v3GOI1iXsy+wofy7tGNvxpgOA22AF84edKwbjR8+3Z5no04BF32J75JX9SSqF
         1mhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796024655; x=1796629455;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AGzArNwmKp6sTjxRBAccjpa7hvnacMZ6r03r3PiM6ac=;
        b=0KwmXmuLePNWCiUCKTemjcS9PGgpgJM5fTq/wVMrVzM6Iym04gWQFKS7+MrPK6NOnX
         4gS9ZWVcSZ6DM/bDENewsAoD28FLgIFIS4zq+RWZ7NCALFTz8oupopf6Y3UezekwTph4
         1auwnkeNd4YBpgVqjf0p1sqPqnNPwEvcd0R0XKRSoOYK9qQmWXSBvV6ahMzgWzO82bgF
         yjqDPlWuIW/Ibp2JJSDMwg9I373IaV4PslJokrlTC7V2q24TxUAWNjosHewmA3NqIsch
         51bX6P09lQnsmK7KoxVaOVrL2pkQlabPndH6QzVMRQiRLgTkiFLxa55e28YpLv+FGw0c
         08sA==
X-Forwarded-Encrypted: i=1; AL+hErFqIvDFnBGzDb126tvwWnLjPnYGXnH0NakQhsCJCzjj9i+/F/Hsof4rCWHPAVx5ZRVmFYI=@vger.kernel.org
X-Gm-Message-State: APuU4Z8FvDLFKZWc+SHhyLY4zso8h7jZpayBIJZxrVb8XFvSGy1KGGne
	J+cvT1PMIS2VEmH8AeeGc7gC8UexKtawG8XlBUuv705+mBhmgyUkYGZF
X-Gm-Gg: AZFdTZeK5x6+8GPkZmE0fNSxvZz3SXB7VyuFQHJ9H9Y90/YrKa6RYIK/OpW7r+a8RTE
	Ys2e+hq9fDrGupzvOkStz2DU0eSGTMn8Q9A5nmuy27VJqSqZSWDOUOQLf5fJj2lm6dZYa/beLU5
	GNRJ9v7lmt9D17aXnzKuNbgwdD4A3up/hH9K+JmIv8Dj1Xabfj6Ti7xqZ9CL8rL9CYKBlo8xUB1
	FdmYBJiJYnGyCEZrfBvyD+i8+Xxws4Vq2x1g8h9oBunXeqy5ugy+90/1RumHJp5BSlihXUGLLKM
	1YzUvSf8XX8H6YoO025NFoh9PQEYgRKhXeHGbD/M0lEuT/sayLRZ5w3h7Tms8tIWw+z6mk4HOhv
	LQkGeKRQJ6sWCBh6cL96doz8O4xRk+aDXh9l3Mm+ofbB684GQltkfzbmNjhUa9p7CqkaE47yBtY
	ZXfgMM/TT79Bllwty+UKQFMhTggIZTtInnGMw7WvJLDCIgT0Bqu/gnrmu6ZPVuYHEzBbgz401nn
	5/r52KpfRQmo8yaycTMgPcPvlinVS4PIvERmvsxMHKs2dRSTXpYZLykXHduEVB5sYJxDp3lSbYc
	GmhpzjcvDDRR2LmQSTiqzl59yV0qVa8A/ZKV9EsVF0hHAOzORMKbdb647W8Kh/qPB8fUqcjd1+U
	oZRo=
X-Received: by 2002:a17:90a:e70c:b0:3ab:4f1:4f7e with SMTP id 98e67ed59e1d1-3b41c92a182mr34045542a91.28.1796024654721;
        Sun, 29 Nov 2026 23:44:14 -0800 (PST)
Received: from LDYT9Q2G2M ([2a09:bac5:cad0:1caa::2db:4c])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b405d97356sm53139703a91.13.2026.11.29.23.44.10
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 29 Nov 2026 23:44:14 -0800 (PST)
From: Zhiqi Zhang <zhiqizhangg@gmail.com>
To: Ioana Ciornei <ioana.ciornei@nxp.com>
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
	netdev@vger.kernel.org,
	bpf@vger.kernel.org,
	Zhiqi Zhang <zhiqizhangg@gmail.com>
Subject: [PATCH net] net: dpaa2-eth: recycle XDP_TX buffers on partial enqueue
Date: Mon, 30 Nov 2026 15:44:06 +0800
Message-ID: <20261130074406.98151-1-zhiqizhangg@gmail.com>
X-Mailer: git-send-email 2.54.0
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

dpaa2_eth_xdp_flush() clears xdp_fds->num before returning. That
makes the XDP_TX flush path lose the number of descriptors it tried
to enqueue. When enqueue retries stop after only a subset of the batch
has been accepted, dpaa2_eth_xdp_tx_flush() therefore skips its
cleanup loop and leaves the remaining frame buffers unrecycled while
still accounting only the successful descriptors.

Keep the batch length valid until the caller has handled the result.
The XDP_TX path already clears its queue after recycling the failed
descriptors; clear the redirect batch in dpaa2_eth_xdp_xmit() after
updating stats so its behaviour stays unchanged.

Fixes: 74a1c059168b ("dpaa2-eth: add bulking to XDP_TX")
Signed-off-by: Zhiqi Zhang <zhiqizhangg@gmail.com>
---
AI assistance disclosure: I found the bug. Codex modified the code.
I reviewed the change.

Build-tested with ARCH=arm64 allmodconfig object builds.
I did not test on hardware.

 drivers/net/ethernet/freescale/dpaa2/dpaa2-eth.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/freescale/dpaa2/dpaa2-eth.c b/drivers/net/ethernet/freescale/dpaa2/dpaa2-eth.c
index bb3c55d84d..0e50e33cc6 100644
--- a/drivers/net/ethernet/freescale/dpaa2/dpaa2-eth.c
+++ b/drivers/net/ethernet/freescale/dpaa2/dpaa2-eth.c
@@ -355,7 +355,6 @@ static int dpaa2_eth_xdp_flush(struct dpaa2_eth_priv *priv,
 		}
 		total_enqueued += enqueued;
 	}
-	xdp_fds->num = 0;
 
 	return total_enqueued;
 }
@@ -2895,6 +2894,7 @@ static int dpaa2_eth_xdp_xmit(struct net_device *net_dev, int n,
 	percpu_stats->tx_packets += enqueued;
 	for (i = 0; i < enqueued; i++)
 		percpu_stats->tx_bytes += dpaa2_fd_get_len(&fds[i]);
+	xdp_redirect_fds->num = 0;
 
 	return enqueued;
 }

base-commit: 25faec9ce61c01fb45abf812a222c5b43c3cd5c5
-- 
2.54.0 (Apple Git-157)

