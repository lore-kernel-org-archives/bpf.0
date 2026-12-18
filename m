Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797604874;
	b=5b4GpinxaLU+mDYUp/31tPcGdOnUkx+T2pMVxJgbW9uzgZ79FkCHuuBZnqvFw5xyB0/H
	 lFsHpLTSkIy+EvVerV5ej4vSumc8Gsfm03knkOPXcpZcah+H4jYUb5a9DHC5jfNARK8r1
	 0XjDZvqjQGN8H4+hpUJNRFGKCiR/KdCpGZAN8TziPJ8lnVcn+nNyVWRE3fYW3+mIVnQW6
	 BbXO9jOccw3V6XMzbS2V2+4KpQQHIE5FwC/vLz8Da4cFnkh97u1l/lweBULuskrwWk/4n
	 zABpTKkzk9wUCNYiz3tpXkg0d0JtbiqZteItzcWZoSOCif+87tZpDvXK6ASdf2XHw+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797604874;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:Subject:Cc:
	 From:To:X-Mailer:References:In-Reply-To:X-Last-TLS-Session-Version;
	bh=XMZFb8Am47Ksfgep9gbLq4OCqreyuorGiE97tj1jYZQ=;
	b=5Si+IMIckIrfa53blTS0gaNp8RWNfEwBSE4P/XO9kmmJEG+dAyLwqnTOLdwxlrZTIzbM
	 WDLcYsNURacXSpfDrRzVB/VhRrxk2xXSPIRjKtwzT7DOsFyRUl5GzafAfF8z6e0faKhmR
	 PRiJ+5P0YAoOSWhYEKo3+b+VOM9leQGQv1KTvQTmBWdKUgBc4nFgUixJI8fMUDWlBfkE+
	 amagdxbwCZlbMzwJfLRBhwto0jRhjGCIXSGzrcMikH03ZOpYWYOGyOcArrudmlUh25E6p
	 rTybUesbeHpq3/c6zpQB9vGfvC5gOhxjCuqJhIHPyuARCatc9Y2w7uNq/5iSJ8XVg8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=NXDclZtx;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63920606A32D
	for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 14:41:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63920606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=NXDclZtx
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id EF64FC072B9
	for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 14:41:30 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id E9DBC6044E;
	Fri, 18 Dec 2026 14:41:12 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 11402103C11C4;
	Fri, 18 Dec 2026 15:41:07 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797604868; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=XMZFb8Am47Ksfgep9gbLq4OCqreyuorGiE97tj1jYZQ=;
	b=NXDclZtxIXDccrL5nGwj2U2PIwPHVzSZWYeJdqqLaWG15SPeq1Px2wjRviQekk7CA9UDBU
	ubuhdVq7+8XFTd2mqGTZp2dCdpFHC2EOTcEyRHbNIIJaYRa28sPRPZC4+rHP21Za2KBGN0
	rVEncjyenSLTdaHZMjVRdpBMnT/5VtnLApbeMFUEUS8NOfJEasd2aRZxcjNW6XY/SZapaY
	ioBzEj8yNej8dzhYUZXoqRgoR4CASHeCvV1PT8vp97KZD7OZjJKLYWllHgHQFETtEfxJdM
	Gr6qMqxxYx3s4tSbUjJ9NPw3qEZ4lmsfXvKLTkexJc7dnZCRU1jodRyblKeZBA==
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
Date: Fri, 18 Dec 2026 15:41:06 +0100
Message-Id: <DNNXQRHGCNJ9.2M9M8GA0TVH88@bootlin.com>
Subject: Re: [PATCH bpf-next 1/8] samples/bpf: remove already dropped tests
 from gitignore
Cc: <bpf@vger.kernel.org>
From: =?utf-8?q?Alexis_Lothor=C3=A9?= <alexis.lothore@bootlin.com>
To: <sashiko-reviews@lists.linux.dev>,
 =?utf-8?b?QWxleGlzIExvdGhvcsOpIChlQlBGIEZvdW5kYXRpb24p?=
 <alexis.lothore@bootlin.com>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261217-drop_kprobe_samples-v1-0-561ac9b1a3b9@bootlin.com>
 <20261217-drop_kprobe_samples-v1-1-561ac9b1a3b9@bootlin.com>
 <sashiko-outbox-275562@kernel.org>
In-Reply-To: <sashiko-outbox-275562@kernel.org>
X-Last-TLS-Session-Version: TLSv1.3

On Thu Dec 17, 2026 at 4:23 PM CET, sashiko-bot wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Low] samples/bpf: incomplete cleanup of stale entries in .gitignore
> - [Low] samples/bpf: commit message omits tracex7 removal from
>   .gitignore
> --
>
> commit fd319b4f1563a068d1a8b8067fd5ce1ea52d7232
> Author: Alexis Lothor=C3=A9 (eBPF Foundation) <alexis.lothore@bootlin.com=
>
>
> samples/bpf: remove already dropped tests from gitignore
>
> This commit removes the tracex2 and tracex7 entries from
> samples/bpf/.gitignore after those samples were previously deleted.
>
>> Remove tracex2 from the .gitignore file as it is not part of the samples
>> anymore.
>
> [Severity: Low]
> This paragraph mentions removing only tracex2, whereas the diff removes b=
oth
> tracex2 and tracex7.
>
>> diff --git a/samples/bpf/.gitignore b/samples/bpf/.gitignore
>> index 298124e90c041..b5b2ba63bea65 100644
>> --- a/samples/bpf/.gitignore
>> +++ b/samples/bpf/.gitignore
>> @@ -28,11 +28,9 @@ test_map_in_map
>>  test_probe_write_user
>>  trace_output
>>  tracex1
>> -tracex2
>>  tracex3
>>  tracex4
>>  tracex5
>> -tracex7
>
> [Severity: Low]
> Should test_probe_write_user and testfile.img also be removed here?
>
> Commit 118740b87015 ("samples/bpf: remove obsolete tracing related tests"=
)
> removed test_probe_write_user and test_override_return.sh alongside trace=
x7,
> and testfile.img was added by commit 14846dda634e ("samples, bpf: Add tra=
cex7
> test file to .gitignore") specifically for those tests.
>
> Six other stale cgroup sample entries also remain in samples/bpf/.gitigno=
re
> after their sources were removed: test_cgrp2_array_pin, test_cgrp2_attach=
,
> test_cgrp2_attach2, test_cgrp2_sock, test_cgrp2_sock2, and
> test_current_task_under_cgroup.

True, and true, both the missing test_override_return and all the cgrp2
files will be dropped from gitignore in next version.





--=20
Alexis Lothor=C3=A9, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

