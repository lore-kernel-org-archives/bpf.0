Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796675713;
	b=bNvQkHzUuYOiBjq3HaJPJrMFPFQ4DS/iJWMrmbf5nQew6OTWb6uchPTWLrxH1s6+x6Nv
	 zk5GAFiae1stOOjQblxrTZT1E8unZ1OpYeCGahYZHrUlLZcF1b4mQsqI8bRAjVtdugdet
	 6RGeGgvao2WmvlXMC5XK80DJ/jcxbsBr65GfearbGSTXTxelEJ+bWPqDQh52Z4USbvWYm
	 GuAvN2SAyRINPq8SU3rceFf3O//7qtoX5P2RZwwV1LC7BVSMZoV30QOyJp+9zvBwR81+s
	 hByRZI/E0Nn9PhNKX3zpYdD3f+y3ePwurQepLioFwx4FAlm9pHnwpqZnp9NRNR49N9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796675713;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Pq4trUgrAIf2NNzWRgMuZJQzgs2hVbKWRKYsvEvxdrQ=;
	b=0jkTEVaQ3YvfcrTqtgeWr0pkQHR9NjdewtCKJH7mppsxyLPlID0e0DY8mldgAbEbL3cj
	 LDeptFVFDpP+Ec3gtn0Ba+aLA3swO/L4Wuo7fO40vrNbFvnSdHBWelSkR+riUQEFy2dzx
	 ar3B4FRFyTFLroQQeKybhJBMcm3xTv/jPDDXobTN92aE5cRAuGidAlKKXpFJWO7ZBRJJl
	 lO8obGvETj4Ju6fpwvuymDOZRJDqMh+tbslRAaJqSoGQBsc2nL4pPIAZL/Ph5Uu+RNA2l
	 a8h3kFtxm8xFtTq+RG9mnjbxklJ0++kq5InjKJLMvKd6ML1c7YHFPl4/SGVS5p5/nIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uNSiLrHh;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3866606A680
	for <bpf@vger.kernel.org>; Mon,  7 Dec 2026 20:35:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3866606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uNSiLrHh
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bb9d8e8e90so39380385e9.3
        for <bpf@vger.kernel.org>; Mon, 07 Dec 2026 12:35:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796675711; x=1797280511; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Pq4trUgrAIf2NNzWRgMuZJQzgs2hVbKWRKYsvEvxdrQ=;
        b=uNSiLrHhl20mSkAB0mMx/y0lY1DwFolvc1ux+KfW9zqqtEI34lyA5mHPx9MTZojd9T
         1VzpbTXEin4hh0bHMfEYm3cY4ICK0EHtbb//0KVx2cfxLmCfU0WQNlHs/mbpTxp4Z4im
         MV9DQrqjjsZ62o5kD4x3B/R9CXdhtf+H2ePVB7TSqojnhk3nzKOfGDcj1ZawLLlES2em
         O/woVK7VeTjP6/piab/QJq27cq0Ntl66LBZ72xhIl/ojpGTpIyKP78wxsROXcko3XE/X
         WIIPchg/WlvFOIxnq6aLU3fapz1z22YesMVqWRq2uqJkRBlQHQTCs78IUx4bXVZ6z0+n
         Vj7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796675711; x=1797280511;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Pq4trUgrAIf2NNzWRgMuZJQzgs2hVbKWRKYsvEvxdrQ=;
        b=zFACTONy6WiKt3UYawQgjVGC+cCr48IRoPNjRe6f/ot9B4CIcYavhtW0MjAOWkLIYZ
         6gM/0Ptr89ON8Zk5U6p+3nyINAO7rbtv5//GLiU0HtR1ktpw+AVqgZgCYG6paI92NCey
         Qf2eruGQm1nXlIdzBqQiX7AJDKOFtY1rJUc+WJrmAkiFazUAKEAUiniLM1BxMZEVTiIB
         o7DLelIsTUFU+6o+wc4FqOM7yyS7OayLW+/YNPbH4chshueYJeACKsN4mlAHAXiG3rl9
         LiYeC0xSvzYLtAzB39jx3wfp938J8rrgjrwE4Q8SlCHFZA6DvISaxbDH4o8JuquR7lbz
         A4Fw==
X-Forwarded-Encrypted: i=1; AL+hErGiCDyp1TiZlsmcmH5IqOsy9XP9TclxVLIewxqctoEGo8gs04X4krEzelMOJVdEA1tR7Gw=@vger.kernel.org
X-Gm-Message-State: APuU4Z/ieVO14ASlyQ7wXoO1qhspsw52nwy7DJ0afJKbizlTKsCXlsi5
	zYtgWNzDTfWnJu1gQEj01sCvuJ0m3X3xCw4UHlsCne9AeqbL6RkfkCy4
X-Gm-Gg: AZFdTZfDOmPPtLhBOwTqvP90w7FEJK7tmzpFKNx5eLGmIqNzTQw6POHt6KBTiWr89xF
	kpI2Z91zGDsNIZEd+O/3WDXxC9D+Br5iC5xILT1HQc3hYnv9GffN1bxvov0YPmCGV27gQ0hnwIG
	K5IIBukeSK+deVkLdIG9itoU1PugKdBWZt6BYaZ95j9gjtddfHcvY/QGWhEeoE0lzRc52d3seg3
	hBxgr51cdxheZjR1rFmrkmCIjMCNnXi/JPaGX5kEa4JW1IyTE5sE9QU05kcu4aQVa+Wg2X0no2y
	aR0k7n7r9KCFSOTuQGDr17MedPTy0RAMcs9yEYtSZEm9qCwFrgaJnxCFls145IyriUgiqDT5Y/x
	kQdNUMzVVSxYCseMAJmPIq2XE/OBypT3jiwnTb7R5JyN0HBxmjtD1iHbQWMNKUSqujLzeJmBSo8
	hFQkKonJLvgYTymaPFJY2vLuQ6cTjcr433T8QPjVDyQxdYf2hHGlMDo6tWmO3h7qOJ8lMbamt5c
	HqRzZfwjquB0AwL+cVqNS1gS441J6tJJIU3UvbK2+HNs28alF7I8EQUftYFEOsPw3gJdzjouQtN
	ZAfr5zd53cc9ZyppoY8BRGsxtQWaVR+i934CTHL/hfsDky0=
X-Received: by 2002:a05:600c:354f:b0:4a1:f377:5c68 with SMTP id 5b1f17b1804b1-4bbeb8d0d7fmr230166505e9.34.1796675711081;
        Mon, 07 Dec 2026 12:35:11 -0800 (PST)
Received: from nixos.tail416d29.ts.net ([46.56.66.94])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc07e63626sm1678625e9.3.2026.12.07.12.35.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 12:35:10 -0800 (PST)
From: Mathew Kastrama <mathewkastrama@gmail.com>
To: netdev@vger.kernel.org
Cc: David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Pablo Neira Ayuso <pablo@netfilter.org>,
	Florian Westphal <fw@strlen.de>,
	Phil Sutter <phil@nwl.cc>,
	Shuah Khan <shuah@kernel.org>,
	netfilter-devel@vger.kernel.org,
	coreteam@netfilter.org,
	linux-kselftest@vger.kernel.org,
	bpf@vger.kernel.org,
	Leonard Lausen <leonard@lausen.nl>,
	Mathew Kastrama <mathewkastrama@gmail.com>
Subject: [PATCH net 1/2] ipv6: Honor throw routes in fib6_lookup()
Date: Mon,  7 Dec 2026 22:34:37 +0200
Message-ID: <20261207203438.433842-2-mathewkastrama@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207203438.433842-1-mathewkastrama@gmail.com>
References: <20261207203438.433842-1-mathewkastrama@gmail.com>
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

When custom FIB rules are configured, fib6_lookup() performs the lookup
via fib6_rule_action_alt(), which takes any result of
fib6_table_lookup() other than fib6_null_entry as final. A throw route
is returned like other reject routes, with RTF_REJECT set and fib6_type
RTN_THROW, so the rule walk stops at the table holding the throw route
and the caller sees a reject result.

ip6_route_output() and IPv4 continue with the next rule instead: there
the throw route yields -EAGAIN (fib6_prop[] and fib_props[] for
RTN_THROW), which fib_rules_lookup() treats as "try the next rule".

Since commit 1c32b24c234b ("netfilter: nft_fib_ipv6: switch to
fib6_lookup") the nftables FIB expression uses fib6_lookup(), so a
reverse path filter such as

  fib saddr . mark . iif oif exists accept

drops IPv6 packets whose source address is covered by a throw route in
a table consulted by an earlier rule, while "ip -6 route get" and the
IPv4 equivalent resolve it through the next rule. Tailscale with an
exit node installs exactly this: a default route via tailscale0 plus
throw routes for local prefixes in table 52, looked up by rule 5270.
Replies from a local TUN or container subnet are then dropped by the
NixOS firewall, which uses the rule above.

Return -EAGAIN for throw routes, as for fib6_null_entry, so the lookup
continues with the next rule.

bpf_fib_lookup() calls fib6_lookup() too and, by code inspection,
returns BPF_FIB_LKUP_RET_NOT_FWDED for such destinations; this was
not tested.

The bug was analysed and the patch drafted with an AI coding assistant
(Claude, Anthropic); the submitter reviewed it.

Fixes: 1c32b24c234b ("netfilter: nft_fib_ipv6: switch to fib6_lookup")
Link: https://github.com/projectcalico/calico/issues/14122
Signed-off-by: Mathew Kastrama <mathewkastrama@gmail.com>
---
 net/ipv6/fib6_rules.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/net/ipv6/fib6_rules.c b/net/ipv6/fib6_rules.c
index 7efb0515b..8055a9535 100644
--- a/net/ipv6/fib6_rules.c
+++ b/net/ipv6/fib6_rules.c
@@ -191,7 +191,8 @@ static int fib6_rule_action_alt(struct fib_rule *rule, struct flowi *flp,
 
 	oif = (int *)arg->lookup_data;
 	err = fib6_table_lookup(net, table, *oif, flp6, res, flags);
-	if (!err && res->f6i != net->ipv6.fib6_null_entry)
+	if (!err && res->f6i != net->ipv6.fib6_null_entry &&
+	    res->fib6_type != RTN_THROW)
 		err = fib6_rule_saddr(net, rule, flags, flp6,
 				      res->nh->fib_nh_dev);
 	else
-- 
2.56.1

