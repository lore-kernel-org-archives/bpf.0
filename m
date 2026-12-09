Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796809869;
	b=fpva51iAdFwi8A6B7xXH0rzcCQHaXbZzqH/sbYvdHwCK49O1XqX0h6E8zb85EcCJgfot
	 JPXNQE7r8dMWIBbUo9luANa43c3D/N6D/azIlpleDN4pOjNr2yQJ4YhrrtSDwSTeYaRpg
	 0VjSHvxgiL9EqTqvYEITupyCg33EsekBzPQEDt4ztuu2N+Btl0Rg2nDKBXm3iXgqPZdMO
	 Kv1QbO+jupmW0BlvdSBMTrXLO9jPVMKI6gB0W7LN2Q5r3M/cZ0URmB6aPW5hzDIBfPAWV
	 l0cOS40nRhOreLiDQoNPmONA31ML4tG/e7MECpszEOmS8QIaXQTLA6V1MaKs1vGbZjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796809869;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=LemHe3C0SrkhDPoLwztVcMnZAHcBHAHf4LNzt8Wxl+Y=;
	b=lmKYg58WxNPh/7wEEmF33GfDrXX8Dd8pTIQYOe362NSdjmc82T8fWu2Yh9FhTk7fZoPq
	 84ebYZG2qVyrn+7yvRILH10Ac4c4lp8cTWVuFl0IG7DrooAtxdUVtyvO/9iNoD9eDtFQa
	 C5uyT/ZUyNAtbuN13qlKfN57KY3Vmt9w0oG42rV+JUUD57hLm/cd20uedk4k4if5eBoIY
	 sftyAhAf2Yb4M3P6lcjY1YKeHlxgXbvlg6gVT9pvU53ZCctmC33NUVAnZwQGsxrTXO1s7
	 TZlH/8QpHNrAK24/YolCAx4fl/TF7zy8uyQMhI81uVISrImhoJ4IFmxT+Ml3ozM+a5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DnxtEyWc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65DAA606A32D;
	Wed,  9 Dec 2026 09:51:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DnxtEyWc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 64ACE1F0092B;
	Wed,  9 Dec 2026 09:51:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796809868;
	bh=LemHe3C0SrkhDPoLwztVcMnZAHcBHAHf4LNzt8Wxl+Y=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=DnxtEyWcbSG8gtA/1GT7MU7hElSZZHvfyIAajGUlruCpUt6eIWfpLawFu9QGTFoek
	 BfhOPoatiXa0qBUafktur0+/Nv4SYyYGPytnXy0gUx8+OXFLUsQ7lJvJUXRqnZcaSq
	 d0Y9K0WpLYO0noxUEYCQWOOHzOfq38bvW9HlywR06cSrdt3qXJG2g5+8u3lNB3CRZq
	 yADAdo3axJUalG3dg66eSbPlNaledFXZcPam9ur+jt4YIKgESWTk3AwRbFjhhQdgyD
	 nxy64DawKjKCL52Ty4hkyDzmgFFtd25NEDRuNZLV21V2BQEckSF+NyhieSK5ZNAS1h
	 9v59W/kXCtrQA==
From: =?utf-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>
To: Jason Xing <kerneljasonxing@gmail.com>, willemb@google.com,
 magnus.karlsson@intel.com, maciej.fijalkowski@intel.com, sdf@fomichev.me,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, horms@kernel.org
Cc: netdev@vger.kernel.org, bpf@vger.kernel.org, Jason Xing
 <kerneljasonxing@gmail.com>
Subject: Re: [PATCH net-next 0/8] xsk: reorganize struct xsk_buff_pool
In-Reply-To: <20261209090933.58563-1-kerneljasonxing@gmail.com>
References: <20261209090933.58563-1-kerneljasonxing@gmail.com>
Date: Wed, 09 Dec 2026 10:51:05 +0100
Message-ID: <87cxraye7q.fsf@all.your.base.are.belong.to.us>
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

Jason Xing <kerneljasonxing@gmail.com> writes:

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
>   stores (NAPI CPU)     : +0x38 cq_prod_lock, _raw_spin_lock_irqsave 99.9=
9%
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
> [1]: https://lore.kernel.org/all/20260415082654.21026-13-kerneljasonxing@=
gmail.com/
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

What a lovely read. Thank you for this!

Reviewed-by: Bj=C3=B6rn T=C3=B6pel <bjorn@kernel.org>
