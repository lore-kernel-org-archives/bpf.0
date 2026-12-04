Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796410088;
	b=Hyy3m07cueYL5g6o1mDjLXXU9JHMH2bmCm3m6iABiC7/FttfndQrKlZ7HP0ob4Y6sCBo
	 +0rZKltXe6CyVymgduAMerA/i8EaNq3zVq3Tb+a0mfaYN2OVTeFjavwZH2EdqjKdOWQ1N
	 pmQQkg0mQD4jcKTwVnjTUvuQ9w+WpQclvCSgC9joLO/7jgClYGmBfiQfcm8bqKs4GpP65
	 8to+AEv/ZnJH5lcZ5gVr55YqlSWW36SLGFoFo+p4N2g5TQDCPg2fjrXtUXgREtOac5rMb
	 uJPCtjsY19RCdekwxg/1u+mwSjw47U7I2dLbqBoDyvuX2q3Xu7X3Z8T6a6gYVNIksOQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796410088;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=0jW48cpJ0PEiByEHP56SsUnwXoThvkogab+4gYDZTLg=;
	b=S+Phx8Ngdxda7+k3DatM9h+pFFIL0XGRGHG52a9EQhA5kjEh98su76z6N9YwW5/onHNl
	 rwWySccQ2VousLRcW/xEtw+xB+5vn3I6RPvAxmipGOv2+oXesG0D3I437K/wZeqpxUdqj
	 ZVbc6EIkOPhPD2XqWb8vAXwwbS2wXiLevY4qgsja8aZEtvd8Ft1zG0Pv+giwAA9Ncu3wI
	 zorfbzhFpj+zRN95xTxa1uNW/rQ+7hXLJUfB1V9lXhJ4ZCgzmMF/521/wS0McbgP9q0Sv
	 KfrOeJy4/F5yT6LPTZXCnMggiHnGBKxYzzfe5Fy7B1ulANfj8Bnc3cP9ESMFRulGG3A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YdlcKSfP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDD14606A322
	for <bpf@vger.kernel.org>; Fri,  4 Dec 2026 18:48:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDD14606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YdlcKSfP
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6ba2a448540so938a12.0
        for <bpf@vger.kernel.org>; Fri, 04 Dec 2026 10:48:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796410086; cv=none;
        d=google.com; s=arc-20260327;
        b=A2eWbbG7SNliSAUzsnIEsLikctkki4BZYANrnSECUed8cyouiBMDc5c1JDUC469IOa
         C+N8m5LbwihGGzLwd/h6SIOdIJXwO33DUWNrEUdlBkTsr2uukJgHXd+6447pMRigE8nd
         iICJvh8w1uxu7/9jGPJn9J9thIUgirWPU6Um1Ips85cgH163Lx4dyT0Llc6p1DymaT4m
         lcPuo4RzuSH7M5JVPyzuIp4mXvlGWzj4PIHDW5Ns6BlADGghHzVFI3OUOcQmX8arYzih
         Klm3Lh6rhAWmcUnr5MBYIg0hfJ6USZyHw5C427uaXadRcDNcHMuu+mEK0YDZKSA2y6BN
         Is4w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=0jW48cpJ0PEiByEHP56SsUnwXoThvkogab+4gYDZTLg=;
        fh=/7Y/Xgn/pXuG0hcJMzuERIVRjRBDWpkoJxPrQcExbJw=;
        b=KHsK8US4+whqbIlDAhq/mA4K5uMoI1619f4zu02yfcWqsRjS8TJp4a7Iuyy3DVN/CJ
         mw/fNU7Y0eNNTKupHAytNeVg4Df41h1AH1MEfMLN+V3rF28AtjxM7j1Vz4oMdT+HT8FD
         ImuDnverc2PSSFIFEvp3Qgu0R68dS3uB8nIWWnfZsd+teBAyNwh0zHh1vuX1OLOYZV+y
         zcrweWQhxgyFJl2fs9jK9wzAwUMPY1yfvyGmLLd1Jrxww+lwCeuHp8oVgRCF2rULr2lX
         osfa68vX81s6dMK9T8vRekOyt1mN4EYTb6KdofuST9Yo/GhmflY+t2KjJgNFqZQ4ngX4
         iXVQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796410086; x=1797014886; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0jW48cpJ0PEiByEHP56SsUnwXoThvkogab+4gYDZTLg=;
        b=YdlcKSfPovpaB8sQvFz83YtwMHRFFWha2eVwqd2IusigbdBhp6gL+GxYxY0Tl8g3x1
         jXqpr8xnjbC7MyUYaBbjVpMdGOPt6f+cBf9DEVl54xtO56smoj3+YyQQgr9mPuxrgwa0
         NEwNyj4vN+4NhNL9L3Nn8XtLbHHwToU621iFaEdurXm8RZydLsc8M/chXZAWI76HE1JP
         rg3O0M9TnhxyIASFBL0j32qlVM+n9FRlnn3so2Q9wYuEZ4kW50T/qcr6KUrmvPCOqtGT
         GrOP/RKIbP2aCLr99b/I+NoVKLKARQ/LdvjCO5wZxDkv4OcZmJWzzVT9fHTdaaZmEHaA
         6jGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796410086; x=1797014886;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0jW48cpJ0PEiByEHP56SsUnwXoThvkogab+4gYDZTLg=;
        b=DhZY6qBaPnyJg0C6vzB/o3uiM0FpvJHSivBRnlu4xVb+U0J9AUzYEZlpl3m7oclzSH
         vXU0FEEK/QJted8QcrzwTr94KMHIIMisiqPBCvQ6v4yZSHn+83tBJVGPln7S6nkGl1SA
         aCQ9vOt9xVliE1wJpjvjo4+9BQ6TQ24LdCQz42/2mYDCO+qyxU7ZcUxA4324AGWSMKrf
         91xr4ZU02wjQbq79+NSJhH8DOCD6ZYPAC3b2GqAe5cPASX0QDe5/Gjc3pTsa6QRlbpPN
         1lEmJ80giUTwsvBxlkw29xNmoKI4gzsI10kow58+k6Zb4zkMm4D/lgHSDWcDvK5khze7
         oxwA==
X-Forwarded-Encrypted: i=1; AL+hErFpYWVJl3gspjlb34P8AlJkwF9xge7Z2MDS0AxYm2D809jwJJe7KFvSy6QDqSYvvll7aac=@vger.kernel.org
X-Gm-Message-State: APuU4Z/rWBWvLmvHJkg2A9GD5GVRPd/wdQSVXAsINf0DQuCpSxU/vP2C
	wJwYXHasY5SxYU+TWOjDBazipovZ8ANl+jKfIXEto8OwsUfnKNkoghHuasA/TgHKZPnrGxEjHGJ
	UtNQRcR3J+XG3KNGzGUQdAHB5ki0tGxOMkqtB/wVm
X-Gm-Gg: AZFdTZdcHLb2Kr1hdz9+MnnfVZzDW8at6b4Opre4vcAWR7V56R1bW8X6Gvkwsty3S9w
	ma2baRkuNYdqfKHQQ4fpWbfSHCpkXDox5u9acXzTY34lIAhNXjRRARxQ9W9OzTxFSzDhPC44szh
	WcCBJ3RGvc+6e9+qiEH8iWhANSeeDwoC5FzMMw0ligGM4eZVTXpW6Zz74b7kBKZhF9l/W7DJBEE
	/ka+W59OKiCOrxcQccdgCQPggX1fwrZ+R8ctl54iGqYkf0hFTMHjHN/Tv7y+GbrVtkgwTv2yMsF
	UOoLPvYHIM6EMpUDdVGzN3U4mkOdX2B0K0d/9gQQosToy1KZOi6m5bFi+AlBIMOmF+O2ZI4PbAk
	hymXvf8mXgbZG+oa8DgXoGe0BTvKAH/YBVZFZfBYcUIDUbBi9bJOFXGhsQBIeZKl9rJeOnggOLZ
	8m5LNcaR1/wZFzyeW/Iep0/787zYBxBYYgQxjQQLFWeWj0KBU=
X-Received: by 2002:a05:6402:c9e5:b0:6b7:91a7:a637 with SMTP id
 4fb4d7f45d1cf-6bcd92cda85mr1628a12.6.1796410085804; Fri, 04 Dec 2026 10:48:05
 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1796329894.git.tavip@google.com> <1268787de8c80ea8c579d345843cd060418bee32.1796329894.git.tavip@google.com>
In-Reply-To: <1268787de8c80ea8c579d345843cd060418bee32.1796329894.git.tavip@google.com>
From: Mina Almasry <almasrymina@google.com>
Date: Fri, 4 Dec 2026 10:47:54 -0800
X-Gm-Features: Aa3M54qI8sbKbET7D73B3U3y8-EMqzUXOCJGS3du6Rl4wykRaXHq1INKnljJXBo
Message-ID: <CAHS8izPFtjNv-Sq1XBL4p6838Tkj4Sw73B+UzmOgBX5AHU5-cA@mail.gmail.com>
Subject: Re: [PATCH net 07/10] net: kunit: test unreadable net_iov napi_gro_frags
To: Octavian Purdila <tavip@google.com>
Cc: netdev@vger.kernel.org, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, Neal Cardwell <ncardwell@google.com>, 
	Kuniyuki Iwashima <kuniyu@google.com>, David Ahern <dsahern@kernel.org>, Ido Schimmel <idosch@nvidia.com>, 
	John Fastabend <john.fastabend@gmail.com>, Jakub Sitnicki <jakub@cloudflare.com>, 
	Jiayuan Chen <jiayuan.chen@linux.dev>, Sabrina Dubroca <sd@queasysnail.net>, 
	Shuah Khan <shuah@kernel.org>, Stanislav Fomichev <sdf@fomichev.me>, Kaiyuan Zhang <kaiyuanz@google.com>, 
	Ilias Apalodimas <ilias.apalodimas@linaro.org>, Jesper Dangaard Brouer <hawk@kernel.org>, 
	Matteo Croce <mcroce@microsoft.com>, Herbert Xu <herbert@gondor.apana.org.au>, 
	Edward Cree <ecree.xilinx@gmail.com>, bpf@vger.kernel.org, 
	linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 1:09=E2=80=AFPM Octavian Purdila <tavip@google.com> =
wrote:
>
> Add KUnit regression tests in net_test covering unreadable net_iov skb
> handling on napi_frags_skb() header-pull failure and NAPI GRO fragment
> reuse in napi_reuse_skb(), verifying that pull failures free the skb
> without crashing or leaking references, and that unreadable and
> pp_recycle flags are cleared on reuse with balanced page_pool and
> binding reference counts.
>
> Assisted-by: LLM
> Signed-off-by: Octavian Purdila <tavip@google.com>

Do the maintainers like or hate the LLM-ism that it adds tons of tests
for everything it does? Tests themselves are fine. Assuming we like
adding so many tests:

Reviewed-by: Mina Almasry <almasrymina@google.com>

--=20
Thanks,
Mina
