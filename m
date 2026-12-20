Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.10.208.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797798429;
	b=qIIfsxTgThiQ1E9HRnHWEelPpgBhszwurZ0w5nah91dHcSSASkxX4BOzta644KCSvNce
	 NpBM5eOs7eZMA4vkf71oS3Jwww801mskFF0hOcCerlv837d1lr4KWiq38EzDF3HEek6Fh
	 Q9/IjaWmgYQRMiiQU+GgmeA2EPufMnPsGML9zL+POBISqbgK9HasF00tqKFG9O0eGs5PR
	 GhssWMPtj8hzZTsiDEpoU4UvJWnwYwqxu5lun6A0mQcy4bLb3YQLNaQ0i/iDP+Hebm1/S
	 mPyfhbNTwNLUQOv5a1fFNtXK3l3EtlxPiCTlg0BPkxtagliYnbCR9o/RkwgKT9DI2YQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797798429;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id;
	bh=3+zlnTVfCOPQZszZ6bS++JVLcKOnMdGF24FAgF2XELU=;
	b=bdsIZH4ErRp8iJFdnT5KjaoJJq/vIDTeG3YSojiMPkqtjre0IbzzxDULS+orZ5yV1Ewq
	 Z5NEDtTrtpODzqIdvX03LgP5pa/+fixxg9J77Ec8sbjQ3cCJopFi+K5sfAcNAodI/JvYy
	 QWyDMibLPMbHBi4jaWScKLQtIRCB/U/RkC+997LPFc9BdcDfP8Ddl4zXjMLF06UhtROTc
	 LqtwUAE60xEm27+7aaXlB3Qgkn56Q2xBCna/eLLzr4E/QqC7E9Jin0N4RH1RCFceMRAjU
	 fFRbiXBIdTldRUtUxonF4sisAQJyZFgmHDMh0pdObYKr8tGmLGimsJEKHCEAzju1mdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mandelbit.com;
	spf=pass smtp.mailfrom=mandelbit.com;
	dkim=pass header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=xsOc28XM;
	arc=none smtp.remote-ip=195.10.208.51
Received: from mout-b-206.mailbox.org (mout-b-206.mailbox.org [195.10.208.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8CE0606A334
	for <bpf@vger.kernel.org>; Sun, 20 Dec 2026 20:27:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8CE0606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=xsOc28XM
Received: from smtp2.mailbox.org (smtp2.mailbox.org [IPv6:2001:67c:2050:b231:465::2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-b-206.mailbox.org (Postfix) with ESMTPS id 4jstGW2QsTzMW;
	Sun, 20 Dec 2026 21:26:59 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
	s=MBO0001; t=1797798419;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=3+zlnTVfCOPQZszZ6bS++JVLcKOnMdGF24FAgF2XELU=;
	b=xsOc28XMHJ+wQ+NKW7dU++MMsrHO/35LGbXF9yzQJxom5bNxbZO4ooSWa1oVpBldI+lzyc
	ldUL2h+V1Gw+DQ+qoizna0nBPoJnn5/6/+zlXMMdaB4P6sCWv9TEBX3uhi9uSUlm0YGI1h
	IeXhaL6JILf+kvqAyMv8Q8ocuMubYShcJ0ZxhCGHxMgCbtj2+2y8Y+SiTX9BvtXDw8CTow
	v1O6kooSy7lLMGI3KO80/6St/jRhjnMJ2YiuvIDIfgWL638JjU9enOGHK76Y8p7IOGD+Fx
	vYCQNr9FdqcRltFJXC00kmtpWPC1gj3B+IDufeINSjw2qU8xLqOkVyrkhqr/jQ==
Authentication-Results: outgoing_mbo_mout;
	dkim=none;
	spf=pass (outgoing_mbo_mout: domain of antonio@mandelbit.com designates 2001:67c:2050:b231:465::2 as permitted sender) smtp.mailfrom=antonio@mandelbit.com
From: Antonio Quartulli <antonio@mandelbit.com>
To: sashiko-reviews@lists.linux.dev
Cc: Antonio Quartulli <antonio@mandelbit.com>,
	intel-wired-lan@lists.osuosl.org,
	bpf@vger.kernel.org
Subject: Re: [PATCH net v10 3/5] igb: fix RTNL assertions when resuming from runtime suspend
Date: Sun, 20 Dec 2026 21:26:51 +0100
Message-ID: <20261220202653.114253-2-antonio@mandelbit.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <sashiko-outbox-278094@kernel.org>
References: <20261217154909.2455384-1-antonio@mandelbit.com> <20261217154909.2455384-4-antonio@mandelbit.com> <sashiko-outbox-278094@kernel.org>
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
X-Rspamd-Queue-Id: 4jstGW2QsTzMW

> Can igb_rtnl_resume_task() race with system sleep resume on
> adapter->num_q_vectors, adapter->num_tx_queues, and adapter->num_rx_queues?

Right, v11 cancels the work item in __igb_shutdown() for a system
suspend or shutdown, as a system resume sets up the queues itself.

> Does skipping igb_set_queue_napi() during runtime resume permanently break
> AF_XDP busy polling when an AF_XDP socket is bound on a runtime-suspended
> interface?

Right, reproduced: the socket got NAPI id 0. In v11 igb_xdp() sets the
queue counts and links the NAPIs itself after resuming the device, with
RTNL held, so xsk_bind() finds them for a zero-copy socket.
