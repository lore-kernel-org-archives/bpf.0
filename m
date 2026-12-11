Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797003312;
	b=wOjAPaL33opoGpHdmyf4kNJZMIhAd3tElbSDaAjeuf9Q6OBCvjf7g379odsYiE07Dgho
	 OlemXsU9QJyRMSABVfSpwa+5P3bgmJeV0PlMUVoWEi2zKs9pT59tknjTHOyfEMm5ZkJGf
	 FGkMGrMfKfN/7XX0I9LkeBsf413HB21cCD+kBEBlmTQLjvlzfl1lOD421p8swiMpNvETo
	 LckQ2PEbvNPVCJs5oZB99fm3l6oFKDxn2WdqibfszY5QzULvsjpx3ZJ2DKZaLKHRDMEqD
	 lJS1IuCV3GtGQUvzLPTnkAVKa/TqY9Dorv4Mg0X3LfHrRWKnj4gpQJ2pumPo/J9xdRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797003312;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=XuplvWOBCuIAO19IJJWXoAzMcOjueqVNcm5o9IYgn0s=;
	b=R11HKyMLWMjj/nBJMndrTVK1SMhyo01i7iuK0mxeYZ0j7QYTV+1w4o0kcOS2qqA/MZgq
	 BDVFACV6WM92I/U1Ar6/8rLf4JSVOByXdWnB+IsJMmuFXrJqWGHBNZcJRDeLFmIqOWqBA
	 1APgVxKe8yTkeGMjpkpib5gtu5gWRFQS0PpUf4pAst5JLyzENU9DQI+HM8lvxpIL2a1jO
	 L3ifWaG0tg5rfXo5p27aGpflnOoCJEJWRIHQ103/9qdmx1Fk34aJhl3/NbkSZ7sALK1+O
	 ZIzbl9aFVJbtqChLoqOa8jN6CMYAooYQfxH+fiiQWtmOJQZ659InUbKKd8tKD4uaYQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ENNK+EKi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C54F7606A334
	for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 15:35:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ENNK+EKi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 846491F01563;
	Fri, 11 Dec 2026 15:35:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797003312;
	bh=XuplvWOBCuIAO19IJJWXoAzMcOjueqVNcm5o9IYgn0s=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ENNK+EKiRyVPlUmte+fiL9h9eMTga6h+8JbiM6qLbtxkCPUpaMbyu7tUmJFQPrgi8
	 Z+5lIhfU++Exep+rfPPIb4uSpD6b75chNn0McJpw/6yXSmGzWFHcbVZDmkrHYro41q
	 O7h2ciEHS0Q/EnqYwzOlBL9cLgtjh0wbENdJG4lSHf8A7Mp1iRw5P654eDzjBZm5iD
	 hZYwWd60v4LaIgkQOTUN6+KvfkpvFthJdc49v2lycj8Dec38g6jfNoLhCzWJbbZWUg
	 RdpImYMHjxBuk9OigKMyp5M7BDENHJHoGyTVzu4EWejOaGuIpGPqHjedSKc5UD/j+l
	 RW/wkTzIcjftw==
Message-ID: <sashiko-outbox-263834@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v8 3/6] igb: fix RTNL assertions when resuming from
 runtime suspend
Reply-To: sashiko-reviews@lists.linux.dev
To: "Antonio Quartulli" <antonio@mandelbit.com>, intel-wired-lan@lists.osuosl.org
Cc: bpf@vger.kernel.org
In-Reply-To: <20261210153450.1913294-4-antonio@mandelbit.com>
References: <20261210153450.1913294-1-antonio@mandelbit.com>
 <20261210153450.1913294-4-antonio@mandelbit.com>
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
Date: Fri, 11 Dec 2026 15:35:12 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] igb: runtime resume still triggers ASSERT_RTNL() in
  igb_write_rss_key()
--

commit 95e67c7d58d9d80377bd50bd0d7bbaa8eb7918fb
Author: Antonio Quartulli <antonio@mandelbit.com>

igb: fix RTNL assertions when resuming from runtime suspend

This commit defers netif_set_real_num_queues() and igb_set_queue_napi()
from __igb_open() to a work item when resuming from runtime suspend without
RTNL, and drops packets for queues beyond adapter->num_tx_queues until the
work item runs.

> diff --git a/drivers/net/ethernet/intel/igb/igb_main.c b/drivers/net/ethe=
rnet/intel/igb/igb_main.c
> index 2fb9615d3bab3..739926cf4847d 100644
> --- a/drivers/net/ethernet/intel/igb/igb_main.c
> +++ b/drivers/net/ethernet/intel/igb/igb_main.c

[ ... ]

> @@ -9652,8 +9696,11 @@ static int __igb_resume(struct device *dev, bool r=
pm)
> =20
>  	if (!rpm)
>  		rtnl_lock();
> -	if (!err && netif_running(netdev))
> -		err =3D __igb_open(netdev, true);
> +	if (!err && netif_running(netdev)) {
> +		err =3D __igb_open(netdev, true, !rpm);
> +		if (!err && rpm)
> +			schedule_work(&adapter->rtnl_resume_task);
> +	}
> =20
>  	if (!err)
>  		netif_device_attach(netdev);

[Severity: Medium]
Does this path still trigger ASSERT_RTNL() in igb_write_rss_key() during
an asynchronous runtime resume?

When __igb_resume() runs with rpm set, __igb_open() still unconditionally
calls igb_configure() -> igb_setup_mrqc() -> igb_write_rss_key() without
RTNL held.  Because igb_write_rss_key() in
drivers/net/ethernet/intel/igb/igb_ethtool.c executes ASSERT_RTNL(), every
asynchronous runtime resume of a running interface (such as a link-up PME
wakeup) still hits a kernel warning.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210153450.1913=
294-1-antonio@mandelbit.com?part=3D3
