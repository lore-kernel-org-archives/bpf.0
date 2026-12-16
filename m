Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797397339;
	b=yPPBUJ6uYKi/Rr/9wy8jQVpps/Oqc1SfoTOVvyLsVpTovSio4w3b2Ce5SMuRKOSALrX7
	 WtJPuDkjAG9cvcz2iLYSRIkJ7WweFjAKv96/ZshI6rfHlUrLRy8MvmeCoekmDqndwezb1
	 jVrBWeT9ux2MU6drOP6+seGFxI0T9mJbOD4YO/H3cf+UlAJ/uAunh6tU7E2LSTlyaL4Jh
	 hL8nHNw/5bxgJa+1Hzkm6bhIRZjIPcco6AaKy8VUvyum0h4JMmfxsjXy92Eyy/2LjO9ne
	 RtpfkttTiGGwW7DQZ7iZvQurWg1/2vegR4IqvoWHsrXSKCcYNH5L22FKWCHMPT4DN5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797397339;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=gjg0yL6re5qDEh9BXBQm46mu+sXhRVfDX7Uhrp9GaAM=;
	b=u2zB0sgtlzYARpzpacm8RV97Vr/1HNsawbyCo9zDnTg31EqXNP6qV3YGSbSrQteSihvJ
	 u/Uum9REWUaQjDfRrnOhaMXPFPa1kwL2n6sPDdezxH9+38wfZd2+wl1eixP/Vk2jO56se
	 pJZzqB7qYZiP0+IaUZkQNRvIh9fm5zaj4xE4zzOPyPmeKoThSkNMTCf8jLIFunE/wJk/x
	 n0K1fWzHg/jIB8Gi3hI8ftZAT4rHPfnu3KTDICckFJhYtXDOohjB2AXmiJb4UqnhRUFTR
	 sn/PX6W2yIVefYuDsei6PE57StLtAAiDsSUaemsbSv6wPPMZaKMCR8j7nui66v6/V1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RYnlR5Dq;
	arc=none smtp.remote-ip=209.85.217.50
Received: from mail-vs1-f50.google.com (mail-vs1-f50.google.com [209.85.217.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0BDD606A31F
	for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 05:02:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0BDD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RYnlR5Dq
Received: by mail-vs1-f50.google.com with SMTP id ada2fe7eead31-7cc0e865dd1so498322137.1
        for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 21:02:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797397337; x=1798002137; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gjg0yL6re5qDEh9BXBQm46mu+sXhRVfDX7Uhrp9GaAM=;
        b=RYnlR5DqHIOmwkqkus9NYcMVtyXK4mf7cnQl/KPCRjQNMGcYBkFutXTBe8ftKQHSsW
         eBT1qLTHObiLrGuTGMdEW9OWYzNmAg9DSYF5dp5unS/z9J6KSfEsqjxz3KO+arVqqcwR
         EVAMQolUS2XbJxUzqwuov88+MQjpNyNQDm/gNLFBjRkUrBTLX3huHZgd15iz0S8jj5Wh
         Rpc3yWh5gmt6JLOqcxBPrsOazSOsQVsbgSk+RZQ4t8EJCHWOYCflmMB8uit20tQN0ioo
         CZDTPMXDxeZf2pQmXjB7XqRnUpu78vDC/EZnZdkWvaKlwH8YfePxOXA0JlMKPoNh6b1H
         rVwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797397337; x=1798002137;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gjg0yL6re5qDEh9BXBQm46mu+sXhRVfDX7Uhrp9GaAM=;
        b=dkQSxY3tYJXa9qoRDezB7TJEldO9hi38bv+kK4n/LQvHCocNLgX+9MQvqxWnz+G3n7
         KCAMwsF4mNvS7UEK2jAfWR1eDpvfm83FcOV2H9ZET0Ff3I7Tc8jMiYpuMc8CxsIx2tQN
         Yro3u4gyjaO7WTmcK2jXDgfwFMLAE/YLFLgb/xRke/DUP8Cb+r/mJoTJLygtolU8qMA8
         EIpBxz1WdqsNHYAKPOEHQANWO93/+/8FYhupTcovqM62HDawzcrnJNfybMKu2PUFDSrK
         eeuzOi1wF3rD4WFJc3E9tp8UNr7pFrUwj7sAhkQVqHG0qPq1+Ij86nhgtvVk8/2CmqEa
         LeKA==
X-Forwarded-Encrypted: i=1; AL+hErG8Gh1NyFrdxzldqLcUDzVI5Rwomn2MWkRVA9jA8oIrsYfpOKjkZ5rFfDK8g5ScwAQZ/9Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uGLozoV0sDfrDiCmFq3FWk9njpQ47ahZ1llwhxk65c8H8wYvCZL
	/nlMOfc3lnxdzhfwA4kWlKg/aI9h4vml2xF6n64HFBmdHGsGlGzQl/xu
X-Gm-Gg: AZFdTZccw7Rq3UTSLRbjcrtm37KyHayY40gQfjhmQDylqzPMrTX9yv11JzTTtejr6/O
	Jc3LvAc2DQ7ceeSWqkfV3mj5magGpj3tBurnQwre4fFr/dq7EzvMJLeYWSAMgG+f+LLwwRAAO5w
	0ZM2+AOUE4Zw0xpXvS7YJY8vvNr6MFhvDqpjP72cBM5AhBnntcqdSgOpWNcvICIuSWcH48up3n3
	NooMQKmF5m3vcCQICRaOfJC1KkIigBfjunpoh/EoD7i94bgLC46OWZcPyny2MuK67CYc1l557T1
	kvN1TqS65Tlwlvb/A1vs109sBACIlkJSHRfsxSzU1weafuHrAzaFpU577qCFlyhVzPRdiLYCfFw
	0pVEw571A/toH2e37lZ8dCzM1qtQRaCFV9VZukAMKv2YBoHIi5P0lGsd8ltN1kRCfO7jrRkmixr
	BLRNnmBw+tahjdDoRhvRJi7P7NI28jlLva11DuHf0rU0k7tYkIGB8NwkhBKj7HZYu6GRbfetT9B
	59amhgEo03Oq/fOfVv4w1KRIjCcn5xJ2vFHFrEq2D2GNXEg8cqHfEIndHhWWrdHmjTv9oM4pVku
	zxNwLQeOpuB8tUAOiZ24WGyIobUcejcVR8kIk+SIlnEGG2OtczeDJlfEV7N/BsSjF7OEab94P21
	JE0o+sosYj92YY9siJUIEqkjNQtlFL7z8nfiSQw1RIT21QFneuaILr74=
X-Received: by 2002:a67:e7c6:0:b0:7d8:edcb:5f57 with SMTP id ada2fe7eead31-7dbd2521a86mr411831137.9.1797397337430;
        Tue, 15 Dec 2026 21:02:17 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7dbc08058c7sm1416683137.10.2026.12.15.21.02.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 21:02:16 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Tue, 15 Dec 2026 21:01:57 -0800
Message-Id: <DNLW68N8ZLJO.3CPLQT315LI1E@gmail.com>
Cc: "Jiri Olsa" <jolsa@kernel.org>, "Ihor Solodrai"
 <ihor.solodrai@linux.dev>, "Martin KaFai Lau" <martin.lau@linux.dev>,
 "Yonghong Song" <yonghong.song@linux.dev>, "Emil Tsalapatis"
 <emil@etsalapatis.com>, <bpf@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH bpf] bpf: Fix 32-bit page offset truncation in
 stack_map_build_id_offset()
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Nikolai Dokutovich" <ndokutovich@gmail.com>, "Song Liu"
 <song@kernel.org>, "Daniel Borkmann" <daniel@iogearbox.net>, "Andrii
 Nakryiko" <andrii@kernel.org>, "Eduard Zingerman" <eddyz87@gmail.com>,
 "Kumar Kartikeya Dwivedi" <memxor@gmail.com>
In-Reply-To: <20261215221700.111-1-ndokutovich@gmail.com>
References: <20261215221700.111-1-ndokutovich@gmail.com>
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

On Tue, Dec 15, 2026 at 02:17 PM Nikolai Dokutovich <ndokutovich@gmail.com> wrote:
> Reproduced on a 32-bit i386 kernel with CONFIG_BPF_SYSCALL=y: a BPF
> perf-event program calls bpf_get_stackid() with BPF_F_USER_STACK into a
> STACK_TRACE map with BPF_F_STACK_BUILD_ID while a child executes code
> mapped at file offset 4 GiB (pgoff 0x100000).  Before the fix, the build
> ID frame for that mapping reports offset 0x5; after the fix, it reports
> 0x100000005.

The repro is contrived.
stackmap reports the offset only for an ELF file with a build ID.
A 32-bit kernel runs ELF32, where p_offset is u32.
So a segment cannot start at file offset 4G.

we don't need this patch.

pw-bot: cr
