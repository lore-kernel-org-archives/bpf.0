Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796856336;
	b=tpXhFnBQPhA4M10N7G1zfkyMingsWwtOuV/y/5JCKSAuTVytVNdo6FLaVfhaO5sn3sDq
	 8DY93UO+lt2+V3VIxYA9A7sM7E/auUoQyJBc1KJnBB0HkAEEpA7mUR1HalEqWL/VEBNmk
	 1u19FtWqdkL3GCY8BsShnVCnIOfQqiQ+RDolPNGyFxDrfXBc7H3JU5aUxaez2yftsS0zb
	 SZUjVQsskNNkHXL5Bb5HkwXSO+GNnVr5SaEmSBG+6Kwt0tJuREPk9pD6Xws7/Ynx8ZGcV
	 DCmDHXFv32/db+6COGzxm2YYnEd8fjH17Isut01lwO0xYFMQWb58ViDZ5+nN3rL4HGw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796856336;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=tXjMG4oWJqZk3ysWWcyzh7c3Hng/Ica4q3LXDYM3OzE=;
	b=qmcWpKWkl4iHv13iBjMs7VBkpN/wkWUPtj/5J47tX/qzvZF5QcpkjdGr946Wi7frxO/R
	 lKj1kavhw4cAYx99rvFcwd7KRqR5+G7gWrMN4GzK9wI+2F7FNQQ1Irtb4nIt0Z3LRP57b
	 lnYr0YQS9y3rJ1k3nFrm8KGVcaTKHIXGzOyoJjwye+zxLh5p7YbbqDBcgDR4FzT9E5HOQ
	 CfnbZZtKDRNjSFzvFhuRODkRQX5a1AMuCgcjUm7+oiK8YQk16Iu6HpMGf9OgcrXpzRqU9
	 CekUCh9wd3/NKuEvT73l7/L+CI/MxKRCqvTYlVxD7cUqLL6SdhhBe5jV3fR0JTZZL0g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p4S3qmhj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBB38606A323
	for <bpf@vger.kernel.org>; Wed,  9 Dec 2026 22:45:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CBB38606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p4S3qmhj
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4a35a60499eso433975e9.0
        for <bpf@vger.kernel.org>; Wed, 09 Dec 2026 14:45:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796856334; cv=none;
        d=google.com; s=arc-20260327;
        b=ICPy/0ULexNvpEa9+vesOO2gKjUtHRLHQxb1a1K7YFZrzzi6xPK1vjGaTG8ND12dzE
         s6jEyD5+k5H4KVxgjNiiRfLEME0zRzSAqcz4vp4KSSOT54/mXB3i1wpchY3szy0ZlItz
         /HT6sloV0uzKRoV5QKhN8HRsFLs/VZtM3Fz3V9vGcCyo7TKzoBlNnIcCaJNdwUMnStQV
         lI8bjwvvmjDuK7yQ1gzYm4WNY1u2ZTJR32QQRJPhHdeoIKVH8Wooga/xM5GZh234G9Kl
         ZvWVkuFz+hbsP77APKbIlitxl+KgI8sbQWWEoTETS11CCqNhCjMW75q8glOchWdFMqkT
         ZjCw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=tXjMG4oWJqZk3ysWWcyzh7c3Hng/Ica4q3LXDYM3OzE=;
        fh=SReSIKY42u9DXgcaivpQ9MimGCT6Ljm73TUDRLBRO3U=;
        b=KQx2RlaPHjSwuTWYZDqz0kpKK9COHwXVQzUT7CvB3nnTgQJaNnyjLNJmsL+U9upi/4
         MSOvcxS3+RrFTTyQmL94GdVEMIH4H+OFYSjy4lfvrPQvfp7Bh25xVAW60ZzPoL0imH6p
         b+FhDU5ipO9ke5OH6qIC2Gizm+PWndDaNJbx++LvOpbzMvh/Aj66wDuNE90dPIr7E165
         6YIs96UCPu5JuAUZ/PogpBDQTdKpI1CwttHgCxQ3ljeoKDUxbR5rAFpKy/KwEQwbPwF6
         Tw/bvBDWGB2Y4M77uzSmp1VpLLryEWgou81lVVGUImCxsPhjs13//7N4XcqHxScd5/W4
         GUDQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796856334; x=1797461134; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tXjMG4oWJqZk3ysWWcyzh7c3Hng/Ica4q3LXDYM3OzE=;
        b=p4S3qmhj6OsRJ3bZGht5RFHJhkmV3By+fm0DfAMxl/y6dh5skPbWXsEZJ667GU/Ium
         xFgBfsg0z/5P0dKSAchbnNQ8KTGhbwNKmVgoWbvJOmxRjXJNUjaUwYJxqe76eT4dpxR7
         wJmacVgdf9HbGiKGaB9x3sd7jl70hUIh+VBV985LrfYGLYawrCaV9slenqwAWslDE1IN
         xo+Dj3tFGOmJQ3TJYB2W2Xbsp6UdwzC1jK55Ric/7idvJjIvIlk2v+qHHWgWTiTJ+DzC
         H6si1HFKsAfpXFqLDMuZwThQqgWb9h+NS1m/anCW6IlzEiw9mCVUY2KLpdhTX2IvIJEZ
         Q1Yw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796856334; x=1797461134;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tXjMG4oWJqZk3ysWWcyzh7c3Hng/Ica4q3LXDYM3OzE=;
        b=Zhi6XtG586NfH9hij0z6xqG/67WYX58JLispK3VhRixoK5OG6nAwLlVpeghXZxE/p4
         iJ40bFWMpaZvQNt0sjCDtyBCrycSrskv2v3CgoVYnnPF89uI7DyeD7CPGgPHpTEdXPJm
         tFLgqt2ydVmUHQ75O18v5vMpQroF/emtwWH+NZceMZxOp/r5H0YTLGMhqOJF+ddCJ6uY
         dUXnydg7dujJYkW3sNInAyBawb69afNbe1ExJJMmAOY5w4hNYvQWscY9vK2kWZzQJwjy
         8ctAu7/fiD5enzQmIt8gYG/Pp4aAijve2/jlMwhWKMvr3cslRDkt87B48CLg93AzU+Ae
         YaMw==
X-Forwarded-Encrypted: i=1; AL+hErGBivy6PNZ9zCaY4KB1NEt5Zizr/tc0nfU6ISuEl5ZJUnY+906DYjW/ci349vzCZSk5PoA=@vger.kernel.org
X-Gm-Message-State: APuU4Z/bsFRVY5+4B3JJGBL0JgD0R8m0JM11+wj9VRYo2j93e5j3hljl
	Gyh530p3NkcHDAsJ6wn1edhGt/mhahX0b40zJb2FM59I0nM/lEC7v1orh4SJevvXCdWSfWXP7dN
	gBPFPy0p5A6fvAUDFCmz0GFZ74BHsUsM=
X-Gm-Gg: AZFdTZf7oYDYjxEi0qYBuLSkqYEyXDRvvCpZO9pUpktDyRx7v4FXaZDhaj31ge/XWV3
	OYsI4MKxyXFQoYkCdEWkWkjCBd5fCFYmbXnxIvwfsh2dFSWBS9RZTukglq8sjxcoEn2cRBQn/Hf
	KjGVrosvtQAhsWsV84Z1l/Sr6nLhedpHy40ZOh4EOTFZOheq0JaYMbV5pREQDNVvBfV38BkITI0
	e1HbZTwGLlR972/LU7T90II2PkDCHBDG9vxZNpb/1E2JdInxGLIPJUXZjQgia2pWHkjlZhkIryo
	0nEx+KI/X42/D4dkJwvHMXPJku+UVuMfU24sgAVpahCInf1jdQafnMAcUJo0eaTGsQRgog3YvWM
	X0Vq99qgvZR9KDdx01yDakSJ+JpKcHOfRfgLArfXMjMjYztUQMBa48imFIz7l30HcnCW9DP8v0d
	5nso6ozRqD45tj0LvnjbK1J0T4h5wTehjVy+jJBHw=
X-Received: by 2002:a05:600c:cf:b0:4bb:6c71:b269 with SMTP id
 5b1f17b1804b1-4bc0ed3a190mr59093215e9.28.1796856333832; Wed, 09 Dec 2026
 14:45:33 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261124224811.16134-1-ihor.solodrai@linux.dev>
 <20261124224811.16134-4-ihor.solodrai@linux.dev> <a5ece3a1e01d2557b4b39fc89670df677e4f3b0f.camel@gmail.com>
 <fe08250b-fd33-4bca-91de-f5307da63e01@linux.dev> <040361ba259c6910bcb6c5d598e88bfd7433d874.camel@gmail.com>
In-Reply-To: <040361ba259c6910bcb6c5d598e88bfd7433d874.camel@gmail.com>
From: Andrii Nakryiko <andrii.nakryiko@gmail.com>
Date: Wed, 9 Dec 2026 14:45:21 -0800
X-Gm-Features: Aa3M54rlQiTG4ijw8EEQyVqUo3hLwlX6G2qi6SFwnNG3ZqAWYh8UE_8P7kOM7fM
Message-ID: <CAEf4BzZL+uGuvnEvHXLGW0=Nscknc9YH046_EV_Udu__P-gnag@mail.gmail.com>
Subject: Re: [PATCH bpf-next v3 3/6] libbpf: Resolve kfunc variants by prototype
To: Eduard Zingerman <eddyz87@gmail.com>
Cc: Ihor Solodrai <ihor.solodrai@linux.dev>, Alexei Starovoitov <ast@kernel.org>, 
	Andrii Nakryiko <andrii@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Alan Maguire <alan.maguire@oracle.com>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Jiri Olsa <jolsa@kernel.org>, Song Liu <song@kernel.org>, 
	Tejun Heo <tj@kernel.org>, Yonghong Song <yonghong.song@linux.dev>, bpf@vger.kernel.org, 
	linux-kernel@vger.kernel.org, sched-ext@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 8:53=E2=80=AFAM Eduard Zingerman <eddyz87@gmail.com>=
 wrote:
>
> On Thu, 2026-12-03 at 21:51 -0700, Ihor Solodrai wrote:
>
> ...
>
> >                                           kfuncs  objects  kernels
> >    kernel types before v6.11                  15       43  v6.1-v6.10
> >      BPF selftests                            15       39
> >      bpfjailer, libbpf-rs, bpf-tutorial        5        4
> >    stacked ___v2___compat names                3       46  v7.2, bpf-ne=
xt
> >      tools/ and selftests/sched_ext            2       28
> >      scx repo                                  3       18
> >    bpf_cpumask_populate()                      1        3  v6.18, v7.2
> >      BPF selftests                             1        3
>
> Selftests are irrelevant in this context, the question is about
> programs in a wild. With selftests filtered out:
>
>                                            kfuncs  objects  kernels
>     kernel types before v6.11                   5        4  v6.1-v6.10
>       bpfjailer, libbpf-rs, bpf-tutorial        5        4
>     stacked ___v2___compat names                3       46  v7.2, bpf-nex=
t
>       tools/ and selftests/sched_ext            2       28
>       scx repo                                  3       18
>
> 6.11 was released two years ago. We can follow-up with bpfjailer
> internally, I don't think there are many external users.
> The scx breakage was agreed upon with scx folks.
>
> My preference would be to avoid accumulating name resolution rules if
> that can be avoided.
>
> Alexei, Andrii, what do you think about statistics above?

yep, scx change was expected and agreed upon with Tejun back when we
were discussing this feature, I don't think we should be working
around scx.

Generally speaking, we expect to have valid definitions of kfuncs
coming from recent enough vmlinux.h, so I think we should keep it
simple and not do any extra backwards-compat work arounds.

I'd go with the proposal as is, and fix bpfjailer and others with
pre-6.11 kfunc definitions
