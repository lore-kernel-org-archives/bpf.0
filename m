Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796960807;
	b=sBOUx0qOSyo6ro6jmtdCV9Mqh998pUby7lIT7lNG04pDYGcfW0pZcCA7/POSEeL8DYFT
	 k2Mz/hycEKJevKFc81yofUfQa4n/tjxQXn9micblGHypf8rwugxLkWFtP70cJ1TGCr9jr
	 EobUDRP3RjBu51U4WW+Oqh3SzBIo/bba9p+QRVDLvEpJHCHpHt6WNfIDjMZxILhRVUU0Q
	 W3rxdON5laTWKAZr5scXVububOy/fn697TvFkEdPvZCIOe0MmWO/MTGupJCjyVvyFhLPC
	 aS1FtY0w5LEOdB4J/k6tTRnNU4qo9UuXLekeq6shlL4BBfq5mHspDY2/12/nSsN8KHQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796960807;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=TScobrxUUndGVFzHPexu6VrsMgFuOmRPKEUrFoGJbfw=;
	b=v7DeHdTFsb6VTOMLry1KTIvs3TSCX4us26Qu+b1WoAO7I2q3eRcZW91MfPZo5JNZH4cn
	 BUHlFgiVEoVXX/BqJ/GYZMUZf576lyTyhHenEhRScZTn6Wh5IMskqjeyjXEaOqU43XaqD
	 jKFywHA3so/Umnc9gSNWgsn04L2zH9HPCJSKkxl9KlM1qYWOIKeu/K4tCKRhzl8Cq7jHt
	 cp3pQ31MTi3tPohxRFXCZBTIWVS5TLfVrO0GLdFDxITXv38ZAdhP3co4pI3xb8l4L8ehg
	 gWE5VmRl821w6BfGCwbglufFuh+kHWb52GqZWh+NtRTtYWJRFHB04NFp4RmhaYlK9AA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=k+zZMoOT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0FBE606A31D
	for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 03:46:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0FBE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=k+zZMoOT
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6b869ea8224so6480a12.0
        for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 19:46:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796960805; cv=none;
        d=google.com; s=arc-20260327;
        b=W25JhXlgigBQDyUKhGpKEPriLqWjdBI0hQ9wWB1ERLW3zyV/CSFzv+RoRJmh4SE8yB
         6IEiYM5S/k4wbb1WUuS+uc16b5YPnzjy0ooePKA0/n25wuhOR5OnmHtSGgKCDHH09cRO
         2jBkgMn+qgAm94/wI3sqFPv/XcDrNk0iN0dk6UZoOryhMupCNQPegSoe3tu+mrhvII04
         vQ8pKa1szAJaSLe3S0iYSEiUrVgiDa42FZYdnQA9CbhNA1y3Y/1arsGlmrPHCS/Ci2DM
         ATjKQHwCtYAXJOCLqxFNCUdFp7d/shEbxckglDwFr1OSfTfE7iRkzvd4SWxKC6Gi5CKb
         Y9zA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=TScobrxUUndGVFzHPexu6VrsMgFuOmRPKEUrFoGJbfw=;
        fh=zk0RV+NwWF5P1jAWHOPuH/3Ib1mXF5ahOrgEQHMRRds=;
        b=hTE+HJBQ9YfBY8g1kYTz9W8cvH7mGbUcB2a05+n0Np0SJdc9oy0082AGDzRJCyloL+
         jNQBP7nGP2YykWqfA68dJXP9xvz4HE52qfQN0q4cjng9C09W0/2lJ8Ht+Vk7ByMZtd7N
         eclBtJ4oMqwdJRTPc7udHhQSPW3QZDHTmvZX4V9F1zhBqHuT9wT08g0bT3bKuWBO3da0
         7f/ujahNKrB8xAa6sX+DndOovIb+HiP0JPNMaEVsI848RjjEW/pTU0OOuKRcNa+HetTl
         OQ48E2QhlVeq0wimiq628zML/k0i40OpJYNjnMzuv7t8OwEoCrB2SlRmAJDghkgNeMEW
         bQFg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796960805; x=1797565605; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TScobrxUUndGVFzHPexu6VrsMgFuOmRPKEUrFoGJbfw=;
        b=k+zZMoOTIE4F5dhD5UYppm5J2TYp0Kh2qNvXOf0cefS8BiOWtpufq+bgQGbt8jby/F
         gxihTQyjWiobGCCqqnX88ezyYI9VmCAvPKC9JnkgKnZsNdQIFDD6VVjuTaWCS/DQ2jOC
         rLkT/ApWhyxMEs8E52YPuqmgtBZRMSOuvAfAKXucJZLzWtmH9k5F9mBDweWN7TRpNgrM
         mkXgKd8wietSGiZgn4NDKWxtdefIIythmNLUd9i0qn5A7tqWPv91OZovHl5VUB3VC7OY
         F6jeFUBO8AlOhr/MFm/mlY4zIsqoqgfPlFYjbGvQmtujqyQKyQavMmIfDaczIk9d8RW1
         TnRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796960805; x=1797565605;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=TScobrxUUndGVFzHPexu6VrsMgFuOmRPKEUrFoGJbfw=;
        b=xx4qSGBGJDRb7pZu9oVJuZILyOeq/8B0t1Q5285GMxqWdWGlXnO7xIp2cKaLuLqscp
         qErTx8t2WxsLy0+F1E4jhoSEp0k3cI/TZwCeWkNh1m0vJ9pJaUVIsi9idhhTdmZDhJRW
         zI9u5s2SG6YgXmmNgCJ7KhaI9DyjKqpXDzXxycA6ZOXqRMsFreotYdcivlskmRG7Cnep
         5LpOKVqitIv4Twjwv8reBIwhNoH+CfY1SzqExnoznqFxu8cgJmy8bvhbxyV63MNT+oOe
         SK+RoLs4YPUiLZji3FLZrWPX5fPO4Uih/GOXLWpRNBqKpAFVbw3nbbItjlKMPCEMiLLi
         2aMg==
X-Forwarded-Encrypted: i=1; AL+hErHdmNIihRdYAO7x3fOoBqpT4KzWGI0C1Cr1qsayOkrjJ7SCOm4MIt2VllEDjVwM7lkB0sI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHrEntbw9jygcimFCoIhlnvwoGvf972zOV8IOZxs3H19cIVQl7H
	+4BuwnGXUSjIMiqvoVA9r4FXwotZ4vYLHpUkUrL2r6iYiSLLLAKAL9WoONwEghIJGTyCdZ/GQas
	pne0wpvDLpBZ01rfiAKPS8V+Woq/qgimd937tf2bX
X-Gm-Gg: AZFdTZf33vjzifnvVmCbkJlrcMLOy3Ey2qOJHLpWlRldTxLxp9MDeHhI9UqBnrzTw/v
	6vYSzZyN+dNxDQwKt728Y7eO72mS4smlxJeX33IF2q1pBHOLLWMORsZAW1uu4JDPBwhLEYkJfBV
	PSgh1/I/rbC97eu42Ye/jdcHsfdVGxweyO8ZLLe7B2OwVrjxm3L2nZLySqrBjjjBirFaGPw834G
	RlsrsfCisz5JdSa1zb/CTvPMsXzofD7imqYCTctm3VwWbQXQp0beOtg5pW5O7rkOxY+n7GmrNeq
	6v5y0cR+sdUqrHq78pZ8crXOuFMshxfo0B1kuVBT3l9kuhKkN1ZhOfWmY43oiibDhSTIemwTVcI
	nsAYUp2o9EvcnMZ8lyU2UMqfEl3QEu1KxF99sN8sJvGAe6geDEAwx3XFU58Yvo3aliBRr3/xme5
	jYKz3on+3vdkiqJwdHWf7LnxmTgxWoLwmCauRH+g==
X-Received: by 2002:a05:6402:c503:20b0:6aa:128c:36ad with SMTP id
 4fb4d7f45d1cf-6c17ad109e6mr26837a12.10.1796960804851; Thu, 10 Dec 2026
 19:46:44 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1796769075.git.tavip@google.com> <31baf4e38865f9829479f9c3c55c83fc607e0547.1796769075.git.tavip@google.com>
 <CAHS8izM+vivbczGo1GPArBHJ39soM7R=c-QEzsDceazdFT-MnQ@mail.gmail.com>
In-Reply-To: <CAHS8izM+vivbczGo1GPArBHJ39soM7R=c-QEzsDceazdFT-MnQ@mail.gmail.com>
From: Octavian Purdila <tavip@google.com>
Date: Thu, 10 Dec 2026 19:46:32 -0800
X-Gm-Features: Aa3M54oJda0uaiy2zJKipI9hcgscA13ib7xEiGEP8Cm7AWQ2N16MrmGF9Idyqp0
Message-ID: <CAGWr4cR6WfQvw8g3D6zOpX9p3=By9b=nHzNfvKML6SMijeDN3g@mail.gmail.com>
Subject: Re: [PATCH net v3 6/8] tls: handle skb_copy_bits() errors in tls_strp
To: Mina Almasry <almasrymina@google.com>
Cc: netdev@vger.kernel.org, "David S . Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	Narcisa Vasile <narcisav.kernel@gmail.com>, Stanislav Fomichev <sdf@fomichev.me>, 
	Kaiyuan Zhang <kaiyuanz@google.com>, David Ahern <dsahern@kernel.org>, 
	Ido Schimmel <idosch@nvidia.com>, John Fastabend <john.fastabend@gmail.com>, 
	Jakub Sitnicki <jakub@cloudflare.com>, Jiayuan Chen <jiayuan.chen@linux.dev>, 
	Sabrina Dubroca <sd@queasysnail.net>, Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
	Jesper Dangaard Brouer <hawk@kernel.org>, Herbert Xu <herbert@gondor.apana.org.au>, 
	Edward Cree <ecree.xilinx@gmail.com>, bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Thu, Dec 10, 2026 at 12:53 PM Mina Almasry <almasrymina@google.com> wrote:
>
> Reviewed-by: Mina Almasry <almasrymina@google.com>
>
> One small gap in `tls_strp_read_copy()` right above this hunk (around
> line 437):
>
>     shinfo->frag_list = NULL;
>
> It replaces `strp->anchor`'s `frag_list` with freshly allocated readable
> pages, but doesn't clear `strp->anchor->unreadable = 0;` (unlike
> `tls_strp_skb_copy()` at line 69).

Good catch, I'll add `strp->anchor->unreadable = 0;` right next to
`shinfo->frag_list = NULL;` in v4. Thanks for the review!
