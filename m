Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797399337;
	b=4WV3oiEWUFPZ5+a+Aak+FK2n4yx9Of21FApWh6n/tHqdk/6Ga+oCevXLfMLuJu9E69oo
	 R6dgfUVB53EXZhl+pZe5LPFgnpU5OK2XPUB0jukM+e8ybNBAbdKM5yzqwJl5eHSmQpngC
	 Xd3bIUkkWgqtNrrK7Do9iWQp1EJMsI2UjxdmOiFCPsc/l6PlO6ZF2WTpbN/7GYEb+DC6f
	 oCCiWfAjJPTy32gUVbUPPmV3b7jvEwEdopZjGgc43++0ob0uEE+8iWPFiRrOmMXdTx2iX
	 7GB01P8ECNc7n9BTgPsjnTrvH8NrRNLxqKXubSbABaQaB15aHZMG8aISq3iNa1y6Alw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797399337;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Subject:From:To:Cc:X-Mailer:References:In-Reply-To;
	bh=RA0oSRcDnQ14VZFRaEqrxK07m179cEdHjh3q5933pWc=;
	b=5HdsrS1Zb7Op4PokTEj825vYllNNyhAQpEY6H+5pNeIQHlz7HsQcmavEILZsabwUC1TW
	 MeTZ9GrzVKBlPsHCw2w1H+QMyEKZ7en7K60ef7gAJEP1NtkZqnv297Lv7+4E5yZHk1i/D
	 KFznzXah71fUye8XqU8cFZkwP0JbG/g610rp1MtE3B1FVKHSxrPsmTUerXyyka2msYPlw
	 io+7X3/I/Im2Gz7ZW0822wx2NRKY7bRoK71Jsd12+VDUTTtnhf4Qmn6cLPvirC+YXyyhm
	 evJ1+VoW9bxZ2OEGJwqdFv/JhQAhCeVf6pq0YgC9hPlFi3Es7cDNVcxWWflWlEp/Eqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BxrTEiRo;
	arc=none smtp.remote-ip=209.85.217.41
Received: from mail-vs1-f41.google.com (mail-vs1-f41.google.com [209.85.217.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4518606A31F
	for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 05:35:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4518606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BxrTEiRo
Received: by mail-vs1-f41.google.com with SMTP id ada2fe7eead31-7d2dc1ac787so494003137.2
        for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 21:35:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797399336; x=1798004136; darn=vger.kernel.org;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=RA0oSRcDnQ14VZFRaEqrxK07m179cEdHjh3q5933pWc=;
        b=BxrTEiRoZNDfq0SSYhrlY0Kdtygm6kUmj1X+IHpqP3Q3zCi9XZUqn05q0TLjHtpE5g
         ssasL/Y0tVetvQGu6xXh1YUFF2uetD4X1TyAepcy1HR++aAeW/f1dWJP8a5OhZ/Z0sPu
         KhnhUCc4sIsHP58/IpMjTLVpsdjAhbDcWvSqogP51d9qzK8HQcoAhe6qzQBeuKdlQERt
         +NIJ60Q+3F9tgG017Sdv6M8qe8kGmJ8bhHuun8r8DeHhBBqwkWV0SgzDkaGU23+GCgID
         wElQYftTn/R9JT84Svgpf7S7d+p+iqWam2O2E5UYpIJqCtzNdDiBDXCO3ALmdTJ0dTdH
         VmJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797399336; x=1798004136;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RA0oSRcDnQ14VZFRaEqrxK07m179cEdHjh3q5933pWc=;
        b=0Vd79LoDffm0vdEmfcBlmBCwCpJ4gJ6dJPFLsXANU3sxzBP5Rb36HsRSVWviQm083K
         h81n0c2yGDv16FCQ+ez26SmLH1Zf0gQGDQPDZ1XT+bammsIvvqc+Xbx0PxaQSdlHMcPN
         ihaOjBp8CM12ryGwJAUDgvq6qCGA4KMTvDXIOdftYeeD++dy3tm42WU/PC4TKhm6GcwE
         bM+aif7FBR+REqohtiCedzxku337Gah0m1IX8clA7nt9+22Rxq22qoyrl56s+jShVCDj
         v3UWpffv3ZHFd1SlL0Bfd2Yen9p8b8RiHWUqnWNL7LE0GlFVQ55zaOxyOjT4OiBL8ZLQ
         fICw==
X-Forwarded-Encrypted: i=1; AL+hErFt1rCb6PsWpYrWUDkbscx34iXrP1bUyV4Q1MGdLP4XqgGIImWkxGgg5TEzlINVa16577A=@vger.kernel.org
X-Gm-Message-State: AB4q+uE3nQfjtUv2TbzkL5TnCeCh1RiAd1KpeIIsrrSTbH6LsiBVZTpm
	aLdYMlK9E5n1oGh544R56F5CqeQngCDGPykPw5hyKbiTNcHSmDI8euOW
X-Gm-Gg: AZFdTZc/jQTtCCCpHKrRItDKDe1tUuDEhVDQkhWsiXCZkp08dkf/tbU5A9s8FTZcG7J
	ttvnaWDMlMcOA5K6QjQs5ULaTHEnEDFYGQ/xdXDp1Ugar75zTsu2ZFdiiHvReFjuG0EC89ptjZO
	lC5dyrDO2lQo9ThOZoGAfqVv3j+BsQUT7i9fzzWkmLfCXtvUaJSo3E2neh6u/98tZZRqT5AoAib
	f036NnC2Mh5j1wH4+p5C9f1qNcVtps4GdV5G6eYLheSi0kkHspTTEyhQlgbadp8SgsGxOzGduJb
	aVb3HLnZgZLdS+usT/L0IFr3Ub1XPSXoMMTOziX9IpKtg27zbiaZM0/wYdExIqAMu2zmmV7ZYMg
	yasiuSf9hYLTQyPsCw/PaViCLc56LcPtITI6CERVeU+4/pfipSXy+YUcQgnB3qSaAF7GUoEjAMk
	dmc5gJqC68oI+C4nzUhd0jvUZzxrwVNy1dvkUrkD/dP7iNDh6syBefksGaJlXQlLaGZyTetkq/W
	ZHeaTFCOadGKzSJfzrGdCo37rddNi8055nML4rmP9TMlsrCp+1gda4PLvZYVQqMz4JxoWB6H1Yd
	zh6Y1LRkmMZ8NLTwExva1KYvLkhCFV/ZOCS2ve4PrspTuXvIhK6IVLEvZY1noz3UiLPwJmZdHgn
	4szx3eQJ6iRda7qMcFMBvg8WUUG103Osf0o1Q7vJeh1c5Q/chYjlfj9c=
X-Received: by 2002:a05:6102:1608:b0:7db:2005:4c24 with SMTP id ada2fe7eead31-7dbd03a6f7amr865087137.34.1797399335496;
        Tue, 15 Dec 2026 21:35:35 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7dbc052e37dsm1300488137.1.2026.12.15.21.35.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 21:35:34 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 15 Dec 2026 21:35:31 -0800
Message-Id: <DNLWVXX32S8R.3V1QLH6G5KANC@gmail.com>
Subject: Re: [REGRESSION] bpf: SCEV loop widening rejects packet access
 through pkt_ptr + loop counter
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Eduard Zingerman" <eddyz87@gmail.com>,
 =?utf-8?q?Aur=C3=A9lien_Deroide?= <aurelien.deroide@exoscale.ch>,
 <bpf@vger.kernel.org>, "Alexei Starovoitov" <ast@kernel.org>
Cc: <regressions@lists.linux.dev>, "Daniel Borkmann" <daniel@iogearbox.net>,
 "Andrii Nakryiko" <andrii@kernel.org>
X-Mailer: aerc 0.22.0
References: <20261214100104.4015511-1-aurelien.deroide@exoscale.ch>
 <776c17ab04c306fa22115c825b280b571da9820e.camel@gmail.com>
In-Reply-To: <776c17ab04c306fa22115c825b280b571da9820e.camel@gmail.com>

On Mon Dec 14, 2026 at 9:47 AM PST, Eduard Zingerman wrote:
> On Mon, 2026-12-14 at 11:00 +0100, Aur=C3=A9lien Deroide wrote:
>> Hi,
>>=20
>> Since v7.4-rc1 the verifier rejects XDP programs that v7.3 accepts. This
>> happens when a loop adds its counter to a packet pointer that was
>> checked against data_end before the loop. This is the shape of the
>> memcpy()/memset()/memmove() loops that aya-ebpf provides for Rust BPF
>> programs, so copies within a packet using these fail to load:
>>=20
>>   invalid access to packet, off=3D70 size=3D1, R4(id=3D1,off=3D70,r=3D0)
>>   R4 min value is outside of the allowed memory range
>>=20
>> We hit this in CI, where we load an XDP program written in Rust with
>> aya, as root, on upstream kernels. The program loads on v7.3, and
>> is rejected from v7.4-rc1 to v7.4-rc6. The program also loads correctly
>> on bpf-next.
>>=20
>> Minimal reproducer
>> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
>>=20
>> This is the loop of aya-ebpf's memcpy(), 'for i in 0..n { *dest.add(i)
>> =3D *src.add(i) }', for a 6-byte copy from pkt+70 to pkt+0:
>>=20
>>   0: r2 =3D *(u32 *)(r1 + 0)       ; xdp->data
>>   1: r3 =3D *(u32 *)(r1 + 4)       ; xdp->data_end
>>   2: r4 =3D r2
>>   3: r4 +=3D 76
>>   4: if r4 > r3 goto 16          ; 76 bytes are in the packet
>>   5: r1 =3D r2                     ; dst =3D pkt + 0
>>   6: r2 +=3D 70                    ; src =3D pkt + 70
>>   7: r3 =3D 0                      ; i =3D 0
>>   8: r4 =3D r2                     ; loop head
>>   9: r4 +=3D r3                    ; src + i
>>  10: r5 =3D *(u8 *)(r4 + 0)        ; reads pkt[70..75]
>>  11: r4 =3D r1
>>  12: r4 +=3D r3                    ; dst + i
>>  13: *(u8 *)(r4 + 0) =3D r5        ; writes pkt[0..5]
>>  14: r3 +=3D 1
>>  15: if r3 < 6 goto 8
>>  16: r0 =3D 0
>>  17: exit
>>=20
>> Every access is within the 76 bytes checked at insn 4. The same
>> program is below as a selftest for verifier_scev.c.
>>=20
>> As a control program, the same 6-byte copy written with incrementing
>> pointers instead of a counter added to them still loads on v7.4-rc6.
>> Insns 0-7 are the same as above, except that insn 4 jumps to the end of
>> this shorter program:
>>=20
>>   8: r5 =3D *(u8 *)(r2 + 0)        ; loop head
>>   9: *(u8 *)(r1 + 0) =3D r5
>>  10: r2 +=3D 1                     ; src++
>>  11: r1 +=3D 1                     ; dst++
>>  12: r3 +=3D 1
>>  13: if r3 < 6 goto 8
>>=20
>> This loop is widened too, but the widened registers are the packet
>> pointers themselves, and they keep their range. With log_level 2:
>>=20
>>   loop header at 8, widening r2 to 70..75 step 1
>>   8: ... R2=3Dpkt(id=3D2,r=3D76,smin=3Dumin=3Dsmin32=3Dumin32=3D70,smax=
=3Dumax=3Dsmax32=3Dumax32=3D75,...)
>>=20
>> r2 has the same offsets 70..75 as r4 at insn 10 of the reproducer, with
>> r=3D76 instead of r=3D0. What breaks is a widened scalar added to a pack=
et
>> pointer that does not change in the loop.
>
> Bacporting [1] to the `bpf` branch helps.
> Alexei, how would you like to handle this?

We wait until bpf-next merged and then people who care about
old kernel do backports themselves.
