Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798833456;
	b=O/e7KQ/c/rAzKQJJXCzktTbK2jyCjBqZTW5hMc+lLwxZzRTpLMkDPdHED09N9y+P3/qM
	 y2Iln7M6jSIrbSbKv94IB1Ig8M6W2Yth0s/FA6+ANFZgG6PNJPQ/gEDexFzvRKi/nm1LG
	 732vexo24PH770kzN/0cNDQQX4JA/zh9ZHS1fsXQhST+WcJdUgUasg7RiOocz6pRrbtfq
	 D0eWeN1tt/38agcS7eN1U4Ja0crrixZcbz26pSRMZxt/aSqcOAR54SJR0LDehl9wGldxS
	 cKoHuJfqO3V9d1hI1p+LUs8T3/yT/X6/LvGlGdUKeuRV40sWlERwi7kI0qlFWF7Cn6w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798833456;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=SYk9FwOAUvkx3smZt9Kb7EIj9Gj9UCbcjxJcs/C31Xo=;
	b=oR9uyrO+QQuLm1SNgFhPs6ujTeIZeq9MPA3FtlyHAFa87wjnywsjpjImNwqPK1iatyB+
	 IqoL3bVleiu2fY0HG6P8XwVD7kUWt4pX1ivDg8+06/LlfSDZCmgtT3RAEKJbH6hdPJ4Yp
	 ScSYzUFb5B521TDpBA/EoTQ+FfD7PhP5SwfRCfbeLeYr56wNgxAV9SSvvzNS9nRD7xilF
	 rDn3aAX/HX8UB6kNbGqdYkfn3BHjvOI042agf2gw28D5mGs6THph5CtHztdJ5w6n44tKj
	 RD3gsY1cXHE3Tca52rkM4r+q4biVgRgoXH+/Jyw01wdVx5TaX2lqE2xu0jVm0aeZ85w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=anyfinetworks.com;
	spf=pass smtp.mailfrom=anyfinetworks.com;
	dkim=pass header.d=anyfinetworks.com header.i=@anyfinetworks.com header.a=rsa-sha256 header.s=google header.b=ENi8NKbZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.52
Received: from mail-ua1-f52.google.com (mail-ua1-f52.google.com [209.85.222.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD06C606A31F
	for <bpf@vger.kernel.org>; Fri,  1 Jan 2027 19:57:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD06C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=anyfinetworks.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=anyfinetworks.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=anyfinetworks.com header.i=@anyfinetworks.com header.a=rsa-sha256 header.s=google header.b=ENi8NKbZ
Received: by mail-ua1-f52.google.com with SMTP id a1e0cc1a2514c-9a39eaa5751so3974074241.0
        for <bpf@vger.kernel.org>; Fri, 01 Jan 2027 11:57:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798833455; cv=none;
        d=google.com; s=arc-20260327;
        b=mMPbT7llYqoLBtt2m2MDpIvvrKZFys0vwkDkO1lrxVtqmursMjLrLCdSOqtPvR55q0
         vyAVS0KeqiB3Q+aHHizHImGF0usKOQNNnirwvIJkQlwZrKIuYFxAobrvy5sSp9Xc6F8X
         uL1gM8xRmFLR59ITA1+5wg4na+JsAPKhn4X8/oU8gvhqiA3YnzwofM7EwMd+gwR/VEy7
         YL7SMk+o1P8hhCfQtilKcjWD8ekaXZqxSP/3dlq4wtrXgpKZy/CGsJAKTLyPJ+IGSKHO
         0WDpo5fw8Yi8DWwa6EXgAs2PwiG89ooeuPm0y8dgxei6RYFy2LyrtpUNKUxbpETdxngN
         KRDw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=SYk9FwOAUvkx3smZt9Kb7EIj9Gj9UCbcjxJcs/C31Xo=;
        fh=ArzoceGgM+VqZx8GG/BPZ/hMXpMyyNdyrhLud9XJAbY=;
        b=lJhyDw/5K3JRJKT9hgf/MPVWjLZU3QEfGGZLTdHcmjJAcPQNUyH6WyAhRW+5ZQZ7A7
         ObMnrx/ASRECFHyXo7NJAaryR18DVm9ZJIe786yvKstdMp3VVUQUnDZ4uF3FjCUERv30
         IyyJ1D6YAAQkNYl6T3Fe5wcy+P4sdsSkBt9+6ZM3SgHYfbCvNAkfiCmRecmhWd/QrS7R
         kx8gLTZ9bPAFh6k7mfhdzYlxNdcKW0mjHfHOspMH4nakufR2C0+T+WrGUSLNWpON5F4+
         VFuC5MKpDVUPrHRsJ3BXua5aImc+jenv3IEBwTGiNBu86dsWg/pmkGzPZ4W814VyOkIr
         kT8Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=anyfinetworks.com; s=google; t=1798833455; x=1799438255; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SYk9FwOAUvkx3smZt9Kb7EIj9Gj9UCbcjxJcs/C31Xo=;
        b=ENi8NKbZEEVYXNRx1Dq9bHZLr8SL/WRqpStMsPYvlNsUhf/OfvQHo2lLrqfnkmi+mv
         obhjzjhUXQi1S8Terl1NDr47PisKBW6k97fblej+zXJP9VjOUDxjXv17LyU5aZr5SEO6
         kbQ+U7k4X9dbhfAn4MQYKL6fSpN1QS88g5ADgJYtKqFTK30TH8/3c0VvR/M5uYMfRQun
         vnVBkqW2xEcBxoqqADI0+52wBi0d7mm9H1kLvDq/YkPb8u0pTsZvkrt6GkTjGOzagoPO
         EwYGaZjlE8ppIShhhHdZ/RJXMj2jVODa6jUIqy8Lehqn4m/ZVHaRW2ixsWFx6YkP9FMv
         h/Ww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798833455; x=1799438255;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SYk9FwOAUvkx3smZt9Kb7EIj9Gj9UCbcjxJcs/C31Xo=;
        b=1eocpOukz9sJADSbF/NJe4/zZH6ahB/LO5jB5k1LaXUUoe8lAuphKQIikoiNKU+3XB
         /i/3/623Er8jWydtwFkkFtE+GhNesDLI0ZlKHyo1eXvoyDFLP5hVVtJa2FITwzcbyhFv
         /Bwys/rhRorCWHc4eqc3V9H/u7FWjuVipipiJyV/211hNYWtu/fPdNQoqkax0m3Ou8v3
         PnYKRWfsX6ZVfORclrx1jx7vXzR9PJKkIYoAgBdDYZxYkyADh7rZ1jlGIrTjn0LiP3Yv
         I/6IkZSGFvtRA+fX9DcSeg/Rrxft/Be3kmXqyti9VA1/VceZGcU07VQiTqixCzLC67mC
         K8ew==
X-Forwarded-Encrypted: i=1; AL+hErEDCBxuW9biiM0qvBd+wja/u88DVPwVKnua7M+2lEnLvGx1v6jPZA2E5bztfx3M0PKvzWI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHpqP7z5JK5Rc0S9AoBXK0SrhV/V2DBQk55feNPBN/f3uCtH1iG
	wXhPlV5uJhazM70L99YSxpJTdCPXPsziNCygOEmxtYwtcgIRGFb5HtbzevZPMdl9U0F9FbGSZ/X
	aowoLfgxrbjPsoLbKId2EENKJPq6z/oduWyQXlfP1Ow==
X-Gm-Gg: AZFdTZcfnYRocQotoYtImMpdGARnfUkspsyt+r3uQIhm0o7PjYe2NYlNS6GDKyZylaY
	iqZo0ZAA36rs5q4j9b8SKP02xXcnswRUtbULTLEsRCxqsvM/qSWDrTBfYqM3fYpNuej1NxZc1eG
	CMrhdL6isDWbmVkXiKNDlDyzKI+8o0l0X80OBUtV0qvuLZUd7BFYsq46gNCih2qVpBp2E3GHEAu
	weN6EuPXHgoG5kM2oR3puJhhUPHECIcJretTh9ufoybiJ+UIGHZyR8VypXn0fFM597inXNjyqty
	3iaDrEFIG+TgdrX4UZ16d/mXmAeIn9DCXE+iAYAZjllErvGGBDoQuAjW//x+2q2WIrF/S3OE25z
	e3ncC1ejZd7T0zPJf/ZLtqjFNJTD79iLgsokJSEXYpN/pZafXXZLmjD4mig==
X-Received: by 2002:a05:6102:3f55:b0:7dd:b2b7:3c2 with SMTP id
 ada2fe7eead31-7ddbfca2793mr10737876137.0.1798833454727; Fri, 01 Jan 2027
 11:57:34 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261228120155.58498-1-pepe.schlehofer@gmail.com> <20261228120155.58498-3-pepe.schlehofer@gmail.com>
In-Reply-To: <20261228120155.58498-3-pepe.schlehofer@gmail.com>
From: Johan Almbladh <johan.almbladh@anyfinetworks.com>
Date: Fri, 1 Jan 2027 20:57:23 +0100
X-Gm-Features: Aa3M54rayDlG6MEY9SFeB4j4oCIUHyfw068OZqQYv_mTwqeJ1HXP6ujJhQbcWF8
Message-ID: <CAM1=_QQQVohQ_25mzMKXQGBRt6eK1kXtjRhor-LG-FMhqzkViw@mail.gmail.com>
Subject: Re: [PATCH bpf 2/3] bpf, mips: Do not use gp as a temporary register
 in the 32-bit JIT
To: Josef Schlehofer <pepe.schlehofer@gmail.com>
Cc: Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Paul Burton <paulburton@kernel.org>, 
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	"Maciej W . Rozycki" <macro@orcam.me.uk>, Nicholas Dudar <main.kalliope@gmail.com>, bpf@vger.kernel.org, 
	linux-mips@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 28, 2026 at 1:02=E2=80=AFPM Josef Schlehofer
<pepe.schlehofer@gmail.com> wrote:
>
> The 32-bit JIT uses the gp register for one half of BPF_REG_AX and
> restores it only in the epilogue. But the kernel keeps the pointer to the
> current thread_info in gp. Kernel functions that the program calls use it=
,
> and interrupt handlers too, because the exception entry code does not set
> gp again when it comes from kernel mode. With a wrong pointer the kernel
> crashes or hangs.

Thanks for catching this. The JIT does not use $k0 and $k1 for this
exact reason, but I was not aware that the kernel uses $gp to hold the
thread_info pointer.

> BPF_REG_AX is used for constant blinding, but also in normal programs. Th=
e
> verifier uses it for signed divisions by a register, and also when a tc
> program reads skb->tstamp. In QEMU, both hang Linux 6.12.122, 6.18.68,
> 7.3.10 and 7.4 when the program runs many times. With
> net.core.bpf_jit_harden=3D2, Linux 7.3.10 hangs in one of the first tests=
 of
> its test_bpf module.
>
> Use the ra register instead. The JIT already saves and restores ra when a
> program changes it, and nothing needs BPF_REG_AX after a call.

The value of AX may still be needed by the BPF program after its own
function calls. The 32-bit JIT implements some complex 64-bit BPF
instructions using helper calls, for example 64-bit atomics.

Since $ra is overwritten by jalr and holds the return address after
the call, isn't the AX value lost in these cases? $ra is marked as
callee-saved, but nothing saves and restores it around helper calls.

I haven't verified this, but I think adding $ra to JIT_CALLER_REGS
should be sufficient to preserve AX across such calls.

Thanks,
Johan
