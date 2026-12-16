Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797447388;
	b=lOAeUTUPr1gHSQIHrUqnGeLOsQrY8mel28/PuDyZeT9ZGae266JcuSGluP9LrNUh5GNs
	 KWMzdaAGAW/q9tTMTeCI4hjyz1y4AeEDz+XMyWxvNqZU0+xF1hTlSzrQsuIQWvvdimMT3
	 Lk2zoQIB0xC/CAC8zjAWVkYxAYaFxjFRSv+iFA+VnYglppeR28oWUEZ3QDfXbEd6tI1bJ
	 zqY1Z+3rwiwuxxBqYtWOirMW36OMQup4a7so23+jy1Ihnm1TlYmkRBx4JjQEfRn9K1jdb
	 DAGgX/b7qjvcsCWGJCH/GjdyInIcI/y6305M6AmOZBK+r8/3VqHMdJO+OXskcJ7weRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797447388;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=hzB+eSn6TfqjJVgjq0T0jAp99v2fqrBkO/vBDOiddMw=;
	b=eO8hTt5Mmm6tZumuAAZjMgqNJPTPV0D6ePuU6HeISMNeEYLee8roaj9/W/vJm3+A7DGl
	 jQewz87oR08jQ5VKGiYbUyNoMuTrrswWBUfIPbdPoLnhI8SyFfmBeCI/TUJTUGeuLWhPD
	 jF3K0V9geZq9eZxrGwnAQg6L+uqht7+4JqvwOySmdu5laY9HDHuAZEGOl/R8aNbCNsL4y
	 Y3DurJTm2PSHdkkB3RpBL3g1iCQiwnXFb6zxk6sM7jOOWYr+Wnl7YJ5zqhbQx/rxI0oWR
	 xLJWfHUMe/VseXDNyn8P0gRlnPtk+66l36HhuiW0IvC8WKlc8Sr/3AmawEg5PPLKyxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=t0.technology;
	spf=pass smtp.mailfrom=t0.technology;
	dkim=pass header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=bxEAloKS;
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAEF3606A320
	for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 18:56:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DAEF3606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=t0.technology
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=t0.technology
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=bxEAloKS
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3b602512f9aso1249226a91.1
        for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 10:56:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=t0.technology; s=google; t=1797447387; x=1798052187; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=hzB+eSn6TfqjJVgjq0T0jAp99v2fqrBkO/vBDOiddMw=;
        b=bxEAloKSs3a1LPavhmN+XS6yogV7X9TyKvHUtdzw2Q/uOLnFYmb3D7Eki1j9QXiuBJ
         YReZ7QuPj1OCveEZFLgJ6aF45DR1HU3eHq5sdu54uMuyrbVYJ0l8kB/hlPpwuBubOl5E
         WGkjbsc/dTqXPh590g1NnTY1yFQYzX39mpcwXtab38tb/rR5fXa8BpEnFGxfsYtBHBM3
         d2H9wLs/5lnnzoioZqt7bsONXHu6NkDURuGpiYYmhPTNGVfMcZNTzTCCdA6lzDrRF9be
         IOm9QiPvrCk24kLKsB7MGag69ruKsSiTafzv4RAd7RDnZ1PBKgMCg5lfDQfcTMVAdj0N
         AJpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797447387; x=1798052187;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=hzB+eSn6TfqjJVgjq0T0jAp99v2fqrBkO/vBDOiddMw=;
        b=RyluwwRwlmLLw8UwZc9R+iyzpE+VbifzodlqWpFfjzh0h+e175K9XBqKXLsjlaPFom
         W/yHTaXu4xsxRTc34YFDtx13zkI7yHuVSKn/8mSRJmwQk883HpJ4YKmUwSy1hfcnn+R2
         VDCq0OM9CEQ23RtncQPm5j//PsvLEzLH0FaSL4rYkbT1C8aXOQXPz70BRZD15jpuglbU
         oDGgKNSxcqGrsJZCFp6F6H/3tq/ddT3f8221dokZW7ZCWbIJ/PHkoICpUPvFXswN5chF
         SWcENgyfPBFPMwfYdPhEraK/vvawvR52uk8Gdmi2nXMtpRmpczxdCWIy84D7fO366xiB
         mMBQ==
X-Forwarded-Encrypted: i=1; AL+hErGsg5HjzAoyBXICMJDRMUln1tGgwAcOV6YCRWFPcDMyGYbjVjs1KD02NpVbMyqrWGRd8TA=@vger.kernel.org
X-Gm-Message-State: AB4q+uE7AZPu0v4FB5kpXbe8fyYWbfNuLxs57jTXh/nJqIjMgQr6Bt1r
	wyoBIJFIodtp6WEujEYRGCryPUwUKkj38CNySmccmvGtafz63tNAVlyrQy796ZveUHQ=
X-Gm-Gg: AZFdTZdTXXAIwl4MzkZhGyUAXcUiG34P9zNL4Fpj2c4pk5fwGZqZ5CKfKjsG6yTjVtq
	mzT3dcIxTdymKgp5ftjbykKOIdxoVnywtOI0NCJWrjSvVOm+cRffTrUfGVmlJx3belnhdpxCBMQ
	k8ESoJRImgjhBtbkYKEzRzgfrznUL5BnMMuYmK3A/cn3nfnF2ZaQGzRpQKyCRQ8zsIoC5pGGoyZ
	2PNbEbVm+PoCG+t9d0CmAkxnI655Y88Ep8U3FCdo3ERDUbHR56BqjhxY5K76A0TyeoD/sGFEA+F
	Ff7lwEpyirOO+y4IPhWfDSAPQwyuEVb3oDzteJYmviVUdV9P7Icj9vUuJdsDBpXnEXUnCw0Z6jl
	XfSK0vY+9xLT5KGxJj0RMezDlXNJlobfgRJ47BrMRXkIpiIgKPspThtnUHkaFOD3Ngo8UkchSMT
	eSyIHba1mx1fFwqSNfs2FlTUK5pVriLgUxitAKz/QycbIR7B32pobksKbK1asp3hUypJZUG6Iix
	rfz//bJjBE8myLo2pMweIMeq6h+HlqR+T42HbO/qVGBFCYgXDNYDEcS/yMhrxESbVqJlvj1kHkQ
	QmKZFNctAvIeD7UG5x5V+hgOWycieXPdh1XduaV7DxF0ge/l0//XTXxOXLa/+3ktRLs+4VfM3JH
	tX75K/S+LuSATIA==
X-Received: by 2002:a17:90b:4c86:b0:3b9:579d:40bc with SMTP id 98e67ed59e1d1-3b9579d4306mr1977956a91.53.1797447387078;
        Wed, 16 Dec 2026 10:56:27 -0800 (PST)
Received: from spillway.. (d75-157-214-184.bchsia.telus.net. [75.157.214.184])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a66903sm53914515ad.39.2026.12.16.10.56.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 10:56:26 -0800 (PST)
From: Graeme Smecher <gsmecher@t0.technology>
To: gsmecher@t0.technology,
	bpf@vger.kernel.org,
	netdev@vger.kernel.org
Subject: [PATCH bpf 0/9] xdp: fix truncation and leaks when copying XSK zero-copy buffs
Date: Wed, 16 Dec 2026 10:56:13 -0800
Message-ID: <20261216185622.5655-1-gsmecher@t0.technology>
X-Mailer: git-send-email 2.47.3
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

xdp_convert_buff_to_frame() copies AF_XDP zero-copy buffs into new pages.
The copy drops any frags, truncating multi-buffer packets (patch 9), and
is leaked if it can't be queued (patches 1, 2 and 4-8).

The i40e patches (2 and 3) should not land after patch 9. i40e is the only
one of these drivers with zero-copy multi-buffer Rx, so patch 9 makes its
XDP_TX send multi-buffer frames, which its AF_XDP Tx cleanup doesn't
handle (patch 3). The other driver patches are independent. Any of them
can go through other trees if preferred.

The truncation and the leaks in patches 1 and 4 were reproduced on
unmodified 7.3.4 and are gone with this series applied, on E810,
ConnectX-5 and X520. The other driver patches are compile-tested only.
The kernel selftests have not been run. I can share the reproducers.

icssg has the same XDP_TX leak, but is not fixed here. Its zero-copy
XDP_TX also looks broken: emac_xmit_xdp_frame() calls
page_pool_get_dma_addr() on the copy, which is not a page_pool page.

AI assisted (Opus 5.5).

Graeme Smecher (9):
  xdp: free the frame copy when redirecting an XSK zero-copy buff fails
  i40e: free the frame copy when XSK zero-copy XDP_TX fails
  i40e: fix cleanup of multi-buffer XDP frames on AF_XDP Tx rings
  ixgbe: free the frame copy when XSK zero-copy XDP_TX fails
  igb: free the frame copy when XSK zero-copy XDP_TX fails
  igc: free the frame copy when XSK zero-copy XDP_TX fails
  gve: free the frame copy when XSK zero-copy XDP_TX fails
  tsnep: free the frame copy when XSK zero-copy XDP_TX fails
  xdp: copy frags when converting an XSK zero-copy buff to an xdp_frame

 drivers/net/ethernet/engleder/tsnep_main.c   |  4 ++
 drivers/net/ethernet/google/gve/gve_rx_dqo.c |  4 ++
 drivers/net/ethernet/intel/i40e/i40e_txrx.c  | 15 ++++-
 drivers/net/ethernet/intel/i40e/i40e_xsk.c   | 71 ++++++++++++--------
 drivers/net/ethernet/intel/igb/igb_main.c    | 12 +++-
 drivers/net/ethernet/intel/igc/igc_main.c    |  6 ++
 drivers/net/ethernet/intel/ixgbe/ixgbe_xsk.c |  5 +-
 net/core/filter.c                            | 17 ++++-
 net/core/xdp.c                               | 39 +++++++++++
 9 files changed, 138 insertions(+), 35 deletions(-)


base-commit: cbea40d5e08a7bd64f5527af71782f965f4f40b2
-- 
2.47.3

