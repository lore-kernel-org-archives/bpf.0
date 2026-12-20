Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.10.208.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797798429;
	b=QwUp7MY4zXVKN/siwcVlIB8WTQ9wh8OS9K77QcqND3kFuEoizdcTFUR/jj0Kr7WSuIsH
	 cZ0agQ869+p3JGHrPqibXCnZiluf1Xzgagb+rp/WNazhZW18jeXtemwBVOZibFhctw2ZQ
	 EdPItfeR38xGUp79dGfIlb77G2PTjGw87xNeKQwSlSBvGJtPbiY183wDVVubGV/Lqdzmi
	 32AJGi/1qf/4vgRKRch48GkuLP6ye2zm1erXDd9hPB7pGlLSHjt22dGtS4UpU/7+D4O8J
	 5fCqTnDT++NYj8Rqdmgy0mBnb03Wzg4zOIDHhjnpgj/wIIekKhlGGZq0BjAiVAJs31A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797798429;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id;
	bh=pXnmBd6/qD85zpXFjPnyye0SPHYjdVopk8m5vowDmVI=;
	b=uXk0y9B70PDQ0ahwAMsM17ZARYWQQGTIIgCO9/+Ebmwk56UN5K1n8EKWLv2WQfFEcf6z
	 SHzpDIvERyXWTIeKnu6pfeEBY1nEMvcpn4uiWknhP3h6eAGL3OQ7KfUNi0GXN+lavkAUb
	 HSjcgeI86bWU2huSCMcYeKHaeDwiI7kCUYNdZQQjWEoobL8nbc0kxnfVSUBmjKX64gHTK
	 H31DQ8Ux/3sb+bauW8KdxshPAFS1XsZruOrrTIkIDxN+cMPfHUnoc3zUMB+eOkEaYfvR/
	 KYaqDxP9M9jsUUZijQf7VzigZHBOA2BiNcocA8nos1HWaS+8sbkd05U9mv1fYBDWwvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mandelbit.com;
	spf=pass smtp.mailfrom=mandelbit.com;
	dkim=pass header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=ZLKpcR5S;
	arc=none smtp.remote-ip=195.10.208.46
Received: from mout-b-106.mailbox.org (mout-b-106.mailbox.org [195.10.208.46])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 774A9606A32F
	for <bpf@vger.kernel.org>; Sun, 20 Dec 2026 20:27:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 774A9606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=ZLKpcR5S
Received: from smtp2.mailbox.org (smtp2.mailbox.org [IPv6:2001:67c:2050:b231:465::2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-b-106.mailbox.org (Postfix) with ESMTPS id 4jstGV4Br5zNkVk;
	Sun, 20 Dec 2026 21:26:58 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
	s=MBO0001; t=1797798418;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=pXnmBd6/qD85zpXFjPnyye0SPHYjdVopk8m5vowDmVI=;
	b=ZLKpcR5SPvdZ+K8nBOpAo+hoQrCm72STlZqYB9z6P9CnTYfog3jqLTV5POn9eebAvjHG7k
	Ey3eH2OcKGAiU/HTTEcu5d/8oTQC05IaN3FhFdZGwiAHNoi741SE0PBgWuVB59JKcpfpmN
	NeII8bMIZ1pJSkKcfuf4EM7EA7nzb9+bRpbzC+KQx1Q0UgBRAKW5BSbkTaTZsdvW08HKMB
	e4DCdisjtaXmL0i2YG7TTlwqpticPgZDiqdaiq0ajmqKOG4pXweb61976PXmQSIhcIClck
	51FJU/2LnLVeFGglBtp3SWsW7HSmN2QqzGI+mILNq32iJTJsKB03u5Mg7VHR6w==
Authentication-Results: outgoing_mbo_mout;
	dkim=none;
	spf=pass (outgoing_mbo_mout: domain of antonio@mandelbit.com designates 2001:67c:2050:b231:465::2 as permitted sender) smtp.mailfrom=antonio@mandelbit.com
From: Antonio Quartulli <antonio@mandelbit.com>
To: sashiko-reviews@lists.linux.dev
Cc: Antonio Quartulli <antonio@mandelbit.com>,
	intel-wired-lan@lists.osuosl.org,
	bpf@vger.kernel.org
Subject: Re: [PATCH net v10 1/5] igb: resume the device before changing XDP or XSK settings
Date: Sun, 20 Dec 2026 21:26:50 +0100
Message-ID: <20261220202653.114253-1-antonio@mandelbit.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <sashiko-outbox-278092@kernel.org>
References: <20261217154909.2455384-1-antonio@mandelbit.com> <20261217154909.2455384-2-antonio@mandelbit.com> <sashiko-outbox-278092@kernel.org>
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
X-Rspamd-Queue-Id: 4jstGV4Br5zNkVk

> Can calling pm_runtime_get_sync() here deadlock with igb_runtime_suspend()
> over rtnl_mutex?

Yes, and it's known: in v9 a patch avoided it by only trying to take RTNL
in the runtime suspend, but it was dropped at the Intel reviewer's
request, as the cause is that igb's runtime suspend frees the rings and
so needs RTNL at all. The cover letter lists it for a runtime PM rework
in net-next; until then igb_xdp() is exposed like ethtool and
igb_open()/igb_close(), as the commit message says.

> Can holding adapter->rpm_lock across igb_init_interrupt_scheme() invert the
> RTNL -> rpm_lock ordering when SR-IOV is enabled?

Right, that's the narrow case the cover letter lists for the same
rework. The retry hitting the fallback every time comes from a resume
retried after a failed one not clearing the previous interrupt scheme,
which predates the series; v11 adds it to the follow-ups.
