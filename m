Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797350489;
	b=NAYMghzbFwCeKASX+rUNk1VokHibsKKQ23YL6+t4f+5TjlJsjIXTVGM2KILivlN9CofH
	 U5n7vUIXv0+yu8PYrML3qTRKJEjLGEzDIZMFvtbnxfEmaRbFj2jl4upqOXFLQgRKI53FV
	 D4NEgkh/I7TzJeKWQvt+87KsSGzYVC07/5+dnK5AR+lIs9x6vPekjWon2qtYWcIFRjAX6
	 7WWZn5XB5LNnN/GQhRYDVr1ACSieGjbcbfmdFDtl/n9DRDMmdGJ9/oF5kPFr8HdAyAsgl
	 XwcfQtt3RATOdr2AML0XCcy0Kty2A6mQmLwm7czUabsx9k/madj4qIcYm58ybx/vqGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797350489;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=FeBjuTWXqxvi8yLHW1DyuMld6r/KYNXBTsfIKSJ0NA0=;
	b=sSAj+21Yx+F8agQHaPAWdnv04YLFqD3hmgOHudnOlwLGEPqJhlW/iNtrtHGjAzJCmACJ
	 t3/CRJxaRMWtjAcc4bhyg+4t5OSCCJX6t2JqXD6Kc1mUg/ZxO0KeSYodqktDlFaU/9OZE
	 3IoB7laK5mot4/cHUOjGKJw67c3veMupdzQ+doA7lXrWeYqyuOj6STEKBwR2desqZ1QX8
	 a3gExH/IMSz3KxjSRLTSZoON3Lt/j0TPHg0MWLAwZOm4Gf9mhp0P3nyT3kdWd9EPow+6V
	 Ub6Hw04126jU39xWemI2crfcKFS0ySrJFZzOpghO4Xr4qvWrg8gOBNQk4kGrf7SyZWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=dcEmY3V5;
	arc=none smtp.remote-ip=209.85.210.42
Received: from mail-ot1-f42.google.com (mail-ot1-f42.google.com [209.85.210.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E331606A32D
	for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 16:01:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E331606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=dcEmY3V5
Received: by mail-ot1-f42.google.com with SMTP id 46e09a7af769-866154e7ca4so153920a34.0
        for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 08:01:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797350488; x=1797955288; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FeBjuTWXqxvi8yLHW1DyuMld6r/KYNXBTsfIKSJ0NA0=;
        b=dcEmY3V5Cb6M4u8kjn/UWlwiyJESPRTIqreCkEbLANMD4CEDinM1WHuJToJefmH8JH
         pEZhgHkE5rhEDXsdNuvT7aL1L5U7eoYGKIIZ+hQSsm9TiUdMZT7r0jPgnBjbdiZ6uDaz
         IthWiwHeZbenL+r4Zd7+i/53BR1sKHVMkvfaYrbjZ9e6wgLRpZqFIhzGwH33PzCQtguN
         Ns8cl7oqVRZtRUdDyauBZ1v00P54/ZshwIhzvR9CyJhh5za2dlMtNcC4JBuGwdm4vtTT
         uBuUGCo+U3rAfCLtPVbdSCu0HMfrRCvv8k/RcPoPTUZ1tZZZ4hMAUGxj9pwshB8seR2Z
         Ms0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797350488; x=1797955288;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FeBjuTWXqxvi8yLHW1DyuMld6r/KYNXBTsfIKSJ0NA0=;
        b=EDtzhhFSg7m8u5X/ag3JzF0AKsK01XJgvsUTghBWy2kefwfLs2fnSEJ8U7jarMLhxe
         zP1ckB6f/o0HrLfRPogdnBoSf/Z4rCvU7I09FkyJ+jqIwpUPeFbwxyveFNS3Gb+u8Cit
         7LGMfSsH3YDoMmwdE/ZFjcHqzO8xhfGa6ukG5mYaddLfJCkNrnVKVVR7FfKGvYUbNGLw
         jIIDYzipvMzvYtMMvDK2iM22umD1+9uA8FwN62srTHX8FI4U+Sg8yfrnzVSnpvP+XJmr
         wVR/UpdRWNLu3zBun4z0n7tsso9/PcV3nZQCCSLH2mZndvxyswTLH8Z75N9FXoQ7IpIz
         8x6g==
X-Forwarded-Encrypted: i=1; AL+hErF1oGc1BmFQcFX6JCbnC1xu2HdivXYqc2wHBUgmjmoqpDI8nPXH6B2q+x5hOZLACNM1yG8=@vger.kernel.org
X-Gm-Message-State: AB4q+uE0GHRfe1hRGZpZpuJ2kKZnUVjlYMY/S8YTJ+8wOuM5KUByX9s+
	BcggcSMb7tVRsEpTYOpMD2nIqsl4FfGcmyehAGJrCbx1dvwNlY2vrcE2WbXnf6YyXUw=
X-Gm-Gg: AZFdTZfOAoybSCwXIPD+4psdARHC9mhGou05EIut/tWzVSwzu+Mzk0rzAtIF3iy0/cd
	ZslKcyHf7XriV+F6LQW2TTQrugM/W+7SVyHcXEAO4uH/eBThaeXdKOTs6xSp/ZYS5QZj2wFvk2h
	e9/CB7vKfll5P425zPAtZA5n+q/YB9y9SSuC/GthpkzvQjPOeIIW3vCyO2tEyB83r2q24CaQmVO
	T3AhsyPcFWAWC9JbR5YD+s3HwnomYW6w2TXmtcD9zAiY+kFkUMHHL2uIiwFYcWKZ0K6iOSCnrUs
	gBPW1yEpPmLNSuPQavDTV7DIOnbsD70UnFqt2Q5Bo8C2LuWSOmrXnzWllhEYWYdUURfOd+f5gKt
	sGtN49EFHWwmnENYVVRxRVzGUS+trT138NCujckGNl2Esyol9zwOeaqOdSjb5zT88NS0Ayw6OBO
	FsRy5MCkK+MyWMMPeLy+CYqLazVaRCaX61p7RmvOMIvUVFhq5zgJ+8Nt8DhGVCo8zyF0rbvOlmU
	xKWaaWtcSV5xNB5BP7nAsUHCLynREfnCA56Nm6giYVYzPrJlVWql9Eg3aOObors6qcjln4NKnwM
	NMGyywXhcyzoykXB7ICUQxI/fBStTSyFINCk2SoPBsrTIK/csQ8TfJQjqWrtEEtkKRFJUnaN7/r
	WNVe2W23bcTYQo/fBx6bdJs91OLMZvnp5MS+yiz7Gpp8DUWc=
X-Received: by 2002:a05:6830:4387:b0:821:a94d:3b51 with SMTP id 46e09a7af769-8657991e62bmr2109859a34.25.1797350488003;
        Tue, 15 Dec 2026 08:01:28 -0800 (PST)
Received: from [192.168.0.102] ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-865920d8692sm2378867a34.3.2026.12.15.08.01.26
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 08:01:27 -0800 (PST)
Message-ID: <f7dd9113-b500-43ea-8543-0804d4f8bb81@kernel.dk>
Date: Tue, 15 Dec 2026 09:01:26 -0700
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
Subject: Re: [PATCH] io_uring/bpf-ops: serialize bpf_io_unreg() with ring
 teardown
To: Pavee <pavee.zheng@gmail.com>, Pavel Begunkov <asml.silence@gmail.com>
Cc: io-uring@vger.kernel.org, bpf@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261212-patch-fix-vfs2-iouring-bpf-ops-unreg-v1-1-d73c186f46b0@gmail.com>
 <8b826c08-a30b-40aa-983c-4acbd9ff61b0@kernel.dk>
 <CA+razEPsPw5YJ2M1WcVqbOW4eewuynZoCehrk1tNec8h+_RMnQ@mail.gmail.com>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <CA+razEPsPw5YJ2M1WcVqbOW4eewuynZoCehrk1tNec8h+_RMnQ@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/15/26 7:12 AM, Pavee wrote:
> On Sat, Dec 12, 2026 at 02:16:25PM -0700, Jens Axboe wrote:
>> I don't like this patch very much, how about something like the below
>> instead?
> 
> Yeah, your version is much cleaner -- no extra field in io_ring_ctx,
> and rings that already detached BPF ops skip io_bpf_ctrl_mutex too.
> 
> Just one small ordering thing on ->bpf_ops:
> 
>> +     scoped_guard(mutex, &ctx->uring_lock)
>> +             ctx->loop_step = NULL;
>> +
>>       ops->priv = NULL;
>>       ops->link = NULL;
>> -     ctx->bpf_ops = NULL;
>> -     ctx->loop_step = NULL;
>> +     WRITE_ONCE(ctx->bpf_ops, NULL);
> ...
>> +     if (!READ_ONCE(ctx->bpf_ops))
>> +             return;
> 
> Since mutex_unlock() is only a release, on arm64/weakly ordered archs
> WRITE_ONCE(ctx->bpf_ops, NULL) can still reorder ahead of the unlock,
> and READ_ONCE() won't order the rest of io_ring_ctx_free() after it.
> Swapping those two to smp_store_release() / smp_load_acquire() should
> make it airtight.

Agree

> Happy to spin a v2 with that and re-test, or feel free to just take it
> directly!

Please do! Thanks.

-- 
Jens Axboe

