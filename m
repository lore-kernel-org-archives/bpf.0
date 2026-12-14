Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797264812;
	b=WrMhg8HLGN3aB15K4guM6zZHj/cyECDfDaFt5MBT2pJWvJoVtFkIJNQxR/yu1d1/gRGD
	 0RhS9mKnv4UesTOWJy5u/PtTi47t4O7Nciiyhdd+mDH3sdZWXCfs79RHomHxygv7OL5Hq
	 0ZPjH2nGoXW/67850KXhffQFnLhfQ1PCus/gqLqgnsusIIW+FC2nNv/VOkiU7hNpUVb+U
	 UOKAomKWv6sNNB1k3NytoNWG/xiBajF9voLD6LplLB+KyISevzmIOJHevHVnQn/hKs8J2
	 6iE8MDLlszQOCP7Bnc5VIeyQJKqpczldjbCcgyOhaPgln1aYqzhZmSyzyfs4hpJt95Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797264812;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hjF8XldoY4bUpDJ58u7lCZ6DT9MfEOZTqTFCDvxewpI=;
	b=wz94qu4yyB6HlhWWBI4pNGxkMBbks7mdcJ7U8bIycHX9VTpKyULDGdg5Xd6uRi9fUbIC
	 fW1HdQh2WEPMKCZPOUf9opRoUd7IUjjVFgS+7S0cJqek58se2TKc3QJajI0DpIOiTP6jl
	 drq1mKGvj3AMprKjfVJiawwQh7mMDrJ2DFm1jYyy8WYzNblNk86ma75N/+vqV25fXlaZW
	 oJHeopDF5IQhtTsz3DcjSpdU4ahYGde2bzCqVrUhYseDVdXAI+kpFBwJnKYEu1aZETMmF
	 DsPOT+V6m6w6p8CTh6yn/v+wpD6TXWtaRNLU5yOh5rYbFZV0s5rJ59eiseJ6HcJQDsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rJloS1I6;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD93C606A31D
	for <bpf@vger.kernel.org>; Mon, 14 Dec 2026 16:13:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD93C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rJloS1I6
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso9127493eec.0
        for <bpf@vger.kernel.org>; Mon, 14 Dec 2026 08:13:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797264811; x=1797869611; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hjF8XldoY4bUpDJ58u7lCZ6DT9MfEOZTqTFCDvxewpI=;
        b=rJloS1I6I4F10jrlwvQk/8Xn01D10kHyhiTvPjbKBNQr8KJ/MDdyvBU0FWHYctbWT/
         Axd/OEHFsDt1mgvRoubhb7R+zjStATs2eMV1hngC27w/2qP/d2lmsZCsPEIQxfKE1oBw
         dy9Mu4fSf53vQ2lGxIJbS69XB9yq5p+JUHF7WZNBRROpdEFKTNSDm+dO2C0Nu5QYAscr
         0Ln1HV4dgwXc0fS/RE38OlB0nCxpwkma3y15yNF+1znmINsBUu/Vso7BNsfJh+xSzCI9
         vHIDA6p4bUkQ0Wlai1aRJTRECGikSE/7wdTvl4DnLHkOrbdhJvViBckRAm1DAXOSH6Bd
         xI3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797264811; x=1797869611;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hjF8XldoY4bUpDJ58u7lCZ6DT9MfEOZTqTFCDvxewpI=;
        b=ApvYmcBXcb9QcAu2yoCSjBPcb3s1usW5nt4iOcerP1zbWhMq3mrKKBQvB45zehIdKE
         t4VcLMi3PiI58b89mrFs9QZJwld6CtbZcPolOC4t4ul7bB5igKQMxzFg67xHlXUCvSwU
         1+gcotyy6+vkKpPSwN1W3wU4Dufy2dMswV1ZdQnywvuYcnAnu/yvzYBUcMSj+FfB6qOG
         bKitoUewSdQ+W1KB73hCS+nXU6X6LdJCXsxKQgGgozO6IBMjdzqlSYz506fBKeHtj1X6
         53QGF4DDulK79Y4RjWvnaPIhO1B02cboaEGb+CU5cMs0rHKAp5WKsY1MPHLkK6lvSX/+
         Epjg==
X-Forwarded-Encrypted: i=1; AL+hErH2ZnUm+qzHUgpOcwY2bi5H5XFrWcqYBnCYttGtmOePCDK2JJNt+hste5LhFv30+zRGNww=@vger.kernel.org
X-Gm-Message-State: APuU4Z/PNaqxPrkxDMetc7NCFnJsn81Ague8mS5uBDKuWyd0eCPoGDJw
	FYrEBRiWWmMjSvCYXAyTQ8MFQYrVWufLMjus7YTXMxeDsblNtPQSKFcF
X-Gm-Gg: AZFdTZdRcXby7byOz/mBh7tP4uQ5+ru+5MdoozjKvmUgTJADbsgBNEB02KMLqShP2G5
	JY2vl2wqdZOtZw8eeF48JWqGJmuNnsWxY9QDHMmtQYha3cKJKcAMbl3nOcHar/w5yNekQSklQYX
	QLwEhi4hR+z9CFQ+WOmEmO/xGAiD+Wl8ArpvAE0yN14qW5g3+wbJii7UZB4w9fIW6Re6Rki8OGT
	YFykPTIHCBhe1CjzyZYsXCN0gRAuXIzLGw/BFB0JVbC7yFVcgnYd1jMK3KKtNvoVoWLiA9uc2Tg
	asJCZGYgnUZB3A2vDUucFPUJkccG1Ii2j+NEQHwTYrDY0LQ8K5kl3O7syBC+hlmYKTS1fTL8edR
	nXT52QwxyiC2aCfvZq9JXwCKCpUdlMhN3C6nNQB5KIMdH5w4FlxNuCLcav24gyeDOKq7Zf7VQ40
	S1nQ32RlMnvexhza97XP05EOXEMHD7LUMbDn3P96WmpYQj1I3gzsTer8Y7i4Cj2wdqUvP4hFEhE
	gFhgkOyaOCQFgQr9n3NiLhE/DY3mWO8H1pqpERh/gqcOUvL5AIzafQaLAk1iIiXmrJhiqwJzBua
	+clWfEkdmrzXJIcOWDWXmJSy7FPjZK03VzNknfloPK5nwnzS5LqeJxENt1Ifq8hU0Kg=
X-Received: by 2002:a05:7300:3b07:b0:386:bb1a:bd09 with SMTP id 5a478bee46e88-389fc909177mr8751477eec.12.1797264810764;
        Mon, 14 Dec 2026 08:13:30 -0800 (PST)
Received: from d4082dd914b5.tail196be.ts.net (vldb.skku.ac.kr. [115.145.173.180])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76aad68sm25985135eec.12.2026.12.14.08.13.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 08:13:30 -0800 (PST)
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
Subject: [PATCH net v3 3/5] ip_tunnel: clear encapsulation metadata on decapsulation
Date: Tue, 15 Dec 2026 01:13:00 +0900
Message-ID: <b48e3008f9aec8ecd6d645e1bba6ef3c106abb89.1797260836.git.kyuwoncho18@gmail.com>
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

iptunnel_handle_offloads() records inner headers when a packet is
encapsulated.  For a non-GSO skb without CHECKSUM_PARTIAL, it then clears
skb->encapsulation so that another encapsulation replaces that record.

After nested IPIP packets are decapsulated, iptunnel_pull_offloads()
clears skb->encapsulation but leaves the most recent inner protocol and
header record active.  The recorded inner_network_header can then precede
skb->data.  If MPLS is pushed, skb_mpls_push() retains the stale offset,
and OVS fragmentation uses the negative network offset as an unsigned
copy length.

Use skb_clear_encap() when removing tunnel offload state.  This clears the
inner protocol marker and the other encapsulation metadata together.  A
later encapsulation or MPLS push will record current inner headers.

Fixes: a09a4c8dd1ec ("tunnels: Remove encapsulation offloads on decap.")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/netdev/179638227378.3146.17732161383387547386@kernel.org/
Signed-off-by: Kyuwon Cho <kyuwoncho18@gmail.com>
---
 include/net/ip_tunnels.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/include/net/ip_tunnels.h b/include/net/ip_tunnels.h
index 5cccf4c0e691..90f4c9ca1cc1 100644
--- a/include/net/ip_tunnels.h
+++ b/include/net/ip_tunnels.h
@@ -669,7 +669,7 @@ static inline int iptunnel_pull_offloads(struct sk_buff *skb)
 					       NETIF_F_GSO_SHIFT);
 	}
 
-	skb->encapsulation = 0;
+	skb_clear_encap(skb);
 	return 0;
 }
 
-- 
2.43.0

