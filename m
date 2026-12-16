Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797383700;
	b=eka8Ikl+5rN1HuVGh6IO9ZtbdPJRVWEZZmOaBfef7psk4wJ8cbgt53ePnqaSiVKkLqRk
	 HGU9li/Us8GTkw++0xbqIxDfuVZDzRXEsDqpVRneaz/ZfrpAAJY9Kc7PUhTnpXJnNA0LE
	 hEOcPztCJMergBg9pYv4mJwQP0jSh8ih/cu0syE300IP6b71fnLmtvwWNkh5HtD8lwPDJ
	 AcYFIRhkVji1Xx/Ol/QPRuHbJjdbcZJCq4lcz4FyDI/4ntK87Rx9XSe5UDQEGxu/J9n+k
	 KF9xlnG+iIQvw10L0IOcOtWmqf1mtOeZQhfpqfqDKPRNuxQI5UA2FEzj2OJfyyg2ZHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797383700;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=Ev0PofnPA3BmNBHabHwTuIAyTiC+tQaDIQv20Cn3LkM=;
	b=0fEGO/h27Z16tDINj+lr4Er0bq4iHcTwL8g8K74B6mrzYLCegeKh+TuWiTnmpjL4iejc
	 n0y0Gki4WAMai+ITQlRTMpHa6byLbHtuJUqVSA6eXg2G8gG108siG0GVme6BZVRPqT+mw
	 306qzhO/x5OXUxZeTpSTsVpW+TGPZEwBBNHeIQ/1MMwYiXUvynf0yqvvEXqxIwO9NfhVo
	 ymPhkVDRSjqgxNY8HAah6io+lFYf/GXnJMj+DDwKma+W9lDcREYM5A0I40vQc1cTEeDkS
	 5YlEVl7f+apjIQcD3GdNb5jokwl78iIb0Jdi8t3xN0f2d00weWDPmDsWpaUHBOlzjpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=kernel.org;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.222.177
Received: from mail-qk1-f177.google.com (mail-qk1-f177.google.com [209.85.222.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E95D606A322
	for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 01:15:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E95D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-qk1-f177.google.com with SMTP id af79cd13be357-94b0803169eso143992085a.3
        for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 17:15:00 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797383699; x=1797988499;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ev0PofnPA3BmNBHabHwTuIAyTiC+tQaDIQv20Cn3LkM=;
        b=gWIY/MEHD78/GPh7lzadjW4RmYz3002OTLBd9gX9WakYIqBH5z2Xk4n+s6MR3tQBLR
         Xfe8T1gTMywF5z4l2T+zfEo7etFmyEKyzGb2aKrZmQfiRkFL+pRdt72Ld6F829GmaNF/
         a12vWW4+uojpeRN77X3o5WVe6F3t2B0mtWm+2Y1urG+Nx4myEI7URmjqEhkmNMRtqeiN
         sU7v0YTYoEHEdwgIS3G0yB3EONUZ79Ze9FQxQDjMprfw2vXXagiICRB0AvZxBr4an5U7
         Pr+7K5808qLrAxrlHF4PcKAor7rWcVe+tQycty8j4fMQ2x5CPJ1tDD6IuL8nVkR36MQ+
         kTXA==
X-Gm-Message-State: AB4q+uHnBtqzOTXC9sjiEQMk5ZnyWfvZjA1J9LfhCzSohOFjGu9Al8JY
	8fdzyQmU1G+MrAQYL9cDSUrC5qOZgACYKxo6aY5z45g/aN6/y85vrssI
X-Gm-Gg: AZFdTZeHAPbyUN1TrVsJqjXsIHJkze1s1HIeKkh0yjn10E0xiFcwpk4vVUSRVBJDaHv
	zX5TarnBws6J5OjdShhVFzaIypKEWvzL8C0hwGAeEPjhDwLRv1wzc+4JOJYam/DjaqQW9+MWBhD
	Da9Y2JQoivP9H63SSyivixotqNyPdRDHAuyOPTM1nWCMEuQPqEJbSnoUGuXAoTXBinLDVc4OeDb
	nL6pjlGl8xnPxUxljpuLk5WZb3OqFphTYv+eCk1teYVF8KLxvrTCruxRQaNBlfIF7VRQhi0u/1V
	wUpvJ0ATtIVCBVfskzb87xJFFVKpBjiomRCsFIJYLZ6iWboUDGj1MVYHLfskwXPHdnQjAE0HchU
	97A91sB4NE3suhfik6zzUWcg+jSf5ve+v204F7yiOlndvQL9vBjqaMlhP0CESZsyGdjbe+ACta+
	KmrhgER2BoNXyBnaEl9dMZ2ZEaCoUj4injmy/5CuFYmM0gnfqGswn671TTiwBtUlNMDV+jI/ziK
	/rWM96c7O5NuPpKic7hr2TlT/ljPWqCIKV6CYlwlsN42Bg2Falsp0kHc773KTNTFH/Y8SsKroQO
	UV+7AG7tcRUYaeO/6bobOfFYYbaIsneRKcpBK9PGv8sg1pTtvA7y9uZRJNkprHy0hIthHajtTBo
	NremNyqjP5q6UMKmt50QPeDZ2AkyrrYNhf1/n7d3yoylUTrP9RBU23k8DjxbnApLx2He8vQT7I6
	6XKOqV7JTWwVjJMw2r1+w=
X-Received: by 2002:a05:620a:f14:b0:94c:901c:85cb with SMTP id af79cd13be357-94d7fe4f240mr90179785a.17.1797383699395;
        Tue, 15 Dec 2026 17:14:59 -0800 (PST)
Received: from localhost ([199.170.132.196])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3ea7f920sm70983985a.28.2026.12.15.17.14.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 17:14:58 -0800 (PST)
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
Subject: Re: [PATCH bpf-next v2 10/10] selftests/bpf: Add tests for the
 ring buffer record API
From: Tamir Duberstein <tamird@kernel.org>
To: Kumar Kartikeya Dwivedi <memxor@gmail.com>
Cc: bpf@vger.kernel.org, Alexei Starovoitov <ast@kernel.org>, 
 Andrii Nakryiko <andrii@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
 Eduard Zingerman <eddyz87@gmail.com>, 
 Emil Tsalapatis <emil@etsalapatis.com>, 
 Ihor Solodrai <ihor.solodrai@linux.dev>, kkd@meta.com, kernel-team@meta.com, 
 Xu Kuohai <xukuohai@huaweicloud.com>
In-Reply-To: <517d56c28eba37916fea1b80c01e5eeae4318d31.1797349889.git.memxor@gmail.com>
References: <cover.1797349889.git.memxor@gmail.com>
 <517d56c28eba37916fea1b80c01e5eeae4318d31.1797349889.git.memxor@gmail.com>
Date: Tue, 15 Dec 2026 20:14:36 -0500
Message-Id: <179738367697.23203.330608205858893528.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=687; i=tamird@kernel.org;
 h=from:subject:message-id; bh=q8gHt9XPhNg/SsFIwfvhJnrwMqqcL8XLdijALtj56yo=;
 b=owGbwMvMwCV2wYdPVfy60HTG02pJDNmKz/jfScasv7neiT3nd7lJdkWxT49OQiXnye8vc4ot4
 tt6jFZ2TGRhEONisBRTZEkUPbQ3PfX2HtnMd8dh5rAygQyRFmlgAAIWBr7cxLxSIx0jPVNtQz1D
 Ix0DHWMGLk4BmGo5XkaGDZ6Xf1ifaH25YZ//9ylP3Lf8+nmm4wRjYfknfsWT6xm9Qxn+h96a0qc
 aarOnXUltSunWPDPLabGvFPLSP98QXHE2RHk2OwA=
X-Developer-Key: i=tamird@kernel.org; a=openpgp;
 fpr=5A6714204D41EC844C50273C19D6FF6092365380

On Tue, 15 Dec 2026 16:52:18 +0100, Kumar Kartikeya Dwivedi <memxor@gmail.com> wrote:
> +	while (!err && !READ_ONCE(ctx->stop)) {

READ_ONCE/WRITE_ONCE here are volatile accesses, so this is still a
data race between pthreads. Please use __atomic_load_n and
__atomic_store_n with __ATOMIC_RELAXED.

> +		args.size = race_sizes[i++ % ARRAY_SIZE(race_sizes)];
> +		err = bpf_prog_test_run_opts(ctx->prog_fd, &opts) ?: opts.retval;

Could you reset args.produced before each run and check that it
equals RACE_RUN afterwards? A failed reservation advances i without
advancing seq, invalidating the expected length calculation below.

-- 
Tamir Duberstein <tamird@kernel.org>
