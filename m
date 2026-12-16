Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797447391;
	b=rSuxmcQbH4vaq7o9R7jhMqxlsrBZmpX/Wl6F354iR4MFAJQsK227xDCfEHlTdR0XN1S6
	 TpvRfIQtGE/5caP7Frc7lTXmIERgmSc4SoCW4OXMyswb+L18/vNVnpWVRfzcxfxv1lF//
	 glsomK9yjEBpgdBR6YS7eSrRcZSyD0pVHhrqsF4fIFKFhDluXO7P3dirOtUvqMGvCxswT
	 COkv1Qf0SUcXryKqWUYuLCt0uQ48BaZxd0Hwri+ZtKMUu6xHJB9KcbTgX+Jkx6JOBTcPQ
	 PRtL0/BcZDy3+emCdU4eNS/9A3ziXDZIN3ag62isznANNwBudL1ZviL2Wcb8fK895gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797447391;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6mffhUChzA8Mch3XYHT1eUNNiuwhbH4BLkw56jJr8y0=;
	b=EGJm1XPJlS/NHhZF4JgbpjGU87p7xrZYOXEGOx5TgmQ1lWt2W0ULrzD85oLtey7zxtnS
	 so4X1UORhsbjfDQQoopV6qlnB5ow8DZ74GA9Rw6wZNe79zZLcmXHoPvMYH1d8+0V+b7Vp
	 6QaGGgPQTglKamFA/yeJL6vMGlTtAtsQRB9/wvCSvO1CMvGrJ6GVNoTMD98s47tFKolKw
	 d1CtQO0+5026Ux/FRFHihB5QsZJMDyvgyWRbFP+0gF4JLBK9bBknHIIHJSkZjAHKYMjDk
	 FkYJ8Wsse4wXZGNeB3DCLSDITbEmLx2wIkBsaCGNm9IKEBHyievZmxmf7rlV9AtOm7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=t0.technology;
	spf=pass smtp.mailfrom=t0.technology;
	dkim=pass header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=Wn3XT76p;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68C6F606A6AF
	for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 18:56:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68C6F606A6AF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=t0.technology
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=t0.technology
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=Wn3XT76p
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f53bb01f69so2382765ad.0
        for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 10:56:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=t0.technology; s=google; t=1797447391; x=1798052191; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=6mffhUChzA8Mch3XYHT1eUNNiuwhbH4BLkw56jJr8y0=;
        b=Wn3XT76pRW62Td21rtbZysily+TG6vUthHxIq/z8UP+b0ZQ6S0pdrzPd7Ca7Jv+7v4
         +ZKOlrklfU25aTN2M0QFKGYLLePVa68NbPhm8Hadzi9pJsrJhQ7ZuwWk98V9917kNXTB
         a1Mt2MzM0p4WGMLLvFDOaHNG9pYyiTZmAC5Ke1rd3xpEUrwgbwEhRwuQXLGDTFoIrO7K
         9zOSlQMzpYzpSWwPlxZElG8B6N/krJWlGnXTMOas++5/nTK2/WqxcluM5akoXca2iKEI
         SxNpCn1VFKCUKKKl9wXwJfo6LWBajcr8zX2IvDln4N4Wkh/6nVU6JCmhDUIRePMplqA/
         ZLQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797447391; x=1798052191;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=6mffhUChzA8Mch3XYHT1eUNNiuwhbH4BLkw56jJr8y0=;
        b=RApn8392idtSK8l/6v35MNDpGrCtXMYsWl664PPgD1If5dTJWNpIeY65HZq2s/rBd/
         l/EO6TbJdr4HIqXNA1NMmMykyIFtIp9Nkv3vobLiqzBocxioD5dI04Ef235xiutHJTPE
         yVq5efJsmVTamU+M+FBEnhye2JuxsTMOiCqiCRsRQE3jJTrb72NXWSB8GBefvp2sIuUB
         R+CS5eEHiU0u/o2gIaxxs7kDOpmWoRbDDVaRbgSD4UwxB4jbNaqhDO6VzbpL6DlAVhqr
         g/Z6gAOiuRnfANTMwGEvJTkpFUtj9T/O08Qz70enbVgOo5Y8HpZ8ec6Gkmc4tIl6/WPi
         JHnw==
X-Forwarded-Encrypted: i=1; AL+hErFLdzE4PSYY9DF6FLiw82ahl4jbM9Zkxoyiih2kVJo4yye/8tYgvp/oQXEoXa1/PnolOT4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFv4A8xi+5CJueJ3dVjcC/78PXX4WD1qQW5d7BhV9SiE3pHPrXu
	DHr4xuL4Ag/ixH6/ICecXMeJ84X54WaTApSU5BWImfHED6reHzxDUXGwAeiS1o5glfLFAH0wOFN
	87KOtCxw=
X-Gm-Gg: AZFdTZcKpeK7PtHaabbf1ybygsWg+euKhkFS6jdsRpeJa4y2+WQ0yMWCaS44JsYueu2
	2slHgG0JNY+waHoU+VKaZ+J/3+IDDQ6/hha2znFEN6kBBemo+knLR+yMHiFNuiRYmYsMkdqZpd1
	UstF2OxwQ4fwQfq0e5MMZMUnxVDLjOosrKHN6gNdcAtB6OoRhx6HDka581Gwsf+8wv3E2qtgq6Q
	D4Iw6LZWpvMdevaM3NHBkm964kLWnL+yDohZBVm1u5D/U/7BP5yO+V83qnYvgBoNwWL6cJQC6DW
	ecQWDx4nN9kFuy6bdJiUMCYD1U3Y39MaF4VCVugN65NVvReDe4QIc1RlAFpQiWMkkTyWec45ztL
	n5fTUTNMXv1PFB9QElBvCRAIOU9wvreY3Fa+n5u0RntiY9UG6JaX5rzgKhGnMpacuhgUWNbR1/Y
	Nkp9D0XF0iZnjH6t3Cr1cFGYK7fldGkT7to6XPUuQSudFliccWIMvkq4PbHKNsOh/JPTQSqrbwn
	zWZRhcRPO8/kCK5ueSsZ93kD03szm4VzQVPQ46ReENe1/CpPAWOCqb46ezFtV98xdWcasDf1mdm
	WSiIZ1YUBlJgA+5/gx13Thb30w+OF4h1fX9oKICMsmdiqM8aCxxSrFmyf51xwMVTXRDf3vOAOds
	EDwsgXU3qS4YsIg==
X-Received: by 2002:a17:902:d4c1:b0:2e4:adb3:c776 with SMTP id d9443c01a7336-2f51f42a25dmr38784695ad.24.1797447390701;
        Wed, 16 Dec 2026 10:56:30 -0800 (PST)
Received: from spillway.. (d75-157-214-184.bchsia.telus.net. [75.157.214.184])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a66903sm53914515ad.39.2026.12.16.10.56.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 10:56:30 -0800 (PST)
From: Graeme Smecher <gsmecher@t0.technology>
To: gsmecher@t0.technology,
	bpf@vger.kernel.org,
	netdev@vger.kernel.org
Subject: [PATCH bpf 7/9] gve: free the frame copy when XSK zero-copy XDP_TX fails
Date: Wed, 16 Dec 2026 10:56:20 -0800
Message-ID: <20261216185622.5655-8-gsmecher@t0.technology>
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
and releases the original. If gve_xdp_xmit_one_dqo() then fails, the
copy is leaked. Free it.

Compile-tested only.

Fixes: c1fffc5d66a7 ("gve: implement DQO RX datapath and control path for AF_XDP zero-copy")
Cc: stable@vger.kernel.org
Signed-off-by: Graeme Smecher <gsmecher@t0.technology>
---
 drivers/net/ethernet/google/gve/gve_rx_dqo.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/net/ethernet/google/gve/gve_rx_dqo.c b/drivers/net/ethernet/google/gve/gve_rx_dqo.c
index b4dbfb1ba39b..a2dce3f01e2a 100644
--- a/drivers/net/ethernet/google/gve/gve_rx_dqo.c
+++ b/drivers/net/ethernet/google/gve/gve_rx_dqo.c
@@ -669,6 +669,10 @@ static int gve_xdp_tx_dqo(struct gve_priv *priv, struct gve_rx_ring *rx,
 	err = gve_xdp_xmit_one_dqo(priv, tx, xdpf);
 	spin_unlock(&tx->dqo_tx.xdp_lock);
 
+	/* With zero-copy, xdpf is a copy and the XSK buff is already released */
+	if (unlikely(err) && rx->xsk_pool)
+		xdp_return_frame(xdpf);
+
 	return err;
 }
 
-- 
2.47.3

