Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796152707;
	b=UtBU5H7eM74W9Df8WkNSvCDVOo7itnQSjaHOSPd5Cx3ujAmqp6gMfBZ4qAK8wQ7rMeyI
	 Zp2v6AWoWCeA1kVLsvUXZ1L/rQO7vFEPdjWANWCkfEKyM8hcySqMZx6AN59DxzdWB8MCw
	 7uTuU6VojkGIGBcheROv75hmh6e2SiAdaubdk2UPbBUGfYsavOJfKz40NAY14THvlyoNG
	 wiZWJP7wG87CtOpg67An8Fqt1rL/Z3Hs58TQieIoSNpfgnc0Q9lCUi5e+ha7hBUh3S3k3
	 fmfhyM25oHZBtgR7rbsJgfkQjPQE1RfJbXDzs9q00satne1Y94kr7m5qeYnn+iCk88Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796152707;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=9L/siGQaeT5Xaih5QD6H5VABE0sDzkYlbnSCoXnJ+3A=;
	b=BCY1SMIRLoI1Yox1nFax3ezo+WH8vgondvF0AhIcApDpFvfwUm+h6M9puYnKa0WiCXyI
	 ecpBTdh/fzwodsQmU0gWXF1U94vpj+e4fy5Q22+VTN9E/n0nJ2BkhKQASNskMKYzXYJM3
	 5BknDv9Rfbydxy3EO1JMmjWI0mPR0FszKQabOzCr/uQuVEKW/zpBtwxKyVpb5N9nXNfJs
	 TfnkXBymzzHykxmhMi2e+VjzCDz3RXZpd3yWKSkIZqPM8K4HaKEUEfwDGJ6ibLWCiT2Zw
	 WFtsI9KTVOV7PbZeNGPXklJw+zdDBNz9BU1+OBMG7GANS4TzcAbp3BONU4wbFj3G/Aw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RA02QA3n;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.181
Received: from mail-vk1-f181.google.com (mail-vk1-f181.google.com [209.85.221.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6208E606A320
	for <bpf@vger.kernel.org>; Tue,  1 Dec 2026 19:18:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6208E606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RA02QA3n
Received: by mail-vk1-f181.google.com with SMTP id 71dfb90a1353d-5eaf169fe3dso4286357e0c.3
        for <bpf@vger.kernel.org>; Tue, 01 Dec 2026 11:18:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796152706; cv=none;
        d=google.com; s=arc-20260327;
        b=UQvnuaPQU5hi3ZURtJ0NELQQAUftS7BV3sHURNmTyXZC7fh5SpcOdxyaR/8QydEt06
         bgGh17Q4VLZ7DbrPSdh4kEh20ht2cJF6sKxWfyPO1/aap2C2s6aRuSwG3MTvZet5cZMo
         H9Jc3zC8RwqrvCrTTeru66WGtK41Yy10YH/znEm8kbjNmwcN3C7h6Q5PfP22fcaOTXMY
         5oVHxasDV1Z9AYt1avYjMcXb/duVGCUC86fhdOa5ZETQqKeL7JNoXl5Ktq598Vlqhe+x
         Vh0e+Bz5TlRwtP0J0kxYoVE2jPAPRxHCWJ6cYWYFzWywBfiFwgkV5dCjk4vqqJKwVtOz
         9zSw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=9L/siGQaeT5Xaih5QD6H5VABE0sDzkYlbnSCoXnJ+3A=;
        fh=sexgULrb7P6HvNoNRtO7KqbQ0nAZpTgTMWMuvov15oY=;
        b=r0vHfWdZLWnuZLUJbZTHvIj1siwcpy9iCSSrGLTfIFhpIMGyPInEagCj8BlP6fv/Cm
         ooAdOEuzf0mRT5CaydJzY7BcBO2Pqyehc6w5R7IfMGBmQciTR+QTcXWrJfYaFDwF0++N
         fzG+unnSD2D5EqOQIVkEECzUcwKj2XoXwpg52i1fCmBKyYqJx21gWkJGFLpX1A/fg/v6
         AHed96hRByqlx9GqTfedf76b3boUCYUdzIKfswqWpuuHxTisQugbssoxkqUAmhNLem6d
         n93Oj6by9yizTvgKX1EPLCQKSU6GLFsN1r0rmshnfvhbrE0hYyjFPzvu8ZX/AYCb9yPt
         F9aA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796152706; x=1796757506; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9L/siGQaeT5Xaih5QD6H5VABE0sDzkYlbnSCoXnJ+3A=;
        b=RA02QA3nKwSIPhk0akC8dKf2dN1nBMkuq4SxvM0NvvKDBzVvByEAH3gF6h17l4kafW
         6iV8UsI8AZiDD6eYyjGf6DKcP+jy3wN0J4SeQBmyzk7NzyLlKeoprvMvGxzTUDC8S/c7
         VynaVYAWRO63Hm/LYMEgiScYA8XDgrWfBD2YfN4JHGAh9HROEfjcGqdyRfONjxzKDV+E
         /nOXn/Plw2j/gm1XSOIKOLEJQYxQFcxUb0bz8iX8A5VIknEIJFgKjrHLMk8piT7LXf6O
         ZtB2MtS4pVWLDnm7cx2Put6m45HiR0eZ7vil1GyhkOwyqDgPxGiYmQU2jGVGiNnvdmGQ
         Avyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796152706; x=1796757506;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9L/siGQaeT5Xaih5QD6H5VABE0sDzkYlbnSCoXnJ+3A=;
        b=UWjaBF1PKLVlSlixdu1bZSew1yuLxUgz4vJEaLuRlHMt0nX+HU2qPUt/thI4QElTj2
         c108ZApyuavp+OGtJfC23ZG8wsBTLZGnoZH2GRXlGYMQNnpNOW+pR/n3y09rNLpSFO6W
         0ZqIxvUj9rVvbpJ2GzBN4DrZca+ZaaiNi1N1YDTmqpztLs/oqTJlNoqMkvYhw6bjUx+m
         pBwgdwOnaYZh7l205BW/vZPCQP0am7Y+AxXmSaL9P+sNBsi71LYkij163OD24mxDnNUF
         7kQXBNWxpv9xv7YqJO4UZeifBLoS8SfmRrC0D73PfgKj6HX41yuKSiKKZndIJAwjZo1b
         m5Gw==
X-Forwarded-Encrypted: i=1; AL+hErGK351kR9EehsCeSFRpZk/JcZriO9I67/Kh5WofFXHnTBUC1mDaeT1v/4aLBxWKijMQV+8=@vger.kernel.org
X-Gm-Message-State: APuU4Z/YBWjatWedZTprCnGRkiEIvc/7CHmsRrMOWKAbS737O8Qb3xbd
	ijLPvU2ZPInvTeVrsvINBG+Nqz97dFH1DQtcUJdWd56eCVeI91vrPsJwtdx8i7j9IFbrnr5xsy3
	err79bq3ZhQlps4iWK4FYZP0pOW6tmoE=
X-Gm-Gg: AZFdTZdhlcyYrn0vqbyVLAAcKPIw19MLnRa0v4QcwMMYv0KvSL8bqGEcLYAAtMlgrv4
	i8lfvspmabak4GuMHIM9HBWD6ZVGFyK92baGqy2cF6SYFwsPxKNth/EVZZDyOXnqnOAycvY4rfq
	OxiMTEn+kU/q+JbzoQFDgnOQ/Ps9i+Ljk9mZKxqW1IY9dCnhcRy9yhUAabBdm4o/KaAhCa416FZ
	gOMtt3ytZUzEO0P82OxgJ4c2L0LmyydGHIlrGX6A4hmom+8+GMNS2bEzzjL6Ee8nMBX+sHXB686
	hRuRAdoFtMd/VKpzVMcffXfRYFT+tUs8jtF05FxC60rNg4P4thw1vyocPYI1VnMYmJkp6nNIBoI
	rj8QTiQhCKc7H1M2eju0my161DePSAZdkAEIl
X-Received: by 2002:a05:6122:8b83:b0:5ee:28b4:915 with SMTP id
 71dfb90a1353d-5ee8af6044fmr25576450e0c.19.1796152706296; Tue, 01 Dec 2026
 11:18:26 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261128001825.38905-1-rzn.tom@gmail.com> <DN6FH90QBQNL.3TQOK2LID5S8D@gmail.com>
 <DN932NX9YHGW.1S2WTU00TNYIV@gmail.com>
In-Reply-To: <DN932NX9YHGW.1S2WTU00TNYIV@gmail.com>
From: Tom Roozen <rzn.tom@gmail.com>
Date: Tue, 1 Dec 2026 20:18:15 +0100
X-Gm-Features: Aa3M54qC2384MjtS6PPiL-1nwiUWRZHZKAwt7H6KZbWT6jCSFePLIg20zu_gj50
Message-ID: <CAO0pjS-_P+0gPviSSHb1bNnuE618jPa+OH_e+VqfxZrsG7wf5Q@mail.gmail.com>
Subject: Re: [BUG] bpf: hard lockup with ringbuf used from NMI and
 sched_switch on hpet clocksource
To: Kumar Kartikeya Dwivedi <memxor@gmail.com>
Cc: Alexei Starovoitov <ast@kernel.org>, Andrii Nakryiko <andrii@kernel.org>, Thomas Gleixner <tglx@kernel.org>, 
	x86@kernel.org, bpf@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 4:41=E2=80=AFAM Kumar Kartikeya Dwivedi <memxor@gmai=
l.com> wrote:
> Tom, could you try the patch below? It's not supposed to the final thing
> intended for submission, but to double check whether it fixes the deadloc=
k you
> are currently seeing.

Hi Kumar,

Tested it (on v7.4-rc4) and it indeed fixes the deadlock.

Thanks,
Tom Roozen
