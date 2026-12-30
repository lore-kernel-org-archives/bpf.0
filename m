Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798646664;
	b=vUsfnryPk3aSrZFP45LNlltxpu/fXfdL4pZI5sbwrhdfwy7+nDNs6l2d8A4y+2ja6wOP
	 BkmJVXhZNxOOqOKM3GMnFyCsxBKEBC5VKo7FNcdL1VO4giJCqnj9d8Fyb54Peij8wvQpf
	 57N2IRgswHXOsq2atIUXRdX6uVY2UhqICiFMqCQenruLWKrHjPquWeQqGhssVSmPewvn/
	 IG0XItBbbcm07G7vaF8SzK9Mi9iZtgoxP26uN7WOknlx+jL4VJrfoITU9EX3gGE+ZQDFA
	 bSVDYUs4GxNovKz8nA4DqJeTbR80XAbMB2db6yjOMOqGTdO9gKvnhXmbyUn3XKVMu0A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798646664;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=g4Lke0cdvudxOpzhfy4NtZ90zSQ3Be1DPaBrjVYQHeg=;
	b=DVNTNOCdM7lM63kA2C8KdSb2lRepZFopzsevqo9QD8uDHwH1L1kjeW3j6kuzAvfURmcQ
	 cm6cChPXDPWR1k00piKCASW4G91LbrBYjDwHE4Mo2ClNTgbKkfyIjQ8UPFipqZz3Ll0CG
	 oK5lvV3xw8zoegfOL7MiC07hRCsaqq43GBUYslLPaPw7kQi3s4Py9YRwdjbJLD/NJeqy2
	 /o1HDncKOvTvIBisO73O/M2n2TEtz7y/xWN46Gtl4nezOWwhZ0Hh1TClEfovkRkvAoly9
	 NXFKFdUz7jJM5jEsQZ/4/DbT1GreO7lb9FaxZ6KDOXUTLOJ8IogmRwDKXg2QGo20q/Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FfMivmbl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.178
Received: from mail-oi1-f178.google.com (mail-oi1-f178.google.com [209.85.167.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8083606A683
	for <bpf@vger.kernel.org>; Wed, 30 Dec 2026 16:04:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8083606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FfMivmbl
Received: by mail-oi1-f178.google.com with SMTP id 5614622812f47-4ab8cb2a6e4so4380557b6e.0
        for <bpf@vger.kernel.org>; Wed, 30 Dec 2026 08:04:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798646662; cv=none;
        d=google.com; s=arc-20260327;
        b=noXkVx/XrdsldzF/NVIWnOJGuR7EeGMZXh7eYs4JCKiahkRPGp3WI54489AOQ+JNGY
         Qn6AA/JPW0XhbBXIRIWC+ACTqsyTUZXUMh5FYIlkeIFXolqtZVUSnPoKMMDPJcZ7Rf38
         ebqjiJVwAZDBrFCKrpqOxHy98c0gLwO8OxSQHVQqpsCM2+bY4/6lI3jzPNcJRTcIkDIK
         LrjAXyE1xpsjlsXieiXOAAK7CyvHik2h6WQXdDS5YUXXO47d9AiA9xyMekyXbaDwzVES
         gNgOPpFgBbgJi5iGUOV5YJfJjY2TR/VIb/p6QUe/97LCJC2rWzH4cPBmF4L6YTlfIDo6
         WIhg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=g4Lke0cdvudxOpzhfy4NtZ90zSQ3Be1DPaBrjVYQHeg=;
        fh=OxB+eZhxW2Me9c7UFje+A+5IzO7msApLOPWqYTmW4cY=;
        b=Eu9TaDGZzs0EqHe12n21aXnAtwNpIPhOyZGVL6ob24Urv1oYjbB+CxXpBf8afA4iOb
         +cF87E9A2mqJnkZNfgMdRoAwUD8ii8zqsPLOozm3vfmEDitv+HF5RENgq8PIuTXnkKdo
         jjOe4ZsF+T8GZiN1KSJISr+JgAf8erhOJHnx/+C+dClrarlMoNgGkR6iWhFjBGN520Tx
         9mc969G4qHKOLSWLrJn9rANaa+X6ZOBIK4t0l+9A0ERlvm2KHTq8f2KYEswESWapC+49
         NMwRWSw4iKpoZ8LdW/nrzkGsOJGTZNtgs8awgFCjVhvuGZb+xuUWrBjC8wfo+fQOSWBU
         UfSw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798646662; x=1799251462; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=g4Lke0cdvudxOpzhfy4NtZ90zSQ3Be1DPaBrjVYQHeg=;
        b=FfMivmbluWYncIyHXoZxhvOxftClVfQ4m9RZujzYWYQKzCotii0cALLongMlXZcZal
         robEReFlnFK1izpajeIcp+fPaecZP9kw+wu+AY+bj4K7NRzmz28rQ2R5hH3toEPu8jRY
         ir4MXPnNZbpdKzwg04zqg+3v0Biq82EZUR1KdqQNGWrDtgNacL1S2t3JkClo2wOSJBUm
         3mowfwlLogmB+w4kt1UjTmTYTS/K97y+e5p9+LkzenToqjzeAB+w7kTyW9SIw4VvlBG7
         z7+qevXBnvl2+ow3b7pSjtqfMopLm1xO1mbWidfY9PSUHGyF7JCdF2oockjzoUVBgz26
         SIdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798646662; x=1799251462;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=g4Lke0cdvudxOpzhfy4NtZ90zSQ3Be1DPaBrjVYQHeg=;
        b=X4W4gUA4OWsEQh0FTDrlsuh7ojAaVIeWFfPrMbplqUOoS3vG/ASTo1sxigbchypqLZ
         Cruh4PwENCqJWMG0UK4EKYIwyL4SW7Rz5fHd0/h5XOtAvA7hFmojq7EbzTsv1Vc0KyfL
         hXf8w50frnMlZk5PZ9ggzHSH/pe/JxMt8kgExVTK0GLzqaS8anI/Pf2OEGdJVSQZwq4U
         8PLuG54+43uOAdqST3ppaOQp9oxb0yDeGh0taCYu1XtO0kgaxYcLmJ9ib0cPt3nkGPcW
         gWFIX2fGtPS2CYrnAPO0xPjl19tUA2oEnYMoM1Ou0vrIIlYP9ht1SJJzzWPe0yQA+YJw
         9A5g==
X-Forwarded-Encrypted: i=1; AL+hErFtcQxp7tL4cPcZlOKLLxi7O10MFLaNwQBkNBkT3Qqxo7Pem53YHqE1JXr/rW9W1Ams3Jg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHxX8gpwHxEVtTpLJ/uyo23gr41rdVssPruZ2m4Zj6MNLdzT9Sg
	d06q7BDjnRTQRM1ANaHbqPJOCFJ9uagf+AYMaT7+ozUzaKc4Qh59HFTBdavTxEIFLan8NkGHXL4
	xU+xFfHyKxmUG08Ii6Vm8+wxF6VmRzHA=
X-Gm-Gg: AZFdTZfoEB9grSEYobAYxT1G8WAxhf4Euj83XJMvV09DOCc3nSJFUn2ZW7+VPe2SFFa
	6zAe8Nt4BxB078GeSJfTBw/CcNgfNTyhFaYy9gP+6e2mACUaskghypJd5Ls7irdkcX9NaOD4Zof
	j5bN4yW3rlrJ6P2Og3APMd3/NUppyc6IspujRm7e06iRuVgoM0UAFMc009aYbNwN9pS9/z83V0Y
	l4rYE85M2xs54VR3L4B2K/ZQI4DSiyjhDuHPl2RoeOQq6K3dkqCEeWLGPVYx8BHf04QpQ5S1H6G
	NBPIBfmOXgeW/EYPHcRbjJ2Fc+BenBtclIceKU0nNp8dRX+kqiK24YPGsT+KVom4zKTToyveVVx
	aOAj3fMIAgAMZjqotAzb770BCO39w/8ibgdJ487tPWGBCvFvr0B0zmxR06HMc6nxIwupVYx/MQ6
	gCZkOlxy/1TOUj
X-Received: by 2002:a05:6808:c236:b0:581:4c78:2927 with SMTP id
 5614622812f47-5899cabccb5mr21861368b6e.36.1798646662659; Wed, 30 Dec 2026
 08:04:22 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261230135934.77825-1-moha.bekh.pro@gmail.com> <7b5e2131c34913eaa8916f0179a38dd6018831b2270a8531b009aa0aceac0fa3@mail.kernel.org>
In-Reply-To: <7b5e2131c34913eaa8916f0179a38dd6018831b2270a8531b009aa0aceac0fa3@mail.kernel.org>
From: Mohamed Bekheira <moha.bekh.pro@gmail.com>
Date: Wed, 30 Dec 2026 17:04:10 +0100
X-Gm-Features: Aa3M54oj_gG1LHDw5ylbeUIaHcS_efI9NWe3rAuwIYWMD8KcSz_LU3lKFmCwTxg
Message-ID: <CA+TGQ+obgV8ez2MXT6J_mHMc=vyfz8zb_xGP+TN2d-k8mE1ZkQ@mail.gmail.com>
Subject: Re: [PATCH v3] cgroup: queue css release work from irq_work
To: bot+bpf-ci@kernel.org
Cc: tj@kernel.org, hannes@cmpxchg.org, mkoutny@suse.com, 
	roman.gushchin@linux.dev, mhocko@kernel.org, shakeel.butt@linux.dev, 
	akpm@linux-foundation.org, muchun.song@linux.dev, vbabka@kernel.org, 
	harry@kernel.org, hao.li@linux.dev, ast@kernel.org, cgroups@vger.kernel.org, 
	linux-mm@kvack.org, bpf@vger.kernel.org, sched-ext@lists.linux.dev, 
	linux-kernel@vger.kernel.org, andrii@kernel.org, daniel@iogearbox.net, 
	martin.lau@kernel.org, eddyz87@gmail.com, yonghong.song@linux.dev, 
	mason@kernel.org, ihor.solodrai@linux.dev
Content-Type: text/plain; charset="UTF-8"

On Wed, Dec 30, 2026 at 16:17, bot+bpf-ci@kernel.org wrote:
> Does that match the tree this patch applies to?

No, both traces are from v7.3.7. Since ce857f202923, refill_stock()
calls css_put() itself; same deadlock. On a79543c10b20:

  queue_work_on+0x61/0xc0
  css_put+0x11d/0x130
  __refill_obj_stock+0xec/0x3e0
  __memcg_slab_post_alloc_hook+0x4a8/0x6f0
  __kmalloc_nolock_noprof+0x5bc/0x660

I will fix the changelog if a v4 is needed.
