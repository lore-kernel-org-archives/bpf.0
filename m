Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797447392;
	b=E/SUs6+dw3dCqscBiP/luH5u8KSQpeHzTAx7mLg80JLrl6bau1+uqiPdiiWFZOFfjxsC
	 SiwUbA2r+AsLkb3tKPQd04N8JUtb0gjmUTWKDYH4eRAJQ2PDfN+tCCgSq/Wlq1PDGRQ6s
	 ZEWcpqayj1DOSJsBkW6MBWdITz+E57wGdbuwzXSzUJWX9WXE7H2bdf0WkOy0rrsCiEVaW
	 e1olrMmlJMkcZiRQMJGFLP5RmOYCqdgsgf34nRO7fjce2PwB4jpK5af+vprrGljTW+f+/
	 XflX7fj2LqMZ3wXe3g+jZ0c2vMekd5/vfduMztgnFmF0J2ovVCn8LKPaLyLRaUQ2+gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797447392;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6h0B70ppdrShs8m96/DI0aaMVZnjCmBwkN9ot531hIo=;
	b=YS6xv/m0O35Qu4je78yPm7pBrFldh2PFFFLn1cPbxoi8bt/hZdaqqKJmpCiKqo0oZDAS
	 MAwLLwPzg4bSjeNDcn/nceU531MotWIAnwI1Y3lZLvpyvEuBT1V1OxXdDVj0IiY56fnKu
	 S8h9QY4zC4hQNq8D34r/KhWaPrrfYsj/Q1/K4Zquu1n7bh48itCr8SXPFHHkZsq11jlCR
	 /BZz0nVxSOQEJI40bDpOIzkx5EH7fJ2c7ylUIW7C64RBJNyOX5fyOdu/gW43jHbqBuZMV
	 BoErR59dVqBkiuTFfUUjWZiTYROtDLfajHpZQmnqKBfsvRvaqSEQAJaKdC+zKzGF6+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=t0.technology;
	spf=pass smtp.mailfrom=t0.technology;
	dkim=pass header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=GPxxRHIo;
	arc=none smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 451C2606A6BD
	for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 18:56:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 451C2606A6BD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=t0.technology
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=t0.technology
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=GPxxRHIo
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3b4cd193b50so1205017a91.1
        for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 10:56:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=t0.technology; s=google; t=1797447392; x=1798052192; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=6h0B70ppdrShs8m96/DI0aaMVZnjCmBwkN9ot531hIo=;
        b=GPxxRHIoVfQ0VDsnYxxd669lRltNC2+lww+dn/pIMqbWcWgYZJ81okQwn3FTzewH/f
         n/dPYqXukJKXluMkk5tKDRBF1N6opatRtfj9AAdEklBwxUfVjVrB99nvx5YoXNBQvZin
         gLmwP2fslF252pnv8Wkxkz7i5aqNXZi271eO/lZ1yY8PZN021QrCQ/1OQhYpH+4TgePJ
         61oPdmYGUatzbh7FMVrvT0hwupK0rTKm72PfVKx8NJ7qGBonKSaV0YsGXQObr3dqlxV7
         Yl4PdLwvQgBIctKe2PwIOX4Aw7al8OtNRwv1hIWd3YkGxqjtyUY1CknHO5chk+auZzzY
         ccGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797447392; x=1798052192;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=6h0B70ppdrShs8m96/DI0aaMVZnjCmBwkN9ot531hIo=;
        b=De9OtEhvCWfFEAzz8XWFeo571F8K18uw9jglkKcr3pp/nwwK4uLl2M4FxU4eba26py
         QEdf64RrgTlPQmCCsNupjLzdRic/CsR2GVUxHSst5+9ssAbG58l/0kOifMiCCG+x+MER
         MSurEImIig/zq3EF0gq4Eij38o/7NBDFV0BQGieJJFsgVQvoA3GZwt4KYRjPzjBS8Xx5
         sCpPKHbCr6tOxdbR3ktV37eSjpUA1TL87gDAJvjU9nq+vsxG1VYiUL7VIU40Vk9bRvfM
         Mf4aBAOok+5u8y3j0fBrpjXEaOtYzOekGDLCCTT+9XSjg7hE7NllEBxq7/k/GBosbuOi
         OzQA==
X-Forwarded-Encrypted: i=1; AL+hErEnnDjuOS7eK4vYNpTrX1bnqfU1wly+7B4C8fhejY1S2DPZs0wsfpEseoJSm2sjRfnbAJ8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGWQayouz+5Ivgx4VK/jHc12Q6HWJxXHpqcCgpzo7ZnrHzeYoKT
	ig+xBahnxAwoJh8U0M46dXnabv/t1SMKN87RVe5qXdDsVF8Kfk+BB+HXuFfbtmsM0Zg=
X-Gm-Gg: AZFdTZfKQMzubee8WuU351AhkUEaNT6MkOZUBCQvHsGOlMGUxDnnN/aWkAJtPA+phl+
	WA6+Z0I3ACpGnyAoz4Xcuczt4+p7uaF9/zC1NyH1dRCdUH8nNgjK34V3t+gHGDE50+z1xRqs8DX
	gaA3NHjijE9FcX/GYn0LCiWzizSO4dsaQzgbncbDNah32/kDQ1sSvDTzJLT+1mnBEPflmRxvEAo
	IAWrh/MTrcpLsS1qMi5j/oHyKCoaRWqQHHLGAmIlv2Bzn29rXUROEWkgVH4xAiZN9F11LobP3yY
	2nNtHgpZU4mpi+Hof7xSdpEyOYU7D3LHl4uytPvGnYCCK7BR96Zd2Qqy5N+eC/R9X05Nd9iLbfc
	p+PTiCobDnzYOBsBZh2eAWW6Uy/Fta+JpV7Nbqm4vUo8aP6koZOCp0u2Fe4ZmrBVBBRnBFlebUl
	XyJdmLER22Ufs5scEMBKHypr6FFIvWjjrSZAcSnUM+aT+1WPRcPQS6iOAuLzsOY5ZNI9bNcpXaf
	c+oA0mdYFBNgJgH0D3Cmo6j7z/OJ6edI2nTpxyaXiKaVedmupIroqnJd9cR1DGJTWdWLrWVoSvS
	j8a8tewRBtXNOiNYyNjqUPhnmpPu/T9aCd3IAT2jYJTljS5Al+/zi8/9qqC/axst4eTFxgo2Dk+
	GFXXFmnfpfRBxEy8=
X-Received: by 2002:a17:90b:3845:b0:3b9:4877:abda with SMTP id 98e67ed59e1d1-3b94c73a09fmr2918336a91.5.1797447391686;
        Wed, 16 Dec 2026 10:56:31 -0800 (PST)
Received: from spillway.. (d75-157-214-184.bchsia.telus.net. [75.157.214.184])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a66903sm53914515ad.39.2026.12.16.10.56.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 10:56:31 -0800 (PST)
From: Graeme Smecher <gsmecher@t0.technology>
To: gsmecher@t0.technology,
	bpf@vger.kernel.org,
	netdev@vger.kernel.org
Subject: [PATCH bpf 9/9] xdp: copy frags when converting an XSK zero-copy buff to an xdp_frame
Date: Wed, 16 Dec 2026 10:56:22 -0800
Message-ID: <20261216185622.5655-10-gsmecher@t0.technology>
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

xdp_convert_zc_to_xdp_frame() copies only the linear part of the buff.
Multi-buffer packets redirected to a devmap or cpumap are therefore
silently truncated to their first buffer. On ice with a 9000 byte MTU,
9014-byte frames arrive as 3712 bytes.

Copy the frags as well.

Tested on ice (E810): 5000- and 9014-byte frames now arrive intact
through both devmap and cpumap.

Fixes: 24ea50127ecf ("xsk: support mbuf on ZC RX")
Cc: stable@vger.kernel.org
Signed-off-by: Graeme Smecher <gsmecher@t0.technology>
---
 net/core/xdp.c | 39 +++++++++++++++++++++++++++++++++++++++
 1 file changed, 39 insertions(+)

diff --git a/net/core/xdp.c b/net/core/xdp.c
index 1d679e8fd649..f4c327ac8f45 100644
--- a/net/core/xdp.c
+++ b/net/core/xdp.c
@@ -607,6 +607,45 @@ struct xdp_frame *xdp_convert_zc_to_xdp_frame(struct xdp_buff *xdp)
 	xdpf->frame_sz = PAGE_SIZE;
 	xdpf->mem_type = MEM_TYPE_PAGE_ORDER0;
 
+	if (unlikely(xdp_buff_has_frags(xdp))) {
+		const struct skb_shared_info *xinfo;
+		struct skb_shared_info *sinfo;
+		u32 i, nr_frags;
+
+		/* Like the head, copy the frags into order-0 pages, so that
+		 * xdp_return_frame() releases the whole frame with put_page().
+		 */
+		xinfo = xdp_get_shared_info_from_buff(xdp);
+		sinfo = xdp_get_shared_info_from_frame(xdpf);
+		nr_frags = xinfo->nr_frags;
+
+		for (i = 0; i < nr_frags; i++) {
+			const skb_frag_t *frag = &xinfo->frags[i];
+			u32 len = skb_frag_size(frag);
+
+			page = dev_alloc_page();
+			if (unlikely(!page))
+				break;
+
+			memcpy(page_address(page), skb_frag_address(frag), len);
+			__skb_fill_page_desc_noacc(sinfo, i, page, 0, len);
+
+			if (page_is_pfmemalloc(page))
+				xdpf->flags |= XDP_FLAGS_FRAGS_PF_MEMALLOC;
+		}
+
+		xdpf->flags |= XDP_FLAGS_HAS_FRAGS;
+		sinfo->nr_frags = i;
+		sinfo->xdp_frags_size = xinfo->xdp_frags_size;
+		sinfo->xdp_frags_truesize = i * PAGE_SIZE;
+
+		/* On failure, free the head and the frags copied so far. */
+		if (unlikely(i < nr_frags)) {
+			xdp_return_frame(xdpf);
+			return NULL;
+		}
+	}
+
 	xsk_buff_free(xdp);
 	return xdpf;
 }
-- 
2.47.3

