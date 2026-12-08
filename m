Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796710445;
	b=07GfYOcia9HTCsyKOle82docRWQXzuP2OSsYVNP3A9+DRg78imuzdzkEa5pHauvEcdA9
	 D+7+g2AV6s++cNcUfJ2Asqwp6W5uRUy7/W8WzNAGGNjDDWKC4dKkaWuKRQC0U62m/rgEk
	 JRrlO/4qcVOCh9wdx1NQjgJWdhEH5avNp4bX8dOlVf22LW6smBjCVRcEF05rz9a7dj710
	 mAZpmc6zmnLpwpufClxG+jLgmle8p44nRpPfcS8GhFq9NA1Hf9FT/g/M22fPXH9KecLP+
	 cAtHkOyBRXsFTG0PyQ3hEYiJbl0EKySqt7h2ARb91xxpIBjjeBqbDl8v4DSzqnUSS5g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796710445;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=k2F1zxzAZp1cm7CKNgDthxT4hzTaRVLEloXkhIqlGoQ=;
	b=vCxiRhw28MYsY8HYzebIUKfUaaA6SsB40Glyqc9s0kKmbGz39D9LHeQT5edbdMVbB8fO
	 8LOkhDQ81dOO5rU/cFiN0PeQV08UGBlzx/DlgXKyQZHiREj2a12RN17UhquqUFZS+zPeD
	 +ufLEBu9fgKtxwOSK1LrNWvkELaTkRauQyQ6YA1Kz3FeLvnIBF60ka6P2pL7JTiUVjnzg
	 DRLz9ste8k4TH/CqLaLp+8ikeseIEV+k7karkbiP7TkEBRiA0vqpuJhEpiOz2WtLGJ3kA
	 cK+zYgbmaEwdwEFR51pVbqm9qmeVA1yIShCbLZ3aO3V1o5Kx6jwIJnkKa74i4qHSXsQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0MbsEQ71;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.52
Received: from mail-lf1-f52.google.com (mail-lf1-f52.google.com [209.85.167.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94857606A32D
	for <bpf@vger.kernel.org>; Tue,  8 Dec 2026 06:14:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94857606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0MbsEQ71
Received: by mail-lf1-f52.google.com with SMTP id 2adb3069b0e04-5c39b7b65c3so174734e87.3
        for <bpf@vger.kernel.org>; Mon, 07 Dec 2026 22:14:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796710444; cv=none;
        d=google.com; s=arc-20260327;
        b=X1eLyM0WCRJPBxtVArGGl4wle7NP9BIdsMmKT/kzSQOc0lPqUhIKQ7YN5aN2vXQE3Z
         pVNTtV1VwaRRpVaW5o3vMxRkwYUkmPoTmxOT1X2yHk7absSyx7Nard7JORaEb7wKvNat
         XIZAH2XKkqP5uUsmeaeCy8Jm7dZp6VLGQW/o4EwFXkFK5c8V09la536Sb3CUkRcSScuw
         jmceYLdNpOe8O//LYFovzHvucrcN8mLSOzY9Snt91ijJVlKXeisa3dIaACqQJ9YqW78t
         MPh+mUNmCiEdkktIJeUKZzvRK51SI5MUzoLELtOIwTynXTJT0mDZmherVj+G8ao0MWlw
         vo+w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=k2F1zxzAZp1cm7CKNgDthxT4hzTaRVLEloXkhIqlGoQ=;
        fh=mjMbC/UrgZrxZYxjCXXFj5vDSFx2KCZE6YXhq7V/77U=;
        b=Q5eYKCA22qhwgaC7i4wvHGw7qJEG306GGCDXYFkwTCRAT9LZEahNDVBuls1E+SAR7L
         eoVPlwm2/m6nTN86p0phvsmM1uKfsukNeMNRxThy/CRhIFI1BeR6aYDnPxT3KaBuJacG
         5KaWkGrXTHv9VR57mWekUDBT66UF5g4Yog+87XcU1XZ2wU9gAT+NXY65G+mFzBMALFdD
         bGKEDPAjZpHpZoxMe9Kk2svKVNJfriwV3jWpm+Ef71xXBQwm4GwCJ9FSY2J0ncnIOFjT
         gCZ86fBsT14EfmEdGR4zFoEgKH4KGWZ0bZ/7mVro5eBQghQ5p8kkIki6QKEGNCOaEtyr
         IXIQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796710444; x=1797315244; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=k2F1zxzAZp1cm7CKNgDthxT4hzTaRVLEloXkhIqlGoQ=;
        b=0MbsEQ71a3kF+SIZPFE/ZJwx6s5wgiJnarcYiK9g6hkg0Rkc4sjsqddvjpoNB7T6qo
         eqgXEiTsO1sLLm/HPCj0zedS+pFBr8iSq00rLCPb6FEY+VhnaJvMcjhvs2vP0CkF4/XP
         rC5YZqYSLH0zvpQzJBZt/ofib35D5qhwa+miL27cWmihfNgNSxde5NLBVtE8JRUYkmEo
         0k7lNwPOIIdbg5R4Spy3+CGcZH7L+kccKNuNR7r8xEOZ8FGj3jI9Pt0/U9qog7UoKgH1
         /I4/7My6br9TDDcQvh6HNT30OGNgacxrtwPgLc8bAlO8K75+r/bUx4KkdP5Mg++G82oI
         r1TQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796710444; x=1797315244;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=k2F1zxzAZp1cm7CKNgDthxT4hzTaRVLEloXkhIqlGoQ=;
        b=YqKLYaeJC38rZoC+yZbe+QC/YqQSASsRgGvYeCWFfam6V0Y/lbh6nYMNdQHuOiccHC
         MnpPbvwsiMxHMSbCimN5rC2SefkuF1miK4+tUnOHn19RQjn10PQOucVb+EMLYL+dd317
         nvS4kj5wtBDR8G6xlDr1yPFhrqoRzu9B9y6BfmFI/ezx+dAAAv+lv3lNfkHTGlwvzerP
         JGkTcEOLF5MWHuI14PtVkGmnc9hv+K/ec1xrlm7GbGBX0XJWESVD5iwLNVw5PgAyJbCf
         hq/Oa0IldAJc8iIvG2yzpIuxUauL5x1dcN6u59fC38VM1kARKVOT3ZUjsn+wFqiSGyc/
         JbZQ==
X-Forwarded-Encrypted: i=1; AL+hErG2v8qE6Z5wTuxo11P3rmzCFC6KOr3luvN5JwU9JjEcP/Bq68Ph5Lm2Z+Yh7/dhSjMwr7k=@vger.kernel.org
X-Gm-Message-State: AB4q+uGc3Y49j2GoVT05T8h0f0chnEDRxjnqJI8REwFu/xOURI03Cfp1
	HR40NU+Mk9IA3dBxdRkGoCFRWWizXHTAKYRtyRcumMwShVDrn0OF53JvEfeVOyUt6X4b19XY0Ex
	bGjsv8gMYt/LWPDfUj03Vak6lcKV5seo=
X-Gm-Gg: AZFdTZdPhFDctRi41YBbkpq277ClHOt7knIJ7D0gKiDis30/THs7k1cINqRU92alTFF
	GMfIrjn9TQ2erHUieHZoUnY8JhhAExH1UZvkWZ+HYPP99Y4r9NRxa6CBQDfA33eS9D5VWRmaz1M
	3O9sm6OYgqRZkbFDvCyOPw8wwnb7zXv0uh+J9hOCIpX8yg9Fcjcawh5Z27LzOFyJbbttcVRZ0QK
	c+y9d6mBvrCA0lo4ZBSiQMTXNDosYx0Vk6yk6u4/CUvEFcNU3Da8L5aQPOzzrqEOQdTp+9FVKHU
	j3uuK/+frM/Ah6C8OtLkbGNFuEXaYoYuclChx6eZMREl6bVjia5M5YQyPm4PgxI9D+8hcpGS9Vy
	d1tOkKBZM6pVxpHyv8og3WUBE5XGoFgRjs1Tn2Zs=
X-Received: by 2002:a05:651c:e0d1:20b0:3b0:3bf2:dc4d with SMTP id
 38308e7fff4ca-3b03bf2e29emr1499741fa.0.1796710443584; Mon, 07 Dec 2026
 22:14:03 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205033951.1811578-1-hanchuanhua802@gmail.com> <CAJuCfpFJszXAKgoHiAVRGrfC5A1Gi3f-OqgqSdepgpArX3vqJw@mail.gmail.com>
In-Reply-To: <CAJuCfpFJszXAKgoHiAVRGrfC5A1Gi3f-OqgqSdepgpArX3vqJw@mail.gmail.com>
From: chuanhua han <hanchuanhua802@gmail.com>
Date: Tue, 8 Dec 2026 14:13:52 +0800
X-Gm-Features: Aa3M54qK0lq8xFhgvyLfhMidocHfkZ9ftKOEg1PbXKysCoBe4qsbihcQ9t8hCyg
Message-ID: <CAD0eUra-8mHoKF3H1EsKZfisyGN_4UvGpK0_twJXfCsmDkMsbQ@mail.gmail.com>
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

On Tue, Dec 8, 2026 at 11:20=E2=80=AFAM Suren Baghdasaryan <surenb@google.c=
om> wrote:
>
> Hi Chuanhua,
> This is very much in line with my planned refactoring but there are a
> couple of changes I want to get in first, which I think should make
> these later changes cleaner. I started the refactoring over the
> weekend and I think they've come out quite nicely. Let me clean them
> up this week and I'll post the first version either late this week or
> early next week. It will include try_lock_next_vma() function which I
> think you will be able to use as is.

Thanks, Suren, that's great to hear. I'll hold off on a v2 and wait
for your series, and I'm happy to review and test it :)

--=20
Thanks,
Chuanhua
