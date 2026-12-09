Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796841416;
	b=09sQ0ExQ56t4bis75iszeVJ4vlg9nrLTUmHHFRRhmW5zlF1xY5VKpOfrEBOcVgplWHj2
	 ZpC+0jvkMpOTEzIfrvFo13RJj4r3vh1uPoMeaYnqhPpn0TxGP4NNNtdKrcq6bP1dARMd+
	 UD9qblHG9DiHIng+UFgPXg8CNYMMgDMABf5iYwHwciHZFDcZW26uLE1LTyfLYmC4/B1kn
	 TqR66W24DU8zp75D/zZPre6b913cXeeLelmxMLFZyCxBgdyNGax8HWcQ+Fv0Wqsb/EtMp
	 /t+/Tyyd+f4yuwI6GTd6YbubV2PZg1TRy4OEpu+8oIJuVymvcKYAVvvsh22beSgvIcg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796841416;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=Rm9cXYkaCOU5Z1CGqm9R9EvWFLXaHmnwwXAnxNyN34A=;
	b=un1JEthjFwhyO64MLaRENGkcTQVDRW39LQ2a2kTsP695uLJ87Gs21bdAf4JmBuGzSHtR
	 FXWviTShYP3lSlIV8WouXSXHGFhMLV5uIO1qsUUmJR6248meBlAssdf0W+AviFvRU3zno
	 iYMt/wjimDk9WncLa+REWLC3mn4H7mgSR0X3BGJ0qr2LUWcFv2tasnvNrN8vMvCPsIXER
	 8G5/Y4ET8VltRyu4bGUHjCNjHPJYO+uhc9YMQ6bieTjwkIES5uKQn3QRu6A8btU+Pvr1A
	 azNE5MjAUPs6Nl8f13w6BVSXv4IPWuYNow8jP2cmPjjYETeUa1/4zyUk83f8J2BpyXg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="gyi/z1xa";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49425606A31A
	for <bpf@vger.kernel.org>; Wed,  9 Dec 2026 18:36:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49425606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gyi/z1xa
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4a2153c8525so8902475e9.3
        for <bpf@vger.kernel.org>; Wed, 09 Dec 2026 10:36:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796841415; cv=none;
        d=google.com; s=arc-20260327;
        b=Q0J+sgS79KYvOblmSej0oqU4znGLxSlUptrVubPlEqkUP7MFj8u4+FSyfEp42k+cAe
         ML7QRarlThDBt44tNutPR1R+mPGJo/AVymD3ZHLHK7yy3HYxsOquWVInNKgFH711UqdW
         weL9Ge5J30Hsy27YPUglPsjnYOXHGSQA6k7JmxOJhwFbXivzLGiz9lb8b/mgDbXdUQXs
         D81I+RS80vEKknUAuRCctdY7drMmRmzOW0IRIIB7YMemEgfnM4jeHwlLLbzeYjSZo6e+
         iT9EOxjfUQmBbIQki4O0tePNQh3xMzbdX9adzWN1AIu1BCrRq5OMHh1bbVSbkr6qIHV/
         Sxhg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Rm9cXYkaCOU5Z1CGqm9R9EvWFLXaHmnwwXAnxNyN34A=;
        fh=PebJKIeil1JmAcg1Okv63OQDhTgV5UMG7yX5zGPXh8M=;
        b=ibVrScbobL7705YmvYfW8QXKtfXT74FsdC7avcL5iOyOSy5/FuOzCQiaBqvzcnE6pT
         pdlo4aiMJTSuyMwF57a3fDMsv/WLGH8FgUnrixmR17C+nGEgSI+DaaI4c1sjlmC5+bXg
         xb1CEkQBRtjOa1flZ9MQd1QcpHCM1y+wRdGczJaXXT0o1Y2BnDBQgiKw6f46RjnNBnNc
         pqA9tU8OHOjv/irYVNiMei+hHaluRDmEui3xN1meuklx9NZG8VeEFJEl2gdVpCIbJa1S
         dcARgN5HuVuPv15rKEV+4mkDz4wvLLpqKGxU96bjwKIayCTsztl+ieHYHJaB90hhqXxH
         VBQg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796841415; x=1797446215; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Rm9cXYkaCOU5Z1CGqm9R9EvWFLXaHmnwwXAnxNyN34A=;
        b=gyi/z1xaRWaNWdlZuVsqaVnfv0ot1MyBeMleJg5B/5wpO/RJcL5pvwQ8aRJwZ1qkxH
         ejDHi5C4B40zsYlgwrqjH2p4JBm7+qDeb2v9TOgRYAmlYflK09RYjRVBjmZdBhA7DIWc
         OihiyYAd/bwMLQ+JG+vs9EhIIauDIa/Kf8NramO0FDaAvr2zeIoKNTd2ixLbg3VGX/15
         R3TW56mciPmhGSEp2hbtMNcbZ4TtU2PbBuhONmqsHy7Cxdi0Vm3/I81IsLBP/kcFX+6C
         1XVJjznmTq/ZJgR/ER0iE++3mtoc1/J2p+FDc5TO/stb/vo1qV6zFrcWD8IWEglhGJv6
         96rA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796841415; x=1797446215;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Rm9cXYkaCOU5Z1CGqm9R9EvWFLXaHmnwwXAnxNyN34A=;
        b=QFioTcV8r1AilZ8kLoJqVvUn7DAJVgEndl4iQ1OMvMOkf7JsQiVk3SUG0X3r+pGfmv
         sglRM6vzzvSWwm/wxiZVhmbl6wd4ExZRsSEuGrM/JrIo2rXXYLXSp+JYKmY6hx2EPVKn
         KcBgQuznW0VVHwEfHMJW5gH7Cvf55AxOETWz6H1lycUINAaNRU1K5iTdy0vi0U7DQogT
         lZAQWH6s+zZaUJ6HuoXYXAb9/q4vYfyki0ngQWujde/CGUCNpnpmjojSLO/D+rS2h7Qj
         QmoI/tIMIL3+DJc8VaUXi28Y5tgs6FHPnNdNIxFRiUiR/qgoVGYKLT+98Pd6aWxrBwyo
         k0aw==
X-Gm-Message-State: APuU4Z+zj1pPGbCpojjA7tFHst4fi9FYfZ5jAsLqY8J3WpksXHSu5ycr
	7wEcMmij5vNa3LPK3GEZcFYLV8JRdZnmwErdPiwFFqZAQ6CoBJYwznlmL2qI0S5G8xvkB+7Kt9k
	mQTCIxkGiV2s0wRghQNBGfRTP8pAG3Ao=
X-Gm-Gg: AZFdTZf+zPc9bsF5cOZw35fzUh3SmR00Gbsg9m1qDgB/szSU5gSzkqXHZfBmrZTkh1O
	zaQELaPGHtLS5fPHEGaC+g81niH/oU6kYuNPUUZOqTf7Sy/52tnA5pDR1pucsbeCqfH+8GRDNBR
	p/JyFzK1aGL1QNWCqoLvyFIicBtTL+8cVPZt7Jm+nCey4kCnDJsTDUuJAhYnjwv9qBRRKdht5Q4
	BQhIzbwTENB7k/AyrKd7xqQAFFRaIhe5ul/SZyD2wCe52pK/6RXoq/evU5nnpQxrb2hb/bJTixQ
	IQIw9ZkSLGIRE/7e8Vrcr8k4T4j9ZZfPWgIuX57JcuHMqf+7CPEs1jq7XwLqUjL96rQlivHzxGq
	IaUL8rYjUahQZwyz/r+N7gLDkhm/ZC+0jUHRxDiUoqHf6Ayvxcm4vp0Js/iGdxVGODwfkNO2g4o
	VA3MGxbqc5uzOJDe3fYA==
X-Received: by 2002:a05:600c:a309:b0:4bb:a9f7:681 with SMTP id
 5b1f17b1804b1-4bc0ecc7b29mr57204745e9.3.1796841414453; Wed, 09 Dec 2026
 10:36:54 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204065906.1256-1-denghaowen59@gmail.com> <20261204065906.1256-2-denghaowen59@gmail.com>
 <CAEf4BzaYgGrBnLxRGnjeCK-gEUb7X1Tg8NpHpB4=9P+SrUSUrw@mail.gmail.com> <CAH8Ge91mRo-jSJ4LEg4vs_UwPiwVUX4vQWk2xhizSHpbt8pP+Q@mail.gmail.com>
In-Reply-To: <CAH8Ge91mRo-jSJ4LEg4vs_UwPiwVUX4vQWk2xhizSHpbt8pP+Q@mail.gmail.com>
From: Andrii Nakryiko <andrii.nakryiko@gmail.com>
Date: Wed, 9 Dec 2026 10:36:42 -0800
X-Gm-Features: Aa3M54oEBluuhkVjrpsrJhzIvxjV2-6RoYyPXktXvNVLAGE2owtwT9jJgG8XcMk
Message-ID: <CAEf4BzYqC6rbvtqn5HDsHM5mk-GAB+y2E75BKU6rxDeJhPSCUg@mail.gmail.com>
Subject: Re: [PATCH bpf-next v2 1/2] libbpf: Fix integer matching in CO-RE relocations
To: emerard <denghaowen59@gmail.com>
Cc: bpf@vger.kernel.org, linux-kselftest@vger.kernel.org, ast@kernel.org, 
	daniel@iogearbox.net, andrii@kernel.org, eddyz87@gmail.com, memxor@gmail.com, 
	martin.lau@linux.dev, song@kernel.org, yonghong.song@linux.dev, 
	jolsa@kernel.org, emil@etsalapatis.com, ihor.solodrai@linux.dev, 
	corbet@lwn.net, skhan@linuxfoundation.org, rdunlap@infradead.org, 
	deso@posteo.net
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 5, 2026 at 1:38=E2=80=AFAM emerard <denghaowen59@gmail.com> wro=
te:
>
> On Fri, Dec 4, 2026, Andrii Nakryiko wrote:
> > should we just special-case "char" or "* char" explicitly?
>
> I checked v2 with both BTF signedness values for plain char. It
> matches signed char when plain char is encoded as signed, and
> unsigned char when plain char is encoded as unsigned. So the match
> can change with the compiler's plain-char setting.
>
> I'd move integer matching before the common name check. For the
> exception, I'd special-case plain char only: if either BTF name is
> "char", require both names to be "char" and the sizes to match,
> regardless of signedness. Other integers would still match by size
> and signedness. That keeps the bool/u8 and long/long long cases.
>

I think it makes sense

> Does that match what you and Alexei had in mind? I can add tests
> for the mixed char cases in v3.
>
> Thanks,
> Haowen
