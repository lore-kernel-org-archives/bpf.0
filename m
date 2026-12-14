Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.160.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797215047;
	b=3tTi9KWrkT6Mg4c2gs9bhBqR1JVGUz3AaTxyxGhADgqtLn9qDo41u0lx5OCJbfHb49aj
	 nfuAW5vKf7NMNKt/q+eBSv7M3zP194X/KYl5SFv6TPJ59xtJT/fgivM8/Ud8kT1WL6y5J
	 kBN9krHJWV7RnxDf9w/33w9r5XGZsp6dxZ/ScrTyYCoe/cdHjR30BMkdqfixx6vI43uE3
	 n00c4riLe/qwwTGm2JJYFfnpyLL5d24pbooqtlyPX5YXWpXJlkNa498AMz154AQH63Wts
	 TUwfBKywrqIYd7dHIUfoezz4zZVxuzpVckeXjoD5CsAjmg6A+7uIBCSmMdNVqyz/fSw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797215047;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ERtVj+wL4b3dHMqMGNrWBsPgeLPKBB94L02ocVtoOs0=;
	b=3mjbP+po8vJW/FiyrAGOXzxu6Il6st9CzL0xIt0ax4kS1/o0+9AwX+/SIonrXWK8FM/S
	 yEaY9BqZiNE0BfIaGMpETJGxHttTi7zNyv8YA53Ba6pFspMVy8hMLk7OtvPXpmmuWUZQb
	 /CdXv8iuuBVqCn9wYTBA0V7lNXe3+egF7wqm1Lvby81MhikQyQFo+z5UIDoIT1FMUf3LE
	 R/BsslXNvTbbhZmh0rm4sx81/0vd23M/rhN/IS4d5AWa/2KiimnxNTThTVxQuMcbm7CH6
	 tSXTGAZ1GlpJKBuEt1lalN/5Aa1rnZ9shLD/4zYut0La+I5v8J321W9ljAqevoTMhJg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kuL8Enoq;
	arc=fail smtp.remote-ip=209.85.160.179
Received: from mail-qt1-f179.google.com (mail-qt1-f179.google.com [209.85.160.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5C4E606A31D
	for <bpf@vger.kernel.org>; Mon, 14 Dec 2026 02:24:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5C4E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kuL8Enoq
Received: by mail-qt1-f179.google.com with SMTP id d75a77b69052e-55df91cf1e0so244821cf.0
        for <bpf@vger.kernel.org>; Sun, 13 Dec 2026 18:24:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797215046; cv=none;
        d=google.com; s=arc-20260327;
        b=kfICHNysL9mG9ojrsuTnx+RGz6b/x3jnKp/wu/Sk/19RA0fk3vw6JG56PC5WyPKiiA
         2RbXiPHUFopiIIgNfIYajBPMrRQQYlLuXXhKIZj15yWXh5Yjb+SZZXl5bsgLI7xmiIJg
         QPuvTbj8xv4GSrxJ+vzAyB23LNzEJY7QCdsAxJGOQwcPtZDt1GgEt3bQxVUMsrFpUh1e
         jhRKDHJBzTiRHk5GcsUuMGevX259ZgLfCp66OCPfTSZQ5R6WWj83LCU507GAAGiGV2Tj
         WCFkuoGCRFZ97+X+vVp1qsihykrzFpi3RU1sNlKQ7qCjTNqGwfoHtkIaAia1TLxb1asO
         NrIQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ERtVj+wL4b3dHMqMGNrWBsPgeLPKBB94L02ocVtoOs0=;
        fh=7eHj+ILla4as6gfW7C0XRlQxzM4RctLr55YJNg92fvc=;
        b=sRzfVRikoYElxFinhaucy1xYaUUxXsNpcCvDyOMID3WD10rO5Qfz1X6T2zKzvPJlVh
         pUT9FIZGASWhucdFJqxjYHSaPM5/2lTt8nWGf1Q7NoyfQ4CJPtu3UPaLDAyDqhuAsszO
         mGvH9Obuz97GM83YE7uP+nHg8G9YrwGKZ90WkT241QTmw2d0fSOBnh6Pe+swQxq05Dn0
         GnFkLMAMWtEM1fOzeIAA6/88Y88MYxM2/Vp6kmxN+STcqVXQ35XcWlinxYhGNxt9RaDC
         rs/QjnSOZ57nEZ8ysu4AkJZcVGh3TfZOVXC61/HM9NAOg0OzrnS7MMPf9TiKKoMVWqQh
         2s+g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797215046; x=1797819846; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ERtVj+wL4b3dHMqMGNrWBsPgeLPKBB94L02ocVtoOs0=;
        b=kuL8EnoqZl7WpKqWcR/+z2sRbtrgf5I4SkNJgDtiKIScn05XoS+1ujleeWujd3w507
         cWuoz0x2zdtbM2su8EmYU3LyjdbXfcAsMsd715hEWxZ2Q/506/ls5xacRYKPXdaw5bJF
         Su9Uih7+Y8OQtbzqMiH0F+s0LW5t4fLur2KGwrY7/IjD5suelZiNVf1QOv11UGYp843W
         el+QZ4qtLMOUzyDEXFmSmgj4yi19cLnatiXIHanmNIBP7whMAZC8uVWdR8wrWWli+ygJ
         Kgieeq8wAFFq29ejfW4Xpa4XaEKitoyEen9j2mPz61i/1guiGLOQH+kadlINeh15S4kk
         BOcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797215046; x=1797819846;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ERtVj+wL4b3dHMqMGNrWBsPgeLPKBB94L02ocVtoOs0=;
        b=Hc4pmm1v2Mvg445LDklyul8wMgDb+KAGifIh+DxCuQ9JUlEQPgOhNQ0N2prdNhsjL4
         dnLZcdAG9SSEsoDuW1NUbqBxG05ZFFK4EOSnJEQu8RihNMN3WUDkIhd9MGJio1aJteHU
         INcTPbrJhyeMTIalK3NWR1TrTZBFjQbtv3giBTViKCMjRAf2TOVuhtnZstpL/MvHQkuy
         98RSewlu35ryXtfJ4ZSjMRn6Tzpo7MA/scA2L379LFiEsHnG8WF/nJch9w4SxR2HuMHr
         tvtEJ3dglMnPHdatZRHv/E1zbliEgJ641RScRmDjuW01SeIknfgwhEql/oqGQP/ZKH0j
         hW0g==
X-Forwarded-Encrypted: i=1; AL+hErGFOkVmcV5FpKbYj/y2U8fNdfM9zXp/U59wTmOl+0VLvs+f9l43utaHJfN3esJGKn+XllI=@vger.kernel.org
X-Gm-Message-State: APuU4Z+wdqMbRvJ867UGVsEVqln3Iy8qyKMAb7qBbSLQVSaKVbHHByyl
	zZdPLvwmuoYqVsQwoBm6ZzoAunG17Ie2Uqp5+/gbnRpT2HtZ0sJjQehFh8D7M6jc021S5wyX4Pm
	1SzK94wvp/gf7Jd/Gy98V7TRE0RGyZie5ItLz+Ffx
X-Gm-Gg: AZFdTZcVKXa0Kz4fKV0o7UzCU9tXOD62jCWeLEQm1DL0iipmVk7ubofLDIANlm362JY
	8W7hqsK6xlZaAPe//orjNPySXjc0nZmdzVJQqWPeqLOcwEWS42c/ODCJolZuMqmrkLRZjpwxkTW
	tLPEHIwNa5ew6jaWca4gS2m9HVzSjabT6R/cbgRiNFSp1Ce93jrcg91MRDPa9MOCcgsGWNTwukW
	vhVxpbHdr03iC0WML/gDZfzKQLd8LQzthqgnY2ZE82OROudgCAZrJgE3Qh4TEtRyWH/8YVvmj9/
	B6YNsU7iFFzjF21dewI4jPMPN1qbPFNZYbWacwFezbpCWo7f8kC3RcMpDsB0Pw3i25lNtB2V1oZ
	ZCCHEdsuql5dmwdUkBLLYtPfjOsaMBOYzDt697smwWOiOsV2wy2/SmP9MFNQkDcaVb3pUMTodhv
	xaPC1uOD/orJSYw4vK
X-Received: by 2002:ac8:614c:0:20b0:534:b7b2:634f with SMTP id
 d75a77b69052e-55ea58b63d7mr14683591cf.8.1797215045363; Sun, 13 Dec 2026
 18:24:05 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205033951.1811578-1-hanchuanhua802@gmail.com>
 <CAJuCfpFJszXAKgoHiAVRGrfC5A1Gi3f-OqgqSdepgpArX3vqJw@mail.gmail.com> <CAD0eUra-8mHoKF3H1EsKZfisyGN_4UvGpK0_twJXfCsmDkMsbQ@mail.gmail.com>
In-Reply-To: <CAD0eUra-8mHoKF3H1EsKZfisyGN_4UvGpK0_twJXfCsmDkMsbQ@mail.gmail.com>
From: Suren Baghdasaryan <surenb@google.com>
Date: Sun, 13 Dec 2026 18:23:53 -0800
X-Gm-Features: Aa3M54pPMCG9VIMUj9NlxSDjEXKWhLOt54xYK_9Gtqi5ssx1YPFTrp8SoTh3j58
Message-ID: <CAJuCfpECdVhtnyqXmKmWqYB1pxiiVL7qSV6ZgbMKwk45HY=agg@mail.gmail.com>
Subject: Re: [RFC PATCH 0/2] mm: add try_lock_next_vma() and use it in the BPF
 task_vma iterator
To: chuanhua han <hanchuanhua802@gmail.com>
Cc: Lorenzo Stoakes <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Yonghong Song <yonghong.song@linux.dev>, 
	Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Chuanhua Han <hanchuanhua@xiaomi.com>, 
	Vlastimil Babka <vbabka@kernel.org>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Pedro Falcato <pfalcato@suse.de>, David Hildenbrand <david@kernel.org>, Jann Horn <jannh@google.com>, 
	Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	Barry Song <baohua@kernel.org>, linux-mm@kvack.org, bpf@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 10:14=E2=80=AFPM chuanhua han <hanchuanhua802@gmail.=
com> wrote:
>
> On Tue, Dec 8, 2026 at 11:20=E2=80=AFAM Suren Baghdasaryan <surenb@google=
.com> wrote:
> >
> > Hi Chuanhua,
> > This is very much in line with my planned refactoring but there are a
> > couple of changes I want to get in first, which I think should make
> > these later changes cleaner. I started the refactoring over the
> > weekend and I think they've come out quite nicely. Let me clean them
> > up this week and I'll post the first version either late this week or
> > early next week. It will include try_lock_next_vma() function which I
> > think you will be able to use as is.
>
> Thanks, Suren, that's great to hear. I'll hold off on a v2 and wait
> for your series, and I'm happy to review and test it :)

Hi Chuanhua,
I posted the cleanup at
https://lore.kernel.org/all/20261214022125.150073-1-surenb@google.com/
Please take a look. I think you can use trylock_next_vma() as is.
Thanks,
Suren.

>
> --
> Thanks,
> Chuanhua
