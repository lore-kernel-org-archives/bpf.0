Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.10.208.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797798429;
	b=wcYTeTREj6ISiXPI0ggJt2llH72/OqPaVRA8te4cqkNEZXVFRlS17HHr0K/oG+wgLbfr
	 fygOcwBjPvgdfrqQGv5Wn3v8xfNqCA+L3BSrBPdj9Wffsxt2EyPoIRr9QwGXqvOZFKK9u
	 JdyZjBHiYWqfqhQtJQvu2ym7++NCfXVnIqeuQgl8EwKYdzftH+u5q+ijTctu11+3Gh5Vc
	 vcTgiFMT38TJ+Xxjq0tXJR+6zLUnSoDImZHlDZGpu3sG76sOT+C9oc0z4DbctYPYD/tk0
	 EKW7DzK+gvM47igl7is8hthC5ESF9TdtPXQnlxR8Gbli4ASsAAZTQAgZY8Q0MzOLOKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797798429;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id;
	bh=ZzRspzj4iwEpH29wj2oKAh61h+UOqOIwcNGDdq182wg=;
	b=ZlaVQh9dO7eMFGDkZEkcI0UiQYQcnUuGRt7R4Ql6pTC9uixVqVc3VkwMnn2Qwklf8NpB
	 0eMqy8n/pRoxwu+3TfaCQ+Wvg/vSqPxTunLceo4anNsKaH7m4wJPqZf2tGar8f/cFnbTE
	 4j9SqgwJQBOrNZS405ivp1cGV0SzDWrPJ5h5Ke7Q+d2xbJruAtCItvt30EMFAZAOpIwYQ
	 ne6uHK+T8xuafjh8sDo+taauk6wJqGG0wpst0MPpGqJnQQ0uTsN5q0C0cUvO8qShyN8zY
	 PW5KrDs9FbkQnX0AFn1plvyn9EQi8tlEsbH6aIBnUVpGF5cu3oeY/+ZaW5VBsmUwR4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mandelbit.com;
	spf=pass smtp.mailfrom=mandelbit.com;
	dkim=pass header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=H8NPhdnr;
	arc=none smtp.remote-ip=195.10.208.55
Received: from mout-b-110.mailbox.org (mout-b-110.mailbox.org [195.10.208.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C761F606A332
	for <bpf@vger.kernel.org>; Sun, 20 Dec 2026 20:27:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C761F606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=H8NPhdnr
Received: from smtp2.mailbox.org (smtp2.mailbox.org [IPv6:2001:67c:2050:b231:465::2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-b-110.mailbox.org (Postfix) with ESMTPS id 4jstGW6CBgzNkVf;
	Sun, 20 Dec 2026 21:26:59 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
	s=MBO0001; t=1797798419;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ZzRspzj4iwEpH29wj2oKAh61h+UOqOIwcNGDdq182wg=;
	b=H8NPhdnrV6FpwMGB1VWw6+XqDTUHm+XCifxK5By3M+j/vWjJ/BU5g7VG4MUsMKxvnh6O9O
	Ohd7FDor0D9SFGiFPFySd265b+4gEKk+tCo4M8rrZa/foBYStYDZuZNm5Ot9dqYweOtHyh
	MAqlBO+B5L8raZ/FchCTlG0c8Ve6riXUWWbWH+ml7uy/IV4M6KaZKRlaLKq0veLIX6tIQs
	//e6Rs+z8S0bOQzL0ISRvkmn1PzX0p/ftyZkCQ0DEoSCHWNKoldqC5YXcnK2iSOg55ygOS
	NPAXfl1DbBrx6umSNxsMCRwc4ARdlcb4jCixraP6T//DkQdHhqaxLXo+htsW1Q==
Authentication-Results: outgoing_mbo_mout;
	dkim=none;
	spf=pass (outgoing_mbo_mout: domain of antonio@mandelbit.com designates 2001:67c:2050:b231:465::2 as permitted sender) smtp.mailfrom=antonio@mandelbit.com
From: Antonio Quartulli <antonio@mandelbit.com>
To: sashiko-reviews@lists.linux.dev
Cc: Antonio Quartulli <antonio@mandelbit.com>,
	intel-wired-lan@lists.osuosl.org,
	bpf@vger.kernel.org
Subject: Re: [PATCH net v10 4/5] igb: keep the stack's Rx queues that still have an XSK pool
Date: Sun, 20 Dec 2026 21:26:52 +0100
Message-ID: <20261220202653.114253-3-antonio@mandelbit.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <sashiko-outbox-278095@kernel.org>
References: <20261217154909.2455384-1-antonio@mandelbit.com> <20261217154909.2455384-5-antonio@mandelbit.com> <sashiko-outbox-278095@kernel.org>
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
X-Rspamd-Queue-Id: 4jstGW6CBgzNkVf

> Can igb_rtnl_resume_task() race with system resume on adapter->num_q_vectors,
> adapter->num_rx_queues, and adapter->num_tx_queues?

Same as on 3/5: fixed in v11 by cancelling the work item in
__igb_shutdown() for a system suspend or shutdown.

pw-bot: cr
