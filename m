Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797089869;
	b=24tAX7I2mSacCfGoMCgnlBVm5xGm8bbbolQUOlNPIbB53XjeqFcrFpxCKIV4mJG7NxTS
	 4m6o8Vci49cYZCtV6JcgcVeDoo2IEH+stBtT6RKexaK65fqhZ8ib6iBcIkM3FXPE0Vs+p
	 wRHqA8gQDNvIcHJ45Zk+ynRb28lHT3oJ4elY2BC+iczQgDXTMzv2YMc03kDO8CzNEHwtv
	 zO0p46caUN78hMjJqu5Mh2oxB7lR566InR6XfBuNLYhSI+ti5m11wdwC7VdidB6kCuZGb
	 DkwsJGskYgEJSsRghseFVKBJAdVlZFO+pNuIDV/k9choJr9TrQiu8BJEfG0huPP1PFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797089869;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=B8rZ/hPQY65rwt87XRmHQq2SeYWYgwE2w+7cxp5S9tM=;
	b=vmqXc27Zgb2/pOLbxH/cEPEsptFlVXDhhuf58paK2qq9+9ZagxC4xGLeL3QUzGlgWVhs
	 Hzs7FCqYEQfu7MTKH7N4g/PQVNi5Dx/W1xPtox0hLsWpxNFMUdEEQEPuatSDv/0U+ua/Z
	 NBXT0droIWbDaOwd0FpVBMGnXGcUk9z8Q3P4jKOEhjX/uZkdaZ+SgJkCXdTvN9v7u2gw7
	 6XS/rMQTnXBp6l19UTtShW/OpB0++1tLuGnno2iPdxPTmz24DO66l1SLd/a3tpxOHREhB
	 IzgdHjyhqdZPxOkYJlWaOKMCIrhXqWlHPDitOSWHy74mMIbyowdRPg3f6cRNcd9atRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zoXKuhf5;
	arc=none smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 599A8606A31D
	for <bpf@vger.kernel.org>; Sat, 12 Dec 2026 15:37:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 599A8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zoXKuhf5
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1b5d5f3d5b8so1631098c88.0
        for <bpf@vger.kernel.org>; Sat, 12 Dec 2026 07:37:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797089867; x=1797694667; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=B8rZ/hPQY65rwt87XRmHQq2SeYWYgwE2w+7cxp5S9tM=;
        b=zoXKuhf57p6njYJClL/w7W0uPzlhobY5FMXxp9b8wBwHxWSCiAVZDN7yZH6qu1WCYb
         woBT6bl1IgoFF/NbFPBilALJPSTAxmi6sqcx/L9DeVXQd8bf7b2ghacm7XH8Za6eVQkG
         BqHJjm+CPt1YB6ehRxhsJdL4ccHhUORjr5b3KzzvX1ESWKM6eJflFP8LtWWR9MBi5Ae9
         yi4YZQlm8qQObt0wx817FyKaOggxYjkquauPPTJ4/AafoPL3y4lLgtveRJZTsKMPMeu8
         +lB6aji0UEbTbb6RayMSXLBiiS7QQMYpGBb9u2RzW5fYMCWYc9Fs4uXF0Mk2TDPSs/mh
         ldTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797089867; x=1797694667;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=B8rZ/hPQY65rwt87XRmHQq2SeYWYgwE2w+7cxp5S9tM=;
        b=mMK+ISzut0OgFAznvEz8RfPmSdVBmQy7xPPRQnSKYOY9MYiyVE1fvEK/OcNQgLE1Zg
         pU+yuapt7G5zYrOn9iK47OIj8Wc/5GCiV8ySx/sJfHCFvubOfodmHijUbVJd/LZjY5oI
         Hp/aHF3KZ96pPey3pLsMNMg9HRfeNQyvmswdltGat+7Nlw3ri/VkxDEgrfM/V4hxRSnN
         5PH7ZoOeawBFy/C3NfMWvOn3LuNlVd3axM+isncwbcm8WGrUikAHy7qLmEPTO2xEjBGS
         AgJ/pZ0C+YNz8RKf/pDgf0oSrfzVY8QPOxbV7nLU4Z7tLmf84g0Qqh38Qu1uCd3vlLwV
         NApA==
X-Forwarded-Encrypted: i=1; AL+hErGpp2zx0olK1EIKrVoEx6K/pePNrs2A1TPpRRpzTA70nxBMYHJTmnMAzCp3erBbtUJeyBQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uETXCmAbakZdaqDEKTjOTZtEm91uouN6ar7TBUS1XUxBAs3DmFO
	xUChkJmb5EDzwxqznrGYOCk8E+p3VukpRZeqkQh9Sc14G2nuiQuSoe0d
X-Gm-Gg: AZFdTZePbYzfDato6vGsHaiQoQXZbsTNvTgn/oqKOyzE7eguVEMvaGNlq0Dn72TkDq6
	2UFBzxiDR6gF+adYU8CjcExBrFhYTYV6wKcnkpkgv8Tj34NC5od91IizU7/9/0Fhm9YZpSRaE9f
	JkAZXU2mxx/L2XYneQpVugKXuQs9DBdr4oM/E+YZHs+uxdG5Nb15yvetvJuhHYgAx25+0J/Gofr
	BDc473SMxk7TW495q+pVnBcBGeG7fCi5BI4yJZ14Mw7WZiz1rvhSc1EtBkgEQn7XIisJ1/V0s3r
	o7wO2t3jAbGi+uYw2NSTxkbmljIAoqYMX5q2qpjZLhmIte/jB/V+ZvMnHb/mmN/uepAuvwJfwOg
	e3NGmycDflrSlWEL+CS1CxjNmIhbCMx+M8+1+Su9ELt1jdoHLuEkY8yvH6Uiva+mRQEp82KNeXz
	vCRHggBJQS5AUBh5pek867bo318LiPgJMEe85GMCeL2vG90wH+KXvhNUkWWhs3awD9vCIAgXJLC
	E6QUAbmMkc2dCVtIQ1rpEpkfREzpIy3vzZPXswjdirNTw9dRKwP4hKUf2g7B3ZN1xDAJcUFIdcg
	d6TFH6T4h1ydXfAVPWlUOudsQ3rLVo/YOkL0xmzYQxxhu0DuqSJiRJXoTlL7BvxVGCiIMuY+Nt5
	wPjancDwCbhrh
X-Received: by 2002:a05:7301:6506:b0:386:b827:de97 with SMTP id 5a478bee46e88-389f63d76e3mr2392712eec.34.1797089867349;
        Sat, 12 Dec 2026 07:37:47 -0800 (PST)
Received: from d4082dd914b5.tail196be.ts.net (vldb.skku.ac.kr. [115.145.173.180])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f7288d2bsm9497461eec.3.2026.12.12.07.37.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 07:37:47 -0800 (PST)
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
Subject: [PATCH net v2 5/5] bpf: clear encapsulation metadata after decapsulation
Date: Sun, 13 Dec 2026 00:37:12 +0900
Message-ID: <e345da1051735dd38570d067b0b5e1f7aba7a0a4.1797024885.git.kyuwoncho18@gmail.com>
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

BPF skb room decapsulation clears skb->encapsulation after removing the
requested tunnel layers.  Its helper returns early when that bit is
already clear, even though inner_protocol can still hold a record from a
non-GSO encapsulation.  The End.DT6 action likewise clears only the bit
after pulling the outer IPv6 and SRH headers.

Keep promotion of the inner transport header conditional on
skb->encapsulation, because only then is that offset declared valid, but
always call skb_clear_encap() for an adjust-room decapsulation.  Use the
same helper for End.DT6 so neither path leaves protocol or checksum
metadata for the removed encapsulation active.

Fixes: ec20dee2f2c4 ("bpf: Clear decap state on skb_adjust_room shrink path")
Fixes: 486cdf21583e ("bpf: add End.DT6 action to bpf_lwt_seg6_action helper")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/netdev/179680550482.3148.3977482052125443948@kernel.org/
Signed-off-by: Kyuwon Cho <kyuwoncho18@gmail.com>
---
 net/core/filter.c | 15 +++++++--------
 1 file changed, 7 insertions(+), 8 deletions(-)

diff --git a/net/core/filter.c b/net/core/filter.c
index 4e1e1b71049c..84f26e256206 100644
--- a/net/core/filter.c
+++ b/net/core/filter.c
@@ -3783,13 +3783,12 @@ static void bpf_skb_clear_encap(struct sk_buff *skb, u32 off)
 {
 	int thoff;
 
-	if (!skb->encapsulation)
-		return;
-
-	thoff = max(skb->inner_transport_header, skb->transport_header) -
-		skb_headroom(skb);
-	skb_set_transport_header(skb, max_t(int, thoff, off));
-	skb->encapsulation = 0;
+	if (skb->encapsulation) {
+		thoff = max(skb->inner_transport_header,
+			    skb->transport_header) - skb_headroom(skb);
+		skb_set_transport_header(skb, max_t(int, thoff, off));
+	}
+	skb_clear_encap(skb);
 }
 
 static int bpf_skb_net_shrink(struct sk_buff *skb, u32 off, u32 len_diff,
@@ -7177,7 +7176,7 @@ BPF_CALL_4(bpf_lwt_seg6_action, struct sk_buff *, skb,
 		skb_postpull_rcsum(skb, skb_network_header(skb), hdroff);
 		skb_reset_network_header(skb);
 		skb_reset_transport_header(skb);
-		skb->encapsulation = 0;
+		skb_clear_encap(skb);
 
 		bpf_compute_data_pointers(skb);
 		bpf_update_srh_state(skb);
-- 
2.43.0

