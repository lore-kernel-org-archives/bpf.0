Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796870725;
	b=uTjJWNJulytEWRfzMaq0+2hK5mif+m99RDb+XANZRj5JJj15D/i0qMcV4nptxK0h8C7f
	 UPdlUgQqvMKO0EElQERUKTkde2AACtcEl/iUkbx0mxqpqJiT1Ta455hW4CF0KiL4eIooi
	 kOlnDgobpN/04k30HQFpPvDfVUtQMpgvpfMLNeHnwctnvs8leo4rRUWorulZSRLC8hV8c
	 4DTs+viPbGbYS0opkPEHZdpYv7SSX2gYYi4N6eAp9yk8DL8jjSsaKRXJqixeSl3M+HI7i
	 VZ2EfbfOdKDxXJT1Vz10U7b+ju9QV5yPGQ7XDLj7ewIzPdjf0T6cZ3MoUCwleJpRVhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796870725;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=j0+F0dCm7NdqA2en4/xZuOVjUUt9ITiSPyy5T8LeLoo=;
	b=n/k14XHA5B4a0ge7jGYS4kpQXxR84RcBLc9We667ff9G64j7YcnAL7f6RV+0+Lh4O2do
	 rhnlPd81V2zdVLtgsNj9Ajv8NfM98xINZWuqkkpaGOB09v95u8BkC6kch2ZP0mziAqPg8
	 RpO92LhPcS7BWn3mp/Y2ka5aS41RG6XRvnRxgzXb8RaAGj0qja10/xHCLJzqnl0C+2NbK
	 HoCSaRoxvOEJFAOHCXQ5kEvTaqLpcDiNquuI8N6RZu4/psg1uU+s5BkJvBm9Bw3l5jQ1A
	 dXhnN0qVbjrbP5xaNBHjcznQYLK9BI1Wuax652eFoE5fKpWhuz/HNBue2G7101xpyGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n+A9H3Rr;
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5375606A31D
	for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 02:45:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5375606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n+A9H3Rr
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3b413997581so1136108a91.2
        for <bpf@vger.kernel.org>; Wed, 09 Dec 2026 18:45:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796870724; x=1797475524; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=j0+F0dCm7NdqA2en4/xZuOVjUUt9ITiSPyy5T8LeLoo=;
        b=n+A9H3RrL4vxYRaD2nJKkb0q5wNKS8WPL5vB78+ig2iHedoQKORwxjx2/mk3ToLSQR
         qs6WX0vbciCMHktQIa6h/OpBQ/Ypn1ktVqsTmSa6BUnfL8MKHVk9+n/rABvNjVRsi1Wy
         wgVMWuamCSeOs0eapmYVDEDuXbYkMRfHSUS87bibQ2HinpMGnlGkV/JKRGvjJgTsRahf
         QUWgfvcfcFOCFM0bBd4KCoR5UdMTk0t7ffdpRQ+DEhRRItIJKbkdUq4q7HQFOSivMUMZ
         UvxwiPovpr9tTV9JI5qdjLDEF8f4255CEi5+qPMvaKhc+/CBfpSH/1oc4kZjppC8t8U0
         BGkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796870724; x=1797475524;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=j0+F0dCm7NdqA2en4/xZuOVjUUt9ITiSPyy5T8LeLoo=;
        b=NxJtk8iIxXU7O7qssqByX5ZxCbB8Gg3YPYF3wO4anLHSUYoB4yEVwUarJD9ownmTof
         OKg51jLkSyntsODaq2ChyHr5ed09MQ0lnJL/0kbt4hRFazUxvY2zJMQV7xUgoSL8jBfv
         4NV63sH+LVf1Xxy8JDdTN1BEp88+sg8JLgHtp6gwHlA/7IFFWissVD4BowoJaQtdInUz
         1CrkwvAgJjuhpmJst8qmh2xmPifrCeSgUMvQKYZwcrr0Rxne2Lwkz2RV/74CNO0Q+l/7
         jQPx2hJpa98iVlcclBd60v+SsmRS3QpKSHYm1lf87FdXiOsUDRX5ty22irx8Z9lNVQED
         2O9g==
X-Forwarded-Encrypted: i=1; AL+hErFStxYmShE1Nv8FbwOSnqMLoS5T/AJA6+MweVrBxwDBTtarVtxWkZQHBNl9aMmqLPumvvM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFX2l0+arjYvkbP5FbU4RGLBaLb01lpa040a2e2TmW35ZBckGnh
	lDuggMLplgG2qdZEAbxiXUN350c37Jdg+BQ3kPpAH20jaZlY0VORxSAJ
X-Gm-Gg: AZFdTZdgT5XNp9hQZhUSN2MR8/PgBK70gVtD9b/wsuiSVTbFyFn5dNtuu4pZSuJiaaS
	Af8mnedEW/IcHUFQ5SBQ3mFee2erbA6CuvWDhb+L8r8u/gNYdPa/WQYOmKXz7eROzdcM7wYvf84
	xlzqrhC9aPaCl3/VwJCn5QRTM7R3JQmUzZAZ4LRAGd78vJl/Ly+4ul8z3i7zYPKOCpE7daLj8Vs
	m4AxDy5kmbBiVShRnWXW4P1F3aG6fprqh3ZxHk4JrIjL6eX09IQI6rWEq/TbS8CmKY5CcNt9w8d
	C3zznA6jYjbpa7iZT2ZLUykNNgejwbGmk8VrykZ9SSd2rjbEYPTCuQtwhJLVmiGh+vBj/o/u5aA
	RZh/J1e8v0Kinqlh/AcTodrXbdpArrfc+vpYl91U2u425r6+PsMie2trisFdePXD6vyCa6q1BFv
	3pppuizrHB/bIAfe9rk43g5s4uRqrFFb52EjeJSVWKQFIiBu1uSMUknzirA4l1wg9LYchlKSKnZ
	wDiwnWjpXWIgmeNYarbaN/21NwRf2zbhK2uECmELR8ms3mCwbqyxYNmpeV9Dlf3om2Q+kagGenS
	RMP+UNkAYTbnvgSySRMGXmhX2JSeT4p4rfpXv4fCnjj13qBLQ/nUX+qaxA6siqqCQwLkjapLFXq
	6OL3OgFe9wqEq/LKIxyPiwcdIK2t658KAzW8=
X-Received: by 2002:a17:90a:e7c6:b0:3b0:9984:18c9 with SMTP id 98e67ed59e1d1-3b86f370f82mr4667701a91.11.1796870724088;
        Wed, 09 Dec 2026 18:45:24 -0800 (PST)
Received: from localhost ([153.61.198.244])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4fb1d0e45sm2749587b3a.12.2026.12.09.18.45.23
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 18:45:23 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Thu, 10 Dec 2026 02:45:22 +0000
Message-Id: <DNGPIED00U1D.RS3R2EGEE4H5@gmail.com>
Cc: "Daniel Borkmann" <daniel@iogearbox.net>, "Andrii Nakryiko"
 <andrii@kernel.org>, "Martin KaFai Lau" <martin.lau@linux.dev>, "Eduard
 Zingerman" <eddyz87@gmail.com>, "Kumar Kartikeya Dwivedi"
 <memxor@gmail.com>, "Song Liu" <song@kernel.org>, "Yonghong Song"
 <yonghong.song@linux.dev>, "Jiri Olsa" <jolsa@kernel.org>, "Emil
 Tsalapatis" <emil@etsalapatis.com>, "Quentin Monnet" <qmo@kernel.org>,
 "Tejun Heo" <tj@kernel.org>, "David Vernet" <void@manifault.com>, "Andrea
 Righi" <arighi@nvidia.com>, "Changwoo Min" <changwoo@igalia.com>,
 <sched-ext@lists.linux.dev>, "Jose E . Marchesi"
 <jose.marchesi@oracle.com>, "David Faust" <david.faust@oracle.com>
Subject: Re: [PATCH bpf-next v2 2/3] sched_ext: Use GCC's __arena keyword
 for the BPF arena
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Vineet Gupta" <vineet.gupta@linux.dev>, <bpf@vger.kernel.org>
In-Reply-To: <20261209222629.36046-3-vineet.gupta@linux.dev>
References: <20261209222629.36046-1-vineet.gupta@linux.dev> <20261209222629.36046-3-vineet.gupta@linux.dev>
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

On Wed, Dec 09, 2026 at 02:26 PM Vineet Gupta <vineet.gupta@linux.dev> wrote:
> -#if defined(__BPF_FEATURE_ADDR_SPACE_CAST) && !defined(BPF_ARENA_FORCE_ASM)
> +#if defined(__BPF_FEATURE_ARENA) && !defined(BPF_ARENA_FORCE_ASM)

This will conflict with sched_ext/for-7.5.
Tejun changed the same line in commit 0a5e9cf2525f
("sched_ext: Sync common and compat headers from the scx repo").

Can gcc compile sched-ext?
Is it a prep patch?

