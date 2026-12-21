Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797867598;
	b=WLpfiPS3fXRNdZ2wXWgLl0RiGaGMwWAbG/mud3slD2ZyrtbPW0hiq2WWWlAoEGvr8nfC
	 jokcUbg5SRFiunMwck0Qx7WZGbsoEixAkq4vnvCuMPy7aMMtIFyx74qx41zIeZB+jNQAj
	 7aNSmmf5Y/NuPJ4KPPpR1SZCeH1gveug/gEDH4QnevG8wTeCABSdBWobhfR0fBVwHzbyt
	 LA8jZRxGzATItU4HwBL6Lf1luiPw8Gda+6OKp44qsNiblgEU2Fj6gEcsjiZwakE1Ez1bM
	 CbIS4s5iHR2jBrlKegGbEU6jn6gjVbpRtjgAA9LeG1hkftryW1aqQ2K9aZB9CU56vqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797867598;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=MOkAGEpzNKvHg7FQFeqRnsUDjDSUvJR1OAhKlkRxkMo=;
	b=2df+4OhhQ7sc4+OMaaLqPccLgkp8jT36rFVC+xKehfcYfDpfORZdFjRU/zeFBYPhmUKk
	 +wksycMrw+j7corP7ZaqfG6tdLcybi7wSWXsptmS34aRFQ531tOyssqBmKVteN9UzC0B2
	 mknWxOgJzb/kgfZ9lAGrUoyZhp0Bo7UABZSthpuBRa7uWbGzfG+sE7+meEREvN5qCexUd
	 zpwHOUceYGmRcRBMSK6egM4q2fBk39xi+tx4PJiL+bJcx9/IeW/uzbqQKiIbA07BtcBKf
	 ZNLBamJrXBCD1+sGQyytACbXY3agBKBPA3PKwUgEV+tkJ31ATcIrqjhXOGpTSXlsLQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nj5LArcg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8B38606A685;
	Mon, 21 Dec 2026 15:39:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nj5LArcg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 64CC51F000D9;
	Mon, 21 Dec 2026 15:39:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797867597;
	bh=MOkAGEpzNKvHg7FQFeqRnsUDjDSUvJR1OAhKlkRxkMo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nj5LArcgi1G5/crN69bPkNx+QKURrHqVkt5jk9LbPG55uEa31fqXlJ+ZW6pBU3nqO
	 4/5wkLHbfNS0lzd0GjpM70dPRCLfyk9KDfeYKFxnQ6VbE+Bs6Lf8+xEX+QgnC5CF7G
	 vK945RHRPIog49H1ZE40HjbT8QrUHF7k8Dm97Rzy7ntn4c2bgiOqs1BM8aAJBld5GW
	 DjO8nI353nPRiMigFu+95x9x9OdLkpB/z1gWzR1a/n1xIgr7KJNhhkPbYB58x+NnMy
	 zc7xhNWb525NGSSib5lHF/jpsF0tMnIuBOOnO2tdNxxQmYBRbzTJWP+nJnLS4/lz8m
	 gPE40yJ2EpK/g==
From: Jesper Dangaard Brouer <hawk@kernel.org>
To: sashiko-reviews@lists.linux.dev
Cc: Jesper Dangaard Brouer <hawk@kernel.org>,
	bpf@vger.kernel.org,
	netdev@vger.kernel.org,
	Jakub Kicinski <kuba@kernel.org>
Subject: Re: [PATCH net-next v2 3/5] net: sched: limit dev_watchdog() scan to real_num_tx_queues
Date: Mon, 21 Dec 2026 16:39:54 +0100
Message-ID: <20261221153954.316268-1-hawk@kernel.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <sashiko-outbox-279475@kernel.org>
References: <sashiko-outbox-279475@kernel.org>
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

On Sat, 19 Dec 2026 13:20:11 +0000, sashiko-bot@kernel.org wrote:
> [Severity: Low]
> Does this introduce a data race on dev->real_num_tx_queues?
[...]
> Because smp_mb() in the loop acts as a compiler barrier, the compiler can
> reload dev->real_num_tx_queues mid-scan after seeing a stopped queue,
> causing KCSAN data-race reports and an inconsistent loop bound.  Reading
> it once with READ_ONCE() paired with WRITE_ONCE() on update would fix it.

The data race is harmless. All indexes stay below num_tx_queues. If
the limit changes during a scan, that run only checks a slightly
different set of queues.

I will still fix it, because KCSAN would report it. This patch is in
net-next as commit 52fef62dbfa1. The fix, with READ_ONCE() and
WRITE_ONCE(), comes as patch 1 of v3 when net-next opens again.

--Jesper
