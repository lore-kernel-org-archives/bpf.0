Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796809377;
	b=JGvxHUInEUHPhtPqrdICwSNwg27hcmy/QYiG+6783dwX+xC45Rdd8YwnZFvPFDc7bwW0
	 pQi3EZCgeksUs8lwk7v5UfmUN1lu/wmIW3hCsbLZhEXl+90lInCvvvuuWlWQN0C1KkyeV
	 FdwQJ4F3Q1wLt078wKuseiN5w80CKV5HbbODczaFLPQowZ4euZ/Tj/EE6Tya0B/BHoFhU
	 9z0s0hafOqeLe98zDkuIBtJS+L+9Vt8zQ1OfyQx15YwYGrer85RfimLH/As1g5t9flo80
	 R3KXz97kOkG/LaxWFjQwb+E6LSYdo7VUgZLZ6sG89HZCJiSa5PZtnTVnxPoHbzSCwGw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796809377;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=3R09hEwS9QoXwN3WOah2qKqoJF1MTxT0Mb8OXp8ZJqw=;
	b=34P65ssdV3DjWIGK0PvphpG2j8HeRxLIM8Ma1MW+cWbuHHuJTpt9viYYLDJ3rI9OiZg1
	 20htpUI/fEdweiZN4FFqNc0MKSgqMQIT9VtAbIHativcr6s/qfB9BRUFOphuExyBZ83JW
	 GWH0N8W+Io2rNBLaJPUPLTebEppPbHTcViPswq0UZj5v9Rn3NBL6U0Q48sBQBELXh2xBh
	 xCLbg9RBHMwOdOeyQSAE66e9ehNqoPgGpjTd6mFlus3ZsW5RjwMtcvwH9KlMIVMLXwNyK
	 kifJ/I4pW0AokJwV75cJjo6Nc47VCk+ClFSRJfMk9YASMCOed9VaWWE0orAT8Zkhqtw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HYTe529z;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DFA6606A32D
	for <bpf@vger.kernel.org>; Wed,  9 Dec 2026 09:42:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DFA6606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HYTe529z
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f04f61282dso4090635ad.1
        for <bpf@vger.kernel.org>; Wed, 09 Dec 2026 01:42:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796809377; cv=none;
        d=google.com; s=arc-20260327;
        b=IJlBHTNg5vCEzfzkWwgI9biyzuM2LajtllPIsXdjjAqGqG6Rg1Axk2CFUXPV116kri
         ngZOWMBA0P7iepsd+Zp9n6WTL8doaeg7qA9EPPSX8GhBXokFvJffSHIcbIkqad9nev1a
         BudCgz7wUztOIRCB+W8UWkLLeX8kR+4w81RwVZY+OOoB81dVTfKbaolAcCX0Fhl1jIOB
         EapqLMOyWUXUjOZCcMIYE6TL5YToD+odmRwGvmUelz6KqcPfdwxqW0fKgSyj1Zk9BKxG
         CBLTVgXlFhrkW/lMKPWFlAsRx2H8yiTT1aafDS1wtA3JFGu6zFlB3XTKZal9ln0BGao5
         3yQQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=3R09hEwS9QoXwN3WOah2qKqoJF1MTxT0Mb8OXp8ZJqw=;
        fh=EfElxo8R6BKQxv78U2Hv9zx2IwnW8keV5BQ/EPukksc=;
        b=b1aaQ0+GOjc3OSm6P76zVeLUyHReR58TLJFVNUj9efKLY4AAftAkApW2QfwMeA/Zja
         SO+KUbtzAHoZhwmjHAFqTZ0FjvF+hQguegITAfZogoSXMT1rFCM50MEI8VvGGp7fUSjl
         me7tLSCpdxrU/q39kTyv2hw3ParYw+FHMAlts4F2dDKX0i2QJERjKZpoxk810RPYrRze
         1Ir/R9c8S2GcKc84hEXzRqMiUy+b0DkaLq+jXwDOornVs0bGu9+JdHjpZjEVZNBiG2fy
         iXnqrIKwKS2OXLomoVloLDvkZZnY/o6TXZIoITWIWs6B4VytpGtBA3HjWSyItarlxi3k
         yzSw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796809377; x=1797414177; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3R09hEwS9QoXwN3WOah2qKqoJF1MTxT0Mb8OXp8ZJqw=;
        b=HYTe529zViAcKfhFdFGNVXrAFYmScJAKgv5mhZkwk8VGnPxEG2ON223AuG2O39HWTC
         oJ3SJIwcK5RhSFBUKB0AZuInTOgxX1Ynosn7qiZFdXaD+Q22JC+6bUru0RC2DvuiXZV+
         Vk0WuEriUUwksNeMn7xoohn/P+NMLxQukCq2lNBumh2oA+pINzMH6yK+RSisCBh51RFy
         Z9uvr+ApsdFSzrcfKrsp3ips/sjt9GCvJ2sakgCdF+6rHZt6rN4Q7P5DGUjVjKdOPI/l
         8FrqU6l14hucApGU03MRf3kd4y0t6JmUsjwwbVT6ND95MBT7G7rVooWmUzPdyUbWq8/G
         GUhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796809377; x=1797414177;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=3R09hEwS9QoXwN3WOah2qKqoJF1MTxT0Mb8OXp8ZJqw=;
        b=tQxztLeqq1xq3FwzOPpVSk/DdPqJgPcKWt27vvhhT365CsL6eU9rglFQ1BO9Lqi/LG
         V/tpRKy9USAfIXK+8kS0XCmIQyhz1lL3/NuLgXd14FTxTbhNWJK9+C/XOiriDpT0fICX
         CZjTYbYlbXjQJ17MRe6sKW8ILCyYZsE9WvjOKeDM1wF9lDaZqtYSF/oYs3QnaBzyEYS8
         LNPOetr6BulMfBtt9Cjlfm4OepSLN5o+MgqT9sfqOW/dSKFvu/KnJ5PiLP0ROB0DVopp
         l+Q9PUup9fXO7X5MGpTMDXGxUlgBlR6I4qaS538+5UE/RhJEtUvZGHvU64qprCbV/Me1
         anJg==
X-Forwarded-Encrypted: i=1; AL+hErGLKTkoKi+E8j+nnfiICcGA9jpuyfaXxoH7p1Dv7DqixD4XAy1aoT9hq0rxJOMOjRaRZFk=@vger.kernel.org
X-Gm-Message-State: AB4q+uEXcqv6e7U2lSj3sGtSZVkzB8rGdwm637MVhDAS7rXaM6DD/JR4
	gCpUb5Xqm9Or04D/fqkYzGPTVW2JtTSiVaxG6xDlkcPlqkLI9emH7F9OiPHUDoZ6p1sCsy8OoOv
	+/QhnRFXp0xdKv+5ECx/8bLz+lcVnBDc=
X-Gm-Gg: AZFdTZf5y6Ksh3oxFM/+Yxqr0YVv7Q5lG6LwTC8dlRJ/HjKvs+uwKJImaYe07iq8UJM
	t+H02axnHJToBXxWAnlFKqD+Koa8g6hFdVQyhy+mbh/ZJHUDENLGOi3qDzECb4W1oI0LNlkcMCj
	v+DFkeElacNfNgeK21foP2rW2wI/rgUS7Py8Tm3GKvTOcJMcH15+Sab+K1ltBmjXPVWy/RNrlx8
	WY7eWK89u4CRXIHYJCyi+bRcDOoQF287bprHglnAKuKBgaPxAgSr/sFUDvuOXyTc8O8j72y1upn
	ZF6RycZDswzabert0XPE5PCIcS/vWxrKDN6QPHSQrIGta/xxUemDaJW4ViTFcCpYFSJzaQNmxnU
	u9ciZlYkRrzgE6CS01SekekhuUI8xYpJNgQxDOq8=
X-Received: by 2002:a17:903:4410:b0:2e9:5714:6079 with SMTP id
 d9443c01a7336-2f42c43a86bmr23942115ad.31.1796809376733; Wed, 09 Dec 2026
 01:42:56 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209090933.58563-1-kerneljasonxing@gmail.com>
In-Reply-To: <20261209090933.58563-1-kerneljasonxing@gmail.com>
From: Magnus Karlsson <magnus.karlsson@gmail.com>
Date: Wed, 9 Dec 2026 10:42:43 +0100
X-Gm-Features: Aa3M54oJeIiH73zQwb_NoyyitDFY-uNjN-o1hwN1VrtLaBpObS1eukxMZpLhhLY
Message-ID: <CAJ8uoz1iSK5EWRr5+0d-bm2nB+ZwLz2yJmw8eiiq92ryw-ts8Q@mail.gmail.com>
Subject: Re: [PATCH net-next 0/8] xsk: reorganize struct xsk_buff_pool
To: Jason Xing <kerneljasonxing@gmail.com>
Cc: willemb@google.com, magnus.karlsson@intel.com, 
	maciej.fijalkowski@intel.com, sdf@fomichev.me, bjorn@kernel.org, 
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	horms@kernel.org, netdev@vger.kernel.org, bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Wed, 9 Dec 2026 at 10:09, Jason Xing <kerneljasonxing@gmail.com> wrote:
>
> struct xsk_buff_pool is shared by the application thread calling
> sendmsg()/recvmsg() and the NAPI thread doing the Tx completion and Rx
> processing, but its members are laid out in the order they were added.
> As a result, read-mostly geometry fields that every packet needs sit
> on the same cache line as fields that the other CPU writes.
>
> The worst case is cq_prod_lock. In copy mode the skb destructor on the
> NAPI CPU takes it for every completed packet, while the sending CPU
> reads unaligned, tx_sw_csum, tx_metadata_len and addrs from the same
> 64 bytes in xp_raw_get_data() and __xsk_generic_xmit().
>
> perf c2c on net-next shows this line as the hottest shared line of
> the whole xdpsock txonly -S run:
>
>   cache line            : xsk_buff_pool bytes 256-319
>   local HITM            : 2476 (15.9% of all local HITM)
>   loads (sending CPU)   : +0x27 unaligned     69.2%
>                           +0x28 tx_sw_csum    28.0%
>                           +0x24 tx_metadata_len, +0x25 cached_need_wakeup,
>                           +0x30 addrs, +0x08 chunk_size   <3%
>   stores (NAPI CPU)     : +0x38 cq_prod_lock, _raw_spin_lock_irqsave 99.99%
>
> With the application thread on the other NUMA node the same line shows
> 1394 remote HITM at roughly 380 cycles each.
>
> After the series the pool no longer appears in the perf c2c HITM table
> in either mode: the cq_prod_lock line is only touched by the NAPI CPU
> and the read-mostly lines are only read.
>
> This series is derived from the previous work[1] that was discovered
> when implementing batch xmit. The whole idea was originally from tcp[2]
> which is beneficial for different workloads.
>
> [1]: https://lore.kernel.org/all/20260415082654.21026-13-kerneljasonxing@gmail.com/
> [2]: commit d5fed5addb2b ("tcp: reorganize tcp_sock fast path variables")
>
> Benchmark
> ---------
>
>   Host      : 2 x Xeon Gold 6330 (Ice Lake), 2 NUMA nodes
>   NIC       : ConnectX-6 (mlx5), 100G, rx/tx ring 4096, queue 0
>   Workload  : xdpsock -i $IF -t {-S|-z} -s 64 -q 0, 5 s per round,
>               10 rounds, mean pps over the 10 rounds
>
>   copy mode (-S), application on cpu2 (remote NUMA node 0)
>     before : 1189320 pps
>     after  : 1265621 pps
>     delta  : +6.4%
>
>   copy mode (-S), application on cpu30 (same NUMA node as NAPI)
>     before : 2263538 pps
>     after  : 2289144 pps
>     delta  : +1.1%
>
>   zero-copy (-z), application on cpu2 (remote NUMA node 0)
>     before : 16.82 M pps
>     after  : 17.50 M pps
>     delta  : +4.0%
>
>   zero-copy (-z), application on cpu30 (same NUMA node as NAPI)
>     before : 19.99 M pps
>     after  : 20.38 M pps
>     delta  : +2.0%

Thanks for working on this Jason. Yes, this separation might have been
correct at some point, but it sure is not today. So good that you
clean it up.

One question though: what would the performance be if you used
__cacheline_group_begin_aligned() everywhere? If it does not matter,
then it is better to keep it like you suggested and save some memory.

For the series:

Acked-by: Magnus Karlsson <magnus.karlsson@intel.com>

> Jason Xing (8):
>   xsk: drop unused control buffer fill helpers
>   xsk: group control path only members of xsk_buff_pool together
>   xsk: group the read-mostly members shared by Tx and Rx in
>     xsk_buff_pool
>   xsk: group the Tx read-mostly members of xsk_buff_pool
>   xsk: group the Rx read-mostly members of xsk_buff_pool
>   xsk: group the members of xsk_buff_pool written by the zero-copy NAPI
>     threads
>   xsk: put cq_prod_lock of xsk_buff_pool on its own cacheline
>   xsk: group the Rx read-write members of xsk_buff_pool
>
>  include/net/xdp_sock_drv.h  | 17 ---------
>  include/net/xsk_buff_pool.h | 70 +++++++++++++++++++++++--------------
>  net/xdp/xsk.c               | 50 ++++++++++++++++++++++++++
>  net/xdp/xsk_buff_pool.c     | 12 -------
>  4 files changed, 94 insertions(+), 55 deletions(-)
>
> --
> 2.43.7
>
>
