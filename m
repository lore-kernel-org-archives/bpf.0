Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798005651;
	b=cdQkOCda/obIZL4H2M8u4FPVYrAcwSqLnGMlM6yJQZc338HGv2ZB3GgGtKySu962ZLPe
	 Noi1rqMQtNZoDsgiBDUNJIET8yn4wQrY7qc1EumUQK1SNEZNLULwYIVU5TjQVtjMgOqT/
	 Ku+5x43laaXqz+pwL+eYYogU/c1ZXyAvirD2+2V98MMcG1oAVlxZYDZ0CxQM80+oCIgCK
	 oC8u4dlP3CVIfCvVTd8Pv6/SECbe3Gpm5pyXjdjm5yRRyXZMWQnPjB9SXazgbpDLg0Wll
	 7QKtKtwmQeVGubwlwU7aRGXSCfet9IvImpkSqEB/Fiue6yGtKjecZSy7JtfSKmG0ZKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798005651;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:From:To:Cc:Subject:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=5B0l/znijpPXldE7XcerdnKolx2jQ3DhE/QoMOJJvFg=;
	b=wuDwGWZlnng0Q/dMuUZPK1/x1RLO/MF/AM65hWPGQrp2oTA06vTxDQKzEwKSPB4LQF5S
	 dh5V5rndiT3DOrnHlGofH2aNTaMYBs9+2D8hLhQ1imspOW/qCzNcz1WeR2xBenbzMiv+P
	 ZXiyQ6dW2iTDc0qVhf64oNTxWgXM83B0KWOeSHj63mn966NELT+TFJgJzfz5i39TgkJSh
	 RW8tzaRN1Qx3N9W6ZPZrK2u2cD/9+ocXDQ7K+VWQYLuzTVVqK3HnnQQwjYhC6kKGPiPPo
	 bb6UpqipR4c+MRzhXjWC55nhemNRefTyqrqR2Kg0LnnBLUwR7+apbaf17u2RH+ISOVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iFpYz5Vt;
	arc=none smtp.remote-ip=209.85.222.49
Received: from mail-ua1-f49.google.com (mail-ua1-f49.google.com [209.85.222.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32C81606A31A
	for <bpf@vger.kernel.org>; Wed, 23 Dec 2026 06:00:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32C81606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iFpYz5Vt
Received: by mail-ua1-f49.google.com with SMTP id a1e0cc1a2514c-9a37c38413fso847910241.2
        for <bpf@vger.kernel.org>; Tue, 22 Dec 2026 22:00:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798005650; x=1798610450; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to
         :subject:cc:to:from:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5B0l/znijpPXldE7XcerdnKolx2jQ3DhE/QoMOJJvFg=;
        b=iFpYz5Vt3CYdfmzBgssNSNvzJHh1j+nFYCo32/TUqABsmLls7ayNOlaokPgmW88mEV
         mPHPwmvmycZVtwpPzq4FjYc2GHl90pTExFar6e1KEntAJVbCbdOml4+w0B9lqYib/5PZ
         qLXI1e9R6kexS4Pr5JJIbVxA+UaG1DPGRSevTwTeFWFBpXKBJxBp+r8txN9XonSfRjDZ
         c1As0+W+YNnzhovftM8yWsOCn70H5zQ9C4QD2dBcTsbQe52CyUqJjkAVCmemspHAB2xs
         GE7mnE+ds070RATDhDecutyuErqDRo0AYfTpVMPr+tRu9zVpHEu5kwU+msHOiS1xzzRT
         F1sg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798005650; x=1798610450;
        h=mime-version:content-transfer-encoding:references:in-reply-to
         :subject:cc:to:from:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5B0l/znijpPXldE7XcerdnKolx2jQ3DhE/QoMOJJvFg=;
        b=J0VmzRFXpzgG0q8xGsZqsvwjQLHMffsT28DKYbyK1M3tljJab4teZi90p9au8Fp5RZ
         C48rDwI3E++aor3xw7+ukSnf6ARbyIny054eABp9EfsNYj4ESzB73N1CIkJlpkOGBS6g
         eDyS7gm7XmeGaWBeRCveNdVRw/UmG+lrc87F6YWEcSKw4S0sOxQZNpOajZyYqAlxX7Yn
         EBFictwcUpzcVukbvWYJaQ1p8pbhEeDAJoNwf/bzhhnTXwtNbl+0brhKOr+M8SxnjpTo
         tEzy6AxAZynatn0inWjpo8ShNuemufX+m0oeXFPBUq6eld2hx7jdfIadD50PcBX2KvvO
         7U+A==
X-Forwarded-Encrypted: i=1; AL+hErH/vx9DPA3jp/HMilTM5if1FmV6taLyH23PUEfU9z3/0etLBCHxWM3jKnv9XqZQ/FS+OBg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEWeBSEJZhBl80xSL+LHyH2cDXd5NbYPA/OFzDjLYaDv8gIWA3i
	rbG6/flUrDwZembn4axmHkb5yIfqPHUNZkxei+Oqc9wIvoBf0SR3voN5
X-Gm-Gg: AZFdTZdco7SQsn0OeunDzOlIS8o7CNW+5eM71XMyajsdCRVFJT17AiCbJY59dpMBRyC
	UE0LX1/OGXnhC0BGY9nP/vAAEqMYez4Edofa1oY+0GPvYMqynRhLpJ93PgIy94TTLX0MNIAXyN6
	UsAJmR6Yl5NRuIAKW2GuHGGsc8w/h81EDMq8SXJMIq6nAZaJXakJaLsbbbMPqPQP2h4UwmMM2bY
	BcfG/eoLlrshPnn68tEETvaQMYd/BXzWkqNduEk8Zeh1Tua9NXUUG3TGWYc+bvGBRiFzfdfnrNP
	rh+6NTSsMhP1s5OBp756sPNFFuvz8Sp+RRez7aPdOK2GfQG7N+G36CW7Hf6246xrbME4X1toiRy
	liXybTY1mqActUq4dzUlm8do9vxjtXD7F56AzW+F2PLtOJgRdgNeFrHe1ZV1bLetmTSj+h5Ly4Z
	FO42BxLWqm6HhhX3ikfPohXX6XXhuO8gvqkGk+O4Xkk807VksZQ6ofKnIG5G3+sJxxIUYpxo2qn
	KtpmjedXlbkRUg/HCcD4W/bolG8X8HsOWhtJc4Y9ETaVhqoYS7TkDbLCwyg+qXxQzhuqq2JS0DL
	QQRCHwyZ5IzJp0bIIr1fu25BFCNno5MCZxwIvD/GC23gHwolGjNr0KwAkWwi09C95kxoRVIC0r8
	JQze4kj2WX/snmm4uYo5gMsun7FCSPoSqdjiap+hgt6UizU2hobktXhy3fMVSSS1bwlWoP8QaAw
	==
X-Received: by 2002:a05:6102:5049:b0:7da:c675:10cc with SMTP id ada2fe7eead31-7ddc005af7bmr1851153137.21.1798005649961;
        Tue, 22 Dec 2026 22:00:49 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a359267fd4sm2976063241.10.2026.12.22.22.00.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 22:00:48 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Tue, 22 Dec 2026 22:00:47 -0800
Message-Id: <DNRVT3C3XMM4.1PQ74PUIDESX3@gmail.com>
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "nullKratos" <jorgeekratos@gmail.com>, <bpf@vger.kernel.org>
Cc: <linux-riscv@lists.infradead.org>, <linux-kselftest@vger.kernel.org>,
 <bjorn@kernel.org>, <pulehui@huawei.com>, <shuah@kernel.org>
Subject: Re: [RFC PATCH bpf-next v2 0/6] bpf: Protect instruction pages
 during verification and JIT compilation
In-Reply-To: <cover.1798001241.git.jorgeekratos@gmail.com>
References: <cover.1798001241.git.jorgeekratos@gmail.com>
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

On Tue, Dec 22, 2026 at 09:10 PM nullKratos <jorgeekratos@gmail.com> wrote:
> The verifier changes BPF instructions as it resolves map references,
> rewrites context accesses and fixes up helper calls. Today the loader
> leaves the instruction pages writable while those passes run.

Nack. That's a lot of complexity for no real gain in security.
An attacker who can write to kernel memory doesn't need bpf.
And the verified prog still goes through writable memory:

  patch_image_emit()    scratch[] = insnsi[]        <- writable
                        insnsi[] = scratch[]
  JIT                   rw_image[] = native code    <- writable
                        image[] = rw_image[]
                        prog->bpf_func = image      <- stays writable

> The option defaults to off on x86-64, arm64 and riscv64. Small
> programs can cost an extra page. In x86-64 QEMU, memlock for 64
> two-instruction programs rose from 256 KiB to 512 KiB. DirectMap4k
> stayed 6 to 10 MiB above its starting value 30 seconds after close
> in three runs with boot tests disabled. I'd appreciate feedback on
> whether that cost is acceptable for an opt-in setting.

No. Not even as opt-in. It undoes commit e1608f3fa857.
The cost for insns of a JITed prog:

                       today      with the option
  -------------------  ---------  ----------------------------------
  load                 vmalloc()  + TLB flush, direct map split
  rewrite of skb->len  one store  text_mutex on x86-64 and riscv64,
                                  IPI to all CPUs on arm64
  hard-wired branch    one store  text_mutex or IPI
  patch list commit    memcpy()   text_mutex or IPI for every
                                  16 Kbytes of the whole prog
  free                 vfree()    + TLB flush, 2 per page on riscv64

Every entry from bpf_prog_alloc_entries() pays for load and free too.
It pays twice when its insns don't fit in one page.

More batching or bpf_arch_copy_insns() for arm64 won't change
the answer. Every load still calls set_memory_ro().

> All 13 KUnit cases passed on x86-64, arm64 and riscv64. The timer and
> per-CPU selftests passed with KASAN and lockdep at all three hardening
> levels on x86-64.

Patch 1 breaks the build of selftests/bpf and sched_ext progs.

Pls PLEASE be human and teach your bots some sanity.

pw-bot: cr
