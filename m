Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796933995;
	b=uUKo7YpDNajUs25U3uexXSWbblkf8TR8xBjDyObDKwtRkFxaLH3eOYPM6sLOLqsMLruS
	 UY1U4gGLCsUImk41P4gAdDpGX5/eV5uLu4ebFcSdoe2spoGGb+yKyLTTS7k8TtU8A3t9p
	 emYULzvt2X/2guWlEKzd7r+NY5oPYvwMSTMziHDswt4IhGX0SZc+ARpOYXBDdSTi1JiEp
	 kQAFH3jpneuN2gwNH/BWcS0JZ1Cyzk4SUr3JOUvdYQeI3SKtnLyQAZMc1tbAP//n828DY
	 llADXsokUIccpMr/nZfxXxZVISXfiahTQsHsbYfSv2JfH5PQ0aNYGKtZFn0sF1VL8MQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796933995;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=UF9lwaIK7upRb3GOMJyQ/0Eh+Xuu9dDu1cgR46ueFTY=;
	b=Ryt2mMi9MrSPshmIoTIsb+ixoHKQwtwKia2bn/vZ01T68ZTK62ckUgo1wZeiNKmMirDV
	 jhEUjyDZZh5lYfpjBLVpBc2tl6mBCWeyR0f1z2D8zDsSgnK/cyMjFw6KbnMWJI8uZy42a
	 1Y7JfjSyx3nLR5Ah2V6IkMffo91NyMoQyMtRrJKuCx6uo/5/hAx6n5PGOzyaREqjGHoKR
	 QXDCalWyrbb2GSUTjLezLmkRlBabllVWWXZXZO2X2Ke0842Qr0Ay2Avr51FiRoQ34bDzU
	 x7jN4aUp3VoR6bfNl4b2hI5a+fWa2/lzfoTpVjSdx7sSFl8080Aeo+FYC8t4hZFIVUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oCieOZWG;
	arc=none smtp.remote-ip=209.85.222.45
Received: from mail-ua1-f45.google.com (mail-ua1-f45.google.com [209.85.222.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE9D8606A31D
	for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 20:19:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE9D8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oCieOZWG
Received: by mail-ua1-f45.google.com with SMTP id a1e0cc1a2514c-99e81f5ec91so58787241.2
        for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 12:19:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796933993; x=1797538793; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=UF9lwaIK7upRb3GOMJyQ/0Eh+Xuu9dDu1cgR46ueFTY=;
        b=oCieOZWG3BtD+udbssR9tJ5SGeHWEfcpagQln8iwd+rIgfO3MS1FzRzySQm1CcAm/y
         ZPAPjpJCq1Db7HelPwvl+gdtVWXN3PRCQu05IvX1aTijUuL861MtGmaTytD/AJrPqpay
         nNcdIrbX/Q5zFIWeCZbFmfL0XyRDN/SwqW/s4Np9UXTzj0o50LKOZGc03t7UOa6WKinM
         De048bERKJIkI0zgNwixfaBzUZWYc2fZg4yb7W6qKM5VzuoyQMzTT5bQcs74B2nLIUjl
         nmfTu+ZKaYSjRJaywPFJxXDuQ26gahMmiybWGTQc2OirGTPzFFhSkDwkDegLi9sQiU3p
         K6Kw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796933993; x=1797538793;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UF9lwaIK7upRb3GOMJyQ/0Eh+Xuu9dDu1cgR46ueFTY=;
        b=um+FDX780lbhUMqnUzT4lama7qXVuQ2WidQfsozRFoVLnYV5bnhroESRW/BYdv9uld
         a9I19XyX4xcNuZ0zwbjqlh4gnLYEMtNHXyHegCrlPoGKM22z6zqZ33IZVUswtzqWg6ym
         FHxobY5MgpxcKbZ3LBHMn9X2KdCMq8YLEfIcHo0TOFmjBHpbb5DrVWLmYqN+0Bvmijp9
         vw34A84c3aLZnZrtcoeG+vR7D+DiTjVfGone7MSyGATWslUsPrXK5tQLrrxIS3hf4YTD
         WZtnFKJApocDxnGO4TgD+bK/HhLJhZi6DUsY0K4ir53PfoAHIbFjL+YYEnhC1FjBQ8Wd
         DHaQ==
X-Forwarded-Encrypted: i=1; AL+hErFkxsSG5yo3KjrurDy0p9JKUpy9cjJl4RCMT+d17gJYEI6Pe6lxHNGQhzrW2Tw3oSlOAdA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGka/7stG1BwkoyF3es7dHAec8VpukEEo8Hx5LzFaZAzA/ooFyC
	ZzJD8g5vgvFIrir1KKOs8SRy57gw76GYmxcg+qNTrhiVsTC8vl7X1tFC
X-Gm-Gg: AZFdTZf3fyiyMdtThH68D/IrC3KGmJCuIU6qBgFIF8XStAngfnhLHGhjhMOq7M/CTlk
	N5jnOkjQREP2HyNt8k34HR5CPQgkJDDUlFtc8QRSko2jcTwoZdFOGzOSFYv/49nkq52ch+ePc5K
	fZObyxcyK9sRbTP4sCErGiv01h9u+rOjZ+qXC56NDVF4Glb+Yp8CUqvMd0qC2+ucFSbsf5XyX5z
	xWT0hFS72AbMo0AbHDs8KVWhx8Tog5+oGebSMLbvZeAb2EnvIYXUJyP68+NzZN1njslZbzi3o2S
	qdGm2UF1CGFKOeHs8kPwXDdoivoAWtV4uFIEvSFEGnm2QLJqKEfWkJ8RPMBFXn/zvX4Y7cKfE4f
	mqvsuNewl7HY/Wub1Qna3NH+IEOUt+1xK5M6BQJn9WGasZg4InukuQrwUbs9Ebem67yd5N20tPr
	8XSBBkXylMwKwsaKPYB98lOK1hi7lGYcEaptHYPHJHe4gUdJ03XBiB4F5IDtqytMmxcS8ZpltMY
	Ztm1SSMusbRCv3tVDssG6ARpAZO4Ie1QTP4DfH4tB2cp3O9Uc7Al1MfJT2PU14WEVRKnkNcUmki
	norAu+wOdDCTOo0csgNX7Bjjy8RO4rDLbX4KczjjcnCbtNf8l9LupTz8u1g2Ba7EIdDnZBkviIE
	bHnozqivHw+Ykkn+hLNXQ4L7jiilayKwObw==
X-Received: by 2002:a05:6102:50ab:b0:7db:12b3:1ec1 with SMTP id ada2fe7eead31-7db7324e63dmr253427137.16.1796933993350;
        Thu, 10 Dec 2026 12:19:53 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7db72dcfa26sm114405137.6.2026.12.10.12.19.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 12:19:52 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Thu, 10 Dec 2026 12:19:51 -0800
Message-Id: <DNHBXRLEXBDC.2XMLGDQV5B32B@gmail.com>
Cc: <daniel@iogearbox.net>, <andrii@kernel.org>, <eddyz87@gmail.com>,
 <memxor@gmail.com>, <martin.lau@linux.dev>, <song@kernel.org>,
 <yonghong.song@linux.dev>, <jolsa@kernel.org>, <emil@etsalapatis.com>,
 <ihor.solodrai@linux.dev>, <john.fastabend@gmail.com>, <shuah@kernel.org>,
 <linux-kselftest@vger.kernel.org>
Subject: Re: [RFC PATCH bpf-next 0/4] bpf: Track 4-byte spills into the half
 of a slot closer to FP
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Swarn Priya" <priya13swarn@gmail.com>, <bpf@vger.kernel.org>
In-Reply-To: <20261207212227.1207691-1-priya13swarn@gmail.com>
References: <20261207212227.1207691-1-priya13swarn@gmail.com>
Content-Transfer-Encoding: 8bit
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Mon, Dec 07, 2026 at 01:22 PM Swarn Priya <priya13swarn@gmail.com> wrote:
> The verifier tracks a spill only at the start of an 8-byte stack slot.
> A 4-byte store into the other half, closer to FP, makes that half
> STACK_MISC, so the stored value is unknown when it is loaded back.

You asked whether a slot can hold two spills:
https://lore.kernel.org/bpf/CALwH25TAC0T-rkOJT=hgQQ6Vpds0qGTSe8dFx+-y5nZ78AG1Rw@mail.gmail.com/
No. sizeof(struct bpf_stack_state) is 88 bytes today.
It's 136 with a 2nd scalar and 168 with a 2nd bpf_reg_state.
Every prog pays that for every slot in every state.

What compile do you use?
Can you fix it to give every spill its own 8-byte slot?
That's what llvm does for register spills.

> Compilers put two 32-bit variables in one slot: clang and gcc do so at
> -O0 for plain C locals, and at -O2 for volatile ones. We

The series doesn't fix the simplest such prog. clang -O2 emits:

  volatile u32 a = 3;       *(u32 *)(r10 - 4) = 3
  volatile u32 b = 4;       *(u32 *)(r10 - 8) = 4
  return buf[a];            w1 = *(u32 *)(r10 - 4)

r10 - 8 has no spill at the 1st store, so stack_low_half32() returns
false. w1 is unknown and the prog is still rejected.

> 1. Is the verification cost acceptable? veristat over the selftests
>    (8049 programs), without (A) and with (B) the series:

No. 
Pls use bpf-corpus from my github.
It shows that 6165 programs change.
The largest changes:

  prog                                insns                    states
  ----------------------------------  -----------------------  ------
  scx lavd_select_cpu                  21587 -> 82892 (+284%)   +267%
  kubearmor enforce_proc              112447 -> 84127  (-25%)    -25%
  selftests tcp_custom_syncookie       12913 -> 21093  (+63%)    +85%
  bad-bpf find_possible_addrs            696 ->  7426 (+967%)   +745%
  scx lavd_enqueue                     20540 -> 16509  (-20%)    -25%
  obi_packet_extender_validate_h2_tp    5850 ->  7400  (+26%)    +29%

Thankfully no prog is rejected, but lavd 4x jump is too mcuh.

> 2. Should the other half be tracked as well? A 4-byte store into the

>    slower to verify. Is an equation over the low 32 bits of a slot
>    something you would want? Likewise, a store into the half closer to

No to both. A 4-byte spill has an equation today. Patch 2 loses it.

The fills are worth fixing. They need no new state.
Pls drop patch 2 and respin the rest as in my reply to patch 1.

Drop RFC tag.

pw-bot: cr
