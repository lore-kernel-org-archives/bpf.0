Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797884509;
	b=28z+JDGuYOuojGi0BF+kvSbi9NR6cInZzy5FeTLBxn3tZq+YUKDxwBD1cp5jzrKvjowo
	 Rd0lPYVi9996Y7kVacf/k4viEy0eBPzKThX3UIymkzcpVTnpZt9jnGT0lXolZrfioiUXs
	 1Vu8dmwEnPuVq+VUmsx5Fdo8+QvnwI/H9/E7LPCp2613hBo7+7QyhgFbtG6P8D2BW+hXJ
	 Vi1Z7/W26hbk85UhbknxNFvxGu/yKope7uZggNu27wdGQmVVnAMn37EqcPdey37CT6bta
	 6bBJhEdQ3MLlTzyM2UaaXGCJxbwZYKG4tS+23G1v0e8KhkmTdB7HniGrSkArg8vx2ZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797884509;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Content-Type:Date:
	 Message-Id:Cc:Subject:From:To:In-Reply-To:References:
	 Content-Transfer-Encoding:MIME-Version;
	bh=3YdxrH5g/4pmI9GFU/11VCLWEi4i+ASQj7DpG8t7ndY=;
	b=VSF3MCSdsyksLAGB5Pq5C80Yvq9RwasMFM7v4szdmuHDQnRHvs+WMztONIv7fUr1z3Zo
	 M51DGMhGCGPpqn80s0yTcmwueQQCSXFYIHlFVckAWVMuEYVPr17WIG40Q7se8Rlh1p7Zr
	 2BO1bbBraBxRXX0KNJXvuBvBbV+U62kzluVTMjDEk9Egqx7iWKwUuDQVMy8SFrqGy9Q9I
	 k2FaWEQS7BMdd+8jBtR/Qoo1YN3wnE961A6HBKHFTwhxZyy+0p8vJoq0cUwnARd54RASO
	 ENTpDtdWMGfRXMVUdoemSeEfxaaAB3K16mwQTB36j4Go80kDL9ITHT08PMVok5zNeLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vgGf3Mky;
	arc=none smtp.remote-ip=209.85.222.51
Received: from mail-ua1-f51.google.com (mail-ua1-f51.google.com [209.85.222.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A19EA606A31A
	for <bpf@vger.kernel.org>; Mon, 21 Dec 2026 20:21:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A19EA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vgGf3Mky
Received: by mail-ua1-f51.google.com with SMTP id a1e0cc1a2514c-9851592ada1so4356241.0
        for <bpf@vger.kernel.org>; Mon, 21 Dec 2026 12:21:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797884507; x=1798489307; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3YdxrH5g/4pmI9GFU/11VCLWEi4i+ASQj7DpG8t7ndY=;
        b=vgGf3Mky10UcO0bBsyIXo8zaG9WFYeNAr+k1HclvGwD4dEgZUgrYVGS0tifA+MbiTI
         Kp7HtXgdXxl1kS5XvEeFCfxtTwtDzj6BHvH6fSptDrawcbywzPnICM8eDRrMXCgYr27I
         rUBs+nAyoY1nL7IKl5QgsP8b35EQS1f6VyIVrIi4ok/B9w6GsTOBjyjl7Xx5VcdbGrDA
         TG4ri7OHCS7dp5jYzEolsfDwp4wkoa3iZ7c3AzWTMZCooemqn+xcsiA8A6mgWYKZ/k2f
         +SlhtYqvIN6DL2GSc2ciJSppELz8ViWQtndg0S5Co7Zn7CifMeObwa16InlvvwSKLV+2
         2VbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797884507; x=1798489307;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3YdxrH5g/4pmI9GFU/11VCLWEi4i+ASQj7DpG8t7ndY=;
        b=pldqsZqt8Gx+cRBCKzRTkEc342n32vroKtPfx9xAtBeBmY4BotdlypnnSdcyjFy4j6
         nAPg+2XY0V30TVvR5a4gY85Y1/Uy2O9s7o2bPokjt11ekLVi5TfmJv+z0wRdB/e9Pdj0
         T7d+M8+LH2cOnaRKumR7Tgy9WXlExd3iqI5fiXjSHlKefC6uRSsGwCWEfGyeN9gjjuTQ
         wK0lvkIjZOxem0FpHO//+rTcNdtkJWaD+oa0E1yfybACDM6mR2nmizNGW7N9EAbHki+1
         6jzELrZ/1N72UdUcdyDpO0Hw5VYJeQHF08t/RY4ER1TRkZmmbPwvi1czZQY0/jRpTmBX
         Tv0Q==
X-Gm-Message-State: AB4q+uGuJL5odwdbgfn8QcFPluyMTiC8YMdibXDaASMTx2vXILnjEwyq
	b9AInhIejbMUlW9VwQ79nHmBjuqeNgDvWHIBgYDMvAFEhqoORh3B0Ph42UVNHA==
X-Gm-Gg: AZFdTZcvHKWxY+1oZy7ZQe3FKNgxTvQunaVfoxIjU00eLpztIePSOgflyiINcckDlMh
	4/3PLnSI2ZvsjEak0wg0q0giqI1xE5CjIkU6YOWBhFdX+RpJCP/zOY838tCtBs2f03Bqutj8DKf
	FY+wKiKygSi5rHRB6YWm6CHFRHLKP+RgEDV/Z97+q7qWnbXRcBhW6HVdXHk4S1jjRDGzVmMCIli
	4C2mK5uKEI3PJtvjAxGuXPOaNmtX2qOM1cojokjjzCIhIMOlXfmKVILTt8dDvT8kg2I68AQF1XP
	PNaE+Ws7NR+zxWpylg3g0RS+tISqecjh363H18iJxPG4iekEw+hO4+/gaxDJJpqn/3NabCAdkxY
	Pyo5L7o1g0GRq0F5RScx1D18/7efHQhdLw3S23ekTUr++JRWyaPtciFFZqPViSjlRYEM/CwqaKR
	fVPjVn+q6zzpf1SeJfvH96QFv5weca1q7yXv2aMAuzWZNa2to3Md742pyxsyKoQ1mL3ikKtNhVO
	D+6Mihk0EGs+nHEEGNo2UG2luC7+E+O8UMC8BhE6kyr3wuffX7AhET2cEQgqYXNBm/cPZCi1VvJ
	BH7xXbbWt5dhB9an/n0+XkdZLN8ead7TfHgNWdbrM8jNqceUXE7UBmtw8fOoGcpEOkJ1uE/Nv6b
	787EYCNYrFuyKtwUNaaZ6+k7wFf5Hm+dFkft3GiNPG4BvoMG4Zqf3dcIJ33M5fOCKqtIUf68nQ4
	Vxt72y7aVOKDMkHlOybEa1
X-Received: by 2002:a05:6102:a4d:b0:7dd:83e8:3159 with SMTP id ada2fe7eead31-7dd9308d0cfmr2416827137.24.1797884507306;
        Mon, 21 Dec 2026 12:21:47 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a359267fd4sm2049797241.10.2026.12.21.12.21.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 12:21:46 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Mon, 21 Dec 2026 12:21:43 -0800
Message-Id: <DNQOV6WVQH5C.1ATNJCO9OP4I9@gmail.com>
Cc: <bpf@vger.kernel.org>, "Martin KaFai Lau" <martin.lau@linux.dev>,
 "Eduard Zingerman" <eddyz87@gmail.com>, "Song Liu" <song@kernel.org>,
 "Yonghong Song" <yonghong.song@linux.dev>, "Quentin Monnet"
 <qmo@kernel.org>
Subject: Re: [PATCHv2 bpf-next 0/6] bpf: Extend BTF_KIND_LOC_PARAM address
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Alan Maguire" <almagui@kernel.org>, "Jiri Olsa" <jolsa@kernel.org>,
 "Daniel Borkmann" <daniel@iogearbox.net>, "Andrii Nakryiko"
 <andrii@kernel.org>
In-Reply-To: <add875e8-1169-401b-8705-762c72f1492a@kernel.org>
References: <20261216114153.1076562-1-jolsa@kernel.org> <add875e8-1169-401b-8705-762c72f1492a@kernel.org>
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

On Mon, Dec 21, 2026 at 02:40 AM Alan Maguire <almagui@kernel.org> wrote:
> Thanks Jiri! The changes look good and pass CI, so I think all we need is a
> sync from the libbpf tree containing both
>
> 217877670ea6 ("libbpf: Do not merge FUNCs of split BTF into base BTF")
>
> (for Anton's work on dedup supporting fmod_ret) and
>
> 278ccb158101 ("libbpf: Make flags a parameter of btf__add_loc_param_opts")
>
> Andrii, would you be able to do this whenever you get a chance? Thanks!

I think anyone can do the sync.
send a PR to libbpf on github?
