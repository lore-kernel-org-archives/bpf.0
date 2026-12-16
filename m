Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797393420;
	b=aRFnf/oeJjao4FlQp8Yv7n8Pu+QthloJ6q5t47KQbX1F3S1jaGoxAiLyugkH55cZmIS1
	 c3PF/bBFUvi8HAxsvSiLzHiEAgfNPpj3L2/GFKKEi7kybB0xZbHJSLgeiYq61KWfrtoFU
	 BB6acxrun4GBj61JfN7mru+GnU4ytINLg7jCKvJd1bX82uT3sLJqIgJD1V8YLa72lwd0f
	 75/OIFTGTxHi9PXV9K2Rq9MvWGlSVBo5Z7u5lWXtehweOLW8PIdvdp9ppZxPmtK4PCIhn
	 2jqOyP4EIdcSaElRiyiUKHOd+3sqlVtVJV8LXRE8pXCO0UKVjhHu2/I1GAK580yWdWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797393420;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=9DGJqYXotL9GmGfjcCzskL0W3syMQinlV+3e4BXpOWI=;
	b=wLGImnrPQ8QYOcY4MP6O7TlFIMCZxxVNzdDuaIZ4Fkih262ZDUl3J06sGyQObjE9+8WX
	 S+3RGUfe3KZZYIjvVEEAI7PpIdU31rMYL+w0zkpSDxO0ub5uH2mo5IMOxsSXOOQGSHkSz
	 q3Gn09tuYaNxEaLRgHoZTvps2YpBHHPI1jjOnntxREzfALKslVsJ8cqtshC8O9uubeqS+
	 HnkjfLeR4GVO+0YXDLzhhha2zMV0GkOua+hXDYnpgfjM32B5MbDxVvViFv4398aIBocEl
	 Qf9sY4/YFGMET3lsRZscq4I5Dno1FAgIwxgWPltDIaautw7/Z2I8GL69am9PHt7k1cA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=Vn5F85qF;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39929606A31F
	for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 03:57:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39929606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=Vn5F85qF
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38a3a7cb097so2819236eec.0
        for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 19:57:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797393419; x=1797998219; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9DGJqYXotL9GmGfjcCzskL0W3syMQinlV+3e4BXpOWI=;
        b=Vn5F85qFYuRIxPcr1SAjjbHd5EHbPt4n4IA+fNozT9doJo/tLjFqo+mpJtNbihDvuj
         yp8jBU6pbHUNt1YpFM18S80CZG5T9ZMwTKvcVaArIsCIwruF42QuYhKG1K9Ll+vGar/2
         MwJczsoWOi89mSld4dDQSlknmURQI9TcTP+x7eE8EAPwk932cOkKsI7c/JRF660kunM/
         NU/ZHAD/i1hJ1+HTH2mFyr7E/8zoolYy7CCW+Sg0i4x5xnKBydKR0/TywcdZrwRKmFG9
         fE2tBT3roYg4vyZ8WSP7+FHm1cNizM3oSRV9U+0llW8o8Hx5CeaiiQ7TtjHFAkZGoKyo
         TIQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797393419; x=1797998219;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9DGJqYXotL9GmGfjcCzskL0W3syMQinlV+3e4BXpOWI=;
        b=dy3r1DSFIHOsGYvEjOB51BR58LomGSVaQHbQ3y14Z2OrkvlQBdeeOSwkzB4LBTs3x/
         /aS03O3plfsGc56JuuHjCkLhsQctyXKkEsH1IyneDe/a7vjegCQrYqAsNx1tOmgGX0gT
         RKPxDxfoM/KlnH9rYtY36mmKauDtjOAk+Xu9Inoq9HxkdA8ayUovLQdzjeGebWsbmyBN
         qTJwMnlOsGkD/T9NlMNOhIs/fUAYhgn9lyUgL9Gipq62tPm4zdvWQX9weIdhfmdFTguo
         y7fRdRf6Z8ZLLoQqVwWCm7YhrAkpKSaJINrp218kW6JpzRThbFX62TK7LUnfp7mwTVVg
         g12w==
X-Forwarded-Encrypted: i=1; AL+hErFGIexwr3S+PQ5pDURsKn4LWlR5ZCeZezvW2ytBnUnduZRBCyx2yEm3CvCrb69x6Jh4FL4=@vger.kernel.org
X-Gm-Message-State: AB4q+uH3CTR7X7GHj8NxGWHUjSvXAvl04keUzWfcEvPwrnhZImrXtGy7
	/6QQyk5YeAiWafA4a0yTzwqbVP9pPV1Ey/ya8wwbuMgMQY1bJpcconBPwC11vxNsmpxLGAHTyer
	Txj1K3o0=
X-Gm-Gg: AZFdTZdIWliFmRb0iXYhe/YvOIfx/vEuwPHb5Ms7kcA8grzebVRe4bvz5Lq5Kc8HPRj
	rUc42xpf0jS3RFj98xO5U595tkQvR+whUs++6XiZKPiMBbVDMmizP4uznD1yi7jdvdyz7cS/SHG
	Erj18p1aXglO2IlddhDX8D/9YsTpWLpXttSLFAqepIQzz9CDLKii28uALbbPrDbxIERmbSRtxmy
	UcRM3dAaBxOovsGVyIPv9qioZ9cpLG/FhO6wQER3zbrdAc9QdMi2/r4Fp+4VGeDWd6VdEPW7HnC
	VlkAn0i4W4br7nP2QRlUaTmoGLA+EYw+umVMjPGnZ3Yfeuyhz0wiIufAjvypgGxdsZeVrQT4cBI
	2rLHvpNlkTxdkl/y8PvAaHWl/ilHEFKlD6ID6g+fAmlP5iPwGRtslQEL+Bsvg8DmQ5V6/p9AwFU
	LkIFj+XuBzN6pUbZ9h8qN14sjH8kxVb73qNwAA2emp4dv5Vy6TaeU4h6FebrEgnsoNkfyuMxiZb
	jspN5u7SAvSYCGLgfabl5XWahQgGuPxObbaqWEP0KghatBF0uqiS/8fdzJVgYDobqbs1gCB5SFy
	knFhSo5q0LM3GgL4DEV3xe/4xNli6ePAmzNrtn47lTvkmgFGGcCvv3m1vFAmCOBk2OFoNETcPLv
	jVzs69iQuvIYFVauGtc8bwMJ8Gim2ws55FB7GlElN7/vpUWg90NWHmDl7sFVxjBp+iiBU1g==
X-Received: by 2002:a05:7022:282:10b0:1b6:aa23:a37c with SMTP id a92af1059eb24-1b852b056e4mr1702767c88.3.1797393419189;
        Tue, 15 Dec 2026 19:56:59 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841f8cb3sm8017152c88.15.2026.12.15.19.56.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 19:56:58 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Pavel Begunkov <asml.silence@gmail.com>, 
 Pavee Zheng <pavee.zheng@gmail.com>
Cc: io-uring@vger.kernel.org, bpf@vger.kernel.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261216-patch-fix-vfs2-iouring-bpf-ops-unreg-v2-1-13ef7153bbec@gmail.com>
References: <20261216-patch-fix-vfs2-iouring-bpf-ops-unreg-v2-1-13ef7153bbec@gmail.com>
Subject: Re: [PATCH v2] io_uring/bpf-ops: serialize bpf_io_unreg() with
 ring teardown
Message-Id: <179739341829.284843.14721890123179309056.b4-ty@b4>
Date: Tue, 15 Dec 2026 20:56:58 -0700
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.15.2

On Wed, 16 Dec 2026 11:35:51 +0800, Pavee Zheng wrote:
> On !PREEMPT_RT, bpf_io_unreg() can race with io_ring_ctx_free() and hit
> a use-after-free on ctx->uring_lock during mutex_unlock().
> 
> A mutex must remain allocated until mutex_unlock() returns.
> bpf_io_unreg() holds no reference on the ring and relies on
> io_unregister_bpf_ops() to serialize against teardown, unlocking
> ctx->uring_lock while still holding io_bpf_ctrl_mutex. However,
> io_unregister_bpf_ops() first takes ctx->uring_lock without
> io_bpf_ctrl_mutex and returns early when ctx->bpf_ops is NULL. If
> io_unregister_bpf_ops() contends on ctx->uring_lock while bpf_io_unreg()
> holds it, it can acquire the lock as soon as __mutex_unlock_slowpath()
> clears lock->owner, observe the cleared ctx->bpf_ops, skip
> io_bpf_ctrl_mutex, and free ctx before __mutex_unlock_slowpath()
> acquires lock->wait_lock:
> 
> [...]

Applied to io_uring-7.4, thanks!

[1/1] io_uring/bpf-ops: serialize bpf_io_unreg() with ring teardown
      commit: 639dff83d8375d57a5cb0b1fd462101638433da3

Best regards,
-- 
Jens Axboe



