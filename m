Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797423436;
	b=dOPUeNvaVkzXIOzlxr/g8zRvjj2niAMCTVfOqbXdfapoeMD9Ao6zF+qMaKHBStqkfexh
	 L9WOgUy4DDloskYNjWBjXYtj3+i6IPXih1EBFGzU81ZutxcOmm6sO4jN7bubc57TVBqNM
	 1/FWB2CBhlCNHS7ckKEQW+DgtnMYiShuCAYYvIzzJU/22LafCAH66+2M9oD88TTB/wree
	 q8XbG3qzJfbk6xc3zpxKFlnNxtAsYew7n3HYMXFCzlSNEOU13awfY0x3HcpWND/uecCzv
	 GhmeWHJLm/ZRfzidYnNZtxiZO+bGtqfhf95aA0e07qd3DogGQMs4e/6TQvL5R3yrgfw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797423436;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ltdpqpqCwGSDALxx0DX8NeCt5+dewBEsvf1a/KhYYqU=;
	b=3JDRKCLYxOR27T2tkT74Vlydmnxk3tRLFUmhtLUfIualHusiaLPQtLdwSCQs0/pj0E7l
	 GrUQ4mrG/1gUgXZNyBiVmIntspswONTSz3HiBzV5eAOlhCk+/U5MOmYCpH+TMnN7k8gfg
	 /00sGNatEWoVYE4ScQDh7nBvRlOYFp/EYUXs72dqh2OmDVBR4yN+okMqC7VPn9W0pwNmK
	 4Ytgb5pAs7BKCdLG3iwGQ54S7LmkU/tzlwxtBCN+X5jYIhrx35JJbzuYHtOBJxC5BwUbB
	 DeWg2LDd7nzqwd8mjNaO8V2OTK0AJvpkS6tAxGCiqiy5RiBRvQgvOTrflPYs9IqrcDw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="kDMiRK3/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.47
Received: from mail-oa1-f47.google.com (mail-oa1-f47.google.com [209.85.160.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BAEC606A320
	for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 12:17:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BAEC606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kDMiRK3/
Received: by mail-oa1-f47.google.com with SMTP id 586e51a60fabf-4877837890fso1017393fac.2
        for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 04:17:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797423434; cv=none;
        d=google.com; s=arc-20260327;
        b=kyhKGWGKBbQwQTwU72kw+WIFjMDAru/XhPrs9HPP4jSgS1ZVD/CuDBMx+33UpGTBQ/
         MkOvbZBGaB9cTRxkPfNp13LcwC9Ts8joQUNnCTcjORa5jZDf6Y1xNhYfyRWAf3vZjq+6
         GwK987nQVaCN3WVP/JpqqWn43i+EyrR2dRODqsrM4DAsHqi4rkENvm4QqYa/Hln7Ie05
         4j53BDgfW6G37gHGQ1wWHyYPolug/jON89j4Y7G+CqcTIVxtnnItFWFpnBvESEnIQpDO
         ZWgBELcaB8qEBefitcLJWBrLEDj1GgFljufBFUWqrtNUG3gjDHGIFRIzepPdQ2U8ALpE
         VwIw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ltdpqpqCwGSDALxx0DX8NeCt5+dewBEsvf1a/KhYYqU=;
        fh=vBFpgCxChR+KZ6AHORu1qp4Fw5oOEjy4hJNL7n9P1do=;
        b=isgWaZhsqb7yN2MGtYQ+SApzMNrNsGnCe8ENXTIiwNn/UCzotbBbRJ5AcKkZFILzWL
         3JyOEzMv8bmByYIivdyhdxrr75px75p65/krn3++Q1LiALXWZ3fqpEK/HP5Zr3m01HdF
         e92XOdYhaYnO5nCLgsKpLl2OAOZYTP/gnEsxCfGor8BmGDZbSTsLJq1oPwXBXBS+qw2i
         XMhebCoGC2H+fD4HOnEP2d8x98LNQkt+H7yYeRq8qBnihbE5CGqxuJV9FalJhctna4Yk
         wRl+gmFREl5YmVRrGsF8TtxSm1zQ/fPcK8Fs40s9y/uMkDHQCG4jB69HIsWfOVXl534N
         dYDA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797423434; x=1798028234; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ltdpqpqCwGSDALxx0DX8NeCt5+dewBEsvf1a/KhYYqU=;
        b=kDMiRK3/QH6FsyrRzMgjxYkryrS5CARhRAH74BL5u2NTKDnnSX77FbUkheBBYp6/xw
         l9uQKOiP9YA9Cotpt2I3FXi0DH0i9U4KVSehzmVvSuXTPm2ScMK9ci8gZkc3sxqUM1uG
         ZVG1ijLq7IJJRq26AJC1e+rqWt7xhmmqHf1nBU/b8I26iuJOXfZDD76LFpFEEN0d9nNm
         HsE2T9VfD8jfjUug0xnlkro9dmDIuWPo9N4ulV3f2Iqo9btgI2t1XF0vymo8wh5w5Yqw
         QY/09TQm8lNfGLU1M31kkE3R/V2oAh7OJjobQu2Tj/If4EQRDTPVq2BC54lalm3GzfTQ
         uNVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797423434; x=1798028234;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ltdpqpqCwGSDALxx0DX8NeCt5+dewBEsvf1a/KhYYqU=;
        b=cnDTn6qvhbh0GuOeMOdtNzIUqZOsoU11HdR/WBN2Md0/c1GEBiY0J12pvQ3sf8tx9W
         YouR1YDe494g1jTWQxAiormieBOsix5AcF0Yh1L94gncYzj0qxksQ5kY0EJ7u7qocUZM
         PtjVA6+1W6DzsPgLfOUaPwqsaUgx9jf7bdiFGYVviFe0KlfJg99AAXp/pazMFdBzu9Lv
         uG83LIav+IWz47JjfIbu8QOp0/tnKgGVChZTGAqACAzWxIZ/lEjrNY/ku0YRnNMdTPDq
         B5W4aILRBp20tS3jU781TB/SUc+pLMZdaWtKP52MizZa7mJC5SJ2PRSLtiHqI3x5mHVt
         AG/Q==
X-Forwarded-Encrypted: i=1; AL+hErH4MoXnxbet2pRASuJ1u/Hqi28PQuNOA8NKqHXSsV/yYNM4VJ2XWVzsjzDH9ocMHzyl7es=@vger.kernel.org
X-Gm-Message-State: AB4q+uHD4qdzD/l6ESSRdZoj/Uk4/vqkoY5isHRHC/GLLI82UmBjwE9x
	w6dTtVDqC9ao1ESAw37MGsIQ/H5UNHzfCrva+mZyhLvnjVvBxY5K+5VtUZLxVkXNW5AXW6TzgLf
	l2wkQvoGFDMX3y6HF67qDGY/70fiFrRA=
X-Gm-Gg: AZFdTZc7nQv4ddtaGg3XgNouVLhXtSik0Fofqk0/U4aBlaw7GOZ1zf7hqNChXHpBhBC
	uB3Hb3tLDe4mHB/8c2hf4UujSTN9ejCJx/Pfnb7xU+CTrGIHEHYUhypccqcwCEYvbSzMMXthH7+
	5ZspV9OiY4F5jDQJzsJ8nx+c7xd+mEWDDfHZzbSqsZxITW1IwRcqMhHv7Z5j3dHpUOmXUh1LexJ
	wtbtmqlWIqck26Jk8i/rdERRx78RH4PlfCjpoZ6GMpsjhUGEv49a1XcsDPKkssM7KegzY7BkMAS
	t93v4UWDyRz3Agl5vG8bC3Qoi0OPl2d/iZRWdeKzPHlGLWXmKJ5+1hRTsVvSdV/QJfVltU9TV7/
	/yhpBzEymvvQPCKV5xU6xVgqT61YslOqdafI7af7NENW/cxO3uElT/CiOXPJcrA/d2SK6AUYHXN
	sYvI8rOc8nnptWtJiWYExGUVe4us2zf+1cTOCnrrBONc/Wikh2f/pNBTDkjHnon0TBcHfMpDDT
X-Received: by 2002:a05:6870:263:b0:4bd:2ba9:81d1 with SMTP id
 586e51a60fabf-508c4eae97emr2655252fac.39.1797423434332; Wed, 16 Dec 2026
 04:17:14 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210234743.71506-1-kerneljasonxing@gmail.com> <willemb.30e07402be92c@google.com>
In-Reply-To: <willemb.30e07402be92c@google.com>
From: Jason Xing <kerneljasonxing@gmail.com>
Date: Wed, 16 Dec 2026 20:16:36 +0800
X-Gm-Features: Aa3M54pNOxLF4NJqu08klx2RZuF03TLGCSHnmVyNw_XOijjYybkIqj1ZbrmcIb0
Message-ID: <CAL+tcoCVe=5rdsrwmDdk5Ssr9WmLSfJfZDyt_n18cKtY1mBFqQ@mail.gmail.com>
Subject: Re: [PATCH net-next v2 0/8] xsk: reorganize struct xsk_buff_pool
To: Willem de Bruijn <willemb@google.com>
Cc: magnus.karlsson@intel.com, maciej.fijalkowski@intel.com, sdf@fomichev.me, 
	bjorn@kernel.org, davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, 
	pabeni@redhat.com, horms@kernel.org, netdev@vger.kernel.org, 
	bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 10:48=E2=80=AFAM Willem de Bruijn <willemb@google.c=
om> wrote:
>
> Jason Xing wrote:
> > struct xsk_buff_pool is shared by the application thread calling
> > sendmsg()/recvmsg() and the NAPI thread doing the Tx completion and Rx
> > processing, but its members are laid out in the order they were added.
> > As a result, read-mostly geometry fields that every packet needs sit
> > on the same cache line as fields that the other CPU writes.
> >
> > The worst case is cq_prod_lock. In copy mode the skb destructor on the
> > NAPI CPU takes it for every completed packet, while the sending CPU
> > reads unaligned, tx_sw_csum, tx_metadata_len and addrs from the same
> > 64 bytes in xp_raw_get_data() and __xsk_generic_xmit().
> >
> > perf c2c on net-next shows this line as the hottest shared line of
> > the whole xdpsock txonly -S run:
> >
> >   cache line            : xsk_buff_pool bytes 256-319
> >   local HITM            : 2476 (15.9% of all local HITM)
> >   loads (sending CPU)   : +0x27 unaligned     69.2%
> >                           +0x28 tx_sw_csum    28.0%
> >                           +0x24 tx_metadata_len, +0x25 cached_need_wake=
up,
> >                           +0x30 addrs, +0x08 chunk_size   <3%
> >   stores (NAPI CPU)     : +0x38 cq_prod_lock, _raw_spin_lock_irqsave 99=
.99%
> >
> > With the application thread on the other NUMA node the same line shows
> > 1394 remote HITM at roughly 380 cycles each.
> >
> > After the series the pool no longer appears in the perf c2c HITM table
> > in either mode: the cq_prod_lock line is only touched by the NAPI CPU
> > and the read-mostly lines are only read.
> >
> > This series is derived from the previous work[1] that was discovered
> > when implementing batch xmit. The whole idea was originally from tcp[2]
> > which is beneficial for different workloads.
> >
> > [1]: https://lore.kernel.org/all/20260415082654.21026-13-kerneljasonxin=
g@gmail.com/
> > [2]: commit d5fed5addb2b ("tcp: reorganize tcp_sock fast path variables=
")
> >
> > Benchmark
> > ---------
> >
> >   Host      : 2 x Xeon Gold 6330 (Ice Lake), 2 NUMA nodes
> >   NIC       : ConnectX-6 (mlx5), 100G, rx/tx ring 4096, queue 0
> >   Workload  : xdpsock -i $IF -t {-S|-z} -s 64 -q 0, 5 s per round,
> >               10 rounds, mean pps over the 10 rounds
> >
> >   copy mode (-S), application on cpu2 (remote NUMA node 0)
> >     before : 1189320 pps
> >     after  : 1265621 pps
> >     delta  : +6.4%
> >
> >   copy mode (-S), application on cpu30 (same NUMA node as NAPI)
> >     before : 2263538 pps
> >     after  : 2289144 pps
> >     delta  : +1.1%
> >
> >   zero-copy (-z), application on cpu2 (remote NUMA node 0)
> >     before : 16.82 M pps
> >     after  : 17.50 M pps
> >     delta  : +4.0%
> >
> >   zero-copy (-z), application on cpu30 (same NUMA node as NAPI)
> >     before : 19.99 M pps
> >     after  : 20.38 M pps
> >     delta  : +2.0%
> >
> > ---
> > V2
> > Link: https://lore.kernel.org/all/20261209090933.58563-1-kerneljasonxin=
g@gmail.com/
> > 1. correct the minor description in patch 2
> > 2. add acked-by tag from Magnus and reviewed-by tag from Bj=C3=B6rn
> >
> > Jason Xing (8):
> >   xsk: drop unused control buffer fill helpers
> >   xsk: group control path only members of xsk_buff_pool together
> >   xsk: group the read-mostly members shared by Tx and Rx in
> >     xsk_buff_pool
> >   xsk: group the Tx read-mostly members of xsk_buff_pool
> >   xsk: group the Rx read-mostly members of xsk_buff_pool
> >   xsk: group the members of xsk_buff_pool written by the zero-copy NAPI
> >     threads
> >   xsk: put cq_prod_lock of xsk_buff_pool on its own cacheline
> >   xsk: group the Rx read-write members of xsk_buff_pool
> >
> >  include/net/xdp_sock_drv.h  | 17 ---------
> >  include/net/xsk_buff_pool.h | 70 +++++++++++++++++++++++--------------
> >  net/xdp/xsk.c               | 50 ++++++++++++++++++++++++++
> >  net/xdp/xsk_buff_pool.c     | 12 -------
> >  4 files changed, 94 insertions(+), 55 deletions(-)
> >
> > --
> > 2.43.7
> >
>
> This now conflicts with pending/net changes in net/xdp/xsk_buff_pool.c
> and does not apply cleanly. Please rebase onto current net-next as v3.
>
> pw-bot: cr

Right, and there remain two patches staying in the net branch which
conflicts with the current series.

I'm not sure if I should solve all of them and send them out now, or
wait for those two patches to be merged into the net-next branch.
Either way, V3 is ready now.

Thanks,
Jason
