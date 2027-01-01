Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798832831;
	b=Jyolt6MaNVFfr5LM1w7/kgtbCMI4HmhAjhjJ3xOnizxCUakenrbEKnhnSKUWVIc5KJV4
	 KcQIGH+nJX904B2XhEDiSt89ZgtuPPJbdGoi3ylK1CLFDt5zYUbwbp1+3PwW4k4s5mSYQ
	 C3Dnp+14MQP7+WO11Ae+tzz5XKWsrnm1wPbHrNs3jfC6+oCVI/UhV4OpD95Sp4x7QQpia
	 3dXj4L5dOEgIGHBc5wf2p/2xeTL+BU9XjasfsL/aKq/lFFQYZADbOpH07tTJUSZKSTQ8B
	 iGNaGZ86PJNanmb1Q6vlJ74AmkeozB7R7so48psf5qI5W/GGrLPGHgpw9h+FBvobFpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798832831;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5C+JC7Erf7X3bkDRZT6W3w58IHtlXVuSHfspJa4sVM0=;
	b=PvW+3DXPUVG5xWeVsHPJi7UfHG92C0n01E26fNQnwHWETuyY4FCNL3yxOezCZWFOdtEP
	 bqYYbGXMQJuYO3upIYfRnWoevb56E1xggqzdWW4GOQ+Ime8Um12fRDfq8WcLaU4mAF0xv
	 WBn9xRI+YRzEPSJv9VxOc28rraeBW6TuUmr0rw2P95EFNpbO9gmLQYcn3ZMV8J+C6IZtl
	 4nSR2pGMBARKE5KS3YTddeT0cPmT8NPn2GGkmrM0Y2LpAqSxCA/NRNorLHW6CmBeAYnRC
	 xpgfkPBvux67aWov1YLoEuFgISvzfkqpiOdzSasEVfzdxiOXJi5YBCJMZWALdAM5J4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t3TBUvNZ;
	arc=none smtp.remote-ip=209.85.167.44
Received: from mail-lf1-f44.google.com (mail-lf1-f44.google.com [209.85.167.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27F7B606A685
	for <bpf@vger.kernel.org>; Fri,  1 Jan 2027 19:47:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27F7B606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t3TBUvNZ
Received: by mail-lf1-f44.google.com with SMTP id 2adb3069b0e04-5c5c670079bso5154232e87.3
        for <bpf@vger.kernel.org>; Fri, 01 Jan 2027 11:47:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798832829; x=1799437629; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5C+JC7Erf7X3bkDRZT6W3w58IHtlXVuSHfspJa4sVM0=;
        b=t3TBUvNZt4F15Hf0PiaeSU+Nr5p8mwKc8mFDWETXN9sJLdvHDTDkpcrXtB6DgawZwj
         46wG3Pro+Hqb79QN8n4ydIo3Rx7d/KT43jE7BkMPPuHfbvd8k6PBwUPc5J5BxMg77lBR
         /VNFlHAY5t+hpZsH7p6/kd27tkyDXYb96oN6+zzc+smnm4pPr49yS18FqaGfHBnWBsR4
         43UnWGprSbVCeJYdWqyW07KeOEp/t2Gjsu10eAsVJGcAnfEDIlNGKez+oUX+wa5k6vtS
         19v9yIquoo11okb4Nj/w57pfXnUnQIBmuj8oCwXBOHD0248s/q6rWuWZthn6zMhN9kXy
         O6zw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798832829; x=1799437629;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5C+JC7Erf7X3bkDRZT6W3w58IHtlXVuSHfspJa4sVM0=;
        b=Im2brD5XZQLQwfXMxKqPhBY5GMBNkedD81WUrnAd+ksGBWJc6yjefPnZ8fxGajGNM6
         W6RIh0/qh+kTHzvLcgUUDum+NN4dJa/H2TRVg3nPq0JKpaqYslAw0LKkEzaA0ylnBqf1
         z9sCBsPUqLDFmUi5yeQ5WMHZK+EWFbVsMAxuztQWZBxXaG6awyJ7GifzbIbUISDM1zlM
         Mpp0k/ZQQLz2XZv+Ua5mkHO+aQlNy79M08RAk4X9kLzYSmtPaIZmOFv66hjKv8YVteWF
         zmZ6ZORBMWLN4YpBlppTd8mt/Anvv4qL7VEfAPJFAOqYtWYr/v1EgkMNiezF1wgo15j3
         t2+A==
X-Forwarded-Encrypted: i=1; AL+hErFwDvb0ddjzGF2HTiuC/Q0EEpNqkbnebqO78dzeRcQ6+O/ua0x6JU/GWFPaVAmPo3JANFY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHGe1kZ/6+noMOQBbp7IvTbBp4cC3DL3kumk4Q6/oC3cwy9c59q
	77ExbmJXfsKRJT6Cbr7vlqrnDNHQpFWETFuCAZHbexrFX14Foh6MWuSg
X-Gm-Gg: AZFdTZf2TbJ2Y5k3Us2kYSJmnB5WYt3knqxhqxtqu5qB3HwE+yPq6OD1jVyshL/Fr7+
	U5lA57sT16fWNzFqXrFu5fdynWjv9QjL3BE1GTW9CGo/2yTcxvAcPM9v/5k4ssb/dHR/OWaJDD+
	lftEoPF2xNY9573LSmAwZZuSsd8HG4eQG6QMM1GBs//slDln7VLAW64pp1sq+6tX0pVKsUAMVpQ
	7bsbgKl7oYHpJlliYZBMgYkLklCGa39C1u2TAj5jzOHM4/XGpNBVPd2KUXEUmrARSsPedUGAaH1
	oOLw08Td78BvnzUVyGPAiJEDhA7FhfQBljs8eSkgwVALJaFTYxeVBYGC1YzMEzSP3iJ2c0TDjsF
	8BLOeSClAxYSCOdAdEYgKczSdMekXSZXSG+QP6s8y6c7dZaoxLZYqZRL5ZBUTRYnrNg64hPkA+f
	C3f5OtqaTJca5lG7IOWlq6jJDxOnMDfDYhDvIjW2qtWmSpmZFehYbrrk2SviyGj7++I4OO0e1LH
	KJHhgAepTrs5YJ86bCot1LLiEacETnS9KhKs5sFH6oDG5ABDOaxkS+EkTTk9siHjBBiJYqLUoID
	Eypr6DUtf1JE6Wzwgt/k3uk1vSR9wlT44REAxdFwU8cCmnuRb77WFcL5TxuMDyJJ6Bwn6rOacPB
	3Q5WFg7zIcvL5kyLkvPr6YIQ4z1zLoyGYVUY4qz7Gq64Nxoi/JVVzIxJBF9inADnDDlKOm/QZIG
	X9DTzLN/uumUXa
X-Received: by 2002:a05:6512:304b:b0:5c7:8b41:330e with SMTP id 2adb3069b0e04-5c78b41341bmr395906e87.37.1798832829310;
        Fri, 01 Jan 2027 11:47:09 -0800 (PST)
Received: from laptop.tail250202.ts.net ([2a03:ec00:b98a:f004:775e:56ca:ded0:5997])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c7785fcf61sm634446e87.56.2027.01.01.11.47.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 11:47:08 -0800 (PST)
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
Subject: [RFC PATCH net-next 8/8] tun: advertise XSK zerocopy
Date: Fri,  1 Jan 2027 21:45:38 +0200
Message-ID: <20270101194538.934666-9-janislacis06@gmail.com>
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

With AF_XDP TX zerocopy and pool teardown handling in place,
advertise NETDEV_XDP_ACT_XSK_ZEROCOPY on tap devices to allow
AF_XDP sockets to bind in zerocopy mode.

Signed-off-by: Janis Edvarts Lacis <janislacis06@gmail.com>
---

TAP currently supports zerocopy only for TX. An RX only or
bidirectional socket can bind with XDP_ZEROCOPY and report
XDP_OPTIONS_ZEROCOPY even though XSKMAP redirects still copy
received packets into UMEM.

I am not really sure how to ensure that only TX can use zerocopy.
---
 drivers/net/tun.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/net/tun.c b/drivers/net/tun.c
index 0fee4f027010..f611f134e668 100644
--- a/drivers/net/tun.c
+++ b/drivers/net/tun.c
@@ -1780,7 +1780,8 @@ static void tun_net_initialize(struct net_device *dev)
 		/* Currently tun does not support XDP, only tap does. */
 		dev->xdp_features = NETDEV_XDP_ACT_BASIC |
 				    NETDEV_XDP_ACT_REDIRECT |
-				    NETDEV_XDP_ACT_NDO_XMIT;
+				    NETDEV_XDP_ACT_NDO_XMIT |
+				    NETDEV_XDP_ACT_XSK_ZEROCOPY;
 
 		break;
 	}
-- 
2.43.0

