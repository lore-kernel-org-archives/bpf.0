Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797089857;
	b=bHWEd8laifpEG0wrK1P2yNItHEDiV//FTo/OIMHXzwdM/+9R1o+aNWxiAzSLE8An4v7B
	 js6FokIpmlLFU/XJ11QqKMt0QfGEAbIwC6ICMhSTIqvxPCAB+zSBja2saOBUIplnKpjtf
	 bj9BZm7NfQ4zv498RfO/hXT1e/JPyk15aNcnbWiZ9Z1p1C287P9Dt84KlcXfvMqsZKKD/
	 UG87vQ9mMUGLo9rp3dmlxhUBU/eYGLLcWvOJ1BzoiVC7r5vchfqt5uc+2mHjTM7QhlZF8
	 b5A2gyTbXhA+KDLdsgAgp1HVJfJLaoYtUmWwk3CWbKwsFtUFcGyYoxujA71KAy0o/jA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797089857;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=znO/R9DgbMvELJTmr8SrzTQlS3Og2ou95880HZAQKFk=;
	b=Xuq2rO4v0+lWJQuuoB/5vM4o0/LpXV+kRky+5sY/V2DVdczv9WnA6FBehapOdO58/7Qf
	 UsbU1tIlpWol+WL317jmqraO8ELVW642iTsvik23gwBh4qCJCystJybubNZvl8IrUbssM
	 9RWk3SRxaFO/bXdGXcZhyR7XWpzi7rbTl1G3mbqqjz3wsI+gekc5XKkXuH7NGQJlBfugy
	 yKtNXcu4I8a6IxsWAvVi6MTGn6gL1tgCRdsKT0BmaIZxIbFZaCzd1fT7/2SwmiKOO7BV8
	 z8FByTy3iRcsmeyTsrqldjHYRxQ0i1vzEF+Cu/5pfD7/irgJliy6ORTyvwtY9Pv2uBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tw4oOdMD;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A8CF606A32F
	for <bpf@vger.kernel.org>; Sat, 12 Dec 2026 15:37:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A8CF606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tw4oOdMD
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38747f42472so2948335eec.0
        for <bpf@vger.kernel.org>; Sat, 12 Dec 2026 07:37:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797089856; x=1797694656; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=znO/R9DgbMvELJTmr8SrzTQlS3Og2ou95880HZAQKFk=;
        b=tw4oOdMD8ytokPAaT//cWzu3yMOYYNNHMbtBeupenfiu3sykvY8T9FhlMY9wTR0XCk
         4N98eVWjdQaXyI2w8kGwNyH7FW56xqQ7AxBEGVDBFeZ/nETKyY57t32LiXUMeILW8q2N
         pIQzdY/lNvcZBiy2W7yN/1cg72s69k1IsxUR6MnRF6nKD0uAp3CJD4XLTQnLP5dgucyH
         hf6NNszuCR5UnLnQSam+vAnBs5EUwG/UKYzKQwFTKR7Ft20UDpYpejP+paf2yYN+JKV1
         LyuKUOWHDQB6lXwWkolCzeMlFs5xWLIPQkqyD3RZQFQbKhj98tbe7l43zlQu+bQP48K2
         jZew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797089856; x=1797694656;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=znO/R9DgbMvELJTmr8SrzTQlS3Og2ou95880HZAQKFk=;
        b=u88FczDZbeJhhzyZjIg9N90uCwELa2AsibFE0e2DaLcj9N79mJEVezaC4+0WSkMZOs
         HVQVnh1mUxGewSN+6ij+dJvp8nycx/SnEjIyWhsFblU2zT5TT+tzqyUpJMD6v0S59ihE
         PsKGJMz6uUkhYWy9LZrH6BBet3VfHpPwN7Ety90OvQWavEUbO8rLcQ4jxKUw15qO63VY
         up5ijjH2lkiyAZtx5I979OaCml8iad1uQv/VG3oTfM0YQHlWl3FcywMknOHwnUacmQL6
         ZHi9+efh50pBkkNUoLWaUdirlGp/g0LnqruYuF5VG+I7h/O3CWF6np1XwPHbIiku5J1c
         rB6Q==
X-Forwarded-Encrypted: i=1; AL+hErG5O1hFr2tPIOI8kRwyIUPiv6ObovK0TKLJOLvS3OoLi6HnN74jb5eApu/OTfuqy7wayY8=@vger.kernel.org
X-Gm-Message-State: AB4q+uETwAYGYBPN+SM7ex/P7e1HCvhCOUsuLnKzNDHJ0rmEpsrI87ot
	+5Y+FAMAtelvK8YD8Ym5WtrSuoYmTI1Nz3WoPB4ucSTseR0PzBt4q7W1
X-Gm-Gg: AZFdTZd+cwImEx14cDJTQLgN6EPrMJxZKg6qYYsxYo3x5inS2IeZVhJylgjh8eteZiL
	4e/nc1o0Js06n+rFsCDekrapXc63QbeZEyA9rMBgmxjV0tU0ukJ+EBHeGTNaL8dtR+FUxKLgc3e
	2U5Mg/rM4WG8fn3aUByXJOSagcXbw8R9g61Ul9X0wws5J508BmWZZHmNUSvJ0IRZjOeR7AioxhW
	swtuzlCfdjW4ZNLnWBayA9IEXw/XyLHErmlFKs/cgjuyFV3dRBx0yDsZDiQxdyG6BwRWg08hQKe
	jOBqNePqfiuP3aNpTjDdJ+u5pr+aLyvVuJg58NAu7ar2DZVbh16WzvMaAODC3hsYiY8dWXnLDVf
	k4oWJNhp8nMgRYuYFb6M2bNgH1Uks9qcbzbHycuonJcLDN9pqtj5THi8Xmw+IHL6TDDRbxm0WOd
	/iozpI9CveKFQkpH62XOoNAjPhm9nQOHOjLRVDCT3I6onpOPIHeEmDJiaePFSveZwqEHRge6ztV
	3bLufaOsIRJAVFwOL08uQy2hdokE19mXeSmCgknANbU9wZul7iKbaFSln0NClVaJcKaeWlheZII
	oaMo6pXc5iZCXwMjzdcqeahvbN50R+nFwLU1Rvo4EqZp36bFcWNcWOL5Q8sh1zTqUf0=
X-Received: by 2002:a05:7300:4305:b0:386:a8de:2bfc with SMTP id 5a478bee46e88-389fc92e725mr1158741eec.6.1797089856431;
        Sat, 12 Dec 2026 07:37:36 -0800 (PST)
Received: from d4082dd914b5.tail196be.ts.net (vldb.skku.ac.kr. [115.145.173.180])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f7288d2bsm9497461eec.3.2026.12.12.07.37.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 07:37:36 -0800 (PST)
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
Subject: [PATCH net v2 3/5] ip_tunnel: clear encapsulation metadata on decapsulation
Date: Sun, 13 Dec 2026 00:37:10 +0900
Message-ID: <7d69a355a6cc249d5a91c3bedcc068fa8162e332.1797024885.git.kyuwoncho18@gmail.com>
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

Fixes: 179bc67f69b6 ("net: local checksum offload for encapsulation")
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

