Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796582947;
	b=hViFtsXNYbXY8h/kDGLBZDM456BVZuXmNvgsDgE+InKzPXuwXELZANrku2dx7WbgqJy/
	 tdupV0iejfcGEGPfZNQ+4snyoLiV9dk8S7kD+N7YOmGP1b7i83EN5EStOeR1owB0jXzl9
	 MJiZYDV7ueNiQ5HFHW0IFv5X7VJj+m+AU4X+OdhHFK77YWZ24JNo7QWeDjk22/+qFAm5i
	 YrYCtXEGn9qfy0/jscsuxL5pstNWk26LVEt+gHymZ0bRtzYrBOAIj1d1aQDvUjzI5PMv3
	 7mCmt/obaL15KRpXPZFmFreA3+8jnsYgjUhgtyZOvRbcz43XlGboqClmJ/bnDmRJjqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796582947;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=SarUQKYdiAptZreLSab2/l/5gmpEC3sBuP1bqmrHsIU=;
	b=VT0o9TeoeU8fKMquU+fqhJEZrzmE/WggFEa3kjQ1ThsYs3LGxcV03tw+lTUlwyai7DuU
	 YEJQjTEOIWJC5K7PlNlPcSsG8BCekxlCDxLnx12g9Dt/r/WBnkUtJWDILmxbQ1ne2GDmv
	 PD58rPa/1bpCGNhJknv9E8dehyJkTbRSXcJUI5XssbZFN22/AZKynmnAwoVjiNGS7ySHn
	 7QfkH9e5psK87FVxRy1SiPx5SWjw7GqgRIe4d2F1Pn0JVt25BLE1w3KZGEDF6Iq1voDuX
	 rQk0tcNmgTdQVnnwalP5KbEzWY02OByh2Nu14/GIJLGwnEalUV80oVM0sJ5Kvw1j+Xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.222.50
Received: from mail-ua1-f50.google.com (mail-ua1-f50.google.com [209.85.222.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52BDB606A31F
	for <bpf@vger.kernel.org>; Sun,  6 Dec 2026 18:49:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52BDB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-ua1-f50.google.com with SMTP id a1e0cc1a2514c-9906a5410f5so3084413241.0
        for <bpf@vger.kernel.org>; Sun, 06 Dec 2026 10:49:07 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796582946; x=1797187746;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=SarUQKYdiAptZreLSab2/l/5gmpEC3sBuP1bqmrHsIU=;
        b=1Qsaau8UWOUGDcvVUy3iiDPtaM11SHRUwg9yE3OtHMKGhVH5bw6A3XBXm6sHE/sZTt
         LN3EUw+pHd3dD2QyskSjMmyulOTcwxJGKxnnvQQVZwNFrSedQPlRbRuIETNEyDzKisEd
         SKT4LGbM3eFPLBjD2EmmziZ5QuqlhRULm1MSqgxmnmHai53BuJkmBrNoSvR3OUXWE2X6
         A/FWTDLifkKQBTYiKKFPtEgMUjrSE3J40g+iN+Cg+bvnDdt5s/UkE0XcUaiUj+At68LF
         cJmQnqV6xdPIEoAKLErcLqkiQyl4oPxUlmn0oLtPpUjpJvSsviuAX4scSoghiXXqoaR/
         O4YA==
X-Forwarded-Encrypted: i=1; AL+hErGTBW+v4X77iKaouySueMrWC5i9GeSwstmKTCzJccDt6MKlevoqDLRcXltT/Me8JcBaVRE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFSWcrr78PCYQ2trtAkqbfggQpMU8JCRG//6U5aBsT7B0iVcdqz
	8tKonbWeQWSnhbyTbqaZIeQGKwnsefiWLeb+28quUA/T9RgYiBbVjG07oKYxN+/Y
X-Gm-Gg: AZFdTZeaezQqXQLPqdICIMTd5H2OYZ3AxQlUU5V2EsU4kHlQEF2D3PEa4Y3X9SyIAnH
	4Ia2tSymqdK8a48uxSfzlnu2uBIYFTILvVEKKalUEVjSzl0nBBy9cAG0r53t4VQYmbO3w46LvHN
	D6k9FHyiTFTxLpCKP/WZfZX+U3JSQ4bujkv9YI9hKOW0ei5Wei74DjwB+MYdQkZboeSa8oqm0Fu
	gGX9cjbB/Dcud+o/esmqaXnuVVJHRrx9iAZHpOy38svuCrZVM40GJxFaDgEDDPgfkzza1H58iXG
	iT0bzWD99iB/pYqzCbjoA2dSD2soTkM+waoCxpesRP100vT2teVQw3tZdSgFCduZJCuSYL046B/
	STAa9z/aOFUNvJtItDFiezgKZV/9IeBKkoRKuwKMqS7vOHMw9itpa79/XelfZf30+hmnglSp1El
	ld8dmr5T1QD0T5FzC3U8jqx3ECQGuHkNDjWzILlCcLghuBoa3ZS5CzQVQpZGlQOcMM1seytY8+8
	vMoLpr9xa3zDC2OTjYcCrJNYUPBawbbcannUlIeXp2NdQ9IBYN23I+h2/NBtau3U53bxEWk6kXP
	qAraXISm5Ck0IV6TbwCkliRF+LGWdh19ikhUjj8GkoVkRMBEcGP8XCTZeflCjn+GJw==
X-Received: by 2002:a05:6102:604c:b0:7a3:b2c2:2e70 with SMTP id ada2fe7eead31-7daec810887mr4276275137.11.1796582946270;
        Sun, 06 Dec 2026 10:49:06 -0800 (PST)
Received: from mail-vs1-f49.google.com (mail-vs1-f49.google.com. [209.85.217.49])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7dae97498c9sm4525513137.7.2026.12.06.10.49.06
        for <bpf@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 06 Dec 2026 10:49:06 -0800 (PST)
Received: by mail-vs1-f49.google.com with SMTP id ada2fe7eead31-7d2e1abf3eeso2391363137.1
        for <bpf@vger.kernel.org>; Sun, 06 Dec 2026 10:49:06 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHZi0Aiq6JEuWLBqX/w0RKMWjDw/NygP856UEvuZWWmvX/bEmuuLLEDryTNL+D7yOHZCiM=@vger.kernel.org
X-Received: by 2002:a05:6102:a53:b0:7db:1b97:9798 with SMTP id
 ada2fe7eead31-7db1b97a77dmr567029137.16.1796582595429; Sun, 06 Dec 2026
 10:43:15 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261126170538.3471057-1-visitorckw@gmail.com>
 <0eb06d3a00f2e4d56c2f25db16eb8b02160387281fe455b0e0e5d7466492657e@mail.kernel.org>
 <awiK1SMNCNxNipjQ@google.com>
In-Reply-To: <awiK1SMNCNxNipjQ@google.com>
From: Geert Uytterhoeven <geert@linux-m68k.org>
Date: Sun, 6 Dec 2026 19:43:04 +0100
X-Gmail-Original-Message-ID: <CAMuHMdWH6W3czaAkrfrQ-3A3bYB3u2V-JNZj80+jd0CEVvD3DA@mail.gmail.com>
X-Gm-Features: Aa3M54p6MFU_fbn5bOnMqFEnKqVIMZcfoK_OXhhOrL-7YHLKS_r_OdKwk9TGTOU
Message-ID: <CAMuHMdWH6W3czaAkrfrQ-3A3bYB3u2V-JNZj80+jd0CEVvD3DA@mail.gmail.com>
Subject: Re: [PATCH v12] m68k, bpf: Add initial BPF JIT compiler support
To: Kuan-Wei Chiu <visitorckw@gmail.com>
Cc: bot+bpf-ci@kernel.org, corbet@lwn.net, ast@kernel.org, 
	daniel@iogearbox.net, andrii@kernel.org, eddyz87@gmail.com, memxor@gmail.com, 
	gerg@linux-m68k.org, skhan@linuxfoundation.org, rdunlap@infradead.org, 
	martin.lau@linux.dev, song@kernel.org, yonghong.song@linux.dev, 
	jolsa@kernel.org, emil@etsalapatis.com, ihor.solodrai@linux.dev, 
	marscheng@google.com, eleanor15x@gmail.com, jserv@ccns.ncku.edu.tw, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-m68k@lists.linux-m68k.org, bpf@vger.kernel.org, daniel@thingy.jp, 
	martin.lau@kernel.org, mason@kernel.org
Content-Type: text/plain; charset="UTF-8"

On Thu, 26 Nov 2026 at 20:39, Kuan-Wei Chiu <visitorckw@gmail.com> wrote:
> On Thu, Nov 26, 2026 at 05:45:05PM +0000, bot+bpf-ci@kernel.org wrote:
> > > m68k, bpf: Add initial BPF JIT compiler support
> >
> > TL;DR: Nits only, no bug found: the m68k JIT hardcodes the tail-call limit
> > (0x7021) and the 44/48-byte prologue jump offset; suggests named constants and
> > a check so later edits don't quietly break tail calls.
>
> I'll hold off on respinning just for these nits and fold them in if a
> v13 is needed.

Thanks, will queue in the m68k tree for v7.5, with the hardcoded
0x21/33 replaced by MAX_TAIL_CALL_CNT.

Gr{oetje,eeting}s,

                        Geert

-- 
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                -- Linus Torvalds
