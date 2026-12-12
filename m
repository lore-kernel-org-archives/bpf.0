Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797089852;
	b=dunAhNt6fKjPcLBq0ULeP/CsKYWlp2iSFFXqUdNwfr7jkMrPuWhUN4CsBzslQ9WpUinD
	 ISW9IIl/FVH9nML8iOOGKGbQzU7K9FqNpYLQ8UkFY7IAaumO7oiKDlIUzN+g91b0p3z4R
	 zgPDxXZpxAduR6UmIeFrRvq9XSm7DIECfC5elskI8qTuLCxK50NBXoAIwv86VBDW+UvRi
	 JKNvs/XlogmMzBDXz4d0T89b1SQgbNsBJE99Nx+EUqTc0HFOpH0Z0cev7KWKIFIyV1Rll
	 zWWtATN6uiCEmXp8oIldbL/CklWVHNNgKM8VqgRmkSa9kZnsrn6a/p1+ypgLua/S2gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797089852;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DLssP7BsUvousVK9n8JFBORbe83z6zTVUFNiKh8YxuI=;
	b=xEQ9LTkLICjfag7W8gah219yVVF1+skrRs8NTQ1hI3JD74/xaErrMKtR/IC57Ew7k4JN
	 C5bH1KIIQowgoPhDYmNN6yvTj8wmTKICW/cVKMAWA0KveJtS/1MMxnwTi+5iZ93vSyY/i
	 deEWf9a1JV+ZGLYE8AZ6QIqEUMZ7ahqud6MgnpuWmfPrA3TtW2GxPLCNhRJtTcFcw5reC
	 m92SUeTYQpz+sQ2tQJ5luzv1BTFaI1QZJTr3t//AXvEbqOvB9z91BuB1tH2+oCk7SBYkp
	 +cfPU/yjCy+AoWiP/rX6m3ik8RSwXBIHSGFeg+KmM9I94+nsHKHZrfYtv3qwHThzTLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Jz390u/X";
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45740606A31D
	for <bpf@vger.kernel.org>; Sat, 12 Dec 2026 15:37:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45740606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Jz390u/X
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-389b2887035so2011687eec.1
        for <bpf@vger.kernel.org>; Sat, 12 Dec 2026 07:37:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797089851; x=1797694651; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DLssP7BsUvousVK9n8JFBORbe83z6zTVUFNiKh8YxuI=;
        b=Jz390u/XvElSHz77vBlrQIs4i3RhGRN9JzizqFJzGmfwzMXPouvhP0nJ0f2pOhmvnV
         dncohTw4NQSvqUTrqNna5mIlJdxQAJIGrKdDe6NHMsbLxckGPT3PJ0yIRsWjC8pr8FQ5
         KqGSa1SDUsMZUhIZxo5Agv51Hm589eUs8GD/3o/RWxNqNjBM1Ot0tX5KPjt41bn3ZTix
         xk9eW4E83j0DYBwr5gSo3wA8dsqQ1/RLeQyhTaE54sfuo6Qnw/vEWfqoXO4Qd7GoKh4y
         rJm5MLflt6D9ZadSz9SMjBl5X1q5IDNbF88NKHyId9TFY2JrNr3Zq9AMWKIIuJaTEWtG
         MFUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797089851; x=1797694651;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DLssP7BsUvousVK9n8JFBORbe83z6zTVUFNiKh8YxuI=;
        b=d4cOQeaHfP7FrtJrDuGabdcJZ3j2uk8rRaIVallDGvU4HF7ZpeATuN35v38a6BBKWW
         PO5Z31f5sn7O+FDIR+SYTuyFblwu+Rdq5qnDaoMjNzVfWUkt+tTyZ31slKyUc6JbF2+Y
         puorFGSOrbr/EAgpkvn/g3ve8Y9KegtwB+sL2Mh99WNY6iIsxfmfPaLRxT++lt0bLzlm
         9o6Qo/Tk1ECCbJt9ioSXzN4kgV2n2dTpTq68Vm0BUdSHtE/M5cHbls/dpRMFIdNCkeds
         SCPSE9qm2BfmRuzDSS7iKGQ2ItcvZhNfSUiBM1NMNg78GJQHy8rMhvHAEXD5EJViHwrZ
         1lUA==
X-Forwarded-Encrypted: i=1; AL+hErGtuWkn11DtblYAzpGZDLwLUF9Osx1sLvhAQxh+jUTvqE498y9Ki68st38QIZsLuWMeNZo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGhKYS9nLbdvJ2dgx6/hJ0ZqGTrS0hYH+VVFLzFgoBloqeB8IEd
	FDnqOxR4DWun9zeb1Ae1J6yZZYWy5ZYuv9cojmEQVJ2Nw0nBymQ6BeSE
X-Gm-Gg: AZFdTZdKHszrYwVFe9EA0tMTGXTSkNriSwM/yA9HttGb+UK8w3DD6raTk09wOMVVMqh
	A0bJT8AWFykLeeW0opAV5OspQW5ZYbYSWmJnTCMtdxNvlM+8m5sdxj79u1/Bpb3Nqf4IoOAZ/uw
	HW6R97g7WfepJaUeZty8VNANb71z6411cZemTu6zfiS2ZNTdPCWYOHkWNhK6FeKyNid1A8k/+8k
	CbvgzC+Nosn6de2v7WsinSp/q1akfsmBpnmfj5xZ+NEbsIow/juQKlZOZ/ICnbF+ava6nLRjSRV
	nOj2hFCAkijq9FfvCkON3SVEmG6J+ege6AkUmsmhxKJua0N5T0KLoQO8UpzEHj7Vq7Ruay9Wstc
	bDjoboS2vOy2i5SOyBJPPfk9ayw8QRoYji00kEfYaNI64MesGhhO9T/FlS6HUmYlRAInnHZHEt2
	8GsnWfwAWlfHfobVqXmRr7HBJuXQ9JETOOd+iI0Qtq0cER/XTWcEzFP06HdAP2zflLrIdfCmrox
	JcEO0Xftk+lmgfxkioypHpFbb/s/1NB3qk/qvAAlyyCyU2b0JzvY0JrC7qSnDrLtL3bic7NvAQ4
	easQGopskM3Sxw/YSxnjvHaetYCnUfKsi/4ZEOsc8VIyYrSzNgZcY2lxesoZfPFyU7xkDiUoVc5
	0cTzMVSnvO2BY
X-Received: by 2002:a05:7300:4350:b0:389:cb97:4b9b with SMTP id 5a478bee46e88-389fc807428mr1391868eec.5.1797089850967;
        Sat, 12 Dec 2026 07:37:30 -0800 (PST)
Received: from d4082dd914b5.tail196be.ts.net (vldb.skku.ac.kr. [115.145.173.180])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f7288d2bsm9497461eec.3.2026.12.12.07.37.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 07:37:30 -0800 (PST)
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
Subject: [PATCH net v2 2/5] geneve: restore inner protocol after GRO-hint decapsulation
Date: Sun, 13 Dec 2026 00:37:09 +0900
Message-ID: <24cee3924d3b97573cdd5b22c30c2f4a4e3ea615.1797024885.git.kyuwoncho18@gmail.com>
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

geneve_post_decap_hint() marks the skb as encapsulated again because a
GRO hint describes another UDP tunnel below the removed Geneve header.
It restores the nested transport header and GSO type, but relies on the
inner protocol from GRO surviving iptunnel_pull_header().

Decapsulation now invalidates that protocol together with the outer
encapsulation state.  Restore it from the validated hinted ethertype
before marking the remaining tunnel metadata valid.  The inner header
offsets still describe the packet aggregated by GRO and remain unchanged.

Fixes: fd0dd796576e ("geneve: use GRO hint option in the RX path")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/netdev/179680550482.3148.3977482052125443948@kernel.org/
Signed-off-by: Kyuwon Cho <kyuwoncho18@gmail.com>
---
 drivers/net/geneve.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/geneve.c b/drivers/net/geneve.c
index 0ab729f055ea..d638da6d0529 100644
--- a/drivers/net/geneve.c
+++ b/drivers/net/geneve.c
@@ -628,6 +628,7 @@ static int geneve_post_decap_hint(const struct sock *sk, struct sk_buff *skb,
 	 * After stripping the outer encap, the packet still carries a
 	 * tunnel encapsulation: the nested one.
 	 */
+	skb_set_inner_protocol(skb, p);
 	skb->encapsulation = 1;
 
 	/* GSO expect a valid transpor header, move it to the current one. */
-- 
2.43.0

