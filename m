Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.10.208.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916856;
	b=suB+DTi5sPpxr7szU0Ephyke8fYbsWGiThOf/t6+fKHKhbFuUEvC6bG5eudK/HDIvKpD
	 XqicDxpsukSJ1etEU+jm1xVtdbXrlOl7vtG0IJewlJQX5fhoD03AwqP+RGHvrYz0ncQoP
	 m9bRPTt+CZ6/P7w1wVM7r0glKupgwPIyozEYgiFsELLoZI/eshERU0veQ9CVDmXMRKykn
	 iRp0F8d4Bm27O6kR52yar2nEyvzRUmLdXNo2MIWuUkoF679XpcNcySpY914qIN+HSS1sr
	 t6TZbntdgAtSJiCplDDvNgn4KL9irGsWFAMc7TOi2rQszVyQZCspOyiCZqhB4jzj8yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916856;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id;
	bh=7thbcf4pN+UyGsOC1SXN969j+FfuKBMLBY/0WAtik2M=;
	b=Jg8pZ5LCHJe53QgaFaaDL1Qy6kgxDc/Melzm256T4VR3aBPNOLn/Zcy0tm269XTtc/gD
	 qUQZmRnUpJP68zHnfn+1Ma9dKPoOaMn/NWtWVaQA/We24ZypRdp6gWJDsrcTDS60K/pHn
	 rIlaFUfQ3cO0OSkfEuSk0sJIPIBV9wgmA1z+HTr1CW3lEAMxDoFP8QyMq8kkcE8/ThhCq
	 J6U4r81MZTCSPxonH176s3wLr4iZx0AczupLOpFEogx71qaAkabOfiOR2TuyQ1skSDdWU
	 rS2SPTLwbR9NYo+eI5DCf2K+mUlhz963dOck13ExKwssBZSTcXFos8cwtDjKHIM5rDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mandelbit.com;
	spf=pass smtp.mailfrom=mandelbit.com;
	dkim=pass header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=jIpjtgck;
	arc=none smtp.remote-ip=195.10.208.50
Received: from mout-b-105.mailbox.org (mout-b-105.mailbox.org [195.10.208.50])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83B4B606A680;
	Thu, 10 Dec 2026 15:34:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83B4B606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=jIpjtgck
Received: from smtp2.mailbox.org (smtp2.mailbox.org [IPv6:2001:67c:2050:b231:465::2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-b-105.mailbox.org (Postfix) with ESMTPS id 4jlcFB5FQdz9s1g;
	Thu, 10 Dec 2026 16:34:06 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
	s=MBO0001; t=1796916846;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=7thbcf4pN+UyGsOC1SXN969j+FfuKBMLBY/0WAtik2M=;
	b=jIpjtgckvbTzfW9LcvQ3aoKnYbZX84CkBLdwr6Fwy23XZYtU2tr6lhHfrsVLJON5Q5w3jD
	Rkmpvs2OZr886c2TtP+gVKV4y1Mg6r9L0ffH4UzAMtQJWkXUUDBULcHLMYQJqUfZ8mch0l
	27C7fv1Z33eOoXP3LiBCqLRJuQOZ2DCr6PlKTizYLRWS/AC8p1/yTt7IUP0sZTgl92R9Wv
	R6h1aKbdbTaRK5neDlZ5yk+pFN67yaYBw5A7UCXsjmvN1CVZse3J/2vqTHwjsQsXYdhMBg
	gJi2/X51K0c9ygC7MYex3XlL4cMfJYKRW4O79BN3z2oLN15sn3ehXj9xQQ3vUg==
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
Subject: Re: [PATCH net v7 4/7] igb: keep the stack's Rx queues that still have an XSK pool
Date: Thu, 10 Dec 2026 16:33:52 +0100
Message-ID: <20261210153355.1911412-4-antonio@mandelbit.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <179625985367.3146.3321880417480115004@kernel.org>
References: <20261202002317.3140591-5-antonio@mandelbit.com> <179625985367.3146.3321880417480115004@kernel.org>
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
X-Rspamd-Queue-Id: 4jlcFB5FQdz9s1g

> This isn't a bug, but should the comment above this call be updated too?

Updated in v8.
