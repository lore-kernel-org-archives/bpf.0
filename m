Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796859681;
	b=Be8JaqEl9PHi/2HxqvpbUqqnrxW/4+L24Ylk8GwoZZJYSNxUDxnTgKN+2SMgKarkRyBK
	 J7/PYfH3AvJywCGUPF387SW57CUZm7IwV7VTFMzIXZniT/dGQx+ZpPeMYX5hY5+Xu7gmX
	 wLGJj0FFrBr+/sh0BEYVOWcI87RPKUgGSVq/N8F9f+ASpwCHBkB/MhWe7b9tM7984DYS7
	 jHxi90sg1mVXAhEWCpq1GrpJS9FC2ics2HznBvlzu6wRjE0EHgqKo+mvT+ggieyyOUkdU
	 2i3YeajwwRiMQJcyJ7RB2FX26b4IJw2x5bmXvHkX3Ai3cszpW3n2XTexlVcMOgP3OuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796859681;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=rUGc5yc30yevL7Rxx0RLXBelyVSiDndk8uu8hJTQExY=;
	b=OAt/Q7Vz+hrW9yB7V+lw8aNXq2Mtq3tg6HYZ4aHG8mDMfaYCjwl/O5S9FTkpyBc9wW4q
	 XnG4p6tZVU/yFNldXRpH5yM3KnwJ31zMM5ddFik7tpYEBzrgtee5ZBI0aot6tFES1LDbb
	 qgHKSw4sme9k8noTXufMlVKbFnDvWGUhRGf8RM2OAtKa/elmMhsQiEB4ODJNXTGKeE9cE
	 sbefu8/as5Id88LwQInhRGlK6SwIJsdyJMw74SxcicPGlqxWOT0dag4pn6z/qg5CI44XV
	 irsr+c7n0X0ILc/XB0436SdspflEPn7zMk6MrOLVlkkB8toy29+77nxPADi24+KJylA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=VMd5Vtxv;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF03B606A31D
	for <bpf@vger.kernel.org>; Wed,  9 Dec 2026 23:41:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF03B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=VMd5Vtxv
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-3874cf7625cso48649eec.0
        for <bpf@vger.kernel.org>; Wed, 09 Dec 2026 15:41:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796859680; x=1797464480; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rUGc5yc30yevL7Rxx0RLXBelyVSiDndk8uu8hJTQExY=;
        b=VMd5VtxvY7Iu0P8+RDn1ry4v4edflMUJpjuuxedoIEhcwawjpPZmLbqeEmdtYbQKZq
         6xiJZiU9W18lD3KED1FpHK/gPvIgeYRFsSOUBh0RiL63axHP6s87a91V1k2VJb2nnXjT
         2Q1PIKSZMvv563Jkdbd3P6ULGbHLHsLVSoofwjTqTflmHhGR4GZsTfkauFYVOVBcET8L
         VwuI+GXV5V9+Tt7FYXqvqzZNZWS75MND2B9bEjrMnE7kdFGGb+ZyHTaFxVXvV3pocAsa
         vu6XZJ8C/XhzlNUWVQ9chIHOrvp83Si9OyoN2msgSf/LSSh1d5PmX6W2z93owCRW01g6
         Djlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796859680; x=1797464480;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rUGc5yc30yevL7Rxx0RLXBelyVSiDndk8uu8hJTQExY=;
        b=cTGfIthciski66TBuS9Bb+Twvpi5cDDW9xEjFlQmc1tZj1nL4dJP0xXxLj86Mc4f2L
         kvJSDetHkioI9OLOb5h2tWnWRTuQcb9Gt2n8FL8mQxLkFJql+cxWPjdZTSZdNE+HITw0
         2bO02jYG7BemauOtG9hETO7bZJsHZTeAIAD0ICpQdipoFqD0opbWTCls9Srt6mzpAXK8
         uUCKul+OQFvqL2/EjyWMHMTC1tIG/MmGfX5y1giBwzTKGkHgmwJt476mAK4I1VdBgukY
         GVOgOYcnJCxSNSyqMKqr8ok766L9rS1O+kHRa+tqv9Hi/Coko4isNnMIIBMBAzgw1jqY
         MmuA==
X-Forwarded-Encrypted: i=1; AL+hErHb8N7RS8UCcG1ksfmz4FOjM26817l/EIZS71pKW7vaXoeyxM04Am0yjkbHn9NO9qqI7co=@vger.kernel.org
X-Gm-Message-State: AB4q+uF488LNNeeV1tEUEjLPGU70+2LeJxTikG/dtFQnqGeb+8i6GRHg
	kQD8xfXBKd1WMIxrS9gr4V5fGW4ZZCJ0zcdQsliG8wYEEX5if4YdHfmMobH4ifl5aao=
X-Gm-Gg: AZFdTZekui++NDOc5N5kyvomMhCjg2I5yYDiEy1ZYkJ2yYBgQzL1dkh+S7DdBfqVEXF
	Nr67ZSI7YVnffpRiuYcbX0f4x03GPzksOe3dh/QPwFGBtGm9NfpYuB7Flb2ULmWnUABQaUXI2UB
	VFYG01NWF8SJHPKANMkn4KF/L8perihK/Q1icfVSZdy0UJmaoCmfcajCtzGNlquLMHLjgbMyaql
	xipVAWQsumplY5V2bFGqsbaY5lWf/ZnEoJGu9vFZ2Dpee/SJ3UnSg+eRqoGVjQAXE4fdUbD+Y/A
	mutahznbkB7B03grxlGK4cWs1x03vkoJ1w/D+rRMQUb6KxFsYxb1JgYp02y9btijFkjOVGYn80x
	USlnCQ8YOQ27MO1zCWjYT+d9RuLsDwZ2SBUGiSrTQpTXFp9Y/ucaNgo4emO+mhqeWHNJe4cTRR1
	9rN7YJZKNT8lj9jk71pdEKlrMKM1pA5UhNqElFt5vhSSv6755cx850NhPzQq2VwSwR+Yly0EHK0
	9SPPDIiwx3FIrj3zcDBE6pD3ixPaA68jCMAwv1fW/lNiprL/yoIgbE1UqAjbZ9zDBaPwbQYsrF4
	c+jWOwavPjiciXmRfzeqalc5clMoMUxbHb4ThEuFrY/p+WhviR2jD91djIMkqbQVRZZSiYbxo57
	pI88o6LqnL1qQmwq277vXMvGsHka66Grp73YIFjPgvrug0ykdGlTipFYBGnBQmZaauwsg
X-Received: by 2002:a05:7300:e9d4:20b0:378:1191:43ca with SMTP id 5a478bee46e88-389bc57608fmr4346970eec.18.1796859679884;
        Wed, 09 Dec 2026 15:41:19 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befc8e83sm10962075eec.26.2026.12.09.15.41.18
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 15:41:19 -0800 (PST)
Message-ID: <754ec879-0228-46c5-8206-3b25ba81bd22@kernel.dk>
Date: Wed, 9 Dec 2026 16:41:18 -0700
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
Subject: Re: [BUG] io_uring/bpf-ops: closing a stale BPF_F_LINK link
 unregisters a newer ring's struct_ops
To: Phong For Work <phongforwork06@gmail.com>
Cc: io-uring@vger.kernel.org, bpf@vger.kernel.org, asml.silence@gmail.com,
 ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org, eddyz87@gmail.com,
 memxor@gmail.com
References: <CAD_UzBPaRF_BDH9QPP_FoXjyXr-48Rm8cY93GHsccCAqiKN7Xw@mail.gmail.com>
 <1f87249c-dae8-4536-bbfd-8030adbeb52e@kernel.dk>
 <CAD_UzBOJ6oGRdmbMkspP7vTNaa53Tf1rxkO+9OXFyeKOPpteuA@mail.gmail.com>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <CAD_UzBOJ6oGRdmbMkspP7vTNaa53Tf1rxkO+9OXFyeKOPpteuA@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/9/26 4:32 PM, Phong For Work wrote:
> Hi Jens,
> 
> Thanks - tested your diff.  Applied it verbatim on top of v7.3.8 (the hunks
> applied with offsets because 7.3.8 predates the .validate change), built a
> kernel with CONFIG_IO_URING_BPF_OPS=y / CONFIG_DEBUG_INFO_BTF=y, and ran the
> reproducer (plain-text C source inline below, no binary attachment).
> 
> Before the patch (pristine 7.3.8):
> 
>   [+] L1 installed map1 on ring A (fd 200)
>   [*] link M2 while ring A busy: -1 (Device or resource busy)
>   [+] L2 installed map1 on ring B (fd 200 reused)
>   [*] link M2 while ring B busy: -1 (Device or resource busy)
>   [*] closed old link L1
>   [+] link M2 after closing L1: success (fd=8)
> 
>   ===== RESULT =====
>   VULNERABLE: closing stale link L1 ejected ring B (map1 registration
> made by L2);
>   ring B was free for map2 afterwards.
> 
> After your patch:
> 
>   [*] BTF: io_uring_bpf_ops=111141, value_type=83925 (size=128)
>   [*] layout: data_off=64 loop_step=0 ring_fd=8
>   [*] reusable ring_fd = 200
>   [+] L1 installed map1 on ring A (fd 200)
>   [*] link M2 while ring A busy: -1 (Device or resource busy)
>   [+] L2 installed map1 on ring B (fd 200 reused)
>   [*] link M2 while ring B busy: -1 (Device or resource busy)
>   [*] closed old link L1
>   [-] link M2 after closing L1: Device or resource busy
> 
>   ===== RESULT =====
>   NOT VULNERABLE: closing stale link L1 did not eject ring B;
>   link_create(M2) correctly stayed -EBUSY.
> 
> The added ops->link field does not change the struct_ops map value layout
> here (common at 0, data at 64, size 128, loop_step@0, ring_fd@8), so
> userspace BTF-based setup is unaffected.
> 
> Please feel free to add, for the final commit:
> 
> Tested-by: Tuan Phong <phongforwork06@gmail.com>

Great, thanks for testing!

> -------- reproducer: f10_bpf_link_owner.c (plain text) --------

Want to turn that into a liburing test case? If not, I can do that.

-- 
Jens Axboe
