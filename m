Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798003069;
	b=Pnkyv+lup7rUbRm05M68pig4KHIF+4y0HPh+4IaQ30om+Gan53iVEFLzeXjmSyTN8Pux
	 aClCNKGbYh7N1Yh22GbOoIEOj/NZT6+8glr9tSm0yCtpBHSjWi4yzpPuxxjBHQYro01GQ
	 yeU9GEIzaSJzRNaEiWyUBGaT9BzOCA8BN66Lbvdgw0P762eWt2yBOLLBMm4auFapdprsS
	 PAjH4crTjr6ouwoKGfuh5O0NmCGQmHDTvzlM5F639V9BbDSwMU/JpslxFXTbs5mPhxqfo
	 EHyB80Y7A+ltMtdVhvrCilmOCJjIOedwAFlU0cs8m6bv5DsHYKYfhYT+J77cPLtfIOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798003069;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=OkuCfke+euVB4Of+Oiqicc+LFO/ehux2Eg3+2iPTuwU=;
	b=QIyboQzOswOZqNBRfCRxWqUyBMiFGLNraXO9LKY2eaW3KcV/u+EDqOYTSiEzWH1x8yNc
	 1eqmATWh+cAG1pSfCP4ncvAU8PZIFdPS3/iLCryf3qzW31v7hnffcrEE0ShZz835hBQVp
	 JLHfGLagQTZ+XmphGypcfHuCiLsDhCdj0vCLUnT6oUq/goCgVH91y2M3xj2TmRWHhMWZ3
	 7uOxdkbHT6QbgJRUtOen/7aGJx8vuOdCT+sbTBZ4yupAN35TBSDBV2sKMtjKIiVee86eH
	 DYzcXHbv7Ow99l9UwoXHCjr0s0xitmOeoo6kf3YFaiR8TcT7R3esqjhITCoNqoSaWcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yuuttIvE;
	arc=none smtp.remote-ip=74.125.227.136
Received: from mail-pj2-f8.google.com (mail-pj2-f8.google.com [74.125.227.136])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 027F8606A31A
	for <bpf@vger.kernel.org>; Wed, 23 Dec 2026 05:17:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 027F8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yuuttIvE
Received: by mail-pj2-f8.google.com with SMTP id 98e67ed59e1d1-3b997ce4123so786742a91.1
        for <bpf@vger.kernel.org>; Tue, 22 Dec 2026 21:17:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798003068; x=1798607868; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=OkuCfke+euVB4Of+Oiqicc+LFO/ehux2Eg3+2iPTuwU=;
        b=yuuttIvExwZNva4TQvIvNAFR/snk03efeqqTNCpvadH3ATNYhpA6Ifwb8t22AxJCZc
         IS9aLy2fMmByzrlauYBbqSTe06HhX/N5SrutOmvwlF85jNuTaUrdsCV2T+rTboouWcaf
         Nrylj2PoOpNCDuqFX5eDAmHUIAE9wN8QH7exSrdXAaWrzgwRz8gzFHiFVeM5WRT1oWfl
         qE3+dZC3lA2nCMugcugHiFjAa+hry/m1wKT77B1BkiFZgtV0RKqEA5h5UtqbBFKEnV0j
         uy3sX25y+D3nBnQiSSJ15q2c9zGMj8AhciaP1PtuLav1FnIml+IlhBh9tB8URr/UPTie
         9IOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798003068; x=1798607868;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OkuCfke+euVB4Of+Oiqicc+LFO/ehux2Eg3+2iPTuwU=;
        b=OAG6ixKIblQcInMiTL9JAf2HMfUKBqQQMF5TUUMyUVjVOJvGVuPtHYbb7a6XjwraUX
         KL/QEXkSveNSDrZ+riNpWPVY5Q8NEYfepQpIZY+EAcSczCd/nN2/4nazuezYPTUjtA5B
         19TYGvTDbmuN+BR2XWz5SoBQVEPSJw153Daf2+2yaodlqPth/aA9f1qb7JZNotj040+u
         g/8QFaf10J89m0JBmDcxdTUfV+l23kjc2Jmr010IRwsi+aIsnccuAY5rhvEsTzsaNGej
         9ZZggeb5koZ7S1rFUk0+apL5xQiuCSBDRa6fpuIpNdAw5NXh2h2+6/8L1Kms1ChHRv4y
         jRiQ==
X-Forwarded-Encrypted: i=1; AL+hErFyFfrUd0y6S19Fu6rqYZrzbkgxWkGURdfg4Upao0Gc3ANqjfV1Tfn0UQpbU8OUOKhNWKo=@vger.kernel.org
X-Gm-Message-State: AB4q+uEgTFdAyNsN+Cuw1WChFYW3EoOVBdgylfgzKbIyHE/joOByFiQ+
	r5pttIuR8ZR3yKAzWV+fqvV4E3KkZe8dRZYKbmUhJIhUnskc96JbBFSP
X-Gm-Gg: AZFdTZfLuG/ojTbo7QR/IFMRO64QD17xq0FNBFPg+C+5zOIUL4K6V98algycj+KVpLb
	Xkhkw+QiElHvGn47NAPOgIfcZG8t3OTFAXgZ6uZm8k/BO+VMTZxO6upIRWOLcDQ+mhUsEfYzZHG
	sfdJns/ww3JMaqVyRzzOJKVCJIgWKcylq3io3nGXiF0/YvF7ez2dwZzAApaie6JAXECqWFeNEWL
	E1y5U5cUsUHyYPSvJsC/F0hB9Y5RCCc+QdNCMJjB5wX8h+rQdX3/a2PqYsSDgAGwh0IV/l/vpY5
	1rOg6Nu1amwIelBRsMOgEVgK/hay+0VeKjiu887Tg2LC7exrWZJrjXQRZ2VtXG3/oBOZ8OnLE8n
	FLz6/1SgyeNaxouSTfpC8xZqBNKYGU9LxSmgYIzztfCL2f5J6QuBk3RvTVXJYSmdFkrS7hzflbk
	d2XuSTW9FxSL4sx/iaVGjysHNP0PlEeYFdqBSvm0q4c9eZ63Hyk+GGLajZcvZmkP+9P3vSHgLCx
	63gXgUJzhQRfvW4k3WZoAoLtRQsxGTPnJmxug+BHGVxSwsKjRSlLP7mfc+IcHPlT227J6HQ02ot
	Rj8GU11QYja8+ekd6DcHfLaElYyVK4NU33zP30py9Obyeuquo8jMNlhpePHZ7El43h5sqiPV5xV
	+lUvfexKs9cCX5FtTxGxvTvoxxuTwjM7oHXX8AewMJ3q18IwmJ2rd+47TP92mEpeLX0T9
X-Received: by 2002:a17:90b:3c84:b0:3bb:a3ae:9d27 with SMTP id 98e67ed59e1d1-3bbbb7c7013mr3822593a91.41.1798003068245;
        Tue, 22 Dec 2026 21:17:48 -0800 (PST)
Received: from [127.0.1.1] (2001-b030-a81d-0a00-0000-0000-0082-0318.hinet-ip6.hinet.net. [2001:b030:a81d:a00::82:318])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9afd23eb2sm20043930a91.1.2026.12.22.21.17.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 21:17:47 -0800 (PST)
From: Zixin Wang <w1355457260@gmail.com>
To: Jens Axboe <axboe@kernel.dk>
Cc: io-uring@vger.kernel.org, Pavel Begunkov <asml.silence@gmail.com>,
 linux-api@vger.kernel.org, Christian Brauner <brauner@kernel.org>,
 bpf@vger.kernel.org, Shouvik Kar <auxcorelabs@gmail.com>
Subject: Re: [RFC PATCH v3 0/2] io_uring/net: expose sockaddr filter context
 for send and BIND
Date: Tue, 22 Dec 2026 21:17:42 -0800
Message-ID: <179800306215.42331.725241408369068846@gmail.com>
In-Reply-To: <47bba591-07f4-439d-a049-5e670f144b10@kernel.dk>
References: <179776880693.62062.447167484027149051@gmail.com>
 <47bba591-07f4-439d-a049-5e670f144b10@kernel.dk>
Content-Type: text/plain; charset="utf-8"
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

Hi Jens,

Thanks for taking a look. I understand it's a busy time during the merge
window; I'll wait for your review after that and will be ready to address
any comments or run additional tests.

Thanks,
Zixin
