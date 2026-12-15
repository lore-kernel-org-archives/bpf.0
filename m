Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797309318;
	b=BpOgLGbQSwYztZhzTrQcedpYHOnVRxSyYR7g/wsCNKi+cf0FV41GVO8KD0yJY5DAAPa4
	 9W6BHm1BgstNHyNww7GX41g58Zbm2EOxFyOXurn82gAv90F13xNL95txrvryLR9JbcpS2
	 12CovMXrpVYGeeonaGQmtodMOvnTPtysEZY5VwepY+ssDAPbEcqRxlkTBBQzCtKF9xCNI
	 3gRp2w3rLmSM/dUB5jNGDW+IACjzAGXGiqRxPZInOOf2SPNjqb9KWC8wmmYctTYdiCWpY
	 gIxYa+cugeJe/orv30Px2CTh0/ODrMUJDmFRUgWbtjR2TaTRFrAaMUycnHaayE4AA/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797309318;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=yzdiesT3Gxkorp5lfDYoxXfZnzcZ3AiMfPc2PCEMhQY=;
	b=fYz7mRuWq47J5kba/ss6MpYPiYVZyPQEHy9jWhC9weTL6yEUq5lI5emgVdRBEas/9OEk
	 +5j1EOmfKN6gk8qIGMmIhtDmGm+QwgDASF5RwQ+b3KzOl1NQBCx5pDxk09H7wqQOlNRhv
	 aIyUkI/cQg5E6TrD/WViOwVNaOyILWevx2PjwHsJp2etyaZL5kg/rpgJuqkEICvIAeZCS
	 uQGpMh7fj+enAcAka9KBxEws6Lne0CRBVxP30z6g0Ng7f/uF55fJ1/ZFgBgSAI1HogEIi
	 e/mE63H/JS5NRPCVJywto9Bqv4IJUEbuawUL3RUQ8j8DFgpEW565lj73RxgB9fruU8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u1YK1iZD;
	arc=none smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C10E606A31D
	for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 04:35:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C10E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u1YK1iZD
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3b564fe29cfso147488a91.3
        for <bpf@vger.kernel.org>; Mon, 14 Dec 2026 20:35:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797309317; x=1797914117; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=yzdiesT3Gxkorp5lfDYoxXfZnzcZ3AiMfPc2PCEMhQY=;
        b=u1YK1iZDKX/O8KhOCN2lL3suup3970xPa4EImaFnsOf+od/bLidbTysE0gfTpw2PLR
         QNZf60wGcplEx/6OaWAd2pFaplM6GzC/piXXdDlMJE5FSbvWTZ8JlkNJ8rT64U6TAVXz
         vcu/ks1nC9KIDiJ2B6w1BSFvvk2ZBucSOBvZQulfW0DgHm0xyrhWNnlmTTJ63PgvS5H9
         AArD2M7zz4pNZUx1Z0IIJVWTDCuNaLiIwGgL6mvLD/ENROgTF95mXbFkC6fLdAsS1MWs
         h2RswTuJS8OjYB2YqgwTFhk+SEfBu/lN87cknBGiodfCp6yNPOmmB3qxINv9LcCUvM4P
         51VA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797309317; x=1797914117;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yzdiesT3Gxkorp5lfDYoxXfZnzcZ3AiMfPc2PCEMhQY=;
        b=U8iX1lOgJAVCUB78LJDF3N3ATak5cY9sgYP0qEmJzHUkFipe+911CMUQtAbut3cx68
         PLsjqNsfoOY6qzs1/J6ci8orQ0pN1LSNJQq+bxGXGsiONIM+HcGzf72DssJXJe/OfYIH
         pU6WJTMRbQCOhfUhfTqpy65iShpIo+BMl9wtDYQi7nD5qwpX+lYUkU5wB+vU3qvfHXK3
         3YD4IYNTiIeTk3RrLY6rUQDcgtCJEx65ZcGik2FA95/wcYe7s+7P6iPjHd/EbupaXHqT
         26z9ZuvfWxMwwXFefTEzNQa24JnYREQDewqDHafG/SJgMWGJWxf0E4zD4nUe9I8oqznd
         XZqA==
X-Forwarded-Encrypted: i=1; AL+hErG56gBFRLMb5tzvh9sQvAhd3Q6cYyvUXibLPb4/bjj0qSOysR/fyeEwkdsL+/cl1Yx1rn8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGpDiWGem1VCnVDFaTpWwAiaQR6g5lTLXkllMvfVKggrWvf1VQH
	nMCHz+YX6PcpySMLKZlCmryj/vLF3d58Htrd0C3F7AdaxhJxXmy31N2w
X-Gm-Gg: AZFdTZcQqpjlbyVzyjkp7c2AnvBe9G7UUk+ommqhLWaCHKeSnzdYZw0sHXsPpoux8kl
	DQxZ/m7rj4YZewtgRfntrJp9y8o+9bSFzGZgzwzhRKA5F05EAcaFQHYAAMT5/bwd5JjO91vgUAb
	jNGs7lPXf6WcePJD00pyR8ydhWPy9j4oTea2IDYnBAgLh8tuRaSsegGQSYnpDjWEDy+eOhy7Ezb
	L5pw0d6vzTZiinv0yA/XScrUkqhecGTr31p9In/nrJ1neMtvX7+mIZg4rAPHRRSzM4qSzzTReTN
	Mf9O8hK6ZjLy17oPE0c/17WDuqyQDp+aRyzvJHBW9mRlwPey8WLPQ2mUU4ACKXaMuujfJpOb16e
	k/ez9BucyEFJALLVAIJ0L12jjTEDBoWAIYZuWwuQgAB+3IfXkagA0VhR24OmbublfQADqeD0Q7I
	sw0Mk54mQIC7zliUv6Iedc5ofdieKJ58kGDu8TQh2n9Jr6MUpqrfhJ1TvVOMo3jG6VnVSC8Ro/Z
	G6hIUXNnhgSSsdHlT4sBO6oTeadKzwvDHLWLPBzaxXWYUNNFBmia3wB2k1DHSOiQEjioLOztaOJ
	Zeteu02CwBSwJOa0PcJX8tDnt6RcM9SzqTIPQ3jR0OdpPkmsLnA90yL0y2Xv9ofd7PD/tzx6OPZ
	XGc158bn50MfMjlXaFfWQGzaLvKULSjhNRujU48UbE6sFPvIqhf8bZb0=
X-Received: by 2002:a17:90b:398b:b0:3b0:92b2:2e74 with SMTP id 98e67ed59e1d1-3b8ea05ca76mr7239678a91.62.1797309316763;
        Mon, 14 Dec 2026 20:35:16 -0800 (PST)
Received: from localhost ([153.61.198.243])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b93531975csm1027687a91.15.2026.12.14.20.35.15
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 20:35:16 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Tue, 15 Dec 2026 04:35:15 +0000
Message-Id: <DNL0Z94SW24G.2CZZL8FKJ0ZEC@gmail.com>
Cc: "Eduard Zingerman" <eddyz87@gmail.com>, "Kumar Kartikeya Dwivedi"
 <memxor@gmail.com>, "Martin KaFai Lau" <martin.lau@linux.dev>, "Song Liu"
 <song@kernel.org>, "Yonghong Song" <yonghong.song@linux.dev>, "Jiri Olsa"
 <jolsa@kernel.org>, "Emil Tsalapatis" <emil@etsalapatis.com>, "Ihor
 Solodrai" <ihor.solodrai@linux.dev>, "John Fastabend"
 <john.fastabend@gmail.com>, "Suren Baghdasaryan" <surenb@google.com>,
 <martin.lau@kernel.org>, <mason@kernel.org>, <bpf@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH bpf-next] bpf: Account the map owner allocation to its
 caller
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Aditya Merchant" <adityamerchant08@gmail.com>, <bot+bpf-ci@kernel.org>,
 "Daniel Borkmann" <daniel@iogearbox.net>, "Andrii Nakryiko"
 <andrii@kernel.org>
In-Reply-To: <20261214090257.30514-1-adityamerchant08@gmail.com>
References: <4e7cb8ec070224c89d1f14913a8f564894f1d510182bd20ff82b5e6af2dafff5@mail.kernel.org> <20261214090257.30514-1-adityamerchant08@gmail.com>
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

On Mon, Dec 14, 2026 at 02:32 PM Aditya Merchant <adityamerchant08@gmail.com> wrote:
> It is there because Documentation/process/maintainer-netdev.rst asks bug
> fixes to say how the issue was found and how it was confirmed. If a v2 is
> needed I can shorten it to one sentence or drop it, whichever the
> maintainers prefer.

No need for v2. That's not a fix. Nothing is broken.
 
pw-bot: cr
