Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796444593;
	b=a6pi9JmyTlNso0vVPt7wT5j+crob+Bfg3+BumM4q3rOjGtBRv3cEWWRLuP0dVZNmQVCq
	 UzORqAplA7rvpzhaejo5MpBHoC3AXeKfPi+BXCctBdrEVH04McMILhv8g7ctQOK3Cy1zC
	 Mxv+3Nu029JGbssycODbn3I1xds2HE8DvDazQrB+tCyDq1Sac5Ix1XQAK2C9PvmSMhgoo
	 eaKqGOmiRALfGQxm4wPJJ+rPVj8QbQHqtI/E1bjW2FTlr+0B4vstjn6ltwXkOkaCFzG1t
	 dK2A/85uGdQY60o+dZtJwSV3ZIEijNohS/l3minA7OBfVi0zCfbmNCZ9lw6I/x3dBnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796444593;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=vn4ETXVKvwXCrfrRU72UZTohBCZ4L+l3i9k2DU8rTVA=;
	b=HkJsfQKqP4JALTW+al/4bWrW5FPwRpwW6mbAHp9xa13EwlgoT9hv4WDJhMHUyssYshrZ
	 nLeonMzJeZrVscYW+G82AW+ReFbDXqM/iWf2fbrLRCykJmC8f5NDkEDztKVd5jkxsd046
	 mpMpWOkrMzOuLWqN3fxVhl10jgXeMM+2yGzW7k5fkanLrZB6sM6FuHyYVjd0thn1z8lqY
	 RfNjRxrSMRTz9PMbaUcbV2pKyO97jCaILaji3UNmOCk0zcqtQrot3DukdRVbA/cahGRau
	 tud3DswrbWOXL5ZFvXsE2MwqH2fFvKfkD4jCNL8LTQAv7Q1Z69F/zEZdWlM9rOnAuBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tZ8A1JXB;
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 222B4606A322
	for <bpf@vger.kernel.org>; Sat,  5 Dec 2026 04:23:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 222B4606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tZ8A1JXB
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3b53db3d0a5so812482a91.0
        for <bpf@vger.kernel.org>; Fri, 04 Dec 2026 20:23:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796444592; x=1797049392; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vn4ETXVKvwXCrfrRU72UZTohBCZ4L+l3i9k2DU8rTVA=;
        b=tZ8A1JXBRqxCG9u0LySDqU/Wp+Y66bPhMnOyETyhW2zzcoagCBJ0WfgYsy4xM6p5zX
         pKT4KlWSve21rgBzYodrV5uR1P43ZLdNseDoQlRv2FlWtKUvifuictSAe+mnHNuJEpb4
         /S24xoqx6wmzrxEe6YFqhedNy7j9XtzcjP986Krr8PSdQxXwfBbZFcSJA3ob6FS16D4I
         Tx1eRjHOU2Cvx4RrhBszEhyCowi91kxes33Z3TTGfp9ldSQ0nMoo9LfKQxONbuSD8Y3I
         eTiQxToh7BpErcDBAIeMj4+gMxWn61YYPqgj2jk5laV/sU2s98ZMZbTnd7oxAQREcyqG
         cjnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796444592; x=1797049392;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vn4ETXVKvwXCrfrRU72UZTohBCZ4L+l3i9k2DU8rTVA=;
        b=CtEnJK6p+1qWkIZ1/EWykrBBeOzrYuL3dR8jl+9cYRxVLY4sV/ggXre2rl7sqEWQWx
         V+yng0QVBRGD3OWrb82e3DG0LuEELXXv6tPWe200gp1jIwBrclKn0dK9Dg/5Cpsu5LA1
         EUrVG6JK3m/MK9wFcPgpVFKZ5kUUHdGwkzgeBJCENYMPdV7lLzFzyuP1la/Csw14IK8r
         79I981IiAw3Gh8xj7bZHy9EwBYtryvbEWXIAdB9ESFiy5jF1i9ezBTTlD136apeXn55C
         51rKfy5Bz5E+Hu3BEhK+qASiTmFTaK4eXXam9UvlRUoTsUTzkesq3GFVsl4cyEb0bhHK
         IjMA==
X-Forwarded-Encrypted: i=1; AL+hErGS846kuyAQFz/UG8Gqld6P2O/zJZluzXpV6h0SJevD8/1Ln70WekWPBAtH16gZ8SyoSsg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHQ0fmGpkgN7hGYYubynIShPOUycZCNb0C7vF4FvAWpv65Tvsoj
	3W/GxuKknI5ce8V/qRL6FfidfMnyuZGZ5DFCfWYlsQigQ8d9JcCPdU/f
X-Gm-Gg: AZFdTZdYKtacdoXcb4omN5mFykny9TwCW7s+qbu9XroyNeirJ7GtlwNNjTL0C7dqdFO
	IvwuLl4IGQUK6VifUyVm/hTT+zs5EPuutFJYpcIEIM8nq7dbnN6y8dmiOCRHV3BVHNnlk5QHAFQ
	iawG2upVela5WI1sF960dwxB7KzhkUYushUDcjjOULlirsme9bwtVyK1Yu0ajkPdKy9xk0m6tO/
	SKdPbkRnGaaedZYiwOkUFplw9yEyb6mktKRw95sVxpYO83t7d94ELPJSGkvj3CSliCnP5M/V8E0
	hPKklncwVxmrgWdEWay6QOoNBZZVW/gm6NvVH7r2AmRcBWT9WG+ITIlcjJbGQRjTXeD6ab8NTq+
	pXKyB1Sw3CV6FZ/ymxTmJ9MywOZY2Ss1snPnFVckd5sS08tGicr4gzEUQ7m/6WZ5xfmi1++uLSM
	azAh4v8y/XT46fQVoMFL0sSMOxm0LqKy8x4YPuQZ5xolHHz3N14a1Dfz//ri9om3xn4IvEIYM9L
	tXbYDOt+FFMLuyOPR1iG6FhReRHxwGiCQ32OKB4FqVjbcG8lXORMzQHkYik/juCKRQcGzQO+wTu
	HpLTAfSkSYzttyFTZCV8sKFQHhyP6HFooR2OePK9vQGsEBoUefhxpwS0LqSccxVYHlDRAK8/ADA
	5mzrihAv/cZbFCw90A2BpiQer4x5kApH1yIQ=
X-Received: by 2002:a17:90b:5848:b0:3b3:ab75:c94f with SMTP id 98e67ed59e1d1-3b5e060703bmr3479546a91.31.1796444592089;
        Fri, 04 Dec 2026 20:23:12 -0800 (PST)
Received: from localhost ([153.61.198.251])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d9893asm12170591a91.16.2026.12.04.20.23.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 20:23:11 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Sat, 05 Dec 2026 04:23:10 +0000
Message-Id: <DNCIGK1J9845.2FRTH78ZTZY8P@gmail.com>
Cc: "Daniel Borkmann" <daniel@iogearbox.net>, "Andrii Nakryiko"
 <andrii@kernel.org>, "Mykyta Yatsenko" <yatsenko@meta.com>, "Andrew Morton"
 <akpm@linux-foundation.org>, "Shuah Khan" <shuah@kernel.org>, "Thomas Graf"
 <tgraf@suug.ch>, "Eduard Zingerman" <eddyz87@gmail.com>, "Kumar Kartikeya
 Dwivedi" <memxor@gmail.com>, "Martin KaFai Lau" <martin.lau@linux.dev>,
 "Song Liu" <song@kernel.org>, "Yonghong Song" <yonghong.song@linux.dev>,
 "Jiri Olsa" <jolsa@kernel.org>, "Emil Tsalapatis" <emil@etsalapatis.com>,
 "Ihor Solodrai" <ihor.solodrai@linux.dev>, <bpf@vger.kernel.org>,
 <linux-crypto@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
 <linux-kselftest@vger.kernel.org>, <tz2294@columbia.edu>
Subject: Re: [PATCH bpf v2 1/4] rhashtable: Add trylock_irqsoff for callers
 that can't spin
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Herbert Xu" <herbert@gondor.apana.org.au>, <mt4022@columbia.edu>
In-Reply-To: <axJF-QDb1VlRdOLl@gondor.apana.org.au>
References: <20261122-bpf-rhtab-irqs-disabled-v2-0-207aedcc2215@columbia.edu> <20261122-bpf-rhtab-irqs-disabled-v2-1-207aedcc2215@columbia.edu> <axJF-QDb1VlRdOLl@gondor.apana.org.au>
Content-Transfer-Encoding: 8bit
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Thu, Dec 03, 2026 at 08:47 PM Herbert Xu <herbert@gondor.apana.org.au> wrote:
> Please call it something more obvious like used_in_nmi.

It's not only NMI. rht_lock_nested() calls lock_acquire_exclusive()
with the bit set. With lockdep a prog on the lock_acquire tracepoint
runs there and in_nmi() is false.
How about "reentrant" ?

> But I have to say that I'd rather draw a line and say that rhashtable
> should not be used in NMI handlers and if you guys need that please
> design your own data structure.

BPF_MAP_TYPE_RHASH is uapi since 7.2.
Are you suggesting to copy paste the whole rhashtable logic
into kernel/bpf/ ?
We can, but that's silly. no?

Can you live with the flag under a better name?

