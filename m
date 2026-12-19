Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797656171;
	b=n/JrMSVgJLsTAhg0vFcngGwwK2eHHVdwCbsxFc/HZsCZwuRjyDEceMRocl5Kk6prlt/V
	 38F5RW8KI8GtEgRsstph6vi51ac7sKv9DLIleyGnnc0GMEED+XW35TfsFdUmQc74YY5H4
	 1cdY4bG0YnRnISP1pZ7VpTsgikOSXSnasjLjMxCqxPyZycXGl2PSV6fgZtKAWrDnYC/n3
	 XNMh2mwWH/FtkrPijvOFR07QYnTzidFj/neA60y3y0zu4bEdXZh82MRVuHZApKRTGp125
	 g6Q9Y2X5hoTfg0Ts2o807sBCZIXjxMWGlF1knnora61ak2F5FYa3NYdnGkPX+p7NsMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797656171;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Content-Type:Date:
	 Message-Id:Cc:Subject:From:To:In-Reply-To:References:
	 Content-Transfer-Encoding:MIME-Version;
	bh=AOiSatJIszQVRNnygY3YmCWhLLS0lLzYjdgbPLMBces=;
	b=ROgMsMTsSzfYqoD0XSTKBNpgXrLxWAjkAB+uko8GIP4PsUtX5oqnAgc6nHMSMbGYW9MJ
	 Kdoqc6kD/xnZYlDabuw3wmXOan3fyDkbJvnks8134ZeZhUkTcSXOX2gv2EvgmY5KRCdDE
	 4H1z7nb2H3sj5njJTharCRFB1uJMpjXdoLwYBWKUm0wGgh+FDvT5DCFyNkbf3ebgO6KhL
	 iEzZjHqXF5NhUcHUNySI8rZqfh/uejXxcDGEPlBvRbf9h1HEyvwoeRUWipZhhh8evMst/
	 90USCJOna/koJ5w9nYgKwNrV3BrB943K3M+Ep7yWBMlgAuoP+NZJLabNGGFg+ve54Gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X8VSNmkQ;
	arc=none smtp.remote-ip=209.85.222.41
Received: from mail-ua1-f41.google.com (mail-ua1-f41.google.com [209.85.222.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F98D606A32F
	for <bpf@vger.kernel.org>; Sat, 19 Dec 2026 04:56:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F98D606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X8VSNmkQ
Received: by mail-ua1-f41.google.com with SMTP id a1e0cc1a2514c-9a18d0f7954so855472241.0
        for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 20:56:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797656170; x=1798260970; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=AOiSatJIszQVRNnygY3YmCWhLLS0lLzYjdgbPLMBces=;
        b=X8VSNmkQBnO1vMZ9HD3A314QlkMlZ/YmNqzQfHz4fJTuNThlEssCasLiqMPv0lbQMx
         CbVGJ7hYVuAf0tD2G368hR56aU1LrdRNrVAZVjcd5gH1JOn4gcCtn53qBANze1TKQUki
         UGq24FLPJ8kbJySCmS7TDV8ia+fvb/dfr0D2Uq+/ezFzQl0TKxOoDaL4X7S43TLRXtDA
         IS8100NoBKMj0NQRrYKXdIhDb7dNtjSUoYzvRZN9Js93v3U60ym19Yr0G93Ypykblgdl
         HPzzIDjSE979dQ/HBrQaml2CkgENLgfFn6dFE6u/fLqmWO8pvUh5IzyGx1vsgcPRTXz0
         NjWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797656170; x=1798260970;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AOiSatJIszQVRNnygY3YmCWhLLS0lLzYjdgbPLMBces=;
        b=Jln7XN07b2gF3ZQ7CIbqSLx+9M6gT+5inL4l79YkU85uGgqzTw5N1m15yooS699gPG
         bakeDTS0EvTUDbOhmNcQTh1Nyjic+t09DwZE+n3ldTy3hR1TcDuLTIkkdjIyN3RNCOsg
         tXC6CbH/ZLY9DoNNSvIK+qfDer7lHXS1oaVQGKCFb8jQf8TZmY9ryNjXmYdZav62Qd+4
         /FmWufHlfS+7ctdi71fNBVlrfVYb2Z44RAr/jF6g6ZGzuzG6dMi6INXyfuwYT6oOLCGf
         lXTufKquSHG5WmndYEFQcI2Z8aPY0Z8TAIOH9gKeqenT7Ih1VI7EyLRlLphz4SZIV5pV
         f4mg==
X-Gm-Message-State: AB4q+uFkb8lH764Up/0ijj/SuD0WicgO3jPVUwk1/32zvIf4XK5PbtEV
	ned2kAn+UK2JqBRFt57dfcsZH0NqdDf3xgNL756aPijiwCj2Gl4MfIE7aS5I/w==
X-Gm-Gg: AZFdTZfSAEaeTAMPW3+PPEVXp9EGKCpZYbonRZwyuzxT7OfmyLfQYaeJzPfwoJH9PJg
	bI1gNpGY2OiLLktWHt26ZrwLVhpLvSJ45owIFCdjCd/OSR8NOOlywH+rz7b40J24ARdvFVZ3OmA
	dXUbF0E2Nizyvjwm5lV0tJROJiJ3uuqHES2a/Ab719FVAPslufp5T8vyz88/A6zgl/4Zmmot5Jb
	LgKiaZwkiNBnQAd9sNva3vU2nehq8YK+Nb6dtFxFMk2oo5l6jP3IEqwA9JItrMfplsqqQ3CzHOb
	ivKL/5ffafiw79jhOVuR1DxZQCQlVbYjlyvUprMnkHxp8oD5j/YzqvWdGT0/gQyeJCZ6F/RT1Bz
	FV3ZtNXOh1F9cYUfIxZXEjZb3eNoTinTTLqLLKVq6DcATxqu+meu+4n73rRGufv8nEZo2KfxuwD
	m/kGQ+X3pCpI+OEEBH+uehEGEp9Q8RlT4bLG0lzt7OGCY5XkRFiXpitgugoa++MAmx3d4TtuG7I
	w5+C58C3/lmcObfxB9u4wG8audM11ql8iUCNvPt2fd75rqsdtAEDRXsWff6Xjzle32IBFHWOq9L
	dSR4J1oYHAtrfyB2QCNB4ulB+tT0ngiiPupGPJ6j0qIM0pFsYXdqSAYpuBejmDV/Um4/pDE+JJ1
	LHms4kAz7GY0lUvFU0cWHtR33arQCvYVTtKHH14qx/6mQpMyyJlb22NfvBKWkjnnWA8/IOZriq8
	XP
X-Received: by 2002:a05:6102:50a6:b0:7db:383a:a9b5 with SMTP id ada2fe7eead31-7dd8afac63cmr561855137.11.1797656170280;
        Fri, 18 Dec 2026 20:56:10 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a359285475sm182249241.12.2026.12.18.20.56.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 20:56:09 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Fri, 18 Dec 2026 20:56:06 -0800
Message-Id: <DNOFXE88JYT1.3JP5J0402DNCL@gmail.com>
Cc: <bpf@vger.kernel.org>, "Martin KaFai Lau" <martin.lau@linux.dev>, "Song
 Liu" <song@kernel.org>, "Yonghong Song" <yonghong.song@linux.dev>, "Jiri
 Olsa" <jolsa@kernel.org>, "Emil Tsalapatis" <emil@etsalapatis.com>, "Ihor
 Solodrai" <ihor.solodrai@linux.dev>, "John Fastabend"
 <john.fastabend@gmail.com>, "Maciej Fijalkowski"
 <maciej.fijalkowski@intel.com>, "James E.J. Bottomley"
 <James.Bottomley@HansenPartnership.com>, "Helge Deller" <deller@gmx.de>,
 <linux-parisc@vger.kernel.org>, "Langston Barrett"
 <langston.barrett@gmail.com>
Subject: Re: [PATCH bpf-next v7 1/2] bpf: Size the tail call frame when
 selecting the runtime
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: <langston@galois.com>, "Daniel Borkmann" <daniel@iogearbox.net>, "Andrii
 Nakryiko" <andrii@kernel.org>, "Eduard Zingerman" <eddyz87@gmail.com>,
 "Kumar Kartikeya Dwivedi" <memxor@gmail.com>
In-Reply-To: <20261218212936.2353958-2-langston@galois.com>
References: <20261218212936.2353958-1-langston@galois.com> <20261218212936.2353958-2-langston@galois.com>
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

On Fri, Dec 18, 2026 at 01:29 PM Langston Barrett <langston@galois.com> wrote:
> This affects kernels built with the interpreter, i.e. with
> CONFIG_BPF_JIT_ALWAYS_ON=n, when net.core.bpf_jit_enable=0, when the
> JIT fails, or on architectures without a JIT, and kernels using the
> x86_32, arm32 or sparc64 JIT. Loading the programs generally requires

Applied patch 1. Thanks.

I bet you did zero testing on powerpc and just send AI slop as-is.
Pls don't do it next time.

