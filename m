Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796518643;
	b=z4RNBcz4gJrP6MalrbmHmE+66FMxvVLKzUcmJZDDqjKfJigFAeFHGkJVM0sPGCEqOXws
	 jnJZltTr0Gg0Ig+FZhcVfZtuGoZu+sBX3cBpao6dhAEhFeNsqznpFHSfkvo+Yt16fjyrS
	 9fj45ze5m8nPIwZxUeCbEFYYpBznDxfeEirgU7n2GAxe3IAHV+wiJbdLlJyK87AMbAO/2
	 HmlncZLSpN0IgXTANlx7KVFprICjaWoRRKRDbM4irJve3cZXBELy8YlqNB6VnqVPDEToB
	 +MtZFa6ojdbMn/AFj0zrqrV/vaJH8p8k1z+Y6EqxZLZJQz7GAR//nWpx1sDNuyQ3o4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796518643;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=1VWo0UdJFNyfFFfQWdgKNVgG0UxhG9aF2SR6SH+YETI=;
	b=mBH33psa3g/Hwe9qQdfsA7cerm59LjV6V8Hxu8yfHP34sJO6a8opmz9ncPwlX4yGrMgu
	 E3qPP+jLhgxl2MWbgwF1pUplQY7AZXFj2QCNmpFvUOmHACy127mzUKk/AFqfB7HUbb79e
	 4zzvnAICKX1JEi3Chj4Cj3Ym0NmfPUJKwxFlq0ZCjN/DeEHh5N9M9fZ6jVSksNFGK86wi
	 up1m7WkdfIO1rmPJTx7BTzOiIu0u05QYuOGhUfwO1aYYKOp4F6iDFamFkjG2S/bKQSBZc
	 XiD6TrQSIRgxi72Tik9SwDtQjm5PbG7eeAFVuwc/f2Fu5J8z6iMXWpErf2svFiTX9Tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sjd2qGmk;
	arc=none smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54F1D606A31F
	for <bpf@vger.kernel.org>; Sun,  6 Dec 2026 00:57:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54F1D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sjd2qGmk
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8c6c06b3321so1404920b3a.3
        for <bpf@vger.kernel.org>; Sat, 05 Dec 2026 16:57:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796518642; x=1797123442; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1VWo0UdJFNyfFFfQWdgKNVgG0UxhG9aF2SR6SH+YETI=;
        b=sjd2qGmkw2vHxdRVPJhtZ6Zp4XPrtKy1PSzmNzwsg6JME38TWVM2jS6wJTZJGPuwEs
         VRS04GmQzB9OksbYkynDZHlO0JVzQTh35mYcDvpnEdHglaOmAecnyJ+/8UY1LS2UQ1OY
         3hDBSgrkFLEAswtUnrMkrfeHFWVa7UAglJviPjFYV3/6E9B0KSv8BMQlcPZrvFvpUV+f
         NEpqUp1w6QczmMZ9Z/8/DHCe+O5PoS3GKjcOwVLARx6ba/F9V2tt/ohOws0IESNxvfID
         rohwYep3ujOav6nr3FpnfiithPjOWg9HIwofCnN/LQYiZKdFk/KHbSe8grP9HnCNeViY
         e1lg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796518642; x=1797123442;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1VWo0UdJFNyfFFfQWdgKNVgG0UxhG9aF2SR6SH+YETI=;
        b=VV99i4+tLurUcdJRb3fR0zDIiCxuq0BwzdL6FhCkSDCakHBhfTl40Z30F0ulpsAXds
         lSoo7oduCGEl3TUKpZfrHPtYfS5W7ojeoLOYulkZQJLdguZB7pu8BQ0XT7PWbl78EJyH
         mfsnp+Ln2LjDh25SisimvMnb7TObVf3pJJKeKb6002q9N3jGh1jUCUOUlSzBOYIGiHS9
         rHvxbwOWr2IDZkb9kSQNW3+BWPKfdcoG7sidZtrVSZUcrztbAXkQksWf+RzsLmsSmzxA
         J4DogLzLK6MBAclFGFpfNrKkU+ZgcFhU6P5i2jsyD9y2mRZEcy5tHVBSK9STIazN4UdA
         AKIQ==
X-Forwarded-Encrypted: i=1; AL+hErHIrBl+nDiCYP6R0OLykCWvHWA4V4DVYjLaiY9GyNRQ8xpBmCa5o+W/wv66lMbBsihKRio=@vger.kernel.org
X-Gm-Message-State: AB4q+uHu019VzmY5dza4Rt/UVXHQuqlVqFOCQOMM0EQeuFM8epShVvDA
	Ei9786YpuMkoniINWGdUHue4OIK2zPmDNrImqIiCQrnVZWG9rdkRJy1L
X-Gm-Gg: AZFdTZfVE5QqZmxRaZ6FqNK9bWxRIWxH0Qyjs88ZIOfZxvZ5grI8ZlrSPJ+s7FQXqhb
	Eiy1rWathGsaDohJiE/qXO2zlI+956koQOi67FuPWSQQs/qXIg4g2PgDsidxBqmKLdmWEFyjqr8
	ph4GrxDjFrywXnaWUKMWjZR41bCCkAV3glNpxuC3CEN7H9d/YluX9rvo0PIR50MwlCrYJDTLcYC
	L0VeYmDr0U4R06vBjRGYNepV0yqW2mQ3rdX1rRgwjYvQnxmopRGeFB+M8H5aFyzd5xWoIClswh8
	5feZyGinZTb3mx2X4OtVBp9fGgFmkSChyA2TmWIwCppna8RXWfoj4hqCQxeOVSE1aGdSqC6VDnx
	kBJKeeXfb510/TbSCm1ukAEhCg6wVxBI7x0k9WmxF0dPBuOvbK5xIgMec9HjZteHkefbC3tB31f
	lgVjkaw76U+YaFXvi8Taw/KUdMUxqkDmsL6lNesTkx96rl9br55hJOVe1CpSjc0kNJWbjdIDUsT
	dOkyqbJgR211TVrECcQazOdeCtgkvjYL7xuOJ9/vBLfxr+iw23+npOYQFp+c49I7wWEU/t5K7WM
	HTa/qo06GIt1Kt0tHlxbcbGgtCDK3uV1Xh6mznXeZ7N4efEYPLC+/rezA716mNJofC1VvsXF3XV
	h2CIi+uRpXXQI3qZHJbmCuyk5/o0b4F75cXc=
X-Received: by 2002:a17:90b:2682:b0:3a4:b0f3:6597 with SMTP id 98e67ed59e1d1-3b5e047a456mr6090750a91.0.1796518642337;
        Sat, 05 Dec 2026 16:57:22 -0800 (PST)
Received: from localhost ([153.61.198.253])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b6166ab02esm3063122a91.2.2026.12.05.16.57.20
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 05 Dec 2026 16:57:21 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Sun, 06 Dec 2026 00:57:20 +0000
Message-Id: <DND8PHZ702N0.1O5FE7F9TWUN9@gmail.com>
Cc: "Daniel Borkmann" <daniel@iogearbox.net>, "Andrii Nakryiko"
 <andrii@kernel.org>, "Eduard Zingerman" <eddyz87@gmail.com>, "Kumar
 Kartikeya Dwivedi" <memxor@gmail.com>, "John Fastabend"
 <john.fastabend@gmail.com>, "Martin KaFai Lau" <martin.lau@linux.dev>,
 "Song Liu" <song@kernel.org>, "Yonghong Song" <yonghong.song@linux.dev>,
 "Jiri Olsa" <jolsa@kernel.org>, "Emil Tsalapatis" <emil@etsalapatis.com>,
 "Ihor Solodrai" <ihor.solodrai@linux.dev>
Subject: Re: [PATCH bpf] bpf: Order map writecnt against frozen for
 read-only maps
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Zhenwen Liang" <zhenwenliang@google.com>, <bpf@vger.kernel.org>
In-Reply-To: <20261205204758.954959-1-zhenwenliang@google.com>
References: <20261205204758.954959-1-zhenwenliang@google.com>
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

On Sat, Dec 05, 2026 at 12:47 PM Zhenwen Liang <zhenwenliang@google.com> wrote:
> That brings back the issue fixed there, where the known scalar "is not
> guaranteed to be exactly the same at a later point when the program is
> executed". It needs both reorderings at once and was not reproduced.

So there is no reproducer and it's all theoretical.
Pls don't send fixes for bugs that you didn't reproduce.

pw-bot: cr
