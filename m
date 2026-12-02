Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796211218;
	b=KzqyGkVaOaDXUlL1cY+WDTRIyRSf0zOxRUM44Su+jQy3afVjvly/hhI9YpS80TP8qXmr
	 3eVG4FdnY7pa1Ku6ambSzumpCiYwf9BYmrqa9X9dGUgqZivLciDDRmjNSrN1n18tQyHO9
	 4MFuXC94/VP/JH8cg77KyL6GB8IDJ+4yGC5G8FEWlONCPhI6T9qf2NQ/2L4Fu4Xkn1N76
	 rMmH4vcaETrdYXqoLMSZKsB6UQ8yGNTYkki7hHyO3tDVnYjo3Lof8S4uK6SJOQDOsC+0p
	 6aT4K2GDCizOnwprRK7IkY/YebHNcNewb5gqhBQI5vFeqUuD6gAVw0B0fk14t7hRUVw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796211218;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=6KW7AaNYtGSkNccMpXE0BdzWwfYPWWuuPK5+P+d8sdE=;
	b=nUU12Hg4+lqmzsJ3qP6ScN/0Lw2LVPzgHG5Qbqn1J+A7ujWzepPbSOeK/i7alTV2Kf+8
	 ZOSNzuimXqYbvW+D8+x+zDKWnzl/pqeNd9iFgiUQEQC6n3ISXBWnGYFMRik6eAwxnO4jb
	 MDz09KyNoLYNriGuZnjpRCGNiszuXV39Zhfa3rpGjKwhFCjOgpToR7wYIwB+5+TuV8ngS
	 jeUCVS3bD+AtG+I1YHg7/hUnjr5BmR8cONzLVlZp4ed3SpLUK8yvHdr1PQ6uf+c6eH5xT
	 Hz2qTS3HF6I/OE0/1rjcYZoYNwY/L9HI+PO0iRdyoFKR8mt/XqywlRue0EqnpjRAiIw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qy2nQHpq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.53
Received: from mail-qv1-f53.google.com (mail-qv1-f53.google.com [209.85.219.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F9D0606A323
	for <bpf@vger.kernel.org>; Wed,  2 Dec 2026 11:33:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F9D0606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qy2nQHpq
Received: by mail-qv1-f53.google.com with SMTP id 6a1803df08f44-921367ef6b3so93678106d6.0
        for <bpf@vger.kernel.org>; Wed, 02 Dec 2026 03:33:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796211217; cv=none;
        d=google.com; s=arc-20260327;
        b=bSfeH22CwNSFq3kR8D8TS8TkDn4I3m0fGYC9h7OOQdU4kpg7HUR5x1COTqLbPNvdnj
         Ag6B/xuAxYdG0mWCnCmnB4QWFPJt4+OdlMPHi7NQmh38zkeKvYsyPCyRUmXVYXqBX3WC
         L64Oeo8bS0JFQ4te2pBix/uFYMTy8bo3dV25gXvPKymOW2a+jJuBpOFaTEyOb05RIFZv
         ZpZEM5HVjutEIGfSyMwGdJOu68jyyWUWDQExEosrwm7+rxidebYHIC6npbbyP94/tIbm
         OXfNTjFzja0/Aeyx8MYVb9ZNMhXmb08OhSxWGT3Wt83bcL+hnGLNgOZDsLmx0Eu2rw5j
         SzVA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=6KW7AaNYtGSkNccMpXE0BdzWwfYPWWuuPK5+P+d8sdE=;
        fh=lOMApthnrvZ8MzEE4+EEZHz2tB2zktJWlhxeh5zneSs=;
        b=gGRSMJwmJlUIRDTJXWVIb4R3GYIaS7QhhDHchwVaTIcWr5pf1TbB0qMd41gHUNLd1f
         AkNudZo2swAQ9v/0EiwpJauPP7dagpOzvidGz05DdNNjK8/0dlwQGrrJ9j2nFAKEY8Pp
         rpoK8ysXleZGZuqLg8g2XRl+4rriIhPt6XjV/LV7XiYARFigHDZS4LPyZEs6PMEe9hX6
         r3LnYcU4RfVERD8hMEyOq2tbvMoXxtH/6A5y5mD9ikAiTNM9RDnKKyPaXqlZ0jBvOVOS
         BfNihNUeJGftnb7YC9V0xR4QFyc7hMAiTfwAAx+B3GuxKSh9EWpQqiEACJkcapKvm8J6
         dDhA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796211217; x=1796816017; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6KW7AaNYtGSkNccMpXE0BdzWwfYPWWuuPK5+P+d8sdE=;
        b=Qy2nQHpqbnHhzai3PpYZr8+Q3ljaD70++nZcSxNw2q83o4scEImqXSplmkOU2UZrw+
         nXTWZEUOq8yBfO2Y9AUnzqYla1RGzbGF+POaJbuXjKqiWuITF/4gU0gbKL409kZ1YeQh
         QaNG62ncmdEY9Jdi+HuiIsqGd4RgNMRCIKGz6s4W9RflIf4tM0hCoT5TeYVdwDafgIVV
         mmmQc2qz7fHbEtGAdPs2T9e3VM83dLKgVGvjDjLaja82NIMHxd/pXfiMqyZKxcd3PbN7
         18nwrOK3evSY1+TJ2amN0ZsEw7FOTuysV9QErvfnkshrLiQuAv5umw0lvxvPECF6V2U4
         WRoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796211217; x=1796816017;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6KW7AaNYtGSkNccMpXE0BdzWwfYPWWuuPK5+P+d8sdE=;
        b=OZDMIBeetNXjy6SM06fN1wkoKNOkGdzgjrUsDTe3bZmDoSvnDnZhZnulUWD2cd699y
         qiuLaoN3rwR9g7KdaXEfdWjekBJN9hgMO87TypjiAd4Ob+gK/BrulPWKPseZ5V82WEDM
         85ihqBJdnOZaMzdFSC5Xgxk/wxAP0hS0nl5cp2/Uzt2ngbMiW6CVMmK553PqrJpfDH1S
         qi6QOFCRk/R2ZonNNEiqMff2VmNsg/KrQM45bwhuqkRvQCzrDdA3TQuAFpdkJK/Ppqmi
         R3Phjo1c5sAmPCvcYe16RrVwM9U+5lWdVaGm9dppiK8v+kxM36bB3qgF1gSnNhTTm1cF
         D05g==
X-Forwarded-Encrypted: i=1; AL+hErFAumiGncG9NiEhzLlZi9728quoZ2Q6ufHSHuZa/STg2e34xppdyCKF0Atx9rCFz1i9pf0=@vger.kernel.org
X-Gm-Message-State: APuU4Z9MkCogQkAn0YIZe5UIb/mnAl8OAd5sjbnrpQmyl5K3NaM3cQXo
	QGSd9H5ReGbV8QywD9qbrf9eKVMe2/+FUWtRfIBJufgjUHTA6PlNUm/LNXpypzoDVKwftTn+v2P
	QZwbmsYDdQPq8dvxUkXZEXgZ4cXP6Q4k=
X-Gm-Gg: AZFdTZcGz9P9uW983erW2xMftr2lxz6kv0Ijxg8qxYApejvkSYWei2U6V7EqGlQo4KE
	kjECKJrKrMCDFXLVHcIr91HKtpxZKUE6gvYYiWlxuJAc06GwTjO8TEQiq3T9owrLYFQEDZ0JcE+
	y/8vmiplb7EgY3ZNQNUBeWeVwvmdUV9tTqF4a6TWEpXqSsL4A37frU3eiAO8bt4dxefWPeHuo/N
	s/wp2wPl/Vs0Bk7e4pDdvJbQKEia6sZTC9W7/+cyoQb4NwQrUPjoxw+7SxTQEo92Kb8rVfzkqbx
	qqIJB/8TutSuSGgXqyXgtZq+goi/rlCALPWxfwkU2cBWpm5vno9QptEQ7M7ihfvd09Oe3s+8Bp4
	DzHwafPoIlMJZJ5BKYMurCWqu1UfJPiJFPmP/tg==
X-Received: by 2002:a05:6214:5682:b0:921:743f:849 with SMTP id
 6a1803df08f44-921743f0b9dmr552620236d6.20.1796211217071; Wed, 02 Dec 2026
 03:33:37 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201091256.3000677-1-zxyan0222@gmail.com> <37f2c70f-d37a-4022-a5d3-b2863db7c940@bootlin.com>
In-Reply-To: <37f2c70f-d37a-4022-a5d3-b2863db7c940@bootlin.com>
From: zhu xin <zxyan0222@gmail.com>
Date: Wed, 2 Dec 2026 19:33:24 +0800
X-Gm-Features: Aa3M54rvxKKVfRYURMp8AYfDRxmPoCZhsMdXls5LNmBvK-DhsnxTqqZWXWS5C88
Message-ID: <CAP7veTLihDiX348nW-Jqp_q8MJCgbKqGpBe2aj8W_7vdN=jBtw@mail.gmail.com>
Subject: Re: [PATCH net] net: stmmac: remove STMMAC_DOWN
To: Maxime Chevallier <maxime.chevallier@bootlin.com>
Cc: "David S . Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, netdev@vger.kernel.org, 
	Andrew Lunn <andrew+netdev@lunn.ch>, Jose Abreu <Jose.Abreu@synopsys.com>, 
	Maxime Coquelin <mcoquelin.stm32@gmail.com>, Alexandre Torgue <alexandre.torgue@foss.st.com>, 
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>, ClarkWilliams <clrkwllms@kernel.org>, 
	Steven Rostedt <rostedt@goodmis.org>, Alexei Starovoitov <ast@kernel.org>, 
	Daniel Borkmann <daniel@iogearbox.net>, Jesper Dangaard Brouer <hawk@kernel.org>, 
	John Fastabend <john.fastabend@gmail.com>, Stanislav Fomichev <sdf@fomichev.me>, 
	linux-stm32@st-md-mailman.stormreply.com, 
	linux-arm-kernel@lists.infradead.org, linux-rt-devel@lists.linux.dev, 
	bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Maxime,

Thanks for the review.  I saw the sashiko review result.

Regarding the use-after-free in stmmac_xdp_xmit() that sashiko flagged
(racing with XSK pool teardown): the old STMMAC_DOWN check never covered
that path either, so this patch doesn't change it.  Since it's orthogonal
to the interrupt-storm fix here, I'd rather address it in a separate
patch than fold it into this one.

As for this patch, I'll keep it as v1 without resending.

Thanks,
Zxyan

On Wed, Dec 2, 2026 at 5:04=E2=80=AFPM Maxime Chevallier
<maxime.chevallier@bootlin.com> wrote:
>
> Hi,
>
> On 12/1/26 10:12, Zxyan Zhu wrote:
> > STMMAC_DOWN was introduced by commit 34877a15f787 ("net: stmmac: Rework=
 and fix
> > TX Timeout code") to mark the window where stmmac_reset_subtask() runs
> > dev_close()/dev_open().  However, the flag is only ever set and cleared
> > inside stmmac_reset_subtask(), yet most of its call sites treat it as i=
f
> > it meant "interface is down".  That mismatch is not just misleading, it
> > is the source of an interrupt storm.
> >
> > On a PREEMPT_RT system, fault-injecting an uncorrectable dwxgmac2 safet=
y
> > error (src3 FSM RX parity) while traffic is running makes
> > stmmac_global_err() schedule stmmac_reset_subtask(), which does
> > dev_close()/dev_open().  While dev_close() blocks in synchronize_net()
> > waiting for an RCU grace period, a pending level-triggered DMA interrup=
t
> > makes the handlers bail out early:
> >
> >         /* Check if adapter is up */
> >         if (test_bit(STMMAC_DOWN, &priv->state))
> >                 return IRQ_HANDLED;
> >
> > without clearing any interrupt status.  The level IRQ stays asserted, t=
he
> > interrupt counter storms from ~2.7k to ~14M in about 28 s (~500k irqs/s=
),
> > starving the rcuc kthread so the RCU grace period never completes:
> >
> >         rcu: INFO: rcu_preempt self-detected stall on CPU
> >         rcu:     0-....: (7499 ticks this GP) ... rcuc=3D7499 jiffies(s=
tarved)
> >
> >         __wait_rcu_gp
> >         synchronize_rcu_normal
> >         synchronize_rcu_expedited
> >         synchronize_net
> >         dev_deactivate_many
> >         __dev_close_many
> >         netif_close_many
> >         netif_close
> >         dev_close
> >         stmmac_service_task
> >
> > The board then panics on panic_on_rcu_stall.
> >
> > The STMMAC_DOWN early-returns do not actually protect anything: the
> > concurrent teardown is already serialized by free_irq(), which
> > synchronizes with in-flight handlers before freeing the DMA descriptors=
,
> > so the interrupt handlers can run normally during the reset window.
> > Remove the flag entirely and let the handlers clear the interrupt statu=
s
> > as they normally do.  This matches the direction suggested by the stmma=
c
> > maintainer: the flag only causes problems while the call sites already
> > work without it.
> >
> > The remaining uses are covered by existing mechanisms instead of a
> > dedicated flag: stmmac_service_event_schedule() is already guarded by
> > STMMAC_SERVICE_SCHED; stmmac_xdp_xmit() and stmmac_xsk_wakeup() now tes=
t
> > STMMAC_RESETING, which stmmac_reset_subtask() sets before dev_close() a=
nd
> > clears after dev_open(), so the whole reset window (including the
> > ndo_open() half, where netif_running() is already true before the DMA
> > rings are rebuilt) is rejected; and stmmac_reset_subtask() is guarded b=
y
> > STMMAC_RESET_REQUESTED plus STMMAC_RESETING.
> >
> > With the fix, on a local board (dwxgmac2), injecting the same safety
> > error while traffic is running completes the reset cleanly and the main
> > IRQ counter no longer storms.
> >
> > Fixes: 34877a15f787 ("net: stmmac: Rework and fix TX Timeout code")
> > Suggested-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
> > Link: https://lore.kernel.org/netdev/20240327110142.159851-1-cathy.cai@=
unisoc.com/
> > Signed-off-by: Zxyan Zhu <zxyan0222@gmail.com>
>
> Thanks for working on this. The commit log is quite verbose and the
> "why" is drowned in details, if you need to resend when sashiko/clashiko
> look at this, feel free to reduce a bit the commit message or even
> better, write it by hand :)
>
> Anyway,
>
> Reviewed-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
>
> Maxime
>
