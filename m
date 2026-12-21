Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.54.127.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797813171;
	b=Ilug+g6a7yLA8yzFskKInjg8I3GmR/CnEHknQYRp2GP4Z9H1+9Y7tz262xJ9LJ6JySVA
	 oiNUeiEsVF+nrMI4Yd29SMNgZcLAti+qD84JmzoATiuzXHCVeGorGckFubJFKC/W+EMmH
	 fSIfCotPEiJQKJVg76Ez1GWQ5PfjgHwnIytld/hiCNlFz4PSnNzBUHOHWqeyw1DbSMwyK
	 4rUCWF2mEMJ/hMU65VK6PfJjiNKwyvYMFszGQM6yyEG570Uisc8uToku6HKkegXKXIbiJ
	 9oAEY392Wp1xUyFjFh7eCfyy9dO+JPPcDnPgqknj+1TV85ChG1XmAfVxKnNpnga2Ctw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797813171;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:
	 References:Date:Message-ID:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:X-Envelope-From;
	bh=4+RDz5pdWkGBboRmAHvR9MGiFyGQ5/RGAzTH5SYFE5U=;
	b=aqlCT+ny7UmTck/RYbWP6KaF3I7MCrm4oBapS5HZ80qOLjYfeaNHgLTqacRGqrivOsz3
	 uoWTIpGgunox5GiKPFjOuGq7Y4TNIl+dfiiEVLWfQl2Dydht9gzegNyljiWDAfwveNbUW
	 nmvliiCgvDImEL9oH3AV6CMNlRE8kcDNmM+ghR5569IiF9HB5gx7aWrZs1bdfOQ1p0SUI
	 f1frSJtvvz2L9fjfD1Zh+Teux6h1yJLStjsshumjHAUyWfbojXjZFyYhgd0BgWzRcY4lL
	 gRWxxxRDszkyd8Ah0cfF9Ybl5FiuWMm/++1FRA6dr2EW7FiLaS0dTaUKiyqcrz4+ivQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=tychen.cc;
	spf=pass smtp.mailfrom=tychen.cc;
	dkim=pass header.d=tychen.cc header.i=@tychen.cc header.a=rsa-sha256 header.s=spacemail header.b=CI1xWo1m;
	arc=none smtp.remote-ip=198.54.127.131
Received: from out-2z4y-a131.jellyfish.systems (out-2z4y-a131.jellyfish.systems [198.54.127.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 023FC606A31A
	for <bpf@vger.kernel.org>; Mon, 21 Dec 2026 00:32:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 023FC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=tychen.cc
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tychen.cc
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=tychen.cc header.i=@tychen.cc header.a=rsa-sha256 header.s=spacemail header.b=CI1xWo1m
Received: from [192.168.77.149] (ec2-52-197-241-54.ap-northeast-1.compute.amazonaws.com [52.197.241.54])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail.spacemail.com (Postfix) with ESMTPSA id 4jszjm3pv9z6tkM;
	Mon, 21 Dec 2026 00:32:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=tychen.cc;
	s=spacemail; t=1797813151;
	bh=4+RDz5pdWkGBboRmAHvR9MGiFyGQ5/RGAzTH5SYFE5U=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date:From;
	b=CI1xWo1m4cUvnDi2VZlfSo0ksTtNX0bTaXTxIYl2MO68EVPZUjoAA897UeAsqlT3u
	 IwxwPXEG+AZ+2O8oQNBTap0ifFeenKTbewNhtcdFPjszXp0WA6dXxnPeTZSwu2LgVQ
	 x9yepDRxTesEigpKXmPsovvS9pPIXVMU2hI3GCRsGWNzm3KWkORdAsioyXmgxd/zJy
	 IjKafPIObVH/O/h1eh6Ej6ciGNeO3Z4+mNExinWZpH0QzGqT1qs/zcPrUSDm7fM/Yr
	 5Ixdvb3vhx2mN9dn0tJw0vk68btC5w4aBA7KaIP1MH7YH4hoaKg0UML5hGGs97gw1B
	 pa9cQNscI5KMA==
From: Tianyi Chen <hi@tychen.cc>
To: bpf@vger.kernel.org
Cc: ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org,
    eddyz87@gmail.com, memxor@gmail.com, shuah@kernel.org,
    linux-kselftest@vger.kernel.org, qmo@kernel.org,
    ihor.solodrai@linux.dev, hi@tychen.cc
Subject: Re: [PATCH bpf-next v10 0/2] bpftool: Use batch lookups for map dumps
In-Reply-To: <cover.1794380384.git.hi@tychen.cc>
References: <cover.1794380384.git.hi@tychen.cc>
Date: Mon, 21 Dec 2026 09:32:26 +0900
Message-ID: <179781314658.375865.8683680105133117276@tychen.cc>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Envelope-From: hi@tychen.cc

Hi Alexei,

> RHASH concurrent-delete correctness requires "bpf: Fix RHASH batch
> cursor loss" v2 [1]. Please take that kernel fix first.

Thanks for picking up the RHASH fix! :)

I gave v10 another spin on bpf-next and all the batch dump tests
passed. I also tried forcing -EAGAIN on the second batch of an
RHASH dump, with no difference in the output.

Thanks,
Tianyi
