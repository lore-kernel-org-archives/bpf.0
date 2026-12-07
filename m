Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.79.88.28
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796670678;
	b=AV2wohk35PcvCYbZBMRcP/CEp2P8YDXOLDc7i04Niuc4QoEUtx9dqJIkEaTjIVXbovWY
	 g1ypGcQi9EWQQCVUPjfMJ/f6gX+SDV35OvxVsAOnu50UOOdjo8NztMFXAJQWCfUMr6YY7
	 L2MkPIy3FF4eo34scmatJV9VYC8zeXNXYB7NtZi8P1hFPg5unHRdj7tfLIwU8yqfF8hrT
	 PrpwpxwFd2HHt+OIR2y4BoSuIS8pMmGZrwx9cbMouSF2xe2fS5cw2m0j2tjghA237J57a
	 iLk1jBZFFWXOcmJH88KcDmCcF03Zyzw8LoZAa++8TiE2ANmzELd7nX0FLcyu0/sYuGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796670678;
	h=DMARC-Filter:DKIM-Filter:DKIM-Signature:Received:From:To:Cc:Subject:
	 In-Reply-To:References:Date:Message-ID:MIME-Version:Content-Type;
	bh=1PUZwlEatVU2KyhzYTuS5B1myENy9Pr2X9nigimUkV4=;
	b=SKfsVGI02vp/bpej5S0LEeFZmP8cIts/Vcxat8WCGTlDyHZ4mEAd0MMyMixIyd2liocU
	 uaPwxAlOQFCUw5Sx99TiZ5QGYe0jKP5BBVn9ZXeyxEbmxMkSZ1kbJmIngrXoZwFxFLAWI
	 Z8arS/JtoEDbrU1LcmIy4/kjM2+inKzdHpy1lQxcNRtT8PgtrG8M9p1HFEByLO/squtFw
	 9zzayQdu9WKAETj5mcmMwuOSI5qbviWIBvIBG6/mPchxNNYlFHfyMdKy9dGkAN1TpjYjV
	 G23QMCFg4ws8mrm2qLVpwf8MpwucMWkf1k+4yrB/9pBJZ0FS/EMBJa2GyHXAk84s6sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lwn.net;
	spf=pass smtp.mailfrom=lwn.net;
	dkim=pass header.d=lwn.net header.i=@lwn.net header.a=rsa-sha256 header.s=20201203 header.b=Z9VL8IJi;
	arc=none smtp.remote-ip=45.79.88.28
Received: from ms.lwn.net (ms.lwn.net [45.79.88.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6732C606A32F;
	Mon,  7 Dec 2026 19:11:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6732C606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lwn.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lwn.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lwn.net header.i=@lwn.net header.a=rsa-sha256 header.s=20201203 header.b=Z9VL8IJi
DKIM-Filter: OpenDKIM Filter v2.11.0 ms.lwn.net 3040E40662
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=lwn.net; s=20201203;
	t=1796670671; bh=1PUZwlEatVU2KyhzYTuS5B1myENy9Pr2X9nigimUkV4=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date:From;
	b=Z9VL8IJiD5u9qla1MIpCh1nryi4GQKDpH0+OhLTTyfypw3cBfQKKiKgiIJ0+vSYIQ
	 eGIQSFcAm2GMNJKyT/gk0Q9O2I93ecSAXNADQCyr1nSmjeFh2bWkWw5vGsnGJi0BGE
	 UExcMa613orQiCidB8Y2pnwbFEg0rJulqfJKimSBUDPR2AqWeFnP8yuBx6OvH1i+eE
	 Ld79jNACVdhvKB3Uw4870OfcayZefoiGwTxjlBl0vq3SJ4PpHkiBjuiIStnX7Dxjh+
	 PBQEi0eRPSUbpchga1x86EFeJCGVwq3dtayJWin9+17+Cf+ieF59A9SyGKXDAGz6LW
	 TIWEwpryOyBoQ==
Received: from localhost (unknown [IPv6:2601:280:4600:9f::1fe])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by ms.lwn.net (Postfix) with ESMTPSA id 3040E40662;
	Mon,  7 Dec 2026 19:11:11 +0000 (UTC)
From: Jonathan Corbet <corbet@lwn.net>
To: Mark Brown <broonie@kernel.org>, Kumar Kartikeya Dwivedi
 <memxor@gmail.com>, Eduard Zingerman <eddyz87@gmail.com>, Daniel Borkmann
 <daniel@iogearbox.net>, Alexei Starovoitov <ast@kernel.org>, Andrii
 Nakryiko <andrii@kernel.org>, bpf <bpf@vger.kernel.org>, Networking
 <netdev@vger.kernel.org>
Cc: Linux Kernel Mailing List <linux-kernel@vger.kernel.org>, Linux Next
 Mailing List <linux-next@vger.kernel.org>, Mark Severson
 <gr3yf0x87@skyn3tlab.com>, Yonghong Song <yonghong.song@linux.dev>
Subject: Re: linux-next: manual merge of the bpf-next tree with the jc_docs
 tree
In-Reply-To: <awhFZdaQIUEMbV9W@sirena.org.uk>
References: <awhFZdaQIUEMbV9W@sirena.org.uk>
Date: Mon, 07 Dec 2026 12:11:10 -0700
Message-ID: <878q203nzl.fsf@trenco.lwn.net>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

Mark Brown <broonie@kernel.org> writes:

> Hi all,
>
> Today's linux-next merge of the bpf-next tree got a conflict in:
>
>   Documentation/process/changes.rst
>
> between commit:
>
>   138ede2edc502 ("lib/Kconfig.debug: Set the minimum required pahole version to v1.24")
>
> from the bpf-next tree and commit:
>
>   edb9f53371e4a ("docs: changes.rst: set the pahole minimum back to 1.22")
>
> from the jc_docs tree.

So I pondered on this for some time, trying to figure out what was going
on here.  In the end, I reverted edb9f53371e4a, so that Linus only
receives one opinion on what the minimum version should actually be.

jon
