Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.10.208.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916856;
	b=JJdfQGCV78CRPAEFWo7Hl6GxhUaPF5i3jMrwPzwSwc4J/3dhwPc90V2Qa3QFX+7lRE+8
	 bornqawF34cqqsU9+kVPpuG9ZlHImVLpuf/N1+Ag7n1qucxR4gDZ8FY/ccw03YUC28hE8
	 gR3gBklxGAjlPATSZuwnj3BU7aKDmNgPcXoUaI/Ee/To/WR3Nv0XtaDo0fl7lL+Jukmcy
	 afO6WnPr1zzhqEXN1WiGpRv8XfVIuqdDWOqtwGkyhRtuouo3yBbwo9e9m/IStpgrzHNgZ
	 7WVqISvBUkk3t+M0+cmQ23yREplJgThqhxIr2kH7uiWtVwQA53m/8h6G8HPvy/BHlag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916856;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id;
	bh=aMS7CRcHOBn2i9WyEEgyeL6X7LVfZQIx+FzokffntGs=;
	b=Mvgc49Kk71OoFzvgnQ4rHDeTGkYSGfsGgPPpInsQlgg/3U7uRhGNBKgJQ60XFs3D9ibf
	 j+5/5CIfYTt7hBXwlG6NeQM+zvDdGFU0lW6JOmZ67V3rp3ApL3M0EtQ55T4RvclO9c6JK
	 jL5YWgks84ioZZCilvmw/4m2i2ZS/YkV2ze5HeGM4U3QxUZyFZJ1NuOW9d5uJcFijKPqO
	 LnQUpk0RTmOX+I47tWhwGnWsvcOgZwLVYNYVueCYVxoGkMFNff4lEwmSdk8ziTzQso0XG
	 8ouiI5vW9VEhapB7qitpkE9/aPhbqFbGNUBWgngNa6bh2f/DUN5BRXejipcPZaNVRYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mandelbit.com;
	spf=pass smtp.mailfrom=mandelbit.com;
	dkim=pass header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=dhkXv86t;
	arc=none smtp.remote-ip=195.10.208.51
Received: from mout-b-206.mailbox.org (mout-b-206.mailbox.org [195.10.208.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50476606A6AB
	for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 15:34:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50476606A6AB
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=dhkXv86t
Received: from smtp2.mailbox.org (smtp2.mailbox.org [IPv6:2001:67c:2050:b231:465::2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-b-206.mailbox.org (Postfix) with ESMTPS id 4jlcFC1L35zNF;
	Thu, 10 Dec 2026 16:34:07 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
	s=MBO0001; t=1796916847;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=aMS7CRcHOBn2i9WyEEgyeL6X7LVfZQIx+FzokffntGs=;
	b=dhkXv86t/UfgP1C4CqaemdlNwu1yGBg+cmg7LFsTWKIsgAKqa/EY1Ner7VFWQF0eGmwWeW
	HwZMITfoOsUiW6N/c0kl1OKX4Ktfw80TxJfgLLHUTEWvr5F652EcaetRbghAM/n7z660Vf
	cEGu5ZWoCq2wgXZ1RkaBKI9ErSXGottOWWZLQna03KE04/JvxDJeLxuj/npOBpqwcvuPTL
	Gqq76WNN/vK6BclhBWsZRi7lxrVphfQ5Vh3QczjhZATnO9E5LKFyREZfqeJkLnxskCSx49
	Ru3N/Rjuyq8dzhgErrrqBbKvfk1XAxu9pCk0vUn5WwApvg41AHsF+yC0bwZ78A==
Authentication-Results: outgoing_mbo_mout;
	dkim=none;
	spf=pass (outgoing_mbo_mout: domain of antonio@mandelbit.com designates 2001:67c:2050:b231:465::2 as permitted sender) smtp.mailfrom=antonio@mandelbit.com
From: Antonio Quartulli <antonio@mandelbit.com>
To: sashiko-reviews@lists.linux.dev
Cc: Antonio Quartulli <antonio@mandelbit.com>,
	intel-wired-lan@lists.osuosl.org,
	bpf@vger.kernel.org
Subject: Re: [PATCH net v7 6/7] igb: resume the device before changing XDP or XSK settings
Date: Thu, 10 Dec 2026 16:33:53 +0100
Message-ID: <20261210153355.1911412-5-antonio@mandelbit.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <sashiko-outbox-246832@kernel.org>
References: <20261202002317.3140591-1-antonio@mandelbit.com> <20261202002317.3140591-7-antonio@mandelbit.com> <sashiko-outbox-246832@kernel.org>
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
X-Rspamd-Queue-Id: 4jlcFC1L35zNF

> Can removing an XDP program while the device is detached during PCI error
> recovery cause a vmalloc out-of-bounds write when igb_io_resume() runs?

Right, fixed in v8: igb_xdp_setup() only updates the software state after
a failed resume, and PCI error recovery is left as it was.
