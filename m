Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796814496;
	b=cCUg6ViW6umawgJmrM19mA/gWgvL6LqD83azgKWsHtEFUsMEcfU3Ka4Bexpfls7/Mu93
	 qFP5chMra4Ay4kMCcaDLxYAxKa2tRWmSOTkgvfzezg9xzrie1T0DkCBqkRloieL2xuA/f
	 eOSvx4bT4E4rxSik90+4z72/jU/Kz+/s7IcezB/wFh5U7vkYv//qOSr/PFsmKHfBtZk12
	 XCFBmIH+yLS7+LIVVFbTvmCTOpH5KK+SeAeqSQKHZM/xo1m1GKKvnxDKF3rU3qK+rQ47j
	 Uum2Nn+9oCldgU5jEeViSXBAXaxFDrV2dcDdDgIEnQEql6eoAEijiEgD3gIQ3eRoajw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796814496;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=rcyzkPGwLbcrLOEkyv/Zjx/tXx+iI2hQtHT7kXDPPJg=;
	b=NGcjKjjx58sTfDl2BA0+t9ZYGqjAhgGIsX9dOdLb24fXC77aMqzUZKr43lT6rJeBz4yK
	 euBohK9so4PyrPTL/8F2mKSuowAPx6kiHEBVTA8kyc3HTcZid1VqTPJ/j0CHrWJVRu8Ca
	 QV+kvxWw8XWlsTqlyeaFLUtB/P9t1vGAyLK7gFPP01KOLrPzZ3aLQ90C6etITemIGg1K4
	 EiXO5izd0+OUHCMoP8s5AsNKpwO7h4oleaWKF2eOBGHbollxehNlyCMLksmaR3vhaYSVa
	 EB6UGmnC+CFdQZJqg8gaHDDBPXAHVeH/8SKOAtclEM+pl+yLGpePLiiSUFMv988oAug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y9p7gxlu;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31D81606A32D
	for <bpf@vger.kernel.org>; Wed,  9 Dec 2026 11:08:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31D81606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y9p7gxlu
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bb6886d30aso6900285e9.3
        for <bpf@vger.kernel.org>; Wed, 09 Dec 2026 03:08:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796814495; x=1797419295; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rcyzkPGwLbcrLOEkyv/Zjx/tXx+iI2hQtHT7kXDPPJg=;
        b=y9p7gxluYYMvV6sCyuhPY6XaRd9ZTAYnctySdinGOtrExGhrXwKenPcuaNgTeq0ls+
         AgZaWz6ww14RSakWE44jPpkK+NpfO0iSpXqMP1IJ1skPkEpLquVXgvjFuK7QnlmoSSH3
         4rMHAcIrAXgF9RvpVI7X4M3+ZM2Fw+WkQRDx29kFI31fN3d3Zm6XlDIN0KDGNvCKhGVI
         LT5Px7tfUBID42/IUD87hj2L0dQr3QZZRbZb4mFQag9J71BVlxdIxXTCqzk9/2iGfJ78
         FnVbXCjqLt9E2zJbzPaWhkyBkYm4pKcxdWeqfCuWFPzI4FC5br8H8KrokTj5G/e6MJ7u
         ycKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796814495; x=1797419295;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rcyzkPGwLbcrLOEkyv/Zjx/tXx+iI2hQtHT7kXDPPJg=;
        b=Bkl/0+D1sKRtxzUHupaJbuQhqH5AAFJUjV1Uouqu7mzSed0JVVKCnGiBNNW9+FmfHW
         WTYpBvFCuOrR/bSX2D4Q4+G/YtlfPXDfRWOKOlzwQm12H3cuwNdonG5M8xttOWIVJK8a
         +1Jdph58ISJG65Za1zsvWScAfFxZdlgNdVssHPKzFzOQkGOILJMX6YQVeaByaoPZf+yy
         q8IJ00RyJpunz1Yjcty/D4Ht+2YKdG4dFsvFotKTbEWEZLVIvpjUirwTEMJNhV3owfVD
         NGJ6sgC9zBqB383+klCUqALBn4OXfd7HsES4wZHBMEcmSp7tYdktRCR6pWK4NRKVrQwD
         GsaQ==
X-Gm-Message-State: APuU4Z+qc+MwGRyRYPabTrrLmziJNMsQtAgZ2dsWBJFUHMHhUMV6GuVt
	1Rx/ZALyUGW/OMcFJzabx6pa8h1LNb5pAijAq/mwSOlO43LBHIpXUo6M
X-Gm-Gg: AZFdTZfm3HEOzWnbMAUQ/AoUdpWo7wmqVwCX1AErvqxI9pSBtdvChb+HSqbqTplHUEI
	rG0+AF2oLcWtCoAqQmHxZ+sC0Mi1LR0G+iMy8mpchYemaY/gjLsWtoWEqlKKgLjK/8gzc93C2Vr
	wW3myZhRin+fjIfxBL+VOaeLQ6DFL4KYKcEmMK0d1aJRGv2K++NBQZzfgZ0byhh0zFBG6XZeR/2
	p3dlVspAJ5CS83pE+gzGWaq3TFrUQWmzgkknj2c0VC5SusWsN0ARqclNksDVb/q9B9UDLOsKm/n
	CCPhpj9lB00y4c245ZvemRrZofb+993BsPi3ZwtvWXcg6RVIJI9u4cpfEpzxlPM2zzRpgJMTrbn
	YR5jqDCUCsagAnjnUnp3r08L2nWsw/YXcKlKKMYT9wYybymjyTDQ5rlZu9n5tN6qui1vIL3n/2+
	UE0jQQHV8RPinMv59jSltamSDNDvZoQZnzmHMn8OlUqtiVhszaoxMbFN3YL5g3mldYyy630wMKa
	8wIIlZVk3eKxAFY6No6nxuC0emUt0ez9Ky5Gsx0SHgVUzsoVkoDaVFH6WWbJYbKGqh/R4T6OULg
	yUKVxBjt5TCPtl0Ws+MiCdXJzk78F6L1upg+
X-Received: by 2002:a05:600c:314a:b0:4a1:e00b:a10b with SMTP id 5b1f17b1804b1-4bc0ed14c47mr43368245e9.7.1796814494485;
        Wed, 09 Dec 2026 03:08:14 -0800 (PST)
Received: from mail.gmail.com ([2a04:ee41:4:b2de:1ac0:4dff:fe0f:3782])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e027be5b8bsm5658629f8f.9.2026.12.09.03.08.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 03:08:14 -0800 (PST)
Date: Wed, 9 Dec 2026 11:20:04 +0000
From: Anton Protopopov <a.s.protopopov@gmail.com>
To: Martynas Pumputis <martynas@pumputis.org>
Cc: bpf@vger.kernel.org, ast@kernel.org, daniel@iogearbox.net,
	andrii@kernel.org, martin.lau@linux.dev, eddyz87@gmail.com,
	song@kernel.org, yonghong.song@linux.dev, john.fastabend@gmail.com,
	memxor@gmail.com, jolsa@kernel.org
Subject: Re: [PATCH bpf-next 3/4] bpf: Add open-coded iterator over BPF progs
Message-ID: <axk5ZFRlLZGyX9UH@mail.gmail.com>
References: <20261209103133.599935-1-martynas@pumputis.org>
 <20261209103133.599935-4-martynas@pumputis.org>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261209103133.599935-4-martynas@pumputis.org>

On 26/12/09 11:31AM, Martynas Pumputis wrote:
> Add bpf_iter_bpf_prog_{new,next,destroy}(), which walk the program IDR
> like the bpf_prog seq iterator. next() returns a trusted
> struct bpf_prog * and holds a reference on it until the next call or
> destroy(), so the caller can e.g. call bpf_sys_bpf() to attach fentry to
> one of its functions.
> 
> new() requires CAP_SYS_ADMIN, like BPF_PROG_GET_NEXT_ID, and fails with
> -EPERM in async callbacks, where current is not the task that scheduled
> them.
> 
> The walk takes prog_idr_lock with BH disabled, which is unsafe in NMI,
> so the kfuncs are registered for syscall programs only. KF_SLEEPABLE
> keeps them out of regions a program opens with bpf_local_irq_save() or
> bpf_preempt_disable(), and out of bpf_timer callbacks.
> 
> Signed-off-by: Martynas Pumputis <martynas@pumputis.org>
> ---
>  kernel/bpf/prog_iter.c | 94 +++++++++++++++++++++++++++++++++++++++++-
>  1 file changed, 93 insertions(+), 1 deletion(-)
> 
> diff --git a/kernel/bpf/prog_iter.c b/kernel/bpf/prog_iter.c
> index 85d8fcb56fb7..0ee8da60b0fb 100644
> --- a/kernel/bpf/prog_iter.c
> +++ b/kernel/bpf/prog_iter.c
> @@ -1,6 +1,8 @@
>  // SPDX-License-Identifier: GPL-2.0-only
>  /* Copyright (c) 2020 Facebook */
>  #include <linux/bpf.h>
> +#include <linux/btf.h>
> +#include <linux/capability.h>
>  #include <linux/fs.h>
>  #include <linux/filter.h>
>  #include <linux/kernel.h>
> @@ -97,10 +99,100 @@ static struct bpf_iter_reg bpf_prog_reg_info = {
>  	.seq_info		= &bpf_prog_seq_info,
>  };
>  
> +struct bpf_iter_bpf_prog {
> +	__u64 __opaque[2];
> +} __aligned(8);
> +
> +struct bpf_iter_bpf_prog_kern {
> +	struct bpf_prog *prog;
> +	u32 id;
> +	bool done;
> +} __aligned(8);
> +
> +__bpf_kfunc_start_defs();
> +
> +/**
> + * bpf_iter_bpf_prog_new() - Initialize an iterator over all loaded BPF programs
> + * @it: The new bpf_iter_bpf_prog to be created
> + *
> + * Programs are returned in ID order. Each one is held by a reference until
> + * the next call or bpf_iter_bpf_prog_destroy(), so the caller can sleep,
> + * for example in bpf_sys_bpf(), while it looks at one.
> + *
> + * Return: 0 on success, -EPERM if the caller lacks CAP_SYS_ADMIN or runs in
> + * an async callback. On failure, the walk is empty.
> + */
> +__bpf_kfunc int bpf_iter_bpf_prog_new(struct bpf_iter_bpf_prog *it)
> +{
> +	struct bpf_iter_bpf_prog_kern *kit = (void *)it;
> +
> +	BUILD_BUG_ON(sizeof(*kit) > sizeof(*it));
> +	BUILD_BUG_ON(__alignof__(*kit) != __alignof__(*it));
> +
> +	kit->prog = NULL;
> +	kit->id = 0;
> +	kit->done = bpf_in_async_cb() || !capable(CAP_SYS_ADMIN);
> +	return kit->done ? -EPERM : 0;
> +}
> +
> +__bpf_kfunc struct bpf_prog *bpf_iter_bpf_prog_next(struct bpf_iter_bpf_prog *it)
> +{
> +	struct bpf_iter_bpf_prog_kern *kit = (void *)it;
> +
> +	if (kit->prog) {
> +		bpf_prog_put(kit->prog);
> +		kit->prog = NULL;
> +	}
> +	if (kit->done)
> +		return NULL;
> +
> +	kit->prog = bpf_prog_get_curr_or_next(&kit->id);
> +	if (!kit->prog) {
> +		kit->done = true;
> +		return NULL;
> +	}
> +	kit->id++;
> +	return kit->prog;
> +}
> +
> +__bpf_kfunc void bpf_iter_bpf_prog_destroy(struct bpf_iter_bpf_prog *it)
> +{
> +	struct bpf_iter_bpf_prog_kern *kit = (void *)it;
> +
> +	if (kit->prog)
> +		bpf_prog_put(kit->prog);
> +	kit->prog = NULL;
> +	kit->done = true;
> +}
> +
> +__bpf_kfunc_end_defs();
> +
> +/*
> + * The IDR walk takes a BH-disabling spinlock, so these are for syscall
> + * programs only, which run in process context. KF_SLEEPABLE keeps them out
> + * of IRQ-, preempt- or BH-disabled regions and bpf_timer callbacks.
> + * bpf_iter_bpf_prog_new() refuses all async callbacks, since current there
> + * is not the task that scheduled them.
> + */
> +BTF_KFUNCS_START(bpf_prog_iter_kfunc_ids)
> +BTF_ID_FLAGS(func, bpf_iter_bpf_prog_new, KF_ITER_NEW | KF_SLEEPABLE)
> +BTF_ID_FLAGS(func, bpf_iter_bpf_prog_next, KF_ITER_NEXT | KF_RET_NULL | KF_SLEEPABLE)
> +BTF_ID_FLAGS(func, bpf_iter_bpf_prog_destroy, KF_ITER_DESTROY | KF_SLEEPABLE)
> +BTF_KFUNCS_END(bpf_prog_iter_kfunc_ids)
> +
> +static const struct btf_kfunc_id_set bpf_prog_iter_kfunc_set = {
> +	.owner	= THIS_MODULE,
> +	.set	= &bpf_prog_iter_kfunc_ids,
> +};
> +
>  static int __init bpf_prog_iter_init(void)
>  {
> +	int err;
> +
>  	bpf_prog_reg_info.ctx_arg_info[0].btf_id = *btf_bpf_prog_id;
> -	return bpf_iter_reg_target(&bpf_prog_reg_info);
> +	err = bpf_iter_reg_target(&bpf_prog_reg_info);
> +	return err ?: register_btf_kfunc_id_set(BPF_PROG_TYPE_SYSCALL,
> +						&bpf_prog_iter_kfunc_set);
>  }
>  
>  late_initcall(bpf_prog_iter_init);
> -- 
> 2.43.0
> 

Reviewed-by: Anton Protopopov <a.s.protopopov@gmail.com>
