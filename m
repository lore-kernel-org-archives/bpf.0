Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796820690;
	b=JpqeqtTdvQbdNjqp/GtPIFkVPyw6HzUV1vCRQCRdtdwxQxruxbwI8+MJPB0RY3yhpTwU
	 RMEe9Z44tfFgMp57EtxL/cq9VYWGZpSAjkCDndpWxYVFA0oo8D3T/Q45buA6/IPXR8yoE
	 /NQFQqtOyEh5DA4KsfAezjSDhaJc0Ad/o2Y0nLJ/whJ21HUp5bqWdvkpzeq/wRnqdKQ8t
	 cYN4PaMhoPnpfARl5DDej07XAP8dy5QGXVSrube5T/IvJvoLgykE8khoAFxSvWSPe9p7k
	 zanXVN9lJul1gV9yIVlsPG947Ln1HQk7IdpIMIw1Q9Qo1vwEBG4nY5COYUrqTgBg9OA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796820690;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=XeSjDr5JmvorQcOb/JQJ3LL1DZ3/hodGe6m4xq8f6sA=;
	b=eJIsNLvidAmaCCxRdnFW7h1p0ptGBZsCEXWv5LUj4q6vF3bmUHFqry2Yfl5hiHZcA3Vy
	 7Ps638gRObrdTb29S06oaP79uOeuUAaj5fhsSw9bYdYO09u2Pm/w4nJh2LZEE4Yamau4e
	 2pBHFeLCqfr2hbV8I5z8pQcnohu70P4Ce3wIMsKlHneMLOMx/wUi4iZiBO7LADM3l6xIC
	 DTBd/1qlA4Yi1/i6U/YJFNGPjWHRUNljGbuCVdn6Y6mCRey0gCiPzMGDyzraceiiCWXNE
	 H2qRURvjovPri7XneQ/Sz83UFQui2Xx4H8ELE4L3GJcGqc0Blqd+TWpiSj7VgQw0BTA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YN4Dz7BH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.54
Received: from mail-lf1-f54.google.com (mail-lf1-f54.google.com [209.85.167.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F370606A688
	for <bpf@vger.kernel.org>; Wed,  9 Dec 2026 12:51:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F370606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YN4Dz7BH
Received: by mail-lf1-f54.google.com with SMTP id 2adb3069b0e04-5c3a343c47bso644446e87.1
        for <bpf@vger.kernel.org>; Wed, 09 Dec 2026 04:51:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796820688; cv=none;
        d=google.com; s=arc-20260327;
        b=L54h7wWvDQg4Z7VtlUSYH/JV4YTsJqdApdnd5rM1i5laEO2dbW0u2toXDHgj4/T/mR
         InL4mSGMiAVc9DRWiTEZEb565NLQ76K0/vTOpfGHanItb/3zkvtfDoriL99APW6O06PC
         k8VmdJDJrGCoekf/TXPCIXskv7eVDv9rSKoBhwKOPSKz7NALPKmNMOxadjCOVrztmY0y
         Xq787jUH6CcD7nPVPyf/R/xVPdufVdrzgDKSiE+C6OH92ejI3w9DUSda2aglnGfXydOX
         m1mStPhFmtYqxtg5AvH1MGKNj8FDS1l7O9n0bdY84O4D+pAUE7l8gxqN8QWkePO8ilkg
         lAuw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=XeSjDr5JmvorQcOb/JQJ3LL1DZ3/hodGe6m4xq8f6sA=;
        fh=s0ePxTVE1W/JJ0O62l60hesR+kU3rrcCky8IF6vb3zc=;
        b=couOxSKrK8XZ49GGexVNpO0WQxmB3uxzjwxSSB9avG3aTYrquaJDN2zrDiUmVVgNLW
         /NGwbINnkQjCd/fAY+o+ugVCqlcWJBrOvAx7RGGoxxZWy6N1QYBo4P+Ebn3SbhtP3wOT
         1Uijsh8W6NVuD2avuNx+0f55+wNpGyDYyu3S/w1tro/dguDS9dqxEgfdsCCanuaUTIZq
         URfyzjQMmhXuGfkDHDI+tndwgYww0SsPnBFSPwUEPHxpEtfJdsNjR48OrJ9c4+mpCxvu
         pcbwVhiOcDB5sl9iHaRWSOwveGYdYpSYXXx8xRRa27EyUHLNNurvpKL671EOPZufxzeP
         ifMQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796820688; x=1797425488; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=XeSjDr5JmvorQcOb/JQJ3LL1DZ3/hodGe6m4xq8f6sA=;
        b=YN4Dz7BHG/jjHykFZqUBhGuX3e+kZW0MT1u5qNhTVtxbE1lZL60FhnG9aB1c4UUQGJ
         h19tTO+HzjzC0JNjliGe7tGoMZ3ypzc/mxO5pPolD8hsp588b6rUi+i4CLVa0ioDYb7O
         89O+2aa8DMKWrh+dR0iOiYsQlZbF5KApjbA/XahR6VciDlbNlpW0gN9o8IUrwxu7wfJT
         IycY4EDj8M/k2Kswg0/aGN4Q+mEgZhP74VZx9u8LfogII0AJyEny8vLmVoub58h67b/T
         x41jKUAUkRfJDppUGlg20WOxZ2sHDsX+guhhD63bvMaZVlZlOCG570ch7Pd8irTxgObN
         wVAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796820688; x=1797425488;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XeSjDr5JmvorQcOb/JQJ3LL1DZ3/hodGe6m4xq8f6sA=;
        b=TO1HdeePyoUZn/56/nEy7ploD1e8/RBhgN6T0vk/J98Jz8UDMk82x7V8Jqo4QhE0TH
         hiUyZLVsYFyJDm5qQDFMCIlkUsCjx4EoT7oHkx4N1j7omz26EDhOvwroq7WtbxVVwWK8
         JPt0VHanlvmerXY9c2n6ANdwGf3fHH7w49Rxn5leDld+QVfDqbtXsxNs7yrCeloHPEgM
         CtrGV5LGu4Fm4bmqK445ILn+Aq3F3AM2d5FtEEAoXL3kEGLr82UW6ihUAfDdhlcLc0Vm
         IPq8jl5D7BKi+BuzcertrzseJZsdhpgJuwKrpr+vrfIOxu78rUwcCCTV0N6OKZ6or/et
         2eVg==
X-Forwarded-Encrypted: i=1; AL+hErHm9Bb77AaE5r+S21KHKB/gb10TFh6lT9LzYCDHMCSL3GkOa6+7jIy5NXO13GymGkBUulg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHfxk5qD52oiowO54TpYudxw5Tkb2HTO+dBDV1RmOtl9XrXG/FX
	ImNPfEwNzS82GSlSrSHw+zKavA1ewcIXCOEuyb5sT1S/uNvnWox6rY7o7B1U9WNHVWnjLCNSl2J
	803xkDqs5ogjBy4+pV0WTlSjhAVGvgU0=
X-Gm-Gg: AZFdTZc6XmKW+s1c61av8LKUgUkq/UM5zhogG2I1WRkm26qtrldOLjLdf8QKgDwPzQL
	6d+CADVdVBKMHOGQ4/REWN271evStic6IBtGnTXwAEOeXA+gfrmR7lEn16/XhlaedZWcdOpVS5a
	lZT/9uHTyzXytQQDcGFmz69lcwZHlFBDlzQLFlsVTuHJB6DijW1P+ibFkToNCyc+SHjk1HwITFq
	jcIGjwC34W4CvOqRF0EyyprmA5BcgK3kfntA+MrIeba1rfaiBj5pcftq5m8+NczpxExPFqm+TEt
	bZIQBETmAXQ4N50oGvFTHWIMnK8uQ2nu1aGMHt9/MssIGRA4wou2ozmDKVqQO2nhGQUgi+daIlj
	scLdWbKTUy8RXtP4XkJDpzuu6PpIFKEUXeq+7R/VN742YsOXHT3XdmvQxWLLR6oMPEsTNIBP7hb
	s1MQ3UzAgEm92RyC21Pj0blv6ABK8qVmC3KW2+8fMnZKvACh7btVk=
X-Received: by 2002:a05:6512:110e:b0:5c3:a38e:cb12 with SMTP id
 2adb3069b0e04-5c3b4b31b38mr700890e87.21.1796820688048; Wed, 09 Dec 2026
 04:51:28 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209090933.58563-1-kerneljasonxing@gmail.com> <CAJ8uoz1iSK5EWRr5+0d-bm2nB+ZwLz2yJmw8eiiq92ryw-ts8Q@mail.gmail.com>
In-Reply-To: <CAJ8uoz1iSK5EWRr5+0d-bm2nB+ZwLz2yJmw8eiiq92ryw-ts8Q@mail.gmail.com>
From: Jason Xing <kerneljasonxing@gmail.com>
Date: Wed, 9 Dec 2026 20:50:49 +0800
X-Gm-Features: Aa3M54p3pRyUsMs7-OW60OQPAxdqmzW1xb3Fs7qn-LFkfDUkZsyQZ4Har_l0oU8
Message-ID: <CAL+tcoAdCpjvqAyQ0OuX07kCAoN-5L5oE95F4o2XqVzW2LSu4Q@mail.gmail.com>
Subject: Re: [PATCH net-next 0/8] xsk: reorganize struct xsk_buff_pool
To: Magnus Karlsson <magnus.karlsson@gmail.com>
Cc: willemb@google.com, magnus.karlsson@intel.com, 
	maciej.fijalkowski@intel.com, sdf@fomichev.me, bjorn@kernel.org, 
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	horms@kernel.org, netdev@vger.kernel.org, bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 5:42=E2=80=AFPM Magnus Karlsson
<magnus.karlsson@gmail.com> wrote:
>
> On Wed, 9 Dec 2026 at 10:09, Jason Xing <kerneljasonxing@gmail.com> wrote=
:
> >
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
>
> Thanks for working on this Jason. Yes, this separation might have been
> correct at some point, but it sure is not today. So good that you
> clean it up.
>
> One question though: what would the performance be if you used
> __cacheline_group_begin_aligned() everywhere? If it does not matter,
> then it is better to keep it like you suggested and save some memory.

After your suggestion, I benchmarked the series along with the
modification and noticed no performance gain. So I'm going to keep
this :)

Thanks,
Jason

>
> For the series:
>
> Acked-by: Magnus Karlsson <magnus.karlsson@intel.com>
>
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
> >
