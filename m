Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796934702;
	b=z9zyGKsoaWla1Ae1KSbVx4CWTYi1C2x84He6eDGLee5S2DHlgIbxDo9dkW6erFVh6n7V
	 DeqIFxdoLdShQK476Jsc/BJyUF5CLHcBSg2HF2hJk1urcrfxXVg470z01DXOqLUiUCDXH
	 Evz/nQo5equu+XDPBz7UeIvmV+IOxq7uYduWLn1li2VFAmM3+R62SPvn5vUXRh07ZEiWM
	 a3nTrTQ2v0SnzTUEw+0vqB0HIDonlGRw4ZAPK2zOCw/UnvEiFq1R7NgZnvGnAMlgcO5CH
	 nSyW5kpeQlCVXKv8MWSqz8fUQ8YGh9Zu8KrS2t0KQMks20J66Z0yObU4UT/BOplumcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796934702;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=A/yfXKvpgl1b5FbPLu5pm5MKZ9mOABqRrnUaxQEQ1+M=;
	b=3L9Tc0IL4q1oCsI7DR3lHVmv7LMc9tqWL0dfOSvGAj0uV/NZUb+Mu77AUVTlyBjiDz4f
	 G+usv4QrPuMTT6dftuXyygNhecyFARSGxt6HTXq7Kad4MuGp65Og+t8dTbGOM/U2k2KeJ
	 Wl55iFl9LGg2vjq5xz/botvE8rOFy7zY69TViyNSP7dN25uTBk7W+LiYZELQ6SoqYPhUR
	 2DNgKm5dGHewINSDyQ/neZ4ukei0E6aaFzqd0+SaB7uMk2KQv5wSyPaPTayP++JT4qUVu
	 HytZ8K9eSBXBlTVckbwM/TmeOZeLGLeEKp1CYJKaA71XTVNz9OqfrbXVPC/vM6O3tuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DASX49YP;
	arc=none smtp.remote-ip=209.85.222.51
Received: from mail-ua1-f51.google.com (mail-ua1-f51.google.com [209.85.222.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15392606A329
	for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 20:31:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15392606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DASX49YP
Received: by mail-ua1-f51.google.com with SMTP id a1e0cc1a2514c-990703f817fso68292241.1
        for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 12:31:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796934701; x=1797539501; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=A/yfXKvpgl1b5FbPLu5pm5MKZ9mOABqRrnUaxQEQ1+M=;
        b=DASX49YPnwB9oWgxxWiPZ1YNV4uhQHvil5NVeNLTzkhVyp3lPwfhMuQj0cFa7W95QV
         jJeUG3eECiOFPe2bDygvk4/5se5QoZuyYLvN1ueeH70be7ZketBUJMG2TDcnfppI/r3e
         fDeLeSftHR1EvVNxtke14IuUmpPA0IOAl0xO3sgTpAVyLD9xnrL7SYQm48EpLE7WNxVj
         R2CJYHKfuNOTlUhOR2H6c1cLztky//ssdLNaKrE8s+UCr+YR6aKgpXhFZkIiCMKJGhSy
         i+PhTXamewwbFSfxhFSAoe4YXA1Gz79dVOOVp9offFzb52ZOGD+t7Kt4SrZVxT729sC9
         +GlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796934701; x=1797539501;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=A/yfXKvpgl1b5FbPLu5pm5MKZ9mOABqRrnUaxQEQ1+M=;
        b=MoPXkL+L9ETplOufLI8RNe65o10k1exljrq+FOhhwYWWA4qEUANRdfm4+5z54o5+y1
         KoZgN2ZBUKUdoWvuNpJ1hws9sFgZhvCOVCAIdmVoYXL8d1K0PtloK1sBP4IlNLu5Xkvv
         NZkeeSEsNIjDXjuAE68sElqW95lmrO4EsVMdipOI3Jo1xQa+jxrgm2KNLPW4eQgdP845
         ASzBOkZ0lqbuAQWy3saE6qgu4xNka9pp8mhNkTO8VPRhw3BKJJfP1mBSXLyegnmmw+Sm
         dtDzoqrw3AT1D8Ze36Iax8E0FYlZb8caqN2b2R/wWz3n4RidVgFkCJleWdogfiD94CU9
         7B8w==
X-Forwarded-Encrypted: i=1; AL+hErFQm08yl9aXFLNpHDB6AHRLLKZx+5qItdV4VeRw5qFuTeEnOy4APZxFw8/DIuYOvVXCKDo=@vger.kernel.org
X-Gm-Message-State: AB4q+uFMRrzrtwJdmrgNgQXi7UpC0vfSJG6j6aLVHsad+w+sDrLxNM7A
	zA+OFkOS4iXXGWuRTGknQwKzg6qfo/qecSI/kQr35PVuSnbUYhZyHeMc
X-Gm-Gg: AZFdTZcuRC7YLj0SsbIQJBzVbEykRZym16hhIWlVYnL/0EouAGwD1MxOi/Ca+uSvXzh
	aB4SuzVKXV+PEnOaysDoE4E2Rskgm5D63QuQIEyTCNvRy2SISx88rJo/DHgRl6oLKa2RWoTLom4
	IBt1PwxiNSja5O+HUoJt6LNiKKyPsWnt1q62/2NdYtStxRcLZPMVxL0N4oxHj0Ts9FgZTrrQDan
	ivdg/G2lCQoqVTtMTARLig/1F6yrG2hpwSixQEvhvUxZlp2AP4VA9qBfM7wmtYkTCvdyWkLOB6v
	4ZSUuB10oQt1OOoUkN5lggXDZdrZmig/yDeExoO2ahskC94F9S+XmTkebYqnLLRz/Wl64CQ1tl/
	L7uFxR2bWRRcrVRH0g7re8jS/SvhTKndN7ZXU1NGzL7lVGtNaVbtpDGh6lRGWdAqtBePEeBRdnR
	U/yVmUxWUOsTlO+IjN/m0hPhSUtYUKnVnleRt/VO1jP2onttv1ofGKKkSLnk7DQAtqcVByLIYQI
	MvNURLqbMIPI8jkT+oTU0PKEWNLqqfraS/Tf8rEX8ZoC8JN+rVM4lIHZHWSU/ySr3JD8CQ2T5i2
	rtz5loVwF5QhLQQ/xnDkZdT7myzCXlazaoAutJ21KRuxtJkIxDLebTxHXMkdExv0fhsH0hO/6Gu
	6A7qKk3rIay8t8Z/nMtvpteQMuyJ3z2zn6A==
X-Received: by 2002:a05:6102:290a:b0:7cc:2712:caf2 with SMTP id ada2fe7eead31-7db732e28fdmr276118137.23.1796934700733;
        Thu, 10 Dec 2026 12:31:40 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7db72ec1306sm126797137.9.2026.12.10.12.31.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 12:31:40 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Thu, 10 Dec 2026 12:31:38 -0800
Message-Id: <DNHC6S5NPTWD.DLITIUOWSOVT@gmail.com>
Cc: <daniel@iogearbox.net>, <andrii@kernel.org>, <eddyz87@gmail.com>,
 <memxor@gmail.com>, <martin.lau@linux.dev>, <song@kernel.org>,
 <yonghong.song@linux.dev>, <jolsa@kernel.org>, <emil@etsalapatis.com>,
 <ihor.solodrai@linux.dev>
Subject: Re: [PATCH bpf-next] libbpf: Ignore integer names in
 bpf_core_types_match()
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: =?utf-8?q?Mehmet_R=C4=B1fat_=C3=96zkal?= <mehmetozkal12@gmail.com>,
 <bpf@vger.kernel.org>
In-Reply-To: <20261210201239.334816-1-mehmetozkal12@gmail.com>
References: <20261210201239.334816-1-mehmetozkal12@gmail.com>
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

On Thu, Dec 10, 2026 at 11:12 PM Mehmet Rıfat Özkal <mehmetozkal12@gmail.com> wrote:
> Skip the name check for integers; the BTF_KIND_INT case already compares
> size and signedness. Names of all other kinds are still compared.

Haowen sent the same fix last week. See my reply to
"libbpf: Ignore integer type names in CO-RE type matching".

This patch has the same problem.
char is signed in bpf progs and unsigned in the kernel.
LSM hooks with 'const char *' args, like sb_mount, still don't match.

Let's continue in Haowen's thread.

pw-bot: cr
