Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796660523;
	b=tfhFYhPRQsgw2aKselUYK33fuvep8Df8Pl1QckD5aeLSsf6XXwEf9ryckvD9J2v21z92
	 IgbnHDWxKp/CvFNmUGjy0T943n1LXZtxlaLNvPs9+6AztIhFx9Vr6L7qUPEAsPvv2I2aC
	 fcfsWtuKRTCzVZWvW4pPtvt430OuXn22LeUFewdGT58SwC8Vpw914yxZVNcI1bCxnjQqS
	 vHi04JVCrlsZ9Qwfcz2pBlIA0Hy1vvc3EnqW5pzIHu1JG6JFkXFbmerx61fMGgy0vGkAp
	 U+jEOVn4J98RRKwmrhyN/rLnZP35HwVHM9iVKvx0snwbvpLZSrqN7ek36QclX7zC2HQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796660523;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=oF20fAlugKwt9W15bwZXmUC8prQUgpAdDOrHyb0d8MU=;
	b=Fdp7+R9W0Pg6SubQrStg3qNRpMY3u8Zrtq3ThAsSWUO1nv3EHiR7uYsnc7SqWBdf565F
	 hkXNeCQbmg0hFAorH1Cxs8FQ353B1RofjjWE+tpQQET07kWo+p583+eIEXz6YQFtn9qh3
	 6aCXGXGrRfq4S37HxpkVw70hfCEa8dDcCNRUauwI+t59kU+n5TjqqhnlCsLHmgseCglLq
	 vgTew+7uaxuh/cS0Z0dLQdg1R5CmFI94P1/IjUoAVZZzy8W4f/3le/H6/FmpRL68NN3Md
	 /k/qPK7axgnYH5wpc1tchOjwgTAmpirJvglAfuNyWWCwIrGeutwP5KbY33YIrtLFV6w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CFIDShwA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97828606A321
	for <bpf@vger.kernel.org>; Mon,  7 Dec 2026 16:22:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97828606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CFIDShwA
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3b4cd193b50so1841842a91.1
        for <bpf@vger.kernel.org>; Mon, 07 Dec 2026 08:22:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796660523; cv=none;
        d=google.com; s=arc-20260327;
        b=U+R9ZkOjHmhGfZ2pEf3+uDsM7lnlOADqTHlDS547DzBDgT+L7oO7q4wgwxrocxeSbs
         srJ3DwdDEG1fakPpA/sFOlxVla/W5FegXVlGD7nyFEe1jHBE3zCoWn+I5tLTaJPQb/f/
         zJpGMAQO691OSTWQXq02FIMl0K60lQcZomyMdfF1VTxoPkmMHLmB2lxJjq/euJ485Ucm
         szyLUqmriiCLXlvc8lEmxTJrg8V0rq/+nPPVbLrxT7lUKoKN280teUeNITiH5/zYDHuK
         Q0yZPKRVvReO25AUyRohP6mT5hH7B56Abi28Ij+j1frmWfu4oQiy2qzk3UCXp7VjLZlL
         Ij0Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=oF20fAlugKwt9W15bwZXmUC8prQUgpAdDOrHyb0d8MU=;
        fh=gHZWoaez4mG9xhNpv1KRYXe/WmdPCg3G7KKcbSnSYNs=;
        b=GD91s1ERg+7Zo3cZIvSfD0S/odoHTP6ghlBELmwlJN0fsmUuGJO8eMn9g/YcMlBnj2
         +j0K40pQKydtPWe+e80HK+nHsn+5oMX1pzUY/AqPXXQO8vwfmuRGhu7HY2TAXQ1M2cV2
         NTWORifbnqs/FVlT/pyQat2KiC7JFST3bg1caDeZTUfxz9LWJLttNqt9TeW6pZcIUJGA
         xqX+j3LNg+LOGWtnwzK2j7gptJZfcoJYPJhwj8UZELd4Fdft8ieyzITuBKMhX95RrL1E
         LK4ASv/+yVz/AR6yBagAqV9DWLaTmjt6oOLcMqBrD0x5GNPtL0auDuikwysonRlvqJQ/
         QxvQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796660523; x=1797265323; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oF20fAlugKwt9W15bwZXmUC8prQUgpAdDOrHyb0d8MU=;
        b=CFIDShwACm3khlKca74093DjAX66aS0SNOwPhthfx9QbvQy43SxA4bXEpZTz/Vst2C
         uqd8wSMBKTfl4O8c6iB+uSNGghpxPn5kiio0u5+T+kdvZRqZXkIHuSkFnT8k5pVRsf5l
         F6J++Ap1LPlk5Gn7sHEG7lMI83zqBPD/JFKOVFfcFsgt+M0Y2cg09WiXbWO1B4iC1zqG
         ifItmNPMzKBf6hjBa0woaXxq7KY+rQM3Gimg5KpjfVBwkzEGUoYT+0M78hThxgDjW4NP
         gQ6vf4l2AKGilniighYCHvy3pdci4sDwKYcDglMav7mJ/pA0ku6nCVMpsKPgfzbA5Mu5
         NDKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796660523; x=1797265323;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=oF20fAlugKwt9W15bwZXmUC8prQUgpAdDOrHyb0d8MU=;
        b=s3l2dXeWrUHSHKhwys5iSJSaPiqj0Ukd1QsO+T7JFiDE2y+237N81roOTXxZO+Omfb
         UDg+eJv7GQwNlY5iasI9q8iYY1Frpoml7DVQIL4fDjgYcygCDoVmkIW+qNO4hx4C+3mr
         07O+jIHDftA7HUlWFqLVkwPdT23d2KMMPk6a8hANtnt4FhpYjgCetysQ9H6lGKn2EsBv
         6Ez13l8a62EPK1VFQ1tNOvz/t3LPJM28MWPtWY0vibQcNZq4rc0b3rBbFZRxH4IjMKq6
         wdFnD8FBl7UGLMY9YeDkFBGnLOiF8odjA5dCxj7nOz6FBGXhqccNbU8L5POAdVSJbvdG
         +t4w==
X-Forwarded-Encrypted: i=1; AL+hErHNbIqcJuwteOuGyBwCgJQm+gg00tzsJI4BpS3OhUH3OSaSOi+s2UDjeOxq6VsnRFIUZUU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFaqCUrssrtwqQccfTdWcMci+mXK90Md2ryth8afNXzoAsj9Z3E
	AgHJ3xoiXMq8OSVULi8AO8Ud9V3QLhXznfNsrk7RBn69SHIy+qSqpFARAwUM4pRXZKuM+nbu8jh
	dPMagyuXEV2YFuBIhgSk6PpzWQS0Bvzs=
X-Gm-Gg: AZFdTZf3wKNtyWn4PkdnEPqqq0o+jIaeMnJiD+mMR+c74Y+e4cbwDr/2+c3rwvcxW5N
	r2P3WVmEvTRzWZOtLsgeaGUdGQ1pfz1SyihBz11EHGIDBV8qyELwD1BfqG0dOkPBocSaZlb2v+6
	606IbvU+e19QTxsbN8SJq1PhXV+iTtblYZ8XtwEVh6iv3to0URn53T5lmX9A+ASZdG2odebJABa
	vhYL5G2487NBZwxrGqi/Em7TYIre9M264HvavLoj+XsXS4sQw/2n3lNR30rfjlQQ99PsDLDat/E
	gvw/wdjU7Ysr+mhh50EnpvjuXX5rfYivvQPQ14Au3pI9HtcwOI60R0r0kjH6HMyINqRkpWGTIEF
	N5yMfQsXBGuXILRsNXW0UJtL6LhmfG4vV0mPSZLnDu6+gRQKp5kiS34uj3AiCtuGVjrE=
X-Received: by 2002:a17:90b:5910:b0:3b5:32db:12d with SMTP id
 98e67ed59e1d1-3b5e0658b8dmr10257892a91.16.1796660522745; Mon, 07 Dec 2026
 08:22:02 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204-veth-napi-rt-v1-1-02b900f75067@gmail.com>
 <20261204092007.CKM9zFQP@linutronix.de> <CAJuRqcAyCDyxi3ijhPvpJQth85BnEzD7PWRcnOtV5FRcxp3L1A@mail.gmail.com>
 <20261207093623.1JEfL_Wn@linutronix.de> <CAJuRqcBR=HpZ+ExWe485JFzuXMU=XzY2raPZEO6hS-HC8J9aDQ@mail.gmail.com>
 <20261207154820.nKzjBDHm@linutronix.de>
In-Reply-To: <20261207154820.nKzjBDHm@linutronix.de>
From: Florent Carli <fcarli@gmail.com>
Date: Mon, 7 Dec 2026 17:21:51 +0100
X-Gm-Features: Aa3M54rr2rcG8k6jBpq3kxmEN-JI8o508jgfcum3niSTYZOgPwkMZlgGO0nJyMw
Message-ID: <CAJuRqcBBt_ovc_BWZUzK0haW3KCHf7+4BvEbD0C-AdqcQRs-4g@mail.gmail.com>
Subject: Re: [PATCH net] veth: disable preemption between the NAPI mark and
 its wake-up
To: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, 
	Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Jesper Dangaard Brouer <hawk@kernel.org>, John Fastabend <john.fastabend@gmail.com>, 
	Stanislav Fomichev <sdf@fomichev.me>, netdev@vger.kernel.org, linux-rt-devel@lists.linux.dev, 
	bpf@vger.kernel.org, Toshiaki Makita <toshiaki.makita1@gmail.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> > I also got one thing wrong
> > in my previous mail: on PREEMPT_RT, the backlog runs in the
> > backlog_napi threads only for packets queued from another CPU. For a
> > packet queued locally, ____napi_schedule() goes to use_local_napi, and
> > the task that runs NET_RX on that CPU handles it.
>
> This is enqueued on a remote CPU due to RPS?

Yes. enqueue_to_backlog() gets another CPU only from get_rps_cpu(), so
only with RPS or RFS configured. napi_schedule_rps() then schedules the
backlog of that CPU, and ____napi_schedule() wakes its backlog_napi
thread. Without RPS or RFS, as in the reproducer, a packet always goes
to the backlog of the local CPU, and the task that runs NET_RX there
handles it.

> > With two interfaces, one of them for RT traffic only:
[...]
> The part that both use the same backlog device is probably subject to
> delays.

Yes, that is step 3: A's packet waits for B in the shared backlog, and
the patch does not change that. Step 4 is the veth window again. It
holds the packets that other CPUs send to the RT interface, which never
went through that backlog.

> Correct. I probably mixed it up with something else.

Thanks for checking. v2 is out, with preempt_disable_nested():
https://lore.kernel.org/r/20261207-veth-napi-rt-v2-1-8f018a24ae21@gmail.com

Florent
