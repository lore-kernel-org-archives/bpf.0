Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797257971;
	b=IbZQJuMQM/tSsrhhy1jUfwR5KdN7Mz7mtN+3L06wZvrgNF0vsbXpWxgJMhv2mmIUlhna
	 RnnI0/UT9nbfO1Sj23uhgK2uP3TZDpFiyVjlb37R0Rh3Dk4p1sYQwdhJKjf2SHaUupk3W
	 qENwSjInKq7oKv/8VoY1yySn91CHScjYCCancJWGpRTK1wiWt/NW9rqdDs3VbdDoQpQQb
	 gBQeYA+4ct7fdpAQODiRjOml+NlS7/tT695t6fvvc/5rskdhvW9RJpIMQi734fvgEszQ5
	 rX++cnbN2Syi7W8F1DUPbhZS3bxsYGAvLN/2ufoKuVcy8QqbIcE0nJc8wPa1v1cEGqA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797257971;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=bFY1eYHOvnHXxBuvkhPTsTxSFt0ULPokCvDuynUW3BE=;
	b=q+RKEVsm1Q1a8NXPvQYJ8D9EHazbEurHRonUMb031yqEg1FIpLBmTRgj5+0k6tiBOwqP
	 DkZxYXoXjbgpdzPPTANmDiFyGDaQaFl0wTyoofcxIf8p3fBtejhzPq3Gs5ELq/kYya0K2
	 9Fq4z2/ZnKLrg3vW+dSl/qsHdMkdTTT7t8/aru1g5t63hOu965FQkkh2r/wxsE89jJTiR
	 +qgIrV2s9NUF6b+34F3nGh/oN0tRSw+iKc30cSsZHuUDdZVtQCeYTCfnVvqz+GVOtGvKu
	 DJe3k3IsAXPHYRfYJXV7x+z99uqTijTOS6qwxc7CFtQEZ/EHSxs5TnJFr2XX3gBrZvg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="p/WnHB2J";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E8CC606A327
	for <bpf@vger.kernel.org>; Mon, 14 Dec 2026 14:19:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E8CC606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p/WnHB2J
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8b68e59ab33so2237017b3a.2
        for <bpf@vger.kernel.org>; Mon, 14 Dec 2026 06:19:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797257971; cv=none;
        d=google.com; s=arc-20260327;
        b=eRFq+DBCCJRKXVAqwUIKf+9qOBMFKNws3R1BN7325MKLWJE6nJrpEnwMCNS2iEZt20
         DhHwS1TWDo8YFVP8lt+aTIelUdcYQie211s0IX5biM1G5LxDLDoyZm7Qs4UoDG6eO9Oq
         WHNdv+ex93L18f8dXYyybWq7rVAWch8VZnEjKuV5YTEYJR6074CJgdPMd5Pi+xczqvPD
         5QHzTe86ZtUJ4G2UjbBuxbQRtgRrGfs7Q4V2F+uZYK7yjH0imi6iNXGwqdv8ekIwkKb6
         kUsTPML8IE1mOmOpUhqeDuU0cHbmbxLGYAAccJnso+IrsUp5fe8Qa+lSscx/nzdqOV0B
         pKLA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=bFY1eYHOvnHXxBuvkhPTsTxSFt0ULPokCvDuynUW3BE=;
        fh=0ZuYopGFiFVAc2Ih7C+vrYrO32Lk5yvHHnWgbWb5gi4=;
        b=cP8jVmJn0wkrvAhrqYjyTmB4NeW+X8JfYV+bBab6XTvMtVPCH8CdLhQ3+jYJTZvVdG
         mke+tI+o13wC4bZc/N85YWcJy/2o5fjsEqIIUpElXwLaTPp8KYNkgX7V44EbRZsw+FOV
         VABW2/FLuWDY7jWqlndnHvJfGmFtVxBf0RNbHJX2NXavmX5rW1/JkgCw/FOq7AkJSvbR
         1yvinzxQicJPRH8Er7pI0gJND1aE4u7KI/32dS5dG0LFPvb4izlb5rM2vK+rzlVM0w6f
         wlC22CouLRKrVDhQkaO56k3MYl4A68JOvnrRc+xq2ELfjqu0vm0Ceo6oR5TcFT76pLaw
         KTsw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797257971; x=1797862771; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bFY1eYHOvnHXxBuvkhPTsTxSFt0ULPokCvDuynUW3BE=;
        b=p/WnHB2JZNjo5Z4KTFtm+xB1QCGHpf9cON7J2tNmhbHOpS1+bDjYmVUVaYsmlZLMiI
         2/ZUgXy46jhmyy/hIFSz8zslG0PZ/b3f8TSW9fbtjt0ryMcmoTJLhkYR6VZYQOPP+wla
         BlNvtg++sVZ9fMKagvQHlyI5u9HOQRKHzr2SfCHGFw8/VCK/oUhAOsPRcxaTVJ3j8XVU
         4Gyxwmu0RhSZNBO5YaonvTc0AhywJbXHDnxo9+MmW6nXUIs0WFJ8xuV6dAEhRuiZ+Sw1
         MDbeM5BDrIAd1B5MbfKTi4S82Bpflmm0tQK/SEqm/d/F7xmtP//1BpmIT7w02CVNPUbh
         j8ew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797257971; x=1797862771;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bFY1eYHOvnHXxBuvkhPTsTxSFt0ULPokCvDuynUW3BE=;
        b=Z1uT5DW1aCFcc9ZbZCpCp24NkQEKG9qPujLjKtomF89WOfH9VYjEQ18Nrzs4n6psKW
         +6y+Zp3uDLMIkfksgkKRnI9ltW56k/pbxmmSOhCFyoP73FLX0hUp5GqLqg9fkD2H0r7a
         9cS/rPPaBKjRFzS9SU+oUAj7L32elWvMkBV9MuJo5oy2HH74P8nI1r2naXUqgF2h5JU0
         DIsxYf9SFMWNSpsIn7nZqXkEQxfspk+Gk81S45lTfHG06F5zACej6/drL4czB5+/TvvH
         Sao7O1xDL65+VK0EwiAAs5yLQ/tJ4+Zgyr3p39qUT+3GSRsu0F9hacp6Qg+X51Rxw+pB
         sppg==
X-Forwarded-Encrypted: i=1; AL+hErE9JjLrj9ep3JG8yvlnHQ3xqRcCkfuzV9Om8WnvgzH8UK9XvxVqlJvAe2bUha9K2yuRk0A=@vger.kernel.org
X-Gm-Message-State: AB4q+uFr4BuoJSsni9sG+AHVwJrAbSOPAFZHSuQUYF7HnI+zgSevxQZb
	rZQu2Kp9l9ZtcD0O6sZxenCUbAbyTpzlFm+eY4BY1y/qAiKFEzRpsJ2rjf0cJcwi0ZCbY4i5btg
	TKpPfODiQfg9L6s4k/p+lpiTU2kPkhTU=
X-Gm-Gg: AZFdTZeI41ApE3gqih+MBYb77G14Pfsjo1M64z+lhzkJPOi3iSwVi9ExAXEk2ESusR9
	gDc77KqySRlUG5iuMXfW/Do4fxnEpelFQqoPs5bqFMaFcFJeyNmcO7MuLdCCvFTKqNUvEcDxXkt
	oVljeu1QNwgY1h1IE/6hhXT613q2bfJNpkWblWhgZDIaAq1hOCgGEcLazwVHwMcvCCnMTkpuMNh
	nfkxUSQTHv/UMMhyVp0MfjNJoY+WR85KA3TKPsGPOVoK42DIOKdj7KjEyHh3a2yFfBUnCPMgLX4
	zgTt4EXvzGyOT+C67R3I85h7YeJlB97mqrwghi9O5GnaM0h507ED1tyo/yvH9AB5IgNnSXh+Xwt
	qctmePOZy/pVwCC1kpfm81fszyNvx7Nq7XUgZHGXVaNg+QEO6GjG5OQzY9FIZzg==
X-Received: by 2002:a05:6a00:1707:b0:8c9:1d91:9815 with SMTP id
 d2e1a72fcca58-8e9e6de62d0mr4637043b3a.8.1797257970644; Mon, 14 Dec 2026
 06:19:30 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209062415.1395606-1-bjorn@kernel.org>
In-Reply-To: <20261209062415.1395606-1-bjorn@kernel.org>
From: Magnus Karlsson <magnus.karlsson@gmail.com>
Date: Mon, 14 Dec 2026 15:19:18 +0100
X-Gm-Features: Aa3M54pvPQxawlIziYDG44NC94xB9mi6rdHe1lcOMOu6UD_-WDsXwjzT2I6dZ0I
Message-ID: <CAJ8uoz318Yc5RkTrzjpxHY=Vt9A=29p5v_gPdr2Oeabacir3bw@mail.gmail.com>
Subject: Re: [PATCH net v2] xsk: Annotate the lockless accesses of cached_need_wakeup
To: =?UTF-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>
Cc: Magnus Karlsson <magnus.karlsson@intel.com>, 
	Maciej Fijalkowski <maciej.fijalkowski@intel.com>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Alexei Starovoitov <ast@kernel.org>, 
	Daniel Borkmann <daniel@iogearbox.net>, Jesper Dangaard Brouer <hawk@kernel.org>, 
	John Fastabend <john.fastabend@gmail.com>, netdev@vger.kernel.org, bpf@vger.kernel.org, 
	Stanislav Fomichev <sdf@fomichev.me>, Simon Horman <horms@kernel.org>, 
	Jonathan Lemon <jonathan.lemon@gmail.com>, Jason Xing <kerneljasonxing@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, 9 Dec 2026 at 07:24, Bj=C3=B6rn T=C3=B6pel <bjorn@kernel.org> wrote=
:
>
> Drivers set and clear the need_wakeup flags of a buffer pool from
> their NAPI, while sendmsg, recvmsg and poll read them without a lock.
> Currently, the RX and TX flags share one byte, and all accesses are
> plain. RX and TX may run in different NAPIs, as on igb with separate
> RX and TX vectors. Then the helpers of one direction read the byte
> while the other changes it, and two updates at once could lose one.
>
> KCSAN reports the race with igb in zero-copy mode:
>
>   BUG: KCSAN: data-race in xsk_clear_rx_need_wakeup / xsk_poll
>
>   read-write to 0xffff0000ca569ba5 of 1 bytes by interrupt on cpu 0:
>    xsk_clear_rx_need_wakeup+0x6c/0x90
>    igb_clean_rx_irq_zc+0xac0/0xb28
>    igb_poll+0x7ac/0x20c8
>    __napi_poll+0x64/0x218
>    net_rx_action+0x2c4/0x670
>
>   read to 0xffff0000ca569ba5 of 1 bytes by task 328 on cpu 2:
>    xsk_poll+0x14c/0x2e8
>    sock_poll+0x158/0x180
>    do_sys_poll+0x520/0x8a8
>
>   value changed: 0x03 -> 0x02
>
> Keep each direction in a field of its own, with a single writer, and
> access the fields with READ_ONCE() and WRITE_ONCE(). Poll reads each
> field once. The TX flag still starts set at bind, also in copy mode
> and for drivers that never clear it. The ring flags are still set
> before the cached flags, as before.
>
> Found with KCSAN on igb in QEMU, with a zero-copy socket whose FILL
> ring runs dry. Without this patch, a run gives 103 reports, or 257
> with RX and TX vectors on different CPUs. An AI review of v1 found the
> plain reads it left, which still give 3 reports there. With this patch
> there are none, and the AF_XDP selftests on igb and veth are
> unchanged. Not tested on hardware.

Thanks Bj=C3=B6rn!

Acked-by: Magnus Karlsson <magnus.karlsson@intel.com>

> Fixes: 77cd0d7b3f25 ("xsk: add support for need_wakeup flag in AF_XDP rin=
gs")
> Signed-off-by: Bj=C3=B6rn T=C3=B6pel <bjorn@kernel.org>
> ---
> Changes in v2:
> - Keep RX and TX in separate fields, so that the helpers of one
>   direction do not read or write the other's, and no update can be
>   lost. Read them with READ_ONCE() in the helpers too (Sashiko).
> - Say how the race was found and how the patch was tested.
> - v1: https://lore.kernel.org/netdev/20261207160128.3797634-1-bjorn@kerne=
l.org/
>
>  include/net/xsk_buff_pool.h |  3 ++-
>  net/xdp/xsk.c               | 27 +++++++++++++++------------
>  net/xdp/xsk_buff_pool.c     |  2 +-
>  3 files changed, 18 insertions(+), 14 deletions(-)
>
> diff --git a/include/net/xsk_buff_pool.h b/include/net/xsk_buff_pool.h
> index 02e89350faf9..cc2bb8aaff45 100644
> --- a/include/net/xsk_buff_pool.h
> +++ b/include/net/xsk_buff_pool.h
> @@ -85,7 +85,8 @@ struct xsk_buff_pool {
>         u32 tx_zc_pending_descs;
>         u32 xdp_zc_max_segs;
>         u8 tx_metadata_len; /* inherited from umem */
> -       u8 cached_need_wakeup;
> +       u8 cached_rx_need_wakeup;
> +       u8 cached_tx_need_wakeup;
>         bool uses_need_wakeup;
>         bool unaligned;
>         bool tx_sw_csum;
> diff --git a/net/xdp/xsk.c b/net/xdp/xsk.c
> index c01e7087020f..0318e02e8e0c 100644
> --- a/net/xdp/xsk.c
> +++ b/net/xdp/xsk.c
> @@ -56,11 +56,11 @@ static struct kmem_cache *xsk_tx_generic_cache;
>
>  void xsk_set_rx_need_wakeup(struct xsk_buff_pool *pool)
>  {
> -       if (pool->cached_need_wakeup & XDP_WAKEUP_RX)
> +       if (READ_ONCE(pool->cached_rx_need_wakeup))
>                 return;
>
>         pool->fq->ring->flags |=3D XDP_RING_NEED_WAKEUP;
> -       pool->cached_need_wakeup |=3D XDP_WAKEUP_RX;
> +       WRITE_ONCE(pool->cached_rx_need_wakeup, XDP_WAKEUP_RX);
>  }
>  EXPORT_SYMBOL(xsk_set_rx_need_wakeup);
>
> @@ -68,7 +68,7 @@ void xsk_set_tx_need_wakeup(struct xsk_buff_pool *pool)
>  {
>         struct xdp_sock *xs;
>
> -       if (pool->cached_need_wakeup & XDP_WAKEUP_TX)
> +       if (READ_ONCE(pool->cached_tx_need_wakeup))
>                 return;
>
>         rcu_read_lock();
> @@ -77,17 +77,17 @@ void xsk_set_tx_need_wakeup(struct xsk_buff_pool *poo=
l)
>         }
>         rcu_read_unlock();
>
> -       pool->cached_need_wakeup |=3D XDP_WAKEUP_TX;
> +       WRITE_ONCE(pool->cached_tx_need_wakeup, XDP_WAKEUP_TX);
>  }
>  EXPORT_SYMBOL(xsk_set_tx_need_wakeup);
>
>  void xsk_clear_rx_need_wakeup(struct xsk_buff_pool *pool)
>  {
> -       if (!(pool->cached_need_wakeup & XDP_WAKEUP_RX))
> +       if (!READ_ONCE(pool->cached_rx_need_wakeup))
>                 return;
>
>         pool->fq->ring->flags &=3D ~XDP_RING_NEED_WAKEUP;
> -       pool->cached_need_wakeup &=3D ~XDP_WAKEUP_RX;
> +       WRITE_ONCE(pool->cached_rx_need_wakeup, 0);
>  }
>  EXPORT_SYMBOL(xsk_clear_rx_need_wakeup);
>
> @@ -95,7 +95,7 @@ void xsk_clear_tx_need_wakeup(struct xsk_buff_pool *poo=
l)
>  {
>         struct xdp_sock *xs;
>
> -       if (!(pool->cached_need_wakeup & XDP_WAKEUP_TX))
> +       if (!READ_ONCE(pool->cached_tx_need_wakeup))
>                 return;
>
>         rcu_read_lock();
> @@ -104,7 +104,7 @@ void xsk_clear_tx_need_wakeup(struct xsk_buff_pool *p=
ool)
>         }
>         rcu_read_unlock();
>
> -       pool->cached_need_wakeup &=3D ~XDP_WAKEUP_TX;
> +       WRITE_ONCE(pool->cached_tx_need_wakeup, 0);
>  }
>  EXPORT_SYMBOL(xsk_clear_tx_need_wakeup);
>
> @@ -1449,7 +1449,7 @@ static int __xsk_sendmsg(struct socket *sock, struc=
t msghdr *m, size_t total_len
>                 return 0;
>
>         pool =3D xs->pool;
> -       if (pool->cached_need_wakeup & XDP_WAKEUP_TX) {
> +       if (READ_ONCE(pool->cached_tx_need_wakeup)) {
>                 if (xs->zc)
>                         return xsk_wakeup(xs, XDP_WAKEUP_TX);
>                 return xsk_generic_xmit(sk);
> @@ -1489,7 +1489,7 @@ static int __xsk_recvmsg(struct socket *sock, struc=
t msghdr *m, size_t len, int
>         if (xsk_no_wakeup(sk))
>                 return 0;
>
> -       if (xs->pool->cached_need_wakeup & XDP_WAKEUP_RX && xs->zc)
> +       if (READ_ONCE(xs->pool->cached_rx_need_wakeup) && xs->zc)
>                 return xsk_wakeup(xs, XDP_WAKEUP_RX);
>         return 0;
>  }
> @@ -1512,6 +1512,7 @@ static __poll_t xsk_poll(struct file *file, struct =
socket *sock,
>         struct sock *sk =3D sock->sk;
>         struct xdp_sock *xs =3D xdp_sk(sk);
>         struct xsk_buff_pool *pool;
> +       u8 need_wakeup;
>
>         sock_poll_wait(file, sock, wait);
>
> @@ -1520,10 +1521,12 @@ static __poll_t xsk_poll(struct file *file, struc=
t socket *sock,
>                 goto out;
>
>         pool =3D xs->pool;
> +       need_wakeup =3D READ_ONCE(pool->cached_rx_need_wakeup) |
> +                     READ_ONCE(pool->cached_tx_need_wakeup);
>
> -       if (pool->cached_need_wakeup) {
> +       if (need_wakeup) {
>                 if (xs->zc)
> -                       xsk_wakeup(xs, pool->cached_need_wakeup);
> +                       xsk_wakeup(xs, need_wakeup);
>                 else if (xs->tx)
>                         /* Poll needs to drive Tx also in copy mode */
>                         xsk_generic_xmit(sk);
> diff --git a/net/xdp/xsk_buff_pool.c b/net/xdp/xsk_buff_pool.c
> index 5ec092f7cb6f..2e8e8891b0f9 100644
> --- a/net/xdp/xsk_buff_pool.c
> +++ b/net/xdp/xsk_buff_pool.c
> @@ -202,7 +202,7 @@ int xp_assign_dev(struct xsk_buff_pool *pool,
>          * for supporting drivers that do not implement this
>          * feature. They will always have to call sendto() or poll().
>          */
> -       pool->cached_need_wakeup =3D XDP_WAKEUP_TX;
> +       pool->cached_tx_need_wakeup =3D XDP_WAKEUP_TX;
>
>         dev_hold(netdev);
>         /*
>
> base-commit: 8a1263432522e04e3e56b2af6925cae8ab271566
> --
> 2.56.1
>
>
