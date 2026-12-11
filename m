Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796975697;
	b=0qB6OfK6t3h8nZgywmNwGK+0KEb2hTRMKkmSgVd+5rHVoTlS1wCoKR9fh38RVTiXyHWQ
	 fKxQ+5Mr49ysvNhFp1cClUOm7//b+4hndcEG/S5VOGwX0vUfi7tZ7FK0DpAYUXv9KGUNO
	 0+JYrHEKOXzxKGyiXzWDF7hsI4kkMfyHwYJ/dwrCxGTfmemQTo1tIsRYS7pHYJL4De4on
	 WPD9x0AN+9+yXlbjf6k2YrLOdEXH1wnMf3buFlSnNemOazumYXUMkxOESp5UNF0Bw6RDm
	 tOtUlO9TD94TL2Jk+DDw4VyfVrJbtNqxnekwLV7UkSU/YqqAleVfHL3/58kN7kWYH6g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796975697;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=2enC2mmZC/EZCW7FNLuaoNuCZn4H2i43OGhGH7CuntA=;
	b=CWyeGc23od2T71sFDA4HqJYx4Lq9lIyMylKeWhXdQHI3+fnyYe6IDqYFtbY4xZHUrg8s
	 RHJXWiPczJJXJrZKpfe74qo4juXC9Vxs2ry0VJjJOJwETJFCyjmvdHnOwzLvqxZOd3rF5
	 gzwWjrYvQ59SiJV1n7rDrB2ptZRwd8g8ao4Z74b+Lur22s/Zh8JLvO5IxqtHDOfv4ptSD
	 9RzvWa3L1EbCU0gfVQDrmHc+W8oVPxmHupSmCGh5PjRNuSjLz9xeY5N5+tQ3anKYEQD9Y
	 s4U3ZEXyIZdS0r34Va4cXBIVRY/v0PucVQXihhfXd1dtLsDeZ0GVYQ0SH3gYkzZ33PQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="cYynCF/o";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.41
Received: from mail-ot1-f41.google.com (mail-ot1-f41.google.com [209.85.210.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73FFF606A31A
	for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 07:54:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73FFF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cYynCF/o
Received: by mail-ot1-f41.google.com with SMTP id 46e09a7af769-843b6f8e2c7so839827a34.1
        for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 23:54:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796975696; cv=none;
        d=google.com; s=arc-20260327;
        b=CO+owV2NV1OUpseHLrz9UQ58CKia4BF6akf+uIercRe6omnToz//TEPAFArVFBlMfe
         1GOqpjl3pSf18cZdFWEnRACHj7zL2sggvrLWRIkaukbc3k9z9/17zUIElVoMaQqTZIKY
         OTn6B9jTcZHvMIL2Wyc3lFNEwLrBxXm2lVsvSumYoGSQuTC2XIZ95wbKvRj2rNgeMuHO
         CBz7+08Jzzv4pAAwsfkYyegju27dbT83CEEeylE6iG8vCAgzMkWuEFsz26CvkcC2tD9o
         xSpR9BlmcKRKL8evlPyI4yR0Kve89CTuwZjIw3kem5LBQx2aAwsgZjA9AuqivBDNd2zP
         ZL3A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=2enC2mmZC/EZCW7FNLuaoNuCZn4H2i43OGhGH7CuntA=;
        fh=uA360uvxR9S0K/Y4Lovo7aIaGlBwzVBnnb2BKWupr/4=;
        b=YF/izcepGwHNuzBIrdHe3GmTvXok22E+wyTfS/GVPE7jUcchMfcWTdgFsnwjskbPgm
         DDQnIhwZzc5rlQTRMUcMgoPkeSqqm0DwUlIxxySNNlus0vPNUVZ4vSc0RllVu6Obhxt4
         Nd3kkmpz2q8QAE73p9bCdE4XWCW11qEtHZPog0cg6rr1dhxbZYPuUjV5dTUDcUwvEOCG
         cUjKnqgdJMP5GAynO5Cqj7wO7BTXtZJhSyzJoJTdzznGQmfxblQU3AhUsaQ0/QamrmRz
         GkChX08icuoREVKQg2yHiI5MncszXNiDGy1ORsKFhrfVftPqsx8Bt/x4abIvufqjUtV8
         pMgg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796975696; x=1797580496; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2enC2mmZC/EZCW7FNLuaoNuCZn4H2i43OGhGH7CuntA=;
        b=cYynCF/oDrbHApsVO1OYMbDLXUyl+VqM+r5NHQxr0ks54oNyvLzmT8+Br4WrfKrVRk
         D6IZsllvM1Bn5dYgulzqDcyEvgnnVfBpnZVuCmtvU3Y35ES0CVusGe9+5NIC8zGrXHu3
         +smnQGJeNOxDL4mQvwxnh0XkUkOpAD5/UAZGY4uRKVrOkBPzNaPyBBpWU9amGZM6ChpT
         r9JcTFdPZVTmUHo4wI5bQ5cFipTRUsmfB/TdxluSTcvFUOL3YbeZnH0+RENls8BY+3tk
         pYob+qZ0GOsplzsOUrPnWuo4rvVOPLnZGvi4HjhbjWMbCIDpK9la3+BiuipqqDlpPdXo
         2MGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796975696; x=1797580496;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=2enC2mmZC/EZCW7FNLuaoNuCZn4H2i43OGhGH7CuntA=;
        b=KnGLUQ2nol6l4n28dOjd/6UhrEfz2HjQk8Juo1mbLT0kNASUYeMo/GHpVMmNnsj+4a
         OoRn0w23VDUx3DbbqR6GL/qP245tPaSWxttFXGub022syp5YT8aWC4fN3pDBCBwqTdfI
         D2Vs1/mXdQdJoU8IYN5SITh6j1x2W/H7LBst9NVhzuGSaGIMiKVZOKDJ7zKgJOz4mCSB
         dq+BTCEH43YAowoysQS7L9xRzo48rPaZ9gAFI1O+XOSkgHRiGZLS3Z77MldYMs2znRGA
         U6Un2KIkD6FeLXDSud357ZcOSUwi1SpiBtP6rnBgb0IQq16jvLds1IViCblWzVHcv5I1
         N5/w==
X-Gm-Message-State: APuU4Z9RdJ2086VYNAU6er5XiUjL0RRP/Gk3vwJ1Xz8gKH3Ug6Jb83Di
	73EmYy1TOmICqZTWZmMmciXN+Iuemm15pOTk7uAx7wRBVqCwVVCA0E0Tb0VKmj8M/84OanWlOUp
	FXRa48SxV7HmPbxWV5JpFNcNiSyW4jTSdAHXEuStdVw==
X-Gm-Gg: AZFdTZcEVDxAkw0D/pbC0MfNTG9s/B+s8vNdgfVYwgUDfaa9Frhp/lGBfILWIEusAJ2
	NtP9eX1tXjjEhw9O6zveizH7rkE4tspFlWjkrmIQ885iPKXBq4Aat1x73Nv0WZk0vmZD1Ayp4AN
	FziywISU+aoGM3azl8oIQJBiMIzsCT6WuOQa8y2KPTBHplsx1ZylF+S4YnbJML3WvZ8MerD4ubs
	JOlCBm6zI7LEHOSqyBAkYmAVt+4ITAsEYqnVaQLQimCcT/IqgvFytHDn+kSaZYApCrZ/fgABRmj
	L55gNx1Zix2FbUGHPmydX3+eE0xvexIHB+WYjQvxI4DtPozQukF/WAQwY+Q5zBSMPMHF8Dkbbom
	kn5MnGnIms7uhrDByGTx8CR3kQlhoejm3wlcjkyI+Q+46sOPhN10RDmFIYQmXHmFrEN9AeA==
X-Received: by 2002:a05:6830:4c0b:b0:81a:adf1:ae71 with SMTP id
 46e09a7af769-8645be14e76mr2247900a34.4.1796975696387; Thu, 10 Dec 2026
 23:54:56 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211071834.3327922-1-dreamdiagnosis@gmail.com> <sashiko-outbox-262800@kernel.org>
In-Reply-To: <sashiko-outbox-262800@kernel.org>
From: Eishun Kondoh <dreamdiagnosis@gmail.com>
Date: Fri, 11 Dec 2026 16:54:45 +0900
X-Gm-Features: Aa3M54pm-Ypo5VW5bZQDkXJMC3AW4Y8ceBzrFgiF69IZp_7XUAKKKMxQDDB0sQU
Message-ID: <CAMyJkEKiYs+O=pA=FbAka4eO2RAGRNG2mRsXFFLrD21w_sirFA@mail.gmail.com>
Subject: Re: [PATCH bpf-next v2] bpf: Report RCU-tasks quiescent states in
 array and hash map alloc/free loops
To: sashiko-reviews@lists.linux.dev
Cc: bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> - [Medium] bpf: missing cond_resched_tasks_rcu_qs() in
>   array_map_free_internal_structs()

Right, I missed this one. map_release_uref runs in process context
(the hashtab uref walks already call cond_resched()), so it can sleep
here too. I will add cond_resched_tasks_rcu_qs() in v3.

BR, Eishun
