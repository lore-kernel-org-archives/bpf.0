Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.10.208.62
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916858;
	b=y43toCv4g9dE7Oc09aw0jPMJzQk4bBD6WgiGnyGvTr7CQHii+4yTLp5Rh2umAET0ljM3
	 t0SqdwlaPjiOIFxpoElxBfk3De9DczP+7K2OIaKKscAuGWUymK52gFt6zOxCs3JaK4Ryo
	 PwrUbSa69MECt7ZSLNQhC/yW6UzP05OYe1eKSOaGYeKkaN1T69m5UUC4nUgI6eo563K0u
	 IULOrxyS4wF4TWS4syQpM5+YLYml9OnFWo5vlEBHB22beUrwAloVWL9i4zReK5FUQQWme
	 TS0bfFcRQuEK7k6AXz1xTmMYp5iod0M4RCfhSegaIcT2AGDXYdpzb77G3V+IQRtypKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916858;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id;
	bh=KDH9hI4RjL7DqpwTO7qNPtdQp9jX3VUkOV+kIqmgocU=;
	b=IqqJ4aZPnaUD3vVZ1a0yDoGkwDFdwNHylqcLxde8Ad60/rEJDwBHIM+V3F+k8qURsWe4
	 AvzR6rw1tDO1f+hSBGT7RztLxeW//3WCMOh3hssJHjMjCmNi0rLhTTSawEk3UgY22dFDl
	 +8gOhq8e+GcuIhtmNk4iNz05SXRQcrWyn2laQM2t/2Etu3jgUScgwfSF95ht22J2Fs2d3
	 PuZAdqjuNJfiwKDyW944MI958En/BgN/Xi5SJp0gnLgyWaeXFh8saA5t3xnadFJmafClx
	 J0l0IoQd+LsKpFOE0nBji0qI6udwzKcHUAxrOZBB5ZJ7iGpiQVG1qmcdaPl3SSAjYtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mandelbit.com;
	spf=pass smtp.mailfrom=mandelbit.com;
	dkim=pass header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=BoSW27TL;
	arc=none smtp.remote-ip=195.10.208.62
Received: from mout-b-202.mailbox.org (mout-b-202.mailbox.org [195.10.208.62])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98FE160A2607;
	Thu, 10 Dec 2026 15:34:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98FE160A2607
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=BoSW27TL
Received: from smtp2.mailbox.org (smtp2.mailbox.org [IPv6:2001:67c:2050:b231:465::2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-b-202.mailbox.org (Postfix) with ESMTPS id 4jlcFD73bCzKmcs;
	Thu, 10 Dec 2026 16:34:08 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
	s=MBO0001; t=1796916849;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=KDH9hI4RjL7DqpwTO7qNPtdQp9jX3VUkOV+kIqmgocU=;
	b=BoSW27TLtMXhS4/6QhfwshKGYMFapUBUp89MUeI7GMLvmmOiPFJgIV+gY86QJc1K1zNZxJ
	V/6q3bggU1+IxmADyJhcj3PlcuKlyV0Jn/psW/lqCEeKaTwZPkulb0kCUZF0fM1M25LDmy
	RpxfKIV7FMjoWkhmj5pGnCuk0sTRSURmaCEj3dqd0kc7l+kyC1fBhp7b2LWPGRCqVLHyso
	dy1wV2iAhhCt644ytNWtcyZammInm4P4OroylO6WNCoCLYkj9ReluPxQDF328OSY23d3xZ
	Di5OFmqjPlPdM9TkUPK4jzC1BIONICdIaYDXcUhrshgyxd/yjOoFO2NUq6FrfQ==
Authentication-Results: outgoing_mbo_mout;
	dkim=none;
	spf=pass (outgoing_mbo_mout: domain of antonio@mandelbit.com designates 2001:67c:2050:b231:465::2 as permitted sender) smtp.mailfrom=antonio@mandelbit.com
From: Antonio Quartulli <antonio@mandelbit.com>
To: intel-wired-lan@lists.osuosl.org
Cc: Antonio Quartulli <antonio@mandelbit.com>,
	anthony.l.nguyen@intel.com,
	przemyslaw.kitszel@intel.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	janislacis06@gmail.com,
	ast@kernel.org,
	daniel@iogearbox.net,
	hawk@kernel.org,
	john.fastabend@gmail.com,
	sdf@fomichev.me,
	sriram.yagnaraman@ericsson.com,
	kurt@linutronix.de,
	maciej.fijalkowski@intel.com,
	hkallweit1@gmail.com,
	joe@dama.to,
	rafael@kernel.org,
	sven.auhagen@voleatech.de,
	netdev@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	bpf@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH net v7 6/7] igb: resume the device before changing XDP or XSK settings
Date: Thu, 10 Dec 2026 16:33:54 +0100
Message-ID: <20261210153355.1911412-6-antonio@mandelbit.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <179625985576.3146.4302216571406577976@kernel.org>
References: <20261202002317.3140591-7-antonio@mandelbit.com> <179625985576.3146.4302216571406577976@kernel.org>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 4jlcFD73bCzKmcs

> Can this netif_device_present() check race with PCI error recovery? The
> PCI error handlers change the present bit outside RTNL:

v8 leaves PCI error recovery as it was: igb_xdp_setup() only updates the
software state when the rings have no resources, i.e. after a failed
resume. PCI error recovery keeps them, and isn't changed by this patch
anymore.

> Can this software-only path leave the Rx rings with the wrong
> rx_buffer_info layout?

Right, that's the same case: fixed in v8 by not taking that path during
PCI error recovery.

> igb_xdp() now calls pm_runtime_get_sync() first. With that, can this
> check refuse a valid attach on a down interface?

Reproduced. In v8, rings without resources are checked against the
largest buffer they can get once configured, so the attach works, and an
MTU too large for any buffer is still refused.

> Is "find the device down" accurate here?

Fixed in v8.

> Does the rx_ring->desc check cover PCI error recovery?

No, PCI error recovery is pre-existing and out of scope here; it will be
fixed separately with the other XSK queue issues.

pw-bot: cr
