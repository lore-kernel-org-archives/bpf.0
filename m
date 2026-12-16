Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.10.208.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797416545;
	b=YzfnPB7dMciosJXqvqD2sumEzL12Kmz8zO/keAQlPl/JnvyD97oXLBRb/5SuOcdY/2P7
	 JJnwmIO5Q/zrEfmM64PiVf6FA8JNvJiJJ16EkyxPswiFmjVOdlqeBmwShFBMUwaDQxi6Q
	 aYqPzbQjdNe0W+Da8ejPygJLum7bkylOXonZRO3FRvo3xv0Z5AYvGzA9onLl1oFqnJaB6
	 LCIzq5ks09sd9UtdiTvukeaQgbNZhos4v2ZEoA9Lz+DLB0pZJJfSwY107PwVE9QSihXVi
	 I7TaA8rLLbd+Nn42dkEndh4z36xrceqtVkxggHpLcASeRlFG6Bkr8aFLE16my1A698w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797416545;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id;
	bh=xofBCT9BmHEfIh0oDfGZpFMbc/OiGJlOr921owt6dwk=;
	b=2mF0u5sfLII6Cm5H1H0lGQ4IMy4b/84wrHx+wsLBMeDi9Ibel/unyqsDhXvb1VAKtXT2
	 +HGlP1MdoYISTl3CXxvdzveeQ46Ms+1dLg2M1yeEZpJchmePBP6VarSmWHiX2/4wUOHh/
	 K3Bq3STAntSjfIDvTdwpOuL5+OaZ45hwVDLZ97bbHwZ6TBeXf/ApilvmWgvHSKlAZjbrl
	 Lwip+QxWBacFgYK600qFS1JiSEtROCGk7Vgywc46lqlmnReh4KMYwoCiZwJGQNnsK0b7k
	 TWL7golXasx3zsDyxSosAK9FvJ9OTOlLDea7HZf+jeStL/boFCjzo4XlaCpoxW32hiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mandelbit.com;
	spf=pass smtp.mailfrom=mandelbit.com;
	dkim=pass header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=ytT3vdwZ;
	arc=none smtp.remote-ip=195.10.208.47
Received: from mout-b-107.mailbox.org (mout-b-107.mailbox.org [195.10.208.47])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21E12606A33A
	for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 10:22:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21E12606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=ytT3vdwZ
Received: from smtp202.mailbox.org (smtp202.mailbox.org [IPv6:2001:67c:2050:b231:465::202])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-b-107.mailbox.org (Postfix) with ESMTPS id 4jq92k23Y1z3wYq;
	Wed, 16 Dec 2026 11:22:22 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
	s=MBO0001; t=1797416542;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=xofBCT9BmHEfIh0oDfGZpFMbc/OiGJlOr921owt6dwk=;
	b=ytT3vdwZCAEn/0Z8DmEa/ORPXjgyTxbTSTHljuA/Eil9EgbbuD8C9bdbLtth+DSH4WdIDE
	wCpWpYGBiKQwhFIcdNiUFV1arz+lCsbo0Vz/HlN8R92/T6kXg+1bCOz4oncJH34nhPstJK
	y0W63D8cMZUOFujYcnV2N15DoLi3q1w8EH0HE/Y7RN+9KyNKL8Dy3+oUneP+/Iv9cLLvKS
	pcJ22BDPHJvDRx3Z/tUky8+IMJbZitQGE/dS9Zqtz0qgMEHZ4mtsIPUTSHo9BTBG58Tu/0
	SSgHtWCD8Mq9hXm0tPvvAxpH6tn3vSqq+1h4f9KZsMV19wUcdkNfabcxoYakWw==
Authentication-Results: outgoing_mbo_mout;
	dkim=none;
	spf=pass (outgoing_mbo_mout: domain of antonio@mandelbit.com designates 2001:67c:2050:b231:465::202 as permitted sender) smtp.mailfrom=antonio@mandelbit.com
From: Antonio Quartulli <antonio@mandelbit.com>
To: sashiko-reviews@lists.linux.dev
Cc: Antonio Quartulli <antonio@mandelbit.com>,
	intel-wired-lan@lists.osuosl.org,
	bpf@vger.kernel.org
Subject: Re: [PATCH net v8 5/6] igb: resume the device before changing XDP or XSK settings
Date: Wed, 16 Dec 2026 11:21:57 +0100
Message-ID: <20261216102200.2576340-7-antonio@mandelbit.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <sashiko-outbox-263836@kernel.org>
References: <20261210153450.1913294-1-antonio@mandelbit.com> <20261210153450.1913294-6-antonio@mandelbit.com> <sashiko-outbox-263836@kernel.org>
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
X-Rspamd-Queue-Id: 4jq92k23Y1z3wYq

> Can ignoring the return value of pm_runtime_get_sync() still let
> igb_xdp_setup() and igb_xsk_pool_setup() race with a concurrent
> __igb_resume()?

Right. v9 adds rpm_lock, held by a runtime resume while it rebuilds the
rings and by igb_xdp() after resuming the device, so a resume retried
after a failed one can't run while igb_xdp() looks at the rings.
