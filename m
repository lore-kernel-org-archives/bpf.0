Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796849577;
	b=H6gRq68+aifSS+dr78nzAnd31KkCBuZoth2VwLBeXyhqGpVkU2K/EUAPhn0V1gwItxu8
	 o9WZBfmfBEqsanBKSexXfJbvIkRS9vB4/EyH4btYYCkn8mGLfV16qW6karAZrQ9MwVbDx
	 hQq2B4MNTdTQGMkNSWv42EgCIIDRlOPS0hPiKwiMC7L+dpOAdXAfDKQDzX+QR5cMuFo7n
	 wFpZXRnAxo3lDxAssYsuQ6BbukcGT4y59Lc8Rv5SodJLAe3sT06yE6wNXPa4OtmUQL6ly
	 9rfJsNPXAVI7sOs1iKAVOFU0xXT7ArUxBXg1kPqGpeNOLJqej8ogSirm1svAn63/zOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796849577;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=GO44iWqbjXeCx3BskxEARv0DNMUEJQW/EIpoji7BWoY=;
	b=eWK21q/aHVwoK21SCm6IfNwPJdMFuiXIUeeDhhMHp/5t1olv9wYKQHtbsymdmm1Q+FAl
	 lnC5YirkM7SnSp5woTU+yVYvoJE8vBKzYC9NBdgpqVH5/10OefXigRy2asg0AIYfcAp8p
	 uSt6G/xPy5wMwHIWGNMvLxciNnYP0U9wkK9s6PuD0RTrK6jYopx5PJCm5XPwQMrR7vZIP
	 KuU++hN7BItrgf3fbk7+tm8lzjUKcMkMUVOE2kPcKkGR1GTwNMuqqW0c3KsdKJAGJmCE2
	 kOZjd/pBEvyILsDwSQQEOCUXtySy/6SqEyLXek8MqHfWd3h9KMoakQ54rbQUUxrnrlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ei6VN6te;
	arc=none smtp.remote-ip=209.85.222.43
Received: from mail-ua1-f43.google.com (mail-ua1-f43.google.com [209.85.222.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDB0D606A686
	for <bpf@vger.kernel.org>; Wed,  9 Dec 2026 20:52:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DDB0D606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ei6VN6te
Received: by mail-ua1-f43.google.com with SMTP id a1e0cc1a2514c-99e145569c6so270767241.2
        for <bpf@vger.kernel.org>; Wed, 09 Dec 2026 12:52:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796849576; x=1797454376; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GO44iWqbjXeCx3BskxEARv0DNMUEJQW/EIpoji7BWoY=;
        b=ei6VN6teZqQzEGmRL21VlQjZT6EM8MswN1/YwmurYP2U8+xR8qDFKzftrZngAcVvmI
         3tnvLkCKKdY+aAI0vUg6+ojzdvGpjwROzQDQ4vtPhP2n+Qv5+5a8q+ek/jKragwDvgSj
         8nOrPVe00+7p9cC9wCI4mRhd1LNrKo377ncVOmEK5i3XoNb59j1svtqzFyAYlydDMoj3
         smek+KCDGqrUYvPFhrUeqR5BwY6bAqMCMLEB/Xxhskha0OKbVjcUs5biZ6RDUko4PpUR
         apNnWpRPsubXzXiuZbW1QpN0OgphzevUB3fVLjuvC5bI77qlyB7qoJvlhhHoaYViUPYO
         Aovw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796849576; x=1797454376;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GO44iWqbjXeCx3BskxEARv0DNMUEJQW/EIpoji7BWoY=;
        b=ZhQOawnnJOYDccIjPniq+gCG7VFyWIvuL+NzZHMYLk5qGReByitF8fL6cNspBrZ7Wx
         vSpnILlAO4efm/dUGw8tyq+HMC6eKVTrwhVXE8kCbSARUkuU9bg14lpXtMVzjsx0HrLo
         wBvoEozUj3d4bKbYX8GeKDe0CQsDyFGD9jSLctfzakAoLjTsuxY/KNfr5cyLaDwJW7ls
         wx2YY1aNpPeXIAMV3MbcGADv24a/0zDQIR6gg65rYM/CsvmPu2jPcLWXsTAjqXTy66c1
         kHamn77EfW/PdlddvT/3w4O3ApfF+Ub/gsjJ3PyyIvlpdOaWygWtjG4bMG6ocefrwgyu
         gQXQ==
X-Forwarded-Encrypted: i=1; AL+hErFgijB69i0lcAdSKzOfgk8ptQZwP1RyMzt4xFjAUctklemzkR7RQ0Kzmx3IeoEWszYKyos=@vger.kernel.org
X-Gm-Message-State: AB4q+uG5vM117o6ufnwFPXoCg2t8Bmo8V2SzKmYaucOv2mLbdGnbScd8
	xMFq98nis0EOHIm6uDzc/eFHC/Ki0Ix/Zb72tyNVQxhkAzFVkEVz0u2M
X-Gm-Gg: AZFdTZd1q1X2pCz3EbZYhtrEabsTGj5RMvwxXwwTiQ+6d3qUCB+by8mSYqA8dM3clW8
	KW2mD74EevDkDiq+9jUv2Z1ULuMYIv2px8qlmZr3QoI/K2FX0PGRbhHzgJqM0C6/M4jbKS3fyqa
	ff9XTVVeGtfwNaKY34Ksn/fyKEAAcPE6VEzSQ190tQGqm5NOmgn7WdHNoYsb7cEG3FgONz8SiGZ
	7vbhQZeblZOq0tTWCnjtK8cK6c6ePq4axtX6JqaMmNhLj7pnwhRX+LOrMCq6gcXjzdhzj9IMVaB
	TwKWhlhaFXcm6/kLEn9bYtwbZttY+iacNbzAdiBHoNTdJl1VyIc9voAcwZvtFomG6QEUwJlWna9
	00Ngyt6Kg6m7N6n8tAhR7WKNWppED+8Tbxd3yIPKMwUUIilGnZ18rQJQT1JWrsGQK7N8UJa1wCD
	0pOOG5JcASe7LaeJmwDiM3QY5EgcTrwXzWIYKSTMjztcT5fQJ6rdPTLJ94bzKxzBwj1p85SMTd6
	kDsloVlBmLtiyLxaNyglR5vK0OtpF1Vvaq4WbosupoJSGjmC4jKFoCRM+ATXzRbHLmy9q9A+r4V
	RI9ZPqcIMVJeT+F56PObzrtN/nRu2rrGuf9xlUNY4wjkptK2fWj/4zBJ5Tp/7qplyDflVyWC7/U
	CjMMSfhRH9leCDjqOaN3ZircZjT0aQSoHog==
X-Received: by 2002:a05:6102:390a:b0:7cc:b162:ea33 with SMTP id ada2fe7eead31-7db48f7e0e3mr1788188137.27.1796849575691;
        Wed, 09 Dec 2026 12:52:55 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7db4851d5f6sm1290768137.7.2026.12.09.12.52.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 12:52:55 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Wed, 09 Dec 2026 12:52:52 -0800
Message-Id: <DNGI0HTHQOYH.126408EK6MJP9@gmail.com>
Cc: <akpm@linux-foundation.org>, <viro@zeniv.linux.org.uk>, <arnd@arndb.de>,
 <seanjc@google.com>, <pbonzini@redhat.com>, <jmattson@google.com>,
 <axboe@kernel.dk>, <chleroy@kernel.org>, <david.laight.linux@gmail.com>,
 <david@kernel.org>, <chris@zankel.net>, <jcmvbkbc@gmail.com>,
 <dinguyen@kernel.org>, <schuster.simon@siemens-energy.com>,
 <dsterba@suse.com>, <daniel@iogearbox.net>, <andrii@kernel.org>,
 <eddyz87@gmail.com>, <memxor@gmail.com>, <kpsingh@kernel.org>,
 <matt@bobrowski.net>, <peterz@infradead.org>, <mingo@redhat.com>,
 <acme@kernel.org>, <namhyung@kernel.org>, <rostedt@goodmis.org>,
 <mhiramat@kernel.org>, <linux-mm@kvack.org>,
 <linux-fsdevel@vger.kernel.org>, <linux-block@vger.kernel.org>,
 <linux-btrfs@vger.kernel.org>, <bpf@vger.kernel.org>,
 <linux-trace-kernel@vger.kernel.org>, <linux-perf-users@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <kvm@vger.kernel.org>,
 <io-uring@vger.kernel.org>, <stable@vger.kernel.org>,
 <martin.lau@kernel.org>, <yonghong.song@linux.dev>, <mason@kernel.org>,
 <ihor.solodrai@linux.dev>
Subject: Re: [PATCH v3 3/9] bpf: Fail sleepable user copy helpers when
 current->mm is NULL
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "James Houghton" <jthoughton@google.com>, <bot+bpf-ci@kernel.org>
In-Reply-To: <CADrL8HXptMk8uP4CBD2fjOuMXxNxQBx0+9vQ_WuUC1X=UkaAuw@mail.gmail.com>
References: <20261209163830.476066-4-jthoughton@google.com> <bebae30ad1c86873b94ff81f011ae4da1a01773077e26f3f6c1389be73d16dac@mail.kernel.org> <CADrL8HXptMk8uP4CBD2fjOuMXxNxQBx0+9vQ_WuUC1X=UkaAuw@mail.gmail.com>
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

On Wed, Dec 09, 2026 at 11:02 AM James Houghton <jthoughton@google.com> wrote:
> Thanks, yeah this is a good catch. I'm not sure if changing the return
> value in this edge case is a genuine problem, but I'll add `size == 0`
> checks (two of them) in v4 anyway, unless someone tells me not to.

Pls stop acting over every bot comment :(
-EFAULT is fine.
