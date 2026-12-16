Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.10.208.62
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797416542;
	b=l3mcMOgKtkGlqsi/THpEQEUwab/I24wRJ/QyEv1M5L3YDz1+X38goOeXvf+L0dQ0UcV2
	 ICEARuqs+MJ40PaQlxqcBbUQl3/3ac3z2gFjbvZf+PgTxwDDaWnCacHZY7pLXfZhdOHSr
	 8K/5Xys+z2iZE6VMVUTWk3XGbGvEb/7LhHum+NrnGfjEiQAfly31z95k6wok6/DQvgeXM
	 MC82Uep9ZgQWEcXCszSxAXbMuISK55eP7tgIuMdgXtMdSu7JSH3YkrluTcc4ssRwdCcsP
	 +5Mn5ejdfwH93hR9HFQx4XT1wr5vFuhwVcjfwwGXovfmXSYLUCm0dfR7A6prZ6DTl/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797416542;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id;
	bh=ju1bcwv2G3rTXt8rmgYY6KR4Vis8zh/8XPm0B8wZ6vU=;
	b=gDI1vbe8oU3dixMOGpQ9PEjs6jIQCGcotk+fHZ6bahFncGw+7kEtljYJawBuBeAaeisq
	 yXWRiGozcrC9SdUL+1WKllDpMDTnATm4ITpmU8nsOeiNWmYVk9D8X2pYJ9buUze6aqy6P
	 LxBCxLZQEHy8H1icDonLxwHZlzDOzFsVtbomrNXRHr4mHmQVN8pU0zhwToHIJDjO8hU8D
	 SeohbTH7nR2EQlir1LNGIIr8NBXxzHJ8Wl/7Er9TWQ+GK462ax4WlEm0+5OmywVCeLiNP
	 f42JDchccKQZn9cwHa9sRR9Q2H4gGtslV/mNvOOrCMKTx2GJGFVf1G9tosauUrXsfrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mandelbit.com;
	spf=pass smtp.mailfrom=mandelbit.com;
	dkim=pass header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=Tyz868Dm;
	arc=none smtp.remote-ip=195.10.208.62
Received: from mout-b-202.mailbox.org (mout-b-202.mailbox.org [195.10.208.62])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0ED4D606A697;
	Wed, 16 Dec 2026 10:22:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0ED4D606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=Tyz868Dm
Received: from smtp202.mailbox.org (smtp202.mailbox.org [IPv6:2001:67c:2050:b231:465::202])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-b-202.mailbox.org (Postfix) with ESMTPS id 4jq92g0qBrzKmwG;
	Wed, 16 Dec 2026 11:22:19 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
	s=MBO0001; t=1797416539;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ju1bcwv2G3rTXt8rmgYY6KR4Vis8zh/8XPm0B8wZ6vU=;
	b=Tyz868DmkcjEBH/GQLzG1bh5t53lqoMIsBlTWAC1aZf24Ra7TG+2O1N6cXJXtl55krFHSn
	8uQU44Z+CoCRR1erPV+Ny1iqzdnZEo3FgUoBxORINiX9itrbdS4gCuPuDkHuDhLdbTT/J/
	fuWU0PFxtuACt54Fc8f0pEOOYRji9l5plydTsa3z+XBR9jn10qhOwmHAHdDRcspqdjv/y8
	fepuYdo5n7uDb3cEKVIa1pxgvPcbUxKzMZ7c9S+X9EnL3rajnlGd7iLroIrg6sK5iw5Xgk
	YBjsoIHf5VPEVRB41JKGFx2vuulm5SaGD7SExcJ0cW3yZM0Da6CkzeZhWC61PA==
Authentication-Results: outgoing_mbo_mout;
	dkim=none;
	spf=pass (outgoing_mbo_mout: domain of antonio@mandelbit.com designates 2001:67c:2050:b231:465::202 as permitted sender) smtp.mailfrom=antonio@mandelbit.com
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
Subject: Re: [PATCH net v8 3/6] igb: fix RTNL assertions when resuming from runtime suspend
Date: Wed, 16 Dec 2026 11:21:55 +0100
Message-ID: <20261216102200.2576340-5-antonio@mandelbit.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <179726491883.3136.7682180599729390562@kernel.org>
References: <20261210153450.1913294-4-antonio@mandelbit.com> <179726491883.3136.7682180599729390562@kernel.org>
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
X-Rspamd-Queue-Id: 4jq92g0qBrzKmwG

> Can the queue count update be lost if __IGB_DOWN is set when this work
> runs?

Right. In v9 the work item checks whether resuming worked and for
q_vectors instead of __IGB_DOWN, so the counts are still set during PCI
error recovery.

> What state is the device left in if this netif_set_real_num_queues() call
> fails?

That needs an allocation failure while raising the counts after an
earlier fallback; I've left it logged.

> Does runtime resume still hit an RTNL assertion here?

Yes, since dfaf57ef99cf (7.3), which the 6.18 kernel I tested on didn't
have. In v9 the assertion moves from igb_write_rss_key() to the place
in igb_set_rxfh() where the key changes; reproduced and checked with the
RSS key commits backported.
