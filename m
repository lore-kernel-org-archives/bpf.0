Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796291154;
	b=0z43bYz4OGsogeCKRacS6sslnx/ZcDntTJ/YTBrRbsb8AlG8c3ZyXTpvjC3r/lYqFAaL
	 Sd4s5z0SNnS47m75OOHlwgbwy4qCDyCW0+N0JyAHiy+NU1S0+4RLpQlPy0+IZJfvSFXtE
	 EHm8X4aQxtZmPLA4NgVRSIG6uCbCAicqOaDt/p8qi9wiQ52FHTqQh/lzPrnkAuunhPpiH
	 2aojfEMHwlFq0v3x/ks+pjU0VF47g0CEIMqIrwlQOpOUF89RGebR8IQMBShtasIlLFogY
	 46I9Gw/lW6nkTE7EsGdpLkXNk30k1fJ3vCuxHsmQv0i1sXFOhnLNSSHoH/ydOOsFsSw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796291154;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=2g1zq2pj/4D4nzouBhwIMU/qQIvpxzjGx5KfTtjCAtA=;
	b=DoCZp8iHkbfDK/dMH8QS2jtDwYLkRvmvX1U1NGhaH6rSmeh7/On8ThLaem7IExj0J9XI
	 Bfwaa3KRgGztZgZ22MF0oCTi2AjhDKdr3Pn3VS1yx3GNV0yeUTQ8kLMnHtN/ySQ/NP2uv
	 BoT8z/GCA+HpO1kItXhIsU24+ir92B3IRPTeLseYhyjMc179N24qwfXwBTnVk6zo/ffTd
	 R2uPNtiN+5mJoffcfraH028nPBMkzIdGhaRCa/NCJR3oYhFw31/DacmIixrUbGPdpOQim
	 yP8Wh1k3roa4dcedJjEsTXI+bNqzrovklJfhGiKJNNVeL/OLfDj9xj3t/BM/h8jPEgQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LBBMrGQT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.174
Received: from mail-qt1-f174.google.com (mail-qt1-f174.google.com [209.85.160.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D156C606A322
	for <bpf@vger.kernel.org>; Thu,  3 Dec 2026 09:45:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D156C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LBBMrGQT
Received: by mail-qt1-f174.google.com with SMTP id d75a77b69052e-55b8cd4e2abso142505781cf.1
        for <bpf@vger.kernel.org>; Thu, 03 Dec 2026 01:45:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796291153; cv=none;
        d=google.com; s=arc-20260327;
        b=VO/Ul4A/lWLk6PJ9pabOKG2Au8/LsoMhUajUsHmg2CNmgIQ/tAEzcN4sG57CE/qnAl
         ZezeqqfTzJABAWOALD0+CslnnRfHhAgg8/+UwmeI+ME7FZqbe/LdnG9bJffnkspffyaa
         NhE3jTCvZUMzJXdmprefvDOgBmQdXH8yAPUyiT6AT0Q6/tt4BBLQT8xVE172wFTN5tOu
         E5l+YkA6RG/OH7ZASEa8LFxRJEDN0F5f1jxa8TIYpryjvxhM1ILLIZiqvGaDv87LibJi
         4vths5I653XVxWSm3+tmAWrzNibrHREoz2wtK+PmYidwhxIPXGWcvAXCwt0jbdSGj52r
         lc/Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=2g1zq2pj/4D4nzouBhwIMU/qQIvpxzjGx5KfTtjCAtA=;
        fh=8dpo2eUdQdbh/ErsgAxCH8XlDgSWXufVgm0Ro5cZUdM=;
        b=D2VLdaySpNXF2H7gAKd0M/FI9jWnyO1zxM1CQ9Mths7yTYb8ChHngXqPd9gBxC8Bxg
         6Rz7OGWtzl6Ge9F2vTXXBzMFYzfHkwz+W8b8epkfVoumlzdRzTrtU54Bp13Wseog+slG
         3K4j2TqrscSYTRXPrAT9nupDvRRcqGxMdSGE73+6wU0zqpmsVgvviLHR3y5wWa4NZSbo
         IZWxjBI/rJ2EL/cOEP81JY0rXtlhysUbGqsuf4oup23b5h8QjXfbrISZdgVochvV+7tx
         ZHYCgHikfoa2Wg97lA1LV/XBUqOptP2k16ixy94AXSRKE3XfGe4VbQy2ZqtdDF0wGl3O
         CU/w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796291153; x=1796895953; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2g1zq2pj/4D4nzouBhwIMU/qQIvpxzjGx5KfTtjCAtA=;
        b=LBBMrGQTlo+H7NO1/tZ7trVIXwax9iVaDoh1dMDZmHV3x5AvVS185o1cXsThndnid0
         e//7qxrN6iL29odbz/U5ypkUuT2Zhm6RtYB0YqNq9Iebgi+R53J/Lh6AQG2rDQL8Ea9u
         hf17HuqToN6/pz0p+fU9Hez9bL3XB/V50wTvZ9t0kXCuSUKRv/6zYYRjxfT5zde0QB8y
         ok5z2APcIkcYj2ztjC0FMLWOSDs2jBrFkh1evrJAgNsqA2/AgLs7DcIBPmuo/qduLpu7
         O/Fz0wieYeTm5Ig9kHwJKCxeuhXUAb935+lmtYSFxwigmmHP3ZXeHjuGgwbb8PjZDmWc
         iCIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796291153; x=1796895953;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2g1zq2pj/4D4nzouBhwIMU/qQIvpxzjGx5KfTtjCAtA=;
        b=L1tRjqNfnDGZDJEoMADQr5hgRjTVI78hLG+bdheuDjc5EwGgQT057Omwj1OCqpvrc3
         TsIMevPxmmOhp7x1dEYyhi3hTDejtjan0OybdcfQN/W9LjpMuyS0cOWrQqVhHRtg2Y6/
         YxMfA4yYfOUb3kpfI7azKPoWKnKK2N8B7dGEZwhfSX9JtIx8imj3DNEFOr/bXEaR4gun
         tYHR+/RjQwIqia6WKty0wFiQoyfYpjqUjmdJ0MRuivnfakrNhKJpfvU7+VeCXECYGtcF
         7XGTWBsrcez3oSnn+U0o7DOhvosqExd/XJK6A0DubpmTPxxRDKxhPJiU43KXM7GxBgwh
         n0uQ==
X-Forwarded-Encrypted: i=1; AL+hErHSp9j5JB+jf3MACJ0OlYdNoRAZZJhG+k1dfpgUYFeR49aRenOkjYKNgKFoG2qVQx6gZqg=@vger.kernel.org
X-Gm-Message-State: APuU4Z/aZf6WEW00ztl4HIwZgkfMRbKWHenyKWmSMP7thK+5Eq5aj5VF
	idWVAAhMNdrJFgSMSq1dvYBZeccwsGze7NRZr83htW72TNTinZblLT3qlhCJsqy3C1WMUvUMusN
	0jxqLu5VhVWQx5FTigTz2z+3hnDgpsqU=
X-Gm-Gg: AZFdTZeB6Zpj7BjtsiQDOaLDagkuUxSMYkLWvAZ260R9N5yt4Jtp8J3rSFnehHU4MOa
	TlZ5A7/hZo3Kw3/C+GM3VQebclMMQm5779Zk1EB5ynaMtJLB2sUYWrU7f5/FEoxu/sIPLFFl1Yd
	4sSetKllGvHl3kzL/BsBFr6UCIQnUQhdPw8/YQgFtKUzfHURUXjZeYhYJAw52jEyb4eLXzjs3Lr
	S+UBzXAt1SYOCVruLQuubvuVIiMRHBN1DaY3OuMesvNCEI/Ioh4lHHaeyqegKOmnxxz2dbzAm7b
	Tf2z9QImRXKow958/V5ZDl7tRsdMqd6FALASPetHfUpjvMeibBg6ISvrEOa8/GgBZcAjXKx0tBm
	/TS/Figq+ILv7jcONuhJ84gcRmk+uQJasFq6lzyUo6Rpn7lVuh3zCQs49eQ==
X-Received: by 2002:a05:622a:410b:b0:535:157b:ea22 with SMTP id
 d75a77b69052e-55d76ac5e33mr745111681cf.40.1796291152805; Thu, 03 Dec 2026
 01:45:52 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201091256.3000677-1-zxyan0222@gmail.com> <179628935561.3146.10251855086500360375@kernel.org>
In-Reply-To: <179628935561.3146.10251855086500360375@kernel.org>
From: zhu xin <zxyan0222@gmail.com>
Date: Thu, 3 Dec 2026 17:45:41 +0800
X-Gm-Features: Aa3M54r8u6G-kQmkJtVfDzoOQpZ9jA1LCTsE387cNtID0tL8LCiHG8UbWAWeN5A
Message-ID: <CAP7veT+axfduatj=4VHHNeeGbB=iJ+CL1i4fnJ0UTpkgWPt4KA@mail.gmail.com>
Subject: Re: [PATCH net] net: stmmac: remove STMMAC_DOWN
To: netdev-bot+sashiko@kernel.org
Cc: maxime.chevallier@bootlin.com, davem@davemloft.net, edumazet@kernel.org, 
	kuba@kernel.org, pabeni@redhat.com, netdev@vger.kernel.org, 
	andrew+netdev@lunn.ch, Jose.Abreu@synopsys.com, mcoquelin.stm32@gmail.com, 
	alexandre.torgue@foss.st.com, bigeasy@linutronix.de, clrkwllms@kernel.org, 
	rostedt@goodmis.org, ast@kernel.org, daniel@iogearbox.net, hawk@kernel.org, 
	john.fastabend@gmail.com, sdf@fomichev.me, 
	linux-stm32@st-md-mailman.stormreply.com, 
	linux-arm-kernel@lists.infradead.org, linux-rt-devel@lists.linux.dev, 
	bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

On Thu, Dec 3, 2026 at 5:15=E2=80=AFPM <netdev-bot+sashiko@kernel.org> wrot=
e:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue(s) to consider.
>
> Critical: 0 =C2=B7 High: 0 (1) =C2=B7 Medium: 1 =C2=B7 Low: 0
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>
> - [Medium] A fatal error raised during the reset window can now be
>   consumed and its reset request silently dropped.

This is a known trade-off of removing STMMAC_DOWN.  For a persistent
fault, the next error re-asserts the status and re-queues the service
task, so the device recovers; only a single fault landing exactly in the
narrow request_irq()..clear_bit(STMMAC_SERVICE_SCHED) window would strand
the request, leaving the device down (not a panic) until a link event or
an down/up.

The alternative fixes make it worse: re-checking STMMAC_RESET_REQUESTED
and re-queuing the work (or clearing STMMAC_SERVICE_SCHED before the
reset) turns a persistent fault into back-to-back dev_close()/dev_open()
cycles that hold rtnl_lock across synchronize_net() almost continuously.
The dropped-request window above is a much smaller cost than that.

>
> Pre-existing issues:
> - [High] This problem wasn't introduced by this patch, but it can cause a
>   hang or use-after-free on driver removal.

Since it's orthogonal to the interrupt-storm fix here, I'd rather address
it in a separate patch than fold it into this one.

Thanks,
Zxyan

>
> --
>
> net: stmmac: remove STMMAC_DOWN
>
> This patch removes the STMMAC_DOWN state bit. That bit was only ever set
> inside stmmac_reset_subtask(), around dev_close()/dev_open(). The interru=
pt
> handlers no longer return early during the reset window, and
> stmmac_xdp_xmit() and stmmac_xsk_wakeup() test STMMAC_RESETING instead.
>
> Link: https://lore.kernel.org/netdev/20240327110142.159851-1-cathy.cai@un=
isoc.com/
>
> > diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/driver=
s/net/ethernet/stmicro/stmmac/stmmac_main.c
> > index a685ce4638f61..7f7be965604e0 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> > +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> > @@ -337,8 +337,7 @@ static void stmmac_enable_all_queues(struct stmmac_=
priv *priv)
> >
> >  static void stmmac_service_event_schedule(struct stmmac_priv *priv)
> >  {
> > -     if (!test_bit(STMMAC_DOWN, &priv->state) &&
> > -         !test_and_set_bit(STMMAC_SERVICE_SCHED, &priv->state))
> > +     if (!test_and_set_bit(STMMAC_SERVICE_SCHED, &priv->state))
> >               queue_work(priv->wq, &priv->service_task);
> >  }
>
> [Severity: Medium]
> Can a reset request raised during the reset window get lost here?
>
> The commit message says stmmac_service_event_schedule() is "already
> guarded by STMMAC_SERVICE_SCHED". However, that bit stays set for the who=
le
> reset, because stmmac_service_task() clears it only after
> stmmac_reset_subtask() returns:
>
> stmmac_service_task() {
>         stmmac_reset_subtask(priv);
>         clear_bit(STMMAC_SERVICE_SCHED, &priv->state);
> }
>
> With the STMMAC_DOWN early returns gone, stmmac_interrupt(),
> stmmac_safety_interrupt() and (on GMAC4) stmmac_mac_interrupt() ->
> stmmac_dma_err_interrupt() now run normally during that window.
>
> In the dev_open() half, __stmmac_open() re-arms the safety features in
> stmmac_hw_setup(). It then calls phylink_start() and stmmac_request_irq()
> before dev_open() returns.
>
> If an uncorrectable safety error or fatal DMA error fires after the IRQs
> are requested, the handler consumes it. On XGMAC, dwxgmac3_handle_mac_err=
()
> writes the status back to clear it, and then:
>
> stmmac_safety_feat_interrupt()
>   stmmac_global_err()
>     netif_carrier_off(priv->dev);
>     set_bit(STMMAC_RESET_REQUESTED, &priv->state);
>     stmmac_service_event_schedule()
>       test_and_set_bit(STMMAC_SERVICE_SCHED) returns 1, no queue_work()
>
> stmmac_reset_subtask() already consumed STMMAC_RESET_REQUESTED with
> test_and_clear_bit() before dev_close(), and nothing checks it again
> afterwards. The hardware status has been cleared, so the IRQ doesn't fire
> again.
>
> Wouldn't this leave the MAC running after an uncorrectable fault with no
> reset pending? If phylink had already resolved link-up, carrier also stay=
s
> off. dev_watchdog() doesn't call ndo_tx_timeout while carrier is off.
> That means nothing seems to re-queue the service task until a link event
> or an admin down/up.
>
> A narrower form of this race existed before, between
> clear_bit(STMMAC_DOWN) and clear_bit(STMMAC_SERVICE_SCHED). Before this
> patch, though, the handlers did not touch latched errors during the rest
> of the reset window.
>
> Would it help to clear STMMAC_SERVICE_SCHED before calling
> stmmac_reset_subtask()? Alternatively, the service task could check
> STMMAC_RESET_REQUESTED again after clearing STMMAC_SERVICE_SCHED, and
> requeue the work if it is set.
>
> [ ... ]
>
> > @@ -7527,9 +7506,6 @@ static void stmmac_reset_subtask(struct stmmac_pr=
iv *priv)
> >  {
> >       if (!test_and_clear_bit(STMMAC_RESET_REQUESTED, &priv->state))
> >               return;
> > -     if (test_bit(STMMAC_DOWN, &priv->state))
> > -             return;
> > -
> >       netdev_err(priv->dev, "Reset adapter.\n");
> >
> >       rtnl_lock();
> > @@ -7537,10 +7513,8 @@ static void stmmac_reset_subtask(struct stmmac_p=
riv *priv)
> >       while (test_and_set_bit(STMMAC_RESETING, &priv->state))
> >               usleep_range(1000, 2000);
> >
> > -     set_bit(STMMAC_DOWN, &priv->state);
> >       dev_close(priv->dev);
> >       dev_open(priv->dev, NULL);
> > -     clear_bit(STMMAC_DOWN, &priv->state);
> >       clear_bit(STMMAC_RESETING, &priv->state);
> >       rtnl_unlock();
> >  }
>
> [Severity: High]
> This isn't a bug introduced by this patch, but can this dev_open() run
> on a netdev that is being unregistered?
>
> stmmac_dvr_remove() doesn't cancel priv->service_task before teardown:
>
> stmmac_dvr_remove() {
>         ...
>         unregister_netdev(ndev);
>         ...
>         phylink_destroy(priv->phylink);
>         ...
>         stmmac_mdio_unregister(ndev);
>
>         destroy_workqueue(priv->wq);
>         ...
> }
>
> stmmac_global_err() can queue the work in two ways:
>
>   - from an IRQ handler, before free_irq() runs in the unregister close
>     path
>   - from ndo_tx_timeout, just before unregister_netdev()
>
> The worker then blocks in rtnl_lock() here.
>
> Once unregister_netdev() drops RTNL in netdev_run_todo(), the worker
> continues. Its dev_close() does nothing because IFF_UP is clear, and
> dev_open() reaches __dev_open().
>
> __dev_open() only checks netif_device_present(), and unregister doesn't
> clear __LINK_STATE_PRESENT. So stmmac_open() runs: it connects the PHY,
> requests IRQs and allocates DMA rings, and dev_activate() attaches qdiscs
> that hold netdev references.
>
> Depending on timing, couldn't this make netdev_wait_allrefs_any() wait
> forever? Or could stmmac_dvr_remove() go on to phylink_destroy() and
> stmmac_mdio_unregister() while the worker is still using priv->phylink?
> destroy_workqueue() only drains the work after those calls.
>
> The STMMAC_DOWN check removed above never covered this, since the bit was
> only set inside this same function. Is a cancel_work_sync() on
> priv->service_task needed before unregister_netdev()? Some other check
> that stops the reset once the device is going away would also work.
>
> --
> Sashiko AI review =C2=B7 https://netdev-ai.bots.linux.dev/sashiko/#/patch=
set/20261201091256.3000677-1-zxyan0222%40gmail.com
