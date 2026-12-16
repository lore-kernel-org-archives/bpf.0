Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797389299;
	b=t6kI5tmL6pH/6ZPBmOklYv0He67MvW+2Rg0MaKKRDKdugrbgaD8VjFY+0XQ8Z94wa17/
	 t6tQlwbixLG1kXG4IXmOlRQ0FbND3KJre41sktQR6W91vJclyIA9AjzbcFYSXsF9BJ+z3
	 aUm1R1Kcsc0V+7tsE1wGZou2s9XotKP5yPHSV4+Dgdh5hJLpoFDKEJUf0D6+puEM+CXRA
	 2wB2MzT+AMKQqe1Eu/EAYOH7lgfBLk9+PvOF7IH5DtWy32A419DhG0iovrFhS8sQIqIrg
	 OTEAuvvmEmTfFM8qs2OsHRRqrO87uA9A96NoDbYiQNfdNOsfElfOvtAjtMJKTmSVLGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797389299;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=MHgWMWAhfGO/gb8BG78tSfUxc/hacZEOSytRIS1i6b8=;
	b=ELnPeWD+xa1P/ZpbfpeJCwOaHsANPI2lm2eH3Q1MmEBPK/sA2tZvwwy4zu2DHsHBM6Zi
	 oYtwAOq7O25ZT0ExqZsRMtQz9VE9l2tFg3ejsXz5J9ctFnKIbqbq0B1pbmUMZDmRdZr1Q
	 RUZu7XJ9hNBtC5WTDkut1XDCb9+2E+KHY9/rZGtfY1xBmYBwGNOIxSpbffixN/m+5QBv8
	 Xdl5sTk0fY5TqnuafUg+nZojSE64Rt2+aMQg1JHF8FniAEoA8w/ednRVbNLN/QdSj7Lya
	 Gmo5YlDFkF798/dTPp+WckkbVStpbPH0zPT+QlQA2tWDUx1JA33o/GTRegMZ84pcdHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=qOn5AwPU;
	arc=none smtp.remote-ip=209.85.160.200
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5E68606A31D
	for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 02:48:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5E68606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=qOn5AwPU
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-5602d358163so15412041cf.1
        for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 18:48:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797389297; x=1797994097; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=MHgWMWAhfGO/gb8BG78tSfUxc/hacZEOSytRIS1i6b8=;
        b=qOn5AwPU0WTQgeBCBUCCNv6zfAtUV+dUT1Aej4raCHpb9k9Z4DDlkt87+10SD9vJBP
         Q/Z7Phv8mIMYXDPqhsV/+fmQxJJBdEXERTp/5UyV2ymgSJJVjtFU+EP1ld1iin4JxPfA
         cg9nZRWc4Xut9uSGZi65YziiaHWrsaIn4ctK5GSMX1WZ9op/dmEK0z2r7/jO1Wq0mj30
         L6Ggjq9/5prrzWeLUhUR9Lz60aXkcZF9w3l1TaGH7KR4lkt7VpDJIZ+rEYtNfiMQ+nTs
         lfqTt1axxXNsk0a/hu8JIVxyjY/UfUbrhqHpC0UK26f+QAaiiegYclDG0mTddXRwi7Y+
         R7yg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797389297; x=1797994097;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MHgWMWAhfGO/gb8BG78tSfUxc/hacZEOSytRIS1i6b8=;
        b=f5NngllqIFK+K2mQhwrHOkEmsm8uh3tJE0Lg1MSkbv0hSwlRbjT1opApThhuqGERQi
         fK2Ig8lZltAQpGJN1eSGkhE8xj7zH5xjJb4T2CB9EjMeEY+YRwHIHt0BuYi5ryGdn+JT
         OlFKoyvwjUh8aUTcRVlPcZAskmGcL0WSssIbJVZ2AO1hOrARPg3hLYwkDaO5klSim05V
         MSxcm6dK0Dw8vh9ihz99JKPH7k1G9cmUkdu2bSkrtp5pgLB1NBNTz+loFrmWx4dX+Fdj
         ejSQrDimSnRUCVIJPMHjpBboMj4hrv0AdwsTZxeh6P5wVle0CFwEI769odZwpAUss2E9
         Y60w==
X-Forwarded-Encrypted: i=1; AL+hErG5wUJ2cZe4XV0PO4j+M/Y3f6MGjWflsjpWUlC4qTekqtIC/qqfgDCD4ClUOYDokpX/rmk=@vger.kernel.org
X-Gm-Message-State: AB4q+uEEma20oB/cHowTsSgJtz1Nm2aOQxBge7NmpzrK33Vm4A6Bk+6Y
	ZHxzUBoXD3DoSnpyS3VQjp4aolQNFCJ1x5a82FdiiZGBABG+K4KuwOPzFOeGfnbrc+kG8BKkuwR
	lZbdLI+QSaQ==
X-Received: from qtbl23-n1.prod.google.com ([2002:a05:622b:97:10b0:55a:2bce:723])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:ac8:5d88:0:b0:55f:62f7:6260
 with SMTP id d75a77b69052e-5603ffb7c74mr12206171cf.66.1797389297398; Tue, 15
 Dec 2026 18:48:17 -0800 (PST)
Date: Tue, 15 Dec 2026 21:48:16 -0500
In-Reply-To: <20261210234743.71506-1-kerneljasonxing@gmail.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261210234743.71506-1-kerneljasonxing@gmail.com>
Message-ID: <willemb.30e07402be92c@google.com>
Subject: Re: [PATCH net-next v2 0/8] xsk: reorganize struct xsk_buff_pool
From: Willem de Bruijn <willemb@google.com>
To: Jason Xing <kerneljasonxing@gmail.com>, willemb@google.com, 
	magnus.karlsson@intel.com, maciej.fijalkowski@intel.com, sdf@fomichev.me, 
	bjorn@kernel.org, davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, 
	pabeni@redhat.com, horms@kernel.org
Cc: netdev@vger.kernel.org, bpf@vger.kernel.org, 
	Jason Xing <kerneljasonxing@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

Jason Xing wrote:
> struct xsk_buff_pool is shared by the application thread calling
> sendmsg()/recvmsg() and the NAPI thread doing the Tx completion and Rx
> processing, but its members are laid out in the order they were added.
> As a result, read-mostly geometry fields that every packet needs sit
> on the same cache line as fields that the other CPU writes.
>=20
> The worst case is cq_prod_lock. In copy mode the skb destructor on the
> NAPI CPU takes it for every completed packet, while the sending CPU
> reads unaligned, tx_sw_csum, tx_metadata_len and addrs from the same
> 64 bytes in xp_raw_get_data() and __xsk_generic_xmit().
>=20
> perf c2c on net-next shows this line as the hottest shared line of
> the whole xdpsock txonly -S run:
>=20
>   cache line            : xsk_buff_pool bytes 256-319
>   local HITM            : 2476 (15.9% of all local HITM)
>   loads (sending CPU)   : +0x27 unaligned     69.2%
>                           +0x28 tx_sw_csum    28.0%
>                           +0x24 tx_metadata_len, +0x25 cached_need_wakeup=
,
>                           +0x30 addrs, +0x08 chunk_size   <3%
>   stores (NAPI CPU)     : +0x38 cq_prod_lock, _raw_spin_lock_irqsave 99.9=
9%
>=20
> With the application thread on the other NUMA node the same line shows
> 1394 remote HITM at roughly 380 cycles each.
>=20
> After the series the pool no longer appears in the perf c2c HITM table
> in either mode: the cq_prod_lock line is only touched by the NAPI CPU
> and the read-mostly lines are only read.
>=20
> This series is derived from the previous work[1] that was discovered
> when implementing batch xmit. The whole idea was originally from tcp[2]
> which is beneficial for different workloads.
>=20
> [1]: https://lore.kernel.org/all/20260415082654.21026-13-kerneljasonxing@=
gmail.com/
> [2]: commit d5fed5addb2b ("tcp: reorganize tcp_sock fast path variables")
>=20
> Benchmark
> ---------
>=20
>   Host      : 2 x Xeon Gold 6330 (Ice Lake), 2 NUMA nodes
>   NIC       : ConnectX-6 (mlx5), 100G, rx/tx ring 4096, queue 0
>   Workload  : xdpsock -i $IF -t {-S|-z} -s 64 -q 0, 5 s per round,
>               10 rounds, mean pps over the 10 rounds
>=20
>   copy mode (-S), application on cpu2 (remote NUMA node 0)
>     before : 1189320 pps
>     after  : 1265621 pps
>     delta  : +6.4%
>=20
>   copy mode (-S), application on cpu30 (same NUMA node as NAPI)
>     before : 2263538 pps
>     after  : 2289144 pps
>     delta  : +1.1%
>=20
>   zero-copy (-z), application on cpu2 (remote NUMA node 0)
>     before : 16.82 M pps
>     after  : 17.50 M pps
>     delta  : +4.0%
>=20
>   zero-copy (-z), application on cpu30 (same NUMA node as NAPI)
>     before : 19.99 M pps
>     after  : 20.38 M pps
>     delta  : +2.0%
>=20
> ---
> V2
> Link: https://lore.kernel.org/all/20261209090933.58563-1-kerneljasonxing@=
gmail.com/
> 1. correct the minor description in patch 2
> 2. add acked-by tag from Magnus and reviewed-by tag from Bj=C3=B6rn
>=20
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
>=20
>  include/net/xdp_sock_drv.h  | 17 ---------
>  include/net/xsk_buff_pool.h | 70 +++++++++++++++++++++++--------------
>  net/xdp/xsk.c               | 50 ++++++++++++++++++++++++++
>  net/xdp/xsk_buff_pool.c     | 12 -------
>  4 files changed, 94 insertions(+), 55 deletions(-)
>=20
> --=20
> 2.43.7
>=20

This now conflicts with pending/net changes in net/xdp/xsk_buff_pool.c
and does not apply cleanly. Please rebase onto current net-next as v3.

pw-bot: cr
