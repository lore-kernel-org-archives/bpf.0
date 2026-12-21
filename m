Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797825009;
	b=x3JwtXGGTQgBOEGemwbzWH7gQSDxvyxwft3X2hxyRBfNlZXXhxLKW6RKG1nvHbcm9nqz
	 6MjVCmlw9H/Wd0mww6OT74BFqTSd557PGu4KC8ziSiEpbcLwatDzzMASAWdCHINw5l2D0
	 v4ABePsWWjjvtJqZGfg0U4p56ZFxkdgTolRmEstzGmHbgADRAcjIhzf+Alf5RFBzpE0zq
	 8kJOdczuLAPXnNdg7ASkavu9JuCcz4Qk4zi4MRnrGsgYSNeTL2Nl0tHw3Rmy0DmWJ19IE
	 lsbag6zfoabdnK3/oE3lSxzBu014BHr7tpldon1BtVHs1NOB4iBoYMpNTaJoONBIyqw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797825009;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=KGUsL9IJBj8VMEkmAVNQ3VdvR3JxLVvFrayMYk1INfA=;
	b=yXCgsD0lXLH/QlnIfjplA+7A0shrNzI14ZKrfCZO1TH51czGnukOXRiVnnK1auk3DFik
	 cTH9tYD/neRnqCBCx9b4xysCS0RgbdYo6hnUeIBrII1mcOCk8v02D/q2oRZwfLjYmg5sG
	 C7GQlGYFztRX97+AfhxbG5QNAdSzSywe9JCme2ckfFg2ADN4KF33oA4husMNFohg6rXZS
	 5YzXYxym1DQ39f0folXje+j19FKg4G1+Gr0poiB7eWmNQ+220rl5u31gVuZV1eRjYxOEZ
	 cbdGkqaqYc99RTh9GUB9uScLA9WbS+zjYracunPcthzPWykrTNYUfj5kHro7D1zbT6Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dUK9wIKR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.54
Received: from mail-oo1-f54.google.com (mail-oo1-f54.google.com [209.85.161.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D14E606A31A
	for <bpf@vger.kernel.org>; Mon, 21 Dec 2026 03:50:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D14E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dUK9wIKR
Received: by mail-oo1-f54.google.com with SMTP id 006d021491bc7-720bbdbdbd2so1515260eaf.0
        for <bpf@vger.kernel.org>; Sun, 20 Dec 2026 19:50:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797825007; cv=none;
        d=google.com; s=arc-20260327;
        b=jEgtI8fCXiFs/6cnW3CCcm0lArF1ZyPIT8dq8KuN+DVBm/hcJ+EWBT0b1egDFW/AlV
         uMxEGPlL0mUuZ2jHEuAjdrAIxR/aOuxBeV1dTs1nqnmwtOqAOmDCyfVLRash63wpQi7b
         Z4eI/83gJDqwx1AFXkyoKowtIf5OWUVpjvU500Y+MCMn7WpIAnCNCgyjbJOhrl2mp/ZS
         udMOSXORnXTLzMUNARAGTL4OKJSVB1+wWa8vOHXneMnKFiOoFtf/qUzGL0JncyEkMWfR
         fWAtp1G9vrd4Yh9BnyO7bxgGbLWfBXJtX0CA45JhiYp6IBU0vy9WKS9opWSSqwZDbnGV
         pBAQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=KGUsL9IJBj8VMEkmAVNQ3VdvR3JxLVvFrayMYk1INfA=;
        fh=3B+ELwqEAXhLOX5TCZdyYBH8Wo3c1XwzkVCxuqn5KoQ=;
        b=GbjhZnd3qiqR9gktdKbR5dvOyd0IBAqsBZtKeeS8sGBps3AuYkvv9VTRr9kANx27Ht
         pVxypcV0E/umXs5vZ77PTF0kddccDw59SX8IMxp3GWYdAhbFTzGvP1sGxDkcxVTkOUGx
         FYcYWG2MHzTc1DvvtZcQV9ItchkB8BZ5EWC+g7rqa9SQFjeJUXBHm0FtiwiyBlAQlVDV
         MAOq9sqNSY9hd4BnudmmM3A7H/1YtiIHAGg7meeIJypJ6JJ743caKrgtR3GM34OGoA1k
         9wSudUkJoggVOQa/vARyL+d3bThSVALcHwdVMN2WxTrs4vo+gpclSyFbxJ40vV1hZedD
         G7bA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797825007; x=1798429807; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KGUsL9IJBj8VMEkmAVNQ3VdvR3JxLVvFrayMYk1INfA=;
        b=dUK9wIKRNwoLvsj8L/+ZXYniaEIokiyLmAdeiZvKOx+HiJSKynFXGjiCWjRFAmOc+F
         ErhNisqUdGeKZyQdn1ZqL89xNrSTftSJBeyjVdcvWgRs4wDJ2g6PEBX9Uubm4X9Y1Nnc
         p2qST7+GKz/LgKgJTKKSiYEo3xzlcDYwS7gi//Jgpo/HZguGDztgKH+c4aIkveiW3S/D
         DvEm9fmU6GyVIZMMQTLYziPMX3xq/XkcPYPaXgi2IbZwdQdeT9E9vUAP1fHAWWiOgDlJ
         3qChyDKESt6xy8QifbYEFKH628N51oNj0I+XOPIH3pB4EbI2Ihjqr7eF4pkY7gSfA6Sb
         wdSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797825007; x=1798429807;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KGUsL9IJBj8VMEkmAVNQ3VdvR3JxLVvFrayMYk1INfA=;
        b=ivEfZ+PbFEdWOH2fyPzdxIIi/s/DFmIaZr0qF6qmipc9RXjE2q9fLl9i6d3Gqsn84r
         izjt7uzqmoyhxR9aFs8qAGwyZOrU82vnFQG1beXmsQ47lkou9jwc18HGog2OwSqnvZ8w
         CxtR3AxYypwxhgKN7c5T59rxdVeQezTZMFyWaVIAx+/9nhwebl+yTSghZOzJUAOfSIK8
         AOr5uOVAcJV4oe90eMrfd9pDwzmC3e4IDjYAky3lao992ZwhLMVpf5cDU1lk9f5WBdfC
         jmvwYc0OvqwYwY5Hti2Dobpjru0Nx8XiS2TqJo047S4uDtNQDMaXajMGLIm1UbG3HkoB
         3Nnw==
X-Forwarded-Encrypted: i=1; AL+hErHicdJyV7Tpbts+3CmErhixxiJPmYpxLuzh1fxipc0SxMys0xwcEmMOY1lYSczsXhcguKc=@vger.kernel.org
X-Gm-Message-State: AB4q+uG5FeCLEImSo8ezrfJH4cUnoHpm4eSANjqwI7Bn7Uf+MRDGYiuE
	fF2m+Z+eZHxfWqCbkKrxzzk7sXazRjNEbwVmY3+Gdg/AyXGaHZZTko5G1EZJF/U7wutAs94M6y8
	ZNM0egPytWBm+Tmq8pU0bXcj9diY6PY++mlwXcEH3SQ==
X-Gm-Gg: AZFdTZea6iGBpd723ffofkdqf3QjgMY/saneUJS7npBoO5+4eWZdTcdi51PF2YljA5t
	Bar6ClwTPEcxw6ZEOiznqJpappMz9oVy5GXsjSYyc/Y9WFHKM5c7UtwAhto3F6UF3d8FpzyknXH
	ZAbBeOIJwA7dD3FYXZ2S6xDoWlR997e0D+DOymPpP8z1f1ANmvqNpr4TSJIVuLzvBuYOUNkOPgu
	MCTPcyFi4PKZ+/X9ZC7nPl57C7ZFHTNL7Nf4GDRaztShaHzGsJ871dNgKwNerfVY41YDEQssmA1
	MtDGDHaPf3qtXX0UQQtA2vhREsEqB9FApLhoRmlLxs5xlA3hMoI9KEFwAB/2iJz9N32jariYVcD
	GYLPZvslGJvMNQZXe+TfUJkP9PFHHwL2Qvj/xdihjlgaModuhId5/JK5rBTP2vCWbAzm/0YSQGK
	zvRVkY7VRPg9PIB208swiIF6jPNXOkqvDYXlU1PQumrTcwuD08oqfzEIBL3kg3fRDa15AH2DmBM
	w3hhRena9b63JatiVXlMw==
X-Received: by 2002:a05:6820:7142:b0:6c0:7620:fccf with SMTP id
 006d021491bc7-72ee85cd459mr3523564eaf.57.1797825007061; Sun, 20 Dec 2026
 19:50:07 -0800 (PST)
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
 <20261218021645.7963-6-kerneljasonxing@gmail.com> <5d0bfb45-b55f-4bc0-a2c2-85332f471abd@redhat.com>
In-Reply-To: <5d0bfb45-b55f-4bc0-a2c2-85332f471abd@redhat.com>
From: Jason Xing <kerneljasonxing@gmail.com>
Date: Mon, 21 Dec 2026 11:49:30 +0800
X-Gm-Features: Aa3M54rg-CS8UA5KyOYTEwAk1oQ-CTZ4aBuAYk_8jFzF1f9PtH9qI5W1qSBZMXU
Message-ID: <CAL+tcoA96_yRYcEg5wkBwawESRos1MeP7H3sHw=38DXOkG5ffw@mail.gmail.com>
Subject: Re: [PATCH net-next v3 5/8] xsk: group the Rx read-mostly members of xsk_buff_pool
To: Paolo Abeni <pabeni@redhat.com>
Cc: willemb@google.com, magnus.karlsson@intel.com, 
	maciej.fijalkowski@intel.com, sdf@fomichev.me, bjorn@kernel.org, 
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, horms@kernel.org, 
	netdev@vger.kernel.org, bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 20, 2026 at 5:31=E2=80=AFPM Paolo Abeni <pabeni@redhat.com> wro=
te:
>
> On 12/18/26 03:16, Jason Xing wrote:
> > Collect the members that only the Rx path reads into a xsk_pool_read_rx
> > group:
> >
> >    - fq, heads, chunk_mask and chunk_shift are read by xp_alloc() and
> >      xp_alloc_batch() for every buffer handed to the driver, chunk_mask
> >      through xp_aligned_extract_addr(),
> >    - headroom is read by the same allocation path, by xp_get_handle()
> >      for every received buffer and by __xsk_pool_get_rx_frame_size()
> >      in xsk_rcv_check(),
> >    - frame_len is read by xp_dma_sync_for_cpu() and
> >      xp_dma_sync_for_device().
> >
> > All of them are set up by xp_create_and_assign_umem() or
> > xp_assign_dev() on bind and never written afterwards.
> >
> > Signed-off-by: Jason Xing <kerneljasonxing@gmail.com>
> > Acked-by: Magnus Karlsson <magnus.karlsson@intel.com>
> > Reviewed-by: Bj=C3=B6rn T=C3=B6pel <bjorn@kernel.org>
> > ---
> >   include/net/xsk_buff_pool.h | 17 +++++++++++------
> >   net/xdp/xsk.c               |  9 +++++++++
> >   2 files changed, 20 insertions(+), 6 deletions(-)
> >
> > diff --git a/include/net/xsk_buff_pool.h b/include/net/xsk_buff_pool.h
> > index 0c8a5b9eb89f..2d1b39203932 100644
> > --- a/include/net/xsk_buff_pool.h
> > +++ b/include/net/xsk_buff_pool.h
> > @@ -82,18 +82,23 @@ struct xsk_buff_pool {
> >       struct list_head xsk_tx_list;
> >       __cacheline_group_end(xsk_pool_read_tx);
> >
> > +     /* RX read-mostly hotpath cache lines */
> > +     __cacheline_group_begin(xsk_pool_read_rx);
> >       struct xsk_queue *fq;
> > -     /* Protects generic receive in shared and non-shared umem mode. *=
/
> > -     spinlock_t rx_lock;
> > -     struct list_head free_list;
> > -     struct list_head xskb_list;
> >       struct xdp_buff_xsk *heads;
> >       u64 chunk_mask;
> > -     u32 free_list_cnt;
> > -     u32 free_heads_cnt;
> >       u32 headroom;
> >       u32 chunk_shift;
> >       u32 frame_len;
> > +     __cacheline_group_end(xsk_pool_read_rx);
>
> Since xsk_pool_read_rx and xsk_pool_read_tx are not aligned, the more
> efficient layout should be:
>
> __cacheline_group_begin_aligned(xsk_pool_read_rx)
> __cacheline_group_begin(xsk_pool_read_rxtx)
> __cacheline_group_begin(xsk_pool_read_tx)

Thanks. Your suggestion is very spot-on. I missed this key methodology befo=
re.

But I'm going to slightly adjust the order (tx - txrx - rx) like this :
        /* --- cacheline 2 boundary (128 bytes) --- */
        /* xsk_pool_read_tx: 128..170 (42 bytes) */
        struct xsk_queue *         cq;                   /*   128     8 */
        struct xdp_desc *          tx_descs;             /*   136     8 */
        struct list_head           xsk_tx_list;          /*   144    16 */
        u32                        tx_descs_nentries;    /*   160     4 */
        u32                        xdp_zc_max_segs;      /*   164     4 */
        u8                         tx_metadata_len;      /*   168     1 */
        bool                       tx_sw_csum;           /*   169     1 */
        /* xsk_pool_read_txrx: 170..216 (46 bytes, crosses CL2/CL3) */
        bool                       unaligned;            /*   170     1 */
        bool                       uses_need_wakeup;     /*   171     1 */
        u32                        chunk_size;           /*   172     4 */
        void *                     addrs;                /*   176     8 */
        u64                        addrs_cnt;            /*   184     8 */
        /* --- cacheline 3 boundary (192 bytes) --- */
        struct device *            dev;                  /*   192     8 */
        dma_addr_t *               dma_pages;            /*   200     8 */
        struct xdp_umem *          umem;                 /*   208     8 */
        /* xsk_pool_read_rx: 216..252 (36 bytes) */
        struct xsk_queue *         fq;                   /*   216     8 */
        struct xdp_buff_xsk *      heads;                /*   224     8 */
        u64                        chunk_mask;           /*   232     8 */
        u32                        headroom;             /*   240     4 */
        u32                        chunk_shift;          /*   244     4 */
        u32                        frame_len;            /*   248     4 */
        /* XXX 4 bytes hole, try to pack */

>
> Also it could be possibly useful to add an xsk_buff_pool file under
> Documentation/networking/net_cachelines/, possibly LLMs could more
> easily/strongly validated the assumptions.

Sure, will add this as a separate patch in the series.

Thanks,
Jason

>
> /P
