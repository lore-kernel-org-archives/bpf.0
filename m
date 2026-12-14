Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797264825;
	b=QMiEFOmE2a2EE2TiPuQXLH4oXrN3lRswGldHseCjaB5N59/YQvkIJTv0IPpkBGjmp7Ot
	 ZfUXzr71ujYWgrVSNOb/MFwr+Z0+QaPytwiIbauXiv4cDt4DQlnKxmsQufmh0/BCX7gmf
	 chgvBxru2tpD1vuDjdChUzE03QISTYCDlRtcfdFYiXI1enBoCjBFExCMnyC71HFJkuT3e
	 K4cXXlMOAMTBFTdc9v+LTnMTrSxyef9oqfMn6MY7Kq1VJl38hL48uLOCymQvbRKI0rUQz
	 8/NolVOYXgcUtSTcftw2hmrzW4/dztTS+w0YXr3zFTlqSD9S2xBolBRGIkGhCZCCDJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797264825;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=i/a5g4270r9Kl0ebwV6qWUADR+B8Y5ltQorLul0PQ/I=;
	b=qJwnhEvIpczDUvmWg003YVkTFm+6r3dcX/FO65pt5uJOfo2AY+Xq9p22lMbNrboVzz90
	 j33UQxem+c8Dq1SKk+OcdW+OJYlt+p6GEDZWV3a0VUqxn0HX//K4Rv5ITy587vUIuy64R
	 Oyr2gDXHQuDyANJ/XTbr7CM/YjliriULtcrLcl+9aU5X1GAHOCZDch/qNEPND83MGHHlG
	 8shqQGIaClVAcYyzVlZZNopAfY03J5+FbfKqTc+MLcHUuO/sE0tYiSPlCTxxvIza/v10y
	 V568+YAI15dROZGAfQDtkD5BHqHowubfQaS7B+CSMH1et/fGSR7qy44KXCqATfBTkhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vLBoQNX2;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12789606A329
	for <bpf@vger.kernel.org>; Mon, 14 Dec 2026 16:13:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12789606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vLBoQNX2
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-387609bc451so173386eec.1
        for <bpf@vger.kernel.org>; Mon, 14 Dec 2026 08:13:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797264824; x=1797869624; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=i/a5g4270r9Kl0ebwV6qWUADR+B8Y5ltQorLul0PQ/I=;
        b=vLBoQNX2uThFYtSpwWISLEcTbTYNJd4uOx70hPGHSPCkkr+jI9kYObFQAAOxfKMpnT
         IxVsgqy3inX0zA4EMqdz7puAN9PVcJCYGYd5ZzsAlfF3mc1CoheCjpKDGrUn8LHoQqZ+
         K/mHMK7wzVXeFnHH5+9Fs0Be4L0tHRvktJrEYJ92ASrOiBYvZ8nzRnfe0Sy9gVYSuPOG
         300LusSAgtXcWMmn9jG989nTI6QlI8Dirs7ZNMl3dhgb374VYg+sA2pnTbEDHzUUz51P
         MI1bzVtDp7eZVn0wTSryDRQAN1Ho1D1GF70yZA7nYgZ7TaRaFVYdnePyw46tOfIHWK7W
         LP+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797264824; x=1797869624;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=i/a5g4270r9Kl0ebwV6qWUADR+B8Y5ltQorLul0PQ/I=;
        b=TXHlWe7YrpDVV9qTAuEjb4i1yzRN1VAcwv5TA8QJry5Vk/3d4G+y/xsWFAbYXD4qKO
         xYZSqHB0hQIGY+8TR0WgG+eHB1qbaog8uU+pjbF08p7ICJnJYqWRtyUJnSJsMgtlwZ4L
         BoUn4CWRNF/BvoHD/W+aJFkWUiDc0949LHGfa6wDe95/fh+2HnGCPMTuNQBSPZv6drrG
         26KHBzV/Qyi6laGBLs74aasDgun9tNtZjBfs6mWcbo2igOb28Isux78wiTa2SqFiKX2G
         Ebz/XMRB2Wba9CB8Uq3dlgAAIttpU6uTRM+mzy9/pPSDq61s3ab7hFWlr1/rL1mFkxes
         oudg==
X-Forwarded-Encrypted: i=1; AL+hErHVKzY3MADRO4gpeWVxQxVuQTocvpDDh0AILjoHHxEbrKc9bprajbWs73w/ZbjlqsfoQ2Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uEzF072wek8uATFI4RxK5C3Pc3mFMLN519FRQmga1H2JR5iPGa8
	nCJTF+IK2Vb5RnkZuqKESUjy+faMk/StflZKLkg89f9AqKnSOMVWwJzN
X-Gm-Gg: AZFdTZeUZ0qWLc2gzBBM1RZGjKjgXgsn0l8EGsC+N7AgPvnaHpMU6VVKmar8/37PAAi
	F3616lQVS/sKZcTayAmGi1rKHqL13O4bYpKYpUg/gZuNFkHl2xSb0dXZox8Y2OpXyv17iop9aV+
	w82Zv0mCtovsOKk5kOe9XZVF1tPGM0r5Yo3KXLysfHcpxFyLVYrPTUqPFw3ktF+Vufj6Pn9Q3Ht
	6Y1SNc3WIzDE7tQE+P/YTqk/Y8rqz62LU20c6UEQ/fynaLVFZL7/X8O/f/n6QO+nZpKMYrS++NN
	2lWJjZ4AHTKGesVV1YenITILxoz9eFpV2PaJtekYcR5PqqaKKs1JkEEnEye9xnqBcOPnL3Svlk8
	9APbsdmKPUH5NVpozX8AUzn32fKXJJhN3ryM3IIJxu0Kt5EXNy3qytPynaAAmvKLp3rAdfq2cKp
	IwIatojTJxs/csyG6CnJYNxCqvbKtmKKJ24DMEEJ36bxC8Hl/GBYN4Q2MrK3nTbKzPDg1J/d2CP
	ZwzXMt/9hCvFYO1KHg/1LJv7vWrGwOU1llbXCLCIe5PqTWa9XWpQdM8mXP3ZqBmFzgf3foFxq18
	RDZdpjGk/6tEQCsIYjeSVRapEYiXVRsnI/d7qlUNwOo6k8daTTSA52CPRR9aVV+yD8Q=
X-Received: by 2002:a05:7301:1c0f:b0:386:a75c:4a78 with SMTP id 5a478bee46e88-38a372fcbc8mr371432eec.15.1797264823901;
        Mon, 14 Dec 2026 08:13:43 -0800 (PST)
Received: from d4082dd914b5.tail196be.ts.net (vldb.skku.ac.kr. [115.145.173.180])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76aad68sm25985135eec.12.2026.12.14.08.13.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 08:13:43 -0800 (PST)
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
Subject: [PATCH net v3 5/5] bpf: clear encapsulation metadata after decapsulation
Date: Tue, 15 Dec 2026 01:13:02 +0900
Message-ID: <3e51e024c5bf5dd4846b440df46011e0c166326c.1797260836.git.kyuwoncho18@gmail.com>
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

BPF skb room decapsulation clears skb->encapsulation after removing the
tunnel layer named by the BPF_F_ADJ_ROOM_DECAP_L4_* or _IPXIP* flags,
but leaves the inner protocol and checksum metadata behind.  The End.DT6
action likewise clears only the bit after pulling the outer IPv6 and SRH
headers.  Use skb_clear_encap() in both places.

A non-GSO packet can also carry an inner header record while
skb->encapsulation is clear, left by an earlier tunnel transmit.  A
shrink without those decap flags, with only BPF_F_ADJ_ROOM_DECAP_L3_* or
with none, never touches it.  After two such removals on nested IPIP,
inner_network_header precedes skb->data; an MPLS push then keeps the
stale offset and OVS fragmentation uses it as a negative length.  Such a
record is not used by GSO or checksum offload while skb->encapsulation
is clear, so drop it on every shrink of a packet without active
encapsulation; adjust_room cannot tell which layer an unflagged shrink
removed.

Fixes: ec20dee2f2c4 ("bpf: Clear decap state on skb_adjust_room shrink path")
Fixes: 486cdf21583e ("bpf: add End.DT6 action to bpf_lwt_seg6_action helper")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/netdev/179680550482.3148.3977482052125443948@kernel.org/
Signed-off-by: Kyuwon Cho <kyuwoncho18@gmail.com>
---
 net/core/filter.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/net/core/filter.c b/net/core/filter.c
index 4e1e1b71049c..8faca16950f8 100644
--- a/net/core/filter.c
+++ b/net/core/filter.c
@@ -3789,7 +3789,7 @@ static void bpf_skb_clear_encap(struct sk_buff *skb, u32 off)
 	thoff = max(skb->inner_transport_header, skb->transport_header) -
 		skb_headroom(skb);
 	skb_set_transport_header(skb, max_t(int, thoff, off));
-	skb->encapsulation = 0;
+	skb_clear_encap(skb);
 }
 
 static int bpf_skb_net_shrink(struct sk_buff *skb, u32 off, u32 len_diff,
@@ -3826,6 +3826,9 @@ static int bpf_skb_net_shrink(struct sk_buff *skb, u32 off, u32 len_diff,
 	if (unlikely(ret < 0))
 		return ret;
 
+	if (!skb->encapsulation)
+		skb_clear_encap(skb);
+
 	if (decap) {
 		/* Match skb->protocol to new outer l3 protocol */
 		if (flags & BPF_F_ADJ_ROOM_DECAP_L3_IPV6)
@@ -7177,7 +7180,7 @@ BPF_CALL_4(bpf_lwt_seg6_action, struct sk_buff *, skb,
 		skb_postpull_rcsum(skb, skb_network_header(skb), hdroff);
 		skb_reset_network_header(skb);
 		skb_reset_transport_header(skb);
-		skb->encapsulation = 0;
+		skb_clear_encap(skb);
 
 		bpf_compute_data_pointers(skb);
 		bpf_update_srh_state(skb);
-- 
2.43.0

