Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.10.208.40
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796170897;
	b=wEpNhKM21v3AK8IVL6vaQk1NFQOQPCIt/vgqfin9gPnZKG2tOYOESxhwh1hEyJNeX89I
	 rn6hwExjlEIOgtEEVmnInLDRuubtr0UL8Lvosakqb0F5Sr/e9qe3LRF6uMHQBO5rh52iI
	 un0N8eHo6l97Zq/tZPL8MvIFCCQFyKxIiXSgU4F7dD3YPueaFJ2YOP2ZnvhABAIwsYXSZ
	 r+suYugoPrzdJ12pL7pppZuj45meJZD2txHPeDO6zczJF96YgmR5QFjFB55do1gmoGfzU
	 rPoEMgleyRZRg5OvrHp/6SNP7/wmf59Jw/wPFXJz6PXnof9+X28/cEmrzA71Ssk06mA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796170897;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id;
	bh=g392fzJfjJjMRCGusDtSC/rN7bC/ONb0alpVjJwms7I=;
	b=rgS3sQ5tEE/dnhwmnlcSjLy/nIaSXAGKzFrt3om45D3qo6mu4FaNkfQNW5ihW0GvbBDy
	 vOC4pxXLMis18Thpi8ZrrzR4YSwLx81SI7a8Ld9EctdsNmmclBV55scxSQxgKluf9YG2E
	 Sdpfip6Zx4o6DoCKl5RCwSJ8Yw18Gr0RXlXeZsdviCNij+8RFNlteLTmDLD2A1yB1B8sd
	 WmzA9opmfDxAupP8pZ8nk9byIFT4Z9JHRDxFVQfwiEAmdLS0isqefP3eAX8XnCPh1y2nd
	 uwEN+4ialLokmdePierLAVfbXFQyww9KtQpjkscDvRkKqe/jfh4ui1jWUHnNqP4H7iA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mandelbit.com;
	spf=pass smtp.mailfrom=mandelbit.com;
	dkim=pass header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=lSC2ixnG;
	arc=none smtp.remote-ip=195.10.208.40
Received: from mout-b-210.mailbox.org (mout-b-210.mailbox.org [195.10.208.40])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8AFB606A32D;
	Wed,  2 Dec 2026 00:21:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8AFB606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=lSC2ixnG
Received: from smtp1.mailbox.org (smtp1.mailbox.org [IPv6:2001:67c:2050:b231:465::1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-b-210.mailbox.org (Postfix) with ESMTPS id 4jfJMq6w7WzFpWh;
	Wed, 02 Dec 2026 01:21:27 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
	s=MBO0001; t=1796170888;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=g392fzJfjJjMRCGusDtSC/rN7bC/ONb0alpVjJwms7I=;
	b=lSC2ixnGx8iEwsuO75MISVFQkpGOSD1hVxUMnZ/PhJeA0tm6vNcJYxcDi3tXufgZaCivq1
	gtNajly0H02xiiK2AWX/ZATvr2Ll9D7Khq+NRLNrLY/3fj6eMCMkLpw9acPSsHRK/l0GEw
	RC2oidcXV4XX9cyro2GfkgFGMjgWTZvs5k/hO5C9DJ7uTmRCADIk3f4az0Yt6Z/8pLNErz
	i0peDpVVAzFCC1x17IDSg+RIjli6MGyZ5keO7NFQ99610Mjr1pKh+iDGSvyyBlus6BQF5O
	17WSVfujdYi2c5EgtGgnZML9gXkbzGMAKP5ELVHPSfulxDJNnHYWc6bkuTBAtQ==
Authentication-Results: outgoing_mbo_mout;
	dkim=none;
	spf=pass (outgoing_mbo_mout: domain of antonio@mandelbit.com designates 2001:67c:2050:b231:465::1 as permitted sender) smtp.mailfrom=antonio@mandelbit.com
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
Subject: Re: [PATCH net v6 3/7] igb: fix RTNL assertion when resuming from runtime suspend
Date: Wed,  2 Dec 2026 01:21:23 +0100
Message-ID: <20261202002124.3136076-1-antonio@mandelbit.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <179616363685.3146.13049074289378045040@kernel.org>
References: <20261130213740.3323814-4-antonio@mandelbit.com> <179616363685.3146.13049074289378045040@kernel.org>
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
X-Rspamd-Queue-Id: 4jfJMq6w7WzFpWh

> Does runtime resume still hit an RTNL assertion a few lines below this?

Yes, until patch 5. They are two bugs from different commits with
different stable ranges (ac8c58f5b535 and b75a1dea500f, 6.16+), so they
are fixed in separate patches; each one fixes the assertion its Fixes
tag introduced.
