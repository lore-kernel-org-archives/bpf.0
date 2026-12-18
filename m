Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797589763;
	b=CE5h/0n67t0h7/5cgBIi8Z+0ROLo9iCh89vT+EJM39n2XyYzU635UwXMzQp5guQpOqF5
	 s1yDsvYxqtE9pVFYci+LtSDxRpaqpEnRgBVIwFSwvmoTbVA5PepNgw1MpuPiQGrHs6f/Y
	 GGR3Z1ZPcLDNUBj3eQ6jsjtcX46tnMxJDg/xi7Nwk1t8T8Ab1gMmy8kOYjK2O5+DrXrvI
	 mEWTZw9gM/kbz2ig9rjvzLUKWTlmIvxE6wbgiYBnRqyW5K6vbJBXUcHMvvFbU8vm9KV0x
	 pIab2vLgMZcpsI6FiZTMJvXidLaiCgKQjTpgwLLiiuRqhFTOYbACY47xtwK9R0dJyNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797589763;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qv+6nl6+pGME71AQBpI/8RfWd4/Qo8ZsqttNN0l+0X0=;
	b=UiYM2D6KkqtR5phHIRTp+VbfuVcmZ5sFZTeu0HLE6c9uVUsLTE091OWn9UTv4jWZrI3i
	 WP1BUCCnDmPfHFlwuuHRVazmNyJAt2QP9X5fEjdcDJKgeEdn7s4H6/LGyI6PcvFRmfZhC
	 LHAb1lhcjF/pxpRQdHWKXMSdZg890fIwsx0ga228PKU9p8mMEu9+5mDh1fbjlqNuuRboj
	 Sjh9mfvP84dnPB7tM4jYg0TsQ2FOYP4Rg5/6+jQqJtzHOT4FaZqyyKxCO/RabpO+dFDc+
	 RvAauODADytIYDtUNEHg3/rQ+FWad1pj8TfGOaZFf/aEOPn3CxY/NNc+azSU+TgB8oA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="oalo/xCj";
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84019606A32D
	for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 10:29:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84019606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oalo/xCj
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4ecce6e0e77so59141f8f.1
        for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 02:29:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797589762; x=1798194562; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=qv+6nl6+pGME71AQBpI/8RfWd4/Qo8ZsqttNN0l+0X0=;
        b=oalo/xCjrxPkzPv1bnk/CmT6P7clUOCDTmj4u7geM5VauQkLLmvhjZcvYTXHR4XuWk
         jngt+UPpGwfFojDH4F2PVx58DaXyOEwo1/sHKG/cj1P6I1IhWwWccLTr/XI6iBs87W6t
         ntiK5eh2zjctN08JupShnAsE+FOJPVSo2FtLZxI7FtXc7oCly+q2ardEBpoCHO0R9G4h
         /zjjqWR/GYJtUfYkFuwvpLAX1vC6aaP8MKE85Ey4n2E5Froo/NqjYMWsEztonzK9fgNB
         UGl9Z9vBcgKtqfK8W0tRvHP/qt7w8lbXpNpQszU0izL0X/c3ckFlXy/bUgDNHF7AmkEf
         1asA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797589762; x=1798194562;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qv+6nl6+pGME71AQBpI/8RfWd4/Qo8ZsqttNN0l+0X0=;
        b=2bDW4QUL3yMpw/WR3Ue5SG3W2feLdenKT/0/439rsP/JsrYIKMCr9ohJ8tU2C1Z2gF
         kxnEuTpf8cNSXFkaFFi2kGu94Jg5/3p+c44aq6coZ43+h0qbyhB7lvDQG0ZvCGIJ6i3U
         6iiglfUN+1bq07HvnbQtIwd16UITz4DoNclSgUrRcbAIdlChjBbJcIIiy+LnQt7eisvt
         k2n1WTosFPxSuCGWI1HKaLWaZ/fRaFW/wQx+XHyaW94BNIEIxsjBNNHmbtLHFrfeJIZm
         vkEtHHql38v/QW2b0rv2HJM/aWU4tG1AHEEV2wI77W9LmEqNtsPkqMer6XHykvP7XQ6P
         yf8A==
X-Forwarded-Encrypted: i=1; AL+hErGG+T6gjMXD/e/5LgcwtqD+xrpgTFaTi6M1LWJxkmHcJLeE177sKLPrElFJkryefXiIYEA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFqi59w3+yPLZSJgTAo3rP9rY3JZiE5GmvPNjOVEPyin29Td8Fi
	FRwgt97m201WbhuGdF58D3DHr1+Lhuf9x5jlMvn/gwOS95ZC1kEpmZna
X-Gm-Gg: AZFdTZdxrfImilZ+l61xJ+35ykwCFAwUMv735knOe/vUqgQjI/3a1Lws3AGxMFemnId
	HP3khoihVGxXbioBVTOYzKnJYt3nECYtPzYJbNJ6kU/Tl+rvJsUKfeHNsQUBj24uQ1quTM7iFz3
	hAWEqh2k51g5MMCoSG0V/8rT9YlB0POCqYG3xmY4albmOFLNzAPCQd2XrwGfZhAWOfy9qucYbkM
	JDIyFyR9dX7vmXpZUOtWDtRiX+nHeo0k7gruM5sdvfk49AoHQk+XVaRr3VPH37TjijyqwsVs3Wj
	F9h6pENtUMbApXpRYDe3/SQWJaZ16Af9OliUtAxiMuvTu1gQbTo72cnFZ21JM1RieAgswDShFws
	c4FBnbaMg5A33G5KIjU2AtQ4UM4hYvnsPEd1n15RDYyAyXVWEnEzMhuhF32tbyocoL+ET63IBu6
	2M61otiKhpB/2W/L586Cc796J1rQLZqduzU9y6YorLYZzEwkXZP6xy4d12awtA1W0KrLi23QWy+
	OkbYZqczb3zf7gAwzcKcBdpyLedtG/fzRblwyqa+g5N/Gj4/xINik4X5guDdV3KFhcLwOTvqCss
	a2Gx/uOYHca+hTsgtkGxKtFIxeSfRO0MdO8MpoRNCkzusa7uKl4Ra/l7t9hqwqB/PtHFgiRO5yG
	aIdr1zGHGsybSyIJm7CFVtC+ZU7FoJCAVjuh/YzHAZeBJFN2B6Ce+5ERZoCsuzA==
X-Received: by 2002:a05:6000:310a:b0:4d3:f708:1af9 with SMTP id ffacd0b85a97d-4ec184043bdmr8297108f8f.0.1797589761811;
        Fri, 18 Dec 2026 02:29:21 -0800 (PST)
Received: from thomas-precision3591.paris.inria.fr (wifi-pro-83-006.paris.inria.fr. [128.93.83.6])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c6a1sm18857925f8f.23.2026.12.18.02.29.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:29:21 -0800 (PST)
From: Thomas Fourier <fourier.thomas@gmail.com>
To: 
Cc: Thomas Fourier <fourier.thomas@gmail.com>,
	Tony Nguyen <anthony.l.nguyen@intel.com>,
	Przemek Kitszel <przemyslaw.kitszel@intel.com>,
	Jacob Keller <jacob.e.keller@intel.com>,
	Alexander Lobakin <aleksander.lobakin@intel.com>,
	Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	John Fastabend <john.fastabend@gmail.com>,
	Stanislav Fomichev <sdf@fomichev.me>,
	Michal Kubiak <michal.kubiak@intel.com>,
	intel-wired-lan@lists.osuosl.org (moderated list:INTEL ETHERNET ICE DRIVER),
	netdev@vger.kernel.org (open list:NETWORKING DRIVERS),
	bpf@vger.kernel.org (open list:XDP (eXpress Data Path):Keyword:(?:\b|_)xdp(?:\b|_))
Subject: [PATCH net] ice: unmap the fragments of redirected XDP frames
Date: Fri, 18 Dec 2026 11:29:16 +0100
Message-ID: <20261218102918.88855-1-fourier.thomas@gmail.com>
X-Mailer: git-send-email 2.53.0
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

The fragments of the frames sent by ice_xdp_xmit() are mapped with
dma_map_single() and marked ICE_TX_BUF_FRAG, but ice_clean_xdp_tx_buf()
only unmaps the ICE_TX_BUF_XDP_XMIT buffers, i.e. the head. Possible DMA
mapping leak in ice_clean_xdp_tx_buf().

Add the ICE_TX_BUF_FRAG case when unmapping.

Fixes: 93f53db9f9dc ("ice: switch to Page Pool")
Signed-off-by: Thomas Fourier <fourier.thomas@gmail.com>
---
 drivers/net/ethernet/intel/ice/ice_txrx_lib.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/net/ethernet/intel/ice/ice_txrx_lib.c b/drivers/net/ethernet/intel/ice/ice_txrx_lib.c
index e695a664e53d..9f8fe10399e6 100644
--- a/drivers/net/ethernet/intel/ice/ice_txrx_lib.c
+++ b/drivers/net/ethernet/intel/ice/ice_txrx_lib.c
@@ -280,6 +280,10 @@ ice_clean_xdp_tx_buf(struct device *dev, struct ice_tx_buf *tx_buf,
 				 dma_unmap_len(tx_buf, len), DMA_TO_DEVICE);
 		xdp_return_frame_bulk(tx_buf->xdpf, bq);
 		break;
+	case ICE_TX_BUF_FRAG:
+		dma_unmap_single(dev, dma_unmap_addr(tx_buf, dma),
+				 dma_unmap_len(tx_buf, len), DMA_TO_DEVICE);
+		break;
 	}
 
 	dma_unmap_len_set(tx_buf, len, 0);
-- 
2.53.0

