Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796700086;
	b=4jKd3qkQN6E1D21uWM/j+HmhB+QpEEv1tVfo2zbJeOekJSorNf9MnrV6HEzo90ojcHDx
	 ACqna276PJuHYwWMyJJ3IzEoI4palf1VS4Rmll2twl2rOKm/R5oZO9mOH8SKf4UbebdvU
	 UBO3z32jdGT1oz69bdccE5RpZvBsQpoYdsbqfI0cwwOJYQbz4UtAlr9ZzDSVVdpEKfVjU
	 A8rszLL+otZEFC/fV7fWwzi1EmoMI40UC3V8p21b6juGva3VybC50oVO/QJziToywbPSs
	 dQ4ZJvUB0+c2GPp8V9mbTDlCUOu52eA3LzQi5BcY9MNfBFPrzsGBX0o7x29+ONNQ+JA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796700086;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=enQ9YtTy6jQzIAiI58WbaLkXvch6OL/DtudPxSILZUA=;
	b=dtWgjwHq8CwonKYh6noQ8lEgaQUaEnkLp/G+jb0+bN4w+JDQwSGMf+tLIDzn5T4xHVg2
	 xITCNo3zRJGERuMUhxi2wRATnJ+OWHlB9KAr+fEByXO9zmWWMWWcamVZBGCYImitXeV+r
	 gtta/71REREnRJPNYUFWT3+u4k00yd/yrqbXjVSBSADGJlbBoTvHQXRMeZIKgrTl5kdPl
	 WrNKxTWsMZSsKWY9rAwkJMSDC+AcN970kBPix0+2JSvqJ6IuFMpazeLHRre0kznvIFs5w
	 Bqw7w220XcvWp4+0SJ7LJ15SFVKJuHxWk/VqkzFixwL6dqCQIhcD3klavDEONDLho+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KCg7tNjF;
	arc=none smtp.remote-ip=209.85.221.179
Received: from mail-vk1-f179.google.com (mail-vk1-f179.google.com [209.85.221.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF80C606A330
	for <bpf@vger.kernel.org>; Tue,  8 Dec 2026 03:21:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF80C606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KCg7tNjF
Received: by mail-vk1-f179.google.com with SMTP id 71dfb90a1353d-5f0207f83a3so331776e0c.0
        for <bpf@vger.kernel.org>; Mon, 07 Dec 2026 19:21:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796700085; x=1797304885; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=enQ9YtTy6jQzIAiI58WbaLkXvch6OL/DtudPxSILZUA=;
        b=KCg7tNjFy33MRJGAQ8A8ERtDj4mlcWzBBpmT3+T+kxp0/J2c1whKibEk0GFPI9p76f
         RtuMMhnrzXEADVFT8i0hesZZwYY7luNodHp3vrTv+UvHdOObuVtD0ZS7PgwRTy1pEOJo
         eOdu1p0xDdEzdokOby6nEIsN4W7MTY7AxOP/NnZNdycZhRpZqlEkK5VkrlU/2BUvQoEh
         svoNl4ZMVvj8DiVo87zkdm6FqynQii0XRLAS8O22wNIRcVRZzZVWA1xtKgqR7kZH596H
         eDcVYBsbmQFyBX+IoxCJDxHsExGzQ4pGBrNDWtDA2O97i63Un3uu67b24IMeisTgoXeN
         JewA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796700085; x=1797304885;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=enQ9YtTy6jQzIAiI58WbaLkXvch6OL/DtudPxSILZUA=;
        b=EjH1joR2CFk2typfvrNxL/8usyVGoh/uMQeJRIyGIkcMMe/tSsuHjGy9mQvUco+DhG
         4xlsLCjdRudM5lVCRMgQvzrakM9BmIXHNVZ0HghUdd4GSRPjy0k55cnNTlVsGYRiy4O8
         ZOethNYs7IH3IPeeb2l/sM61NApcU0qVu6y4svYgON3YwFGsi5G/OqfylrGOzTRItLRD
         Pr9oET91o8x0I3ZyuyVSAhuw+2XS/KNG729rPd2/W0GnqUZwa4HWJnV1+smhAkQz2DSC
         /LvaK4uhV4luw/SxtDcKhCBKvtMYZzATt7SsUVzbeH5YONdPKT6muIzM5jQkADYKPK7y
         fmiA==
X-Forwarded-Encrypted: i=1; AL+hErE1oh0+UR9f25KEFjoSnRCnsEfjQa7daaJcUR0JM0qfkiPrkYXwSco+3RJVeG9aqsfkNqs=@vger.kernel.org
X-Gm-Message-State: AB4q+uGJoZt5aaVE6/hxcffL7DSOtIbxg+/5OGRVQjZ6eFCfvLw4/dYe
	aQ0LlcdkrrbR8ZRORcGPiwvS50UrfLp0bQ3O+xWmLXdIF97pr/hKRQI/
X-Gm-Gg: AZFdTZczEoYgXwMDfXVETAI27zFOgsgVXBto3LJUnWdv67+cN4J7FrTv400uEdTA3zt
	dYt+SnjvgRQwypGd4GZn+h0TzL7QlPYsPEnUb1kr2rHn5W1GY9w+GZ/zlsVUQHtihf1znkqiCvg
	PyDmeKCPtReGxEhv1IL27d/ESU2/Of+Eh7DjmLbF+xKP2OD2IOUzMUCTlkDn2TKFBVnCv0R8B0P
	7d4y92Vjs+0ivxf5cZIQkMajhiJBgpjnmK2qj3+qjd8KCLfEJpRv/B3xn5AR3MbUVRvUc1ra4y8
	1AfM3lS6Oc84V8P5e7Hv44GQrIwziqxQXi5ZWDKA9PhxIroHyyETaMB2tnu98yr/DDVZ/7y7Sox
	0d5QruXc0YcAKeepgPgLAJztqmDsWCXxJsNb4arMjaGpoPO7AxRFN/o8xV7pBHfFwS3HpDMSwfm
	t6UGYPZtaroXbsveYRjN5tTboWHcK2vVXFg3l8nc/U8GOv7N6CEUwsiqotlzZ1FTX3MaHlrDOB7
	pnlhyGk8xJKHUqsxfOlRwrZG8ZGcyVnYf4yNZfJMjSwF2euCNevyvvlVkufXKezCZUJMDwH0YwH
	SBq1lIbd6csKEcx8F5qL5PQGOPwMVKo2SZAWoR87rIEWj2huDCwya1rrgM4cjY3BRpxOB7snUcz
	/Xmj6E0dU1ArWt29vJkwVullqBdAbOOY6sAkx
X-Received: by 2002:a05:6122:1796:b0:5ea:c77f:2f2f with SMTP id 71dfb90a1353d-5f047b6b2d3mr979771e0c.4.1796700084476;
        Mon, 07 Dec 2026 19:21:24 -0800 (PST)
Received: from [127.0.0.1] (251.204.73.34.bc.googleusercontent.com. [34.73.204.251])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f01d39fcccsm7506895e0c.6.2026.12.07.19.21.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 19:21:23 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Mon, 07 Dec 2026 19:21:20 -0800
Message-Id: <DNF10UGUPDMO.1SLSOX2TE0UYW@gmail.com>
Cc: <andrii@kernel.org>, <bpf@vger.kernel.org>, <yatsenko@meta.com>
Subject: Re: [PATCH] bpf: Mix the seed into 8-byte resizable hashtab keys
 before folding
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Mykyta Yatsenko" <mykyta.yatsenko5@gmail.com>, "Hao Peng"
 <flyingpenghao@gmail.com>
In-Reply-To: <7ffd744b-3cf6-4ebe-a02f-228efb81e1af@gmail.com>
References: <20261130140332.80373-1-flyingpeng@tencent.com> <DN92K6ZOESRF.3F4B146XQP25R@gmail.com> <CAPm50aKE55mmQ6wmaJVcJxY-e+TK1N9p9CEwFu==aadr-NnKsw@mail.gmail.com> <cd92450a-b149-425e-b4f6-397c1d0479e4@gmail.com> <DNASSOF0GVMD.AAPF3FCZ8AHQ@gmail.com> <CAPm50aK9vG0dzsn4J-LeC5BFt2d5R_Yy=wnwgnwZqpTUaa2ckA@mail.gmail.com> <DNBK9GX56BRZ.16TYM14YSNPSF@gmail.com> <b90f47a7-4547-4656-9b72-be3dbfc1b2dd@gmail.com> <DNCIMB13WU4G.W6ZYJBTTNF5O@gmail.com> <7ffd744b-3cf6-4ebe-a02f-228efb81e1af@gmail.com>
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

On Mon, Dec 07, 2026 at 03:40 AM Mykyta Yatsenko <mykyta.yatsenko5@gmail.com> wrote:
>> Could you do one more experiment and keep 6 bits of the key instead of 3 ?
>>
>> 	u64 x = ((k >> 6) ^ seed) * GOLDEN_RATIO_64;
>>
>> 	return (u32)swab64(x) ^ (k & 63);
>>
>> Then 64 sequential keys use 8 cache lines in a row
>> and hopefully hw prefetcher will do its job.
>
> Yes, it does better on seq 1M benchmarks:
>
> keys  max/nr   xor     GR swap (3 bits)   GR swap (6 bits)
> seq   1K/750   81.98   72.49 (-11.6%)     71.84 (-12.4%)
> seq   1K/1K    81.47   72.80 (-10.6%)     73.44 (-9.9%)
> seq   1M/750K  77.00   47.26 (-38.6%)     62.39 (-19.0%)
> seq   1M/1M    78.07   48.51 (-37.9%)     62.97 (-19.3%)
> rand  1K/750   66.62   60.84 (-8.7%)      60.27 (-9.5%)
> rand  1K/1K    65.98   58.28 (-11.7%)     59.31 (-10.1%)
> rand  1M/750K  20.93   20.27 (-3.2%)      20.49 (-2.1%)
> rand  1M/1M    17.98   16.41 (-8.7%)      17.10 (-4.9%)

Nice. I think this is good enough trade off.
