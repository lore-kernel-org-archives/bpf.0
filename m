Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797619541;
	b=fPCRXEDbQuQDugAWXXGO7MFNlszs22FWqZMViiJNZrbKaGY/BPOQ6GrJOVPFlsHpY73/
	 QhrHMt/B2P1a1Ro6iAfR0UNLJpMSy3TgWkj+dNOThJTxPiho8mruxGyaoUa4Bpx33t8O5
	 omCF3Jm31FtQhe4B2kRAvD0ZctbL0NUvvLMPE/AbjTzvpK+mBfrQaWm4xCZK44d6HcsTr
	 zjSujUDuvJOCrBLjvkqLYIVHu85tsypEO7I+IvwMH8mWjhT/+kAJaXLw2JEnuWjeyCbxd
	 B9PJZDpgkyV0YMX1Y+rcl2LoqWBRGjKLWPcwqjM15uJN7LErrLxgXTf9F6IdQFZzSxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797619541;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=7U/gpmDFv//XrHLIT6k4u5sAPqZIS8XTYHY9iJkbAys=;
	b=1mctutXY713veAWWluefKS8kYCEjKGCizDrfV55pFVO8sOsHm31y6nta8IQz1Wy9R1C5
	 rk1QlyeYroR2eDIaEnQ85R538bHpmFOSBbR4DzE4UCd42PoFLsZltJEIvb78uhdkgaYop
	 oi1KP9UX8GOC+BDybpNEcLb7EpUB2edExC0eMQrNSXZyIuMKV/+oW/ysJNqJ+FPVTjRrS
	 omo4S2NkVwM4QvhTdpi00d0Y6J0My83EDXge1x4K+kpIvI5f+65YAcru27IuczZcnSk6Q
	 6FXI6H7fCwj7ZHUhmwJvmGFQvkLXlLvgGi1vz0eAqBVd2/sTcej+r7/7KN3Ax/DnyUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=NzUsfZcA;
	arc=none smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 690B1606A33E
	for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 18:45:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 690B1606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=NzUsfZcA
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c559e9bf774so321774066b.2
        for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 10:45:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797619540; x=1798224340; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7U/gpmDFv//XrHLIT6k4u5sAPqZIS8XTYHY9iJkbAys=;
        b=NzUsfZcAkXIzL9vMOYxUHbYk83ReO/YSD/Z6d/i3GoFX6SHt/EQjSzuoP34wxKPBYR
         bGKE4sqor43Sk0dKz4xtyT1K74NwWoyyb4+LQJ+oBdPDH8/wsH/aykS7QZC+OLMf1p4D
         JStQb8WSwQPAUhzzg+rURM0sSMZflYuGhA1PMubzcPg7Gs0V8uMI6uZWAhRd/PORUrai
         SgXLoivPdBkFHOL6q7S+tKDd/qu/Ls3BI6OyTsaUVI9rsPPFrKA8qAHwaLO67ZeXPpNR
         KTER45XYpDuZd51B+qCoPZipqbl1/fUN0r5UyqG4d1RRwTzM6w64DLcDIUsR1mRcVD7a
         3mLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797619540; x=1798224340;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7U/gpmDFv//XrHLIT6k4u5sAPqZIS8XTYHY9iJkbAys=;
        b=fCTbMJWmXu0pP4zODOOTtxOQvjvyQ2uZ3mahHwcdwA4RqTAH5auVqqIF+cLisPyms2
         P7g24wZqjBVTikJCtCpwE2QEzp2V2YGadWSnHx6yX8XAXNkQOFMEp4GM3Bjf5DNA0BZc
         pGm084/uwwJUIdosEXKMDxlDzIafRBZJH2lIQ336AbLrD8VMtt5zq4xYAa3dKd0kas+C
         k3vYqGckM7fVvhhG0Ywc2YsMGxgX+yrkMq7BKrkRGKVQWqHCBgelANiyLQRH73Vs7b1s
         7AZVg+jxDbiAxuK9ES1DvOWT9K8f0Ki1auwfMrOxgLLNLCGH7hw/xkJec0NhZfwvZmsK
         NZBQ==
X-Gm-Message-State: AB4q+uHAgyz83a5j0XNoIhjXrKZIzT2JQWuM2yEalqHdqQjp/MfPNdlW
	sqil9rVuPzN9TqG5H2kI1tkYhvLHdVJZv4rk1hUni7GcV8HmkkxoeW3HEGYE8nX/B4udrgXXI1V
	CdI8DVsxD
X-Gm-Gg: AZFdTZce9BGbJlRD39C/RgFiMC7UKHQiN5ZzugDG+AYvR878lLaEdMA1NFODPgm2iUR
	lkR+4ixL+8V9W+VtM14iTv/6FjSNvk+hR7OZI6/TpHkOMtRJz3ednJ3alspXYLzXxnG4WTlRQGQ
	e6hwdJCYIsJMyhooc0z8BCCcgX5jPh9RuVSZilPDVRDdjPehcI6Af1C1vUnb6n+ffFAVkgO8dyD
	Ikvb5D2fLsXjXCkDb1ib0zv4/9EDbSoBgezw7ase79yUe7W1VDysaFOk6Ais72DoeKNS40Ad1lf
	cJ/6HwBBpzHXU1PIrhWqrPAHQtZwETP3iuaeaKJGxirU2/CFEpXBHym3hNmUj8pL8UsQu0kI56P
	IMulGXyUqhiNARMPMcKaLSbIQcUMlbZQH+MAtLy6PjqiVMvt/LjDZd4wpMpQ8bjPymCmrYIUPnY
	gPDlzdIQdBwcs+1qTnIMQtroHty/gcMZBjMdRNRn4QWH8astBj3NQGFdDdCFahXNjNXRbeOC8VH
	oabeNi84/2ZkGs+r9jWZxZJ4kmqbvC+ZZzb2oscrMvWN+HUsvoDDnftGV6t0U5m/pZK14UMWuat
	dbU526SEdq0x2NvBiPR4m9e+DU5DdyWBMYqMNWC/mTZVd18+L7yzSNG+eRpFX6hbbQ0TIUt9Fvt
	gcLckZkUDDoyCnEpydrLOcyRrbqdZE2EQoxfubgqFtw7gRFZlrbJUMguByP9bFBm4BwHw2YrYp+
	ceHnxdsd2dUrUGiNU5fJEmZjqi4A4T37ICjNCmFXt99f4rfTaQj3YJvu5aKnlPMh44v775wii0t
	cGgtVZDuEKpzoozAOytNDmup2U5cw8wuIKKniv5HNNpX1QtU8BOH4UDr8k2VHMQcmHMbV1XRvmu
	f5moa6Ywy8bHHL3GMeBtlNNg7p+d+CnnO0w=
X-Received: by 2002:a17:907:3f9a:b0:c52:5860:b90a with SMTP id a640c23a62f3a-c56a379be25mr494094466b.49.1797619539136;
        Fri, 18 Dec 2026 10:45:39 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.144.124])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599117b734sm15305866b.34.2026.12.18.10.45.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 10:45:38 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: bpf@vger.kernel.org
Cc: davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	willemb@google.com,
	ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	martin.lau@linux.dev,
	song@kernel.org,
	yonghong.song@linux.dev,
	jolsa@kernel.org,
	emil@etsalapatis.com,
	ihor.solodrai@linux.dev,
	shuah@kernel.org,
	posk@google.com,
	dsahern@gmail.com,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH bpf-next 1/3] bpf: lwt: accept IPIP encapsulation of GSO packets
Date: Fri, 18 Dec 2026 19:45:29 +0100
Message-ID: <20261218184532.1340667-2-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218184532.1340667-1-julius@bairaktaris.de>
References: <20261218184532.1340667-1-julius@bairaktaris.de>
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

handle_gso_encap() matches the protocol of the pushed outer header
against IPPROTO_IP, which is 0, instead of IPPROTO_IPIP. An lwt program
that pushes an IPv4 header with protocol IPPROTO_IPIP over a TCP GSO
packet then gets -EPROTONOSUPPORT from bpf_lwt_push_encap(), while the
same header on a packet that is not GSO goes out.

This has been so since commit ca78801a81e0 ("bpf: handle GSO in
bpf_lwt_push_encap").

Match IPPROTO_IPIP, as the IPv6-in-IP case already matches
IPPROTO_IPV6. Under an IPv6 outer header, 0 is NEXTHDR_HOP: a
hop-by-hop options header was taken as the start of an inner IP packet
and now gets -EPROTONOSUPPORT, as every other extension header does.

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 net/core/lwt_bpf.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/core/lwt_bpf.c b/net/core/lwt_bpf.c
index 72c86ff2a8472..34eb62da18e29 100644
--- a/net/core/lwt_bpf.c
+++ b/net/core/lwt_bpf.c
@@ -635,7 +635,7 @@ static int handle_gso_encap(struct sk_buff *skb, bool ipv4, int encap_len)
 					       encap_len);
 		return handle_gso_type(skb, SKB_GSO_UDP_TUNNEL, encap_len);
 
-	case IPPROTO_IP:
+	case IPPROTO_IPIP:
 	case IPPROTO_IPV6:
 		if (ipv4)
 			return handle_gso_type(skb, SKB_GSO_IPXIP4, encap_len);
-- 
2.53.0

