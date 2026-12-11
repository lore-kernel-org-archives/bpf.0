Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796980949;
	b=alcfwbrbyAcSJjApIkakHSwrFoM4bfjWB422yQxn0LSR4YCmubMcMO4wilACjPAeltBp
	 aa5T0XfsZqKQVQEJ+9c2k8o8rUsbDyQ4k3PsGcEGTegg148mdRaJTIv6FQNEivpbaGkic
	 HURn6GPxpjSqUi6sssmV79f1TQbpfTKAhwCBI4uPus06Nw9g3vfgWKVDBCELhTMUNii7u
	 8qwhUxhvzByispB/KVRAcD2T03G3WU07PWM6YW4Z2oHSMH7uAEVK/Jwf6SEdG/bfbSgsA
	 vzabSbapiV3PSTVqT7d3kPKAvKELfDd/pslp/Pprff3ketg1PvK5sN35vfNcPy8O2WA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796980949;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=Gd3YkXEhkOmOlgEfRaYq4ORaCa2YGkFNJCpq9AXRdpA=;
	b=r4y72QBUn/0FNRORPMUokVCNj8/r1v5KeQigMPMbeeMiasJ9XyLQNDJRz/GaS3flw+zk
	 4hj8Cvm5YBG02nKikPqjVALo/AOBo5SmXQm55Fn9IcvwN7xFjX29n6I3vp6Yp07AddOgI
	 YNiYeHBIpxri8U3/D4JMnxyFYEElAtVWb8ZAhgBNsrDAce5p7tZqE5EElyHemEXw/Hzvh
	 PY8CpYK7QAvNyLEzYp7TUecIrjHHkYqBfP5hzboC4sdPX7qrQhyKG7ltt1d9IgQ6kCxoe
	 U6U9xXIU+KLIWpr9Mm177tsx1LTays0Una8BKpuwBmnLkkipLEhGExWWm/X6czTW39w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=chODC2Su;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.47
Received: from mail-ot1-f47.google.com (mail-ot1-f47.google.com [209.85.210.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED3DC606A31A
	for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 09:22:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED3DC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=chODC2Su
Received: by mail-ot1-f47.google.com with SMTP id 46e09a7af769-86288992de5so304869a34.1
        for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 01:22:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796980948; cv=none;
        d=google.com; s=arc-20260327;
        b=Riq7dXPSd0EBu/ULOlxdcmmMsNYiZxZO1GicBOfHuLw2uW7VxHZZGf7Ge8Eibl/PDD
         LnSejkkIRAw1osTUUiAEwuzYhPQss7IqByQJcEcm2Py59H1kheWgu1WZWG793VbULyH/
         ymGoo38byq6lbwvHRZqY/jGYi422lS8hpaRC7x8keCdSfzbRqOIAUtH9DpBB73IWPyDr
         doxYiwQ1vXud0y/jjVvgBD30ZOVYbKScXURDO+imEoeY5T4FN2/QT2czm2UswDLhBbXu
         W5ij/ghjDt/oBHOlrIskJTEflVY5kMqZ0+QgFefGf/iCa4N6IXPahsKsjrta6nMYg9L/
         wcaQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Gd3YkXEhkOmOlgEfRaYq4ORaCa2YGkFNJCpq9AXRdpA=;
        fh=uA360uvxR9S0K/Y4Lovo7aIaGlBwzVBnnb2BKWupr/4=;
        b=cJQfDIOpqovVUZMu9ar+ArhiTFebhFEyWud0y3CMjj0tbtSdttG9HBKaZvCGvEQdni
         PzOsuAg4ozK+vwfbQFrgpc7ZPmrPzrCdomNfhNb3ScI6IjLHNXZSHc4RsqGXS3pYlhp8
         xqQAzTdqO7yboLjHB0CWQSJEInu1k29D7slrVcVtHbsMjVdBx0CPq/8Nhax4HRZ6eTWt
         4oP2VM4h5xX/CBbbX3SS9vijnngmy6nEVUdoZ2F2j2sIvfpT/rmbUlwBQwfVroDxbZtJ
         XRR9bvvgf2bOC5KjHgnOEsK3oGpfHZTwOo1I6h8qoAAvFmtP1ckG9pifQ2V26aFEzcqP
         8A3A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796980948; x=1797585748; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Gd3YkXEhkOmOlgEfRaYq4ORaCa2YGkFNJCpq9AXRdpA=;
        b=chODC2SuIB3Xm4sBVlWS/9vXFUFfTlWrqwNNUpK0P2eG9OEmKPOhIa8nvIasz7aQGV
         cUiToQLnkA4lIFHgdi4B/xBXU3k5vegyle27X4cvtuupqzIN5RgNrk0raSFzhfBoZLTD
         3tiZN/zJTST1jMpXqwP+N0K3rKQ6DZt63x9qZ5/JxvzNkxohQIZHuTxhPAYn/wIpYXBj
         kJSmZMHr/y50XTR/v3Q9nvzpYHfytb7lJ1MPd7LqDZIsjwwtZwILaqGuUiodZTwn/Nhu
         O0NXga6csAl2xDp4JeVwaCUQdfEWwgJaEqOvtm7rPRl9uYvIFWjUr1eQdFdFMeF3WT3j
         Ynpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796980948; x=1797585748;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Gd3YkXEhkOmOlgEfRaYq4ORaCa2YGkFNJCpq9AXRdpA=;
        b=15tIJFiVUQHlFrTKgSKRVcyqJAvxdE1QnV3ldcag71Nd+JCHnRES/Bfr4gbR8ni6ZE
         3nNKuI4h7+poZ2aiXfPM3StakpoVr5S9yo5GFMw+z8ilBq9fuk6Rcqg0DL85IHYd4l8a
         LTQAZqW6HTwLjvDz3HPBWZ/+6QdIUr5WdmDArQlc50IaHhm0FDahh/y/HHGY+X7KPFG0
         6MNHQKiAoWa1E468a6bhLObBLcuyMvP9zmnIW9W5qIODZEOYOwLg9Dg74K8TAJIhwpfv
         EIZ7ft7/b+ay0439/2LUeGgFGfMzLOdiaMfPHlnxqumvU/bZu0zgDp/M9c+3Opa+s2c/
         W2cw==
X-Gm-Message-State: APuU4Z8x9SASWfX/+owLXIhDWX/VJGvtkVSNnNf/Q6xoADv4RCGhmjgM
	NJvmZu5wO0IH2oXBeoxm2hIOrXmcoKjAFJOqJGq4yYN9nKDfM0Fab56J/QNEOKYfpXpVCjuf3VD
	l1h+hFW4JTD8tV1vz4HSAa9uOdloQfG0zWCpKC/dsRA==
X-Gm-Gg: AZFdTZdS91evTXKSiHLB5OofCVwF2S5kejgqI9C0i1GRU7vRnnEvcEgp21vjOvyIq7w
	7ilBeI3b9qFjkOuPUw5jivjnjt/PBB8q+VV8VjnPbg2Ofv0pKc8NEJcA0GylQuQ16dxIDz9E1yf
	KK20HxNvnmihWKa69Y5yOKmII8/z8iOJc69mbvix3uw9WtEHPh8XMhdk2Gkv33H0yynLtWiXSdR
	EcjA3o3V8y7LE6ln5pQzR3jNahUsIfpmcSiVAkq9v7x+57oDbrG66EGoHsMMJJzwLmQkRBPqiK4
	TTMWdFcKBYY3TnCaT9ppq5ZWEq0+W7psklMwAqQKhTytwb3zzWM6TimwW5CXOIDMnzKKHFWysW3
	wetHtdJVokb0hN11VZHznm+cPppkIvxS5E3o9pHnPsjIb4+ngWVttb4nRPR9kWPV0flwsjA==
X-Received: by 2002:a05:6830:25c1:b0:85f:6f:6c39 with SMTP id
 46e09a7af769-86460853311mr765554a34.13.1796980948005; Fri, 11 Dec 2026
 01:22:28 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211085720.3408761-1-dreamdiagnosis@gmail.com> <sashiko-outbox-262970@kernel.org>
In-Reply-To: <sashiko-outbox-262970@kernel.org>
From: Eishun Kondoh <dreamdiagnosis@gmail.com>
Date: Fri, 11 Dec 2026 18:22:16 +0900
X-Gm-Features: Aa3M54qh6SAf1n_lZY2BMySjiWX8cLBWcfEdDI_7sJmhX4-0gxR3F0Rj2qz-L_c
Message-ID: <CAMyJkE+gN2SaoREcapOAQ3cGoAe0QUcQLKekGyn06oPH9+FigA@mail.gmail.com>
Subject: Re: [PATCH bpf-next v3] bpf: Report RCU-tasks quiescent states in
 array and hash map alloc/free loops
To: sashiko-reviews@lists.linux.dev
Cc: bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> [Severity: Medium]
You're right about the lock cost,
so I'll batch it in the next version; the O(K^2) part shouldn't matter
in practice,
because the load factor keeps chains short

BR, Eishun
