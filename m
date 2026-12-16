Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.10.208.61
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797416542;
	b=ZvDf0spBiNuSieTDaqHmQtZ/qC8hqCqQIAOaV83cEZNoU6RxYbsiCHZyyj+uRwlOx/TT
	 U7zV+vQVRzpKcYEuWZ5qznCTx2A5gRTshYkrhnkawBlKMXTMpfyAPzio+fqkrbcE0P86K
	 vC5nU38sn4Ara0h5QeVnifS4EKry8DlNMDmwIT7hTPChRBYVNaDYsuYod1swHsBCwgg99
	 k3jtjkvIN5EffU6q3s+cXAUGgtXnsv3Uw0VGiQhgzdZf+xgL/bkJmB0kx6kqY0wAQeX5y
	 eqbnVCZSaRlZHlsqqFAVvt8KJHewfN5U5MBZdlwwglnMBSCJhPEXHBvEYDZQ0todVeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797416542;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id;
	bh=H51IF4OyBOtthaHa1Q+nhIXY5tngevsBqWiulo/yppU=;
	b=NJOUvbnLBlp/Om6JZ43FLZ7hM9WfkSX6liqfzyGY/nzFPP75TYXr9bycDQLe3thBMlu7
	 3+XvGIlVDZphdGCxd6fNuczbcYusZtPDDkQhFO7ZyrcZof9RJ19UdzvMNWkrm+Jcy9tt7
	 tKA58mmdcf2JV54v7DhaMB3TYn/WlGz9xHsZDUL+uZZMnC+SzCus7ACJJWWQKV1hAbAbW
	 Zvz0D9EiWAsItHV99GUBdrrMzgWsO06xdvLG91ncTcZPKEzrAmXLBIeADJ082KIQVGS4v
	 FjKDIg3x4w2uXjq1B985rUeomWpmI30C0oQRIMVV1IyBmDtnbUgp9cWbMR32l0XYwjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mandelbit.com;
	spf=pass smtp.mailfrom=mandelbit.com;
	dkim=pass header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=pOQU6fuC;
	arc=none smtp.remote-ip=195.10.208.61
Received: from mout-b-201.mailbox.org (mout-b-201.mailbox.org [195.10.208.61])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA265606A68F
	for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 10:22:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA265606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=pOQU6fuC
Received: from smtp202.mailbox.org (smtp202.mailbox.org [IPv6:2001:67c:2050:b231:465::202])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-b-201.mailbox.org (Postfix) with ESMTPS id 4jq92X3h80zLls1;
	Wed, 16 Dec 2026 11:22:12 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
	s=MBO0001; t=1797416532;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=H51IF4OyBOtthaHa1Q+nhIXY5tngevsBqWiulo/yppU=;
	b=pOQU6fuCRrpIZnD5LnYLuXbtjAU8vCDjT9Elnc78GnQ+Pprixb2frsRaspBGunQkXf1Jqa
	C4YFMuXP5/VppLG5bpgLLJrQpSqbjFXWU0udSVb9fxQSYMDtYYLa0OaQWox6CQXTx9Thi+
	FCUpf0IiSjnTtEz7M5Y4JXpQQ14Gc2hk5tLtgHutAx06ZWTtFmYFPTBwGTaHbasCtPIQdK
	xVBsw62UIlzC1dzXKEaSXnHNNgDTHthyJRg0ZgfY4Mo0kc3KWKzFFuWsLU9gp5TpLzGVvZ
	Dps4X7HcZiK70iQ69UcVKk/UIceJbyD5c1Gp6Nv6KwdfmeW6DTMwoi/qOt4yOA==
Authentication-Results: outgoing_mbo_mout;
	dkim=none;
	spf=pass (outgoing_mbo_mout: domain of antonio@mandelbit.com designates 2001:67c:2050:b231:465::202 as permitted sender) smtp.mailfrom=antonio@mandelbit.com
From: Antonio Quartulli <antonio@mandelbit.com>
To: sashiko-reviews@lists.linux.dev
Cc: Antonio Quartulli <antonio@mandelbit.com>,
	intel-wired-lan@lists.osuosl.org,
	bpf@vger.kernel.org
Subject: Re: [PATCH net v8 2/6] igb: don't touch rings that don't exist when disabling an XSK pool
Date: Wed, 16 Dec 2026 11:21:52 +0100
Message-ID: <20261216102200.2576340-2-antonio@mandelbit.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <sashiko-outbox-263833@kernel.org>
References: <20261210153450.1913294-1-antonio@mandelbit.com> <20261210153450.1913294-3-antonio@mandelbit.com> <sashiko-outbox-263833@kernel.org>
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
X-Rspamd-Queue-Id: 4jq92X3h80zLls1

> Can igb_xsk_pool_disable() race with igb_runtime_resume() and dereference a
> NULL rx_ring or unmap an active XSK pool?

In v9 the resume patch comes before this one, which now only handles the
missing Tx ring with VFs. With rpm_lock, igb_xdp() is also serialized with a
resume that is retried after a failed one.
