Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796103734;
	b=wViZfxcusyfB9os92eWwoaD08FUHsER0NmQwVN1ulqJZJ2H76YMTgBzOHPw7gnAxwBEk
	 xjEgyDidNtQsci/zWHjGgvAHrnUyJAZNNI6fDIQwzJL1ZkNNFY8dJz3Xi1WMRhM9ztM3L
	 Dd3Zf+aGTQKhZ05sR2Wanqq2K//xgM/k0kVCZTpbOIrm7WmAaiKcMUZ94mA2VfCngFxJS
	 cKy/KHlB5U8fSakx/zLr3T7RpzYDyoG5fa4YP65JivUWygUgccFwmr5llYQFDOMKXchXN
	 QWAi+VrXsobi8Cdyv7F2xbeGHgkmWQAAzAJtOu6+iIclfRuFVahH/J0tiLtLntA+n0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796103734;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=gKuWHUNKtET16U4D2AEyWpHNx1YKtVnw6wK6FuVcZ7U=;
	b=dXpp9RZ/z1bnsbq8Vrvsz6wGdDo2m2ma30I7eocFM5y74zg/Xn7m1UgInmvx87n0e4dX
	 fAWZatw7zmd8MzQOafzHg0xN8HEFCADW27fYE6OCtOoMJkvDw5UC3IIgDsdltvxFZXXAJ
	 iWB/izQbh3adoiFErziFAYAKO6bub/A5YrZcOFwrLHrHjwxQpqX8wrI0JawN0jDI9C8vS
	 C9W9hMJvJJ5qFCIBocFlE3V7gnGdTKfNuRn5kbLLxZ/ZiFB6RrUvXEaZ1+HVurgv0NPH3
	 wLUMYzyPS4LnCyzNIoSrlYv3+pUil9KefTqQK+Xor+9LYHvHHLm9Ch7LUj6FcA5czSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lrhGtyId;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B768606A31A
	for <bpf@vger.kernel.org>; Tue,  1 Dec 2026 05:42:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lrhGtyId
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ADECE1F00893;
	Tue,  1 Dec 2026 05:42:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796103734;
	bh=gKuWHUNKtET16U4D2AEyWpHNx1YKtVnw6wK6FuVcZ7U=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=lrhGtyIdSXJvH6j7YmI1Bsa19Gof9ANLJG+It/gluuK0J+8SoLQx9bfGgN6Y5FCk9
	 D0B9n7dhT8+o5ZD+CXG9wwzVUExFFRhXQHhD8oWGQaIgkSyrqlB/xqsMF8FgQ53MFY
	 Pba5iycWYcvL9YKJAfB3AF2IwbAnzMFR5MePvSY+6THGQFg13H7gQ93qIu1498kBHV
	 J80F1bQCqk6ZwPuQfLU3tDxuIj4SbWU1U+P0p3Zfy0wx9vza6td//BqeTIV/vb6lQs
	 S2Iavkic0Q18X0Zh2JmYE7dHBQFmWAB+UeqRfPy4/C/Ogi8j9x81zeGJvupBGpHxMg
	 iVVbkb92LbAQQ==
Content-Type: multipart/mixed; boundary="===============7716647043210361821=="
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <6ca1820f8c2a47443f39a625498df6eaab5da18e37f18fd52ad904b46ff9e6bc@mail.kernel.org>
In-Reply-To: <c5e56b187b3084f1dfbe6e87cb20bc59a8102015.1796099738.git.memxor@gmail.com>
References: <c5e56b187b3084f1dfbe6e87cb20bc59a8102015.1796099738.git.memxor@gmail.com>
Subject: Re: [PATCH bpf-next v1 57/73] bpf: Use cancel_exit to leave a frame that the kernel cancels
From: bot+bpf-ci@kernel.org
To: memxor@gmail.com,bpf@vger.kernel.org
Cc: ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,eddyz87@gmail.com,emil@etsalapatis.com,ihor.solodrai@linux.dev,kkd@meta.com,kernel-team@meta.com,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Tue,  1 Dec 2026 05:42:12 +0000 (UTC)

--===============7716647043210361821==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> bpf: Use cancel_exit to leave a frame that the kernel cancels

TL;DR: Nit only: the new insert_unwind_gotos() comment documents an @stubbed
parameter that doesn't exist until a later patch in the series. Could that
sentence move to that patch?

> diff --git a/kernel/bpf/fixups.c b/kernel/bpf/fixups.c
> --- a/kernel/bpf/fixups.c
> +++ b/kernel/bpf/fixups.c

[ ... ]

>  /*
> - * Add unwind_goto after the calls that are sites, see check_unwound_arrival(), and after the
> [ ... ]
> + * Add unwind_goto and cancel_goto after the sites, now that the pads are in the program. @added is
> + * the number of insns appended to each subprog, @stubbed the number of its unwind_gotos with a
> + * stub. An access to arena that is a site gets an unwind_goto, and so does a call without one to
> [ ... ]
>   */
>  static int insert_unwind_gotos(struct bpf_verifier_env *env, const int *added)

The new header comment of insert_unwind_gotos() documents "@stubbed the
number of its unwind_gotos with a stub", but the function takes only (env,
added) and nothing in this commit creates a stub.

The parameter and the stubs first appear in a later commit of the series,
696e1c8c75a1 ("bpf: Emit the stub, the entry and the remainder of a cleanup
pad"), which changes the signature to insert_unwind_gotos(env, added,
stubbed).

Could the @stubbed sentence be dropped here and added in that later commit?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/46579809730
--===============7716647043210361821==--
