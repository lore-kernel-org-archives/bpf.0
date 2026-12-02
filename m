Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796174401;
	b=uAF/jZnoXW9toKCfS73WB84qqt7Ipuz6JgG1227fdDfWgrc3fhbTCHakd+beqbnH3SDZ
	 MB68ZD54PGkcPDY6PMxx3tVE/IqjM3hEoc7zsS33PMWd2Q7b24ynxkXkbLSa5HEU/mkv2
	 M5KUr2KylREl1PCFAU3CNNOH7QKw9Tqhr9z3yHpzEb89mf/uXVXzpE3vfu5u31GeHGfHq
	 BDDjIaDngb2ENWO9WXUS9OfNIASfIuY8nRUlkMn7UnkYimHWem8bA5Op+rvsWm1jKkSf1
	 CM/1JUAHAaSzvykdeEGASyIqve8Chjsu8n/6M26Fx0ZhNZcO9y+cSoYs7U9Lpa5MZvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796174401;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:From:To:Cc:Subject:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=JCjkArb4cAUfeXPE4y33wV1dIAuQV8HPdSLVe9lGx+w=;
	b=4NbNIx+7onGVfqaW043eCCZO6gkwrVWGFJVrGeI2ZCPQuUttHWXeB6RyvKTo5ZrfmpcG
	 7l5FeKXZdGRPKca4aEbWkjZi9eQ0kLIu3rd5CAwZbN5Ez1hR3XYZNC9HHZM62UVEoNCnp
	 I+chLJs6sZA00jlgapI0jGSdIVTxHSfkCVVnoG6cvMKm9nlmABXCdW/5xzelQ6e/wIGlr
	 H8nf3weMyktMKUuFPj/4HEn5vy+i/uzeaPyJwlI8jAGe+jl8g6Nvmqbq87w4L6w8nLXv6
	 +BfKaTS3mFs+pDJkfYJ+CYR3GWmcdx9c44oqhn8SudeCeiV8Vb6eLWKNATmrJqfHnhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PJs9kZG+;
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C835606A322
	for <bpf@vger.kernel.org>; Wed,  2 Dec 2026 01:20:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C835606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PJs9kZG+
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8a07078200fso6587605b3a.2
        for <bpf@vger.kernel.org>; Tue, 01 Dec 2026 17:20:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796174400; x=1796779200; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to
         :subject:cc:to:from:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=JCjkArb4cAUfeXPE4y33wV1dIAuQV8HPdSLVe9lGx+w=;
        b=PJs9kZG+iiAqBqvC03+qc4WpYNi8JJ2PVrxzqnEXI4jp03QeAG5dIhWdUkYHQjOy3B
         i0PTaLzCzgprGljx1tQjuk3sKgNn4e3N0ufy947f1v6Gnl0oG1eztJwE/59qUCkg2s7b
         lWgGvv/H0hhuckrOP5ZIqajRBIkER6IUyUyCcj+5/k3OhZbjASCQpsp7mHEKU5mqiUnw
         nKUozNDPwI2fcdDeNS58TWUsVUv5Ei8VE4x3VlMg6RGI2oevKkhcqHeS2ANG2nUY67Kd
         RYWmCj41QUuh9ZoN39MDfV5xvy2SRLoB3YhIMq6TCKd/b3BPhcaIXvzdt6X5uRpM4Uh1
         MEvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796174400; x=1796779200;
        h=mime-version:content-transfer-encoding:references:in-reply-to
         :subject:cc:to:from:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JCjkArb4cAUfeXPE4y33wV1dIAuQV8HPdSLVe9lGx+w=;
        b=UmgLLM8bRALmNiWgTYueJy2r9Bm15hPjlwNC48Xhfl+OAM5WwMrMoDX6tyXCA3Iv9v
         iXQZFkjSzQtJtAyROW/tyFBd8zUyeO/jaA9/6logXlUSiRpyyNphWCumws7bZLphc9VM
         iCPNUTMkNSZ8T1rZ/l6R4n2pjLC9hI1BZghSBFTYT0Qo15o71NpABo+E+5F/QbsiiprU
         u/mcAR8sSLBv6+XoeKhR0wSgRpxjpmcV+kmu3L23iHsh6yDtoywZdBSJS+DGaLnuujwP
         SRG171fSMiVJpn0zxV5H/CN0ZUd8h5zTugxViaWwTkMBroq4j2ojGB5J3UavXyX2U3uq
         l2SA==
X-Forwarded-Encrypted: i=1; AL+hErH1DlvyVgCI9HF42zOkzC9gj3VSoWkwxWi2MRPelkJmoC1tQdy+vh4HiL8M5H0h9TQNMc0=@vger.kernel.org
X-Gm-Message-State: APuU4Z8GVy98+38xS+QFozPwsXnhIcYB9Wb/u7XNdeGM0bX1bGhoIe33
	lDDOoz+iaCM/pgvw/vPGm0JKMLysv7a+yhx51L67hi7V7vwZ7L0ZG62X
X-Gm-Gg: AZFdTZfelqZ+dnOc5h4wZ8isyZCbFkh9BlYoEw1834evl3ffA9uxXTHpCTtzmEVGM73
	rD+Ii0pibbWppgdCcT2FUI9EHYSfMLY0U4+eSBgReTlxgoYINQz08PffrhfiIancr8YXctSmkxq
	gwYYS5tGlOx9p9cCFe4WhxlrLhi2lO2ccjwk+YEdAPg/6M+edBvQChrSNoLBUm2KDHo/Cfm953C
	nwAKDA61YiFm21E9MHzn9pm3bteAv+iNvYsROs10YAzeI8YEtAPJkspwiG4IDk/O2fda68ZTged
	qzPZb7omML0Nt0YEvRWcbWhJ8XODzRGmJPDlFXR3rZ1sHfcg5IqhiT8v2VVCKA0OFHclPiaqPs1
	2bVur3kMGyhvZRzg0l/GXGC/Prw7ZxiQqQh0IeQ8q4xac1FhTWCGi5MkbjA++UykTCZGmntd8VQ
	mh2VeKEinjO8skriEI9/QnHH2AfhIkZI2MRRe8NqRafCpjkiBnq7M5U/E6D3WQ/XiXwSWQScVgR
	4eNNM4SknIT6AXhyCBf0JugR2VnVKKx9Tia3a+UF6BLTa7oEdkXNgDXdLNF8HHXhlQaK8UzykMB
	hOJj0neJH8SMb/55awNxdY1712M7hk2GRzSwxQhM80mGbJArtqIrGju1i3N7VWLG7P+XeiOHFeh
	uq7kHpc/q6g5RsbeFeV+iqcqQDpWcvCIU3g==
X-Received: by 2002:a05:6a00:b704:b0:89e:a2cc:8263 with SMTP id d2e1a72fcca58-8c8792c35c4mr39022388b3a.5.1796174400420;
        Tue, 01 Dec 2026 17:20:00 -0800 (PST)
Received: from localhost ([153.61.198.245])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8d329855224sm8962791b3a.38.2026.12.01.17.19.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 17:20:00 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Wed, 02 Dec 2026 01:19:59 +0000
Message-Id: <DN9UONU9XA39.1482A0DDDYWDR@gmail.com>
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Michael S. Tsirkin" <mst@redhat.com>
Cc: <linux-kernel@vger.kernel.org>, "Andrii Nakryiko" <andrii@kernel.org>,
 "Daniel Borkmann" <daniel@iogearbox.net>, "Martin KaFai Lau"
 <martin.lau@linux.dev>, "Eduard Zingerman" <eddyz87@gmail.com>, "Kumar
 Kartikeya Dwivedi" <memxor@gmail.com>, "Song Liu" <song@kernel.org>,
 "Yonghong Song" <yonghong.song@linux.dev>, "Jiri Olsa" <jolsa@kernel.org>,
 "John Fastabend" <john.fastabend@gmail.com>, <bpf@vger.kernel.org>
Subject: Re: [PATCH] bpf: ringbuf: add wakeup coalescing
In-Reply-To: <20261201195613-mutt-send-email-mst@kernel.org>
References: <5663e1035f52f0b358710721c1c77e5c73552a2e.1796135892.git.mst@redhat.com> <DN9T701R1EG3.2P5CO3XIJLEQ5@gmail.com> <20261201192254-mutt-send-email-mst@kernel.org> <DN9U4ZGYM9RU.1E1JG2E31R76O@gmail.com> <20261201195613-mutt-send-email-mst@kernel.org>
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

On Tue, Dec 01, 2026 at 05:00 PM Michael S. Tsirkin <mst@redhat.com> wrote:
>> The sysctl assumes the same. Its default is 1, which is what we have today.
>
> If you feel changing that to 8 is okay, lemme know.

No. Not every ringbuf is a stream of samples.

> I mean, I can do it on my box. That's the point. Currently
> bpf can only have the universal threshold, I want to add a
> per-box one, if some box is different than others.

No. It's not universal. It was always up to bpf program
and explicitly documented Documentation/bpf/ringbuf.rst
