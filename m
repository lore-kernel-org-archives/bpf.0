Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796627981;
	b=tRpy8V/iTFZT6DsXUkxYzutCINv4T45vZ4QVrw9mz3RVJynQxhXpaR5gxY4fVreIx88Z
	 r3zM2e0j4u1G5Wm1I/IX4j7wWA27knYMN65PrjFXIDcGNyRQ+tTXmy8H8Zwr6TnBHVngG
	 4j+shHN6Ykmgia5rpysY7ZmKUHMjGAnVm0NyVRY835OY9vg8UKh2o8LPqFg9WwCpko55x
	 7PgF3TTM81YYqK/5shUeLRjAee+vSDMUSlWMAIIVBbOyRvjgeuWlkmKPA/zZHkKhqi7zF
	 WozX3SIwDxsxl6PnXEEXWIpIPr6kwEm9UmmVaSzfW/oyXesA7ESwVUvssP5Wzef7/1A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796627981;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=S00t1zuddUNs5vRpJg4cc7+y8eErbdhJ/VACWaGt/Oo=;
	b=m1qjjwcu6xuBU8greEwZtgi++MDCTs1Kcd2JoRZnHsZTpIjFpjxuijt2UN9xihblesCe
	 PbAuSrYQWixsItpLWcguac2jrnLyTjWTGDWFydUqvmSaEqlwYl001zH/8H3oPM6SBubf2
	 WhIbAKqDieiHi6XIE9Cj+iG6PoI1hLh6VU/DKvoHPvPc0LevOan7FK9Y1ovLuH/T1G74M
	 l7w1Z3U4cIw9X4eahn5fShXkV+WY3iTCrCFgfdbHAZzRzfJ+f3N9hcgFHiUieInmPzKOG
	 piD4U/ZQapUxxy6jUWfhqD5hmP+Fl1meHSSen/1fKAgWogGVYP6YuFhsLQn9dvS9E2Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="l9mXeLo/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.173
Received: from mail-oi1-f173.google.com (mail-oi1-f173.google.com [209.85.167.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 302D9606A31F
	for <bpf@vger.kernel.org>; Mon,  7 Dec 2026 07:19:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 302D9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l9mXeLo/
Received: by mail-oi1-f173.google.com with SMTP id 5614622812f47-4ed6d69bdfaso1838747b6e.3
        for <bpf@vger.kernel.org>; Sun, 06 Dec 2026 23:19:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796627980; cv=none;
        d=google.com; s=arc-20260327;
        b=YJyiu6Ehe5xLr8bJDx1aQKHfh6lDknEee+4sRvRFJEljbsS7ZmFKPnXnTaiFzxa66V
         zvDLi04Q7wlNi3LN3mkalJsiHYVM6PqMvvo8PBspADtnQtITcJIAYjvY/zdlM4izQTEf
         JmQ4QQpcyiVM1/dbEcCeB6spvtzeoHRng8cvY16r3PRjz/PhEXqmcBTG/uV8h+3TUW6e
         /meK/ar/T8WqvV65aOLJ+C8ABgrmTUudg3queYhsQ2dFusGVrwQLDcTdq4k3pFC2G8Wi
         kUoz5JYJTtD66cqmbd6TASQbMbQOsK7DfX/TonpjqV05WMQdyv0DTsJK3TsJP53NMNdz
         i/jQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=S00t1zuddUNs5vRpJg4cc7+y8eErbdhJ/VACWaGt/Oo=;
        fh=uA360uvxR9S0K/Y4Lovo7aIaGlBwzVBnnb2BKWupr/4=;
        b=S0v+DXbQrEkZlGV6mm8icwfOrh2cNgzgkWs4bXIqGNaHMjK1Cor1bNEce6CeWTa+DR
         7HNldO+Hnh4P0AZZohcAaKgvRzE5dS0gVNeDlz1Kj+jL16pNiAaPDLyC7It+0b9YYIEQ
         +75nqorEGYeG5bSoRi0lhk1rjYEdqoblXMewOc59jB9AI8ktZNiz3X7jVOvVwz7I7eTZ
         BULtxITckVd7p9+HK7ILXd/spVJO9wHPZshO6F9o4sPfnP6LBnCST7go6TFvXdqwvPq8
         YbbodMp1n64FohgUresvQrShldHwqsk4FdJXDEKde5cZMFfpCp8BPecDAqQXUI4q4BpG
         SdDA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796627980; x=1797232780; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=S00t1zuddUNs5vRpJg4cc7+y8eErbdhJ/VACWaGt/Oo=;
        b=l9mXeLo/aja7HldExLuR93qpsnbl0YphjUfk1oB0ngrnZMWsm3hNNk/maTH9ySftI7
         I703T/je1YQ+QLARduGrLtAyERFh1MrPGn0hzsERIo/SkUvQCswnbHRWD2V53JzFpkKq
         nufeDwNsgtwSGZBfAj92IGu3TmMoH1Uak9OdXmeKSGBj31RzqiNIqK2rOo4/s+SSck0n
         XJRCZoau2jGMkvOGqOx4Vp70z4cZTvaKvqmtzRD0OjMT1ohZJOXv0TwBF8kjC2kf5Z1x
         W2MvR2E/VAM06aT9bFxLnE8TOBVJeETID7mQZlrEDy3Wau/gHtmHxQNMvlZJkclQAIBj
         KmZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796627980; x=1797232780;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=S00t1zuddUNs5vRpJg4cc7+y8eErbdhJ/VACWaGt/Oo=;
        b=O8rOLIKj+R14RbQoFVPTzGI/sY2lEqX8jxCqEzng7t8eHN/0KoLxR5BRZGGiRivFGo
         ZsfFxlAU9ByANZ1rBwLlRB1OoIzKlKMA0GXY3IZa5T6QLixAdkXWFKTMBJ/jIbvs4eTv
         RtTiABF7FFML7BL3oP7trGuVOW85ndFzEXKWMVgX43bD4r4fjQ4Q/7T7ettOl0i7x0aq
         LT5Weu03FZju8UUSeslNBmUZrF8w1kA6IaAMAOrk6EpiMkes9WxZj4ccbIqQejarYEPp
         a+Vj4IPCiMVGO88VPG5u7Yp8DdJJxT3AdzjfvwaL0RvpL0wR0i84Kb/Mtj3iGVejml5B
         2NqQ==
X-Gm-Message-State: APuU4Z/dw+PNTMWuVitPEG0kyYK7II6gL+VFWV2hmBev8JcXpSYno2sJ
	QZKqQKasOxWzM5VxjI1sI5xnD3JIfIBTMEJr/JeTgEPBN865+myN2O920+rLNGJDB7DJ019JotV
	Cra1R0JeewkzEcFkyiTX0G516w322wVuFwGh81P0=
X-Gm-Gg: AZFdTZd7WGRtScJtiKoAnAhO5IuwwxD+lXkXVucb4xyvo8314Efswy3A/AM6oyBQGVD
	5wcG6wjuaioLskwF2jCT2NXWLAzk98r9+hgN2oxCu/9+219v14iqQ9QO8+NBjTIq8OzsK1jcICZ
	YD2xC8jqpNuMxU0Nu1rCed7SF739txgYqUlJTPzY+E11Eo5vgq18EcKHlh9gIVLfcOn344c6SDl
	N5Yo7leX1ANPoexqOs5Q/Ysxn0j+mfwoTbo5Gds2ChEiB5CMximJ/LkqJ6PHzro/1uRWwhNI5OW
	r9BOfJD2w5ZL0Ba8ehk8+f0GoUfJ+uxT9i6c2Rbun/5b99GiVuOQHvxrBnwU7zF9UAuZAFWwcmp
	7NNNze333wTQ4N+7sJG3U7L44jkwygQxCAbzJy2knm7qVjSWI1ei87BFGJ1ufgid97bES
X-Received: by 2002:a05:6808:11d0:b0:571:a186:d6a8 with SMTP id
 5614622812f47-57f205e282fmr7298216b6e.17.1796627980044; Sun, 06 Dec 2026
 23:19:40 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207065554.1051065-1-priya13swarn@gmail.com>
 <20261207065554.1051065-3-priya13swarn@gmail.com> <sashiko-outbox-253449@kernel.org>
In-Reply-To: <sashiko-outbox-253449@kernel.org>
From: Swarn Priya <priya13swarn@gmail.com>
Date: Sun, 6 Dec 2026 23:19:28 -0800
X-Gm-Features: Aa3M54oamq7dQg938zm11s5kRNuppZGlb-yuBU06DDhBFnES8FJD80UMt_97BFA
Message-ID: <CALwH25SeGCfMr0x1ukrgc-X2bHq3oV2S68Z9o9hX-B7rZ7PNGA@mail.gmail.com>
Subject: Re: [PATCH bpf-next 2/2] selftests/bpf: Test 32-bit results whose
 range is not computed
To: sashiko-reviews@lists.linux.dev
Cc: bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Thanks. Right: with x in [128, 255], x << 31 is not 0 for odd x, so
the check does not depend on the count 32. In v2 I will test w7 >>=3D
w6, and w7 <<=3D w6 with bit 31 cleared, in two separate programs.


On Sun, Dec 6, 2026 at 11:10=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] selftests/bpf: weak w7 =3D=3D 0 check in
>   not_known_shift32_lower_half()
> --
>
> commit 96dedcfd3c574c64ce34cf618c6772038926e0ec
> Author: Swarn Priya <priya13swarn@gmail.com>
>
> selftests/bpf: Test 32-bit results whose range is not computed
>
> This commit adds BPF selftests verifying that 32-bit shifts and signed
> division/modulo with a range including 32 zero-extend the upper 32 bits
> while leaving the lower 32 bits of such a shift unknown.
>
> > diff --git a/tools/testing/selftests/bpf/progs/verifier_alu_range.c b/t=
ools/testing/selftests/bpf/progs/verifier_alu_range.c
> > index 649739cc93157..e000bf2b121de 100644
> > --- a/tools/testing/selftests/bpf/progs/verifier_alu_range.c
> > +++ b/tools/testing/selftests/bpf/progs/verifier_alu_range.c
>
> [ ... ]
>
> > +BAD("not known: the lower half of a 32-bit shift by 31 or 32 is not kn=
own")
> > +__naked void not_known_shift32_lower_half(void)
> > +{
> > +     ALU(31, 1, 128, 127, "w7 <<=3D w6;" UNLESS("w7 =3D=3D 0"));
> > +}
>
> [Severity: Low]
> Does the w7 =3D=3D 0 check actually catch the verifier computing bounds f=
or a
> 32-bit left shift by 32?
>
> With w7 in [128, 255], odd values shifted left by 31 already produce
> 0x80000000, so w7 =3D=3D 0 is unprovable for shift count 31 alone.
>
> If is_safe_to_compute_dst_reg_range() fell through to
> scalar32_min_max_lsh() for count 32, tnum_lshift(subreg, 31) would
> falsely zero bits 0..30 while leaving bit 31 unknown, so this test would
> still pass.
>
> Testing "w7 >>=3D w6;" UNLESS("w7 =3D=3D 0") or masking out bit 31 before=
 the
> check would catch unsound bound computation for count 32 as well.
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207065554.10=
51065-1-priya13swarn@gmail.com?part=3D2
