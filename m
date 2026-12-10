Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.10.208.40
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916847;
	b=zLbp0a7JoJ3soj4EZi33r26RoF7wByuF5B/NBRUezEttmWVWQYCwtfuljGF/g00i7TbW
	 CxPkQ30Tq1HI2fa3cziYeTiGPFeeGCaxJ1UJ2m+nUulerqn1e4gRZzRxJsIcMvAbItbj7
	 mC8fags/rmMvQ0UkD1tt4IkCSLgQLeRnt8Qa8mzSZt5uu2dM7kWVmGFGhEKLhmowX5qe1
	 Y4EBS/frT5O4YoGmKsm4BQ0DCfCcfzttMq637O4GFGTWx+ZoZGS7ZOpP7RB+fHcWh4mQr
	 cQ8UHvvaHk8/x0QFs0QN98tXm81OtDFvuF9dsK7tSnm4Yg4kNCbByflqHyukEJ9enzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916847;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id;
	bh=nH4kln9QVkNAHlZNmQotmyyLBcTJs+e1l2uJi/lZca0=;
	b=mesqxXeOtDp4acNsceebpoINJzZcn0eEUglWwN/bPDtHiDJXzvRmKaUsrhBd4NZf8nsj
	 utq1JHLr9eIjzl6CpwiXfCVt0QmTGGkAg1v6FwH/0m2BnBP2GiBFfVnC6bq7jO+fbK18D
	 LWLNVbq+irJeI4+j3szf3kPUBgaCnrgbBx+i2kRfIS3D0os3YthANh1yj1XWRo8EhRpsi
	 2MWv/Hhz2wFlh9vEX+Uw21vGbvmG/1IrpTN24j0hTWaVLKDv+EBifKtoQ1SfVOpiq7sJg
	 pkpce55mzhqF6aX2yHasd+5Lb3MpDgr1Z+MCnMcpZKbELER5XexBxkiS4/RHnDxNFNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mandelbit.com;
	spf=pass smtp.mailfrom=mandelbit.com;
	dkim=pass header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b="lEj/pvVe";
	arc=none smtp.remote-ip=195.10.208.40
Received: from mout-b-210.mailbox.org (mout-b-210.mailbox.org [195.10.208.40])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89614606A32F;
	Thu, 10 Dec 2026 15:34:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89614606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=lEj/pvVe
Received: from smtp2.mailbox.org (smtp2.mailbox.org [IPv6:2001:67c:2050:b231:465::2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-b-210.mailbox.org (Postfix) with ESMTPS id 4jlcF54nV5zFpYN;
	Thu, 10 Dec 2026 16:34:01 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
	s=MBO0001; t=1796916841;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=nH4kln9QVkNAHlZNmQotmyyLBcTJs+e1l2uJi/lZca0=;
	b=lEj/pvVekxR8fm8adpzE7WC9yM370TEPjE0E0QJBUZORm7KXmLzOl3FRPsJmS8nqE52sVT
	AP8yB/X//Oh0Mq/CKJnP1Fge2KnA5h3q5az8Oj/OioPh4Pa92Gki7oCWwqt7l6aOoQeZW7
	R/mK/T8qSQUpxtso/7Q/DVLPRc+aNvvf5y1S0y2FZQTjJDwtm7L4E5FvnqJl7AS0RJJIxw
	Va8hYCIvwHeguoQeSFZsaf/ePrJA1/S5cqlvqeg5QGW7Ij05PyBDS/xz2ZEnvsaeZcpN+Y
	wxB+FmOA8HDcNWTPscPUAoGwzMGmpLdUfVHlIjrXgbiuBOxqoEpanobSwXXpfQ==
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
Subject: Re: [PATCH net v7 1/7] igb: don't wait for RTNL when runtime suspending
Date: Thu, 10 Dec 2026 16:33:49 +0100
Message-ID: <20261210153355.1911412-1-antonio@mandelbit.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <179625984756.3146.12429470298021311101@kernel.org>
References: <20261202002317.3140591-2-antonio@mandelbit.com> <179625984756.3146.12429470298021311101@kernel.org>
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
X-Rspamd-Queue-Id: 4jlcF54nV5zFpYN

> This isn't a bug, but struct igb_adapter has this comment further down:

Moved to the bottom in v8, with the other work item.

> This is a pre-existing issue in a sibling driver, not something
> introduced by this patch. Does igc have the same RTNL vs RPM_SUSPENDING

Yes, igc's fixes will be sent separately, once they have been tested on
igc hardware.
