Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796835216;
	b=p7rtBIOvEG/MS1z1RPxuzxPzSfj9alZYbhw/Dvs5Tq04GSBu0K1KdszromT/WB5i5DtL
	 33JymVLBc2J3FNPZDhBww4puamlQ6IQYdvg8ogvfhJqEWOgZB5RK1U9LnvtkvLBsU84EI
	 qhArQE8QX0XOsmPdFdUp9sw9HL+s2sZYuGc1rzuKqIV655bA/4FEqk7ZnO3s2xrBVJ0fi
	 DyRFoEtLtrCiR0m4l3aP0aR4uf+KvPz2n1fe6AVHc7xwNk1Yxi8nwm0TD0PCNkJUcdwv8
	 pyC9MxfcL0F4GB7dpYamaFzlUr7Wra1GFAGfyJiG+sfhUlXXDxLvcdcnQS7wB3HDH7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796835216;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=U962Cyt7jkC7JCdXCFCaMLmPTsuaJQXqVr68vm4aiMc=;
	b=ETjgbovpuxAWP3vHY7ifOrQQRnUjsaxgQo+cS9berpg4kfdGX4/cmNR2CSUXG6GeWLjB
	 tjSwYf4/wk93r0gPjmfr6qN+tPnsH2n5xE+8RVu86M28oDR+un1frUHShUzbTbRY2fP3S
	 +pFHyHpJO58fww2Kvp13z9zP6lDSmWrByLrCmO/KDbO7pg4T/cYOf0iJpwEdCY0W4RPFb
	 kPubRHgUACSy9bGsQQXCMVbJd828d5IzGyHeF6GPpoE8sPvyexCZp5nY8zq9px/iBKUpy
	 ohbmlJhnzeJanP4w6PfTJuu3gsQl0q9a1lZAFhXrBkr9K5lw1ocibny/lXke5h8TcnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t6s7oQ2K;
	arc=none smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6B3A606A688
	for <bpf@vger.kernel.org>; Wed,  9 Dec 2026 16:53:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6B3A606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t6s7oQ2K
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1a3c08d6928so1613592c88.0
        for <bpf@vger.kernel.org>; Wed, 09 Dec 2026 08:53:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796835215; x=1797440015; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=U962Cyt7jkC7JCdXCFCaMLmPTsuaJQXqVr68vm4aiMc=;
        b=t6s7oQ2Ku0zk9JnVh3jSNFzEfM3sNtAz9W0Yeg2rf41bfopJfIk0s+o/fcfAl3zrlE
         +vj9rGp1XWlxfJ9AH3JMc5MQHuei4rC3ibnSFxroq8zkW4bbRLQOUA1Em/jDYX45YRgq
         rGUZ2I3wqTFHSrOA6ofmv0yo/dX2wAxBhphP7PnzuJ/DLvgBUWOfoTqb6L8zhs9MsraE
         4gPsr6h/eB5wm+ggVANdV3Ml8V6daI1lG62PPYlcnesISHXCi6qkVkTap0+Jvidx4AN2
         VggbWMLolxJ3D5vEzOgNMjA6wTi30K/AeGCZlJDIZPdNJiF3b5q4/Tq4z3a9l+Ka12/4
         2SGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796835215; x=1797440015;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=U962Cyt7jkC7JCdXCFCaMLmPTsuaJQXqVr68vm4aiMc=;
        b=TfKi0yu8n6s0sKVlwcXlrabR9NiZ47G23hy/FeimmlAGSVD1kaCZ6Ia0/YvtISewc/
         kz88S0tG3wr8zPKsa6dFuIzThEdQp/coGsLjFsQ732UsITBIem/r+NruDD4TOOReVfoe
         UZSktO7lez2smMR/kdlyrqxArGSQo5NgiQ8DoHdVooqUu9lCAQD3wcsgz71qSbr/INja
         3UzdO41+lFkUvXwf1jk6DtBzbZL78rsH8++eYrS0eJmJvVZPIQ9GSQMj5YPOk+Vt1bxp
         sYta4kbB7a+g2kqMxNuIOAomm0Ay/Q7Z9+/1Buxlt96P5P4KjjV4GMr4I8gAxXMCHUsI
         CiqA==
X-Forwarded-Encrypted: i=1; AL+hErH7+InAJvV14aT7O4RL7Bk6DET2IFy6pZC/1fzUx6uP988DeplZsW2WO/7SauHqFTVsq/Q=@vger.kernel.org
X-Gm-Message-State: APuU4Z+lQbA2Z6C242lSWL1dEKnNt7TAlCPVps3wtZ3eAkW/5Y2zhuao
	nEpWdOEBDtxIrDzbz+AVpaC9sXq+jyHElqU9DDagAEbDnE8GaA2QLkg+
X-Gm-Gg: AZFdTZd2IRMY6Y3GYfDqtrdcEHUaV5jZsY/aHXoQHfdLcbb9nElXYjQ09RO/s2iBvu5
	b7aIqQmAg+ti4mhTE5bk4UgNrQvf+A40G3OetuCrBO3TFjp6JbYapUxWGbDBxO2Ht9y3+upOvKU
	rIpcgY4UWOJ3XNezCO9vhRallXPuBNdzB0LDrw3wAqhMhPPpQL1kSmhvQSAVSmtECaYpF0D72DT
	vEJci4KLMmEdTkM4PHRMi4J25i851q/n6yg8fx0P2lxcz6Dm1bciU6I8BoNricb0RbVNGTIZx4s
	pifKPZdaghQLGYFn2QmanLVWjFbkiGqu5Vn2YqUtE5Xe+p8gT1/1ab8VDX12gWmdRnlgdvNbD6w
	RyUV9R0E3M8YfbXv+Q6lzB6BTPr687JQpUtk3eBXc4CtTtDuz0niP3o0kvvSu4BcKFLDljBAM2L
	lDPBuh1pIgcxZlWYK4fX2KuOg/6ECy35l4ZTh8dddbtWzD20ezCd4kQYY4WLjqKi2f6/H4D90gN
	sXyx1EhbaXi/Sv0mSRT2E5jF+dH9hColyNY9qxKPsrF4nq00m5ZJw1D4cN65sZ7A7bUPSjKx88w
	04+6A89G4zk5C2v2D4M36kYyvKJsC9ckwZXh5Gd53DyZ7PMmjNE5de5stkG58drXaixdNcHLjgT
	qWP8m2thcSWCseOL4Sqh6GCn3XGpz+7jt
X-Received: by 2002:a05:701a:8148:20b0:151:2e62:fe6d with SMTP id a92af1059eb24-1b5fe844150mr2441659c88.22.1796835214729;
        Wed, 09 Dec 2026 08:53:34 -0800 (PST)
Received: from ?IPv6:2a03:83e0:115c:1:1711:43ff:7032:1957? ([2620:10d:c090:500::4:f067])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe6581e9sm8871226c88.4.2026.12.09.08.53.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 08:53:34 -0800 (PST)
Message-ID: <040361ba259c6910bcb6c5d598e88bfd7433d874.camel@gmail.com>
Subject: Re: [PATCH bpf-next v3 3/6] libbpf: Resolve kfunc variants by
 prototype
From: Eduard Zingerman <eddyz87@gmail.com>
To: Ihor Solodrai <ihor.solodrai@linux.dev>, Alexei Starovoitov
 <ast@kernel.org>,  Andrii Nakryiko <andrii@kernel.org>, Daniel Borkmann
 <daniel@iogearbox.net>, Kumar Kartikeya Dwivedi	 <memxor@gmail.com>
Cc: Alan Maguire <alan.maguire@oracle.com>, Emil Tsalapatis	
 <emil@etsalapatis.com>, Jiri Olsa <jolsa@kernel.org>, Song Liu
 <song@kernel.org>,  Tejun Heo <tj@kernel.org>, Yonghong Song
 <yonghong.song@linux.dev>, bpf@vger.kernel.org, 
	linux-kernel@vger.kernel.org, sched-ext@lists.linux.dev
Date: Wed, 09 Dec 2026 09:53:32 -0700
In-Reply-To: <fe08250b-fd33-4bca-91de-f5307da63e01@linux.dev>
References: <20261124224811.16134-1-ihor.solodrai@linux.dev>
	 <20261124224811.16134-4-ihor.solodrai@linux.dev>
	 <a5ece3a1e01d2557b4b39fc89670df677e4f3b0f.camel@gmail.com>
	 <fe08250b-fd33-4bca-91de-f5307da63e01@linux.dev>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.60.2 (3.60.2-3.fc44) 
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Thu, 2026-12-03 at 21:51 -0700, Ihor Solodrai wrote:

...

>                                           kfuncs  objects  kernels
>    kernel types before v6.11                  15       43  v6.1-v6.10
>      BPF selftests                            15       39
>      bpfjailer, libbpf-rs, bpf-tutorial        5        4
>    stacked ___v2___compat names                3       46  v7.2, bpf-next
>      tools/ and selftests/sched_ext            2       28
>      scx repo                                  3       18
>    bpf_cpumask_populate()                      1        3  v6.18, v7.2
>      BPF selftests                             1        3

Selftests are irrelevant in this context, the question is about
programs in a wild. With selftests filtered out:

                                           kfuncs  objects  kernels
    kernel types before v6.11                   5        4  v6.1-v6.10
      bpfjailer, libbpf-rs, bpf-tutorial        5        4
    stacked ___v2___compat names                3       46  v7.2, bpf-next
      tools/ and selftests/sched_ext            2       28
      scx repo                                  3       18

6.11 was released two years ago. We can follow-up with bpfjailer
internally, I don't think there are many external users.
The scx breakage was agreed upon with scx folks.

My preference would be to avoid accumulating name resolution rules if
that can be avoided.

Alexei, Andrii, what do you think about statistics above?
