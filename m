Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797686412;
	b=LfH1LqRTXAs75i1XfTwF72gt/JhVOpm4uqWBgbtGtbG17gVMD+WyuceJKMl3yvHo0zrL
	 DnwWgoYZttrkmqCs6xHGoXfnm8I+3MdsaE/MVc8x4UQe0ECZ1D11UKHUGboPW4VDtCz1N
	 8AJso87f4MoneHazxZcgGwfrRTFadAmmscTjw8pexuKBCF+1qx5neViFMKzQ3kOw1a2/g
	 xUIsJPX74sB81GYdRZ9uA676xpOi9nxjoZYBJQty474qlLlRGSSn5cMxAJSoe/Tay31+a
	 c4uweO9iMNsKMXq0vJkn1Daf2InwygDAthdtyAsB8ku+mJROu8bmndUAeJndnp1FSaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797686412;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=PVUsll9WTRyx5O7OTNLFrHm5hOgfjtxXkZ0S5GWFeD4=;
	b=Kmj1KpqUFh/ew7A8mLPQE9VUQbtoL2h2/DvOWbZwt1qvNozSO/IQkumKYT+RQDcf8QVQ
	 cFuJGlyI4xhFK17u+u+Z4BYE+kvMmPpo7EsDB7dJk3sJSGA7HqZxkgtQneav2t1AUhXlp
	 XPo/TyplADhSFDJ6bSzdqTRtmus810gp6HC6kdDWhU40OBz7xrR2ElEEtBPRYa/jGL/+V
	 H9Cf4uVGHGRUStA+9SIuq/2j+u0S+nA6v9Q4aulQKHiLe8qaRXWf8IgNosQaxayFeNcQx
	 jnxCXSVdxjdziXuDmjARLbA7u0r1KrmtprME2w/6JVyurQEYCfLSp34Vi1ulACwFBGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AFuk2eol;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1DCA606A685
	for <bpf@vger.kernel.org>; Sat, 19 Dec 2026 13:20:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AFuk2eol
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AA5FE1F000D9;
	Sat, 19 Dec 2026 13:20:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797686411;
	bh=PVUsll9WTRyx5O7OTNLFrHm5hOgfjtxXkZ0S5GWFeD4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=AFuk2eol6fO8D7vWtAFQ3dRrTHuUQ+WB13G/ZO4QIh9wMVEo32oheS1T/jUPZpXML
	 Haoc0wdiAixuFj+WFBvnLl4h2ZqLlqA4fHwe5yDAC2eblXPbaADZmz8NEVFk3nQ4Jj
	 OhlTjkh8nZs5gNYE6Tv2EOF+OF6Y6v6pvquO+ekH6fmD9oW8VayZwxxrchteoPaNis
	 aaovrRDJDaiw8niZSxKdqUsPQO+9j8ObfMOy8dIK4nM2RkUKCDybdOsvMR3HPVxJd8
	 BrfUx+RHeiS6iIViz4c1Ge3qkwi+TmUeE19lTmdd1SEWNXlZF9tLv0VYzVYUnK2z76
	 BjkviUq1xAX8g==
Message-ID: <sashiko-outbox-279475@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v2 3/5] net: sched: limit dev_watchdog() scan
 to real_num_tx_queues
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jesper Dangaard Brouer" <hawk@kernel.org>
Cc: bpf@vger.kernel.org
In-Reply-To: <20261218131918.595978-4-hawk@kernel.org>
References: <20261218131918.595978-1-hawk@kernel.org>
 <20261218131918.595978-4-hawk@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sat, 19 Dec 2026 13:20:11 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] net: sched: unannotated data race on real_num_tx_queues in
  dev_watchdog()
--

commit 9babe118b89ecf9c5b1dfb94bc97de5bfa70e98f
Author: Jesper Dangaard Brouer <hawk@kernel.org>

net: sched: limit dev_watchdog() scan to real_num_tx_queues

This commit changes dev_watchdog() to iterate up to
dev->real_num_tx_queues instead of dev->num_tx_queues when scanning for
timed-out transmit queues.

> diff --git a/net/sched/sch_generic.c b/net/sched/sch_generic.c
> index d2e0d20f3ba1c..2caff3468c387 100644
> --- a/net/sched/sch_generic.c
> +++ b/net/sched/sch_generic.c
> @@ -576,7 +576,7 @@ static void dev_watchdog(struct timer_list *t)
>  			unsigned long trans_start;
>  			unsigned long oldest_start =3D jiffies;
> =20
> -			for (i =3D 0; i < dev->num_tx_queues; i++) {
> +			for (i =3D 0; i < dev->real_num_tx_queues; i++) {
>  				struct netdev_queue *txq;
> =20
>  				txq =3D netdev_get_tx_queue(dev, i);

[Severity: Low]
Does this introduce a data race on dev->real_num_tx_queues?

dev_watchdog() runs in timer softirq holding only dev->tx_global_lock,
while netif_set_real_num_tx_queues() writes dev->real_num_tx_queues with
a plain store under rtnl_lock() or netdev_lock(dev).  Live-device callers
such as virtnet_set_channels() can invoke it while the watchdog is active.

Because smp_mb() in the loop acts as a compiler barrier, the compiler can
reload dev->real_num_tx_queues mid-scan after seeing a stopped queue,
causing KCSAN data-race reports and an inconsistent loop bound.  Reading
it once with READ_ONCE() paired with WRITE_ONCE() on update would fix it.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218131918.5959=
78-1-hawk@kernel.org?part=3D3
