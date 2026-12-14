Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797238988;
	b=GWuABgROAZCST6+X5NiFT2QBekmGYseIsQpbrMS52RMOtj8aZmb4lOoSh8z/fe35QgY4
	 LoC5KZCMcSN6NxCeeevy84mi+Dz1QbOgMVHkFI0ez7M6bkHL7n8tEY3jzTdBgDl9FYr6W
	 2IkFszdsi8ylq6H9vznF5A3he3v9Sk3bVGCVgktZHkoVkIi0ZnwUKghFMXGcCv/bzcX6f
	 RNrprfEPmqLZvnpdIBb+0ACjNgntIn2VSZtP14UiLIBdWyuuHCCNKU7QHJULXGGtSnhEj
	 5vWaMt596Zov7yqXV/mUV6Vk/Hb5A8Y6iYkIdeIiMeUCG+heMQQv5jMcnLMfhyQ+s1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797238988;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OD90mMj5EV+ics3XGsE7Y4lZ9BwLnVF8GQDDs0ZY3/4=;
	b=aoSDs9ukgHeslGl9AiWr9NrX50Uqjcb372RW3bX8mnwVm7AAzbN39jjdiup85m2kRxYr
	 FH1LVWFVDm2vtOdP0gOQWcU6Wl74uypxoBDvqtHGcaui8YBZc7hKz7S1ROCLPGXzg+ReI
	 xy25j0RAxSziMertQ4KSysT1a/uXnL8wivzGL9y3cTJ/3DqaoUPTXwss2cjHN0MQmBjHb
	 1TXEI7Taelk9iaqiNHPS3NID/v0HXec/iNyscLYT0kgmeaqYb3gWB8SXbST/PUGPguAcj
	 grdHGCVILPE4F2G9bm5o5Rh7Tv8R2gyC+3CLio7/RABPqk6SV2sdPbYsQ7HqJ9Rf09Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=db+izL9L;
	arc=none smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1427C606A327
	for <bpf@vger.kernel.org>; Mon, 14 Dec 2026 09:03:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1427C606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=db+izL9L
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8e0bcaeed37so2324042b3a.0
        for <bpf@vger.kernel.org>; Mon, 14 Dec 2026 01:03:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797238987; x=1797843787; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OD90mMj5EV+ics3XGsE7Y4lZ9BwLnVF8GQDDs0ZY3/4=;
        b=db+izL9L9E9fT1xYj7ZujR1jQ4XYa8GwSXXZyU8sB5zOeCTTYRcsU8a2Urn9s98qj4
         IeRxi5dnJ7cR2zABXXKH0OtntuRUUl09kXMVdhzQC6aROud0UnmkeiiB+2c82S0BvEz8
         h+paKoXwAgHv3+nys7SEKRROmIp0U/hBvQvGmzXKxvCuE10vXZe1VqMzLLRowYaZlGu5
         eSJVFnz8jrU93if/yob+T7873UkttA4nbRX4fcqRfRNjd+7GxbxaaO/OMB6FcO1kUPpe
         43r06wuHb0USLxpZIwMJc/v18s3CORu9r+Dzw/zSbTl7HypxiqM9RXc1qpjTGy4Drmam
         juDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797238987; x=1797843787;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OD90mMj5EV+ics3XGsE7Y4lZ9BwLnVF8GQDDs0ZY3/4=;
        b=I9WKqF6SYQAs46OOFz3PzZOHr8sxm5WLCJ2yTaR8vEVzw6kLowihrM24AZySTrCUKT
         xmigP6/SlLWik5x/oe9RH/G/EQIUJHM53kYKbZUTGqsleJvspPrE/2mBZniMSRNmZHlM
         /kNvjr5OwemBz0KEM+3+doOyK5QzUfbuaHFcwkocHjKfVlyBeZOpFqd1aF5jrYTF7w4I
         6euTVbo2CnLLkEvmJK8SvbrEMGDa8tOEFhBIgAyNjv2l/ztpABmgmKL6lbmOUdeRvS+0
         T7+u2eUsyCXHh3HC3ewAEQQznp9HJoA1qHb2P1/2mKpvA5dsp6q0ojJvt/gDAhhVghXx
         2bxA==
X-Forwarded-Encrypted: i=1; AL+hErF3aj5Zecb2+gBVnRVkKwDU/G80IwYNJxp+NE6cf+pY1CJLdgUGnlgGpETYB1JCKbMLw+k=@vger.kernel.org
X-Gm-Message-State: AB4q+uGWtIShO01G6qxuXyNciLXh9BdICZrHI9OFALKd2OThB0CVBKut
	I4OwwrJxerS5vjB2C6frWA6alBrJsG+gzYotCCgqF7xhugWx4P0m8Owo
X-Gm-Gg: AZFdTZfqPjrfI5WeRX4Ny9ose8W9hmredjKh82GgU8QGzaEmLIFtgUN/g/19mXbX+md
	QJMd8B8M7z3v+3llS23xYsfdtqE+8US8667Bg2pI6AigkqjgJG1BHeLhpIvojVhN4W3mVypQ+eY
	Uyzygyj7ZhKU0lNxWCEHshDDzXURGpMheMYu8D1GhUNPYHMDdRwGFzArOGW6aS6SnCXWtuCSiOO
	yS50x5aPYV2w9x+/P1mh5aNKLGc0AQXzw14K/46gNwCs8Kb26CANvpF9OWyNIXF1pLi/oKn+AvY
	LhMvnp4hsnzCiM1wTiIW1E88hMyHFo62/C0DNE5lfA9YG4HUsRInJQnZdN58qeMDDF9QpO6vWTG
	mU+awEZOH8gIXx5ajBvfX4/Z9846t4vPeigvYR2p7p3fJmtmBKo2tjjZ7pBqMf6Yv0eZ7GljX3a
	8i03a1yl2SGBqcQIj/GkLIHdy0lQEZo7RVYHy9A2r+lgkifqkYDaXlqK/AQunZQe2U36dys2h6l
	JdzbL/uvC6zK6PmlsFpF+IjnLJJQ49f1HqGmfRg9vcYhnFcZn2xc2FAc7Mz+Fi9FNl5jlEjnxsg
	HKeDgNss/e+Q1Dtdy4LJyAdBZvuO84xH4XsILbe9zBzxb+y0bN2hhRyKrz4C+8yqVA9o8W/n5i2
	+BsnS5RUVqEkvnfTv95BJt2DsQlp1FDe2ZtMtfMWOu598QQbPFhJxRlMtNZhaSGI9swm/dpmgjZ
	289b5j
X-Received: by 2002:a05:6a00:2389:b0:8e1:af82:d3c6 with SMTP id d2e1a72fcca58-8e9e9eeb747mr3963852b3a.23.1797238987147;
        Mon, 14 Dec 2026 01:03:07 -0800 (PST)
Received: from localhost ([106.222.205.151])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea448ad725sm2991981b3a.20.2026.12.14.01.03.00
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 14 Dec 2026 01:03:06 -0800 (PST)
From: Aditya Merchant <adityamerchant08@gmail.com>
To: bot+bpf-ci@kernel.org,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>
Cc: Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	John Fastabend <john.fastabend@gmail.com>,
	Suren Baghdasaryan <surenb@google.com>,
	martin.lau@kernel.org,
	mason@kernel.org,
	bpf@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH bpf-next] bpf: Account the map owner allocation to its caller
Date: Mon, 14 Dec 2026 14:32:57 +0530
Message-ID: <20261214090257.30514-1-adityamerchant08@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <4e7cb8ec070224c89d1f14913a8f564894f1d510182bd20ff82b5e6af2dafff5@mail.kernel.org>
References: <4e7cb8ec070224c89d1f14913a8f564894f1d510182bd20ff82b5e6af2dafff5@mail.kernel.org>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Mon, Dec 14, 2026 at 05:01:42AM +0000, bot+bpf-ci@kernel.org wrote:
> This isn't a bug, but could the paragraph about compiling bpf.h on its own
> be clarified or dropped, since the allocinfo output already shows the
> mis-attribution?

It is there because Documentation/process/maintainer-netdev.rst asks bug
fixes to say how the issue was found and how it was confirmed. If a v2 is
needed I can shorten it to one sentence or drop it, whichever the
maintainers prefer.

> Also, the Fixes: and other tags directly follow the body without a blank
> line separating them.

The patch as posted has a blank line before Fixes: (after "The BPF
selftests were not run."), so I think this one is a misread.
