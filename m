Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796964125;
	b=ntBosXkUs++vt+Tlg9JTc7C1pQB9IbvgNrvBng7wJk1PjPFIF6P8hhp/tziK1hP3JqZL
	 5PGt6xT7tX5f2GfxT1smzickash6p0yd+gvkA4V7QMWzoZf5vjNBaLsBbzsnpAq+gb6rn
	 GTQSpLscUBu1CaAmr3ZWBETYd+7xDtn7myXHey+vU1sj3FPeLQGmQJRzX+h15+yN+k7gx
	 rvzQT3Czkn5nMTwN6OGHRE7JLpU2mK3WeVceZnxJAim7+8G4vo3KqR9O+AzcUTtG/PUVF
	 rnkb/Rwh/hhHmCIjyDIXUUocb4Qt7Ucp10E0qenU7a+2gnd4MuPUhh8P1Hd/TAtEkaw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796964125;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=iZ4m72XOi69yZFq7BO0lA5BhHAuE1IHpe3+ekJJfv10=;
	b=BZSnK0aWYyxN+GxFbqoGDnb8mjCB+t2yMl9sL0xT8p9K/Ip7VvPT3R4st/dPEMLlbFpe
	 Vkb+lw5H2cpSzqzS0F/Nj4s4nnul9Njel4/P7HfV1njp07ZjGqcfpnd2Ip4IyZgX//qwy
	 GfjESv1BUIFUZcbSjziPfIwHECvVL2o/W1kAx+/JwqBIkz19dVr1DKTT/rjR7mktLZdbf
	 warNM8CtxAP30EoAc4+CKLwXCyIhjZ1spYa/4Tl42xig3o4jTglt+3Az34OjfarQCmzMh
	 ylkaUPuQkruxAhd724nXaLwYeqI40u/XNR50RWv8RfhJzo9NW26zEhwFwXx/70kDqGw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=qNJI1tga;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFAE1606A325
	for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 04:42:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EFAE1606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=qNJI1tga
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6ba2bd43dd8so3887a12.1
        for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 20:42:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796964123; cv=none;
        d=google.com; s=arc-20260327;
        b=HpSMa+4lEWwgZXd3dU53PBxU4179S6it0WBfh5EPg7kIqno7AE8MMymyftIgshdEfn
         /qBsQl4qYwuj2OPzM6HgrO/lMY1MEqPplIL8VEwX5x6KFNS9SXiQZv1NyscV3I06sGH5
         f9YlV5NBnAtZ+7iBJqhPCiXzwXavRFd5wUbiQSD5jO6ZVCvMOqwEWM5NaQxDGw4VBu0t
         nAALuw5MZdumxvAfbbaVbuCVAi9TtD/274JBAGW4lvvHa5lnUpy7ZdSHqV2oSsj/RkHF
         KO76ihT1pq55aihBBrfqfgNjJ07+yx5YprceyCuhLwpiJS4LYpb/GWbGP6UGY6q72Hgk
         /5/g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=iZ4m72XOi69yZFq7BO0lA5BhHAuE1IHpe3+ekJJfv10=;
        fh=e62BagkzO012c7zttzBUQaUiRUQ6a+ABOdzIrv70XnE=;
        b=bxJHqXlkXWFzqOiFO2BEeqwN1zbtrk6VBNeFJQwoX4Nke2qtoBJkmSZmsAzBg7+eed
         9jbLXu7VrzTh9WAkuYzoN66aYRGOuUNjj9CZ7sgD7WQcD5iYMpsMmnBA3j0H+fVhuQO4
         YRL4Q71VdqyXGfiAD7ifFmxTrvpyT90BETQjZUD2nEtq8vy+GEnHulyf2mZmygr3ebgn
         oL5ezSAqh/oD2gDs+bj3LD5Ykv32exRB1ADqW91VEvQSU3SwxhXyVwOcwC7H4jj92GXy
         sc+bBFZOK3m77uA9NiT5yWqvP0iyYuezRdc2iAhXygscClIRknFQPaJZ4DHDkjbujHSI
         sCqQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796964123; x=1797568923; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iZ4m72XOi69yZFq7BO0lA5BhHAuE1IHpe3+ekJJfv10=;
        b=qNJI1tgaQ7FDutgmUcbzMH8VJlC11I8yM6/n8MBcBwXsIJVlTabnE7qTpXcqc8uj81
         bQtGwWCcpn2+wSSlj8AaG3xG9zVpC+DtpGtAY3PhnPXHIegemVkOgl0d5zunPzdkVrZE
         CjEp5TrdAdtkwlMalN3yhMvdZ2cUh5qLq0/dVUpYgK1ME2Y8NxVo+b5tRpoUcyNOmKBG
         gKHesJS3gR2iDPl8A1v9CwMyQy8vCVkDec2TdY/r13aWyNmAUXwbAR+D56gGjb34Vz6O
         ZRUhMxE1tSWdB3Py7bT8GVkGP4H2VWd+uhTjcS6f3JP4eGAYrTcrN1ocwxSFlTKQWlio
         vihA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796964123; x=1797568923;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=iZ4m72XOi69yZFq7BO0lA5BhHAuE1IHpe3+ekJJfv10=;
        b=aGvQiEy4YD220Nh7ifTnecEszunU40cbAP7ErinFwxQLIu7nyhH/syZVJFoPlYjuIP
         18vyuJ2d7W1C7/wtBC7Pj7NlMuqv2/4+GdwWthHghAGKH8S/wmJ0b7RgtFOtvnTTTLer
         B7rVroDk0uUC0CK+KHlTS8BkNnLtcbzsUV8GFAQ0sszssQf8rs3zbrVlYv3UhxB0zJFo
         Zu7CXBuNZ4fXNKyrLRe/gTTYfr63Vt/M6QsJstJKEiaCfRSWkJqo4u5yTkpNx3uMMZGa
         bMmeik4qScvBjYXZPhDWQtwrRbBdSzicEAVVqDkuBfFF8ND8X3cVJyC35W9AOCkBfooA
         Ra5w==
X-Forwarded-Encrypted: i=1; AL+hErEiA1QTg5qdSmc7YXLORJnN+pw/I+jDDq9flZkb4jqavxxHWUb6QLiFAsADPoSTiDTdBqA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGpzxFdA2K/FT2I3Dx8+5Odcsl7HEaCmUu2BgVsYAfD/GorJzfL
	pkNEFK6GmKGAxgFNVnCO8Uvzp4Lf1Dlu5OBCDJCZXBp/7eicRSFo6h4MEU3snu/vhcXJqCLWEX6
	LFgzRr8lFVYte5AmWnQjlHUBhQS5NO4AjGpICSfeQ
X-Gm-Gg: AZFdTZcnVb1sjL/QFsQ2Q2mwO/Rateg0F5OmLzmHWrs0hKi1Rahon2q/k6p8KoTat2y
	XbASDE0SGSWrKVkGHciiq0RhRhE2TUOMZ2C4nR3jmT6kBXgUv6GMpAt04jwZKfqWGkqwf3MW0td
	I6bUZfHs4A3nJZc0cZjHuMCnF5LYaA1us2+Aci496836idwLue7aZ0+AaJnCzeMZ5id5QjTcnvb
	fowq7J3o5O8KWhFrN53ykbimFFYCESfvwvtNdFbdV+1vl1jcQrXjKUlvGBKgfgND8/7oP5g83Hj
	1OsLFq9TYuvNqBN84ts1AYz4h0u01hlwwz4xg1Yfxid/Wu7Qpm3OoXfks2peALr9woexcSypueo
	gI6CUa55GpRm96Qnej9iQDTDKjOk1z08DKjPaDNaCGhZTCYUtxvWiUIwU5jEgD6Ktq+gKXsNhaC
	hI+VTYDWmNGVz1ceBygg/+ng7iIPrjf3cGcqigGg==
X-Received: by 2002:a05:6402:4c:b0:6bc:c22b:33b with SMTP id
 4fb4d7f45d1cf-6c22fdf2ffamr105a12.20.1796964122985; Thu, 10 Dec 2026 20:42:02
 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1796769075.git.tavip@google.com> <ee3dde496ad3c06ff12c36d822a7f04dc3ee4c71.1796769075.git.tavip@google.com>
 <CAHS8izM_2_0gLsy4k8p_7mKjzi3OGsteafL6TDr8a4k8mOa8cQ@mail.gmail.com>
In-Reply-To: <CAHS8izM_2_0gLsy4k8p_7mKjzi3OGsteafL6TDr8a4k8mOa8cQ@mail.gmail.com>
From: Octavian Purdila <tavip@google.com>
Date: Thu, 10 Dec 2026 20:41:50 -0800
X-Gm-Features: Aa3M54rJNYr7LfKt8FWgLM52tTVgJ2VNXFRXtmAqjEQHx8vlpvfZbJIZGyRb1iw
Message-ID: <CAGWr4cTrN5gXxT5rtq0TdtcxsYD5Ug1ucGFab_zxDMV=F9uMXA@mail.gmail.com>
Subject: Re: [PATCH net v3 4/8] inet: frag: propagate unreadable flag during
 fragment reassembly
To: Mina Almasry <almasrymina@google.com>
Cc: netdev@vger.kernel.org, "David S . Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	Narcisa Vasile <narcisav.kernel@gmail.com>, Stanislav Fomichev <sdf@fomichev.me>, 
	Kaiyuan Zhang <kaiyuanz@google.com>, David Ahern <dsahern@kernel.org>, 
	Ido Schimmel <idosch@nvidia.com>, John Fastabend <john.fastabend@gmail.com>, 
	Jakub Sitnicki <jakub@cloudflare.com>, Jiayuan Chen <jiayuan.chen@linux.dev>, 
	Sabrina Dubroca <sd@queasysnail.net>, Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
	Jesper Dangaard Brouer <hawk@kernel.org>, Herbert Xu <herbert@gondor.apana.org.au>, 
	Edward Cree <ecree.xilinx@gmail.com>, bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Thu, Dec 10, 2026 at 12:32 PM Mina Almasry <almasrymina@google.com> wrote:
>
> First, I think you're combining 2 unrelated fixes in 1 patch.
> skb_recompute_unreadable and its fixes (for skb->unreadable
> inconsistency) and the other for dev-xmit ok. Break them please.

Agreed, I'll split it into its own patch.

> So everytime we do any of these skb modifying funcitons, we do a full
> skb list walk? Wow.

I think that in practice frag_list walks are edge cases or cold paths
(here and in 5/8). But I agree with you that a single skb->unreadable
across the full frag_list is a cleaner design and invariant.

For v4, I'll adopt your suggestion from 5/8 and reject mixed-readability
fragments in inet_frag_queue_insert() right next to the existing
IPFRAG_MIXED_SECPATH check:

    if (last && skb_frags_readable(last) != skb_frags_readable(skb))
        return IPFRAG_MIXED_READABILITY;

> Also, what if the skb is on the skb->frag_list of a 'parent' skb.
> Don't we need to go to the parent - and all the siblings - and make
> them unreadable too?
>
> I think we need something more efficient here. And before any of that
> is done. I'm not completely sure this is not a hallunication. Is this
> actually triggable with a real world scenario? The AI says it
> reproduced it via kunit tests, but that doesn't necesarrily mean a
> real world scenario is possible or likely, no?

I reproduced it end-to-end on unmodified net using fbnic_qemu +
fbnic-mock-fw + the upstream fbnic driver + ncdevmem (/dev/udmabuf):

- Single fbnic NIC with 2 combined queues: queue 0 readable, queue 1
  bound to devmem (`ethtool -G eth1 tcp-data-split on hds-thresh 0`,
  `ncdevmem -l -f eth1 -s 10.99.0.2 -p 5201 -t 1 -q 1 -n`).
- Remote sender transmits a 2-fragment IPv4/TCP packet splitting a
  32-byte TCP header (doff=8):
  - Frag 0 (58 B: Eth + 20 B IPv4 + first 24 B of TCP header, MF=1)
    lands on readable queue 0 -> frag0->unreadable == 0.
  - RSS is updated (`ethtool -X`) as happens when devmem queues are
    configured/reconfigured.
  - Frag 1 (1442 B: Eth + 20 B IPv4 + remaining 8 B TCP options +
    1400 B payload, off=3, MF=0) lands on devmem queue 1 ->
    frag1->unreadable == 1.

On unpatched net, the first fragment pair immediately panics in
softirq:

  [   12.126802] kernel BUG at net/core/skbuff.c:2918!
  [   12.126961] Oops: invalid opcode: 0000 [#1] SMP NOPTI
  [   12.141607] RIP: 0010:__pskb_pull_tail+0x414/0x4f0
  [   12.151478] RAX: 00000000fffffff2
  [   12.170863] Call Trace:
  [   12.171755]  <IRQ>
  [   12.175390]  tcp_v4_rcv+0xb17/0x1720
  [   12.178216]  ip_protocol_deliver_rcu+0x45/0x1e0
  [   12.179810]  ip_local_deliver_finish+0xd5/0x220
  [   12.181404]  ip_sublist_rcv+0x327/0x530
  [   12.184150]  ip_list_rcv+0x14d/0x180
  [   12.185430]  __netif_receive_skb_list_core+0x2a3/0x2d0
  [   12.187210]  netif_receive_skb_list_internal+0x1ed/0x3f0
  [   12.189029]  napi_complete_done+0x7f/0x1c0
  [   12.190436]  fbnic_poll+0x118a/0x1230
  ...
  [   12.251564] Kernel panic - not syncing: Fatal exception in interrupt

(RAX = -14 = -EFAULT from skb_copy_bits() hitting frag1 on frag_list.)

I haven't tested this, but on bnxt, looks like this can also happen
statically on a single devmem queue: bnxt enables JUMBO_PLACEMENT with
jumbo_thresh >= BNXT_MIN_RX_HDR_BUF (256 B) even when hds_thresh == 0,
so a small unsplit frag 0 fits entirely in the readable rx_buf_ring
(agg_bufs == 0, unreadable == 0) while a larger frag 1 spills into the
unreadable rx_agg_ring (unreadable == 1).
