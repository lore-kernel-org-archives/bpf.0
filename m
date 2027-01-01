Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798811491;
	b=Z9vwJ6TPDx5tI1UgK4sTJ3DPU0F/gBWS+mCMJEtWZb7Q1MT8fKoYJW4fhNq1p50X01dV
	 ZGALjycKWPwzOM+Te+SC7y7VuiQW05bSrEcgkhyQWaL7rKQ16uFPjCwtaER8G8X2PIcRk
	 B7EUTWMtfMO40t9CeXdFynihQg1SOQfPrvMVKV3KQkj9dSSOACXrD/ccLjRYQ0TxNJqIm
	 A+2/OghA9FyejeetGi3JnSpsmmJBgui/CwQ9q/fmi5OOPhZBGWzBi+pEmsE1QBpfW/g6Z
	 VLqCKXvb7HPnv2GVwqQif7TUQ3aG5Ak09w5RgX7S5uo+lS3+XYs6zUFhRO4QVbn+JIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798811491;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=YpplBNsu/MmqrQLoV0WowJJbOS6s/kV+RgE+J5nfDTA=;
	b=JQDWG1Yq0VZZJy9hmzcCb2HpENdDpaDzsH3p9KH5dM5OjwI0eZ5/vsh68ZKfOXkpJl/j
	 DYqyJZV1x1U/bdVI3pFZtaXTyyVEx0zKCKYMvKhdG63Dll4KHHE6n4DZpTCif1q/oIR6s
	 KzzJ1QYp44+G57moh14qah/VbImcHTgpzIeTxfGqX8VOKGYz79yv66nwd6SilIgGD/7z4
	 0xz1IEBott8Jb0NIA1lCBtZoNABEKbCkVhO1CpDLGxLT5lpu7mBJg/363vLEn/DXi78eY
	 pZtyanIK9+iBh/wfevy+nR9JptVSwQ2FAZyVCkm9ETA2t316Ov1wItafvzW/dzmS+ZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VpmSsZjZ;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0291C606A31F
	for <bpf@vger.kernel.org>; Fri,  1 Jan 2027 13:51:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0291C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VpmSsZjZ
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bf3f0d44e6so19689665e9.1
        for <bpf@vger.kernel.org>; Fri, 01 Jan 2027 05:51:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798811489; x=1799416289; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YpplBNsu/MmqrQLoV0WowJJbOS6s/kV+RgE+J5nfDTA=;
        b=VpmSsZjZAtIuYwHHSmTSCP6UliE1nmH6IwPg/Jqy3WjVogqcNp/BjDdWxb1ZvILLME
         hPxN1iay+bhGgKgmFEe0QgTd4LecOenGChui31NckMS6icmCl9sIExSnD49wk5HDqfUs
         NlDTuvFomU+I1+b/14jhjaKzbhMQopUpse1T4/6nbWIFI6vFSMesB+fWNy8RxU3vQ45z
         YMWiZy4a+VK+1ezPc4PGQkznwBPjN2FFMrcLf/heSmqKKflP1eNARByHU+9g6qyAiww6
         /0BNkim+zHEPbDSHGD6hP3vGCtLEt6is/Y9wU7n0UQZ4sNmXmVK/EByzceF3VcVtuIE6
         Pufg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798811489; x=1799416289;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YpplBNsu/MmqrQLoV0WowJJbOS6s/kV+RgE+J5nfDTA=;
        b=2c33cTIagl+698AgPd3enDltlcLTSzE9sr39VmVRvNSLbIt0HsbnUSh16UYkAKMVWp
         XhjW8dcuqkiAwuNqiRKC9of/Si5fXDEX5dydLpmzxZBfOLQsSj35iWegv9oj8UMjksiS
         pBNXNTULXFHSxEscNZD4bikGNgNiMrpAcPG5zj5jHcfzS3RMXk/EQPoJAQeNaRVGMNQD
         9I51FaW0up5UCGa1fV7hyOUkuPKHD4WBU5uW7BvwzifAZB8llZESJbV953VaHVAPjyzX
         nyj2vSG29IEe1xEWiblRc4ihcJWQrtzjEiH/SW/3N7BmA/v4Zc+1hHm5mvbzKzFO4g1b
         4dyw==
X-Forwarded-Encrypted: i=1; AL+hErGlhawf88u+XCM7Za3dNTKzIq9jS+sMa/nsehuw/ooe6u7ag9+pL4wAzdI2eBu+Wi8zcTc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEVgOfROCsW+9Lx6va/x0O7VYha+Ag3Y+yt/FfbIlXkZ7ub4zsV
	M6rQTYomaixO47zpw3zeA182zM3FIuAlGLNR6s+uXFmQTboxIB/dRqsY
X-Gm-Gg: AZFdTZdGrnrFEwBYG42Zi8R4EkR4UWhWroWNSWkvVI6d2zjXbnRtbSNHvwtsdIRNw0u
	rscLugOO+8jEAMWYrNcUl2UfLT1vd+pWOMoQb80b49A8lmshTrvJ2jTWQMP3h0w4nQ0dvRzptu5
	Zj/iOsJDE+p/hhCHbrKisohDY/ijNbgAkP+J0wPj07c1qZ2S3+BLbDNA1i8niwAVCbrPjvhis5A
	pmqb/r4QiVMNvvgXBwZv+WcPlvcpWukakZt4pzsvJCNwLM2i9bu+PmS1N0EeHH9zvlq8ZjG9+lS
	Ztm5CBfwZoRfgS1xnLQVG1MemWzgsZNByG2KOhbABfSu84l0igS+Oom7xHDgxpH/FSfrJrJ+CQE
	0a+WLqFphZVjBnzF4PEjyFt/ySzvpFUaWfHrB/N0NZsl6Kmn7xRXx7LIw+gvNSmOJOAj9Iz+coZ
	WWAnGeJwbFfyQZ+DTISLoasYvKOm1zmFDjTs4wZHOGDFC9C5LdhUYIgqM2cAmVx/c7LfVAmZtG7
	AlSwlUlWMcIDwwszv2pW48tn/Aa8iUYbD0ZHHgB20OidCXzCYTQWgcnTdFOJU4gwpy5n/C2tEE/
	3sltnCLMyb7y1INyfw13quF71CJyEoFHf7eKVCgWeIcUownbrA==
X-Received: by 2002:a05:600c:4690:b0:4bd:bae4:b9cc with SMTP id 5b1f17b1804b1-4bdcf8ab6c0mr536107255e9.13.1798811489418;
        Fri, 01 Jan 2027 05:51:29 -0800 (PST)
Received: from metepc ([46.197.184.18])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5598671sm1053155135e9.9.2027.01.01.05.51.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 05:51:29 -0800 (PST)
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
Subject: [PATCH net 1/2] veth: clear stale skb metadata after native XDP
Date: Fri,  1 Jan 2027 16:44:21 +0300
Message-ID: <20270101135056.525311-2-omermetekaya0@gmail.com>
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

veth_xdp_rcv_skb() only calls skb_metadata_set() when the XDP program
leaves metadata behind. An skb that already carries metadata, for example
one redirected from another veth by tc, keeps the old meta_len even when
this program moved xdp->data or dropped the metadata.

skb->data_meta then points in front of the metadata area. tc programs read
unrelated headroom, and GRO compares it.

Set the length unconditionally.

Found by Sashiko. Tested in QEMU with KASAN: tc
redirect of an skb with 200 bytes of metadata into a veth whose XDP
program moves the head. data - data_meta seen by tc was 200 before and is
0 after the change.

Fixes: 948d4f214fde ("veth: Add driver XDP")
Cc: stable@vger.kernel.org
Signed-off-by: Ömer Mete Kaya <omermetekaya0@gmail.com>
---
 drivers/net/veth.c | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/drivers/net/veth.c b/drivers/net/veth.c
index 482100bce..62017adf8 100644
--- a/drivers/net/veth.c
+++ b/drivers/net/veth.c
@@ -838,8 +838,8 @@ static struct sk_buff *veth_xdp_rcv_skb(struct veth_rq *rq,
 	struct bpf_prog *xdp_prog;
 	struct veth_xdp_buff vxbuf;
 	struct xdp_buff *xdp = &vxbuf.xdp;
-	u32 act, metalen;
 	int off;
+	u32 act;
 
 	skb_prepare_for_gro(skb);
 
@@ -928,9 +928,7 @@ static struct sk_buff *veth_xdp_rcv_skb(struct veth_rq *rq,
 
 	skb->protocol = eth_type_trans(skb, rq->dev);
 
-	metalen = xdp->data - xdp->data_meta;
-	if (metalen)
-		skb_metadata_set(skb, metalen);
+	skb_metadata_set(skb, xdp->data - xdp->data_meta);
 out:
 	return skb;
 drop:
-- 
2.43.0

