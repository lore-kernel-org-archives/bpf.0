Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797447388;
	b=XrOdAE8gE7ot9A/vSaGRzo5v0u8G7SlgpqMUcxQu6hEkFZgBRtaMDUnUTsIwtaMqyKJS
	 YW+ZygjDuNboIfI2ZPWR8zGnHr0rfS3fIf00qyIKy+pGXC4Hjk6SJ9CL3X0ko/mt+Rtka
	 w1rvz2SXPFgp+F02Or/xU3HUS/HTc5fjvzyOBpiwWbLDkxlGOPkijvOrUBGFhA1Qw0UGd
	 smaUnsrU6p/fI3ci9LpMA8o3dktUCdpWaSHtiqbr0Jf3jMKy1g/J2ZnPSgwt6hPehDdh5
	 6JBJw2OZWl8/ah1y+x7ZLNgGJE63AH6urfnlPyTFTj7V1X1adkHky7eDAWINMIWrKbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797447388;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+SuHUimytxXOgUz6HER6Jk/cRAntt2A6g+2uWLAENgE=;
	b=Keb6v30teZVKy5conLUXInjO6Yr/tkUpc2D2OLBVznHrcAMBGWF+3UwK2aGFmgleq4SM
	 SEVPE2Uvku3xywMoopLVxXOUUtL0WaU8iVcfxstPRbFL0oRkfQLXTUVJXJzOBcmQWG7+6
	 xwjFrsDmcEk9GhR0UKfX2BExPlGBU5e8Fywvtoza9rz7bHpqCJ2LJxB9qSLiTNeTzg2J/
	 6PQxy254+a4ZCkkLmeN/hqN5SIBV9JIdhFNo7/87+/Ep7nGb2ahKuNIzZTPOda/rtvp2o
	 mRDBgYBXnFZoAQwB8dai1jpI6UbnH/akLayy7DOtiYGosoo7Wzg1TsBnNGNdOvoex+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=t0.technology;
	spf=pass smtp.mailfrom=t0.technology;
	dkim=pass header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=fyL1NZqv;
	arc=none smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A9D3606A327
	for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 18:56:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A9D3606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=t0.technology
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=t0.technology
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=fyL1NZqv
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3b4cd193b50so1204985a91.1
        for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 10:56:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=t0.technology; s=google; t=1797447388; x=1798052188; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=+SuHUimytxXOgUz6HER6Jk/cRAntt2A6g+2uWLAENgE=;
        b=fyL1NZqv8TRVNtHiwtfBwhf6IIaecyO6Whu0VdVkUnxVBWtb5CPzeOJ8ntedn1FyWr
         N/RH/SKShxYeWBhcJujdUsYqsgE+8fhSQO/nnxaeeuWA4tCRQwW8IjMZdHZJL5ikaece
         gql1ctOos3pJe+P2zp6HSkWB5j3NhI6kbnlMIHJNiBZ6o5cAbZ97eZif7W85iiLuXuOP
         TlgozOGboNinxP4lZVljBnvDlDV8CkGgPvMoEDwYX8RY74JA1g4ApnL0YJ3SuYmazEK6
         k+vG+qmrpcCkxN1DYYg/rRxNB5T7DLWQdsuwbLWmU08gyJmE5E+R/SGhtclxxHlLyW9t
         LdYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797447388; x=1798052188;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=+SuHUimytxXOgUz6HER6Jk/cRAntt2A6g+2uWLAENgE=;
        b=l52HBweGwA2OQS0bxywJQSt1NF3GtcQ3sXL+5wftuS0CTedw1qPHs1m4kJe+skYNMf
         Fzk1XzjwYfrQNHfKIvtYxVryyb2emJ9njmRn4b3FyV3fVIjZtN7P4KK01eOgsPJGhWuU
         xU1o7CGxtBjupC1FzSXYFovB7Cz954p2ShRW0/lSidvKkqaB2smoKuBN4wu/8I210B9O
         ZtbwAKvERnVeTs9FpptEd6mHLxGjI4Sd4iLKKGJgEDKLmOI7WeaqRtpDhBv0CrKPXjuB
         P4csmzFyjmamdbWVDRql15nDnw8AfGGDoNgQ4PYNjRx0wQOGaxGeFx9tha0UrhkSv5Lo
         xTfQ==
X-Forwarded-Encrypted: i=1; AL+hErHaq2+mFsX1AAO3tRVFduDS4CcorrWxyr205pX1ilR8uGWFY/q3GT7pv18L0uCy33L17j0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHb1Y/YW30+wPUgCD5dAd35gyHBUT1lsfbst+/+CbX0q+3XNW7G
	BVvlcoMYNmfaYR/oy5YfecPcd6kQjshRpkSHzNPTB99ccAKz6IQX2AWHX4MYQyiL7A6UEUbisKI
	D4bU/
X-Gm-Gg: AZFdTZcNm7PoMlsjhAbZEIFswo3HKx3MEXznHJZFMpdRgLnO6bTOCqBBMRRxJKxhJPO
	AjzTxEwHAs3RmfEpwLRM7xSDxZ2sqepGkSPsQyRI+trc0HO3vOawN6ioztj1SDfsBkzEc3j5aVS
	P7rYMSo3Pvuw2kZloa8jwUgJz3AADcnsnz3JZuQmuIeeapuyMDQttmE2JqRIYRdZEXuHQIcN1n6
	36JTw3IuvLCQGG4AOSr7hzyDzn1VuU/8yDE15j2S4mwoiOklm/70H6HG2lPl0wjbXzCg/neD2Tk
	vRrfKirZw82sF+8mV3pAQabPJX+YGI1GdhwDfJG5ws8EMr62CoOkJSwsyXMOkZN6r/gWjDh5hn/
	PskiZYnGfQg4eIkeLkhmAkxTKRqbi6YMgUL53CIPru15m+zqVqzLtmNPpdD7eGwCVkbKN83VEQx
	y010pE1I7pcz5/p+tQ+wxF+b6S2UdAiRpOfjj+vsZjat2APrYVuNofKMW6cT4n7jozDFuWt9hre
	qr5UfooQepRZeQS59LZtnkO9+qOoQD2pd2wCjQb8Hi84RpIPUjY7oRq5U81ciYiCTPbfI94D6/4
	FWEiB65vgwb8OboznvE6uPoY6d2pVrzjihZewyMSVyQo1hFoCF9clMbGsc7E1jw+vOC2cY4/ttJ
	TaqhtC8Biw8gjxw==
X-Received: by 2002:a17:90b:17c7:b0:3b5:29e:11a1 with SMTP id 98e67ed59e1d1-3b94c9d5d20mr3115005a91.53.1797447387934;
        Wed, 16 Dec 2026 10:56:27 -0800 (PST)
Received: from spillway.. (d75-157-214-184.bchsia.telus.net. [75.157.214.184])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a66903sm53914515ad.39.2026.12.16.10.56.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 10:56:27 -0800 (PST)
From: Graeme Smecher <gsmecher@t0.technology>
To: gsmecher@t0.technology,
	bpf@vger.kernel.org,
	netdev@vger.kernel.org
Subject: [PATCH bpf 2/9] i40e: free the frame copy when XSK zero-copy XDP_TX fails
Date: Wed, 16 Dec 2026 10:56:15 -0800
Message-ID: <20261216185622.5655-3-gsmecher@t0.technology>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261216185622.5655-1-gsmecher@t0.technology>
References: <20261216185622.5655-1-gsmecher@t0.technology>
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

xdp_convert_buff_to_frame() copies an XSK zero-copy buff into a new page
and releases the original. If i40e_xmit_xdp_ring() then fails, because
the ring is full or DMA mapping fails, the copy is leaked. Free it.

Also clear tx_head->xdpf if DMA mapping fails. AF_XDP Tx can reuse the
slot without overwriting it, and cleanup would free the frame again.

Compile-tested only.

Fixes: 0a714186d3c0 ("i40e: add AF_XDP zero-copy Rx support")
Cc: stable@vger.kernel.org
Signed-off-by: Graeme Smecher <gsmecher@t0.technology>
---
 drivers/net/ethernet/intel/i40e/i40e_txrx.c | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/intel/i40e/i40e_txrx.c b/drivers/net/ethernet/intel/i40e/i40e_txrx.c
index 7f68adb5109b..d3b689c0d5d1 100644
--- a/drivers/net/ethernet/intel/i40e/i40e_txrx.c
+++ b/drivers/net/ethernet/intel/i40e/i40e_txrx.c
@@ -2246,12 +2246,22 @@ static int i40e_xmit_xdp_ring(struct xdp_frame *xdpf,
 
 int i40e_xmit_xdp_tx_ring(struct xdp_buff *xdp, struct i40e_ring *xdp_ring)
 {
+	bool zc = xdp->rxq->mem.type == MEM_TYPE_XSK_BUFF_POOL;
 	struct xdp_frame *xdpf = xdp_convert_buff_to_frame(xdp);
+	int ret;
 
 	if (unlikely(!xdpf))
 		return I40E_XDP_CONSUMED;
 
-	return i40e_xmit_xdp_ring(xdpf, xdp_ring);
+	ret = i40e_xmit_xdp_ring(xdpf, xdp_ring);
+
+	/* A frame converted from an XSK buff is a copy in a page of its own,
+	 * and the XSK buff has already been released, so free the copy here.
+	 */
+	if (unlikely(ret == I40E_XDP_CONSUMED) && zc)
+		xdp_return_frame(xdpf);
+
+	return ret;
 }
 
 /**
@@ -3858,6 +3868,9 @@ static int i40e_xmit_xdp_ring(struct xdp_frame *xdpf,
 		index--;
 	}
 
+	/* AF_XDP Tx doesn't overwrite this when it reuses the slot */
+	tx_head->xdpf = NULL;
+
 	return I40E_XDP_CONSUMED;
 }
 
-- 
2.47.3

