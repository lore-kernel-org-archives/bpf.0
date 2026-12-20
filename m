Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797729622;
	b=Pz5KlzWbVDTMWwD1Lm3RumSrvpRxGP5NejnFi02MR2+cpc2ExV2ygGgUU2Br7kZF4ur5
	 oK9O5BziF+3AYTkcoG3rOoJMsbx5rEDbYEojlSiBpdWtKSXXT98+VS0l/BWsUo9YyZtTg
	 yHg81MwczZ3jC6tHDQHypDL5Bby9uMZlGv0MIaIqJJc91Y0Tkhtp3afEz7zCSfUHI2qgZ
	 k0TsRaUggyjVPI7m/C7VzIJOcVdpyueuxMUP8GShOeZxWo90nQXp+N8uieyDplIN1Lc5a
	 oMEhZeVBKi8EX5nKRlUlDxyxbmQTHRAy+gIEqHuE4/8Ve8qLKdKVjW7KXxMC4SPKDaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797729622;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=F5NKLbh5/4+rWTsR59ll7fSWo4W1HLlIy6IZXCOnBaw=;
	b=TUw9XC8VDKfy1DYLMdXzQa1CktjBaGe0b7x4MoGo+J43Be3PrT/NUqbQsQWNlkwvJ3Um
	 Nx7Ob0I+FY4QlDDWwgKKzT9CxklAKOdOFqIB7N92JOqAr5iDz6Dr1dLXpkTICasfyCpPr
	 9ak5ZVjHdlZ5F/x600FCbeK66Z6RQuiSZEPCj8IFoi3Tycm7v5t+17rIKypGY+/JbPerm
	 NBM+Nr7Eq3g0X/vaSc2OeOb8D4ttgSRrlGfEVxD/V4wY2GDf2y/ucHcMwo2nYlBxcQxBm
	 oLVLK8yPWqKcR6kVjFpR2lZW2wTb+UJoTUxoQRnHWVt85f2xbYltWrTsKkrOSj9iUDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FzPt8p+D;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97E3A606A332
	for <bpf@vger.kernel.org>; Sun, 20 Dec 2026 01:20:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97E3A606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FzPt8p+D
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-386bd881d39so6610220eec.1
        for <bpf@vger.kernel.org>; Sat, 19 Dec 2026 17:20:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797729621; x=1798334421; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=F5NKLbh5/4+rWTsR59ll7fSWo4W1HLlIy6IZXCOnBaw=;
        b=FzPt8p+DeKEQii+WTPIQCWyJEQTxDxg6gxMEd+Wa7r7becvZi6ZPKr7it/eGd7kD0r
         j39gE8oD9GgSu74lQitcC6tTeBUm6iZnLwLvmuEdG7Pks97X9/qY5ca5dyf6VAIUUNdv
         0F2fcYQ4rJLnePH34xLdrIVqIaKXZ+vD1x3U1ixT5qySvuqakhUVAV8zDP/8eoi5apWD
         59TTUqHUq6aQytq7FuP7KE6bVQ/dmnkO8ILXryZbO6GvZ9b1nWRmnHrcm74QERROmfe1
         g6q+ZmfNSufoS8TuLZmo1RlOEP4WVklIp8uwF7GoMT9263JJHO7Vj1awRmvMiMdC2MLR
         OD/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797729621; x=1798334421;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=F5NKLbh5/4+rWTsR59ll7fSWo4W1HLlIy6IZXCOnBaw=;
        b=Y95d14unnvXBNGT4UpAFWGhviQjZjRoHbTgAgvhorxVD38s02Ko4Lvu5cbxcOISHuZ
         F7Ay/z0Y/FAuP4HTATXD59gm/LLJRP1OwSDDtsbUeq+KDGKOs57BaSRIRoPoTMHQUr4S
         Nr1VEMio9HEMcBrpkKnlkk1T2zDWP+I+xqM7uahymf7IKZylPSypRxqk6OWlvdK7zT95
         meuhM9GoV0x8KvdC/wROB2GLChTDvgVhKB0FcLfzJ6sMLzFEYkI6HwmZzWZaDzlFWAlp
         klaGwUpf0jAtO9td5YsptEn4depRgQLA32qmInHqypvauDg0AHUslUm6xlq+qaIoou7F
         53QA==
X-Forwarded-Encrypted: i=1; AL+hErHTTGwFm56hTvjPGgFhjjoy9I84TO1xRHuOqA9LSF6m1i5TP9VE0XPwlrTiJ5wC/dE9dUo=@vger.kernel.org
X-Gm-Message-State: AB4q+uFLmvKC/CNtDPnEhI1e2+3gpFSmWmoASdCoJOK6O6aAr6d5Gxgg
	gbD/78FPJ+XxwyU46Gdx/ZYyHhSd+59dFxiGC02+NUQhwBBCLBF8HTgg
X-Gm-Gg: AZFdTZd72656u6EMjI1GAVKbGFyRnBUyRB4xoDd6TKloLLQFS7Z1gCdEoGdgvVCwUWC
	NFlAcACxx0P2T+Wbf5BR5iXBye9KmTXvE9sfJtcXaWCgWL17VA4jFvTzX3e2VY1zHStrH6EzazN
	eREc75l/L7YwMjV6hwRIoB/LoiGej2gX0RLR3MA/esrqpoI5cBL9viFqPv7fyzlsGHWYGyc3kwx
	ytKxv9iVV2rdraTvlfNKQB45Y276sOF2x/mZh7eMTP0Zzx4kCSws7zNhCWC4/Ke1k2KcldMxCzL
	bS0PpW2EAjBXjbPYez3mdGVUxhQugMFGFxR8hlwuIzw0xwxSV87TXFn+dDEBJdaxMmBwnw+dRJH
	e3HZkuKa+czOFI4PulZ9bp2TGDcLzxq7xUuTgsCT1Igqe7VBDh/hv+dCJtD2tOUsoTgj7MEJqQV
	NhwnC9P7iLqWDVSn8FAd8F6QHU0zMNVTPqDAy0Wpdy3dGi1Z6VX/Irq9uYlPkgfX2XRiTDlTItW
	fw2yiX6V0BB+Otkl8LEc9suQfaHV2rRWFIhosfvDYKf+lUDx8b2jQefxdm2X3mp3U5+9v92lYqP
	CnH3qPZluUfnIwpWDsGaJk7vYMaisvMpJXakXzqPWp1wAhlhdfZ3MEU3/LWWdCw1PETGQgPXNeW
	ZkRSuYBuajOaJ
X-Received: by 2002:a05:7300:3b1f:b0:386:da66:671f with SMTP id 5a478bee46e88-38a9cfd5802mr4211403eec.28.1797729620668;
        Sat, 19 Dec 2026 17:20:20 -0800 (PST)
Received: from d4082dd914b5.tail196be.ts.net (vldb.skku.ac.kr. [115.145.173.180])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a30030bsm11042697eec.9.2026.12.19.17.20.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 17:20:20 -0800 (PST)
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
	Hangbin Liu <hangbin.liu@linux.dev>,
	Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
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
	bpf@vger.kernel.org,
	ipsec@lists.linux.dev
Subject: [PATCH net v4 1/6] skbuff: add skb_clear_encap()
Date: Sun, 20 Dec 2026 10:19:59 +0900
Message-ID: <8d4e9dd04e82c0546a5b50b0efad2d622cd8f96c.1797722463.git.kyuwoncho18@gmail.com>
In-Reply-To: <cover.1797722463.git.kyuwoncho18@gmail.com>
References: <cover.1797722463.git.kyuwoncho18@gmail.com>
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
type discriminator to its zero value, and clear encap_hdr_csum with the
encapsulation bit.  A later encapsulation sets the type again.  Use the
helper when skb carving invalidates all header records; the following
patches convert the decapsulation paths.  xfrm_output_one() also clears
only the bit, but it removes no header and is left alone.

Leave the inner header offsets untouched in the helper.  A decapsulation
can expose a remaining nested encapsulation whose GRO metadata is still
valid, as with the Geneve GRO hint, and those offsets cannot be
reconstructed generically.  GSO and checksum offload ignore them once
skb->encapsulation is clear, and skb_mpls_push() records new ones once
inner_protocol is zero.  mpls_gso_segment() still looks at
inner_network_header alone, but with a zero inner_protocol it fails
the same way as without an inner header.  Callers such as skb carving
that destroy the referenced bytes must continue to zero the offsets
themselves.

Suggested-by: Ilya Maximets <i.maximets@ovn.org>
Reviewed-by: Hangbin Liu <liuhangbin@kylinos.cn>
Signed-off-by: Kyuwon Cho <kyuwoncho18@gmail.com>
---
 include/linux/skbuff.h | 14 ++++++++++++++
 net/core/skbuff.c      |  3 +--
 2 files changed, 15 insertions(+), 2 deletions(-)

diff --git a/include/linux/skbuff.h b/include/linux/skbuff.h
index cf6a8e64b403..c43b3c15be5f 100644
--- a/include/linux/skbuff.h
+++ b/include/linux/skbuff.h
@@ -2985,6 +2985,20 @@ static inline void skb_reset_inner_headers(struct sk_buff *skb)
 	skb->inner_transport_header = skb->transport_header;
 }
 
+/*
+ * Invalidate the encapsulation state once the outer headers it describes are
+ * gone.  inner_protocol_type goes back to its zero value; a later
+ * encapsulation sets it again.  The inner header offsets are left alone, and
+ * callers that destroy the bytes they point to must reset them as well.
+ */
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
index 81d101efb8ce..e514f5d1d857 100644
--- a/net/core/skbuff.c
+++ b/net/core/skbuff.c
@@ -7053,8 +7053,7 @@ static void skb_carve_reset_headers(struct sk_buff *skb)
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

