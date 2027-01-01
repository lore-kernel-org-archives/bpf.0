Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798832813;
	b=l1WyMg38RX4Y41ooDY8ykDoosQ0GQj8lVv+AG4RczKWg+a054HaneIIIQRhjGXCXbjqq
	 XjbkiMT3zyUg13kuiogiBBcgXPluq7DfglU002414MyXcJgnDY874FAP8mIIsmXgZCw5V
	 VIJzhRQZx3IZYu2pQEClWi1DecMGsn7bXxlY45vy16J80O+weCz9k/7bkzTP+H0vhttza
	 sqX/IuHRoFH8hSY9SSwIeOoFSxYmhmXQ3eb3/4iiKrxt+D4y/yBdU1sx5fWkPTjgbDNKv
	 MUf/2ohSErzB9Cmy/Q3EGYd9p5dRvJ+4nlDJN875D5au0OKjicX+SKIuPlaTmOL8HHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798832813;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cj8RVelNpfzdwQXoWzh34nzNMBGWSf8uJjukmJFqYiM=;
	b=vbjUm8hLR8nBW3aBaC4QuDfQBtCor0WtO0tdtiU4loUbTBUY4vZrNntyoIp1piQrbo1E
	 Mksi3OgEzBDhJcqEESoWbzAZW4tX/78YH6jxZGXWslXFkBAFJtXt+RHmVZpUIKJha9a/n
	 osnYkaHn6idQyX5el+XSUWacufjm5k+kixWUNXvhrC72bEp7zT0EfgLmPCMARsHj6KyhR
	 bzanm9C5Ef1YCSeVHUOm98+DJt5dQAeVRMqA88TUyj9lV0v2Fh6TZFQ0ksR6Mv5+rjcO4
	 N8CP5XXQG5uJBxM+4pzWKEB9wnEbDgv08TMsodSj44pkSJoIIZ2v8xzuak7mq97kzjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="xCS4An//";
	arc=none smtp.remote-ip=209.85.208.169
Received: from mail-lj1-f169.google.com (mail-lj1-f169.google.com [209.85.208.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5A01606A683
	for <bpf@vger.kernel.org>; Fri,  1 Jan 2027 19:46:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5A01606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xCS4An//
Received: by mail-lj1-f169.google.com with SMTP id 38308e7fff4ca-3c4a50a7f89so63689211fa.2
        for <bpf@vger.kernel.org>; Fri, 01 Jan 2027 11:46:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798832811; x=1799437611; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cj8RVelNpfzdwQXoWzh34nzNMBGWSf8uJjukmJFqYiM=;
        b=xCS4An//sjac9bEL3LcCR34k86aeaHJgut9ZGAaSbxVuOY820oGHxjGLkwTpxDGrIP
         h1QJMgHz2jSZqlf6rlhlV3VetM26eRmaPX4SQWMFjaz32aqwuqWcmpozK2LjVi5wRSN7
         c2S0CJ+eu8aoVPiyxKmBhJztpLLXS6i3HR7yLnVqEp8aiN6ixqLozlNJm4S8FdgVX7va
         EuIWe7cf34KPGzvKviyJeXdUtORYwbKQRYCMTiiKRJpGwE+4znn11ll0pdmQtOb4CJx8
         S4AXsdj24VcmKk4DwR/ftidP1juu1CkN+xJaCY7vzuUZmabLUberw85eM26YM0/GslU8
         dl6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798832811; x=1799437611;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cj8RVelNpfzdwQXoWzh34nzNMBGWSf8uJjukmJFqYiM=;
        b=yXTT98ZTgNJMq4V2FHtuWzCpCxbKGcliHhOQWMJ4YnXncz4Er2YPQX+TFB54hBobPe
         uR229CAITdqMKMqBkOVD/rqR/VlQmqFO6Wuo30EAQvKAX+rNi9TcSx483T/5521XaHDy
         ja/0EYDPyZV/mq6lCO8SoUjXc8qHYO0g6LUPHJzkXii8duBZhAcLbCsOjF/JYy8dX70D
         GwLfbh6v2WaY98et8BsssxcMsQWFwqRutesrf84qT/Y9sRZbNbTcbBC6hebTbbXlSxa4
         ux1tnzUrIYFMandcriI/BpiSij3oiys20u0CMfF0u0Y1MDls56dXy+WmIycSf675yCXh
         sMew==
X-Forwarded-Encrypted: i=1; AL+hErFrVVCzD064+Fm8JJBCiaPtwnmbjo6+jdzrpxDGMXlfCS+HE7BXIen/YAclJWd2mhbHhl4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEfQmmSKnfX/1fiKJ+EwWoeR0yCn6Qf78EggFA2QFcjzQFGPo8+
	O6J4zPyPpkzJFNFHEUrxSauqIdLvuJa5WLcdJlFkCd7VZoCVwdBzi+Sw
X-Gm-Gg: AZFdTZeB7mYSWkIC+Z3/K+5W1mI36SOI69TAWZewVp+TphTcvraOpvXnS0Xi7hi0CoZ
	0a5r9T7BV1YDvdelXISj7l2eLERkRU7i/L7s49LXzhQo2Sc4xIe7TAJTzr3SikK4K1waFfGX4+X
	XICGDLh8YL7kZtZi4m/GBdUnVk2qEoy2CWrw0gREegMeGOSp+0IBX9CWBZcdGieEonW1FYXYllD
	7iC+iSrwan5fN+vw9wZpg0Cz9FgSu8ugNseFIklAPLdqfe1pEUTRYdwGJRvsphHa1qhYWp2z/0j
	A3pbsItZ9eGqbIbtcRAj3hqnT9XxVjJXIAi7MHDzbo0YT1jOhjXswmsU4kY+Rtx/qGMebVEjNPP
	EkuYHrGpm89j6ImE/+8uwuf/A+hnbF5bAMm6N2bhTdDLHHDCdfD+0MfxjEfbR2tRE9heTaz2dSf
	a44rGeu2K1AT6Zw4+Df9kUHpHPUTvKBrJiVwen7/hKdEbCYaiJqcjgfklnC+WAufSn2OvnGZDTp
	EMAcvteerU+rjpxijoWXzjquoDLsPjyX/rjvg80EXsSQ+rqu6y8pqXz4JrRr8cmgFrlF8TgjKRz
	AaWDbYAGtxZWsTabf14y7SSH2XJKtSBmVBzpbQlkDG5ljShHJ6thvSo5qNt7bU2prUIaafaxHl/
	qO3KBSEiUstAWW0V2H0z6ab+BhUD78BOpn5KUQwCRkBAVuoBngLUOfCkIbdF/RidiY98=
X-Received: by 2002:ac2:51d6:0:b0:5c5:7a60:92ae with SMTP id 2adb3069b0e04-5c5a3d2fc3fmr6467953e87.43.1798832810846;
        Fri, 01 Jan 2027 11:46:50 -0800 (PST)
Received: from laptop.tail250202.ts.net ([2a03:ec00:b98a:f004:775e:56ca:ded0:5997])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c7785fcf61sm634446e87.56.2027.01.01.11.46.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 11:46:49 -0800 (PST)
From: Janis Edvarts Lacis <janislacis06@gmail.com>
To: netdev@vger.kernel.org
Cc: willemdebruijn.kernel@gmail.com,
	jasowangio@gmail.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	mst@redhat.com,
	eperezma@redhat.com,
	horms@kernel.org,
	magnus.karlsson@intel.com,
	maciej.fijalkowski@intel.com,
	sdf@fomichev.me,
	bjorn@kernel.org,
	ast@kernel.org,
	daniel@iogearbox.net,
	hawk@kernel.org,
	john.fastabend@gmail.com,
	kvm@vger.kernel.org,
	virtualization@lists.linux.dev,
	bpf@vger.kernel.org
Subject: [RFC PATCH net-next 1/8] xsk: remove DMA requirement on xsk_pool
Date: Fri,  1 Jan 2027 21:45:31 +0200
Message-ID: <20270101194538.934666-2-janislacis06@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20270101194538.934666-1-janislacis06@gmail.com>
References: <20270101194538.934666-1-janislacis06@gmail.com>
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

Software devices like tun access UMEM without any DMA mappings.
pool->dma_pages requirement prevents such devices from supporting AF_XDP
zerocopy mode.

Remove this check and leave DMA mapping to the driver.

Signed-off-by: Janis Edvarts Lacis <janislacis06@gmail.com>
---

Instead of having an exception for software devices, to me it seems like
having DMA setup is the driver's responsibility and this check is
redundant. But I may be missing something, if so - please let me know.

There also was a conversation about this on the 2024 thread but it was
left undecided. Link:
    https://lore.kernel.org/netdev/75b6f7686c03519a1aaeb461618070747890143b.camel@redhat.com/
---
 net/xdp/xsk_buff_pool.c | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/net/xdp/xsk_buff_pool.c b/net/xdp/xsk_buff_pool.c
index a1951582e5f7..36e5985f25a0 100644
--- a/net/xdp/xsk_buff_pool.c
+++ b/net/xdp/xsk_buff_pool.c
@@ -262,17 +262,10 @@ int xp_assign_dev(struct xsk_buff_pool *pool,
 	if (err)
 		goto err_unreg_pool;
 
-	if (!pool->dma_pages) {
-		WARN(1, "Driver did not DMA map zero-copy buffers");
-		err = -EINVAL;
-		goto err_unreg_xsk;
-	}
 	pool->umem->zc = true;
 	pool->xdp_zc_max_segs = netdev->xdp_zc_max_segs;
 	return 0;
 
-err_unreg_xsk:
-	xp_disable_drv_zc(pool);
 err_unreg_pool:
 	if (!force_zc)
 		err = 0; /* fallback to copy mode */
-- 
2.43.0

