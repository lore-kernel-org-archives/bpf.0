Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.10.208.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797416540;
	b=qtEbviMTlYQk97VuyjMny3DY4Lwc/C5iGhiYBgnTlHmfNCM9O9CSIcC5Vn311uvskK8C
	 /r82Wn/nS+aFG+YIzNhBx1Hyf/HAzINpknDm6xsoui3FSx8muThOs43eTagRzS4q9GBbR
	 kj3GFuRPnSqIxz+cNQJ6v1jHOGiRAScFbNnkpCie/QaQsPE2/mn33hDD1w8bfj34zjtmZ
	 9oV3eJsloKX3Lf+X9d5S/omfBo6CTdLwdWN0Ebwp19Gkpx9DCQrJDqSIUkE1kgPRDQwr+
	 ws7DAFsxNxQDdy2vtVnsc7/8o+BxPzd8zSKshaLCW6UZF4SpR8WTbGKDKaBVSvr/zzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797416540;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id;
	bh=OKSiNpnA0isEdkpbQEuCivsWD/t3HESW+XRrkQ1rh68=;
	b=z0DsfpqiDrcgCGUcQoGMzX5s/dg4EYxZWr3DC+ixqJ0AFPrZUTC6pUPbar6Ctj7BDIHH
	 CzjyoOZFL/nBkzSdpr/FI2s3oJwT0bHcCwaxS6YcYHMe8CECdVBHLRyWZxjXOt1/dDIoG
	 w1hGDsc6MSrfsmtJW9hfra4BHbzseSEeDnJ3XrXvfef6t5pao2ouXBJMuBBFvyuNlUT0o
	 sVIzAknFYpJB3xAotdKHfalZxjczCd+EwX5yIcgptkUGhKuyj50zYzQF3o7OHxWaY1jml
	 FICH99LAp8TMZ2vAXlRSMHhazbpoItfq1EtSUKmjMcFxiA0JFujjAdYDPlGuGY9YjtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mandelbit.com;
	spf=pass smtp.mailfrom=mandelbit.com;
	dkim=pass header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=WLWtkDuS;
	arc=none smtp.remote-ip=195.10.208.55
Received: from mout-b-110.mailbox.org (mout-b-110.mailbox.org [195.10.208.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E858F606A32F;
	Wed, 16 Dec 2026 10:22:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E858F606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=WLWtkDuS
Received: from smtp202.mailbox.org (smtp202.mailbox.org [IPv6:2001:67c:2050:b231:465::202])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-b-110.mailbox.org (Postfix) with ESMTPS id 4jq92b2rhGzNlfr;
	Wed, 16 Dec 2026 11:22:15 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
	s=MBO0001; t=1797416535;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=OKSiNpnA0isEdkpbQEuCivsWD/t3HESW+XRrkQ1rh68=;
	b=WLWtkDuSRoJHLKRtKwAhDlwLiTgLjgzCDQTRSzhrUQZQ3smKB0o/aMcMdbCNufi/5Qwd1K
	a0/wSU0yFD/5Y1aOA/GwwDhTR7U5reYigcWJOm4mSrW8uOE5Tvu1VXYwQKrO6W6KiK46Xk
	XqYI4l+duZDqepVNzxwXANqQFQa/wxVbRx3N4ZW4jBYHTknVJd1fisDVUTxeyo5aU8UHUz
	cTrADGVm4suI/fMU1/xyEvewMZZl5E40vHJPae2K2EohSKEKlwcyeMKqQyH1mNqoJAk92q
	+Ws4dVHy+0axhJPNE4KVyis8EacSPbwc5qtnGbfDhhZ5PLdySpTLQ8ygB8znlg==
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
Subject: Re: [PATCH net v8 2/6] igb: don't touch rings that don't exist when disabling an XSK pool
Date: Wed, 16 Dec 2026 11:21:53 +0100
Message-ID: <20261216102200.2576340-3-antonio@mandelbit.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <179726491677.3136.10547350945920181271@kernel.org>
References: <20261210153450.1913294-3-antonio@mandelbit.com> <179726491677.3136.10547350945920181271@kernel.org>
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
X-Rspamd-Queue-Id: 4jq92b2rhGzNlfr

> While the device is runtime suspended, num_rx_queues is 0. This path then
> skips the ring teardown and goes straight to xsk_pool_dma_unmap(). Can a
> concurrent runtime resume pick up the pool while it is being unmapped?

In v9 the resume patch comes before this one, which now only handles the
missing Tx ring with VFs. A backport of it then doesn't add that window.

> Can this load of rx_ring race with a runtime resume?

Same answer: closed by the resume patch, which comes first in v9.

> This isn't a bug introduced by this patch, but does this gate cover a
> runtime resume that fails?

Handled by the resume patch, which comes first in v9.
