Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.10.208.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916852;
	b=00XfCXns1jFF57iD6Vrj5l6VfvFYSm6J4Ob+wAFM6Oz5bQliGYsbHyZHAJ+LGODlZe24
	 3Uxn/CAr0oIIbrRlK7xS7onXvDoKl77d0MsIGfe58sPQdLet4UCEOyfI4ovVj5FwaEd57
	 DMDdX7OtYne3wgCzkXwFarmKh+16fXw6iyeMSTz9BdwaTX3ASdKMZZ+w23twsYx+kO1Tl
	 5lzxZRN4Tf1sorEbmD5I+N2YXjwK7gw+2RETqXog+06FXuswJ0SooMfZFuo2AfMTJ26ID
	 uoxJHZtmNSqCFiGhJqZ6NS54tl/NThM+5mqJhs+uLMK2y/3mFuPxyEKP6bZgmQCVKTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916852;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id;
	bh=4GmE1wdRjGVoArUuiQ1KNAkH8bEMVNV++SVz1BENeTw=;
	b=zCc5RnesIAqM1+V+A7ae/iPXWtg8wX+ibbLeK6wU/y9LZ7ieYXZABwVRj5YxK9ZEfeuN
	 /33hgGR18YImolYZYrrzsMNczSNnZOSPz01KH2TNOXL7duvYIsqOurP5bTXNV2dVdV3su
	 0vMMVMAcAAR6HPDhMs3f5aTlb3vffTm1N+q9p/uLsBZRIifXezb5aE2tas0PygvAaZuou
	 eUBaEvdcQkjnsn16PCKAgJPAvJSxmOw58zYuLwAjZ30uyJHK5E9M3jk04Tp4ZN6+UWoD6
	 qOO1wIzSI/sRkb85xY0ClPZhs/Jlbhm4WXu+1ox6EYH/f6BTJfDZbda4M4I01i2cWuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mandelbit.com;
	spf=pass smtp.mailfrom=mandelbit.com;
	dkim=pass header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=MHHkIlRX;
	arc=none smtp.remote-ip=195.10.208.51
Received: from mout-b-206.mailbox.org (mout-b-206.mailbox.org [195.10.208.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74ACF606A327;
	Thu, 10 Dec 2026 15:34:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74ACF606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=MHHkIlRX
Received: from smtp2.mailbox.org (smtp2.mailbox.org [IPv6:2001:67c:2050:b231:465::2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-b-206.mailbox.org (Postfix) with ESMTPS id 4jlcF72VzzzNr;
	Thu, 10 Dec 2026 16:34:03 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
	s=MBO0001; t=1796916843;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=4GmE1wdRjGVoArUuiQ1KNAkH8bEMVNV++SVz1BENeTw=;
	b=MHHkIlRXQ3AgNNrsZALn7oQGmHECMb04jYuX7seSjH+cBXhJ0Pw1FkyqWbovjBh5lCbm7o
	LJ1qzwvHaK8jrCjJimBhOq8YIy5Ma6LNOgpxMqH8sFVyEzmlhtzruwy4kpPfCrwyChZOhA
	/3eoNWDALkw6aL70YY5/Rcxz2BIn0ogLAgOudI+e4+KCGCM6V0UVvd1Ggpee6wIhCrN+tk
	kqWOUA/OJdtJSz0pIBygDusBWZCZ6+n4rajVVzFsbHnFIVG/GWBFJkqq7qnsIIm7dvw8Pu
	qCy7CpuVwhLI6Y3H27nc1ELNlHiRdBx8Ud+B6LYXlgDA9Q/jBPv3mHL7GPAxkA==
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
Subject: Re: [PATCH net v7 2/7] igb: don't touch rings that don't exist when disabling an XSK pool
Date: Thu, 10 Dec 2026 16:33:50 +0100
Message-ID: <20261210153355.1911412-2-antonio@mandelbit.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <179625984965.3146.15250464225643049078@kernel.org>
References: <20261202002317.3140591-3-antonio@mandelbit.com> <179625984965.3146.15250464225643049078@kernel.org>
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
X-Rspamd-Queue-Id: 4jlcF72VzzzNr

> This is a pre-existing issue, but with this helper an Rx-only queue can
> now keep a zero-copy pool. How does igb_xsk_wakeup() handle such a queue?

Pre-existing; it will be fixed separately with the other XSK queue issues.

> This isn't a bug introduced by this patch, but these queue disables are
> posted MMIO writes that are never flushed or polled. Are synchronize_net()

Pre-existing; it will be fixed separately with the other XSK queue issues.

> This is a pre-existing issue, but since these blocks are being rewritten:
> does the "Rx/Tx share the same napi context" assumption hold when

Pre-existing; it will be fixed separately with the other XSK queue issues.

> This is a pre-existing issue rather than something introduced here. The
> new gate catches a missing ring, but not a ring that exists and has no
> resources.

Right, the resume patch later in the series covers it.

> Can this check, and the num_tx_queues check in igb_xsk_tx_ring(), change
> under a concurrent runtime resume?

Closed by the resume patch later in the series, as you say.

> This isn't a bug introduced by this patch, but look further down in
> igb_xsk_pool_disable():

Pre-existing; it will be fixed separately with the other XSK queue issues.
