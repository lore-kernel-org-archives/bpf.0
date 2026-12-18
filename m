Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797604742;
	b=zdYoDVpOUbRWsvv3si9tFa7vbpPhcJnsed7job9KN0wFLncFMh7WvlSZlIABjn+DRYHZ
	 pjSKRYVHX2RSVOC8wOdufGNsRLX1sXw58ZdsxopthZ8tpkFoqhD2TlwlyCPM+xmj6zwRt
	 uKfslDAkhRONULZtH3sSa8rZRGpJO5HbodkgkbDXRJ5KedvRkm9En5GBGJqB46xpq5Hjf
	 Me8XalRfKjuG2ZvQ4U/gL964HQTtXSw8lQVLUfrMdIjlqbPe3ODE67TSH2d2Ppz0ZwOqm
	 fAX5ORZ+pQGlafsCW9MXSqLf499yKUfjaG6YrIKVM8ixBOriifOvdyBZq5rzTqOQvFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797604742;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:From:To:
	 Subject:Cc:X-Mailer:References:In-Reply-To:
	 X-Last-TLS-Session-Version;
	bh=Jbk7qRN4ccILcsvEEet78WLDELJLMTK/O+hAyson6bs=;
	b=Ok7CtXaOeZAusuRy637dNfdSDUWe9h7yRmyTP1vv5eMM2jO2wc8dbhG6zrGlTkeWxaNy
	 cOdwOiNhHhOhwm8jhfOxuMzu1+2W8DVoBu+sdXDK2FqCpzVhdimQZsQPw+mjFglSCFAnx
	 TcFTN6JX0il8iFt4Bxq0kH1ze5PuGO+UCwOmaEIDfq7pdh5GWZ5t/OD+6ke3IpaYtIkXa
	 H01YPP/MN9XauuQ8kBFTLLJaEzrvQFLRL8UiCBCNk98YVT0pc114IrtChh9sbRiUlab7U
	 EukCL+1RcuPUlrSzYzTj8j2gBAQ0VQGPZY1ciYB2dSNtM4nTJiUTH+zz0alHe/XLnpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Vr5h2aoq;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95A57606A32E
	for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 14:39:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95A57606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Vr5h2aoq
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 73135C072B9
	for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 14:39:17 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 4AE7F6044E;
	Fri, 18 Dec 2026 14:38:59 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 41DD9103C1017;
	Fri, 18 Dec 2026 15:38:54 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797604734; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=Jbk7qRN4ccILcsvEEet78WLDELJLMTK/O+hAyson6bs=;
	b=Vr5h2aoqUlbXhY2X6QmDaHEZ9pQl7BwKJ6+GsGUYjqHIldIkNOovvDY2R2onKgVevc+TtA
	q/I8IksuuQnaKLiGPuq18JiFDnV/ibnYFH+LqCE4EuisVqLBSUz1OYsDcGS/LRCMhlOfiv
	/kHzV/BXNgLHkDZKMgmbkvdESc0AO51chibgGjyeMaRF+SdLV1Jb7Cobq0j6njnktgatLP
	/YN7tQZjc5upNiG5P1iNrjauihL8yfGsJEga9qMcZJ4CKUiy9L4wvjQoi5vr/Jbvt8vjMt
	PfkKY8ONQGcxJnqoKk+QH+WrvEk3QuVJWDWFO9GLvzsUYAJiPF3elx696lkJtA==
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Fri, 18 Dec 2026 15:38:52 +0100
Message-Id: <DNNXP1SL9AN0.3NM1TXU5OMIK@bootlin.com>
From: =?utf-8?q?Alexis_Lothor=C3=A9?= <alexis.lothore@bootlin.com>
To: <sashiko-reviews@lists.linux.dev>,
 =?utf-8?b?QWxleGlzIExvdGhvcsOpIChlQlBGIEZvdW5kYXRpb24p?=
 <alexis.lothore@bootlin.com>
Subject: Re: [PATCH bpf-next 5/8] samples/bpf: drop the tracex4 sample
Cc: <bpf@vger.kernel.org>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261217-drop_kprobe_samples-v1-0-561ac9b1a3b9@bootlin.com>
 <20261217-drop_kprobe_samples-v1-5-561ac9b1a3b9@bootlin.com>
 <sashiko-outbox-275560@kernel.org>
In-Reply-To: <sashiko-outbox-275560@kernel.org>
X-Last-TLS-Session-Version: TLSv1.3

On Thu Dec 17, 2026 at 4:23 PM CET, sashiko-bot wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] samples/bpf: commit message misstates tracex4 hashmap key as
>   caller IP
> --
>
> commit da3253e4ed9ea6e5640b06a4ba235b8708a78665
> Author: Alexis Lothor=C3=A9 (eBPF Foundation) <alexis.lothore@bootlin.com=
>
>
> samples/bpf: drop the tracex4 sample
>
> This commit removes the tracex4 BPF sample along with its Makefile and
> .gitignore entries.
>
>> The tracex4 sample hooks bpf programs on allocation/free functions and
>> collect statistics in a hashmap keyed by the calling function IP.
>
> [Severity: Low]
> Is this description of my_map accurate?
>
> In samples/bpf/tracex4.bpf.c, bpf_prog2() keys my_map by the allocated
> object pointer and stores the timestamp and caller IP in struct pair as
> the value, while bpf_prog1() deletes entries by the freed pointer.
>
> In tracex4_user.c, print_old_objects() prints live objects older than one
> second rather than aggregating per-IP statistics.

Yeah, indeed, I may have mixed up things here while writing my commits.
Will be fixed.





--=20
Alexis Lothor=C3=A9, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

