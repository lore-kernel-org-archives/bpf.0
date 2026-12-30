Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798645652;
	b=Ig/6z5JI/BbAYEZ6IPy7794D52i3I4PHMDscXdnghAJ1PNpL5zRJ2ALz4lTInSCnYgy8
	 KLnPZLJK9E09SFGZshJO3Fe4LwoLIDI2Ubn2KXzrGfQZlFRkQYq2tLIGGPuK0CnIFnckJ
	 etuQAzRbqMg1IA1052DGYKtLQT44uZwiIGfsgZ8TInMzRSst+FA6VUW+dzYwO8PvAev9D
	 Dj9l6xh0RDEo2xmBGLBfuvbAOzBNDw9uwN0BBoMxFSW94r1k5aUTa5k4++hQCaLdrk9ST
	 yT3cDs+fiGLf+Y+OxgnGk7Q3YFG3PZoU+ZfmZrzc/Wl3jrxeWK+QlA9pR1kSLQk8H4w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798645652;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=/GKEzTgmfWEafzrhmFwj9r7C4y78VZipW4pkIpGk6kQ=;
	b=xaocaYg+tTcUyZSb0W0Dh//kj4RoAYRquEeH7g+m+uPXA4getaIVmZZEWEYvj707cxDe
	 uQzjEiCMe7vWlvIbhQsjy9KDgIC5wOLwj5Ku5/fOv2gypGLBeOrdSG/0861rq4Gh0p/Hj
	 yUOM3OJXKttO0l4zFGRo1Fk1CHuh1yZ43DbE44YVKQ+phJeKwtFm1URIwtz0GK+ANNcQC
	 IiuLh1N0zuez2TEFsAcK5OF4disAkEyx3L6VY9oKlS4fGUqD3TO65xKJi/+BhLJQcJXkt
	 37NTqAs+g4XYM+PUy0wuUsR6GAlWG+ysW0Lff+QLTIUUowpZub7WWlxvNgJwXMrLp5g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FO6avhJJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.182
Received: from mail-yw1-f182.google.com (mail-yw1-f182.google.com [209.85.128.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 181E8606A31F
	for <bpf@vger.kernel.org>; Wed, 30 Dec 2026 15:47:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 181E8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FO6avhJJ
Received: by mail-yw1-f182.google.com with SMTP id 00721157ae682-8b7d5547177so62171537b3.0
        for <bpf@vger.kernel.org>; Wed, 30 Dec 2026 07:47:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798645651; cv=none;
        d=google.com; s=arc-20260327;
        b=SOVITb67/3hoit2OB78b6oqM+RF4TgIP4nx0dEoMtki2t1Sh30cQVKJBX9LfLe+3ZO
         w/VhtFa04FMgr6csmN7IN/kLZWgAq4LmaL9A8/lrHsfruk3TboQy/mT/GQSZfmDXNC9S
         hFA2UVFxzF6XvGpeOOZeQQaOie42mFKnljA51qJDxOZWS1sUmCuioeqzSA722ASLXkOp
         h5qrjlzN6ZVo+E0DMi+aA4eEO77u/Ys57xzCcxK7hzmpQUWG0eh0+2pGyCoqNcjvi9/T
         YuU8jl5EkDMBPDfkcYZ3fwJ6VNEOMhaWEqACxgu4pXXy7k5RGBcFVrDOIZtt4dZzYoJg
         meTw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=/GKEzTgmfWEafzrhmFwj9r7C4y78VZipW4pkIpGk6kQ=;
        fh=uA360uvxR9S0K/Y4Lovo7aIaGlBwzVBnnb2BKWupr/4=;
        b=PWjpyVtkCb0Xf2btkgfX8XZNwu1nW6yI9Uc0gsTEIeloT3Y5pPleATfGbIT/HyltJD
         ajlHBnjLERbec/Llatd5u6REhwFdZ9Ca6O//UxANmWTB5lYMuvABnJ1b1WHkHvlXmZ74
         Xjak/HNOlJgw7X7nWN7v5Ig0St4g95P0SsK6XZQ9Lv0nYwh/WTFTH1pOpIPEe5JcATZQ
         89bHJ+0TtIOA4HJoMdcD/WfHFiNCgOaFw9GjVxv+K6H1OvKpTUZ5nu7nHPQExjU0bGAu
         PhsMljXHwVWUnqyqHYrIzUGI2NMi2Gw3t4PIFli05jjuDdR5D3kH5Nwx3gwI3r7Yke0F
         fXzA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798645651; x=1799250451; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/GKEzTgmfWEafzrhmFwj9r7C4y78VZipW4pkIpGk6kQ=;
        b=FO6avhJJ3WE/IqhbxTIR9Ny7PO1nJfVhzhxn4Ma0x9+DCUXdOSB96eYnuVnspc2IqQ
         KBn571ovNXXUhQcw9p4VW7Vvjv3NQAQ6Sc9/tb1bgJm9tx8SZMFMByXNLmSlYZ//ENyf
         pksFeKXxkmy9h17b1qN8++YZZ9tvMzNNP9t8lGwGRZf7jb+iyuhc+I2mvjAMiuktquN5
         6ad8il3J6e5eFvAFmUXQnyTmHwyhgA5rRXIMzcWuwmsOI/pK4iHjtw4M9KQXn29kxoCR
         Sw35fT5ew/hgeR0GH8uzcDdyKT3O/xyZyaoUzAScmlHSXM+qVM+bnJhmDoaRJsH0bDzh
         5+mw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798645651; x=1799250451;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/GKEzTgmfWEafzrhmFwj9r7C4y78VZipW4pkIpGk6kQ=;
        b=130427PkptMd3sZ6XshOsVP6gwi2UBCbFYB1lFMXaC82ZM8pbHkPxHhb7jydoVf7q1
         v0qRtc9lyLu9/y8YRzeQNcimxiGq3EuJsj80pba+3sKSS1x0VJYJ07XqKOZ6o3tarJcr
         vO75fkkO0HV48Qtrn0oNFu27KEKwV+xbQWQREJkaLoy6W+ON+BZtDIGUhbiBVBeQlm7M
         +OL1Vc8j5UeDBkVVWgqDwQYUbU8jgCgtT9A7ZFbDpwuqn48i/xNzyDxyE4te/LBsuC2x
         9r1nD+5aOPADwISEt1iYW6Pjwm0fJZuKem0YeV60KRAa73XRalYUC8d5xkV4K02/yl06
         8mCQ==
X-Gm-Message-State: AB4q+uEAawXj/UJUiGjcF+hFROHDyIhiltZwYazQNZLocj/KUYISGdvY
	Oo/8urCd4FiwuscFHKx7yBT8f3QIL9mkU4JV5Mg7r2hE1Rm2xn4J2n0rue2W/k3xbT3hfWJf/Ge
	6Hx5kZH28+MsjoTCWIwJDms2vnHPdB8ECPV3c
X-Gm-Gg: AZFdTZc+d1nFBmauklpEdzUNeWmy6S3cjzQLW9R9yCgN7ukQt/4Ne/kox3EMzjCgzaG
	wCu5UETjXWxo7ZOU3l6EBMUcswtj1j8fEp5GmLkq8nxGMMMzooxj/RX+/L5d5XdOsnCnnSAl0qH
	zvYUMpJYZNh/xEFZl1uvercwFDboZDgFHCn1TEEoYZnADyVsK5I8QPEG7JAjKStZPhcZD622sga
	WSBtVu4xrHsqiDbcL+oNddPg44IR6idGA7Om4VWtBzn0+V8oWrQ3/qHzREbOVweaYOLYb3b+TsN
	p1kM1TvaB3OUdTBZLTvgVjGtnkkmNU4OGTn2Yter3r2EXLJnumoKnhfjNN6Nb7FSmBcXA0T9FZG
	Vc7D0RcfbP4Vh8zBXGCyFRzfPWtBCqMoOXEdDMoFsEkcushgzpsI+dajvyxokHT6WtVP1mkLXwV
	qs72r2
X-Received: by 2002:a05:690c:dd3:b0:8b9:3ed7:ed35 with SMTP id
 00721157ae682-8b93ed7efb5mr51208267b3.93.1798645650967; Wed, 30 Dec 2026
 07:47:30 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261230154516.153997-1-a.s.protopopov@gmail.com> <sashiko-outbox-292992@kernel.org>
In-Reply-To: <sashiko-outbox-292992@kernel.org>
From: Anton Protopopov <a.s.protopopov@gmail.com>
Date: Wed, 30 Dec 2026 16:47:18 +0100
X-Gm-Features: Aa3M54ode9QVPlv1JlxfIk8XUikxER13YXpYJAUiHKuzHoDTS1vOQubzM-RrO3k
Message-ID: <CAGn_itw3krUPRV8P2df3PrL2rrhAx+AABwj6i-hgpaqnYycogA@mail.gmail.com>
Subject: Re: [PATCH bpf-next] selftests/bpf: Skip bpf_gotox if the kernel has
 no indirect jumps
To: sashiko-reviews@lists.linux.dev
Cc: bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 30, 2026 at 4:41=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] selftests/bpf: missing Fixes trailer for bpf_gotox skip bug fix
> --
>
> commit 0f68335cec008ab549b1a92badc4e3326f82ec4b
> Author: Anton Protopopov <a.s.protopopov@gmail.com>
>
> > selftests/bpf: Skip bpf_gotox if the kernel has no indirect jumps
> >
> > The bpf_gotox test is skipped if the compiler doesn't support
> > indirect jumps. This is the case for clang 21, which the BPF CI uses
> > now. But clang 22 and later with -mcpu=3Dv4 emits indirect jumps for
> > any arch, while only the x86, arm64, powerpc64 and riscv64 JITs
> > support them, and the interpreter doesn't. So, with a newer clang, on
> > s390x or with the JIT disabled, the skeleton will fail to load with
> > -ENOTSUPP, and the test will fail instead of being skipped.
> >
> > Add a helper, is_gotox_supported(), which checks the arch and that
> > the JIT is enabled, and skip the test if it returns false. The helper
> > is in testing_helpers.c, so that other tests which use indirect jumps
> > can use it too.
> >
> > Signed-off-by: Anton Protopopov <a.s.protopopov@gmail.com>
>
> [Severity: Low]
> This fixes test_bpf_gotox() failing instead of skipping when the kernel
> does not support indirect jumps.  Should this include:
>
>   Fixes: ac4d838ce122 ("selftests/bpf: add C-level selftests for indirect=
 jumps")

Yeah, kinda, because in reality this was never ran in CI. I also doubt
it needs to be backported. I will add it in v2, if there's one.

> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230154516.15=
3997-1-a.s.protopopov@gmail.com?part=3D1
