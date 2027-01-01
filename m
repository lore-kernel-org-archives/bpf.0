Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798833942;
	b=x5fIvNZx6B+lLjjVwuV4LQKrjYYetanN+fzPnMqRcT5wfWyz8xzSiKvcLJSfCd8z/Kw2
	 PTJ3hGmjwfjSG966sYzwIr+O3kuexP9+d+mDUVf/zCpxav1GvdYDSZ8YgAMcy20okbkME
	 riTgyuW9fJRYCNZiP3HxMABKg8SCoPdOCH6XafJHDxwyG/0jeoNHM4ZwJgOmyzkhvY3jB
	 uuHVNrzNlm25QPEkr3JNf++HcmtAUSMSACsFkW5m5kItOsItu3x/EUdCxbhj2vTGzZycn
	 90T0SNj8CV4RM1MX+NQTsho/dZw35+S/Igk4HaXcWnIXLeNn3q6QLkUNlv0IYFscfGg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798833942;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=p2W02zH0nr4WYZllxWOY/BTTqul5dXUw8lxsqUxcSRg=;
	b=W4H2PVxy2Xgz8AlhiWMxKrQlPHtb39PJrJ8lcQSRSjAIoIadBQJP4T5Ooh3MQ/bGm2Qg
	 EBogOPiwncZmAdhVWTA1V1vZegQhQDFIg9lGV3sfcmoOqoSAJ76RbIW72GZm6mSi/o+3m
	 x5d8vfbvbMQT7xU05ef0od4TMcheqqAmUgEXnwfPT/2GueCIQlzOjVhYDtVk2GSsMEOg8
	 xsN4ZGwGi2+a56ny6BUj5UQ/Aywv3LSLDIejeNd2MiLuDxoxODyCy/qlRDZg4XnRdAq/m
	 QhY6AHhyspTmnKDKM1a+Eta+7TDsxMAZCySUva7xZ7aJwWCqmAwKNBFEcvKderNxiig==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=anyfinetworks.com;
	spf=pass smtp.mailfrom=anyfinetworks.com;
	dkim=pass header.d=anyfinetworks.com header.i=@anyfinetworks.com header.a=rsa-sha256 header.s=google header.b=l21bBTaV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.50
Received: from mail-ua1-f50.google.com (mail-ua1-f50.google.com [209.85.222.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B974B606A683
	for <bpf@vger.kernel.org>; Fri,  1 Jan 2027 20:05:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B974B606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=anyfinetworks.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=anyfinetworks.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=anyfinetworks.com header.i=@anyfinetworks.com header.a=rsa-sha256 header.s=google header.b=l21bBTaV
Received: by mail-ua1-f50.google.com with SMTP id a1e0cc1a2514c-980c4258105so4998829241.2
        for <bpf@vger.kernel.org>; Fri, 01 Jan 2027 12:05:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798833941; cv=none;
        d=google.com; s=arc-20260327;
        b=NJOx9hLPDH3Tx5fcGUnozTko+Wo9mLr1zDLVdhgNY0YfFuylpT41bsIxjXJPaz7rqY
         6SUgrtnkUqzC6gJmNeX8rf+jOEPrCaZpmEXHeBjegw549fiMLB3z8LUgcGMJmTyPNdvy
         v/kKqUspqI3nYB0m0DtI0p4GVioJ59vPkjFZ4XSDis7ZPld+X7HpMqBlS9v79+HxlfoP
         89kyH8NE7z04hgIeEgfPDyWKhM1df0QWzmGZlpespRdUNDxrXl3TefGCtiYUWeM0W9rR
         yLD62u1YTmCjDKNPfMi8O7/Wx4POt+TjZ06WM7l6EwCCvRs6kECBPWecFo1xkEVzK/kP
         I53g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=p2W02zH0nr4WYZllxWOY/BTTqul5dXUw8lxsqUxcSRg=;
        fh=ro9A65k5R4buc9l7EEjHvYWBaQFRhuqiz7+sJCIC3kc=;
        b=iaH7/MlaZccO7W5/r5SJ40WotvE9/absqDBxn7iIMErHypYCa/MKHBttY07BWb5Xnt
         etkEXFbuO26LjAi2rqiyz5qggMouK6ntsje4oOxlPMa2RF/kS+lJV8Ear8ZGba2kw5Sz
         FtKnfyjfNWzRQa2LaMowvyJGMlw+Las9KbgCuUIdI8mrIF8SZJuRzvTrXGLGaUEomBko
         OaAovO0Vd2llY5oS4hO91qy4Z90LzJgtFPT4b+XCj/HBfcPJ8g4/zHP4lSSyZYR+a7IK
         do9FYgZDOzCPsjQ3sjDzjoF+cJJL7LEAuaSh0Qy41GParm5HgO1kRjz5aavEXz6GLDCm
         ze+Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=anyfinetworks.com; s=google; t=1798833941; x=1799438741; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=p2W02zH0nr4WYZllxWOY/BTTqul5dXUw8lxsqUxcSRg=;
        b=l21bBTaVCIVzfoo6PqQ7vxHQqVfGPculDOfjs42yOyHS2mZkZQNAUvh5Na0YXkwFuS
         U/4XW9MluR09L2tUuKY4TI5D9Vid1rKio+jh/olwjTB1JNG5RpXm5U8vLYmTABL4plb5
         uol/3doaNpZaOQDrLXKKFvzzAIakVIC+j/xD8xTatyk9dvJQPzpwS+N90pno8c3HSJz2
         aU1O2humIs8jiYwbXiuCMi0jHkWRu6XnB0LyYXnHHQL/nOP7RyCnRAZGMQ/XxTupgPoc
         Wy3J65jIvNojccHUZwrzudJxysezpmVtag5C+Z140LHPJMNvtw4huymFSLBXkqJ5qkYt
         BQJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798833941; x=1799438741;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=p2W02zH0nr4WYZllxWOY/BTTqul5dXUw8lxsqUxcSRg=;
        b=GyG0IPhX27yfzC1YjMvSifaYgPbZuxmRXCCXe5FkAPD4uqwscr3S7xHOnsvnSvv8JN
         oWaBH7OkLquJ6S3cfHN/RdkLSqF/7MQH9AaW+aFQAKhiTQ7E1XH4eIAW5ynIyJH5z59u
         pffyPAm4DN4yXPz/1cVVyCg2G2YImMubB/fq3yDli7tG5JNXNCNM/GZQ6O0U5MPS45kB
         U8c9KYxP3gxGUca6QDULZQH/SaDQeSvwlEsnCmFMYppRxTwOrJVaV6dghFTK/+1WQgLK
         OhidDjyBWZEaqLdC+C+48K5P5TOcwBqQbhUb1AZusIub2xmEDStNeX5NszCXioXEDSgY
         ksyw==
X-Forwarded-Encrypted: i=1; AL+hErFOHAtkjIYnU4ncW/PyaC2ybc2s2IwyJXW5qcbNibrpVhAbwaoIQ6qODXbLl/E4vdYqbHw=@vger.kernel.org
X-Gm-Message-State: AB4q+uH2dbmFrT77asgOezkUgek5xHI31eUufaHvkXTxe7VdPlrQb2m6
	Cjn+5H9bGQL6SkKS471AEPvPmF+uzWYQ0pgVwGAfvz0DnXuuh+iI+Lg2JhnYIp+0P0xGX7R0F/q
	9Krle7AD/dPvc1qqQEhuaEGAKIu1Q0uSHDYOWGWCQgQ==
X-Gm-Gg: AZFdTZd6lheVBHmJgbEXMzcnCdvoCgGwXKZu7K4GUCW3+0o1IcwG9vr0sWuTOAQr2er
	cgUH8TFk8F09q+N5JugSN1VdsJFu0Ksb+mFTAW7UMICxuUpUN5afeoDu94W8eEH+XLJZAOTMjep
	9uzILnLpLv4kO5K1egVwygIJ0R6NCCH32SW95RlLkRWT+NWkDFjsHg4Lb8Sl+6Yx5nccliSt6eR
	DjO0yHIO5Jso2uvgIVtjr0RY4+inoB/WKqf+dswlxCQEWB9yWvcfzkn/VBaJGQL/MZiVgSJ2f83
	uhw4Dm3sPMwnEHjdUyI4uqZoyAeMdjJzxdUrSRoLrgtKuXxgMjwaoJK409hUiQzMePd2M5wVVwP
	I4tS5Bgl0Dl8IgnVms7BE8P+jDD44EhSu2aSvdAfF7RJPP9dc5GQSvlrKjg==
X-Received: by 2002:a05:6102:148a:b0:7db:28b6:e5be with SMTP id
 ada2fe7eead31-7ddc000d72emr10853535137.14.1798833940804; Fri, 01 Jan 2027
 12:05:40 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261228120155.58498-1-pepe.schlehofer@gmail.com>
In-Reply-To: <20261228120155.58498-1-pepe.schlehofer@gmail.com>
From: Johan Almbladh <johan.almbladh@anyfinetworks.com>
Date: Fri, 1 Jan 2027 21:05:29 +0100
X-Gm-Features: Aa3M54ouXqi17u91QjcPcphD2-toARgobpV1vuZ1uHq3AgtXDZjrFTPN17eThlI
Message-ID: <CAM1=_QQXJiJp_4B9r3LGh0Yt_9OoFNkuf9ThE6Lx5qtdvqCO_A@mail.gmail.com>
Subject: Re: [PATCH bpf 0/3] bpf, mips: Fix the use of gp and two hazards in
 the JIT
To: Josef Schlehofer <pepe.schlehofer@gmail.com>
Cc: Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Paul Burton <paulburton@kernel.org>, 
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	"Maciej W . Rozycki" <macro@orcam.me.uk>, Nicholas Dudar <main.kalliope@gmail.com>, bpf@vger.kernel.org, 
	linux-mips@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 28, 2026 at 1:01=E2=80=AFPM Josef Schlehofer
<pepe.schlehofer@gmail.com> wrote:
>
> The 32-bit MIPS JIT uses the gp register for one half of BPF_REG_AX, but
> the kernel keeps the pointer to the current thread_info there. When an
> interrupt comes at the wrong time, the kernel hangs. This happens with
> constant blinding, but also in normal programs, for example with signed
> divisions by a register. Patch 2 fixes that.
>
> Patches 1 and 3 are only for CPUs older than MIPS32. The JIT ignores two
> of their pipeline hazards. Patch 1 has to go first, because with patch 2
> more programs restore ra in the epilogue. I do not have such a CPU, so I
> made the JIT generate code for it and checked the instructions of all
> test_bpf programs.

Thanks for the series. I have one correctness concern regarding the
use of $ra for BPF_REG_AX (see inline comment). I think this needs to
be addressed before the series is merged.

I would also appreciate a selftest covering the use of $ra for AX. One
approach could be a BPF program that assigns a value to AX, exercises
all BPF ISA instructions and then checks that AX still has its
expected value.

I have one minor optimization suggestion regarding the hi/lo delay
handling, also noted inline. This is non-blocking.

With the $ra issue addressed and a corresponding test added, I'm happy
to ack the series.

Thanks,
Johan
