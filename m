Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797089846;
	b=Zrw99gPJjs4r+I+Dhh/CV/UTiHZBtNJPmYRwbZ9gKFLL/oZBrEDXOyw9YzGAY92wC7eJ
	 N5n6KL8xMFKDpwUFg4JGJ+alprQ52wBvQZ5NlC8A+l0tbRQ69SVfTG0maTv2kIfF2PH2q
	 vBJHb4yy+yxm0oBp7Xfsgg4GhHIZaLUG4DFM5tmp8nwIu06WVVdbcUjq9OZECw1IwEp93
	 F6jSMBPYM1KEPMD6uqARnycRiew5/TVp+9fE/D3w17LdCN6NBXtPD6trnA3I2bkY8F29A
	 9tARW578BfJcIjxFPRNmEwneesKni/wH6zwk/ymLzKRZWkV/Gw0c4QiEw7zBaTUVzdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797089846;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VLnVmsikdFxntWaRGqYm1Xl4szEds6zUeL6QhJTyZFE=;
	b=War4LmN3ZflK0QeBpkza54OJSykgjQwWVRERiZ2pDQ9IndrpO3/U+Tu3Z9eQJTKJ5CJH
	 YyG6VAJHU8b5jwDRcMR7jqIVd+n1PjNPZKef+nkb+5d5D21mhUJZVm4YlC2TodaCgozJH
	 C3TX6S0pVcY26hfCpKVfTlt0LChYQrPBA4tF0yAMv0ffq3HEYTt69dBcOfcB2yBhgwMic
	 V+XcEhLA2vZFlnZW5hnMjP1cdi7r2T7r/jJCOICLFoC8yupX6qrTPU1XZKC1m07nOFOHb
	 sswDdQ8WtMG4v4ziCZk8uXHYyEus0P4oMVAxtT38dMPMnSvizS/0VPqe+Kj15V2YOUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=spe8kR0j;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D0FB606A31A
	for <bpf@vger.kernel.org>; Sat, 12 Dec 2026 15:37:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D0FB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=spe8kR0j
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38692f62b22so2743714eec.0
        for <bpf@vger.kernel.org>; Sat, 12 Dec 2026 07:37:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797089846; x=1797694646; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VLnVmsikdFxntWaRGqYm1Xl4szEds6zUeL6QhJTyZFE=;
        b=spe8kR0jbo4u2XwqAOBYsKYIebHXFGAXGDhP9/+lzWnKGfn68NUZ71IX5iLwDUlCX1
         Hp913s9MKzHjr7a1S1NqcFVv5jXU0iR+jU/vaieU+yI8+qRjcVROwJOCFFEZkbZtriJ4
         Sk+tD535q1bQOzLLstlz/AojZpn6x1bbCcC8yI7KZDPHE27kr6q9uhiVfhe4/SrF/iAA
         Kr2KdigZrIYLShG/SL2ejVZaVQv0jYCawg/X6/vaGKgcFicaJwd+9rChryRG+/+8TyBj
         /ukT7DjN94+BvhFxjn82C9t5AcwhzRJW5r0B3gzma/VEVA4Ya6QcjWSRHaYFyU/OTS2q
         HPAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797089846; x=1797694646;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VLnVmsikdFxntWaRGqYm1Xl4szEds6zUeL6QhJTyZFE=;
        b=fL2a2WptzRTVlrklPGvTXU2sV0zLqVGix2L4aKGO1kbYSN9vZnvLks9AXbLjAIQMAw
         U9xAJCDzZ8skQEQTVDpC0ozBVhg3zq5v2fvvy7c/fzuzUgm2oTECQiwG4D/72zCGnPNm
         uWZo/roxUtF4PVaSjwbDroCNgp2RBIeYe2yBPBH6kgOLkpoLeRo8116iMmTW0Z8j7/z8
         Xk1GIjA0+l23Hv/+J3frtPebUh3FDIZLqFB260njE/tn8wflGh07VX4W87aCrUySTKFI
         DlNP9sJtqhR+WT5Bg8JGRj94jnt+payf2F0MSINXCawYBW4G+JSGabFdaI2F2o+6KSqi
         vhCw==
X-Forwarded-Encrypted: i=1; AL+hErHq4XjNDQdX9Onnug9dGhlo0Vker4XOYx5R+PPa8W5m/Vsr7LPjIEyDKxw7dCIXrk8hdJc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGMIUvTh8MU3IjHejT+jT/odRZQRXKS58VW4JaOwt8BobDbgV5s
	Jo++on+8uJKY8akNlb4t/3658rXZtW199xh/tdN89IunYKLxdRc+33lB
X-Gm-Gg: AZFdTZfnx0TkwZ9eDE7JE+ZBGmR9ZQIOftz6Xwpnfsqd5/NbpMwkSd8+JA10cOLRUZs
	/6WNniB9nuF749uUNrpJJUkQNUruuCo//w7cR4cLa4PguMmlHJ6gm4w+mDZYDk3iwbEL8FFymkT
	KWw453Fn8E0K4QV8H/r6xBznvYzs5Cq5KOlR3V5e5kcOwTahRsyJF6QTDspvcUzw5wmQgegdYES
	Jzi3Cob9xfHtv0kx1xIIQfMDpn2BcxkFOFaBmr1sqrbyN5f95ALyiqYvCuuO4l4FCejuqCRzITJ
	KhpL80WBGBYQIaxGMB6/KwSjI6r79cGSh0mAsgmkwwr5J/xAXw9W74DDzc62fksvC8Q1igzGH/p
	2MSP4QPsMu/HmXTNF/Fl/61pBBDU1YwptytQAEQEVpmU/pTiG5paFlLcVNJdpcnQOwBjGk89Aja
	tCNlu0rboJZWqbn90liQnrDLvN4wyWqF4sKOoUupLJ0WeRlQCsVgwNvLq8/acSlATNbVgOZSniC
	HpK6SaCWhPclFLkIIS3dUUq1QvlFOPu40W3dfBJCdMe5HqfTU69lfO08qdO9RWJo4tsa5rlMRRe
	wLDCio36SwL/7yq4PcNPVxeWLJwPUhqUbw0+SWuC8LXELrjRwAuyn9/E5pCNaaR3ol0=
X-Received: by 2002:a05:7300:7304:b0:389:e2ab:16e2 with SMTP id 5a478bee46e88-389f631281emr2393998eec.11.1797089845534;
        Sat, 12 Dec 2026 07:37:25 -0800 (PST)
Received: from d4082dd914b5.tail196be.ts.net (vldb.skku.ac.kr. [115.145.173.180])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f7288d2bsm9497461eec.3.2026.12.12.07.37.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 07:37:25 -0800 (PST)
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
	Mathieu Xhonneux <m.xhonneux@gmail.com>,
	netdev@vger.kernel.org,
	bpf@vger.kernel.org
Subject: [PATCH net v2 1/5] skbuff: add skb_clear_encap()
Date: Sun, 13 Dec 2026 00:37:08 +0900
Message-ID: <815ca4e705df99895622135d9a8eefab0c40bc61.1797024885.git.kyuwoncho18@gmail.com>
In-Reply-To: <cover.1797024885.git.kyuwoncho18@gmail.com>
References: <cover.1797024885.git.kyuwoncho18@gmail.com>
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

