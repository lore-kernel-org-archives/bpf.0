Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796957672;
	b=jPle2IlojPcK4a61Yqf/9mtJA4RosGgC5XWNJtyLCqrP8QlshYnCM9We4Mo3kDWg7hGy
	 JJdPrw8Ko2jcZ/Jow4PNiaLcmPfhZUSGdYj80y06RIbkl+iuDJ1jBz0mUxVqcyJT6zS+j
	 sP/u3o8om5SjQZ4sqSiUP1dQEvES0K0x1Ev36ZwBR3SkioF19KKoqsrHEPUJuoPox5drc
	 kZiQ/ddfaOKMBxZV+XDhHtNOrsK3vF79T9PcYCVqtRJfsEcZ46tnWxstP4Gz4wJsAU9Ti
	 2hfBVC5/DtYwBQKZ49XvgITCPnvQDdKtyaZ+XEV0x1yU+LgrNGyaY46aiFrRrds4UCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796957672;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=B1dNwUvfYcqOJVvN3ZkEqU7YQcOnpW5DVldU2pQIN50=;
	b=K1ZnXz8Cn+3ZbZT1oijlHA1l40TpvoMsxmiTBjUqlg7OgXhdILcDf/rDB6e04cTcxcm0
	 9BZ4zYdP88cgbgZaWTYfZ3idpxwzY63mmdaGUfD1ICatONb+R8zXTTZSQ21tyEuDZpI78
	 dhFDAd+jUWc/nSmqz0kQM7sExJd8EqZGtroC1ZkFP77dYX0V8qT6NAjiSE+dcd7ftFIfx
	 GTTWEMldYkB8G12IfZ6VBqwver9r/CG/1suHfWyUpBAPBlTzeIXTtAEAx0034jtHoe1Ho
	 nLmSKsLQi1StchpI7WqaVUpOGfAjipUFNIJDN/Se+RopsHEpQ1GdQrxX9LjnZaFO2Dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=eefoT8I7;
	arc=none smtp.remote-ip=209.85.222.198
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC8D4606A329
	for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 02:54:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC8D4606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=eefoT8I7
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-949b0d322fbso74698485a.3
        for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 18:54:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796957671; x=1797562471; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=B1dNwUvfYcqOJVvN3ZkEqU7YQcOnpW5DVldU2pQIN50=;
        b=eefoT8I7S3djPzO9oxzdPMGm9ONXTwpsD5znISK8X0JH1Aps4oZOTg3EhBURyq6f6M
         hvezg4vkRptAG0q5bB1DPd6CeenXeUSIRdzUw6VpdlsoxLu+k2lY9jS4INDiQwikpYa3
         yltOJ0hZKCcj7l3IiwAiLLtv0qFvbTY0dBkFm3G20+614hkq4i857rGvWn7hGnztKQi4
         juHUQ6K7OtgMTEFQE98wJ8PXY7348rrhD62sk7ay3XXW3O90NSPRqDWRkd+h2moQIZ3H
         s++CcpvXhtG/NVVxgD9+/hwOUIcgHTUiPKNGDbYhGlC+C6VkbjQqwCiSU1zWiBJUSP9Y
         TVZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796957671; x=1797562471;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=B1dNwUvfYcqOJVvN3ZkEqU7YQcOnpW5DVldU2pQIN50=;
        b=JOYi9sxi5NccUzA75+wEy7p/A3wwg4MhuqcIk+elbt3Iz0SKwBeazaCOtCsrrvJZZ5
         phvaidQQ74elYkHUUBbs45n2jCnNhk5iHfu8w3N3K1rSQVro0S7XKvgklKJKxD+mrXhg
         gjRZw7VB0VKUIH/qa2VzCOeuf9aD0qS5K23lh1L1KWFqmZvP4B4kN6qOU7iXpIXHMFDF
         NBg/A2ueoA/EZ/Pa+yFBoqW4R2ShsgZcDrnx4nIvnrys/x8i6PyHAerSs38f5fl0RREH
         d4b2NarQm47tzFAt3lumybT2x8Q1KzhO/Ms3AnGsiWRq3xgmSqfdE6mqJlrhwEF9jPKo
         ASMA==
X-Forwarded-Encrypted: i=1; AL+hErHYOCDIcG+PftvWc86v7x3SjiyqGhpc6Wi2+D0Phd8H5PvDZnqmmR4u/ZBDWlCGfhtl1XM=@vger.kernel.org
X-Gm-Message-State: APuU4Z8R9lND0+p9eBhGeGcCk38AoTI7GzPIwATyVmcH7G63ujwzSE/k
	x6Lo9WdYmUWt4rvqPI32VIbZAQtKOAmIwfSOhqJNk3Cc47iVTHS+TSSnpJrwWkugzN98pQreHBG
	sxjqBDe1uQg==
X-Received: from qvwl2.prod.google.com ([2002:ad4:4bc2:0:b0:923:b353:e8f5])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:620a:2987:b0:949:75f1:e5fe
 with SMTP id af79cd13be357-94ae6f0c192mr168198785a.73.1796957670547; Thu, 10
 Dec 2026 18:54:30 -0800 (PST)
Date: Thu, 10 Dec 2026 21:54:29 -0500
In-Reply-To: <axRasA7KMW4sZXZ2@lore-desk>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261204-stmmac-rx-mb-v14-5-5506796fd39e@oss.qualcomm.com>
 <179646788378.3146.10539328034123068463@kernel.org> <axRasA7KMW4sZXZ2@lore-desk>
Message-ID: <willemb.2f46da59961e7@google.com>
Subject: Re: [PATCH net-next v14 5/5] net: stmmac: rework stmmac_rx to support
 XDP rx multi-buff
From: Willem de Bruijn <willemb@google.com>
To: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>, netdev-bot+sashiko@kernel.org
Cc: maxime.chevallier@bootlin.com, andrew+netdev@lunn.ch, davem@davemloft.net, 
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	mcoquelin.stm32@gmail.com, alexandre.torgue@foss.st.com, ast@kernel.org, 
	daniel@iogearbox.net, hawk@kernel.org, john.fastabend@gmail.com, 
	sdf@fomichev.me, Jose.Abreu@synopsys.com, boon.leong.ong@intel.com, 
	horms@kernel.org, andrii@kernel.org, eddyz87@gmail.com, memxor@gmail.com, 
	martin.lau@linux.dev, song@kernel.org, yonghong.song@linux.dev, 
	jolsa@kernel.org, emil@etsalapatis.com, ihor.solodrai@linux.dev, 
	matthew.gerlach@altera.com, boon.khai.ng@altera.com, linux@armlinux.org.uk, 
	willemb@google.com, netdev@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, bpf@vger.kernel.org, nb@tipi-net.de
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

Lorenzo Bianconi wrote:
> > Thank you for your contribution! Sashiko AI review found 2 potential
> > issue(s) to consider.
> >=20
> > Critical: 0 =C2=B7 High: 0 (1) =C2=B7 Medium: 1 =C2=B7 Low: 1
> >=20
> > If you believe none of the issues are legitimate, please reply to each
> > issue of Medium severity or higher and explain why the AI is wrong.
> > If any of them are legitimate and you plan to respin, please let patchw=
ork
> > know by including "pw-bot: cr" as a separate line at the end of your re=
ply
> > (one such reply per series is enough).
> >=20
> > - [Medium] TX descriptor buffer-length field overflow on XDP_TX of a
> >   tail-grown fragment.
> > - [Low] net: stmmac: stale xdp_frags_truesize after
> >   xdp_buff_shrink_tail()
> >=20
> > Pre-existing issues:
> > - [High] Concurrent lockless page_pool direct recycling from a differen=
t
> >   NAPI context.
> >=20
> > --
> >=20
> > net: stmmac: rework stmmac_rx to support XDP rx multi-buff
> >=20
> > This commit reworks stmmac_rx() to collect every descriptor of a frame
> > in an xdp_buff kept in rx_q->state, so the XDP program sees the whole
> > frame, including any fragments. Fragmented frames only go to programs
> > loaded with BPF_F_XDP_HAS_FRAGS, and the skb is built with
> > xdp_build_skb_from_buff(). The xdp_rxq is now registered with the
> > page_pool page size as frag_size, so bpf_xdp_adjust_tail() can grow
> > fragments.
> >=20
> > > diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/driv=
ers/net/ethernet/stmicro/stmmac/stmmac_main.c
> > > index c429cb9e1ccbe..0edc92d5fb306 100644
> > > --- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> > > +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> >=20
> > [ ... ]
> >=20
> > > @@ -2351,6 +2349,10 @@ static int __alloc_dma_rx_desc_resources(struc=
t stmmac_priv *priv,
> > >  		goto err_free_buf_pool;
> > >  	}
> > > =20
> > > +	rx_q->queue_index =3D queue;
> > > +	rx_q->priv_data =3D priv;
> > > +	rx_q->napi_skb_frag_size =3D PAGE_SIZE << pp_params.order;
> > > +
> > >  	if (priv->extend_desc)
> > >  		rx_q->dma_erx =3D addr;
> > >  	else
> > > @@ -2362,7 +2364,8 @@ static int __alloc_dma_rx_desc_resources(struct=
 stmmac_priv *priv,
> > >  	else
> > >  		napi_id =3D ch->rx_napi.napi_id;
> > > =20
> > > -	ret =3D xdp_rxq_info_reg(&rx_q->xdp_rxq, priv->dev, queue, napi_id)=
;
> > > +	ret =3D __xdp_rxq_info_reg(&rx_q->xdp_rxq, priv->dev, queue, napi_i=
d,
> > > +				 rx_q->napi_skb_frag_size);
> >=20
> > [Severity: Medium]
> > Registering a frag_size here turns on bpf_xdp_frags_increase_tail() for
> > this rxq. Can a frags-capable program now grow a fragment beyond what a
> > single TX descriptor can describe?
> >=20
> > stmmac_rx() attaches the buf2 payload as a fragment at offset 0:
> >=20
> >     if (!stmmac_build_xdp_frags(priv, rx_q, buf2_len,
> >                                 buf->sec_page, 0,
> >                                 dma_dir, &ctx.xdp)) {
> >=20
> > This happens on any core with buf2 capability (GMAC4/XGMAC), not only
> > with SPH. GMAC4 also sets GMAC_CONFIG_JE, so frames longer than
> > dma_buf_sz can use buf2 or several descriptors even at MTU 1500.
> >=20
> > With frag_size equal to PAGE_SIZE << order, bpf_xdp_adjust_tail() can
> > grow the last fragment to the full page_pool page. That is 16384 bytes
> > on 16K-page kernels and up to about 64K on 64K-page kernels.
> >=20
> > If the program then returns XDP_TX, stmmac_xdp_xmit_xdpf() puts each
> > fragment into one descriptor and never checks the length:
> >=20
> >     int len =3D frag ? skb_frag_size(frag) : xdpf->len;
> >     ...
> >     stmmac_prepare_tx_desc(priv, desc, !i, len, false, ...
> >=20
> > The descriptor helpers then mask the length to 14 bits:
> >=20
> > dwmac4_rd_prepare_tx_desc():
> >     p->des2 |=3D cpu_to_le32(len & TDES2_BUFFER1_SIZE_MASK);
> >=20
> > dwxgmac2_prepare_tx_desc():
> >     p->des2 |=3D cpu_to_le32(len & XGMAC_TDES2_B1L);
> >=20
> > Wouldn't a 16384-byte fragment be programmed as a 0-byte buffer, and
> > larger ones wrap modulo 16K? The descriptor would then disagree with th=
e
> > mapped length and with the total frame length in TDES3. That could put
> > truncated or malformed frames on the wire, or cause TX DMA errors.
> >=20
> > On 64K-page kernels the linear head could already hit this before this
> > patch. The fragment case is new.
> >=20
> > Should frag_size be capped, or should stmmac_xdp_xmit_xdpf() reject
> > buffers over the hardware per-buffer limit?
>=20
> This issue is real, but it has not been introduced by this patch since we=
 can
> have the same issue even on the head of the xdp_buff, not just on the fra=
gment.
> I think we should fix it with a dedicated patch.

This appears to not hold with 16K pages, running GMAC4 or XGMAC (14-bit
TDES2_BUFFER1_SIZE_MASK / XGMAC_TDES2_B1L, max 16383 bytes)

(Not sure how likely such a config is with this device.)
