Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797668455;
	b=Y1PJEeBWNVNuj8IEokv1i16RpdVOxo7WFM93EY68LNVfQkR/MKwBzEk8k5Z5/GxKURgO
	 //lqGjvW6eo+31a6Cdh3mBXOhPF9wIjCQhqdlX7M5otmP+OytgmYL2nej4LsxqNYdRLxU
	 ZQ71rkUTw/3ZBpFI120FhFgk8/0dng91U8JvrOlOWjrmPLN9+3T5AzGPSpvP/7TPJ/Gpr
	 bh028LjzUdro78EGlvlhUQ4fHlfuRnPbaAjYCoFGz7J8F8Ocno5aT3IWgwTBLLMXv4R07
	 515NvZkNK7v9MU+Y79jV5YUR3RpP9jYz1qE4Hd/J/O0u9y5VM+6bYSJZG/efXsRhOeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797668455;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=UsORHcCefcHqD/f1BmeQwNdinJWrkQVHtpQuIJjZmYk=;
	b=N9O0npGkq+QSSWw0TuEpIf2bgTK4a4TJsK3lUQ5/4NRt3N1XgB9ln3yMwQERsHd61TXC
	 81DQpHm+ABiedRIPgObJTj0VKBwAYuxPmHgD8FqCYaFs0DmWimBk/5LN+e1m6Jc2qcQD0
	 ApbnkYzJ5nf5OdgcAEugzPrXuzACnAxN3tkW0qLv6PlDM8yY1QvB+rqJdiVqjGtdyP7Wu
	 L939Nke3q/BiVwCiug33FOLPB45dtb+qSMwca3SdfahYmmN81eDdqJSZDXoLHzkSQ0nf8
	 oSVHUfLY0dxxmRLUYjxqJvHfF8FhkTqsM+7Znoi3ukWbKbLydqHqvyZ44Is6CpNqNdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZlrWUKj5;
	arc=none smtp.remote-ip=74.125.227.138
Received: from mail-pj2-f10.google.com (mail-pj2-f10.google.com [74.125.227.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0352B606A332
	for <bpf@vger.kernel.org>; Sat, 19 Dec 2026 08:20:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0352B606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZlrWUKj5
Received: by mail-pj2-f10.google.com with SMTP id 98e67ed59e1d1-3b9893509f3so870926a91.0
        for <bpf@vger.kernel.org>; Sat, 19 Dec 2026 00:20:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797668454; x=1798273254; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=UsORHcCefcHqD/f1BmeQwNdinJWrkQVHtpQuIJjZmYk=;
        b=ZlrWUKj54FgLgVFNJyDSYvWQbz5fZ//FF8b6CMNSImPb67St9qs7Lj03pyhc/Ln5sc
         ACWwhNHK9PX6FH7ICkVjFHOzrK6ia+0x8CER2BHYM9PecTdwlDVlrcp00ACx7Q35yG7Y
         gjB469cAMgevdWQI7p97oHaHKP7Y/6TA+gD8PGI74kxKHA/5b+EUQars4rUjSB5OzKF4
         4xu5Xg/om9UTLgEPwXVzlQBOW7p4PMYJlwfobWt3qm+WmKspFvOOZWq4jrXOFVad5aGY
         HX8k6v5453E66DnihIdfWsC40vBwSQWUBH9kvzy1YEQI7IMTGGr4EpfLy8ST/OVlQfLB
         C3wQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797668454; x=1798273254;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UsORHcCefcHqD/f1BmeQwNdinJWrkQVHtpQuIJjZmYk=;
        b=bTmOqU0wRlDT9y+NQoNnD5tDUz2XQlDxiaVuiVXTEM1Mig1dbZZSEYxkaVSutpW3Pr
         OdJWtBILGWSBW20tLhult5t4Yeep9BK1JIggSxsn+4qBrN5QzoCPDow+PSMEFoadydx6
         N6laeKpPa1VZGFpNoYjBECI7KNx6Dov6YrSGloJPLEVDQP1sLIrn9gSNarFYlfmeSjKe
         uT5hfPrYpXJltFM0TVCQmH86cBzYs4eDUoVhTnrMmG+ystDnjWq7OMANolZUm+T0d1e0
         6gG/4u9yrx9T5r3gwWx/hltfNCRGz2DqvDuO97lxaqHhqms6XRwbzsi6r8eA/PYNwLom
         Bp0Q==
X-Forwarded-Encrypted: i=1; AL+hErHk2Km5qTT5LMG72NAJri4k+NNJKTbsH/+FpmyAwW261DM4X3Ydf8tX8Al4kQZnymnDJx8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGCt6kkh7xo3NInflDBasDfJzO++RWRHxURczgfTHFm3oA3C0ta
	/TDyaftygKVWugnQms5iR81OH4NHfwt9P++8wVfWsuGfmjj5dzaKOD3a
X-Gm-Gg: AZFdTZfCh9hQHR3SP6o1UPbS+zp6E8yAM2OEWpoMuWAI7VPbR8J5bleKJhpVp/sHwDd
	0VBb4RxJcYneJ4XYMWobJ5pIUTkulmeXgKpE0KPg0bYdTEbFN42DDiR+14SMGznzh1Za2tOGGBT
	jEsjJtd5/SYVPhtXi6j566h6Fi3+0FYt0sJ+Cqnp/W2Ry0+KaX9aTshoBxp/TbTjrorhNY1UUKl
	G3ZeUhqs8JDM6qRZlxQqc6/6lDzmuVUF+quepVUsFIFBEa8tITZ7UmSj37zYSXcuIxe+8niCDUq
	TvIQf0ic31s/ua+dxq/oVnqV+9YP13ZjtEvTJwy3Hu74CzeUAZmMe0eR9BqvbgQ4MKvYTkq+tEn
	/GdruU9eeJyIxNwZERtbSFKGdINGkWm/hiduIWriwVtqlpmmMIMp0JCUhBnkYnFIAbBiZGPRiDJ
	/HRMfEcsYzQl3Ux1kJxTTorZi2aG8LgA/ecnsiPRzLfDsEws0QjliFeZXYmmCFKSGD+0w52TiUs
	WNG/0pZZOhfOwlJIE3W1VMGNpCqnU7irYZjjiOV1qa3bzIdtntQZKrC6MXEixKkRFjpX++KpIb1
	XIYyagwrA2gstFB0SMS/JN54Jk4AzYrHYTzs1vCdu0igMY7fvK5bteo8GLWqNGZ/3QVfRRR4+fh
	qvWIp
X-Received: by 2002:a05:6a20:7490:b0:428:34f8:a58 with SMTP id adf61e73a8af0-42cb3a93921mr1221343637.2.1797668454302;
        Sat, 19 Dec 2026 00:20:54 -0800 (PST)
Received: from amax.cluster.local ([115.233.223.43])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d142a3dsm942042a12.12.2026.12.19.00.20.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 00:20:54 -0800 (PST)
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
	john.fastabend@gmail.com
Cc: sdf@fomichev.me,
	jordanrhee@google.com,
	nktgrg@google.com,
	kees@kernel.org,
	eddiephillips@google.com,
	maolson@google.com,
	jeroendb@google.com,
	willemb@google.com,
	pkaligineedi@google.com,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	bpf@vger.kernel.org,
	Haocheng Yu <l1za0.sec@gmail.com>,
	Yihe Zhang <l1zao@zju.edu.cn>,
	stable@vger.kernel.org
Subject: [PATCH] gve: free XSK buffer when DQO redirect fails
Date: Sat, 19 Dec 2026 16:20:30 +0800
Message-Id: <20261219082030.725312-1-l1za0.sec@gmail.com>
X-Mailer: git-send-email 2.30.2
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

A failed redirect leaves ownership of the XSK buffer with the driver.
Returning only the buffer-state descriptor leaks the UMEM frame and
eventually starves the receive queue. Free the frame on redirect failure.
Keep XDP_TX error handling unchanged because it has separate ownership
and conversion failure cleanup.

Reported-by: Yihe Zhang <l1zao@zju.edu.cn>
Fixes: c1fffc5d66a7 ("gve: implement DQO RX datapath and control path for AF_XDP zero-copy")
Cc: stable@vger.kernel.org
Signed-off-by: Haocheng Yu <l1za0.sec@gmail.com>
---
 drivers/net/ethernet/google/gve/gve_rx_dqo.c |    4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/google/gve/gve_rx_dqo.c b/drivers/net/ethernet/google/gve/gve_rx_dqo.c
--- a/drivers/net/ethernet/google/gve/gve_rx_dqo.c
+++ b/drivers/net/ethernet/google/gve/gve_rx_dqo.c
@@ -687,8 +687,10 @@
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
 

base-commit: 9e74372f2d5d53703018ea93805f0f3315399193
-- 
2.43.0
