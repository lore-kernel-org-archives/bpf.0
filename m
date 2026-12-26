Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798310323;
	b=ZBajFxWLO2sbJ9ekjoHAZUkuVeTV1cuNM8l5L6KmrQH7CAwDs7GE8es9jdzhBBwiZ/F/
	 aylbx7wLQCIh80B3jbTpcxNeC7rqafTCKkcLSv/PWXqLmNoRy0vc7mAJ4KEXNk7GqYYOm
	 OaunAC45vAot8XVaepybSkBGqO/hLU2MSX3YVdZtz2BUqQwjMAAFH/PoexbyflAbFiLJR
	 U1VNAEJLPLVGqEOIh8Gf4ZK3WusUUbBK0JbfCe6AXvsW6awuWdFAEueP9RRyn/tmbA1z9
	 3H8gXYJ0Oh66SythBslorozLMOYEC5tY6TntmGzdiA7MG2e30c4VLK5aWn01wwYwt4g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798310323;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=2xFYgaB0crYWaXWBcZtcMswcd4WLM922Cmsmg1XGbLY=;
	b=0H6Ff+WqvK0E2jDqRpaE34Gn54tXLjvw5tKYEH1I+jw07mlsz6eNdSOBbizTeTZl+FvJ
	 HC7fXDMAE8Fh7ZbBWH/3TId3bgkALUKxALIDUIggddeRSQoldTbCipyjQc6/enXgHd6Xj
	 LRwLAw6dtaxozUUDg8+nobpqwk64K/lmdvcb3MTRkcJKUMRjYqmQE60BYm6LSdkK/2Ohu
	 IiYfqtIvaJ+QpjIWNjBI3p0t4HNFfrQjWCIkppnuyzUL92AgP3owDzXkc5RN+uooZbh12
	 sSJ4ux1dksno7dpEWeXpHv+KLqD6FFokbCBIq8W40phzLON/vY3kQ4IDKA1HzrLJejA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ndbzru84;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C94DF606A31A
	for <bpf@vger.kernel.org>; Sat, 26 Dec 2026 18:38:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C94DF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ndbzru84
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4a018493d57so266505e9.0
        for <bpf@vger.kernel.org>; Sat, 26 Dec 2026 10:38:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798310321; cv=none;
        d=google.com; s=arc-20260327;
        b=TWyDy88oGgCgR/p2O7SeY4Nnd/+8Owsv14A0waLZrTyjFOmGMyY+oxBKI66bp9MDqV
         d1/XaqooahlyMYKSmE44bwqPGeHnuEvkdZrzCLdiUgpTEOWx2Y94BNICoaJ95u9e60QE
         NBOx14c5GIe2//9wsksN5hmUtB6upbdsBqpsM73qFcrxfMpWW5yqTckMnyWwD5vZ2Pb6
         stqXtp8O583HiHbH5PbP/O47LY2Rpub4dT6lQQrdo00QouL2NFGjKxa2egZ37dWdIlRe
         eXfqedxAhyGHWD9FyhfhfWiWGDJNiqWoFAIqnQtyx8qT5+2tg6reQ3CMwSJpIpIfyuI1
         G++Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=2xFYgaB0crYWaXWBcZtcMswcd4WLM922Cmsmg1XGbLY=;
        fh=EvDcCRB4ODapVKotAOvsbmcBFjQb9tOgzxk4qyRdmeY=;
        b=IxhkieIodsPGvFqInYp0PyEmP7k9lV+tkDPi1894hMkoVhljeO2tfnMyp4XFPwCjZ0
         TRXLL2ocIQ92Kju/IkY/n9AMnX1LxZTb2h/w4O0X+llGIVuBdIm59xVlk7DHsJEz+IGI
         WWA5voZVWNOfCLTd4m+1ugy7EHwH3xr2/zW2aabix3xrA6IoxKRGSsmTcn/Lew6vnP4b
         /9sRQ0l5WRofBpVKXdIdTsuyEfUwObXv2mURd44Df27+fQqaN8aWcho7ozAIvYCbceqi
         rYkL9vNtACZpcELk5y+YdRczTjaCOKn8IQSLdrzoMVNaMfpp+PXwLTHu/lY4WbAS1iyl
         rvyQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798310321; x=1798915121; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2xFYgaB0crYWaXWBcZtcMswcd4WLM922Cmsmg1XGbLY=;
        b=ndbzru84rUxa0Egf5froab8/stYbjwAnM+YWWuZ0COFSrVUZjX3aguPY0pof7yAGjN
         mEzSqfL3TjJgYRE3inp8n+RlJ8zrkB8VkUbZK86Yp9y/TuCMlC6e33uktxhq9FTFVyCX
         ucTX6Kn09ZL6E5i2wsrNylIE1/8meICE4h99n61Nz+tn6iroARLE/es+CiFMZrkRO/FQ
         jdu8kESKITaBDnN9oLu2rz+2NNvTgdTDSvT6KdEoqpC+KWV71F1Zg3Yuze9qE/+CngQ5
         x+TgnPuw3NSqKwMErmwCEk3fdZshNnwEW6rSN8zLG7qcluJQce65NZHvWHVZKFOJ4QjR
         5OHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798310321; x=1798915121;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2xFYgaB0crYWaXWBcZtcMswcd4WLM922Cmsmg1XGbLY=;
        b=QMtkO02inneiBgvJFwa0oDJ38Dvf7swIavFO+zebguJsH7C+/00w8hP39LzWA8Cz/u
         tafTu5LXcIATVgg6WVXvz+zZnsPDNJ1kuM/NX1lOa2OAbqjIVE7me5N8yOGSBB9RKKsp
         ZLUuPqyaSjEuxVyskpio+y4cqrq+bkhqnWzYF74L6ji2DCJozjgWS01Q45QIkvqB+Qox
         8/Jt6GymmCqugWatKUW9gbBGV5pqyaQ8rOp9WrVqdq6wgCREN/saEFTAnvlLbhLER1lW
         YVSFbNHVP3F9kzDqVO5GNOdA0ZP2QLAl+4HVheNBxkXRdkwqc/0WEqSszBLjYoQyQQQU
         Eukg==
X-Forwarded-Encrypted: i=1; AL+hErHTT4GbpEpuKlCCPwcVj1Al/Trt35LY2C0RbRYj1+RrUk4NSc2j/cs6tDPNl+xLaeY4cjM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEQ1iWlnqBuoGvqvY/RXL+gMkpQZgc2vRs29Bm29RRzVuf07/iP
	8XJ2ma/M+pK4yZzbvGuTLL6PGGEHWFLmOzsPB39gQlYt6e2mh8KMYH9qo7qW2LpaZDig+/IIec3
	cChhRGZfBAOcW7j/0EomYbHstP5TUCCuV240UIVwI
X-Gm-Gg: AZFdTZdVDKr6qcOE7CNsJO7ppgxwwTYBh/MByB2k/GpZQm7wcCfIydm4eVfB8iK/KHK
	uWZylxA/rNNxGsrJ/ZkqZCM96WSV4sDEXkfilXnw7XSjwcq5wXCppa43pSFJWo+qqS6zlnaLxgn
	+JdVJSXIoNWqB8YHGRm21f2bS0yjDbOKIPz93FBGfU9u5evm7U2eNRDvTXrkWrgHAKm4GALtXtR
	VhB8Q3Sg01T9Zf/PmQxOjxX5M3EoViBglttf5fxpeh7IrJcgR0DwcMCVHc5FMPZCpYY8eno7KLw
	r2I6cVhlusdSm7um6B/f8iYNViW/vkM7+lIsBuKRh9VBEZlhUw2vYAmyvH+07MJRk+MuM3aJXXR
	PixvLFDJ2ITn4nB5STAtoqF/dXw1vI/vLsfhckAPaH5WmbFZemFZABA9nZ6lIiocHqCl+aHOM+r
	gWhVClMHvCvotlbg==
X-Received: by 2002:a05:600c:858d:b0:4bd:c261:8b91 with SMTP id
 5b1f17b1804b1-4bdcde65b26mr1824565e9.3.1798310320790; Sat, 26 Dec 2026
 10:38:40 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261226151801.371978-1-aaron.ilift@gmail.com> <20261226151801.371978-2-aaron.ilift@gmail.com>
In-Reply-To: <20261226151801.371978-2-aaron.ilift@gmail.com>
From: "T.J. Mercier" <tjmercier@google.com>
Date: Sat, 26 Dec 2026 10:38:28 -0800
X-Gm-Features: Aa3M54pMVshiOkIMIApSffP1VbwZKAnmnTIbpB9gzy_8Es--Is2NI75G3SPjjv0
Message-ID: <CABdmKX2Phh8drSTU-NDy1CiV1yTEw8tjBU6modY-H7GPa_-s3g@mail.gmail.com>
Subject: Re: [PATCH bpf 1/2] bpf: Fix reference leak in the dmabuf iterator
To: Aaron Lloyd <aaron.ilift@gmail.com>
Cc: Yonghong Song <yonghong.song@linux.dev>, Alexei Starovoitov <ast@kernel.org>, 
	=?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
	Sumit Semwal <sumits@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Jiri Olsa <jolsa@kernel.org>, Emil Tsalapatis <emil@etsalapatis.com>, 
	Ihor Solodrai <ihor.solodrai@linux.dev>, Shuah Khan <shuah@kernel.org>, 
	Qiliang Yuan <odys.yuan@gmail.com>, bpf@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-media@vger.kernel.org, dri-devel@lists.freedesktop.org, 
	Aaron Lloyd <aaron@iterationlab.io>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 26, 2026 at 7:18=E2=80=AFAM Aaron Lloyd <aaron.ilift@gmail.com>=
 wrote:
>
> From: Aaron Lloyd <aaron@iterationlab.io>
>
> If a dmabuf iterator program returns 1 to retry the first buffer, or its
> output for that buffer overflows the seq_file buffer, read() fails and us=
er
> space can try again. dmabuf_iter_seq_stop() has saved the buffer and its
> reference in p->dmabuf, but *pos is still 0, so dmabuf_iter_seq_start()
> ignores p->dmabuf and takes a new reference.
>
> If a later read() stops before the end, the saved reference is overwritte=
n
> and the buffer is never freed. Otherwise the read() after the end resumes
> from p->dmabuf and outputs all buffers again.
>
> Advance *pos before dma_buf_iter_begin(), as cgroup_iter_seq_start() does=
.
> If the list is empty, later reads now stay at the end too.
>
> Loading the program needs CAP_BPF and CAP_PERFMON.
>
> Fixes: 234483565dbb ("bpf: Fix truncated dmabuf iterator reads")
> Signed-off-by: Aaron Lloyd <aaron@iterationlab.io>

Reviewed-by: T.J. Mercier <tjmercier@google.com>
