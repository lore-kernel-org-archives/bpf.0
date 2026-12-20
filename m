Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797729656;
	b=dDHuXfcNtuVJx3pnxw4n3ucx4+c0bmRLURRKGGYVmDaPWMTpJSR/hLz7jbTbr5E1Wr1P
	 A2ALOoAJlIrdHs8FLGZWsgxPo6fQpfD4jpoFzv9R6AtSTA44pVIgfdY+DbmODhJBmZg/9
	 tM++HU0GcbcKHLo+CVst1D4OYcbUZL0vh+FW3XR6YInhBoNOGu7BR8MjNNIl2cEOXi5Ot
	 5zs4PRG3ykeic/dRqDwEiQ61RdhpiyCljyLgAV0lUfBMWjqZsM0RXyJHO6BsmXeZke0tx
	 7MjOWy2UlHCbhYaATts5L53uAOUTo2jfSrAwUaKK/HEp+e8n3UvEeQy5BfO/Yrj6pZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797729656;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mE9g4M26Isa5YutaxSQkEODAzqTaSbX8uBw8Lt4R9us=;
	b=WzBWtcSwY3nfz4tL20lZL4Ftd2jueJmpYBFGctne67301oRZWHdqZ5yYqOR+17fR705j
	 RvVYzJ3Fr+e8VO7MaaKscbQw5HSolKmdGlrSYTf7PGv4qRZ6Xe1E3luYUe1SO2ACQQ1UQ
	 EoU7PCYczcXu3UMvrxOKdKV88/hpHY/lHbgqMMO0IElen5TjC3xVKZ7O9VmM0myYEKRMd
	 gK1kC+ttgzaxTUpbRNBiW8/PgoEIJftvbL34HHz9sGZQtpj1WjtohQ7hmnEtTA4i9XPU8
	 yMaw9jJg3+m7tZDG32PNosDNscbseISzqaj2qTmpDtFZ5WEAsS3z8oNxwCi7xweUjKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yClhuOhA;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88BAE606A332
	for <bpf@vger.kernel.org>; Sun, 20 Dec 2026 01:20:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88BAE606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yClhuOhA
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-387486ad5abso5543911eec.0
        for <bpf@vger.kernel.org>; Sat, 19 Dec 2026 17:20:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797729656; x=1798334456; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mE9g4M26Isa5YutaxSQkEODAzqTaSbX8uBw8Lt4R9us=;
        b=yClhuOhAhySGpi465RLMAoQHWoBxrmYRVaVFAO/FlGG7ia42Fs3kNcFq8znQ0D5jJQ
         yc0B6kQVKCOoEqpNDsanfk59634yK8PJEmpugROs5l2CkL1PHgMBQEqrddZBR/bjEbXT
         PUdecNprD0b0FQMRObG0LKWVcJ+OSK2HVx0Ut3EF4Cyf5FFolYHtTbilROUf81yhd8gE
         9I4YUVB9RRsZlMtBG9PbekjAR+2Dnd91UYsae8zv+c9t/s5mVFX0/Vs0AD84MD+JyvaP
         I2dT3t8zAe2NhwNPZCkHQNAYFkMgcXL+vgA/o2fp4q76MK5jKynIaCcueYt6Ib5pve+J
         QfNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797729656; x=1798334456;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mE9g4M26Isa5YutaxSQkEODAzqTaSbX8uBw8Lt4R9us=;
        b=mVbsdRT+Tp1SA9IXC90tabS759isG7gIVSaKm3TQano/WsBndnRO5nrFvhqS7Y1EI1
         bIBHyIQvAXbZ+IraJ8cei0H9uY1lM0u3/C/4st4689mbFBbcgjKdL2GPzxWF9s2lDrjr
         BGSKW4E7V9KP3zHzGGmkvidkqJfSuNCNXD4gx/2kTj7YWxRzOCJRo62rLnrJ2XeW1hGz
         Wq2UEb9geNCr4Cih+6F/kiMgpzsktMLRUsh0sZhzDBzQrQCjwy7YhlZ0in2B90kxhGW0
         9dWphmuF7j6zJcOU/l2+LpkdIpHq7UENVgt571ys8kUHx8bgmjb2TR3QMhWNYtW1TbTe
         mRsw==
X-Forwarded-Encrypted: i=1; AL+hErFsgnuMGtfomJisPBthANbLrdqNXzlj60RppFcvh4X8ytW5dAa8Ve1lUVBWZBVW4CAv6F4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGKngb5GvPuOOWrZZsQBA0vHUrEetwSQknpykSRrsX4tGQCSg1n
	XULpTmNsJd1lk2763SK03DzBCtjGTe60lKBOx2Bwes38kRgM39t3jrQh
X-Gm-Gg: AZFdTZdZ84TikvqHkEdE4SVz+WPlBo1g/3W3PzLB8NH9lDHePK0Sk+gxGMSevwA6W7Z
	SGwE5uzlrMinvn0vYcABOzWpWgm7s0Y6NUDixYTor3zsYRBVua6s75Dugogml9VBX/uSqyNItxi
	okbU/iDSZ6zgxKykXL8fsdgjAUBZVPwafXfNIjwm/HedJTbEVzGYx7nMe7bD1uZ7SIbXM8T47IE
	LciU3RVDXEK0tTITkFAOKm4kINyikl20KhcMzZ4H8TXYUblpjlwPuXTV5/kKWVgS+hHXPrzpkPy
	iyApFq3fnl68gXgw2Jaa+sNa5M7o3+YtZ9/J6duUflmnCvMUdsUvsIdZ9Ap9bg7EKNabBzeUPMR
	pEKa2YP5BIo8rm8xskYlT0c5kkDIsYt2YzO8gCB6d2UqM/ofvYLlM1BvtOFJ+ck/LFvemn6O0p6
	d5g8xq0pkYjbzVgzsyWdhL4b5kXUunAb0wLJfcF9aMRIZoIKHN0kd3n8T6hOqelQfiDyeoDsBCW
	TEE5IDqMWuy+Wt+sYKIBRZ3VQk2A86rnme0B7Hqa0vOapUuaIPn+VDMxtbkZfTfwdI+MWkj9RYP
	MOG4SAPzYqPu9k8eNXki6XS/HwZhQ1PL16gSd/aVYPTuoj7UpwDbrL0ULD/ZWo0FfJiEAk3OgD3
	TWcKcxt9zzI/g
X-Received: by 2002:a05:7300:7488:b0:386:b351:d5eb with SMTP id 5a478bee46e88-38a9a38e586mr4970442eec.7.1797729655685;
        Sat, 19 Dec 2026 17:20:55 -0800 (PST)
Received: from d4082dd914b5.tail196be.ts.net (vldb.skku.ac.kr. [115.145.173.180])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a30030bsm11042697eec.9.2026.12.19.17.20.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 17:20:55 -0800 (PST)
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
Subject: [PATCH net v4 6/6] xfrm: clear encapsulation metadata after tunnel mode decapsulation
Date: Sun, 20 Dec 2026 10:20:04 +0900
Message-ID: <13178b0db26fe5b8c0dada9baadbfe320f0c0c00.1797722463.git.kyuwoncho18@gmail.com>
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

xfrm_input() removes the outer header of a tunnel mode state and
re-injects the inner packet through gro_cells, but leaves the
encapsulation state of the skb alone.  A nested IPIP packet received
through the IPIP states that IPcomp tunnel mode creates (via
xfrm_tunnel_rcv()) keeps the inner protocol and the inner header record
of the sender's tunnel transmit.  After the second layer is removed,
inner_network_header precedes skb->data.  An MPLS push then keeps the
stale offset because inner_protocol is set, and OVS fragmentation uses
it as a negative length.  ESP and IPv6 tunnel mode states leave the
same state behind.

Clear it with skb_clear_encap() before the decapsulated packet is
re-injected.  Every mode that removes an outer header (tunnel, BEET and
IP-TFS) ends there.

Fixes: 48d2ab609b6b ("net: mpls: Fixups for GSO")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/netdev/179752402947.3147.14305599023090182482@kernel.org/
Signed-off-by: Kyuwon Cho <kyuwoncho18@gmail.com>
---
 net/xfrm/xfrm_input.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/net/xfrm/xfrm_input.c b/net/xfrm/xfrm_input.c
index 5ed87d51392a..1e7c3a52ac8a 100644
--- a/net/xfrm/xfrm_input.c
+++ b/net/xfrm/xfrm_input.c
@@ -747,6 +747,7 @@ int xfrm_input(struct sk_buff *skb, int nexthdr, __be32 spi, int encap_type)
 			sp->olen = 0;
 		if (skb_valid_dst(skb))
 			skb_dst_drop(skb);
+		skb_clear_encap(skb);
 		if (async)
 			dev_put(dev);
 		gro_cells_receive(&gro_cells, skb);
-- 
2.43.0

