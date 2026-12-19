Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.133
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797671811;
	b=SNCyW8sxx2gx85WLe2Qu4lpCTtSRPuj9RqkngcISZWtidP5Tb8jFJ1SaQu5eROXUfMIy
	 yVNhJ5TwCupig+4n9vAkTNjBEo//4e6kNU8HGa93mdKJGdZHMfFwNPtqWeqVkJ1HedSb6
	 MeX/x5Gudwc+0L0xmrh3cOQMQdGI7Ec28ANyF76mNQM0O77RFxHPQ7AyX24lx/GFoIMA7
	 glGD06Kqjh+RPQ9FGU8kbUo/PtZZ5hESfia4snb0SfSntu4ORaqMESxDaiTf/W/hhWV3G
	 Ntd8F/kW5tYwrPESgwi52KBCnkm+qlL3LYn/hzrSwyQRyxJCqINUhPttE+JHFYUHYsw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797671811;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=NHg8GQ/3vYZHOQAPJZT+h8354m9vUkLf78D4i1Jom+E=;
	b=G3EXDszso6y5nxZeRfG9Z8zXU5Lyn/2UTNnJKXBnj/vYxnMybnsB0qveeTNiZS+u3lxj
	 hGzkB24ZRwS8o5G8x30UneVOfYti11gYxSsMcYQZgA7vkkQ6lpDHneqADA+oiNbGq7YaC
	 ui5LZ/uVr6VC1CbaqEHZ/IMLE3gIp+8WErhnckT+QM1k6KtR0YgF/9Vm8IkDQI1I45yMn
	 4w06Mhzs48n6DO8Ut2FD8fmHCLWhRUHLg68V65V/K2Pkn/HokngKQdKMvSM4kcQEMJ2wD
	 nFcAw0QZ3vwBwsIbNFcduYMiAC6UhHZ4i8OLPrHbSVgh5BPeTjCZgvmZQos7v3WOF+g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nbB8qQB6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.133
Received: from mail-yx2-f5.google.com (mail-yx2-f5.google.com [74.125.224.133])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E794C606A337
	for <bpf@vger.kernel.org>; Sat, 19 Dec 2026 09:16:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E794C606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nbB8qQB6
Received: by mail-yx2-f5.google.com with SMTP id 00721157ae682-8b7d067fa27so4702157b3.0
        for <bpf@vger.kernel.org>; Sat, 19 Dec 2026 01:16:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797671810; cv=none;
        d=google.com; s=arc-20260327;
        b=Dm0bP2jtZW/r8juDAy93Xxv7WoLsiyCtoPQiX6EkGA5X24fKYi9no3wwy+RP4WMEJU
         RUabim9jyscvqTuJkT/OkWkVsx0XJkewWVX36W1oquE485N35oGpXFFmBfIXyZEAexXe
         h4vr/9SX4kWSV3NQO73YGgTneaUHtTpon64RF5djE6l8raYxyV5WyqVbgp8SeOvqRz86
         Tm7aI2DwjxhRfZQt+f0sS7OtZtq2uPk7pxvrZNwhBdpoaq+zST0GzLIwUZ+Jk/NhS7wr
         dBFrB1IDuBfFwTVS/xqPwAasr61iPq1+wbs5NlkvS5f+UnAv5dUBtw+V2SvvJvf034t0
         et1Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=NHg8GQ/3vYZHOQAPJZT+h8354m9vUkLf78D4i1Jom+E=;
        fh=M9bYLYPHu28U6FAWzpfrB5h7aFmqR48anZHS8dlHCN4=;
        b=o5hyQOXZoZv/HU8SASV8m5ui6SYwBCGvqEW8Jx7FyLZysO5y+Ph8yH3zndNbFQube3
         u3nhaAOpWFTPxv9UOUBzCekMkWuGyTKOTr8LMnkkvCRk2kFiSM9TvVAv3NjsS82DToQW
         dyrEoJGBOqxabGDYahYAoM8dPFu4OmfdhvyJqtE8EplwRpeivpMuM0qb6gP33VyMadpS
         q2Hl0COkvSKnevnW2hkt27hPx6xux6wAM9pXJyZ4gz/iPdvrdJwWJBlsCB1hzF6vjYoR
         JkrrYIZJ9TIMCeDRyeiXx1q9m9fgDGKelK3IOAtMan128RzEKL8qjEvtRGMUrSZ9N0bj
         RJQQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797671810; x=1798276610; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NHg8GQ/3vYZHOQAPJZT+h8354m9vUkLf78D4i1Jom+E=;
        b=nbB8qQB6epkEDkyRhjDtKr2SPL3naG5D50tjiHHoFNkx98gLMPZPwsm93+I18JfoI7
         Rkv0E0otYGlQE8M6M4IHZJJLAS6mBi87PSyUqbXdc0IU3BLxoPSxiKdQkdCg/8I+2Dg7
         E9JsMBbmdUBiPkqnCir4O5U5BlZXkOvroHTXP40oOJEzYcbxVdQ/iqR7HdUxowRPu2Mg
         WVvjkMse3Y04azvLxWQl4s/j2atVdtax1zGxa9kuOzRROQklyHxQJx1ZssJF4Nml7hC9
         EQG4QyC8wCnF22XiTYdyrfknV/wYArm5NYgTkC02ycwwHD/sa28eE80wjcQI+u3ZwxOI
         9tbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797671810; x=1798276610;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NHg8GQ/3vYZHOQAPJZT+h8354m9vUkLf78D4i1Jom+E=;
        b=DOfDdHed2j+olMJ7mr230Wh0o8dduwEc8Lrn+KVUwcWyhn0T0beK057M+1dXVo2csz
         s0Bj7yJWTnI6e2f+ixzVWT+XNp3sELd7rLVfPWBWHCtGQbX/pHKI65Vp5mE2TKTFDe6h
         llGjNJuUBd8o3Caybw4hYzIlSJGEIpbDSQQ4DB80JaHTLp3fmN2P150Swfqb5NsFHwFi
         ya5JuXuR3DIv83c/zE4nC7qp0S+/z5dMr0hY1/zAhxK0/eWi74hxPq7lcM1JUA6wIsjw
         uMt2ahy0jOJFRDvlyYSs5dNhsiIi1zOxzJAuNoCM38s6Xvn6AaQVl+nw6V7lU09UGbVs
         /UHQ==
X-Forwarded-Encrypted: i=1; AL+hErGuuo7AtRymtfTf1DnMNTBsW9cHs7HB4Xbe1hJ6oREOra4uVT46EfHOAtyWfNv0pZ58HWs=@vger.kernel.org
X-Gm-Message-State: AB4q+uHWHznJC4ZLWEMdlD1qi2IEdgl0xjt9Oss0+2f7cjusxIX48Cmm
	cz5SGei86nL1PdO4K8tX6nnkHBsgVqBZ4LU3pz24MTo+jSUUodIQiJcCMZKgV3LtyM4r9khZ1OM
	fFe+rSnsFTO6+6896TJ6f2ewv9pu7KBI=
X-Gm-Gg: AZFdTZfexZ/owrnwgwJRuV/yP1+KQ+hRXNPWPEovXIE7RJeft5qACNtPcB+naN1K/St
	cD645PkMe1iNqMT+HTaqq811e86+f5IRPLRPYybqCq8ajc6E/QSjNOe1zI8a7PoNW+wcFs5quao
	O1opHktAi68bJWTbv+vQoTWDBT18v4ueSQTkJOaursi91G2rV1gX2a/bMV25O4Vr2darC8j+d5Q
	hiVQiR5ksyEQEsFgsEa1IBTMbq/c+GVYD1kgLHDCf4TRj1uQyc7R7MXO+DmkohqD7TXxM7uYxpS
	mseARQygfjSaqxHIncr+vFkikTq0PZW72X8ddrMyYf8Z3wC4Yjo3BmIR/uH2eI+ORQZXG82/sPt
	689S8DNgrRL66J1YDnZ+mAnZCnzAdHEUAWVgaAtExonJOdTS2/zsRzFu0ub8=
X-Received: by 2002:a05:690c:7107:b0:8b8:e833:e7 with SMTP id
 00721157ae682-8b8e833032emr2597897b3.53.1797671809532; Sat, 19 Dec 2026
 01:16:49 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261219082030.725312-1-l1za0.sec@gmail.com> <179766869808.382735.6722072224640598624@kernel.org>
In-Reply-To: <179766869808.382735.6722072224640598624@kernel.org>
From: Li Zao <l1za0.sec@gmail.com>
Date: Sat, 19 Dec 2026 17:16:36 +0800
X-Gm-Features: Aa3M54rzGZhCpUDXSlteDEYOdaj-en2Jsi4F4G9tFJMMNa8fUKaLj-HbqjtVD2s
Message-ID: <CAAwbnpcHCFnB74P+PNK2LoxwmYRv85yPBMiPw5=2vQf-Sk2sSA@mail.gmail.com>
Subject: Re: [PATCH] gve: free XSK buffer when DQO redirect fails
To: netdev-bot+sinfo@kernel.org
Cc: joshwash@google.com, hramamurthy@google.com, andrew+netdev@lunn.ch, 
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	ast@kernel.org, daniel@iogearbox.net, hawk@kernel.org, 
	john.fastabend@gmail.com, sdf@fomichev.me, jordanrhee@google.com, 
	nktgrg@google.com, kees@kernel.org, eddiephillips@google.com, 
	maolson@google.com, jeroendb@google.com, willemb@google.com, 
	pkaligineedi@google.com, netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
	bpf@vger.kernel.org, Yihe Zhang <l1zao@zju.edu.cn>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 19, 2026 at 4:25=E2=80=AFPM <netdev-bot+sinfo@kernel.org> wrote=
:
>
> Hi!
>
> This is an automated message. This series looks like a fix, but its
> commit messages seem to be missing some information:
>
>  - How the issue was discovered, e.g. hit in production, hit during
>    development, syzbot report, manual code inspection, LLM or static
>    analysis tool scan.
>
>  - Whether the issue was actually triggered, or is only theoretical
>    (e.g. found by LLM and not proven at runtime). If it was triggered
>    please include the symptoms, like the stack trace or kernel messages.
>
>  - What hardware the change was tested on. For driver fixes please
>    mention the device (and if relevant firmware version) used for
>    testing, or say that the change was not tested on real hardware.
>
> Please do not repost the series just to address the above. Instead,
> reply to this email with the missing information, so that reviewers
> can take it into account.
>
> *IMPORTANT*: If you do repost (for other reasons) - please include
> the relevant info in the cover letter or commit messages.
> --
> The evaluation is done by an LLM so it may be wrong, if you think
> that is the case please reply and explain.


Hi,

The issue was identified by a tool developed by our research group.
The tool combines static analysis with LLM-based analysis to identify
potential bugs in Linux kernel drivers.

These issues were identified through analysis only and have not been
triggered or reproduced at runtime. Therefore, we do not have runtime
symptoms or corresponding kernel logs to report.

Best regards,
Haocheng, Yihe
