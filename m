Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797110189;
	b=bVsgznziP1MCTmGxlW0bBMTxxRof8Z7dwFYeR808A/X+ryddQ/h4anWyZdhz9welsJMb
	 BPZY9nwBz6dRFOjO8HiD4h2NbeMqKsBTekMpFfRPUy1X9jfysz545gtnXkRpK3HfCsqn1
	 uu+p+Udda6HS6DdqbAKf1vEgKQxqUzfCzdHb5pVw5W41/t6fX/sRmQnQN6Y4mjCmOaShy
	 hImQcAM2WReBH3KeobyQWN44NAvNXMNCAvx5tywtqq1hFAs00pTMD4+rXT+UTl/lXIZ16
	 uAbuwnSL6uvf2pUhywozOEW05caSUidEGkTmFDHNce6ULqzeTy7Y0uas4LQxxM1cJHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797110189;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Ta723WMg3acZY6zoj5i0gLyHIMRTIuBz38BA3DSy1ak=;
	b=Nrm0B2AUHvy4NwKAHGfvzw+Oc060nhxCaEwfNDSGym7qvbiO+LAGivpF+0e/PRy4i+Rf
	 w3GlBCW9d59OHrjT122FnIR46gAebB6Cs3hJr4dD2PCuoqVtJPYbpbf61MiR7rKAIKB1a
	 +sLF0cJQR0HmGYVnFNr4UrqfNGy4J2Oj+xfh8GIlfJbtU/jHA5wfbzV91/DE286CfzL5E
	 4lJ08Z2AV6Bfc3DIIh5hrUl0kfl4rg2ns+difm59mlSeTh+oG8wLz77wFjPV0LqWLToZD
	 1NyZd5ucykRuoeqPPyH1pL68nP83GOB1ovKKbpBW3Kl65NlFi0JZeSDcZJPkaLFvNRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=gfADSAtw;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA8D8606A31D
	for <bpf@vger.kernel.org>; Sat, 12 Dec 2026 21:16:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA8D8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=gfADSAtw
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-389b2887035so2206411eec.1
        for <bpf@vger.kernel.org>; Sat, 12 Dec 2026 13:16:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797110187; x=1797714987; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ta723WMg3acZY6zoj5i0gLyHIMRTIuBz38BA3DSy1ak=;
        b=gfADSAtwkXxOKvthtqQFmBRBYROxE1lLUa5AutgKGawf8p6GInHOOGj3RAgnrooGHc
         QRJ2XYhlNz0yWoGeI7d0Lh+dJW+WHmqpLA3uwRyIfDHCikteSTWK1q6ao9c44j3X7jiP
         y5utrdt5Uj260T+2AC0Yp956F+AveAjCgAjJWYoBH+Lr6gL0MQiXCM0VskCHZsWXQIAm
         xp2ME+9zuGgkUQlsQ2K3zfRjEfRCi7EE/xC3aB+XYQByXSlPrMI51BbIEyanL2GcTkTc
         iHca5y6Bw4bQvuJNnqZULoS+UtzX0CwzQx9sV1u4rBrwwwvYnCfYbuXKK+WoIarOkrgg
         sU/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797110187; x=1797714987;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ta723WMg3acZY6zoj5i0gLyHIMRTIuBz38BA3DSy1ak=;
        b=LH+7mWfOE/V7xJl28mweDxohfcSnQgO6R0rgi2kgaN2c7NxS+LqjlCmACtC8Nd2BGN
         UwNPSdHm06EIXFOlQGsacTxu+hYxeoXcw7ZZsrahZohIEw2MLv8GlizQv40sDVLVzo/u
         Kb5Hynv5umCu3f3YEJyRRlm3DwbdeeTVSD3ltn/oHNio6ZwvEDQIKYTOBcArPmnFrUBP
         OjndjrfXjZD6SPG87j+R7bUXvykELe04uNQvZ3IX+Z+3FJxCmsFVawOO17j7ij+UqLq7
         B/6hqxZzKToOxySLTHjsuivr8KaBSyyR7mREuCzB7qIRWS99nzKIBCb+9CfJ2RqfUMhk
         wSuA==
X-Forwarded-Encrypted: i=1; AL+hErEEDjnGvfrB+Cvh/FIGRR+Dc9ZkVoOpOJMr2/ZD+6iZ/G24pMhGHh9dg9BZ2EIitQHzlNo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHL8L/iJEGVL2W9POyXjyGe70Y/6jjdQIr2EJY+eAmKOeGTwikb
	yeNU5REn1lnOKf9jQKx/jF8eaQX3BABvFYG3m0xUz+bGUe0hoihbMLVzaAkYIa4mFr0xXX0lSZd
	XIgEPNck=
X-Gm-Gg: AZFdTZczkWhy0UxaCKuS0M9kn1F0TFpYRcDpyIZ+3gR+qLJ4xvcsJbmw6RwdRyRfhXb
	DpTo4WoPPj9vxGHwPOxg0e/zMiSyHlHvBocJRbqg9wWgvycnVYyF4Mcsgx3ZEfIWgkBx4MXOp65
	gqRD0n9olBZ/0K687pD3W7ypI4YGyWW/tHJ7kkYKRvZGeN37OB1zG02jDgmH27C+gIqCfoqns4j
	1WPPScVnB1IxsclV+cizt6xbOL4hTzjIbfXLFlmUsjBV/GWu7Z71Hn+/KqV7P3pNDVtyzr1oMKU
	Imes40ewPNK3gCtG8B2+SNZN9az9pwTHIu+QIbIm/yD7+ZHzs+gOxEHPPcxcHbZ+eVOPfstcfIk
	qgwqdwUdbhO+X16YntLepl8lSBAkBaXJdBSritOMfAoYh1hMeX6D40XIyN2qagrWeW4/HYmTL8U
	kxLETn0SaVRsb+iYeRhPULj0sLDrBS4rhoCeQVyZzswZ3p/6Gv6SnzN90jQiNEhnFjIQ0jo5RQx
	sHpEGXWw6Rx4KuVSIUJ7+4inU502s1bFRV4emhnnwmANZl9dh6ELMamHedEF2jcjBxnFbavrhO3
	UJgEG8U9btZlSjZTSUFmMoi7jvUNCtpcJrWza3TpWSObWwkZNBRhYXrgPT1FZ0mXVezyMySs2cC
	A0D15+EDa62XjDY7lhbm91f87RpD0eclD55UcZKDbWG88NkKF
X-Received: by 2002:a05:7300:231c:b0:385:3595:5e87 with SMTP id 5a478bee46e88-389fc944554mr1916264eec.16.1797110186929;
        Sat, 12 Dec 2026 13:16:26 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76aad68sm10473241eec.12.2026.12.12.13.16.25
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 12 Dec 2026 13:16:26 -0800 (PST)
Message-ID: <8b826c08-a30b-40aa-983c-4acbd9ff61b0@kernel.dk>
Date: Sat, 12 Dec 2026 14:16:25 -0700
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
To: pavee.zheng@gmail.com, Pavel Begunkov <asml.silence@gmail.com>
Cc: io-uring@vger.kernel.org, bpf@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261212-patch-fix-vfs2-iouring-bpf-ops-unreg-v1-1-d73c186f46b0@gmail.com>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <20261212-patch-fix-vfs2-iouring-bpf-ops-unreg-v1-1-d73c186f46b0@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/12/26 8:04 AM, Pavee Zheng via B4 Relay wrote:
> From: Pavee Zheng <pavee.zheng@gmail.com>
> 
> On !PREEMPT_RT, bpf_io_unreg() can race with io_ring_ctx_free() and hit
> a use-after-free on ctx->uring_lock during mutex_unlock().
> 
> A mutex must stay allocated until mutex_unlock() has returned.
> bpf_io_unreg() holds no reference on the ring and relies on
> io_unregister_bpf_ops() to serialize against teardown, unlocking
> ctx->uring_lock while still holding io_bpf_ctrl_mutex.  However,
> io_unregister_bpf_ops() first takes ctx->uring_lock without
> io_bpf_ctrl_mutex and returns early when ctx->bpf_ops is NULL.  If
> io_unregister_bpf_ops() contends on ctx->uring_lock while bpf_io_unreg()
> holds it, it can acquire the lock as soon as __mutex_unlock_slowpath()
> clears lock->owner, observe the cleared ctx->bpf_ops, skip
> io_bpf_ctrl_mutex, and free ctx before __mutex_unlock_slowpath()
> acquires lock->wait_lock:
> 
>     bpf_io_unreg()                    io_ring_ctx_free()
>     ==============                    ==================
>     mutex_lock(io_bpf_ctrl_mutex)
>     mutex_lock(ctx->uring_lock)
>     io_eject_bpf(ctx)
>                                       io_unregister_bpf_ops(ctx)
>                                         mutex_lock(ctx->uring_lock)
>                                           lock wait_lock
>                                           set MUTEX_FLAG_WAITERS
>     mutex_unlock(ctx->uring_lock)
>       clear owner
>                                           __mutex_trylock() succeeds
>                                           unlock wait_lock
>                                         ctx->bpf_ops is NULL -> return
>                                       ...
>                                       kfree(ctx)
>       lock wait_lock  <-- UAF

I don't like this patch very much, how about something like the below
instead?


diff --git i/io_uring/bpf-ops.c w/io_uring/bpf-ops.c
index 419a515a3a0d..81be4fee3b6d 100644
--- i/io_uring/bpf-ops.c
+++ w/io_uring/bpf-ops.c
@@ -197,7 +197,7 @@ static int io_install_bpf(struct io_ring_ctx *ctx, struct io_uring_bpf_ops *ops,
 
 	ops->priv = ctx;
 	ops->link = link;
-	ctx->bpf_ops = ops;
+	WRITE_ONCE(ctx->bpf_ops, ops);
 	ctx->loop_step = ops->loop_step;
 	return 0;
 }
@@ -227,15 +227,19 @@ static void io_eject_bpf(struct io_ring_ctx *ctx)
 {
 	struct io_uring_bpf_ops *ops = ctx->bpf_ops;
 
+	lockdep_assert_held(&io_bpf_ctrl_mutex);
+
 	if (WARN_ON_ONCE(!ops))
 		return;
 	if (WARN_ON_ONCE(ops->priv != ctx))
 		return;
 
+	scoped_guard(mutex, &ctx->uring_lock)
+		ctx->loop_step = NULL;
+
 	ops->priv = NULL;
 	ops->link = NULL;
-	ctx->bpf_ops = NULL;
-	ctx->loop_step = NULL;
+	WRITE_ONCE(ctx->bpf_ops, NULL);
 }
 
 static void bpf_io_unreg(void *kdata, struct bpf_link *link)
@@ -248,7 +252,6 @@ static void bpf_io_unreg(void *kdata, struct bpf_link *link)
 		return;
 	ctx = ops->priv;
 	if (ctx) {
-		guard(mutex)(&ctx->uring_lock);
 		if (WARN_ON_ONCE(ctx->bpf_ops != ops))
 			return;
 
@@ -259,17 +262,14 @@ static void bpf_io_unreg(void *kdata, struct bpf_link *link)
 void io_unregister_bpf_ops(struct io_ring_ctx *ctx)
 {
 	/*
-	 * ->bpf_ops is write protected by io_bpf_ctrl_mutex and uring_lock,
-	 * and read protected by either. Try to avoid taking the global lock
-	 * for rings that never had any bpf installed.
+	 * Avoid taking the global lock for rings that have no bpf installed.
+	 * If ->bpf_ops is clear, then it was either never set, or
+	 * bpf_io_unreg() is done with the ring, see io_eject_bpf().
 	 */
-	scoped_guard(mutex, &ctx->uring_lock) {
-		if (!ctx->bpf_ops)
-			return;
-	}
+	if (!READ_ONCE(ctx->bpf_ops))
+		return;
 
 	guard(mutex)(&io_bpf_ctrl_mutex);
-	guard(mutex)(&ctx->uring_lock);
 	if (ctx->bpf_ops)
 		io_eject_bpf(ctx);
 }

-- 
Jens Axboe
