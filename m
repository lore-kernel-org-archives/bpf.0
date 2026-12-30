Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.160.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1798592261;
	b=KMF3MJ67kGH247ijACwj94qS37gpYIPIx4FzCdtcdqWA6228KU1VEpsxjV7TJx966EoY
	 rBbxL7pNxzVwqAKqR+kGJavjD4up5PemFcq/Y71UiUTN5mqVVNg7RfVcFtUCsP/T1gP8B
	 Pd+mcES4OHxxoD5cs02x+bJ3+QGEGJsUP7IsZdOgacV3E3jSOd5Etl1egwo+ubaOzcqW0
	 PtMI9AJ0Yjfgqen6ibSOqU8f5XF+dqy0LNDyxbOkO0AHL38H8gCyZkIt3GHGwE2MOpRnx
	 g6G19hWAsLoOQE7VAgRmavmFoYaZ4quNtHHqXkun9I9lxAZCeCVbboKr0VQpRoto5Vg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798592261;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=T2rKhiKhBvu0B5CSAjY2+gk30vATqAgmKWCdAEylOF0=;
	b=jXkNso20S5KkbhhMNUu8+/kFUmvWVdkqmjflApWUwCqO60YMVmEiFtk9uNeYtv6Niq8j
	 9d7vCPXsTUcc5a2XCOszNM1msRnLtwPAtToWQSrOlBhAe0BU39pTubaIHQLTaxWoBU5Xw
	 YlBaaD2W16ExWru9deZ6t9qUzUQxkTosOhH4q0s9+RIWo7s10w4c7J9VHdjITspMoaEP7
	 TmzNtuC1RDBYcNpkBnkOr4Lh3O2Uh05o31Wim7jdWaXm4e9DcomKkc35N962srgr4Y046
	 FbiXyn3RFavid65yC03Yv6ZgKxJQLFN/Ohxcnm/jC7VJLexAaNB7MYS++vA9PodH+sg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fUAxAQIr;
	arc=fail smtp.remote-ip=209.85.160.46
Received: from mail-oa1-f46.google.com (mail-oa1-f46.google.com [209.85.160.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3892D606A68B
	for <bpf@vger.kernel.org>; Wed, 30 Dec 2026 00:57:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3892D606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fUAxAQIr
Received: by mail-oa1-f46.google.com with SMTP id 586e51a60fabf-483d290f398so3209222fac.2
        for <bpf@vger.kernel.org>; Tue, 29 Dec 2026 16:57:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798592260; cv=none;
        d=google.com; s=arc-20260327;
        b=jr/wsLPqEhIjr62UqiI5Ghzd8LzJCrjcURBpEYP+eAXeOU35JobQQoBNXP1MiqWjaO
         RdfioBYUvbbl19wfU6mI7/j8oICxpNkDyRXazNHXWascEhLhjgcuTQgiQjLOH4s93cBJ
         CKS2UYkh8KtHZTIJdSGVq8/xtvPbyiW2PHviBskEau7+LxubCGLc7XMUIYEJNQwQAQvr
         +8YLB8wi/K74O03cmvW5Qf4CRlcXozAinegbmiTdiVzmLUmgKxPzI0QBHjzwLAf6WZsY
         oYSDR/LRoEWhY8Ln9ZRZiLgkILtZ1223+QV9m4r8fuPnSF2uBmpndRf0B9qsiiDhLM/c
         aqWg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=T2rKhiKhBvu0B5CSAjY2+gk30vATqAgmKWCdAEylOF0=;
        fh=FPwIIIkMJcIHF48H7ebWF+5sPHCZHoY2d/ie4OntjcE=;
        b=R4VA8kPSpxa4IAlJRJSTuqtGAloscb6FqYal9I1PfIki7QRzwqDyQZRUjkEmzL6kQ7
         SadZNQH0eWINlB3irbndXp9Vo8dkRKXh5IruNIXVXh2RVHSuz8U5c+8q+LM+PIGQoDHR
         1vb2hpWchAsksdDBB6yZJVJu7YgdrpEYjQAYoeMFgEu8oExU/xOPGk/Oz1Bi34Xayjcs
         0MNU47EOPmvE1l9u1C27B4eaxNAEzj4SQf1V6EAaiH+BEwnkFm0T/NXVDp1wmHshjbvR
         BjFb4xEI9LhJQ20EiA9GCotJwgC63XXTQtJtTSedGTqqF2ZyHmwDp67pDymnQ3d3EkzO
         Yn9Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798592260; x=1799197060; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=T2rKhiKhBvu0B5CSAjY2+gk30vATqAgmKWCdAEylOF0=;
        b=fUAxAQIr5kSBHGUJgnUvsujoNXUfnzoh8yHkykhURY7w2cyTfuNiTrR6cW+lg5yv/7
         Q2jGvAIGPiiXCPJVINocq7hW/o2Wzny+ENAHICmM47K93ypuaPGWlVF9klGC6ruYp3QF
         /89XnH6zI7fqEIL60akPddj0oBLbpWv0YJPV3T5el+9dFH6ccIkCOea1xVbdIqAPaKtx
         0bdcjTdVrF5p3snBsurlfYyqc7z80RiCBMXscKYtLAlc3GvmV+vRI0d90/yfHigYQZRb
         8/JiOSKrquD4TRb4iwN1EBXzWl6CRpDkiFxbFWHc5ZEWZ5pYd24FAs6XIuGzEW4fdehd
         xnHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798592260; x=1799197060;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=T2rKhiKhBvu0B5CSAjY2+gk30vATqAgmKWCdAEylOF0=;
        b=WRQkqtEY4WWtP60JAna3+PfhA1WBtMVnq7DNoBqxXH20GECmYXPHr7L6wrnjJjFYOa
         vxT/l/lKS+rcZ/grorWVI7IoJ0yy+NYnbJac1MFjrIMyxqTAhhbltyxc3rwyNWSI5sFa
         PRCA2Y4iZGbWvOu5XTVn9jI7BOmk8Kp/w8B8i4Dpr8BdSwV03lkADCwlz1rhYA+vJDUB
         vdoUiZpdR67KTVq8AU+uDBRMGXU+k+G24++yNmo5p5Ftebyw9wPD2i4AKvf7qN+0unjI
         HAc+bpchTZHRDoLKFTUWfMFhDAi3oxjqUd5c/C/IMH8k1ElnpEkAqrsk7jCzrXDAhSKm
         +Afw==
X-Forwarded-Encrypted: i=1; AL+hErHEaqwAG8BNPt70uQSR47aUQYCiJRRPCria90EBUkYQCR7lmtDyPCNAFN5h9uO/sAs7Vks=@vger.kernel.org
X-Gm-Message-State: AB4q+uE1kxpZaWakt1RtkDe3e/vW6b7coSGO28hdj/tAy0eN49/gLlhj
	KPb0hEO23APsKEEBjtnLHZZFWWtUxDx6q/ZfGReXLPOOR2i5R16FeQZYd7sarSHtRl8houu2BYy
	5pR0QyvTApFHWKzS4JRz60LoZG7ukqe6/3XftMUQ=
X-Gm-Gg: AZFdTZcMNC2UVh918aIQei12tW8VESd4zuxXE1QBdLq3YA00ST9bCqHMb6FrlDq0r4Q
	qX/KQoQdknrB+yQUCwHET+hufLrppPoDZ2Dnj3IxMjHTULsqM0/yOIUGc22SurBPYEdDxGoQ7dW
	kxsG+6jX1GsIeFEsykU+9DaKGWYJiGoMChn6L2VIerNkrpMGNN0DjhQ+neKCLqgVj2TsRI/bKsC
	c9XJAr77f/XEuplfUIKXEM8wFxffrBXY0o84EAWweDf6QCMB+LSerep7jPAxKMmpBndo7kndtS4
	WTI9f4ETrXraG9klrWYLEyGhqnjtyFsHijzwcm/pOlG+rZF1sagS52Ng8CMVaKdTjprrHZJRM4c
	rFBPpNXVvX3NgQ8IUx9THrTptc+rSo4er3sgeafThlgNS0OVm+0PkN3X6IErzsWyRC7CQk5h9o1
	FfJ8AAswNtGiApKDFrZWwUC68S4AKnM03Zi75n/vz1k4xm
X-Received: by 2002:a05:6808:2205:b0:587:8ac9:675e with SMTP id
 5614622812f47-589a3ea3300mr19093230b6e.23.1798592260131; Tue, 29 Dec 2026
 16:57:40 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261229154955.141199-2-moha.bekh.pro@gmail.com> <5a1a937245dd036e9d9fc51242fef9349b2be1dd9c8602f36faa9593bb1c5d28@mail.kernel.org>
In-Reply-To: <5a1a937245dd036e9d9fc51242fef9349b2be1dd9c8602f36faa9593bb1c5d28@mail.kernel.org>
From: Mohamed Bekheira <moha.bekh.pro@gmail.com>
Date: Wed, 30 Dec 2026 01:57:29 +0100
X-Gm-Features: Aa3M54qU7ZCe6phZU1cG7Lcv8WpRCkMTo9lDJGVWvKwyED_vcQVOosHWJk9NFKM
Message-ID: <CA+TGQ+p-9ZkCNgXCCCaf4+6_Q17KMtSTCfFGNJDSX_p4rU2o_Q@mail.gmail.com>
Subject: Re: [PATCH 1/1] mm: memcg: do not drop stock references from kmalloc_nolock()
To: bot+bpf-ci@kernel.org
Cc: hannes@cmpxchg.org, mhocko@kernel.org, roman.gushchin@linux.dev, 
	shakeel.butt@linux.dev, akpm@linux-foundation.org, muchun.song@linux.dev, 
	vbabka@kernel.org, harry@kernel.org, hao.li@linux.dev, ast@kernel.org, 
	tj@kernel.org, cgroups@vger.kernel.org, linux-mm@kvack.org, 
	bpf@vger.kernel.org, sched-ext@lists.linux.dev, linux-kernel@vger.kernel.org, 
	andrii@kernel.org, daniel@iogearbox.net, martin.lau@kernel.org, 
	eddyz87@gmail.com, yonghong.song@linux.dev, mason@kernel.org, 
	ihor.solodrai@linux.dev
Content-Type: text/plain; charset="UTF-8"

On Wed, Dec 30, 2026, bot+bpf-ci@kernel.org wrote:
> Possible remaining css_put()/wakeup under runqueue lock via
> free_pages_nolock(), since page uncharge hardcodes true

Right, v1 did not cover that path. v2 takes the approach Roman
suggested instead and defers the css_release() work to irq_work, so a
last css_put() from free_pages_nolock() is covered as well:

https://lore.kernel.org/all/20261229214205.389094-1-moha.bekh.pro@gmail.com/

> Would deferring the css_release() work to irq_work, as obj_cgroup_release()
> does, be preferable to plumbing allow_spinning through the uncharge and
> stock paths?

Yes, that is what v2 does; v1 is superseded.

Thanks,
Mohamed
