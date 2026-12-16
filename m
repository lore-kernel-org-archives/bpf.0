Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.10.208.40
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797416557;
	b=ZRfTXaozcAPbb0MEI7d/SERlxrHKM4HYS3Q7mYebsVXxyOg0Sp1kEQ8XHwXrMvFGt/Vt
	 eXd0sWogCOSIJ9TgagbLAK9EIkSaI9mHfOxgJbAwswJz+s3Qn7hgDJVvqqvtJGHrjr4X1
	 +rlKwkkiH3nei4oG261Jlm4T0dMF42PxdKP1r+ktcHA5u1adCaeXw7z/XSpSyUKtZrQLH
	 Q8pm5SPMf2DGOdlceHVCb/OODGoPIO5YK3ywfGUiqCjDC96djGrUfEVaBaoztCSkCT6eq
	 +BIqioC83Fy5ZMd0OZBD/EUvlBMqpUffdb4pGHfjO0ohPa9N7GnwPnoC5AQGffrK5+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797416557;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id;
	bh=IKUqrx0Mlmcl2xK5n0UHGIFrltSCzT607VMcr0ESx4w=;
	b=A4iY0kZgLiRcnZOksmT6QMuOOZz/Rbi0UOpzYP6PAIs8SG1urDUnJr5pCQyoG+JuzRgD
	 pMMqMVJZQYa3W75h/PDvTXgaZO+AuN1XqWCpn1MBJ8tMLyfeHZoLXYY9l6zvr36cFcaio
	 Zzd5osDKE9XhymkqsjP4Hd3890cqMeSdelWwOmNxNJUqibZKAgVzkq8SbNeDnGgB1Co/i
	 bkg61bm2fd6chFuxu/xINdSEK6Yh9ZEfMnfjp/aeXYoDrbSuDuVuyDXuhUdxJUp80UsOT
	 Fpk643aNlyQgQm/aoQj2AKcsP5ZKUgA5YuXKogkOf9DQEWwhHUfDlTR+Wd2T59Ugupw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mandelbit.com;
	spf=pass smtp.mailfrom=mandelbit.com;
	dkim=pass header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=Wnb+WSOR;
	arc=none smtp.remote-ip=195.10.208.40
Received: from mout-b-210.mailbox.org (mout-b-210.mailbox.org [195.10.208.40])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B30F606A688;
	Wed, 16 Dec 2026 10:22:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B30F606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=Wnb+WSOR
Received: from smtp202.mailbox.org (smtp202.mailbox.org [IPv6:2001:67c:2050:b231:465::202])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-b-210.mailbox.org (Postfix) with ESMTPS id 4jq92r26Z7zFqYM;
	Wed, 16 Dec 2026 11:22:28 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
	s=MBO0001; t=1797416548;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=IKUqrx0Mlmcl2xK5n0UHGIFrltSCzT607VMcr0ESx4w=;
	b=Wnb+WSORg4yI2pQb3mz2e6SbrPZbsu9KdF8+JGGqbC47NRT1kbTWfjxeUHeCrbaKhGLaAS
	YodxmUihOOq3Kfuso+zhACvYJYP8fmYpdE1nIHVEud3Ct+aSo7zUxoZ5dE/KJB0//9Ly/+
	xONFkgg1LtuK/XQxF7eof3qs8JcMu13lqw5hS+RD1BbukVpBIdbRhdSSqTNX/lQ4A3wTFs
	1/Xj7ijZQlLt1Hnbw2VwWDf0vaeYqFtzwerIYZsDg7u+s9NNUJzuFuEXpl8jIhWaGGgSYG
	hwqGRVnEseM0Feghr+wZRHx5c+4RURu6G0CbfSDUFXGbf7xADCMCs5PwD+bcAw==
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
Subject: Re: [PATCH net v8 6/6] igb: only allow runtime PM if the device can wake up
Date: Wed, 16 Dec 2026 11:21:59 +0100
Message-ID: <20261216102200.2576340-9-antonio@mandelbit.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <179726492490.3136.13972234952777317949@kernel.org>
References: <20261210153450.1913294-7-antonio@mandelbit.com> <179726492490.3136.13972234952777317949@kernel.org>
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
X-Rspamd-Queue-Id: 4jq92r26Z7zFqYM

> This isn't a bug, but the comment gives only one of the two conditions
> for rescheduling the suspend. Should it also mention the link state?

Both comments refer to igb_runtime_idle() and its conditions in v9.
