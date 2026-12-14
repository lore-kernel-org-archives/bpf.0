Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797215636;
	b=EXWy9slEwNsz39ZypJ3gtpjHYVJTOHh2VBWpcmxaDwOK8PsxEvnm8WdPtzU0bVjQpjsd
	 4DDVjR2M7VpJutD0yDepkZcCzMP/ywIutfgKT+YdrOVzRo2vweUznhEAB6Zj1H4hKgldq
	 Mx348m+kmP9rjrRvTpPRLiHuiXSZ9B0CtAM2Jugrupib51gy6qvAUi+joMhLr6G1c6BuO
	 2slkQ7ewCLDLRKi6DSRcX8k8y9BxRIUkGxAcIeuISgREcppFQ4uOHH9Ko4opjj2uets5+
	 Bm7SvatuHRqIApVspB450czmuKYjYKenGTAJDAAdM4mngQrkB/8n8oNfcdc1SAd3CAg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797215636;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=3TyfIg4H/6/0/sTxtqBubH4K6Ij4sodYKLCyqcKXvQM=;
	b=4OrJi75CnCx5jpcmf7bxbExc4wD+hRVoTjNxgr6QVnTdAuMBDqrizambVuOsHYsZn/0h
	 Ryn366y/AbUV9gJ9OB3OqgK3qb05GQfwJ0brP0MxBHVRM0Lr8MS15EXuGGQXOAWlsUViX
	 Wqgmp9ourUeAB25CjSAg2q/H+o+LoHGavtYm7fHN0Kq3+IXhzcw7KdcurJkkAwBRDQUUO
	 E/DPX7Jt8LxlTfgwR4kugDXTd+LlMt5xvG5nfyXKiuRSK/CQcX5eeXZrlN3f9kTD0riYA
	 AC+BDWqdfjzoyZumd4z8tPKPULas/jaoruXLObW9U/4I5NAfLr7LLItOOM4GbiYEe3w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lmktt2Xp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.53
Received: from mail-lf1-f53.google.com (mail-lf1-f53.google.com [209.85.167.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10DDF606A327
	for <bpf@vger.kernel.org>; Mon, 14 Dec 2026 02:33:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10DDF606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lmktt2Xp
Received: by mail-lf1-f53.google.com with SMTP id 2adb3069b0e04-5c00c727a26so147277e87.2
        for <bpf@vger.kernel.org>; Sun, 13 Dec 2026 18:33:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797215634; cv=none;
        d=google.com; s=arc-20260327;
        b=PiX69k5J54C3pUDiXJwLHLGtoMeeensbXIF4H+coFk8JjsM/6T80C5M4WAAQXn+WtE
         cz1mna+q4SOmZLT944JxM7mSXud2PS/T+Ye0gqrLsiw7d7eJXgKvTplcXTUG8hhLyf42
         JttsFYjRS6/RJAd6cGjZTPowZZESy/YH+1xrmdbvofGROaOrMmEGh7TQUtIEazKSyNdl
         EbFdjdqqxaJOp9UBhhtb9eFa2WrRRSppd4fZb0k62aX51pj7f0Q/0YpClqDN51kjFC5J
         z6HaBClg9OzE7sRnwr3p1yb17/jh6Mpv9MlvpCRWKR+q5LaHMslrJXe5XO06QSOaOrt5
         SsNQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=3TyfIg4H/6/0/sTxtqBubH4K6Ij4sodYKLCyqcKXvQM=;
        fh=Njwo4hW5pejdcJySYpkZKzNatPbMBZhUVD+eCJf8ofA=;
        b=Zzx6O5QpWQDnNKzWWpq7SCP/FxzSTojmbcvNBcJCNzY5QpNQTwZT/LMSMV7UwUKaBG
         U6U18enywRfC8409cRZazDSr2QL57b6vBwcrwMiR1H+pRWvwomJpBwy5ztedYxC7gam3
         CzL5xtpOdugo6YZ+RoobS3w5SXYWIW+zGrmZ8Os/ZSValcJjVSBmGiYf/unzodCqOPSs
         ftB+wZZ7cBBRND21MPYJPVIat2MF1bTOJSKLOnV7Nx0Qa/kkZqFXMrKceVmVn0APDNgf
         2VABN8jlsxXBW3a8nHgElkZFDD/7nLEbY+yBnF6Pb4Sj0+6m6N6ryk+vd8sFqSLdjhBK
         h6xQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797215634; x=1797820434; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3TyfIg4H/6/0/sTxtqBubH4K6Ij4sodYKLCyqcKXvQM=;
        b=Lmktt2XpnYjbnSa+KeVU9VcEGgIZT2Ldnrz69Y9uExVTj9/ndloyWezsHUj52bNkN4
         lPahgecSOb6HICmmUaJCqVwnEp+uGdWeNRIncpqfsnW+GS4RmYc26on+7XjmubRGsBeg
         +5sScMpKX4gpArD+SKoTgHJvLC1S0egj9wgwj2U5JUHNCwbyQyb7oIoAQyaOUkFjN/Zw
         tVPd1gIwz5a35oEUxuu3cjXbq6O0xhnf16yg+xUQUFS/NgSybvp8q/NQ+oQKu8hVJsuN
         v48OO3AsE0JeZE33xzY74Q9I8xk1pWRFBE4yhNWMisNB12C+SGWiIsuQ9uzyQ+YMKwYW
         w7FA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797215634; x=1797820434;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3TyfIg4H/6/0/sTxtqBubH4K6Ij4sodYKLCyqcKXvQM=;
        b=lZTKcWGgEYzURwDsSU74K0clY63Mrg62J0ucw93svpxLw9H4vhwGyiI9ZMaB1Rcxh7
         7u2JGHDVE+YxyZGBaDBACh5aw1ohIYSY1RD2MKaJr8G93t4wpPzRy6vNL+LHuIaW1YJa
         P71OBS6Q+8YL3etX1IVrzU+llu1Ajt1XBs4ks/m+ZmAG0zuytg41w8N3uImiYoN65Pb4
         1XCLfyw7oqTKc2/kGSDJEuNriiUiQppnBSMw0YkqH6g4G409Fzkj2vpUiPJDKpPf4aH+
         oyffCgmEvjY1ZgsNdRURsfH9nHdzx0+u6vdXQfqWJIIr1/2+FGz7XvghHC2Wv0pxuJsw
         Nieg==
X-Forwarded-Encrypted: i=1; AL+hErFU4JSwx8KR1LbJtdAYe78y0O6y5JZ4N2f2f6fonQ3EDtLPXgySArYmrXhd7ySg7RGTYyU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGdvmjRCCojwAcAmej9pJSlHq+Y3+ugcH66zoFwIERMyOPg5fvM
	GS+baEJSOcMmjjSwM4KA1AQI1ChpCza/HG+FBkxFl3UbTzxpv0buwJePdn8lffciZ5rzup/ydeq
	O2lEFVyPmCy7A9OYiy3/6brsdrCUfYR4=
X-Gm-Gg: AZFdTZc23dxTF0gye2hI3Ap3TSCOGzlFPBNJhIVpvZdKhtnGzTqcV7/momxbwBbHiir
	xzUdXPRNSlrO1wnv5Kv8ql5QWfPcp1+as6EltnxwiVQaTQVC/IfFWInjcB3zK/cr66bctqvLahH
	vWPS30Miwl00KdrQTE37Mr1/DgG1Ys8AL5wduYJ17pxiOOg/ISj5kEPYC2M3CmB0eJanOU19r0o
	mdPcRdhRaqQ6PgMLvcCymSF3tUgD0Tovs1zArVa6w6pZJH5RFwQ+IwgUo8OCgpWZeii3apsjJSj
	2O+75cqUsn8kzZuSXzgoCkICtjpso8TXEPuhu+yUicY/c6HH+U5T2Xkru8pX0XcGIZTtAoByH1Q
	ZGaxjq+lg8Wqs1dszPCtdX/vJ5cxt69vFqcBlfA==
X-Received: by 2002:a05:6512:31cf:b0:5bf:cf6d:ef1 with SMTP id
 2adb3069b0e04-5c5120068d0mr1640352e87.0.1797215633928; Sun, 13 Dec 2026
 18:33:53 -0800 (PST)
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
 <CAJuCfpFJszXAKgoHiAVRGrfC5A1Gi3f-OqgqSdepgpArX3vqJw@mail.gmail.com>
 <CAD0eUra-8mHoKF3H1EsKZfisyGN_4UvGpK0_twJXfCsmDkMsbQ@mail.gmail.com> <CAJuCfpECdVhtnyqXmKmWqYB1pxiiVL7qSV6ZgbMKwk45HY=agg@mail.gmail.com>
In-Reply-To: <CAJuCfpECdVhtnyqXmKmWqYB1pxiiVL7qSV6ZgbMKwk45HY=agg@mail.gmail.com>
From: chuanhua han <hanchuanhua802@gmail.com>
Date: Mon, 14 Dec 2026 10:33:42 +0800
X-Gm-Features: Aa3M54rkekpE5zNlQy1q9J-T0J5p3kN3FyUz3ebC0mfo-P9cCuXpkom9Ao39mbI
Message-ID: <CAD0eUrbiU6JV8=VG1OsoxSQYUr0oT7wPMy6PUyw6b23tNAtmDQ@mail.gmail.com>
Subject: Re: [RFC PATCH 0/2] mm: add try_lock_next_vma() and use it in the BPF
 task_vma iterator
To: Suren Baghdasaryan <surenb@google.com>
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

On Mon, Dec 14, 2026 at 10:24=E2=80=AFAM Suren Baghdasaryan <surenb@google.=
com> wrote:
>
> On Mon, Dec 7, 2026 at 10:14=E2=80=AFPM chuanhua han <hanchuanhua802@gmai=
l.com> wrote:
> >
> > On Tue, Dec 8, 2026 at 11:20=E2=80=AFAM Suren Baghdasaryan <surenb@goog=
le.com> wrote:
> > >
> > > Hi Chuanhua,
> > > This is very much in line with my planned refactoring but there are a
> > > couple of changes I want to get in first, which I think should make
> > > these later changes cleaner. I started the refactoring over the
> > > weekend and I think they've come out quite nicely. Let me clean them
> > > up this week and I'll post the first version either late this week or
> > > early next week. It will include try_lock_next_vma() function which I
> > > think you will be able to use as is.
> >
> > Thanks, Suren, that's great to hear. I'll hold off on a v2 and wait
> > for your series, and I'm happy to review and test it :)
>
> Hi Chuanhua,
> I posted the cleanup at
> https://lore.kernel.org/all/20261214022125.150073-1-surenb@google.com/
> Please take a look. I think you can use trylock_next_vma() as is.

Thanks a lot, Suren, that's great! I'll take a look.

--=20
Thanks,
Chuanhua
