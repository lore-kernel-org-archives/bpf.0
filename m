Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796935362;
	b=tHuChC3dI6Q50qgXD7cQ1vfszwsM3eDV8AM10LqvokNTj/eRfpDKRPS1N+zGX0z73yUx
	 5x5MxRiJbk+BD/7Tq9y+W1CE/SNI27Q3DzmsBXpMT7BNeb1gUcJgas6+GL/XSx2LNnTLQ
	 CwjT6Jpei38uG9bI6LQDj7Gf/aI26WJHVZQpxEC3jhnbOBVFSYWCRxdqPGpdG6x3xJvbK
	 j5r4k8t/0BXnbSsmywlQztYKMOtDQL3vVfrTU+D0qRWtOdNVn2sp/7GqLJDJ66f0cJOGr
	 nylNfXdr65eChkUwLYzsuPp9mYMLTB2IxtMCW62ZL9Exgj7rgIJxprmwx5hFzEBCCTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796935362;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=SVR7xA199FlN1QMFxJVLQrP+Rle6kBxZaD3Opp4+TE8=;
	b=41L0hD8sdkCCJtg8befIPA/mRTTa3joFaO/JlqfsUKWCJWZBzrWSftydQYSJt5BONty2
	 dok8OrLmtkqEgNTT0IoMmvwLOxd+FKV4MBrFKD45h3rV/D7/MPCcvXJ9ouBc94S/z254X
	 0kXlG489qTbgbA31hZu44cSsHbaubd3aya+jCw7m6fAz6ek4wgEWYXw0jFncciqrvdiAN
	 hLI+kJGT7xtKxme1VTki6DuMrnnjvFhxkpC7FxZH5bClmi/8j8odmB0kD/qphztA5MIvg
	 tNW0lTbMxk/ETWxL//N3myDF/0nwW1fCGFSFcyQgF8xqIXz0R01GiRs/ylMIuPXOnmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZI3JIV02;
	arc=none smtp.remote-ip=209.85.222.48
Received: from mail-ua1-f48.google.com (mail-ua1-f48.google.com [209.85.222.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3B33606A329
	for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 20:42:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3B33606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZI3JIV02
Received: by mail-ua1-f48.google.com with SMTP id a1e0cc1a2514c-99edbaa94b1so44806241.2
        for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 12:42:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796935361; x=1797540161; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SVR7xA199FlN1QMFxJVLQrP+Rle6kBxZaD3Opp4+TE8=;
        b=ZI3JIV02itHcdXklgPHLx7amkNsfDI8fxmyCQ1X7ZRV9x4h1RkbnTCOClSCsTsR+n3
         1j/NjLBqsf0uEVZYV50775q6ozPG9FNSRMEZhtQ3Jl4urFYGfH3cvj8Tu1nFVizExBrF
         OcXVikag1RJmjqE+AxVN68pDPGr0GZrrV0O5YoY6UUqz7AAlzNu+AKRADDGPRZXvrhUo
         Syz4ZRRJcLTIAz2WqjAUUFdUsdzl9VfEXV1vWuhP+zIls7hEGDtcu1deIEnB2UFMg+gi
         /SMqhz71EPnnJueyrLneVHcHFcj4e2kIHqD2FTODguJJdlmkgPWOwgGzjhx55YsykFtc
         C2+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796935361; x=1797540161;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SVR7xA199FlN1QMFxJVLQrP+Rle6kBxZaD3Opp4+TE8=;
        b=0LJwJWtxNy95kzLkMTMCRmGFAAVIzlaj/t56PRqvi6Ty5IGXeKvlBdHaxPlP/8Hflw
         eQ3yCxfy0xGzMnLkFmJ0pJWdnSDYAXRY8MvLqGlL65cYJvhtMiLFC1WC8xuDwTLyxBcH
         +j80SnVtSQhfS0bSSp3i8ZVYqFfKRCqP1Fa+nx3oR60GFUdkQopaL1t7264e7Fw2qqcq
         7qjuuiVXisLTkMxiePp03eIls00wwBXRGRh7+LFKPY8q/ijHO/gwybnCWHlZEB+3V21o
         qascNTYKm9MfbS3zbHQ1sFm+FLcU+OJaILc5HlJOC2g+B5BlAszPJAalA7i8s5VlSEuK
         yy5w==
X-Forwarded-Encrypted: i=1; AL+hErGXEV0SW/LI6M5VBB4Sze7e7ozyIJ9xjx+3m0gBJIrjdvx/Azd6mMZcHh/yxWzLK2Z+wOQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEcZqiFuEzChhp6b+HXUhyoviQkO/0I+oQ9GF4myS67bQrfTXII
	86BDOvW1YFhIHKsWFIieiaf19q63i89PkEIcVOJ93fnVPH316APLY1Ld
X-Gm-Gg: AZFdTZcf8LafKry9phqrrRue9f3sWWaKxW8uv+Lg0/dnQoMHg7MgvTq/2Dw5o5Ayuj5
	lCKPn6MjP6oBroiHZH4qiCr659CfHu6V0MKijJMW5g//Cfzc0VlGgcY+Wd+U9VNWiL92+4/os1u
	CTTdb9Mg1MDCmrQtmA65zGIaIqE2XCXN27+BT17d6yUN1fI4WYD+LoFuE9X4GviuDvR6ishOk95
	D8Q8iopCggoBcMNz3KA519cnZULViCMWT/zxaCxRJZXmhDY5DH6184Zj4DP8YDZOLjmdD0mpCZa
	LlfHeq3xDifnyQ8mnMsdnzCCtPjFgo2KAbi7WKBHUki+dwC94R3BNzArrcrBK7lEKqVc9OFeVo/
	AJqpnWpc2puLlTc4/OhfQe909b47oHNnLEpmXNk6aMoosVcwjRkLIRIufkrieHEhNTFursGq1i+
	H+y27B3rHNh4W17aNpeXqzEelsP8xMCWOf2K0953FZ6O365mFZmChHrGwmP11nChBaDNKRH4c25
	ntSZO80KnWzKhHjLPLtV9wQXuoem+8wdBXxxaZzSkC6EAPi/WGRamGc6mIzRE/7f1F60AcEAPE3
	qqbrIg4UEjPW2mBQz3GxKphxjJ+G18VEw/Zbels24tkb80LNkH5azOxfHZsMMIkoW/M41xN7k6x
	gEt/T9DkPJoC5PobAT95333jf/vqjWlWoBg==
X-Received: by 2002:a05:6102:e0f:b0:79c:99ea:2c9a with SMTP id ada2fe7eead31-7db73067740mr323173137.11.1796935360629;
        Thu, 10 Dec 2026 12:42:40 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7db72f12879sm134728137.10.2026.12.10.12.42.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 12:42:40 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Thu, 10 Dec 2026 12:42:36 -0800
Message-Id: <DNHCF6T3UC1E.EYEELB7HPFZZ@gmail.com>
Cc: "Daniel Borkmann" <daniel@iogearbox.net>, "Andrii Nakryiko"
 <andrii@kernel.org>, "Eduard Zingerman" <eddyz87@gmail.com>, "Kumar
 Kartikeya Dwivedi" <memxor@gmail.com>, "Song Liu" <song@kernel.org>,
 "Yonghong Song" <yonghong.song@linux.dev>, "Jiri Olsa" <jolsa@kernel.org>,
 "Emil Tsalapatis" <emil@etsalapatis.com>, "John Fastabend"
 <john.fastabend@gmail.com>, "Puranjay Mohan" <puranjay@kernel.org>,
 "Catalin Marinas" <catalin.marinas@arm.com>, "Will Deacon"
 <will@kernel.org>, "Mark Rutland" <mark.rutland@arm.com>, "Marek
 Szyprowski" <m.szyprowski@samsung.com>, "Barry Song" <baohua@kernel.org>
Subject: Re: [PATCH bpf-next v2 1/3] arm64: cacheflush: Avoid migration
 between ISB and sending IPIs
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Xu Kuohai" <xukuohai@huaweicloud.com>, <bpf@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>
In-Reply-To: <1cf5a326c24d15fcebd1821878f1cc6b90647df4.1796919881.git.xukuohai@huaweicloud.com>
References: <cover.1796919881.git.xukuohai@huaweicloud.com> <1cf5a326c24d15fcebd1821878f1cc6b90647df4.1796919881.git.xukuohai@huaweicloud.com>
Content-Transfer-Encoding: 8bit
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Thu, Dec 10, 2026 at 08:29 AM Xu Kuohai <xukuohai@huaweicloud.com> wrote:
> flush_icache_range() ends its cache maintenance with a local ISB in
> caches_clean_inval_pou(), then calls kick_all_cpus_sync() so every
> other CPU refetches the text. The task can migrate between the ISB
> and the IPI broadcast. In this case, the CPU that broadcasts the
> IPIs misses both: the ISB ran on the old CPU, and the IPI skips the
> sender. It can execute stale instructions it fetched before.

Not quite. There is no scheduling point between isb and get_cpu().
An irq can preempt the task there, but its eret syncs the new CPU:

  CPU 0                       CPU 1
  caches_clean_inval_pou()
    isb
  irq
    preempt_schedule_irq()
                              eret    <- context sync
                              kick_all_cpus_sync()
                                smp_call_function_many_cond()
                                  this_cpu = get_cpu()

The other CPUs sync the same way. The IPI callback has no isb:

  smp_call_function(do_nothing, NULL, 1);

A migration without eret needs a tracer in that window.
That's just sashiko dreaming.
Jump label patching has the same window.

Drop this patch.
Or send it separately to arm64 folks.
flush_icache_range() needs a lot more eyes.

pw-bot: cr

