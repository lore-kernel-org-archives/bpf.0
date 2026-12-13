Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797198304;
	b=mQeproyq2MHyAajLFppgjrnmEMm05bXYBFAwOnklA9QT64FvW7pQKWYbLgCnIsv7zGNs
	 QSNmtvxapROgzy+EVtfKw2qN5n8l1Tpc+Uz503IJbawNEnUz2Kp9zHYXjeJcR8P8yRRe4
	 9SYeVN7vNi6u9I9yPXZkWfdzcpljN6ddibuZNZJl8emIXDPbaGZiKssFlixS4EcPRLZKE
	 1wVrYb1fGBZtuIQmOH2bdhiwNUHyTccZqGHSdxcEXwxqbhcBzI9wm3L9QqmbZTDCIyxr/
	 6MVfr/o7vcFP59iFyUc6aLItKLmGiN8hJ8UNvEWns0Mx6id5nGySAsUS0t29igr/lGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797198304;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:Content-Language:To:
	 References:From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=p5yTyzcW3dSyTXEfv/sWE4Bv3pWNiF3FhZIkJ/enckg=;
	b=CfVcCW+W9Whwg88a+uDR3PFwletui1uR9UrDOKzOsefL1fcCzJOnchERTq1imd/vFEPc
	 OGeKEqSMFPbzKdZezSRG1UPSwKT1qMRXOCt04x5nqc9g8yCruf7FUVeT8yCn3ov0PKbHR
	 0eT9f6YgnmOAe23IspQL/HAAOBKaJT31yXsIpDI6+pCIjhYVw+Rjg2rwcZRkITFLfV4+z
	 NAEIr22YjV6bcSt6o9xAswlWRE2sbhJMUDJjqkvWGYuPXbWiY9haE8meBpmQwZo0O/mN9
	 FCiXeTJx4jhZTpynVEWKHs6Y1ILQSebCjdaKKFXkQSAn53bF81BxdLUIy5OhnXZTo+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=blackwall.org;
	spf=none smtp.mailfrom=blackwall.org;
	dkim=pass header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=MW9i8LTA;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85551606A339
	for <bpf@vger.kernel.org>; Sun, 13 Dec 2026 21:45:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85551606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=blackwall.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=blackwall.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=MW9i8LTA
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-49d05d51553so18834675e9.2
        for <bpf@vger.kernel.org>; Sun, 13 Dec 2026 13:45:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blackwall.org; s=google; t=1797198303; x=1797803103; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :to:content-language:subject:user-agent:mime-version:date:message-id
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=p5yTyzcW3dSyTXEfv/sWE4Bv3pWNiF3FhZIkJ/enckg=;
        b=MW9i8LTARC95JcbVBrwCpMlOY2KPCDOajus3TgztgHcb5L9IgdEVwF4f1kxuc80AfE
         I3V9qd9SKWSSyD0tXbRgIFKVRoInJM8Vd/EqqAb7vouh8/pnYXWZ0Vpu682GGPSzkptQ
         Xo+WSprhU6l5U96/ON6KZD8E0PjiEoPO43OqeAOBxuYIkmu7uYHXjpFmngnKHT1gkqY4
         Y5Ps1N3zh4Hbfbx7V7ULXyFDZDKRUTW1jO9cAwdLqJaAjS2gf9ceMDMvroU9b3b6gv1H
         KtmZsgHY13ojdJcdy+E6Po3fYUDwoyde3yNfXK767upVxWPVFZ+nzgH9E3+R7pJHAXmp
         ZsJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797198303; x=1797803103;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :to:content-language:subject:user-agent:mime-version:date:message-id
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=p5yTyzcW3dSyTXEfv/sWE4Bv3pWNiF3FhZIkJ/enckg=;
        b=EMeHz3h1y5MZKWxbGWAs5PGlUplIR5wN0IHiaaG6wja/JDnCTXWhFNCfja7d5Ae0ec
         2A3tV+q05GpZasSO2dvNgvGcMZ7QSvUzcM82aY4Cug/F3I+G/YG+0lxTI37J7wt2OXG3
         mp42+VsdzT5x4sj3F2WM3f2U5q94U4CPWRUYSznc41deAoXaE3ANt6bvPIIqeoVXYw8q
         n52F7rbKdeA+Va6noHvbklyID9r7EGQJbPoIRfh4ECO/BuiJDXdbo48fJJ8Qv2uW4Yk4
         hn7cou9TadiSW9x2BLybzqP/dqF7qMztWC1P1DXA1jOgo4IhzkxFJForW6aJf7bDFYpc
         sWmw==
X-Forwarded-Encrypted: i=1; AL+hErGRknaE5QNHBJT9fzhbqXV4hGmWRPMDqb3E3ZalfTpIJvNiBBHDMCQQd3JWCpiR2+dhyLY=@vger.kernel.org
X-Gm-Message-State: APuU4Z/o64ZzWGEPQ/+y6xyCWl01qI2ZnoFloqm0wYjz8OG4+kbXUzEF
	fm0P/UmACERp/gj6AzyLmPoLgFqPoEgNirfO1Grh0JCkUHpxyY+DkEiAcCB2EVo6S2hrZrgtzzr
	RJY5UX1o=
X-Gm-Gg: AZFdTZdsRWf7150955SyQu8S8JrM1uGaBfm45x347hDw01ey1o9RMpBm+Ls86iYS5+Y
	QsCtK8Zj5FCeFaCpC2GBh3zoVtmy7ZHJtTyfOfJk1mwa6Th1nLTE6msaXt1MIXJ3OvADk8YOV2S
	Qnt4uFHZDbRBsI1OGYiJfDEG+uPrBKdvEx8B4/ZJiODQg6yB7Q5g/AMSUjsZlDWeOn90Iti1F24
	Mz5z6BLAjAiuKXmzO7c7euq533R1OxWFN/5OFgLqIGvPYqnU92KtD/GH2cQRUl8nGD773oEAoV3
	BZ/WNJxwjEQjJsdtBn+nigxeHRKSghOILECps0tgUV+BrTHca2zY7J9TFbA8/1i6P1OCgsT/YxX
	V5//Z57di7Ciz338cZLZAu0ll5TMuexCSPEDEgxrRVgemKgjgjrYD4S0oIAw05PAY42/Ui1hJtQ
	tKnd2d+7LF97GmMf0B3HDMRWbAdRDr3z8IiB3JmIY334bZZHJPmMXPUvXRWpdbRLHRMz3LRj2z+
	hoS/t0W3sxySF3IolwHA7tXbfhvf42qa6PDnXWWB6fdzzrHDe9i6ltQ/EVMtqiqI+amQvEGQbwY
	gg04WEkPgn0vV3+JjPIz5zWBJ7M7GI4gzXH301gw+BEu2ybdqwHOS+HC994=
X-Received: by 2002:a05:600c:b90:b0:4bc:23ab:9b84 with SMTP id 5b1f17b1804b1-4bc368a5b6emr72311925e9.16.1797198302788;
        Sun, 13 Dec 2026 13:45:02 -0800 (PST)
Received: from [192.168.0.161] (78-154-14-127.ip.btc-net.bg. [78.154.14.127])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7ba3e4sm229416685e9.15.2026.12.13.13.45.02
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 13 Dec 2026 13:45:02 -0800 (PST)
Message-ID: <826cfcd8-e343-4bed-913d-e3d88451bf2d@blackwall.org>
Date: Sun, 13 Dec 2026 23:45:01 +0200
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH bpf-next v2 06/12] net: run the legacy XDP program after
 multi links
Content-Language: en-US, bg
To: sashiko-reviews@lists.linux.dev, bpf@vger.kernel.org
References: <20261213211334.3483437-1-razor@blackwall.org>
 <20261213211334.3483437-7-razor@blackwall.org>
 <sashiko-outbox-267287@kernel.org>
From: Nikolay Aleksandrov <razor@blackwall.org>
In-Reply-To: <sashiko-outbox-267287@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 13/12/2026 23:28, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] net: premature XDP dispatcher eviction of legacy prog in
>    xdp_mprog_install()
> - [Medium] net: XDP dispatcher eviction and slot starvation in
>    xdp_mprog_reinstall()
> --
> 

The dispatcher is a best-effort direct-call cache. A program without
a slot still runs only through an indirect call so none of these
orderings changes what runs or what it returns. Both are one-off
control-path transitions that already reconfigure the driver so an
extra dispatcher update there is noise. Losing a slot needs a full
dispatcher (48 distinct programs) and removals after a failed add
are already imprecise upstream, e.g. a program attached to two
devices while the dispatcher was full. In xdp_mprog_reinstall the
current order is the cheaper one when the legacy program has a slot
(a single update), reversing it would slow the common case to help
the full-dispatcher one. IOW, I think the current state is ok.


