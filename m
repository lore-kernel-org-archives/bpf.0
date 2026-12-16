Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.10.208.40
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797416555;
	b=RW3eLkmzyZZ9VK98XrGO0ebO3rt1MUyb6aTOy7CamxiZuyvMNZSgAkpGqxW+FbYZDI5d
	 ZEyiMDv0t0aauOtFcL1l46deHxNV8J+XvcX0qWAQ/m+dfyoPqBiCo+AuDbCBrhaZPhLhE
	 6bmCTLQrhCjZP7ZzGo0uPTMtFm0OpzSsxQMnWeR+qneVb3d4FWSKBuY2BUSMPEi1zybi5
	 LBcGzx17Wqr+6Y8ziqdYq9h9H8EaOLA0txFTye878LB83SXMC8F/1PEqvoPNp6s2VvZz5
	 R1Y+tV0Zld0zydn1M4CIukul6LEIIrvXTEXwFFScCMjGXxOn4DVVdNFyxsFcnfuxnGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797416555;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id;
	bh=2A11OCpoH5yl0VM8T7ZXjcAwu+mHi4WilHbriDQuvG0=;
	b=03JrQKndD2dTy3Wu7YRSdtyBbPLiM1/2ILxbCk79fLHCBBYGucGGhYqJEf5bX7QwVDs8
	 2K/dIxSLZjWZUb25QYPIq2HVMpFtGdrQxRlQrki1gIFUyeSclH/26avOz6DiiVm9rv1Qy
	 H5N7y0sfZbOM+Xz8DYAHfr0IwwUR2hMOVIc4XstZBQU9DFi1dE5juLLTcmMuMLOq91IRr
	 9D/UoJybEqza5y4iJ6N8PBml9BEkjCrd1GsSf/WXUVVE1oxlhW3z6DAlrwduRdVtcik8g
	 79h3qByZuzH7fwcjk7MTeMOFprm8AychyI0YU0WEeuhNdi0z17n8NH0QIt9dDgFHXqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mandelbit.com;
	spf=pass smtp.mailfrom=mandelbit.com;
	dkim=pass header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=hvh+khpz;
	arc=none smtp.remote-ip=195.10.208.40
Received: from mout-b-210.mailbox.org (mout-b-210.mailbox.org [195.10.208.40])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71893606A31F;
	Wed, 16 Dec 2026 10:22:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71893606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=hvh+khpz
Received: from smtp202.mailbox.org (smtp202.mailbox.org [IPv6:2001:67c:2050:b231:465::202])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-b-210.mailbox.org (Postfix) with ESMTPS id 4jq92n1d59zFqSg;
	Wed, 16 Dec 2026 11:22:25 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
	s=MBO0001; t=1797416545;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=2A11OCpoH5yl0VM8T7ZXjcAwu+mHi4WilHbriDQuvG0=;
	b=hvh+khpzST1ByzP6qQqReIJ3dIkLhIHw028x+ThjDLzgUinxGA5SafcqouQ1TBh7nGcURg
	9UfX27h9rml401Trbekv82+1rE79l2PC57LtZnECnOXKJQ5HDsxB5WBbNuI0bovVbOgxQ1
	oh0jOTxfS9dLKIbItPw5KGNNXOXED5roeHusKERpoPlo1xjBM+feXtrlZiWSTJZ/6nV2b3
	2c92bjTZiGkpTPXTkUrtCLgZAIvu5tzb8WBgCP5P9Au6JMOEwY0fz5IBG88Fy+Ssu7+boG
	zD6ffp4CJryGVwhyYoj9JoOvLzKf3D8MNNZNyavwxHCzCk+Bespq/yh2wefxeg==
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
Subject: Re: [PATCH net v8 5/6] igb: resume the device before changing XDP or XSK settings
Date: Wed, 16 Dec 2026 11:21:58 +0100
Message-ID: <20261216102200.2576340-8-antonio@mandelbit.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <179726492279.3136.16286847411072227958@kernel.org>
References: <20261210153450.1913294-6-antonio@mandelbit.com> <179726492279.3136.16286847411072227958@kernel.org>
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
X-Rspamd-Queue-Id: 4jq92n1d59zFqSg

> Does "opened it twice" describe the whole pre-patch impact? This patch is
> Cc: stable, and the actual consequences look worse than that.

The v9 message describes it.

> This isn't a bug introduced by this patch, but what happens when the
> igb_open() at the end of igb_xdp_setup() fails?

Pre-existing and not specific to resume; it will be fixed separately.

> This is a pre-existing issue, but the commit message says PCI error
> recovery isn't changed, and the desc-based checks can't tell that state
> apart from a live device. Can the same napi_disable() hang still happen
> during recovery?

Right, PCI error recovery is pre-existing and left as it was; it will be
fixed separately with the other XSK queue issues.

pw-bot: cr
