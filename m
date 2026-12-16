Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.10.208.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797416540;
	b=FjFrE8zOnWEIiTb8kRiUykg0veKYhKbO5mqvppudJxEXMnc+9jinTeXS5dehBrSMdYAP
	 a4uQcx0Z1Mh3MCYakjlaWKWW0oWrCCMJswoxE+Q9hxF44lZKqK3mnczZaSdAxFrvzLhTD
	 GHxilEw5coaOIpMhEXnS3dO0j6TV7ewfuiM/lgAvOXuGa+b0Z/LbI2qzMBQbMK+3jc9f1
	 2j4Tm9ettnnZZFpTbeFcXXez13oWs0r0d8cEckzIJsJQ0AfoJ8t/o9awY4vnWegJdyko/
	 A0UsZbEk+OUZ0HPPVeg3MrYRBq33VRrh9TMYnzGjdk3fFr/9mDu9tQjL5EmAKidy3iQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797416540;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id;
	bh=l0mK7hVsU6YD6sDJk5ebC9uzgY3+26+LoAGlGVTKT2c=;
	b=GO56i9BBIq9TJUTuvNOb41qMM/ISYm7xFDfazm8yMecNogK0w92pN8RNuiHtmKiJqKUN
	 ZmrJ+h5HHASM9w/6/qYSlmDtfVF8ivtHrRBvV5a6ggEDdPsZlA3FruWgZPXOt2c4yZ+Mv
	 KxyAtWUuTiMb/ZWQyGBGG7TKea/ZhNJJWqB6he5aiW69BCZfZ0ONJQoCnJbL8kwCl14i9
	 UAqEZKtCc+d2MJz4mkweHZNGQ9J73XD3x+S0msbRPKBgRnrw+KQrWls+BsmQXoOKVsJE7
	 sApZgBVddlhOUAPfac97zrwu34cgE+gidqxI46MS/E+4cu9QWpcsyqSR8dty6U8Bzhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mandelbit.com;
	spf=pass smtp.mailfrom=mandelbit.com;
	dkim=pass header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=eYVQwnIv;
	arc=none smtp.remote-ip=195.10.208.42
Received: from mout-b-112.mailbox.org (mout-b-112.mailbox.org [195.10.208.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E896D606A332
	for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 10:22:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E896D606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=eYVQwnIv
Received: from smtp202.mailbox.org (smtp202.mailbox.org [IPv6:2001:67c:2050:b231:465::202])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-b-112.mailbox.org (Postfix) with ESMTPS id 4jq92c0s0Bz5wNb;
	Wed, 16 Dec 2026 11:22:16 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
	s=MBO0001; t=1797416536;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=l0mK7hVsU6YD6sDJk5ebC9uzgY3+26+LoAGlGVTKT2c=;
	b=eYVQwnIv1QThwFHh6LGKh9Devin4JlG/vWXPescH7RiHRPfYcN6hpXBCpV99xsm1teenbP
	b+pl4hl4WODmCY7LbQw0e6psE4xuYHB9v8t0H7usFXg3xbsyJwIHt/qsAxFe8dYxKEs8/Y
	YFrBsSQxZ8o4jfNyqcYrVrMZsJMnmEFBM2WX+YM6KwyjmudzabGMJBknB4l1eJfPggftq4
	o+UvlX6XTwAWGLx2egzKmKPobTlZXP8A5FaGygPvnO5Q45PJa3+yiSNCF3TVGu8qodLN6o
	gBV+IlfPQE7DC/+POWO8Lr+bGzMCxDU++I+nfDEYUGdZ56c1U3PNsiYWsJvGeQ==
Authentication-Results: outgoing_mbo_mout;
	dkim=none;
	spf=pass (outgoing_mbo_mout: domain of antonio@mandelbit.com designates 2001:67c:2050:b231:465::202 as permitted sender) smtp.mailfrom=antonio@mandelbit.com
From: Antonio Quartulli <antonio@mandelbit.com>
To: sashiko-reviews@lists.linux.dev
Cc: Antonio Quartulli <antonio@mandelbit.com>,
	intel-wired-lan@lists.osuosl.org,
	bpf@vger.kernel.org
Subject: Re: [PATCH net v8 3/6] igb: fix RTNL assertions when resuming from runtime suspend
Date: Wed, 16 Dec 2026 11:21:54 +0100
Message-ID: <20261216102200.2576340-4-antonio@mandelbit.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <sashiko-outbox-263834@kernel.org>
References: <20261210153450.1913294-1-antonio@mandelbit.com> <20261210153450.1913294-4-antonio@mandelbit.com> <sashiko-outbox-263834@kernel.org>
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
X-Rspamd-Queue-Id: 4jq92c0s0Bz5wNb

> Does this path still trigger ASSERT_RTNL() in igb_write_rss_key() during
> an asynchronous runtime resume?

Yes; fixed in v9.
