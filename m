Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796123092;
	b=nOq5QuHMjJZYJ7uZytrDyBwtd6bhImwvhiXkPc5vUrsO2n4RAk5zJZpy41KsOHUkQzIw
	 mJlyM6Nwh0s6w1hV+V0lKNq0vJE7J0h62nxqFTSCXe4TlchjAfSoJtRz5QbZDe6cxvqFx
	 oMnD/xRary3By6KyJ4Bnr4QEnTMBUgUsSntIH599HZkSBriiG5C+1cKK0Q3xjusW7mMYy
	 ktpnpIJhEOu+zfmC+HTxFvkGcnWCU3OelKhMaIgpqYIE+1kaEEG9hTMs8LyBT+XZUaAIh
	 Tr5iAZ2hbLk3Pha5RZHk0tfn5Z/14IFuPb8RDbQef5J8AaaFWC8qr1UKkoDN5os8A5Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796123092;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=zwOhsBNNkbBcGI2eUOxS4qjg2dhhOP5D2xs7WepUNzI=;
	b=mtJQS1U0clduwYiZVkPpxvjVXJrtj3yA9YFSrAIM0tm2iJSKVZ/uo0ggtIuTDz5wjzG7
	 ie9uuazVpYDIy3rioyHunKQkey1oUATrI97ZMjBzEAhDyGaH2ZZCTk4BLLCIjgL0o6wmW
	 7/9RegmgT4Wia6GR7mwjOK6zFWB7DalsbI2oxY13mwUTTfVGNPmUGDvVVxx0SFoI7vCqp
	 TX86WUmvII7nlJsz+8cGuImmGgnFzYVnM5BSOPVRRr5Nt3AJaICDFH6IOyvwiExVK2KTW
	 HiM4pQNtIuvbIiJwU5jgiFV4zG5fvVeTO4sDffEPD0pwSiJ9zDZJFtoNJm46SVS6qEA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OYVgZp4c;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.45
Received: from mail-lf1-f45.google.com (mail-lf1-f45.google.com [209.85.167.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DA41606A329
	for <bpf@vger.kernel.org>; Tue,  1 Dec 2026 11:04:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DA41606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OYVgZp4c
Received: by mail-lf1-f45.google.com with SMTP id 2adb3069b0e04-5c154a41f8aso961179e87.2
        for <bpf@vger.kernel.org>; Tue, 01 Dec 2026 03:04:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796123090; cv=none;
        d=google.com; s=arc-20260327;
        b=stC99xqXCib5eUElEfSyi8ohA2RBOE2pSxXYeqeCySGf3nDFMX9ZLVk9AcBbrtlhTQ
         4lBwOz8DD3tzNoxBWggvbkvRyczWEHgTnp5vIaHK3A342t57HAqHWj8+K6HOR9/u0Cfj
         QpQK578vrawNv+fhV41GweyNBYgbpfzkCA4EA4yu9gxhA/gAc7SfxGAjPQkdjvc7xq6N
         OkZj4BnF6e0e77ubhdi/JtTC5hS2TwTJNZosvKdnU2k9/CBfyxUCRmz8jZhBarGKljQT
         J4WySyXZEZY1zWyT1YQnoB96LOkEZk0dHlZtSGXMm13l/INvOG0GTYbmFjrA8sttU/Pb
         B0Kw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=zwOhsBNNkbBcGI2eUOxS4qjg2dhhOP5D2xs7WepUNzI=;
        fh=lAavVLGKEX2elYk6YACwKbF44kdD9ewxF6RaWjDkbwU=;
        b=igPQ32DFyvjYDiFuxzXvkdcZ9rXk2WRYjOXd85y+TcJfePx+hcn5KhcSmwzGHuiaDr
         quJ9c+mhYxuDKqlSXhxaWbt27Rpw8sSuYaQk1tODD+kBO6osM4sVtWd8IVPjQrl0zzn3
         aU7hykfsNf+LGv56zKcr0LthQQIOBfCFQUdwCwhHpe9VW9nUVgukvKyiyyArcya6I0YY
         S/V8i2pxvIw2pq4rGOniDDSEo6YbYWvNs8cijrL4JqD2DeOU7F1TNj1Hne+j/aClYPKN
         9BKDsIaPu+ey5AFzYUbuPFJomypip4o/sRpoz8F5cyfGM5vEH9HFzeS/CZATX1EXhwkM
         LEug==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796123090; x=1796727890; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zwOhsBNNkbBcGI2eUOxS4qjg2dhhOP5D2xs7WepUNzI=;
        b=OYVgZp4cuJ4ig8Uo6+UxEM+q/kS5nxFKioaaFBIVtLJ+ne6hLYV9AULi6L0hZlQ8Bf
         3nPExeXQ1BXO14rCRPy4eiQuFrrvbjKvtBgw0Xwx5mbw4+9Mtygi/AXtV6s0ERs4upCH
         Gi9vwmM6AmMUk9Q49lGTXhUB/NH6X5eoUDoJLKopKOL0JRD/evA/XswJMk5cjOHvGeWR
         2DoD5TPVbxlBrY9T9KJNfwVTlaUHyp/cn4ewmndU7+++SchWJCe55lv33dh7We5BX8pg
         KT83/lMZV93TZwA3KerSC7s/IgYTyNdj1UJIj7fgxAT2F+POgcX8J3CzP+4zAjC4UkOV
         KTIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796123090; x=1796727890;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zwOhsBNNkbBcGI2eUOxS4qjg2dhhOP5D2xs7WepUNzI=;
        b=RQsgLJ5oWfT1LUXKjxjxFmlZI9CrtjHKuqhx90tCn5VcxdPgebhV4qxMirpB2h6NCo
         2+1bhBwgMUxw1EcQD8ZAeugUfhVcqHbEsJCefgykEKYlJf9yT1RUMvjfV3w6aDE5IcLF
         O/aozao/11pIPmMpIDIDggxiBZKkdmdah+h5kiRVRIGOha2lP9r2arfImTsqC2TK2Lez
         5eeBY7j+XaWgaPSBtTIegVtonXgd1Uu5hHp8GWIXUGSVX8kCnvfnDMYUvokec0H0kP4m
         f46td65c7WOU34CNLNKGN37r6yLZ3ppxlfMAmTk5DJnaY5Aqb3riizVelPmENohqoDHm
         iXHg==
X-Forwarded-Encrypted: i=1; AL+hErGnPvKXjVPdixnRZLSn9cf6rB3DiFP+ea1g92I/PPgbkRYWuWZqXf37N2xTC6qXkusTShc=@vger.kernel.org
X-Gm-Message-State: APuU4Z+MHfo75EEB3YJwVm2TYzHRbuqHVo/yqWBFXlHAinynTPpui5Rx
	SCwOjyr5S0jT//Zejx14lw/31GNzehCpH9tdKmjdaaJCcGiY5tPrKkWYIYhHCWsh7MfotPVPtKg
	fA/ST60lSH4flYPmRUm6E8VT2f+AVE+Y=
X-Gm-Gg: AZFdTZdMO5oBxSLQou+RUSHwHP1/D/lXWbbHFzQZrRnWdVGQ7DgIty9nUhcsZAOzXav
	TRvRhnueMy6A9SGQDy706Zo32BVRC15fiNu8pXMrE4zAYuIPCR80GWCjwR3RKlBp6JnrZTEnqNq
	1R/buaD9qkcFxKXwv3O0uNY36QzBk70pErebBKSYaiWx+mU/sj0v/BdBCS3sQ6DV16kmzFVB80I
	nuhkSNzYsOShO2NbnUi+AsXmkYYTnKrYzEbwgys1wKLHODrhRjKnVLWpYGLMyFhbm7KCD54svYs
	u53ojP452m7Bgyya368svxEHFBj4Z1mKmg34CxOvuRYv3Gfjw0kOpV3JBoTzRYgWf6ZDGwmJg3x
	Lxipb/rQ70nFdavqIgRu+F01rsZCD+a6SRiajsMxSmqv2/fcvnkeHlxtK3TkHl4sl06R9QgBEfU
	ibogxDkMLapR5OCcrF44iEV+BbSbBnX0GeFKZPRedP8Sabih8e4lLF2TYj6ViiuWGI9pGglVDUW
	Kt2P4WMECIzlv039DNL1gdSv4qwsTPv2VN431SCWverLwAi9QzP4AwFmyW2/7Ic2kKq0W+T
X-Received: by 2002:a05:6512:318d:b0:5bf:d00a:b6c0 with SMTP id
 2adb3069b0e04-5c1bc78eb99mr14314954e87.3.1796123089349; Tue, 01 Dec 2026
 03:04:49 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201042201.3199928-1-song@kernel.org> <20261201042201.3199928-23-song@kernel.org>
In-Reply-To: <20261201042201.3199928-23-song@kernel.org>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Tue, 1 Dec 2026 12:04:38 +0100
X-Gm-Features: Aa3M54p7tteeQlmj0a3cSz_K8javV2rt3HujXKL8GOv6GvzWiTCBXxm-Y2L0tzg
Message-ID: <CANiq72=aHwWOMrve4AOH4Xef_fRbozuSxr+i6cpukX32ia7ahw@mail.gmail.com>
Subject: Re: [PATCH v3 22/22] compiler_types: Move notrace from inline to __always_inline
To: Song Liu <song@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	live-patching@vger.kernel.org, linux-arch@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linuxppc-dev@lists.ozlabs.org, 
	linux-riscv@lists.infradead.org, bpf@vger.kernel.org, rostedt@goodmis.org, 
	mhiramat@kernel.org, mark.rutland@arm.com, peterz@infradead.org, 
	tglx@kernel.org, frederic@kernel.org, paulmck@kernel.org, 
	catalin.marinas@arm.com, will@kernel.org, maddy@linux.ibm.com, 
	mpe@ellerman.id.au, npiggin@gmail.com, chleroy@kernel.org, pjw@kernel.org, 
	palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, ast@kernel.org, 
	daniel@iogearbox.net, andrii@kernel.org, ojeda@kernel.org, 
	kernel-team@meta.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 5:29=E2=80=AFAM Song Liu <song@kernel.org> wrote:
>
> -#define __always_inline                 inline __attribute__((__always_i=
nline__))
> +#define __always_inline                 inline __attribute__((__always_i=
nline__)) notrace

The LLMs point out that this would break, and yeah: this header is
supposed to stand on its own (please see the comment at the top of the
file), so if this would need to do something else (like moving
`__always_inline` out of the file, like `__preserve_most` which also
uses `notrace`).

Thanks!

Cheers,
Miguel
