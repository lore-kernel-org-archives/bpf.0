Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797264799;
	b=5BcMfI3aag8jCRCpq1tf3ogdomiLf6B7ten7Brxa1gHqlaYx8V5H4nZ33Fgf/sHetpyp
	 ksNFq3WslgMJvnlgjGshGxXirsMK/cxmWyWW0n+yOzpHYu0xLTsxz+dsWFlr7ROLM+muS
	 G/0zncUFITHsGwdcSyT0U63byBS5hoPnLjpIOkmc5zfA8CxQd2f+lGuzWZ2VKnYQvc1TG
	 WXIEsEpE/JsS6vsI2ws1K4GFUPPbt9XORXDMJkgmauqW7fWE4CeTSm7+K88sR3qx/J64R
	 /KKUztHxynDirsy4vHI07x7z7UI1EVx7hrWHhMB8dX0G54qkBG382+ky9w1NnhYf+/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797264799;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VLnVmsikdFxntWaRGqYm1Xl4szEds6zUeL6QhJTyZFE=;
	b=ODEXY6NXFJHqSsqKFndFkW6MNKtOdBSi+BSnYCLbyM9fYyCdnMGUPN+ugJoHeeOzjr9f
	 nXDD46T4f+dJNzCJXPsZaTZvWv9kHkGIWU3RzbbSF2EpJ6chN5ZxUbghXXGwFEIdZRe9g
	 /+5m+cDaLna+RjR2WZeH1UDkTpld4jWJwyy4cB+KBOZNMGaaAcSFpSloc37NxQlgQMrcw
	 4BVvg5cZH/tRQgmOi+4hKfAG2KBsLBRZq/4WqBP11dgha2I0Te3aT5kGi/cmCPsrRZoO/
	 MIQFS6Y3BATcwpULGR+ndgUCZhtcyhbO5QFJFzbHfuZZWL/BATRh5ajv3qsox7HfTOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iMPpJm+h;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFCF2606A331
	for <bpf@vger.kernel.org>; Mon, 14 Dec 2026 16:13:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFCF2606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iMPpJm+h
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38a18d15c4cso1794506eec.1
        for <bpf@vger.kernel.org>; Mon, 14 Dec 2026 08:13:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797264798; x=1797869598; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VLnVmsikdFxntWaRGqYm1Xl4szEds6zUeL6QhJTyZFE=;
        b=iMPpJm+hXL8IVDWNeJmwQCF6TIgTEddpVq62v/I5uZZhTzGwb1dSFpwXDFEzu+3CgT
         G8ZGG2JpneQXNfsGb3ybbrBRADFiMheKr+NPfx+FN4hE+kJ18SRkkcDIsCJegeFHdHEG
         FVgQ7v2D1YH4bklmOVxOKDZ7hNsv7Rew0iI66ICpWvxKoFYeEesHxZyBzY1Hc3LAoszB
         wiTxD70wnuiw0suYX+Os6s/WoqJZQ9QMa1c0mzco8BFNzC9gIRej3GxnoT/IDzlf4+KD
         ZAU8kcx67fgNl2LJI2lMmgtGp+mU7LSkdmDtEpK1V6XasZmUc1/EPe704BLlN/iW0y2C
         +eYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797264798; x=1797869598;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VLnVmsikdFxntWaRGqYm1Xl4szEds6zUeL6QhJTyZFE=;
        b=IQGFAnCrhvgmmscZP9qaF8PSd6DT0OPBo7TJIPtp0VnZQT/djdPGfIGD3w1y3R1lWr
         RbJnJIXatPmcVNpOm0bnqRzwQVESm9uuo7ynqWes+jMfz4wo9Dq+KurMWZqiFsgIzwG6
         pErx3WwhGke2sOxNyVnIzjfKfWI4TY3v3AbZBC6lb9V9Qp15Uoh1/UKY5pyZqVO3Bnac
         hsgZFVYozoXh0Mzm36bKP3g89sVRVNvWvQv/OzxH1LPTr6grt+12Q2f57eZaJV8eUXF1
         eE4Sm71YAfL6GabDtIqO11XWNopNPM7dXd+UxstOjokdBOQ0yLF08ceSd+CEiopXBvbJ
         0DqA==
X-Forwarded-Encrypted: i=1; AL+hErHq3JAqS5qTxVmBwcM/SXdlm8/3dgprsyVPfe1M611lZR7SCSFa7UlTEsJCWkdthjDSJq4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFiFIZoSNgcLuKpbk/IsX6DQFa9Pas1jXTtWFMQ2aIdKAvCMM+0
	CNGQ2YZQxGXGIxkl/UPt/vHO8jnSjBaSVv94/Aro0yDw/Io6nHnhTBP8
X-Gm-Gg: AZFdTZdQeUBJZS3SXyNOk8Ldvz5DzU+o19KADvjgyGRcfzCOcNGOIdykJDYY8o+6TfP
	RG5LvXf3C8m52GvXcnXs1uU1PcsVQBVstMuht0yU/hsDW12ziD7MjHDh8urFYKZEpMxskrdJe5G
	lKBaGwaypg/Z7eUwIXWysjx6ab+L48TKFqaVEJLW/3Z6BD3M2QQy04/QDdEwsD9lscOIGxhfUTl
	eXtbztnijEwgoAQqAsah5wGovQEa6UaZZJjdZ6gJz/gnSeER7QhYvD205NXBAtF9YBQZvgyZXQD
	LiC8AGGyILKoerT+E6nhFKZwpp7zmExl9SuFW2kDqjB7lmZFYGLccB0PQPW2Nqh/XJv9TX85aWc
	0sgHcmr1M6VkkFpH6RhWcgd1HU3GVgnxkLpABv/uo2Xu+oq/W5l3zQ5NAYHjSol8ZnxPwY4HloC
	hotxcw/L5sPVs2PTEwh4dsh9mQMmF8dmUwdnz231HrZycNnBuHFSWx8llHMSxraoY4deLlUF7+h
	okrI1lkz0mtpI+r7xzxaBKTaMAW2BKy+J4tNSSVflAoGyt44qUQTtVr69a8LYqoMHisnn0Owuof
	VUO2FQkr9xvi5oH37BufMFUHO+freqEuerqafhI+94mWNOxLiZH9vSV3N0v7jBc77tY=
X-Received: by 2002:a05:693c:a7a1:20b0:38a:36f2:2331 with SMTP id 5a478bee46e88-38a36f22796mr359640eec.6.1797264797670;
        Mon, 14 Dec 2026 08:13:17 -0800 (PST)
Received: from d4082dd914b5.tail196be.ts.net (vldb.skku.ac.kr. [115.145.173.180])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76aad68sm25985135eec.12.2026.12.14.08.13.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 08:13:17 -0800 (PST)
From: Kyuwon Cho <kyuwoncho18@gmail.com>
To: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Ilya Maximets <i.maximets@ovn.org>,
	Jiri Benc <jbenc@redhat.com>,
	Edward Cree <ecree@solarflare.com>,
	Edward Cree <ecree.xilinx@gmail.com>,
	Jesse Gross <jesse@kernel.org>,
	Julius Bairaktaris <julius@bairaktaris.de>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	John Fastabend <john.fastabend@gmail.com>,
	Stanislav Fomichev <sdf@fomichev.me>,
	David Lebrun <david.lebrun@uclouvain.be>,
	Alexander Aring <alex.aring@gmail.com>,
	Nick Hudson <nhudson@akamai.com>,
	Max Tottenham <mtottenh@akamai.com>,
	Anna Glasgall <aglasgal@akamai.com>,
	Mathieu Xhonneux <m.xhonneux@gmail.com>,
	netdev@vger.kernel.org,
	bpf@vger.kernel.org
Subject: [PATCH net v3 1/5] skbuff: add skb_clear_encap()
Date: Tue, 15 Dec 2026 01:12:58 +0900
Message-ID: <ff5d1c5c2cde5e1296dbdf2afeb02c4bc127b284.1797260836.git.kyuwoncho18@gmail.com>
In-Reply-To: <cover.1797260836.git.kyuwoncho18@gmail.com>
References: <cover.1797260836.git.kyuwoncho18@gmail.com>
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

Several paths clear skb->encapsulation when an outer header stops
owning the inner-header record.  Clearing only that bit leaves the
protocol union and encapsulation checksum state behind.  In particular,
MPLS uses inner_protocol without checking skb->encapsulation.

Add skb_clear_encap() to invalidate the state as one operation.  Clear
inner_protocol, which also clears the overlaid inner_ipproto, reset its
type discriminator, and clear encap_hdr_csum with the encapsulation bit.
Use the helper when skb carving invalidates all header records.

Leave the inner header offsets untouched in the helper.  A decapsulation
can expose a remaining nested encapsulation whose GRO metadata is still
valid, as with the Geneve GRO hint.  Those offsets cannot be reconstructed
generically.  The cleared protocol and encapsulation fields keep them
inactive; callers such as skb carving that destroy the referenced bytes
must continue to zero the offsets themselves.

Suggested-by: Ilya Maximets <i.maximets@ovn.org>
Signed-off-by: Kyuwon Cho <kyuwoncho18@gmail.com>
---
 include/linux/skbuff.h | 8 ++++++++
 net/core/skbuff.c      | 3 +--
 2 files changed, 9 insertions(+), 2 deletions(-)

diff --git a/include/linux/skbuff.h b/include/linux/skbuff.h
index cf6a8e64b403..c5c7e5e8cb71 100644
--- a/include/linux/skbuff.h
+++ b/include/linux/skbuff.h
@@ -2985,6 +2985,14 @@ static inline void skb_reset_inner_headers(struct sk_buff *skb)
 	skb->inner_transport_header = skb->transport_header;
 }
 
+static inline void skb_clear_encap(struct sk_buff *skb)
+{
+	skb->encapsulation = 0;
+	skb->encap_hdr_csum = 0;
+	skb->inner_protocol = 0;
+	skb->inner_protocol_type = ENCAP_TYPE_ETHER;
+}
+
 static inline int skb_mac_header_was_set(const struct sk_buff *skb)
 {
 	return skb->mac_header != (typeof(skb->mac_header))~0U;
diff --git a/net/core/skbuff.c b/net/core/skbuff.c
index 8ac7ad1378a1..aec663a3ff4d 100644
--- a/net/core/skbuff.c
+++ b/net/core/skbuff.c
@@ -7050,8 +7050,7 @@ static void skb_carve_reset_headers(struct sk_buff *skb)
 	skb->inner_mac_header = 0;
 	skb->inner_network_header = 0;
 	skb->inner_transport_header = 0;
-	skb->inner_protocol = 0;
-	skb->encapsulation = 0;
+	skb_clear_encap(skb);
 
 	if (skb->ip_summed == CHECKSUM_PARTIAL)
 		skb->ip_summed = CHECKSUM_NONE;
-- 
2.43.0

