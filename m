Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797843040;
	b=uZvdl3L3y33OvyzQTfiy4z6zp8HD33QSn/4w8C9yJvsbz/BTRnibTV4afRiyS+XOYzmz
	 i4tXFJodOtnaYAuovSwWiQiYoaVZG9+HCN+HhzH0Ym+vz9TvIDRhwwiYPHcsCDFUDzQGO
	 VqiNngs2j/Gn7lO/tfOmzIqfYxpbTlkbRKXtuMQvfm5rw+kRinw3dMuAmMRS5iL9PWX1S
	 UN4Cb/v0iohoiB58GRlsLsP4zsChbPDNZqHyrLDDSG2cLjJoX/aM5B05jk7+kW+aDBgMW
	 4tDmhP9kdNFwre/Lh4boo8+bo6DcEZlCUr5tr5pRZFLHWKVOEt3afcd5D4cQFYD6iRw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797843040;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=x1+npAbE/MuAkR+db5OEwy9Ppe0nUDTupi2654W/wZc=;
	b=39C6QN/W0yMmX5Y0MpRYyKtKCUSbO+uTQc+8jK4E8r839CzSNX+X1AfY2d6ejXQGXii7
	 q2ny9gt5NP/GfAjFPOyKLphqJqDbGcHaRHH2KT5M15OzuRp+T6lc+GDhTDDKZ8lLA3oV/
	 STzWcY9sMGHrl2K+ZE3L0uCHjKeoPlkpdaowAP/TPvSuB0WZQYwZgl8z+mwn4b4ebur0Q
	 /p89+nw9xKDZ9wg73UWk5dnOFhd1V5jIjVQ2JNGpky0cAEyM9wjb71VF3SaE9tn5+QpA5
	 JbuHjLiMOGHMOA+z70dMkk8UhXgreR+3leVZ7fx9hHtVoT9YXtIkdKhTclMVwHfWlCw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kJqZPuR0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.52
Received: from mail-oa1-f52.google.com (mail-oa1-f52.google.com [209.85.160.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DEC7606A334
	for <bpf@vger.kernel.org>; Mon, 21 Dec 2026 08:50:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DEC7606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kJqZPuR0
Received: by mail-oa1-f52.google.com with SMTP id 586e51a60fabf-51484a13149so839110fac.0
        for <bpf@vger.kernel.org>; Mon, 21 Dec 2026 00:50:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797843039; cv=none;
        d=google.com; s=arc-20260327;
        b=keRTpq/+r79ZW3pxFJnEXCL/gvjzIkwdcTGM7JML2ABYJEJAhcpFCKYHG8H9H3Yf+F
         TO0eKRj8UuRwqkaFxlVuwCZqiKOYbHYHAM+y+rw3Zrn+3iGwBNHgzuljITX+qdqc/fcR
         zL3CxZRMLdO/Iu+kKrhVr6LhCFNbj7bbTZ2kw5unEZ+tkJljGHwflTzmAyVTr1X+5bLc
         xoe1/8QbzY8DSeNTJRzbO4sSox90RSj/ERzUGJ3oIsxzPTeHtfsYHtXV4VeS8GS7oapt
         rM7dtGZweM4mFYG6wBXmvVKuFIgkkgUqRFFHPgXc4/afcJXNC0Ed0Tx0I94g7smvyq80
         fFQA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=x1+npAbE/MuAkR+db5OEwy9Ppe0nUDTupi2654W/wZc=;
        fh=fLqy6OqhqeIIShGcb0uZLVhPzoZbN1sQ8yMWXHTdMiY=;
        b=HkF2daLRYB9vi4/nAXm05XnCEx/7kMTObISggLhcwK0RoImR1TLXJpbfyjsWzTzy0b
         +3GkK8HFbuP/jsOzwMmHVn17sxbYfBlmmr3YdnIMhJYWPkHYywXM5dwvz82BLFI97TTg
         6StVEVQB+SXyg3ydZjzFWkwCJ2rQf/Ou5Gue1D9M96JntLbGTh4B/kKLhqSputXTN/bp
         DfyMEQSq7lpLK1ST5lgEAedHWkNBDyYxaBd/zB9gOp6HrpisNolenPM7vLWQudaBFXQq
         BQ0RUL9s3/mK3IOv0b27KL1+lrXnNC7YYrCNrQhnKvX9aZZ23OMZHdfW/50lY/Ibf2qG
         USaA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797843039; x=1798447839; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=x1+npAbE/MuAkR+db5OEwy9Ppe0nUDTupi2654W/wZc=;
        b=kJqZPuR0b/0k/X1lnklGKxGXlBiAxsk/AK/88xHMlcgMzatX9zYhGEWxt6F1NKhd8K
         ngp5W2U1BenN/ezBZQjva8/+94mc9SMT60hQLTQEHqXDhY4fiMMpSNbzrX0GNyY9bFx1
         LvcTyu9NtWLi6o20dSZ+ieAaTh3Y5CeZjCmm4zZaGTjuaVhv6VRDV9YpKI1ls/xu4TAb
         ue0uC8LnM8dAx1vDCqW3zK1GTLY1p7YOInE0f5SPakuIKRUAJwnjo5gW9NepgusoNcNW
         r/tQe5NNHHEmuvg4XKco1o2PmAIq36VjKSFIoD86QBheHCivRnwU8/GqdfWPlJOw4Odn
         uSDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797843039; x=1798447839;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x1+npAbE/MuAkR+db5OEwy9Ppe0nUDTupi2654W/wZc=;
        b=nKlkfVybvYb9TN7tdxjeua5wbJIaQ5jPW4MLYUYva0yV2iFifkhjfIVCcOkT6IFcph
         pMWEyyeNcj03VA6FoiBvmqHBcmCUvAi1cVDiLMJdixKcDWTELrYlo4Z7WZFA8uNR0A0W
         Fa4RvwGJOf0BuagTHTAtfRu2uXAywaEPFC8//Ldc1RtL/sFZRhFielwYtmlMGqJikwVs
         csnURk0hLoHBoIntiRkb/4rH07cevaP2PAKa2d1bId75LiH7isIvoRktpYbZRoG/IY4l
         ddgHKhIuZwcahEq9ExTrFZc3Sur6rvgrcaX6snQXdQK4a5QkuWRVy5m8H5uKdTiHMZQN
         OaGQ==
X-Forwarded-Encrypted: i=1; AL+hErHG68CLwAr8O8W0gq7zEn2Odrl5DXSFqLjV7zcpXccKbGoKt+xCM/SGfQrUyQvcixJaWLw=@vger.kernel.org
X-Gm-Message-State: AB4q+uF50ZunQEarQhzCcLefhRlERIB3E86X/0a0P2TEALKIFXD77VjG
	sfoycqFfkhmTCHAKNAUqU56r6ud0ep+bGIsWgk/zwD4jeCjoWOVB2Hze12xWkYP7zZx+NKspKFr
	Q1lqXZM1tVySadUQ7eA2xlFtD37G1d/A=
X-Gm-Gg: AZFdTZclwODreUS3zwzQ0ifUWDGC4QB5JcJS8Ji9mIx/QDDZAMvGfrRCL21E6XDDixk
	PHhKgvoM+oGlRPNQ/c/yJrxOBUR+Hoc+iinc8bsYW0KGHd3FArUt9jFBwHUauN21/3oCA4NvFnc
	0AxBhGtUuai0oYp1fUBfNwjv7szkrto8udUCYfxLOlx6uTioGnyvQa+RSmFpwZ8KH7B11RKddzo
	u5JhGgIy5dRHFJVcMwaTgnWUahOtrabWPnLafV8vEumMcf1PkBiWuDQGJ3a/CtY8XqqNC5f7AHV
	4K+ql+ex1vcZAf9eHYwFGeVTOakIuaFP7B9utAYYvANWWg//s4UBEkfjn3GWtdIB3eIvUW/jsW3
	TqDEAFwCQV8Uu+coLg3XYfHfzev2tL8qj//QRRBeKQlVB6vpCHT+UL/RUOwm3sODoDQWbN0eFTy
	PI/6oyhf9CdYu+6Daf5xxHFsO1vuz7NlODhCXEGG4h9P0FZ5mKVj9HBAxl5UzPFHmGXQDLc5i8
X-Received: by 2002:a05:6870:709f:b0:518:ac7b:d714 with SMTP id
 586e51a60fabf-518ac7bd8b0mr116901fac.23.1797843038908; Mon, 21 Dec 2026
 00:50:38 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218021645.7963-1-kerneljasonxing@gmail.com>
 <20261218021645.7963-8-kerneljasonxing@gmail.com> <75f3e05e-048d-4d13-bcd3-cc2e0c9d52ef@redhat.com>
In-Reply-To: <75f3e05e-048d-4d13-bcd3-cc2e0c9d52ef@redhat.com>
From: Jason Xing <kerneljasonxing@gmail.com>
Date: Mon, 21 Dec 2026 16:50:02 +0800
X-Gm-Features: Aa3M54pgX2pk5DOOntFOrVfgv_ZPq5Ltzi5FsTpg9X6K9WPBKsYTmF7jB7KFF2g
Message-ID: <CAL+tcoCNAQ19rckWwJvmz2fsttksVuf-VAbEpDk=qmPky+AvpA@mail.gmail.com>
Subject: Re: [PATCH net-next v3 7/8] xsk: put cq_prod_lock of xsk_buff_pool on
 its own cacheline
To: Paolo Abeni <pabeni@redhat.com>
Cc: willemb@google.com, magnus.karlsson@intel.com, 
	maciej.fijalkowski@intel.com, sdf@fomichev.me, bjorn@kernel.org, 
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, horms@kernel.org, 
	netdev@vger.kernel.org, bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 20, 2026 at 5:37=E2=80=AFPM Paolo Abeni <pabeni@redhat.com> wro=
te:
>
> On 12/18/26 03:16, Jason Xing wrote:
> > In copy mode the skb destructor takes cq_prod_lock for every completed
> > packet.  Which CPU runs it is up to the driver: drivers that
> > skb_orphan() in ndo_start_xmit(), such as tun, loopback and virtio_net
> > without napi_tx, run it right in the sendmsg() thread; virtio_net with
> > napi_tx runs it from the sq NAPI or from virtnet_poll_cleantx() in the
> > rq NAPI; veth runs it when the peer consumes the skb, in a softirq
> > scheduled on the sending CPU. In none of these cases is it tied to
> > the Rx softirq of the bound queue.
> >
> > The Rx softirq takes rx_lock and updates the free list for every
> > received packet, so the two must not share a line.  Nor can
> > cq_prod_lock join the zero-copy NAPI writers, next to
> > cached_tx_need_wakeup which sendmsg() reads on every call.
> >
> > Give it a ____cacheline_aligned_in_smp line of its own.  It is not
> > made a group: there is nothing to group it with and no size to assert.
> >
> > Signed-off-by: Jason Xing <kerneljasonxing@gmail.com>
> > Acked-by: Magnus Karlsson <magnus.karlsson@intel.com>
> > Reviewed-by: Bj=C3=B6rn T=C3=B6pel <bjorn@kernel.org>
> > ---
> >   include/net/xsk_buff_pool.h | 11 ++++++-----
> >   1 file changed, 6 insertions(+), 5 deletions(-)
> >
> > diff --git a/include/net/xsk_buff_pool.h b/include/net/xsk_buff_pool.h
> > index e393ec631bb8..b176bafb0be0 100644
> > --- a/include/net/xsk_buff_pool.h
> > +++ b/include/net/xsk_buff_pool.h
> > @@ -100,6 +100,12 @@ struct xsk_buff_pool {
> >       u8 cached_tx_need_wakeup;
> >       __cacheline_group_end_aligned(xsk_pool_write_txrx);
> >
> > +     /* Mutual exclusion of the completion ring in the SKB mode.
> > +      * Protect: NAPI TX thread and sendmsg error paths in the SKB
> > +      * destructor callback.
> > +      */
> > +     spinlock_t cq_prod_lock ____cacheline_aligned_in_smp;
>
> This should be basically __cacheline_group_begin_aligned(xsk_pool_write_t=
x),
> right?

I doubt it because in most cases this lock is used in napi context (tx
completion) rather than generic xmit path.

>
> So the current layout is:
>
>         __cacheline_group_begin_aligned(xsk_pool_write_rxtx)
>         __cacheline_group_begin_aligned(xsk_pool_write_tx)
>         __cacheline_group_begin_aligned(xsk_pool_write_rx)
>
> Note that an alternative alignment could be:
>
>         __cacheline_group_begin_aligned(xsk_pool_write_tx)
>         __cacheline_group_begin(xsk_pool_write_rxtx)
>         __cacheline_group_begin(xsk_pool_write_rx)
>
> have you experimented with that? could give better perf if
> the distance between xsk_pool_write_tx and xsk_pool_write_rx is
> more than one cacheline (not to be enforcement with alignment, but
> possibly checked at build time, or with padding between
> xsk_pool_write_tx and xsk_pool_write_rxtx.

Interesting point.

I benchmarked the layout you suggested and the current one with
virtio_net and mlnx. I observed nearly 4.3% drop between them with
virtio_net, 2.3% drop with mlnx. The current layout outperforms the
non aligned version. The main reason is that the current patch
isolates different writer groups of fields.

Thanks,
Jason
