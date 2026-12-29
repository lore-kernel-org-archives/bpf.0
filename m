Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798587156;
	b=JPTaKr4RfSd0x9E3YN7DowpaWr7MrLF+9gcL0WDXitjsETi+kCk3QrFhPPNGd9d23XnH
	 50RNYM2lmGRPxTyFqG6otI+CXzHaUd52YGS+87IcnO07WjrWPy4O3I3/4tJKXa6+GxpdB
	 VT8X7UrYhqG/Rdlf+tOn3FFUf5txq060MeRqHvN3BfrzqTzWHyZKjPDGqojd2SE3AWGDV
	 4cfGg7Czq6D8Aw3Hz0VWcA5DG+cQ2V6y21OQ552ft+B31Bb0hI7K2gVCEbj3g78YIdnk8
	 IPr1zCOn9NtdDcLgchfA3YooSe+dxOLza9KcJaDJG5yf8JMK6XjoI8kp+wOqdq3pE7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798587156;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=SRD0DDFy669Z3oRaqZ5pBU1GRluLns05EIUcpLl991k=;
	b=0VvY5h2iw29ELtusezS5XHBwmQYTRrJQa9d4wDXZJuTpB9lJaD3/4PRIYoXGrTrdCYLv
	 6a0CIc4cr/HZ977ohtOhb7veFUpNUWExZEQGINCO1sMDLPCW6W9jpCzreWvHzTimL6Bh8
	 f6+ZEmXVbFhw5xB2ZhKAKSkFpi8hheh5r1M/88U96+b9uOpC9sJI7iTCJClLbiXlGg8x+
	 zT3+aMKVZTw0yMRfa8DcrGG+adWaaMM7bZo01e0oYJZkyMgXNBQfKqMdcaRJZD9sQvmAa
	 hbGbPj/fyUMzo9WyYlJvgn+3sWRvNCwU0u9uRy6W4/JNxwC4ZHXc0KPtqPxVztcOqWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L76lDewg;
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3E63606A31F
	for <bpf@vger.kernel.org>; Tue, 29 Dec 2026 23:32:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3E63606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L76lDewg
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c56b64846dbso1209593666b.1
        for <bpf@vger.kernel.org>; Tue, 29 Dec 2026 15:32:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798587154; x=1799191954; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=SRD0DDFy669Z3oRaqZ5pBU1GRluLns05EIUcpLl991k=;
        b=L76lDewgPnqknlhTAnLZkquJY/2cN8svuNEn/030Wsp0cgjeTTOrHv8Y1Bw4pR7G9g
         GeALILQKNPcYX7zirJRA++ZrrsfwOL+SB4thIAavYvAyHOD9VfOkrIM7cvROhbqeX2JD
         17DU3WNIlnDWX2yGDtGO9m6O8NNScSDXd2VHxI7xApfnBcY4CmQJr6FFaKwed1tcwj9D
         tQxJX7g8SwyfNIA0sFhsug1vME0hDRNc71i6jvU5l2Rws19FRT/KmDbrBwnN6RKK0Hqe
         BIfAsKsQuNRH/HdinIEr36UdZqw1iIO1bYY4E5HjOrClRqI4UyyigBqXgi3RCIpszi2G
         QuLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798587154; x=1799191954;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SRD0DDFy669Z3oRaqZ5pBU1GRluLns05EIUcpLl991k=;
        b=XKCo07EYw16M1EfBglgGaHGa9llBQjs+cbX1H99wk+bsqJma7xm5rVJIRmvgpIav2N
         WYhvd0Ar05Wajz9tEV9UIqOSRZyx1T6CwxOESY9bZ6koBQerKy/9yN+X4SLlzJlwsESL
         wqRXQTmSTQm+iwFtxSC7xHLba8EaAB0Sng8pfDid7s4Iy+BKSq9BmSGKFm5YU3nFHuQK
         KYYS0msZz8BBiu8qX/4B7I2d0Puj1DOOVLvT42x4eyRAJqZT4ndvF8GRyyvvuuPet6/p
         a/Vqk1SkUTmazx1LNZdCOP602/A5YeAO4QtCocJhu/0VHOC2blcklkWM/ZqiENKk8b1S
         O4sA==
X-Gm-Message-State: AB4q+uHFGa2ec3EiVF3FJ4ct7UFW6ufh53J7jfdNVGTo4rouT0dmEPtU
	cGVwdCm7lQpN0TZh+sn80tqvb+a2n6pEYejttKCoYGRtqw4nRzk9wn0/
X-Gm-Gg: AZFdTZeQD06XgxdBJqbXS8blKqO+qSBv5kF3YeYK7SL3EsvSYiP8SYIQaFTCfIGeUUv
	ERGZS7orZE8xfZJ4LPZlj2M5ZOS0UL6rSuWe+R7EBzmmkWMGcQZYuHQK5knxWJFJV0HbDpLBTYs
	LtgLhm62U9yk+INU0ydw78PaavhzZqqjvNrYGSz3EwaQwQ+vD78IBnFjY+uCj34ZVWM/dREbFv0
	WjsMZATX5gvroTqRliZLD/mOyeXKXdWVQNamE8A7FNGzsNUas868hAeoy8MGD1alvTn0Bs3UbaD
	dLFTAcLjFxkWdglFVZPnsxolVb75ycse1zugDvRnpEBvqPIu4BOjSa0HkNh7yaKESvfiKExSgz7
	kEDpqeZnxWhcdgMZZmIVr37jlMOY3RwfgykKxHK065BJzZaULI8vBP8GrwU+1UtYTkrEoyMQlWV
	7EDBU1nE3lxelr0xk7SA3N/+VzjFj9mn0JM6fg8ar7FwZEaiJGCxhfQ576YfuVTUyHNGVIi9KAF
	pDNW+I9MxcEXrsH1l3ueZ3E53Xxli5JkW5B0ctkXJ3XnI1Fhs5dC2iluOOUfasMp4cRKtPmVyHI
	3BAsCuNixwfy/x6oTXff+0tnmPJ7Cf7zR4Z7mhnrvsQdKlOCUcvM6nOnYWlTaZzWlSmfTrb5RYB
	vo5qYjFRk0Q16s7W4ay4OusBwJM6G+3EfTlH/u3SfwjkY3ABvKLfRxVPRWm+1Nu/JTxrmHpT/3A
	9jUrpJZaHQc+WJ9ZoTg6lbkxofmB8nJ8eFmawMhkkX
X-Received: by 2002:a17:907:3d52:b0:c55:1e95:d68 with SMTP id a640c23a62f3a-c59ea827582mr1510620266b.23.1798587154140;
        Tue, 29 Dec 2026 15:32:34 -0800 (PST)
Received: from DESKTOP-NFZVUTU.localdomain ([176.240.168.105])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a65ddf3sm914069566b.72.2026.12.29.15.32.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 15:32:33 -0800 (PST)
From: Utku Erol <utkuerol71@gmail.com>
To: Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>
Cc: bpf@vger.kernel.org,
	netdev@vger.kernel.org,
	stable@vger.kernel.org,
	Utku Erol <utkuerol71@gmail.com>
Subject: [PATCH bpf] bpf: xfrm: Fix netns reference imbalance in bpf_xdp_get_xfrm_state()
Date: Wed, 30 Dec 2026 02:32:25 +0300
Message-Id: <20261229233225.1738174-1-utkuerol71@gmail.com>
X-Mailer: git-send-email 2.34.1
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

The opts argument of bpf_xdp_get_xfrm_state() can point to a BPF map
value that another CPU or user space may modify concurrently.  The
kfunc reads opts->netns_id separately when acquiring the network
namespace reference (get_net_ns_by_id()) and when releasing it
(put_net()):

	if (opts->netns_id >= 0) {
		net = get_net_ns_by_id(net, opts->netns_id);
		...
	}
	x = xfrm_state_lookup(...);
	if (opts->netns_id >= 0)
		put_net(net);

A concurrent write that flips netns_id between the two reads unbalances
the get/put pair:

	CPU 0                                  CPU 1
	read opts->netns_id (-1)
	skip get_net_ns_by_id()
	                                       write opts->netns_id (id)
	read opts->netns_id (id)
	put_net(net)  /* no matching get */

The unmatched put_net() drops a reference the kfunc never took on
dev_net(xdp->rxq->dev); repeating it can destroy a live namespace and
crash later users.  The reverse transition leaks a reference.

This is the same bug class fixed for the conntrack kfuncs in commit
fdeba03fea78 ("bpf: Fix netns reference imbalance in conntrack kfuncs");
that fix did not cover xfrm.

Snapshot every input field of opts once (READ_ONCE(), and a single copy
of daddr) before validating or using it, so the netns_id used for the
get is identical to the one used for the put and the lookup inputs stay
stable for the invocation.

Found by my audit of the kfunc set with AI assistance; analysed and
fixed by me. I have not reproduced this on a live kernel; the report
rests on the source defect and the conntrack precedent above.

Fixes: 8f0ec8c68175 ("bpf: xfrm: Add bpf_xdp_get_xfrm_state() kfunc")
Cc: stable@vger.kernel.org
Signed-off-by: Utku Erol <utkuerol71@gmail.com>
---
 net/xfrm/xfrm_state_bpf.c | 29 ++++++++++++++++++++++-------
 1 file changed, 22 insertions(+), 7 deletions(-)

diff --git a/net/xfrm/xfrm_state_bpf.c b/net/xfrm/xfrm_state_bpf.c
index 4180c317f9bc..5cb9e6056d9d 100644
--- a/net/xfrm/xfrm_state_bpf.c
+++ b/net/xfrm/xfrm_state_bpf.c
@@ -67,6 +67,12 @@ bpf_xdp_get_xfrm_state(struct xdp_md *ctx, struct bpf_xfrm_state_opts *opts, u32
 	struct xdp_buff *xdp = (struct xdp_buff *)ctx;
 	struct net *net = dev_net(xdp->rxq->dev);
 	struct xfrm_state *x;
+	s32 netns_id;
+	u32 mark;
+	xfrm_address_t daddr;
+	__be32 spi;
+	u8 proto;
+	u16 family;
 
 	if (opts__sz < sizeof(opts->error))
 		return NULL;
@@ -76,23 +82,38 @@ bpf_xdp_get_xfrm_state(struct xdp_md *ctx, struct bpf_xfrm_state_opts *opts, u32
 		return NULL;
 	}
 
-	if (unlikely(opts->netns_id < BPF_F_CURRENT_NETNS)) {
+	/*
+	 * opts may live in a BPF map value that another CPU or user space can
+	 * modify concurrently. Snapshot every input field once so that the
+	 * netns_id used to acquire the namespace reference is the same value
+	 * used to release it; reading opts->netns_id separately for the get
+	 * and the put lets a concurrent writer unbalance the pair and underflow
+	 * the netns refcount. Same class as commit fdeba03fea78 ("bpf: Fix
+	 * netns reference imbalance in conntrack kfuncs").
+	 */
+	netns_id = READ_ONCE(opts->netns_id);
+	mark = READ_ONCE(opts->mark);
+	memcpy(&daddr, &opts->daddr, sizeof(daddr));
+	spi = READ_ONCE(opts->spi);
+	proto = READ_ONCE(opts->proto);
+	family = READ_ONCE(opts->family);
+
+	if (unlikely(netns_id < BPF_F_CURRENT_NETNS)) {
 		opts->error = -EINVAL;
 		return NULL;
 	}
 
-	if (opts->netns_id >= 0) {
-		net = get_net_ns_by_id(net, opts->netns_id);
+	if (netns_id >= 0) {
+		net = get_net_ns_by_id(net, netns_id);
 		if (unlikely(!net)) {
 			opts->error = -ENONET;
 			return NULL;
 		}
 	}
 
-	x = xfrm_state_lookup(net, opts->mark, &opts->daddr, opts->spi,
-			      opts->proto, opts->family);
+	x = xfrm_state_lookup(net, mark, &daddr, spi, proto, family);
 
-	if (opts->netns_id >= 0)
+	if (netns_id >= 0)
 		put_net(net);
 	if (!x)
 		opts->error = -ENOENT;
