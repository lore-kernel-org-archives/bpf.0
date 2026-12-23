Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797987230;
	b=vaW/umuxolQk4+Pw0ADUG5o5YUkzlRCzbhLs/Ox21OCFNwnarxZWm0wmvDQNXpuNiUCv
	 P/LeA9zCStP4eQmlbqE3iWH1CPMZb7zCFui/Ta8hN9QXqo7Wya5EZqqxrBghOz0VRu9/P
	 fqq3pOeOTx5P+bqO4I/wiI83lfaVgaTh12A2trlyZvb+nW5y9VI0XVB6N+SwofaERDtTY
	 d6E5GiKi9pYmsAb7YoeLB0FBAQNLQfG8h68RhMq1EFKiGQJ+qDtWOscw0HOVbKpmfmZAA
	 vk5JYhap82KEDrNygfoern67F315skwcBGSty2ly/8x7hCrnK2s3J/uq1/fGsnXX2rw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797987230;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=W7fAgFWhPEUJX8CLMyfisept+o+hFKKTGaSQ/MvEQrk=;
	b=HpFvxgRRIM8qh1AQDplbVM7WcWfq/aXH+77XqaWiveSgb7hAEW8dKMndYr6xqEDkx1y1
	 ZDUIxZJPJE9t/WRVOobsoCiYvYWVzE6AJk7mXHJ4nQMB5xvre9ae0TRcIlBrlWkU0CdbF
	 AwBpDzVneAZFSh1MJJOTEb3kzYYRmdSYfKPd9uKNcAOYTyPmc3YVTpuCZpJeBDrAbdIYw
	 y70w9yXEZPJYXMYkxipuaVgWyPRTIemYbNN99A46EHOArm91hyZrdClRLVRLpk2LT1lef
	 m/1onPMw0Zo/m4nN2Y4yowHc/BRg9EfwAYbx3ly3JFvTH2GIFr/jVlJTMY3xXlfVEzw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jQl8DLhe;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.169
Received: from mail-oi1-f169.google.com (mail-oi1-f169.google.com [209.85.167.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8818606A31A
	for <bpf@vger.kernel.org>; Wed, 23 Dec 2026 00:53:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8818606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jQl8DLhe
Received: by mail-oi1-f169.google.com with SMTP id 5614622812f47-582f41d47d0so766200b6e.0
        for <bpf@vger.kernel.org>; Tue, 22 Dec 2026 16:53:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797987229; cv=none;
        d=google.com; s=arc-20260327;
        b=qA3YFgG1JZ+Kt6SsSefimheTFY2zpBGZlq4ktOWP7dJ1kxKuVkteQuuAljC6IMAJoD
         2MwbJPJuDNKOc2sCbz8w/WF6hjO1jxBf5MiGNI/+9kuq2ZWljpHDFpsnyCwcOXtNSS14
         8WD/UN06Y3wE1nNuMccKxFhjVaSvIwmj+pefetncM36cjL8VFISvQkfzXFrGFBgU5Oei
         SCgx5GGr1Obj3pVcxcpL+Lye8NfmtTLA6IJB49DEovObnzBaP2nZziEbHqVpa6RvlCLp
         kwhYS5lTKTBVVB77pXFNMkextbUAZQU/UspqRV7Fp48sOh1acZ3ugSRWQNB2txGa0dvB
         KByA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=W7fAgFWhPEUJX8CLMyfisept+o+hFKKTGaSQ/MvEQrk=;
        fh=yrGJGGqNi9znbt+NurryVAHMKMztfewRXzoWEierIDs=;
        b=ejbslZU+2YjPVcuZ15m9mMoUHYn0WvCKQT/DJYScfIPlpNaltkKIyYM9ku9g5eZREo
         8hwH1FrZzAgTyW/DLwsK68c1cCJIhJ+ONvA4KV9eHXmwLJkRCX/brJdOhNc9v+S//8G2
         pIzjqBfnw1Sxj/d9IW4SeFx3NLNjgHsnvFUlpDaVz1aIBKpV0CpxYGhzKR4mK263YXT0
         3+ZjmQ7pbl+SDzAGE4EX9azdVauzCZU7wGJUZYHe9sQAoyKILGSIty3u4rajC8j/AEMx
         N4kESdkBiDPrXTZqC+vihUCbS15fBOZT7hVlbE53gBUioYtJtsGjOmgO6VsFWBQbhBdY
         IXfA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797987229; x=1798592029; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=W7fAgFWhPEUJX8CLMyfisept+o+hFKKTGaSQ/MvEQrk=;
        b=jQl8DLheKkVaIC2IP1E8oa/2mYYfe1C1V+SoKWCCFKFX0fv0mfWBL5vmrsdcWQf1MC
         SM7VzrWYzm3k+K9phuX6l/u1bktFVFSYpwRG+JzrGerIPxK5sYM9oQZ+1BJhY5WxlpY4
         fnTqLFybUaDLqZVEfppALUcMkRMCE+o71RKWPcoE0yJPqdXZpLQwvG3AAqJbHaxuy9Aw
         wBEEgjcR0IRlS3kt0uMy2B3r4P3X9UfGodvrnKbxauJOPyud2fhshckYGoIB6pep8+/w
         OvTKZrItvmcN173MxMaaxDI3/wmb00NmoUtkphaGwuFpiY/yRJaJ0ZdSBrDM8ThIsEZa
         1BLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797987229; x=1798592029;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=W7fAgFWhPEUJX8CLMyfisept+o+hFKKTGaSQ/MvEQrk=;
        b=cHEjUrpzKdiPGUNBmAbGllYve3NgIFmSHBDOHhX1oMLH3c2CUOziyZHs6DAjcPtN6y
         0c/wHu9mZCuAs0C3hXTNdCwZ4kakfLSGGDpWY1W7PehY/sHDadAV4EXVtcLMIGLSorKu
         SEhXPCpHrLzRwy0+xvi7SS0yINitEc5xS4df0uVGEjaifpEt7brXfW/4Sjj4E2+eoV7s
         WLMQnvtlNRL2m1U8sdfPEhG8K+uLPmw6gDBW3eodka/aejEWqBLzRNhcftdgP7TsSmr2
         5Kk1Yxh2UMBJYf+yqVgMUwXSSbCStIcnLtabr3gFNPyfFD8DkdXV7NJstu7hihlL612E
         ySyA==
X-Gm-Message-State: AB4q+uHsRGSKku2agZP5FyzRGJLjd2wrWP1E1q5IHcvpCrVWxZbBlPHu
	0ZOpVTAkfjh60n5B3JObtMzW/nfYpgAfamybb0P45dlhYe28cOGQA2xb2csXKWEhHsLIqWMp73S
	F6xEeJuQUjNsg+H6lCz+n7/WbR8iS++g=
X-Gm-Gg: AZFdTZeioFYIS71DHq+7r8OVH1yGwBGcwavJ+T6ml8OZ7gSWMFjKio33CF6MtEijRVY
	Q1USuPV9bh7KqSN7R0trJkv/UcTE5LYedaqeapbbRcp9TAN7niTFmEi5vUGXZRB1SN3DMRXnGx/
	FWD2sZrEQ8Je1zQYg5KEkYnWPnBwm5WdMMz4hKUbMID0/2hu1G6KaZKxFVIZyLzWR03AYQYlxKY
	snYpNcze612LPjDdR9NYhK24xWHdw5HOR0t2dJf8W0XS7FshMVEWL9hbZgN1S1JvkeIEWKUabDu
	QH01+cHjk+d3piNKZ7LAEhySEotK7Fw8H6vgrFICmbZZh1cbs7BB7NK3hTjk0pu1jJ7f+2eqmW6
	Wz8uodgVWbwfM9qsc7Yg7pIpz4s9547beu1ujg27j6Yjxh69M5eFqFmpIjMYOk+etdvVdisHTVt
	Bc8KQ0kQ+IWUzRUA==
X-Received: by 2002:a05:6808:350b:b0:571:846e:6f09 with SMTP id
 5614622812f47-589a2727c37mr3478014b6e.10.1797987228918; Tue, 22 Dec 2026
 16:53:48 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261222230743.19188-1-priya13swarn@gmail.com> <DNROZXXLUD8H.2CEL9VIWKUN2J@gmail.com>
In-Reply-To: <DNROZXXLUD8H.2CEL9VIWKUN2J@gmail.com>
From: Swarn Priya <priya13swarn@gmail.com>
Date: Tue, 22 Dec 2026 16:53:37 -0800
X-Gm-Features: Aa3M54pRd2HDFHZDG14i98UVj6TC2fu_wgSKQFrXaDNd6i9Ttbe94eNb4KKoL2s
Message-ID: <CALwH25TbJQqdmn4T=3j9O7AAWuaes2ZbNDq3MjYd=PwA2=55Dg@mail.gmail.com>
Subject: Re: [PATCH bpf-next 0/2] bpf: Keep spilled scalars over a stack write
 at a variable offset
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>
Cc: bpf@vger.kernel.org, daniel@iogearbox.net, andrii@kernel.org, 
	eddyz87@gmail.com, memxor@gmail.com, martin.lau@linux.dev, song@kernel.org, 
	yonghong.song@linux.dev, jolsa@kernel.org, emil@etsalapatis.com, 
	ihor.solodrai@linux.dev, john.fastabend@gmail.com, sdf@fomichev.me, 
	shuah@kernel.org, linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Thanks Alexie, Agreed. Real programs don't need it and the mask is an
easy fix. I will drop this patch.

Thanks,
Swarn


On Tue, Dec 22, 2026 at 4:40=E2=80=AFPM Alexei Starovoitov
<alexei.starovoitov@gmail.com> wrote:
>
> On Tue, Dec 22, 2026 at 03:07 PM Swarn Priya <priya13swarn@gmail.com> wro=
te:
> >   volatile u64 v[4] =3D {};
> >   if (x >=3D 64)
> >           return 0;
> >   v[y & 3] =3D x;
> >   return table[v[0]];       /* table has 64 entries */
>
> The example is contrived. It's not worth 170 lines in the verifier.
> Change one line and the series still rejects it:
>
>   volatile u32 v[4] =3D {};       4-byte store
>   v[y & 3] =3D 5;                 BPF_ST with -mcpu=3Dv4
>   return table[v[y & 3]];       read at a variable offset
>
> All of them load today with a mask on the index:
>
>   return table[v[0] & 63];      r1 =3D *(u64 *)(r10 - 32)
>                                 r1 &=3D 63
>
> llvm keeps that mask, even without volatile.
>
> > syzkaller-based generator of BPF programs. It is the write counterpart
> > of patch 5 of "bpf: Ranges from callbacks, ctx fields, rodata and the
> > stack" (a read at a variable offset); the two do not depend on each
> > other.
>
> Patch 5 also handles u64 arrays only. The same mask works there.
>
> > - veristat on the 239,104 programs of bpf-corpus (clang-20 objects):
> >   233,325 load with and without the series; no program changes in
> >   verdict, instructions or states.
>
> So none of these progs needs it.
> I see one change in 389587 progs, and it's a selftest:
>
>   prog              insns               states
>   ----------------  ------------------  ----------------
>   ring_above_spill  1029 -> 1008 (-2%)  530 -> 515 (-3%)
>
> Focus on the cases that real progs hit.
>
> pw-bot: cr
