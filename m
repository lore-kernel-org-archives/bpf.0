Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797447390;
	b=mAzSes77S1Ym51/dpWeLXQOKQEuQ82hIeZhmip8iV+NpCpu34takB1v/Aatbfp4VNQmv
	 obe1kqvD00J3rY3nRI0aEp6xlt5BtXHg+zRr2RQ5pmFDVg1ZxkUqc3R/4USEwidw46iFO
	 O6ZVxLuMilOn1qgeyj5cwaCMAqT8+onchl68jqZQNiLxGI4bclwbRDOlD+ZOKbB+agvRQ
	 dyajXKPM60G7DxM6e2U3SN1zuTu4cIG/Dd3XPbYVNHBES0S67KrDdcnpj5OUtF+UWtOEh
	 yCMTlqrrtaPjJACfAeqJpEDHXpZWE4RKYLT1iWc/y8XNmABERxTEjXj+vvWMCd1hsKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797447390;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tK9Tl9sP/5+2EpLo8mSoeaMCAMCXaRoNM1rL+zZOvAs=;
	b=iwcBhp8N7ilx+pxFptcYVQee/s9fo8eLZw4w9gI8xK/WyORa6gBNlGbAFBMgWVgIZfv6
	 Fl4sFyU9980szVXn3A9WwFOcjtAYYJ8LjLfg5HSs2tSfhUYj7aYqPAGfjV9cjYhaJC0hL
	 mAzgNTZMzntNdVzoni4R2IzLLFwJtrJp+H/VjO6UhOKSqyxhqaJnpYWGSDIRb3RvXdSEC
	 IeXxifFAW5Qks9sLtASHAWP+Aqw72H659r8cPlRNce7B8zem0nGzUgl95Ng6olHxG6OAg
	 NHPipV+EExvjiv6NyuWwkyynya0OUR3JG3DdbKIvOuMtJIKUzu1xrICVmy5sO8BuWuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=t0.technology;
	spf=pass smtp.mailfrom=t0.technology;
	dkim=pass header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b="Lc9kB/y4";
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D67A606A690
	for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 18:56:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D67A606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=t0.technology
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=t0.technology
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=Lc9kB/y4
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f045b921caso14747045ad.3
        for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 10:56:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=t0.technology; s=google; t=1797447389; x=1798052189; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=tK9Tl9sP/5+2EpLo8mSoeaMCAMCXaRoNM1rL+zZOvAs=;
        b=Lc9kB/y4ILp9koMnqb48hlx2j8sgITOJzQcTjAWsaY8NqxYviBv6+bc+eZAuRkcdle
         eHN574yl9Xwr4URHmj7GwhpkI5SbAuwMufvi2UW9qDOOehy2077XusQuoPig2csM1UGc
         vz0xa1ylpGYL9nd7TGYFdpVJh85AAM4kh4wDWbIugkzGBYhqVDEzeTl4QlIBpoPyDPai
         J4769SXQpELVoccqMazuiU+GpJhRbLSriFwxCTmpdmUv3sH6N3F3y2q6HJAy0/kYnT5f
         xaZOTNM6ICesQTHJ5bjeoOT1h6FiaF6WSFVcwCLHXylYt5Nkj7n5Su84WxOur5iR1n5R
         EFwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797447389; x=1798052189;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=tK9Tl9sP/5+2EpLo8mSoeaMCAMCXaRoNM1rL+zZOvAs=;
        b=1e5xGDhjXITduApdQVz8fnMX85yU/4DYebtzXCZZGFlDKH7gw7EsHwUvFV1VRVHgYv
         9KYUfMYdVFzcy+sv3Atp/Yb2rPBgSfq2g58obfVHP4aK/vi4+m+3eFsCv3DJkz9mSPDg
         XZStvjuBbexbZqznmBdu4bjqujcec0zyWemYGcps2sfqOSUeq87+bXAtEJhCI0zrtSMI
         A8m2eDGqsSgopbnGA2fLP4P4wvr8lmo5i2JXrqMwBKEi0TN8TwvpJWbNsTrUZSRxYHCx
         QCy7ABSl6RcdLU6C2zn0MKdg9jQqnsv0XTd9OjNYp14H/dgkEmvU7nSw4rL6EJYOC0Qa
         sEnQ==
X-Forwarded-Encrypted: i=1; AL+hErG43rwvMSQlazCrffKxdbAu+bBmt3XmnwG5JgmxWBr4DVwo8+ExGl6jmhW3ooLRw6dI6LY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEnvuUjEePNAqDYCbKGaP76/nKQLVgrkZbRSE/UZrTRN3+h0+I0
	HJ5XPcGVvfLqH31BHWwbtOW979pK1KFXKd04O6HGEt5mFh5+M/kDJsL3mrj7RtQn/Hw=
X-Gm-Gg: AZFdTZdJ4nlVqlM8j84acHZ61AalnOG6AokF+tgjFlt+SPX2k6bUyN7aWHdxBnSJU9o
	gpo2pyeyynLXQW1XEgPEiYXLFCsT3HSBDU9ptf2yfJhkhsKX1ypmCqzuuvDIO9I0x9hR04W8Jqm
	93rTGOdLsKDW9QRY0Cw4qJtKx6o3XXwMU+P35Tz8H9TKEJV51Aou8tyWQiHvJx9GbvInULRCWLa
	jCQnR6bTliqCh6+vDk6g7wxLPdAberdqUXRMT16YjoBw+XqED5rC2E3t8pZ9LTp5wF4lOnD0aIS
	sBqHF2gQgD7yO0ns5UlmZfGFbPbFJx9zqEoSpd+8CermWwgR5uijkWoQmitjhfd0wWplLdf/hCb
	u00Ch3C4xZ1Di/3dk9zgmZbVwGbCw6Iu1QK13ws7CsLseAGAQDskpIJ7SrrL1Go17wi2e0pUEwU
	mtKPw4EiuQGBVcmHoz+TyCBF22Hrpe38Pm3WgMQ4o4Cbrc+Sf7DHIqQlg7Ajodt/XDjhWWqZRnC
	exg3DILh3iBp+98qQYcYeV05Mkz7G2L1R+ykD22LeVzkL8YOoI9EeGqx4gw5GkcmJ1rnr1ZBZ+x
	XdVQ96/NQXv0ZpY2anBZRJpaXZyuYlNWUCwRsAbAAkjwdomhUkkdscPsYQ96OeUpgTOrdTMHugl
	TxloqSUKOSXyFfw==
X-Received: by 2002:a17:902:c410:b0:2f0:7e65:bf0b with SMTP id d9443c01a7336-2f5212b084amr38259185ad.24.1797447388908;
        Wed, 16 Dec 2026 10:56:28 -0800 (PST)
Received: from spillway.. (d75-157-214-184.bchsia.telus.net. [75.157.214.184])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a66903sm53914515ad.39.2026.12.16.10.56.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 10:56:28 -0800 (PST)
From: Graeme Smecher <gsmecher@t0.technology>
To: gsmecher@t0.technology,
	bpf@vger.kernel.org,
	netdev@vger.kernel.org
Subject: [PATCH bpf 4/9] ixgbe: free the frame copy when XSK zero-copy XDP_TX fails
Date: Wed, 16 Dec 2026 10:56:17 -0800
Message-ID: <20261216185622.5655-5-gsmecher@t0.technology>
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
and releases the original. If ixgbe_xmit_xdp_ring() then fails, the copy
is leaked. Free it.

Tested on 82599 (X520) by overrunning the Tx ring through a loopback
plug: each failed XDP_TX leaked a page before, and none do now.

Fixes: d0bcacd0a130 ("ixgbe: add AF_XDP zero-copy Rx support")
Cc: stable@vger.kernel.org
Signed-off-by: Graeme Smecher <gsmecher@t0.technology>
---
 drivers/net/ethernet/intel/ixgbe/ixgbe_xsk.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/intel/ixgbe/ixgbe_xsk.c b/drivers/net/ethernet/intel/ixgbe/ixgbe_xsk.c
index 89f96c463f02..f1556bbca7f1 100644
--- a/drivers/net/ethernet/intel/ixgbe/ixgbe_xsk.c
+++ b/drivers/net/ethernet/intel/ixgbe/ixgbe_xsk.c
@@ -131,8 +131,11 @@ static int ixgbe_run_xdp_zc(struct ixgbe_adapter *adapter,
 		result = ixgbe_xmit_xdp_ring(ring, xdpf);
 		if (static_branch_unlikely(&ixgbe_xdp_locking_key))
 			spin_unlock(&ring->tx_lock);
-		if (result == IXGBE_XDP_CONSUMED)
+		if (result == IXGBE_XDP_CONSUMED) {
+			/* xdpf is a copy, the XSK buff is already released */
+			xdp_return_frame(xdpf);
 			goto out_failure;
+		}
 		break;
 	case XDP_DROP:
 		result = IXGBE_XDP_CONSUMED;
-- 
2.47.3

