Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798811494;
	b=DZh+0se3kJ5w/2rO2nn1uVRMAv2c17LK4TRjYCjAdf63uBMpk+dw4Wi7y8WXtuj3zvDO
	 ltOeFahR/RqVVQF+aFCO2ZzBp91v3BKm/mCZSHH7TGJ7WnkHYFNw61YLiik2TdECOlD/n
	 M42P33YoldnuVB51pQQMPR54b2e+QhwN295+tl4VKT95P1KTBFLVXKDwJUBGUHVRl0MA5
	 Jb7eWY7m9CFOh76YjwfRXkvcxvu+a/ogID6lK2To44LIP+LeqzEFUS/LnCiy8or8r8GMJ
	 7atYDVqfcciAd3pXlSuAE5Tj3GT+may7MZFn+0A+TPGTM3WcTyzXzya4qA2M0Yi6Dzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798811494;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=8gjHLGtIo2IFLralsI2KQ+vp8yCB2WPDuIaeNaSNlD0=;
	b=DsguanxYYkVkTxi23Q4kLT0SOgCGOqnAA+O663sMNYi/6jbXn5xNeVC6+UTYbKfmiMQI
	 PsOAcI09H/p7J4c/dekA1CwnEhgJW9p07v3WksKwftrAsM1R5kMCnmM2DUtk7OQ/SdQbX
	 7t5UeY7UXghyboRLSJ3xwX0EO2m/x8gman+vHFoW/WHTn+hM1AY5RukR1l41cWLgVgKlh
	 nWQzI3eppQ64HeUwRLSvUV3flGyQTNxpbmAm9M3ulB9b8g0ziBNxQ8nqa/3YuLA26LISI
	 5zyBAAg2vE4Yocv6xOh/NsoC8Y/CXpj5HSkM80tZavoawq7YjJGTWKwia3jD+CWXcmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HCsMO76B;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C496606A31F
	for <bpf@vger.kernel.org>; Fri,  1 Jan 2027 13:51:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C496606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HCsMO76B
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so79440395e9.1
        for <bpf@vger.kernel.org>; Fri, 01 Jan 2027 05:51:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798811493; x=1799416293; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8gjHLGtIo2IFLralsI2KQ+vp8yCB2WPDuIaeNaSNlD0=;
        b=HCsMO76BuW0BskAJzVGOAT7KJPYFM6bRFpChjKi9YrDAcXRxrqeDdjoy4/PzGvJHXX
         1KqiL75ahj3DsPgyfUMT8UUwboUM//J8wKKSGI2VNeyav63pR7TGZPEqqMp1JewizW4D
         kdmnrGDpbvcS4AFRmEw8tUSrN8Xcmbns6oR0wymHNgiZNzu7TkiOiEMuHvVyEEvp695h
         ZqNqDDPrww6z83qb9u/+dfxevtXioTjsp9pZbgodyH10xiT2FmmwTklSmOqYvx8t3vIS
         Cz8Vt5RhpQlTTjZ7kNpt05f9NC/2gy6PfFdUcAtgMSbDVlCYxSSXH268tlqZGwo477iH
         TR0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798811493; x=1799416293;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8gjHLGtIo2IFLralsI2KQ+vp8yCB2WPDuIaeNaSNlD0=;
        b=XeNO6RurglcEY2EoDDY6iM6yMEXqH2fqba4EBug7EeBLHpF9O2rT0QSCyFtt9nX2dW
         7vuzw0qONCIDun8Kz27olyFQNFefm4m6sG0M+hS6lU6+v9Yoxe4/HZmtEBt2cLBN0f0P
         Uqw2xPwyqwepVgNq75O6R6w2EFz/qfXRpjbO0dih4vNrLCdPrT3PHpZhOEUXylgnQCDc
         5yNoMGo97QqNnCR/C+diP29/GH47e4SUzZxxA1WgvCh0KGiFj5WYaxUijgCHKLajicPW
         aGm1crSLu561av51d5eitGCECE44tR0zqA2ipa+REFC4+C9vC/yhdVqPCO+AyEgcMvoV
         gvLA==
X-Forwarded-Encrypted: i=1; AL+hErG5WAIkQYH6YV3bDrIxVdhImBHrPM4ze2f2NSp2hdDnQ8Pp5Vf6N3ad6Guwbhi+3RPq3E4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEmdAz698Iq3e/JN6JyUX4uDA/ACwO2/NbiYqM3r8N2+0O2a1z5
	DBS5k8NEouMxuyBOdbhMbvWW6sr6xy7TOQDpxGxXNn6TD9+b9USEvAwT
X-Gm-Gg: AZFdTZdI1kufICisuktJsYf/RNBClS/SZV3X6AvTODlOc72GAODil+il++t0zcJc5VL
	YJmE7LFSb91GBokOc4/q3nx64ceXG+pSl8FrouKjnVqr1vCshbkD/aKpMmae5StnzcEqHn7UWmR
	5XkLEmQreTaxXOi4D4vOdFsVv1d4uhChoEEsVlBORnLbeovy+reWRk/gp4GYIHcbMTID9Uu8Jte
	VZQ00hLWnyxOcQ+1g5SCBB+4rleJ8WZ6KIAumUHvn8Et00uyf5CGsZ6pAchz+Y6ELKwt/d11Etx
	+Jh7IR1g8PMonSi+27LdWYVmCDmr0qYjT9bbdUvxnRi8lS4R4i8a0qv+AjrxTwwBDhhAzqfctnY
	oma+9yeJv92Abe3YWFlp16gF9vkSqzxuA/CBMoVsmDma1OZM9FBel6g7aoGB1ixnZ9+HMQkaqVb
	HHufulUuE5AZY8lmT7zqfgK+przwLSie2RXZpr7lIyPFbmsHTPyjNIVJTjfyEhvGfJsLe+TcgfS
	Dnd+NlyJoDC13XK0SzggA+TYqKEixNLElL8ECSA+hSc6CJMHGKLZT5i6W7B+bLNfJFs2pdVEwa1
	qkIk0XDcwVuu0GYj7y8J8TLFikhaSUkTmEyHse38xMi1vy98nw==
X-Received: by 2002:a05:600c:4e08:b0:4bd:8168:edab with SMTP id 5b1f17b1804b1-4bdcf891506mr498118695e9.6.1798811492738;
        Fri, 01 Jan 2027 05:51:32 -0800 (PST)
Received: from metepc ([46.197.184.18])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5598671sm1053155135e9.9.2027.01.01.05.51.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 05:51:32 -0800 (PST)
From: =?UTF-8?q?=C3=96mer=20Mete=20Kaya?= <omermetekaya0@gmail.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	John Fastabend <john.fastabend@gmail.com>,
	Willem de Bruijn <willemb@google.com>
Cc: stable@vger.kernel.org,
	Stanislav Fomichev <sdf@fomichev.me>,
	Toshiaki Makita <makita.toshiaki@lab.ntt.co.jp>,
	netdev@vger.kernel.org,
	bpf@vger.kernel.org,
	Simon Horman <horms@kernel.org>
Subject: [PATCH net 2/2] net: clear stale skb metadata after generic XDP
Date: Fri,  1 Jan 2027 16:44:22 +0300
Message-ID: <20270101135056.525311-3-omermetekaya0@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20270101135056.525311-1-omermetekaya0@gmail.com>
References: <20270101135056.525311-1-omermetekaya0@gmail.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

bpf_prog_run_generic_xdp() only calls skb_metadata_set() when the program
leaves metadata behind. An skb that already carries metadata, for example
from native XDP on the lower device, keeps the old meta_len on XDP_PASS
even when this program moved xdp->data or dropped the metadata.

skb->data_meta then covers unrelated headroom for tc programs and GRO.

Set the length unconditionally.

Found by Sashiko. Tested in QEMU with KASAN:
native XDP on veth adds 200 bytes of metadata and generic XDP on a macvlan
above it moves the head. data - data_meta seen by tc on the macvlan was
200 before and is 0 after the change.

Fixes: de8f3a83b0a0 ("bpf: add meta pointer for direct access")
Cc: stable@vger.kernel.org
Signed-off-by: Ömer Mete Kaya <omermetekaya0@gmail.com>
---
 net/core/dev.c | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/net/core/dev.c b/net/core/dev.c
index c28fc8e41..0f741e3fd 100644
--- a/net/core/dev.c
+++ b/net/core/dev.c
@@ -5714,8 +5714,8 @@ u32 bpf_prog_run_generic_xdp(struct sk_buff *skb, struct xdp_buff *xdp,
 	u32 mac_len, frame_sz;
 	__be16 orig_eth_type;
 	struct ethhdr *eth;
-	u32 metalen, act;
 	int off;
+	u32 act;
 
 	/* The XDP program wants to see the packet starting at the MAC
 	 * header.
@@ -5802,9 +5802,7 @@ u32 bpf_prog_run_generic_xdp(struct sk_buff *skb, struct xdp_buff *xdp,
 		__skb_push(skb, mac_len);
 		break;
 	case XDP_PASS:
-		metalen = xdp->data - xdp->data_meta;
-		if (metalen)
-			skb_metadata_set(skb, metalen);
+		skb_metadata_set(skb, xdp->data - xdp->data_meta);
 		break;
 	}
 
-- 
2.43.0

