Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796701995;
	b=xOWG+XawyVjUiyyg+4bcg69FBWDgSmKB9VPyoOFzNStScn4aQEGadW9r5SHGVNdhGS/P
	 hDVHhbYJPkP6TT2nPbCFcoH2nCft7ad3liDscqXJctqNa/10xvhporuiGxODA6Jenzoo6
	 q40XNNX+9zTNPQcAKfT4dfePcdiAnISIXLfYmoERdXw6b0x6WMchHgQIqcDBsq2B834t9
	 HgkT4IVHM18HLi5WlUtGzDc8oH3OoHd9K/65//9pRJm8wHn5xyPBTqv9IIXTHrkxZaYjZ
	 yiUlSPmrmujILblYIcFgU7QbO27yN/u8Pn3seH9l0oqplSc2gIJad74cEdAgQzKHRCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796701995;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=3gxb5K+hvOrmTXWuNf1d0jBYLKOKsPeQMNW1WS+gIUc=;
	b=iU5vpDmC+sNbVHwnyfPAm/psBDwoFA30QSJQ9H43MQ53pjRftkaqNS3r82s24wlM0J39
	 7x1ZBG1TrV5h51njkGQamDrOsKy8hPZ5YdoTMf+UNdHI8h/A+kkjcnp0fF7BqvBNXi/h5
	 Mwa3g7pewhvsGqG04Z2DsPiA93DVAAS+nVNITs4j0R94fO3PdXHsMBvHWxum6D3SiQ+ET
	 lwzbPvvX80l1lBOCsILAJy/o76hL2svY/xQDMZ5/hpan+vaxwzYYW+wq8jEMqUdthXiAc
	 d5tZaEQqFI3WUZCdlJ//z876LmLm3ibm9OjktzUyrQfrr7EdvVP+X1Ql0oOQ/xo2Tyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=1g4.org;
	spf=pass smtp.mailfrom=1g4.org;
	dkim=pass header.d=1g4.org header.i=@1g4.org header.a=rsa-sha256 header.s=protonmail header.b="YZZ/mP7D";
	arc=none smtp.remote-ip=79.135.106.100
Received: from mail-106100.protonmail.ch (mail-106100.protonmail.ch [79.135.106.100])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CBA1606A31D;
	Tue,  8 Dec 2026 03:53:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1CBA1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=1g4.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=1g4.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=1g4.org header.i=@1g4.org header.a=rsa-sha256 header.s=protonmail header.b=YZZ/mP7D
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=1g4.org;
	s=protonmail; t=1796701992; x=1796961192;
	bh=3gxb5K+hvOrmTXWuNf1d0jBYLKOKsPeQMNW1WS+gIUc=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=YZZ/mP7DcCgwc0InTJ5Ct/HGWIlnaCXYRgeoGAIK8juS4iFakK+9cuEg8CO4+qbgG
	 1auSSeCAhmHTYWWGPdAUniWNwQULMRzwNycNWwpKbdkD1c6Jvq1aHWebZV7S70R+FY
	 bJbnGV3vLgRU6XcABtQhkrf2Z58NaEua5Xl51jJmEn6lqDxgSTCO7ePzfwQSt4tTRP
	 lJf2ZN+Tic1kAHyWgrXyousTX/fBYvRskCeEFHDVxDrvQpbsQuTZ3Lg/KcRxP0U0MM
	 IMZnlGEYX+wBmbT8Isu7XBV3Yps+KaVLZ8oOLVr1zXLfEE/KkVXRKmemZZeWFwa6i3
	 iLhPp/1abV8OA==
Date: Tue, 08 Dec 2026 03:53:07 +0000
To: bpf@vger.kernel.org
From: Paul Moses <p@1g4.org>
Cc: netdev@vger.kernel.org, ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org, eddyz87@gmail.com, memxor@gmail.com, edumazet@kernel.org, ncardwell@google.com, Paul Moses <p@1g4.org>
Subject: [PATCH bpf 1/3] bpf: Snapshot TCP header options before validation
Message-ID: <20261208035253.665405-2-p@1g4.org>
In-Reply-To: <20261208035253.665405-1-p@1g4.org>
References: <20261208035253.665405-1-p@1g4.org>
Feedback-ID: 8253658:user:proton
X-Pm-Message-ID: 3a1c44e141618c1dfcbefd6bd52296566685b22b
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

bpf_store_hdr_opt() reads the kind and length from the caller's buffer
and checks for a duplicate before copying the option to the TCP header.
If the buffer changes between the check and the copy, the option in
the header can differ from the one the helper checked.

Copy at most MAX_TCP_OPTION_SPACE bytes to the stack and use that copy
for the checks and the write. Keep the check against the caller's
buffer length so the helper still returns -EINVAL for a truncated
option and -ENOSPC for one too large to fit.

Fixes: 0813a841566f ("bpf: tcp: Allow bpf prog to write and parse TCP heade=
r option")
Cc: stable@vger.kernel.org
Signed-off-by: Paul Moses <p@1g4.org>
---
 net/core/filter.c | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/net/core/filter.c b/net/core/filter.c
index ea20fd2be65c..d4c5b7715cd2 100644
--- a/net/core/filter.c
+++ b/net/core/filter.c
@@ -8277,14 +8277,15 @@ int __bpf_sock_ops_store_hdr_opt(struct bpf_sock_op=
s_kern *bpf_sock,
 =09=09=09=09 const void *from, u32 len, u64 flags)
 {
 =09u8 new_kind, new_kind_len, magic_len =3D 0, *opend;
-=09const u8 *op, *new_op, *magic =3D NULL;
+=09u8 new_op[MAX_TCP_OPTION_SPACE];
+=09const u8 *op, *magic =3D NULL;
 =09struct sk_buff *skb;
 =09bool eol;
=20
 =09if (len < 2 || flags)
 =09=09return -EINVAL;
=20
-=09new_op =3D from;
+=09memcpy(new_op, from, min_t(u32, len, sizeof(new_op)));
 =09new_kind =3D new_op[0];
 =09new_kind_len =3D new_op[1];
=20
@@ -8292,7 +8293,8 @@ int __bpf_sock_ops_store_hdr_opt(struct bpf_sock_ops_=
kern *bpf_sock,
 =09    new_kind =3D=3D TCPOPT_EOL)
 =09=09return -EINVAL;
=20
-=09if (new_kind_len > bpf_sock->remaining_opt_len)
+=09if (new_kind_len > sizeof(new_op) ||
+=09    new_kind_len > bpf_sock->remaining_opt_len)
 =09=09return -ENOSPC;
=20
 =09/* 253 is another experimental kind */
@@ -8330,7 +8332,7 @@ int __bpf_sock_ops_store_hdr_opt(struct bpf_sock_ops_=
kern *bpf_sock,
 =09=09return -ENOSPC;
=20
 =09/* No duplication found.  Store the header option. */
-=09memcpy(opend, from, new_kind_len);
+=09memcpy(opend, new_op, new_kind_len);
=20
 =09bpf_sock->remaining_opt_len -=3D new_kind_len;
 =09bpf_sock->skb_data_end +=3D new_kind_len;
--=20
2.56.0.lol.gf7de81456940

