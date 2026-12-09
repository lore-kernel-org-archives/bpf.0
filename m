Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796783368;
	b=HMtfT/jMqCnOqU59Zfi3s97mHB5LREYA7q0whLmf+yfLMzOdimtzwGt1e7/v6c1Bblg/
	 ee7i1WN0zW51n+UdMdv1NYubKAX1lrP9XWgbD3TKBwz3/CMACPdNk2Es2eUDe36HrQJrD
	 48Z30AgY3COYxeu8jlzCTt3YGyUFTCUJsUxEZykebqEJEa10jUogq8rGyM8VRRgOptx5F
	 1A2oS96F8taClq4jyb4R3aePwAQ5PqU9FaBP6veAJBryKoVyOdMbutcZHNXBx4L18CeUp
	 a12/Y32POEU4DaCFX/4Gz3fNX/gXKOigfTBRWJgG8LOgFSCeqxhd8PYsGTxHd3QVZRw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796783368;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=R2yfA8nEOwcW35Q8vUjMcWOv3UT+wG/gA/EsfxinhJQ=;
	b=UToyVh57zIbqvKt2ga4wda37NUuFc/7cAlyqJQrV0GJJBnYwcWeEjh/8fX6uowwmKuR1
	 BtcyfcpM/8SqJiw/wa+wvqzBiqvzYEc9glyUIEH1H3SQOQdKybFAO+WcHKcoGlvoLZfUV
	 QdDnqZoA4+hyzKm2JKD7kMyXVCGsrn8UD76068jeqPBTD+wXsZbxaCncAOF8nbBvCV85H
	 E9grIywBGG3d6IsZfNTGjPA48XfgKKaQaM5giNvKbizrteMaSZPhJEHkKBgsv75wXsJ7N
	 aOnk8gxpU7l0b6BeQNepnVQV7MKli2a2CszDbeKhbi++u+bjRQIe14UXGNoWvXlvdAg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="0N/m8mYi";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.182
Received: from mail-lj1-f182.google.com (mail-lj1-f182.google.com [209.85.208.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF7B2606A32D
	for <bpf@vger.kernel.org>; Wed,  9 Dec 2026 02:29:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF7B2606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0N/m8mYi
Received: by mail-lj1-f182.google.com with SMTP id 38308e7fff4ca-3b03e9a2e78so2745501fa.1
        for <bpf@vger.kernel.org>; Tue, 08 Dec 2026 18:29:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796783366; cv=none;
        d=google.com; s=arc-20260327;
        b=FjVs6bLYoWKMEJcaJbxprfVWKfUBpPkF6mvhLq8r6GMWIFZHvOsPBwzN06HCabPKAk
         i0re4MHWuaI6SMqWMpKDlX4TB0zKB+1PuW8HpGI68cuB4rU2Mhuas4a0cIVU33H71YNu
         iSaLRDn9a5T2fPE/25rcW2Vs+T2k8MShDDnqPznO5puK07OTXBjZVH/yKy1d7b9c813u
         UPvQ8PETQmln7H1XRnHyvIaYWe0TTm3CUhb75mZNwX6QoIxViYxi4fkZs4yRy3LZilko
         ESNR4IVJk5m0bgmL8HoPH9jFnDEhD5gAelugJ1Zk8jAWjNVg3WNtIK9RUzz/4h+GZvI1
         WCPw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=R2yfA8nEOwcW35Q8vUjMcWOv3UT+wG/gA/EsfxinhJQ=;
        fh=/f5SZNKU/BVohU3JPS2MKdfx30rFy43J0nFu9Kq5acc=;
        b=kR+/StYZASE1TCj8C28gV4SCO88W4T9kyNKi+KA2nZ2xtCeguG2yno3ywqFFhBmYvk
         Gucs+RTGN7V0NctENWRNgmxuE8KBabdkmesNFLVoYJsWzEGRf9p/G3W2DkRDsHASEjrs
         ls5dvAynCRXiaGuxYakcQTcFmRldwH/fWWy6ZrH9FDVjnX73dffLoyX+FGL8+PjqDb3u
         XaJSRsRDoZblzSqHVIkMhcgvJ67yPmeCaMRKjGGMSFSeE6Z0zxFpCaSTohvvOi3EGH1Q
         J8k4Ab9wtViXaM2GzakHqfNfy8NX/2m57i0uetXXnR9oQof8zey6rHnLixm3seoyg54n
         3Cng==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796783366; x=1797388166; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=R2yfA8nEOwcW35Q8vUjMcWOv3UT+wG/gA/EsfxinhJQ=;
        b=0N/m8mYiPXAH0rjuA5lRfDzaoS/GCWC86A3jnIw6wHqnCOTI99xvujkSRA4AmvCXzu
         Bj9mtF9o/CTUkBwKeT8kx8fAiD3d/sXy2ewMhcJF0IHxW+3mUc1M2fidLLW9QC/n+ZU8
         ZbkoqgEI16i6/X7Yws7aL0Zz8/gGn6VBpd9NiYOIUu0fzClPq61veCEvnFD5y0lJ1gaf
         96LCDs7dNMv+71bRUEE4JwC1HHFXbOKUXohMk8d4C+f4S1TEAtoqqQp9sJZ5rbwiuA/H
         C2QtXIENY7O6c3AxaGeDjVl1JDe8sD6Z55C63LXFLt/Gm6Zjx3FLpk4vz+9EDVqPusDd
         r5yw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796783366; x=1797388166;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=R2yfA8nEOwcW35Q8vUjMcWOv3UT+wG/gA/EsfxinhJQ=;
        b=wgV3XpfL/KsGCL0KrkMfqh898PocDPLtk6L1001cmAVed5XjU/mTAsckFvrqbq9IXc
         6xlY0nELyYX8g3hLrUybwuwebpNSVPdgdu4q74/OU6+4/8kXp2SWqa2rmGbiP7kMy6d1
         nxIyp3zoDU0bYYQV+wop+H40xmIOBddwXR/+ue+65fbjFgaqy4YSRANIF1Odn4Wy38A2
         AetdWEGwvpKpr709RQcuyi043ILTGG0R8tdi/Gz5A+7AynMQdpr8sO9bKcTounnmCqjm
         GDbi0l16ZEk6pjQ9QdZFt20hrQJsOfCGTdDnkISaLCzVRpEo7LIXt8UJW4uMp1MhB3Z3
         Om9A==
X-Forwarded-Encrypted: i=1; AL+hErF2iqBXWxPFwGZIOG2iyYCBXnYfFiL9qs77n2x3IaEkHAW16iUZlSARYRJgWnmcz+Lfb2I=@vger.kernel.org
X-Gm-Message-State: AB4q+uE1cznAReUqJArFdNcPInVi1CE6aZ91W59tCj6kXpVzSQ51+mcu
	T+MwYYkHLgfLigg/AH544FhShjMtehgtgCA97O/eiT1AjAQteENDoiBikGSAA3gkpYPcxbU1U/3
	5t/oHiyubnUcuMfzRkxBfobU3zuk55KM=
X-Gm-Gg: AZFdTZei2aRHUfFWAifmLB9f/MUjfRydteFnDD0mHV+M+PyLS1yo2yyXmfksd+ax6Gs
	d1qG/p2WGQ0eoSdepqRBV3IqNEZcHAxXnN3v1XZaN2Q7PSxVi9NQUWQpONG6CjIWTob3sNKuFpv
	07NAaGniY0ziNXKUcgIXN42dpXBoMvmnTD/y0SnAkTkAcKNpFf6jWmsANzvJGymLdsdy8HHCr4f
	WmFLVjn4uHE5zp/d6i3iFEEoP2MNc2sj1ldSJCixiqxygNxueehOEBC+EEKI6Q0gaBB3s3+FH+1
	9KMY1cp7NTJYm+yOROfhgo8StO9E96Sm9B7ODIObBaanOiA9GYAJd8GzSY4d3JQJ+TCDlAjaHQ5
	4RnxOtE5dSOTUpc+7osEu+eAVZjD0f/7H2QfieJpSE/4gdUBejEnQdP42I7QEzrZsql6aPlZzqk
	JqLp6WxKh4R27dU+KKLkbs/4RiXPgbIRUhISTzRgnOo6QwkULW334=
X-Received: by 2002:a05:651c:a335:b0:3ae:7d51:5e5a with SMTP id
 38308e7fff4ca-3b044a68a4fmr2195561fa.26.1796783365719; Tue, 08 Dec 2026
 18:29:25 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207160128.3797634-1-bjorn@kernel.org> <179674903763.3148.13566808327437959843@kernel.org>
In-Reply-To: <179674903763.3148.13566808327437959843@kernel.org>
From: Jason Xing <kerneljasonxing@gmail.com>
Date: Wed, 9 Dec 2026 10:28:47 +0800
X-Gm-Features: Aa3M54r2fJVgYm16_oOCxpnM8ApeTtSQpq8nDDhgUO75ZSXOm9-nhb-nGZjtmBk
Message-ID: <CAL+tcoDU05weNi=5OVNBRAQUG-eyKMY_v-c7P6=Xf1=P1v+04w@mail.gmail.com>
Subject: Re: [PATCH net] xsk: Annotate the lockless accesses of cached_need_wakeup
To: netdev-bot+sashiko@kernel.org
Cc: bjorn@kernel.org, magnus.karlsson@intel.com, maciej.fijalkowski@intel.com, 
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	willemb@google.com, ast@kernel.org, daniel@iogearbox.net, hawk@kernel.org, 
	john.fastabend@gmail.com, netdev@vger.kernel.org, bpf@vger.kernel.org, 
	sdf@fomichev.me, horms@kernel.org, jonathan.lemon@gmail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 12:57=E2=80=AFAM <netdev-bot+sashiko@kernel.org> wro=
te:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue(s) to consider.
>
> Critical: 0 =C2=B7 High: 1 =C2=B7 Medium: 0 (1) =C2=B7 Low: 0
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>
> - [High] The patch assumes cached_need_wakeup has one writer at a time.
>
> Pre-existing issues:
> - [Medium] In xsk_set_rx_need_wakeup() and xsk_set_tx_need_wakeup(), the
>   user-visible ring flag (fq->ring->flags or xs->tx->ring->flags |=3D=E2=
=80=A6
>
> --
>
> xsk: Annotate the lockless accesses of cached_need_wakeup
>
> This patch changes the stores to pool->cached_need_wakeup in the set and
> clear need_wakeup helpers to WRITE_ONCE(). The readers in __xsk_sendmsg()=
,
> __xsk_recvmsg() and xsk_poll() now use READ_ONCE(), and xsk_poll() reads
> the value only once. It targets a KCSAN data-race report between igb's
> NAPI and xsk_poll().
>
> > diff --git a/net/xdp/xsk.c b/net/xdp/xsk.c
> > index 48a835e535188..df195d31e11ff 100644
> > --- a/net/xdp/xsk.c
> > +++ b/net/xdp/xsk.c
> > @@ -54,7 +54,8 @@ void xsk_set_rx_need_wakeup(struct xsk_buff_pool *poo=
l)
> >               return;
> >
> >       pool->fq->ring->flags |=3D XDP_RING_NEED_WAKEUP;
> > -     pool->cached_need_wakeup |=3D XDP_WAKEUP_RX;
> > +     WRITE_ONCE(pool->cached_need_wakeup,
> > +                pool->cached_need_wakeup | XDP_WAKEUP_RX);
> >  }
> >  EXPORT_SYMBOL(xsk_set_rx_need_wakeup);
>
> [Severity: Medium]
> This is a pre-existing issue and was not introduced by this patch, but
> is there an ordering problem between these two stores?
>
> In xsk_set_rx_need_wakeup() and xsk_set_tx_need_wakeup(), the ring flag
> that user space sees is stored before cached_need_wakeup. Nothing like
> smp_wmb() orders the two stores:
>
>     pool->fq->ring->flags |=3D XDP_RING_NEED_WAKEUP;
>     WRITE_ONCE(pool->cached_need_wakeup, ...);
>
> On weakly ordered CPUs such as arm64, where the KCSAN report was taken,
> can another CPU see XDP_RING_NEED_WAKEUP in the ring before it sees the
> cached bit?
>
> If so, an application could see NEED_WAKEUP and enter sendmsg(),
> recvmsg() or poll(). It would then read a stale cached_need_wakeup
> without the bit and return without calling xsk_wakeup() or
> xsk_generic_xmit().
>
> Would storing the cached bit first, then smp_wmb(), then the ring flag
> close this? The commit message covers compiler tearing and repeated
> loads, so this may be outside the scope of this patch.
>
> > @@ -71,7 +72,8 @@ void xsk_set_tx_need_wakeup(struct xsk_buff_pool *poo=
l)
> >       }
> >       rcu_read_unlock();
> >
> > -     pool->cached_need_wakeup |=3D XDP_WAKEUP_TX;
> > +     WRITE_ONCE(pool->cached_need_wakeup,
> > +                pool->cached_need_wakeup | XDP_WAKEUP_TX);
> >  }
> >  EXPORT_SYMBOL(xsk_set_tx_need_wakeup);
>
> [Severity: High]
> Does cached_need_wakeup really have only one writer at a time?
>
> The commit message says "Drivers set and clear the need_wakeup flags of
> a buffer pool from their NAPI". However, the early-return test and the
> load that feeds WRITE_ONCE() are still plain. That makes each helper a
> non-atomic read-modify-write of the same u8.
>
> On igb, IGB_FLAG_QUEUE_PAIRS can be clear. That is always the case on
> i211, and on other MACs when rss_queues <=3D max_rss_queues/2. Then
> igb_alloc_q_vectors() creates separate RX-only and TX-only q_vectors,
> each with its own NAPI:
>
> igb_clean_rx_irq_zc()
>     xsk_set_rx_need_wakeup(xsk_pool) or xsk_clear_rx_need_wakeup(xsk_pool=
)
>
> igb_clean_tx_irq()
>     xsk_set_tx_need_wakeup(xsk_pool)
>
> virtio_net looks similar. The same pool is installed in rq->xsk_pool and
> sq->xsk_pool. The rx NAPI goes through virtnet_add_recvbuf_xsk() and the
> tx NAPI goes through virtnet_xsk_xmit().
>
> Can one update be lost when these two NAPIs run at the same time on
> different CPUs?
>
> CPU0 (RX NAPI)                       CPU1 (TX NAPI)
> xsk_set_rx_need_wakeup()             xsk_set_tx_need_wakeup()
>   load cached_need_wakeup (0x00)       load cached_need_wakeup (0x00)
>   WRITE_ONCE(..., 0x01)
>                                        WRITE_ONCE(..., 0x02)
>
> The RX bit is now gone, but fq->ring->flags still has
> XDP_RING_NEED_WAKEUP. When user space then calls recvmsg() or poll():
>
>   __xsk_recvmsg() sees no RX bit and returns 0
>   xsk_poll() calls xsk_wakeup(xs, XDP_WAKEUP_TX)
>     igb_xsk_wakeup() kicks only the TX q_vector
>
> After that, xsk_clear_rx_need_wakeup() returns early, so the ring flag
> is never cleared.
>
> Would the RX queue then stall until something unrelated schedules the
> NAPI? On igb that would be the watchdog's EICS kick, and virtio_net does
> not seem to have an equivalent. A lost TX bit would stall sendmsg() in
> the same way.
>
> The plain loads in the writers also still race with the other NAPI's
> WRITE_ONCE(). For example, KCSAN could still report
> xsk_set_rx_need_wakeup() against xsk_set_tx_need_wakeup(), even though
> the subject says the lockless accesses are annotated.
>
> Would atomic bitops on cached_need_wakeup, separate per-direction

It seems separating them is inevitable to solve the problem.

I'm working on reorganizing the pool structure where I found the
wakeup field is a bit hard to handle...

Thanks,
Jason

> fields, or a lock be needed here instead of more READ_ONCE() and
> WRITE_ONCE()?
>
> [ ... ]
>
> --
> Sashiko AI review =C2=B7 https://netdev-ai.bots.linux.dev/sashiko/#/patch=
set/20261207160128.3797634-1-bjorn%40kernel.org
>
