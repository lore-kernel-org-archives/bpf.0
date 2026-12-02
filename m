Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.10.208.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796170920;
	b=vCQnV1BPL5qGY3/fRESkfhfLLfst+jv5eJiZ2f3YOjEkvk45YhSm8dvdEHSaq3gQUKmM
	 4xn961qNin/tJdUgQ0nu+3dI3gb7H4CF1XM7E+8d4PftxZrht9+F52yCLJpoqoaXeL+Dc
	 vEq+uLweMjVwJMegRdpVdS7pMuybSdPV9dALETEtGUeSfSqrNpFAbifYTcsL/w8AFLV8P
	 TDZtAf52cG7PnEi+eFwnphgTrBfu5pa2yDXcgtR8YBO9upsnPNG3cG+Q8IkAAqOE0O1AX
	 qpm6pAEFkGy1hAZqceRElCre7iYASxlMyIoEThYK3vW7AUfWongQty7O1l+5GBej7fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796170920;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id;
	bh=UPFn6FVuB4FqVOJohqEwI37Em/SIgS5z3j3dc/ksgCo=;
	b=IDqXAjYukYoQZU+cF0ldRBMjUcdrqGNBq7Q0i+trcdwsV3lpFo9necEvCY2mDcY0WeZm
	 YPeAZwtYSEYtS4LKTRsUgWOQ/Qq3iItNg+3m2p6fKStvQUzg1p8lcebQf+4ji6715V5yv
	 icM/VDZRT8ynagQh4rTGdF+7vfxl+SxP+h0eTsuqdn1L05Gc2W9cj/F4CQLQj57KPvfYs
	 68MsplI9bu6bX32i76vEYsb8G4JJJmZEFi0LDS981mzj1ZMxjfjzFL5TlXxg7hZvLKVoe
	 /rY86uVeNBDFUGvQp7scVOUgIYdUu3sSu6p/SFovYM0Y9vh4ZjWCrVc4z8fyP6fvYcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mandelbit.com;
	spf=pass smtp.mailfrom=mandelbit.com;
	dkim=pass header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=X2X8pwfB;
	arc=none smtp.remote-ip=195.10.208.52
Received: from mout-b-203.mailbox.org (mout-b-203.mailbox.org [195.10.208.52])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5828C606A31A;
	Wed,  2 Dec 2026 00:22:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5828C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=X2X8pwfB
Received: from smtp202.mailbox.org (smtp202.mailbox.org [IPv6:2001:67c:2050:b231:465::202])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA512)
	(No client certificate requested)
	by mout-b-203.mailbox.org (Postfix) with ESMTPS id 4jfJNG39rRzLm2s;
	Wed, 02 Dec 2026 01:21:50 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
	s=MBO0001; t=1796170910;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=UPFn6FVuB4FqVOJohqEwI37Em/SIgS5z3j3dc/ksgCo=;
	b=X2X8pwfBVlST/1zFPk1DQ8sj11utSmNYe1C95SKAbUXoLMPvqgIzXdB/2Lr8ZGVGuuiXhK
	ozwxiGVmGyI1ONIUeN1sf7z01ySLXcBvHcEX5ksgJyriw6wqXgujnhbNWg9n8HQAzRCAcJ
	gf2IxQXftVA7nXNM1KQ+Jk1DXQZ3V1IQ8AM5cfwXBjU4ayMUfnfY61D4n7ioWQL4ZHP1lP
	qXAh0SywlyqkiOrYqCorpoJUD/ZbjOJX4ZhL8EyzR0MHtgGdU0ut4Kck8wZcLYRdddXBax
	WxFM6bU/Rf2XpdzspESbSnWuRNY/8zF0YijsmNI7+YRk3TkKKNHU+DXR7XQQCw==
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
Subject: Re: [PATCH net v6 4/7] igb: keep the stack's Rx queues that still have an XSK pool
Date: Wed,  2 Dec 2026 01:21:45 +0100
Message-ID: <20261202002146.3136938-1-antonio@mandelbit.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <179616363905.3146.10706452251262063361@kernel.org>
References: <20261130213740.3323814-5-antonio@mandelbit.com> <179616363905.3146.10706452251262063361@kernel.org>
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
X-Rspamd-Queue-Id: 4jfJNG39rRzLm2s

> Until the next open, can this leave the stack advertising Rx queues that
> have no ring behind them?

Yes, that's the trade-off: the alternative is a pool that can't be
disabled anymore. A copy mode bind to such a queue in that window gets
no traffic, as you say; I've left it like that.
