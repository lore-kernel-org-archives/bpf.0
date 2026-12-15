Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797305960;
	b=YtNl/DnEXpqaOs/DtaXJCrn2tQAMPJd+//aZKL6Lav/cApaSxwhVsf2tBAxRqG48tqAP
	 hO71QfZC4M95iWfcIM0JP4L90I2NvbI/QrbsM1tjhL3yBhK8BB3s/VQMI3aROfokhKjB/
	 v0Kgs7nk5nxAMTOhGPzT+J9fYdu40o1Jf4JPs+68re9+Vt/AZ8uR2i4Ldl46MWoNsPzui
	 5YBjXD/OQjIBdFGWh5Xvp3OoHAaCnSoPGvGWso3mnEO9JrDZ7GjzJigbSKsvG7p/U6lcO
	 ppc09Z0GDhc+zDNo6oVL1YaeklNrDlQ2/fPvVhb/NX1vG1QjjCDZ/nvNRmAk3I8eXCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797305960;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=ePk6FqlLpsjiQRhkxoYAAUZd+AJz4DPg/iSEkvM3Hnw=;
	b=vrPlJTiGfoEcIZw9I1G7cWslhwRj+UpL1g8srHVOGY6Lpi+dmJP9qmTUhNcgDFY3B6Zj
	 Fd+bHQn/UFe7X+MUt52nBHo6w30i4WCJ6qnnweZ4k3Z1LASHKh8uDMEXSxANIaMdC8oh7
	 jGxmgI8eQ95/E0ijdfi0U5rBKdlezJ7pCuScrMCuacXxVhdfnuCnavDDYcRhFSkmYDYal
	 EveNdtmaBqr79RoiLGDlhkTpLF9e6mLk0My2a1knVTWfajv86BgnBtHnqvzFQLSXZZpCT
	 /cxUpGDz2DxPlNB9j7bgjk+2428aia16FUxirICjxHV57phO4/ks7C+SbJezwRKAkjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=dAd+XMG6;
	arc=none smtp.remote-ip=209.85.222.199
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3233606A31F
	for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 03:39:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3233606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=dAd+XMG6
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-93f2373e9b4so43875385a.1
        for <bpf@vger.kernel.org>; Mon, 14 Dec 2026 19:39:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797305959; x=1797910759; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ePk6FqlLpsjiQRhkxoYAAUZd+AJz4DPg/iSEkvM3Hnw=;
        b=dAd+XMG6bo3j94BMhMddVK2gTEWMfWytzbYehE+apC+LhbaJ1SDFhzJxhdVFW+CK05
         +BcFwPLsHu7OBSsVaG8XMop3Cj9naYWmMGimh9Ka/BBE5XiSUs/2/dDZ8UoCi/a4Y4Ld
         crXJ/Uz0OAI3+zt844XQXI2Ka7ULlTzodquzTQjIpgIxUqZwRhwEVz+K/YkFqpLh5pVJ
         eOgLN85oP5ODRPWFT474qilemjSI+3JiKphym36g1w1WBO7FIzOArZobcNafasAcv4wH
         R+zj6nq1s4Ere3JpAb50fbsa/dEG+o41Dz0/wQ/m2r1Nu8H3z/k7f4doi+K+ybUtaFBv
         882w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797305959; x=1797910759;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ePk6FqlLpsjiQRhkxoYAAUZd+AJz4DPg/iSEkvM3Hnw=;
        b=kgbRINy65E9lzWaAOPDRCkH7CHvOsoI2jGNb5WGz9680tNakKrwbBoKkXXaZHvHGJm
         wcxk87Hto+9kP4hkoM3xH0vGRbcCTzfwB5CRaMCCiuVdgsV2NLQI7Skq8kO55JIae0Vk
         ZPCBbkf0eJ0Iwr3Xv64PdNRtc8jUowqvIhc6BSP0/IxeLFLfyRYE9oGcJ1wU2zENIwlT
         XzDB5ZfyQs7VUe4hR0OcS6oh87e5xO3+cRrdc4gxIw92wkVZEK+0hSBwGVXPwz3HkAiW
         6ZLGM15oyOyAwUOTSPCbxS2kFhsJJVoz4ot+q0W1XHRsS1QZDK0C4S2TZo8hBL+iYLTP
         5apw==
X-Forwarded-Encrypted: i=1; AL+hErGPN4zfz8LFPFubqSdUuEC66mA4qTBrXuUGbXU22Sfy8R7udSB7JNf9ZEj2VXzIyLkPOeE=@vger.kernel.org
X-Gm-Message-State: APuU4Z+SesociC/XSJNQCU5DLcXCyR9+pplwjuCgEP/6ksPTnHuBOOiO
	53sAKPLUn0pC67nKgrbdhsckzMYhoF99wrzM+/kxw0OpoEitEfYUeqCYmmD8woDzvFN2BjpoVK5
	DBVCh8oJvcw==
X-Received: from qkpa26.prod.google.com ([2002:a05:620a:439a:b0:947:ae26:eb63])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:620a:40c6:b0:94c:96be:5ae7
 with SMTP id af79cd13be357-94c96be5b5emr883335185a.15.1797305958674; Mon, 14
 Dec 2026 19:39:18 -0800 (PST)
Date: Mon, 14 Dec 2026 22:39:18 -0500
In-Reply-To: <179694478159.3148.15097576649671764579@kernel.org>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <MA0PR01MB9217C91E66D2496FAF4A922BFD572@MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM>
 <179694478159.3148.15097576649671764579@kernel.org>
Message-ID: <willemb.150920da0d3@google.com>
Subject: Re: [PATCH net v3 2/2] net: stmmac: retry a failed RX refill from a timer
From: Willem de Bruijn <willemb@google.com>
To: netdev-bot+sashiko@kernel.org, Anandu.Padinhare@electrifex.com
Cc: maxime.chevallier@bootlin.com, andrew+netdev@lunn.ch, davem@davemloft.net, 
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	netdev@vger.kernel.org, mcoquelin.stm32@gmail.com, 
	alexandre.torgue@foss.st.com, ast@kernel.org, daniel@iogearbox.net, 
	hawk@kernel.org, john.fastabend@gmail.com, sdf@fomichev.me, 
	linux-stm32@st-md-mailman.stormreply.com, 
	linux-arm-kernel@lists.infradead.org, bpf@vger.kernel.org, 
	rmk+kernel@armlinux.org.uk, cfsworks@gmail.com, nb@tipi-net.de, 
	david.wu@rock-chips.com, lorenzo@kernel.org, contact@c127.dev, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

netdev-bot+sashiko@ wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issue(s) to consider.
>=20
> Critical: 0 =C2=B7 High: 0 =C2=B7 Medium: 1 =C2=B7 Low: 1
>=20
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>=20
> - [Medium] net: stmmac: stmmac_rx_refill_timer() leaves RX DMA IRQ
>   unmasked
> - [Low] Stable backport dependency not recorded.
>=20
> --
>=20
> net: stmmac: retry a failed RX refill from a timer
>=20
> When a poll leaves at most STMMAC_RX_REFILL_THRESH slots with the DMA,
> this patch arms a per-channel timer that schedules RX NAPI about 10 ms
> later, so a page_pool refill that failed gets retried without an RX
> interrupt. It also moves the dirty_rx check in stmmac_rx() so it runs
> before the descriptor status is read. When the refill then succeeds,
> stmmac_rx() returns the full budget so NAPI polls again.
>=20
> Link: https://lore.kernel.org/netdev/20260331195927.3353cc6d@kernel.org/
> Link: https://lore.kernel.org/netdev/20260402174049.0ac088cc@kernel.org/
>=20
> > diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/driver=
s/net/ethernet/stmicro/stmmac/stmmac_main.c
> > index 15c6fb5319650..b9fa2d65dc062 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> > +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
>=20
> [ ... ]
>=20
> > @@ -284,6 +315,10 @@ static void __stmmac_disable_all_queues(struct stm=
mac_priv *priv)
> >  		if (queue < tx_queues_cnt)
> >  			napi_disable(&ch->tx_napi);
> >  	}
> > +
> > +	/* With NAPI disabled no poll can re-arm the refill timers */
> > +	for (queue =3D 0; queue < rx_queues_cnt; queue++)
> > +		timer_delete_sync(&priv->channel[queue].rx_refill_timer);
> >  }
>=20
> [Severity: Low]
> Should the applied commit message record the stable dependency on the
> previous patch in the series?
>=20
> stmmac_setup_tc_block_cb() calls __stmmac_disable_all_queues(), so a
> cls_u32 or flower offload change now cancels a pending refill timer. Afte=
r
> that, only the poll loop added by "net: stmmac: poll RX after the tc bloc=
k
> callback re-enables NAPI" can re-arm it:
>=20
> stmmac_setup_tc_block_cb() {
>     __stmmac_disable_all_queues(priv);
>     ...
>     stmmac_enable_all_queues(priv);
>     ...
>     local_bh_disable();
>     for (queue =3D 0; queue < priv->plat->rx_queues_to_use; queue++) {
>         ...
>             napi_schedule(&ch->rx_napi);
>     }
>     local_bh_enable();
> }
>=20
> Suppose a stable tree takes this patch without that one. A tc change
> during memory pressure would then cancel the retry with nothing to re-arm
> it. RX could stay stalled, which is the failure the commit message says
> this patch fixes.
>=20
> The applied message has a bare Cc: stable and a Fixes: tag for the initia=
l
> driver commit. The only mention of the other patch is this sentence:
>=20
>     With this patch and the previous one, receive came back by
>     itself in every run
>=20
> The explicit dependency is only in the v3 changelog below the --- line,
> and that changelog is dropped when the patch is applied. Could a
> prerequisite note be added to the Cc: stable line, as described in
> Documentation/process/stable-kernel-rules.rst?
>=20
> There is a similar question for stmmac_rx(). The at_dirty change reworks
> the dirty_rx check added by 0bb05e6adfa9 ("net: stmmac: Prevent NULL dere=
f
> when RX memory exhausted"). It also fixes the missed-frame behaviour that
> commit introduced. Should 0bb05e6adfa9 also be named, either in a Fixes:
> tag or as a stable prerequisite?
>=20
> [ ... ]
>=20
> > @@ -263,6 +265,35 @@ static void stmmac_verify_args(void)
> >  		pr_warn("stmmac: module parameter 'flow_ctrl' is obsolete - please r=
emove from your module configuration\n");
> >  }
> > =20
> > +/* The RX DMA suspends once it has used all its buffers, and not every=
 core
> > + * raises an interrupt that schedules RX NAPI when that happens, so a =
refill
> > + * that failed for lack of memory might never be retried. Retry it fro=
m a
> > + * timer when few slots are left with the DMA.
> > + */
> > +static bool stmmac_rx_refill_needed(struct stmmac_priv *priv, u32 queu=
e)
> > +{
> > +	struct stmmac_rx_queue *rx_q =3D &priv->dma_conf.rx_queue[queue];
> > +
> > +	return CIRC_SPACE(rx_q->cur_rx, rx_q->dirty_rx,
> > +			  priv->dma_conf.dma_rx_size) < STMMAC_RX_REFILL_THRESH;
> > +}
> > +
> > +static void stmmac_rx_refill_timer_arm(struct stmmac_channel *ch)
> > +{
> > +	unsigned long expires =3D jiffies +
> > +				msecs_to_jiffies(STMMAC_RX_REFILL_RETRY_MS);
> > +
> > +	if (!timer_pending(&ch->rx_refill_timer))
> > +		mod_timer(&ch->rx_refill_timer, expires);
> > +}
> > +
> > +static void stmmac_rx_refill_timer(struct timer_list *t)
> > +{
> > +	struct stmmac_channel *ch =3D timer_container_of(ch, t, rx_refill_tim=
er);
> > +
> > +	napi_schedule(&ch->rx_napi);
> > +}
> > +
> >  static void __stmmac_disable_all_queues(struct stmmac_priv *priv)
> >  {
> >  	u8 rx_queues_cnt =3D priv->plat->rx_queues_to_use;
>=20
> [Severity: Medium]
> Does stmmac_rx_refill_timer() need to mask the RX DMA interrupt before
> it schedules NAPI?
>=20
> stmmac_napi_poll_rx() arms rx_refill_timer, then usually completes NAPI
> and calls stmmac_enable_dma_irq() for the channel, so the RX interrupt
> is unmasked by the time the timer fires. The callback then calls
> napi_schedule() directly and leaves it unmasked. The two existing
> places that schedule NAPI for a channel, stmmac_napi_check() and the
> sibling stmmac_tx_timer(), mask the channel interrupt first:
>=20
>     if (likely(napi_schedule_prep(napi))) {
>         unsigned long flags;
>=20
>         spin_lock_irqsave(&ch->lock, flags);
>         stmmac_disable_dma_irq(priv, priv->ioaddr, ch->index, 0, 1);
>         spin_unlock_irqrestore(&ch->lock, flags);
>         __napi_schedule(napi);
>     }
>=20
> With the interrupt left unmasked, the poll started by the timer runs
> with RX interrupts live. If the refill now succeeds, stmmac_rx_refill()
> restarts the RX DMA, and if the poll stopped at dirty_rx, stmmac_rx()
> returns limit so NAPI stays scheduled. Each RX interrupt that arrives
> meanwhile goes through stmmac_napi_check(), where napi_schedule_prep()
> fails because NAPIF_STATE_SCHED is already set. That sets
> NAPIF_STATE_MISSED and skips stmmac_disable_dma_irq(), so the mask is
> never applied. When a poll finally completes under budget,
> napi_complete_done() sees MISSED and reschedules, so the interrupt
> stays unmasked across polls for as long as frames keep arriving.
>=20
> On cores without RIWT (use_riwt =3D=3D 0), stmmac_rx_need_ic() sets IC on
> every descriptor, so this is one hard interrupt per frame while NAPI
> is already polling, which is the load NAPI masking exists to avoid.
> It is not a stall, and it clears once traffic pauses long enough for a
> poll to finish with no interrupt in between. But it lands in exactly
> the recovery path this patch adds, under memory pressure with a burst
> of traffic waiting.
>=20
> Could the callback follow stmmac_tx_timer() instead, using
> napi_schedule_prep(), then stmmac_disable_dma_irq(priv, priv->ioaddr,
> ch->index, 1, 0) under ch->lock, then __napi_schedule()? That looks
> safe against teardown too. napi_disable() leaves NAPIF_STATE_SCHED set
> before timer_delete_sync() runs, so napi_schedule_prep() would fail
> without touching the DMA registers.
>=20
> --=20
> Sashiko AI review =C2=B7 https://netdev-ai.bots.linux.dev/sashiko/#/patch=
set/MA0PR01MB9217FBE758C5792E5F413750FD572%40MA0PR01MB9217.INDPRD01.PROD.OU=
TLOOK.COM

Please address the Sashiko findings in v4: in patch 1/2, extend the
catch-up loop to cover non-ZC tx_napi queues up to max(rx, tx) queues
(and consider guarding the NAPI disable/enable/schedule sequence on
netif_running()), and in both patch 1/2 and patch 2/2's
stmmac_rx_refill_timer(), mask the channel DMA IRQ under ch->lock after
napi_schedule_prep() before __napi_schedule() (matching
stmmac_tx_timer()). Since we are at v7.4-rc6 and these are long-standing
issues, please also target net-next for v4.

