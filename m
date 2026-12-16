Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.10.208.62
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797416545;
	b=gV7JYL07d9Xubs6O5NqHBfKULuIF56Jz9NdH8KJAmkGbteDVf3r8Ln5ILNgVoi0ISOT/
	 2L94bLbRatPPz6IrqsEUY7fbL1iDA67L0QaTz3ak79qTQZqm+B5ji117UhgPMIoJluX5P
	 lVOdhicu2PZbmmPxNWXewl20yJpQHHZjKkhp3Onar0YT74acijrDqfdM392UNIfgYldyB
	 kay39LgCYbDRnrMmlm1eDEe2ljnAplUHxIMuUKZwB4U1Rk2PbyVgdShlOog6G0U8X+rcx
	 l5efFaRDqatBKyP2jjn+NdNCUv5QvCmMeVES3ZQi6626PWnDQjKDIUiACOa2v+7U/Ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797416545;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id;
	bh=TOBc851KouRXP+5CNXXZPHrfAzKSoBqXffA7GFK1aDY=;
	b=miq85EdiqXaBFZ5bKMdIyzqsf7JIueo22OJQ9mQVp0biIA77hglKKW+yKB5cgoUuSy/H
	 D1f+repArZiV2NAqhhAKVg19gCLBVgk2VbCVLmR9KpyNVfuvydYrqpmbeMTTEsD9ZgxXX
	 vOira/Sh26P7o/gX6yQs3767QPIK/SCMkkyKGDOE5X72MGleZYgVre4R3coGN80QX2cgW
	 d7elldKcy5JUjaCyyvqHYnB1zqLqCMrRsEUWQdlVY3bEkDDX2fpSAMlDxu8ue+dZjHBHN
	 SsWoeroHlxiB7Y88F3S/MSZ2fWYlAFdwlt8vPf9cVR/kixQdLT2VcjchHvj37Fg/Xuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mandelbit.com;
	spf=pass smtp.mailfrom=mandelbit.com;
	dkim=pass header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=Dx+lqvxw;
	arc=none smtp.remote-ip=195.10.208.62
Received: from mout-b-202.mailbox.org (mout-b-202.mailbox.org [195.10.208.62])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFD17606A68A;
	Wed, 16 Dec 2026 10:22:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EFD17606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=Dx+lqvxw
Received: from smtp202.mailbox.org (smtp202.mailbox.org [IPv6:2001:67c:2050:b231:465::202])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-b-202.mailbox.org (Postfix) with ESMTPS id 4jq92j5H6RzKn31;
	Wed, 16 Dec 2026 11:22:21 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
	s=MBO0001; t=1797416541;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=TOBc851KouRXP+5CNXXZPHrfAzKSoBqXffA7GFK1aDY=;
	b=Dx+lqvxwaIj84bXofeujnetcTTpxE50VdEu+inJd58gWBqcAcqLaT/hnQjUOMEc0QPDYR6
	9p7rMJ05RnkH1mshDO+UQQMjZgCxeB3aPFGwKNXZfUP/CV1h8txX0FwRk7Sqa7ksJl+Yk+
	8+ZvEIaBEgTIZdhChO8FDszNxNa6/Z/j8ubrn8tbkJNlKYTz8sAJWlhVdw/EM6QTyJPVkE
	rT2fduY9X4//UC9UkIb2C8f1W0ppDzFYaRwwOFK+Wa1/SPoSYGYnEq14O3492MBxvcKLSd
	evQd25FfvNywbhekM9t1vk7x02OSMYmzO3Mc1gkqrW5dweON2YTrf67wN3mUPg==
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
Subject: Re: [PATCH net v8 4/6] igb: keep the stack's Rx queues that still have an XSK pool
Date: Wed, 16 Dec 2026 11:21:56 +0100
Message-ID: <20261216102200.2576340-6-antonio@mandelbit.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <179726492077.3136.16885153671533017453@kernel.org>
References: <20261210153450.1913294-5-antonio@mandelbit.com> <179726492077.3136.16885153671533017453@kernel.org>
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
X-Rspamd-Queue-Id: 4jq92j5H6RzKn31

> This isn't a bug, but igb_set_real_num_queues() tells zero-copy pools
> apart from copy-mode ones by reading pool->umem->zc. struct xdp_umem is
> defined in include/net/xdp_sock.h with the AF_XDP internals. As far as
> I can see, no other driver under drivers/net/ dereferences umem->zc
> directly.

Changed to pool->dev in v9.

> This isn't a bug in the series as posted, but should the commit message
> name its prerequisite?

The v9 message names the patches it needs.

> This isn't a bug, but this comment says Rx queues that still have any
> XSK pool are kept. igb_set_real_num_queues() only keeps a queue when the
> pool is zero-copy:

Fixed in v9.
