Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.10.208.61
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916855;
	b=nxNp7EosLXi1Bjb5JdVOffOjykqkNtstmKhgi5XC0BVzVWZZucdgb2/TFK9SjdJXFmyr
	 Pm9Zxp7TMWVmbVCngywoKib1XaBtBa/RjahZgJNSDA63HiMBpNamGwufqQREqwKAYEigb
	 ijnONToX3idcR7t5rl7a48WKpbHba1PGlzjXDF0EBU0KuVaHW2GDuYrsgZYKFoD87BuPq
	 xMAHH0eWD79Y5xwPu9phduzvQvhQyZe0xD85WEjJkQqfLtKkiEn0NMkwjBJVx91QnFqQC
	 IQl0ON/gc/N553zTe4GGv+lASDx2gvWtItvXncCTa2ywA6HB8i43firh5W880bgHHPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916855;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id;
	bh=TFTmR8HLdOFwtdY7PvhYhyFPjs/+GBtPE2+CLybOwFQ=;
	b=0HYbxcHoYIO04S2GF9zAxyGDzkME94LBz5rtRDU8UAnScM6Qft0rcBYw/6Nzl62pOc+2
	 a1cyid/uWOWHzU4MsR29nGqt7BpNhsPTCGjYlDwOiWrHzXZQbAk3nopLh05SzRq9iwjes
	 brm2JkwjeCJsbfvrvRRlDYVEKuKXw3J6h/PTHOlu5bqzKoK/bA+NireXILLO59SPnvhN7
	 Wb9EhrpBKPPEY8iUO9FwX2rbeWgrIh82SDDTdfkwLvBzWfMUxEiKIFIg3clUz1J1bOSVV
	 uLx3Zm7JiyLIKZW00sTyweLirQerUPZCwvtRM+BYkjOyuL53RJmFdBBgCFY+hHDuesQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mandelbit.com;
	spf=pass smtp.mailfrom=mandelbit.com;
	dkim=pass header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=PkxFqsTD;
	arc=none smtp.remote-ip=195.10.208.61
Received: from mout-b-201.mailbox.org (mout-b-201.mailbox.org [195.10.208.61])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A45A8606A32F;
	Thu, 10 Dec 2026 15:34:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A45A8606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=PkxFqsTD
Received: from smtp2.mailbox.org (smtp2.mailbox.org [IPv6:2001:67c:2050:b231:465::2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-b-201.mailbox.org (Postfix) with ESMTPS id 4jlcF909nvzLlTh;
	Thu, 10 Dec 2026 16:34:05 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
	s=MBO0001; t=1796916845;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=TFTmR8HLdOFwtdY7PvhYhyFPjs/+GBtPE2+CLybOwFQ=;
	b=PkxFqsTDeqAzU268X8D70bmyKdeMV9Wass9CYEKNLrD+WwDN7kzCQqloJJpB4tH7kDdhG/
	p43Na2XuS5KGEqdZ13/2pfoc6IT/AA3PXG2kqBJ+K9P5ox3vDPbBKVChPQAjWXG91N63mz
	TIat6o9zTh2iT679W6ir2LTz285lbsWEzKV5qbd/lmAZYayE6irPskkeUU/0i0ZwbeQMxZ
	R5OejVhCx4N28GfcrtFxGis4hKqCYTI2RD8Z7ER4Ga9nzhFJckPqCKQTcDGZflmSB+zUNF
	5Yk5/M91TPykVJQsGUX3GGc+MJjSP4ZOAlw4eatLMZcJtcYl6ZjT4jScBs2weQ==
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
Subject: Re: [PATCH net v7 3/7] igb: fix RTNL assertion when resuming from runtime suspend
Date: Thu, 10 Dec 2026 16:33:51 +0100
Message-ID: <20261210153355.1911412-3-antonio@mandelbit.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <179625985176.3146.14979962176226526203@kernel.org>
References: <20261202002317.3140591-4-antonio@mandelbit.com> <179625985176.3146.14979962176226526203@kernel.org>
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
X-Rspamd-Queue-Id: 4jlcF909nvzLlTh

> This isn't a bug introduced by this patch, but the commit message relies
> on the MSI-X to MSI fallback in igb_request_irq(). Is that fallback safe
> for the hardware queues that igb_configure() has already enabled?

Pre-existing and not related to runtime PM; it will be fixed
separately.

> Does this fully cover the RTNL assertion on runtime resume? A few lines

Merged with "igb: link queues to NAPIs under RTNL after runtime resume"
in v8.

> This isn't a bug introduced by this patch, but this check uses >=, while
> igb_save_cbs_params() and igb_save_txtime_params() use >:

Right, pre-existing and not related to runtime PM; I'll send a separate
fix for igb_save_cbs_params() and igb_save_txtime_params().
