Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796145580;
	b=KQhZt+ZZdukBn0+WT0drrPqXVOjDDIhcgyxpcmXQZLhHzLgAyI170XknOSe8obSXNUAH
	 ouTsZkAkjuz5M8wn1GvJlH2zMG8f4d0kNItuq6NUJogPj+79Kgp3UUKW7a0oOMDhf0jaS
	 jWNeFn/FQr1ZBJAvM6qQ7Z7u28ZPTk5Ls5yTn5Galm/r1XciHX8VxkjoSKN3Fof1TTzep
	 TK8UxqdcS9LDXMPyGO0eBwnkQHS9L9j124zTQksCpWsLKJDtNirHtvJZmulQ94XOVJsyT
	 DJVeqjcFxz/ELhsRV9tVP50MTT1KH9mhXXVffdDTst2R2ZY+XYvnxZsVyS+EJ9qVucw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796145580;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=xadZJmU8shr1zcbi5GSJRtiBjWhgLitKctyCZCjexhQ=;
	b=dnw1inA7ufe9F0xRSktKld8heLjdsQvh2jt1g9Yj6fd05u5QXUWE2ycrqBTnMt2Jwx2f
	 I2RMHfzxgZOZ7TQMUecKlpi0ERdbL7qTIqO4+ngTMoa7mbnVQP6PyLnQWh4wvzsh5mNTN
	 H+b5UpeYxBweR4Elgys+RIYSsz3wgk6v7vKyCkXg8c+VP4jdQIwJm7jhl2u1KwOHrCZX/
	 fqOAfNOrLgCwOybqDTVmp6X6kyFk0/xGo7ySuH8hDI4EfghngLdpPXUi5G3yGIW4AdwbZ
	 95MPS7OLLnKmU2J9u2ytIl7Ja5YtuU5YPm9zbYFCkvceJlsQ9LZM4SuTIyYAE3S61dg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sentinelone.com;
	spf=pass smtp.mailfrom=sentinelone.com;
	dkim=pass header.d=sentinelone.com header.i=@sentinelone.com header.a=rsa-sha256 header.s=google header.b=HUrk6RCV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.178
Received: from mail-pg1-f178.google.com (mail-pg1-f178.google.com [209.85.215.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE589606A325
	for <bpf@vger.kernel.org>; Tue,  1 Dec 2026 17:19:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE589606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=sentinelone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sentinelone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sentinelone.com header.i=@sentinelone.com header.a=rsa-sha256 header.s=google header.b=HUrk6RCV
Received: by mail-pg1-f178.google.com with SMTP id 41be03b00d2f7-cd8b2b817fdso649088a12.3
        for <bpf@vger.kernel.org>; Tue, 01 Dec 2026 09:19:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796145579; cv=none;
        d=google.com; s=arc-20260327;
        b=RRajdFtuA/jPlNIwoSIyDTxP0P82WA+dlOne+6nTvPgsVi7mfV8gBjFH7oViUQHe5+
         DeXZkBwZ7ZKBnhTWXjiMrp1Pr0S6U1tvQ6sEuGrKN0kfgTxwI6YdqZlUCxVyccx+44kk
         CUJb95xPhIVbqnupzoiYYo5zPin7ClhSV/hRMfMDp17Xm9DSNK6sjTbOw9dY/5Arn5yO
         Oj2+bGVSxQXQXVeipVm1wTQds9IMCsjX45aExhFSaVcqnfbcoHPnzpgMej2bUSyrLXQP
         aAG6g4kFx7Q0Ja6qLsx01CmrtW4oFmjuGedO2LZ55RVuzg0WzEN0TmmF6g/ywtoUeBNi
         wlvA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=xadZJmU8shr1zcbi5GSJRtiBjWhgLitKctyCZCjexhQ=;
        fh=BL7lPV8yXaGWDkMNwiI+SLZRqh4KLFVwwed/PLfyrZs=;
        b=Jt/63EikKziHsHNTppBKkpiOYt33KH4wYrjro5J27HHuRz9NDIUqUxbK4c4HwMIKoC
         AqKgZm/n1Mh0pGLVzbS/wS0Egzu7ntG6fAqQeXNxUDqIW3Hvj4yU5/y1jyPIQgL9Qy/b
         hUK5kfgkt2N0YjmfMjzPsEKtZNleMvHvyEqnlng1p++okKtXJmTR6lOuP2wjVxQqRfU6
         feqLXaDprtJGHPFaF2vPO1GIOk1sfohKI2LmJUFcBWlbXKfp3L738XpJdt8QiKTKxael
         7vaVggd8+vD/jjCMWb2mtgO9Mu1vDtPlekTHjnhp6k2E1ZOvGtZ0aorle7eTIXSR2pix
         3UMQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sentinelone.com; s=google; t=1796145579; x=1796750379; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xadZJmU8shr1zcbi5GSJRtiBjWhgLitKctyCZCjexhQ=;
        b=HUrk6RCV4BqUNrInmGT1563OByT+uxPJIs/ohiOhEyh5PPUm1xqJcikK52FF9JlO7h
         /jHSfGgDstuHasKX1wxjxfOwU0nb53cT8uilLUuLTUOkbtqEY9T3qenX00wZGytIKDFm
         MVJpVJqEScz0QDreo03QZax+znGfHYvp2SLSgd2j5Cl9Uvsu8wxbEA5OQC9cDjytdQG3
         VttHNu+Xcz2uYpc2s5IGomfxiGV04d8yEXUqnRqCmapvirHTRAYLgG+6gQa64ONApLeR
         eL/oRpVBqzW/iQ30HJVi6uNcZibtH+jboReWEI3pRHhdA4p/nqVVpHZP9s0WnpbEpApy
         gFQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796145579; x=1796750379;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=xadZJmU8shr1zcbi5GSJRtiBjWhgLitKctyCZCjexhQ=;
        b=tfB6IRzvTEqVGOx4A5ITo6NVP5aJqhODlvALKW0jrLxwzWHGYu69x78hAJSMcwkAWT
         0kiztFis3bUgBgcHlWr0DPMiCPfxm6yFMVZlzEHg2j9tKjF8q3le8uxxZ5zJc7c1HR5P
         nniFqsXRux2c+VFt1so4KVmWzgwQEXYB+CWCwXGlBLPFpkxYxEaQvRPl+wynHvBT3uO4
         ZwW0FpjYbFYOi1HiFGwX9EhICVX+LkhYyXs8ZWFCdc94W4TvSgeeaQtfKz/+OOupOgvz
         vQBKE1ZzKpmQo52gFwEZ7rM6VksK8UdML1PTjENMlQRoTSwTTU8s/f8oIlWVUS8ycJF2
         hAzg==
X-Gm-Message-State: APuU4Z/umMDeCTMXZ2MLqU2wDvIB4K9oaLOKrwizjRpS3JM6NyiqAJDc
	dJhNboBL8hM2/QcgCu3x5F4WZ+Ck26ywIO3Mie2N8/fdCmMRI0wbYYkzB/154uj7x2a7H2enWXs
	ZsZ1BOmKPzZS8VC/NPkxG/8j8BecWltz9+x2UrHQq72tvNZ/a7SKM8Zw=
X-Gm-Gg: AZFdTZedL0euUN2Ff4jjdp8u+UuJ/u3oEKImbQCS1uqiSxjOm8hyHuD7dZfg6dnIQj7
	D/ZSx5nsXFRcTW9cN/EjNdk2PyYuBG+lgFHNhSpS1k646/S6Gb3pnM/p2/R2pTXHzBY5NiAS1UN
	kJJPLnDB/SrI4rW9h6plG4ZScZA0jmmQosOTe1EbQHtIk+Rn7tfYxk31TM8dcvmcdYZxuEDIok0
	FF4gPhgPz2UwVYeNRrCP9CS5zAiBe7f6u10hW8l4hA1S61sjAQLzEG3uClBMMbY5cOcpm/oY3/h
	CeV1gsdWn8IFo1vDFPVSSzFEwp9Gttx/Cim22arbRjpCQ/4JFi4VlHiooS/5BM270y1JUN8M4BK
	xjA6to1TQdHZ9r3noAa2LhxxPnrnZO9xIJrI=
X-Received: by 2002:a17:90b:2ecb:b0:3b0:9a3e:bf8b with SMTP id
 98e67ed59e1d1-3b41c98a1f8mr59450990a91.6.1796145578984; Tue, 01 Dec 2026
 09:19:38 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201-bpf-preempt-v2-r2-v5-0-a6bb30daae35@sentinelone.com>
 <20261201-bpf-preempt-v2-r2-v5-3-a6bb30daae35@sentinelone.com> <sashiko-outbox-243640@kernel.org>
In-Reply-To: <sashiko-outbox-243640@kernel.org>
From: Mike Bazov <mikeba@sentinelone.com>
Date: Tue, 1 Dec 2026 19:19:40 +0200
X-Gm-Features: Aa3M54rQafCWps7WV7_dZaOCrH9LJ6kZewxw03mjzFpE9dKCkAeQwdZLlj0bmnU
Message-ID: <CAPnbwjo6i7UTtUW1txAT=4ZVcUvOfP-kO0bYgHY7Vp5SEDWTkQ@mail.gmail.com>
Subject: Re: [PATCH bpf-next v5 3/5] bpf: Check program recursion per task via bpf_ctx
To: sashiko-reviews@lists.linux.dev
Cc: bpf@vger.kernel.org, linux-trace-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> Can a tail-called struct_ops program run on its per-CPU private stack
> without preemption disabled or recursion tracking, allowing two runs on
> the same CPU to overwrite prog->aux->priv_stack_ptr?

This is the case in bpf-next, and wasn't introduced by this series.

A struct_ops prog that tail-calls gets no private stack
(check_max_stack_depth() sets NO_PRIV_STACK for the whole prog when
any subprog has a tail call), so bpf_prog_check_recur() is false for
it and it runs through __bpf_prog_enter(), which has no recursion
check: no prog->active in bpf-next, no per-task check with the series.
A tail call jumps into the target's body without going through a
trampoline, so the target's own check never covered this case either.
The mark only disables preemption in bpf_prog_enter_run_ctx(), which
this prog's runner doesn't call, so the path is unchanged by the
series.
