Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.10.208.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797416541;
	b=WGMCEnPSWzuprWq/cRidu1QX6dGk127WeZLd3l8sKvIWlPCwlX9wdXkTeWIcYcfZkFFd
	 MYOSJh2bSHbLg4mJ7ej54AVOG2WHEyQIjDw1aGYOl7TW9GyUvxvOTt0CXjrfB9Snk11/C
	 nMVunyPTRlVZXt4vLbl3A0qTCbR+H7z3A/mcqKBSBVFlAyyLjp1f+vbwTH5tBcMDW8JBp
	 p4pNvrF95weWsnneUDIIt6o2KgLQ2vo6lgZjoRNUpCR3xJQZWVvKyJDJiOVhLnkOS74FQ
	 jZWWM2g6k3SdaFhEd36A9nUhe3eiU5GTe1P4cGxP9jX/J702ykg5IbYgaSZllf+fkmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797416541;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id;
	bh=sBmXxKLlBxgtGjx8oXTK+8e//qAT0m26TSPwSZ/MMho=;
	b=4kcvok9vHvOIHF5xaNQc3HPYoFYiioZCA9Lq9b18Jvy1H/xaKFKw27KLvQvkyxAIjAwH
	 l9+hsYXRsY6U6EgnBCMxZOnxJrQVRKVNz8UZxRQWulsur7bkujVlq2rNfKKh3QbEmfEKZ
	 2Pz63QtdHK03n7G9J8gz24VRtnRVo2tFNuxNp78J5yT3SumGRUdH1KNmnKoMZSHC5GWjJ
	 hMM9IaBGHUUubI7TQPh7+hIs0rROxRQNhRunupSWtN+nSY6P/QsUE+QGFu8FFrb7C2YvD
	 0C4dcgTATMFkkb9+q03MgnnLY/6C2wydFxUA/ECuEy8bjz8F0+KS56w05b5oOgvnCvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mandelbit.com;
	spf=pass smtp.mailfrom=mandelbit.com;
	dkim=pass header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=Xc47J4A0;
	arc=none smtp.remote-ip=195.10.208.50
Received: from mout-b-105.mailbox.org (mout-b-105.mailbox.org [195.10.208.50])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3EEF606A324;
	Wed, 16 Dec 2026 10:22:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3EEF606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=Xc47J4A0
Received: from smtp202.mailbox.org (smtp202.mailbox.org [IPv6:2001:67c:2050:b231:465::202])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-b-105.mailbox.org (Postfix) with ESMTPS id 4jq92W5CCmz9v09;
	Wed, 16 Dec 2026 11:22:11 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
	s=MBO0001; t=1797416531;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=sBmXxKLlBxgtGjx8oXTK+8e//qAT0m26TSPwSZ/MMho=;
	b=Xc47J4A0fVJjtBZPjywyLy3aFVfftec8e3nx/IG49rDwb6opLXE6Q0hxt87FFf5mIrez5q
	i+hiNW9qnAbB8NtzffGrApGS2GbixozqMxI2K4a6yJNmgZoUaHaEmi+vy6h08jml/mV8Z1
	MpT3MTqKRKVIIVyOt9QY/WGJdvZzQqI0ANOAwPbeyjll28wDi/cggfR1Q34NNL7RRelWT2
	z0JLRaeOqAxAlQJvLsXBFlwukq/U207rmv9tcvP3VKJtq7NEgtGYUJpVSKH7AlGL5XXT4v
	RL566+5QOgJM9zZJi6KVydWnRulw0d/+xK1Q/YD9IxezQ1MpHuu2r93VInyIfw==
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
Subject: Re: [PATCH net v8 1/6] igb: don't wait for RTNL when runtime suspending
Date: Wed, 16 Dec 2026 11:21:51 +0100
Message-ID: <20261216102200.2576340-1-antonio@mandelbit.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <179726491466.3136.1758559415457845252@kernel.org>
References: <20261210153450.1913294-2-antonio@mandelbit.com> <179726491466.3136.1758559415457845252@kernel.org>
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
X-Rspamd-Queue-Id: 4jq92W5CCmz9v09

> Can igb_rpm_retry_task() end up waking a device that has already been
> runtime suspended again?

Right: in v9 it waits for the failed suspend with pm_runtime_barrier()
and asks for an idle check with pm_request_idle(), which leaves a
suspended device alone.

> This isn't a bug introduced by this patch, but does igc have the same
> runtime suspend vs RTNL deadlock? Nothing in this series touches
> drivers/net/ethernet/intel/igc/.

Yes; igc's fixes will be sent separately, once tested on igc hardware.
