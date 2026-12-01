Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796147206;
	b=b/x925cN7Gad/Y23R9rZDM4MjMD61CoLUjqyTU5t7qZc2KUIHJIMIBaEUd464Vh0Y6Ek
	 6Zw8axtUw4KhIGrd7xSwu3kWGXMxW6+HJ8A5OcO8EWSwiQRP3nohO5j641FUCg7neDart
	 vQhHf2hAmS9XqyLy9vi9GpqNkZrncgYId/0jycSNquostDeFJEiWuGnRMCHaQLlZtVhCl
	 CdASC8EIXc3b+aAbhGtx9J2ipEeRuEmjhg2zLGjBl7cAwzrj79apst88k5z/HuOlYSvRU
	 iVdYR11RxZ+skCzc78XC+WhNzYQOu71UIN9rL2vrDgcg2Lj6YLqGyCf8QhryRuNQsXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796147206;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=EyJZtjxAjDBfyBl/cbRCsfHzXUcbEHi1znkJcd/gOXg=;
	b=GHrd/hEI4aAffjbNl/F62BeJIfn9JyAaCboLuHagvHhh9AMteUgynjO9Sq+dal1NPXOQ
	 Zf/TanROZAQUjrYN7shf7Hqq+NAoSN+eG4/4pS+BJ4Z/zyc8nTkqHAyTgLshD/EWPZ1qR
	 rCS3D6vNa44BioONl7Qkd7fj+FkrU1dc+w9bCz1IoMhMcL0NHhhlflU7W9FCesGD3yWpt
	 4InYca8rto86HU5+LN7+pNI+kTKLmzZxxuIuv71r9aYh7MLHIDE7zYSAjiq3GmOFUfius
	 PAW/sGP2+b+itKiCgXQEuQtN3PnPbBsPlZC8WC+rCvUCWYDPUUPfzik9rY+VY03VEYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DdA2H4mQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3F6B606A32F
	for <bpf@vger.kernel.org>; Tue,  1 Dec 2026 17:46:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DdA2H4mQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 719AF1F0089C;
	Tue,  1 Dec 2026 17:46:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796147205;
	bh=EyJZtjxAjDBfyBl/cbRCsfHzXUcbEHi1znkJcd/gOXg=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=DdA2H4mQ9lxz+qfhwrkiLWazzkZgg5BONrYvtm9+E7udQTuiULN+xqAi6oik8RDq/
	 Ke8wwS7/66oDz/YYjPAnvEyHmIdikSoKA1x/iNV5cBnmIdJKftymmsg1pmtvyd5iOt
	 ewir9ZdlZR9Iu0mFz8fR3kCrWVKhnLEeCaSAffAWgNt7LGMrle3b8us+FTQ+Rxo3+A
	 +vyuz1/LFxyc44w3ZT5F0gDEGmgyWRYzGKCmmoL0IlePz8eVnm7ZpID4QNR1Z5T5Q9
	 Vk6RYx1fGqfBKKvvV26dTAkmj3YAQG7Bab4L1RgnU1mu27pB+MBleLbHM0c2AMKecI
	 Lp4YehOIZ6f4A==
Content-Type: multipart/mixed; boundary="===============2767553197117449277=="
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <41ae344c1ca833ca6f09d79f00f0f65af9cf1477ef4363cba4df83592906af42@mail.kernel.org>
In-Reply-To: <20261201165313.413960-4-lukas@lukasstockner.de>
References: <20261201165313.413960-4-lukas@lukasstockner.de>
Subject: Re: [PATCH v2 3/7] powerpc32/bpf: mark all argument registers seen in function calls
From: bot+bpf-ci@kernel.org
To: lukas@lukasstockner.de,hbathini@linux.ibm.com,chleroy@kernel.org,naveen@kernel.org,bpf@vger.kernel.org,linuxppc-dev@lists.ozlabs.org
Cc: maddy@linux.ibm.com,mpe@ellerman.id.au,ast@kernel.org,daniel@iogearbox.net,andrii@kernel.org,lukas@lukasstockner.de,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Tue,  1 Dec 2026 17:46:43 +0000 (UTC)

--===============2767553197117449277==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> powerpc32/bpf: mark all argument registers seen in function calls

TL;DR: Commit message only: the first Fixes: tag (51c66ad849a7) looks wrong,
since the register remapping bug came from 40272035e1d0; should the tag be
replaced?

> powerpc32/bpf: mark all argument registers seen in function calls
>
> The JIT code tracks which registers are used and remaps based on that,
> but currently does not account for the fact that function calls implicitly
> use registers because the called function will treat them as arguments.
>
> Therefore, if a function merely passes through one of its arguments
> to another function call, it will incorrectly be considered unused and may
> be overwritten with another register's contents.
>
> In practice, this is unlikely to affect main programs as they only get
> one argument (the context, which they are very likely to touch somehow
> in addition to passing it on), so they'll have to touch other registers
> if they want to pass them as arguments. Subprograms, however, are much
> likelier to hit this.
>
> Similarly, tail calls pass R1 to the callee, so mark it used as well.
>
> Fixes: 51c66ad849a7 ("powerpc/bpf: Implement extended BPF on PPC32")
> Fixes: a8936569a07b ("powerpc/bpf: Always reallocate BPF_REG_5, BPF_REG_AX and TMP_REG when possible")
> Signed-off-by: Lukas Stockner <lukas@lukasstockner.de>

Is the first Fixes: tag pointing at the right commit?

51c66ad849a7 ("powerpc/bpf: Implement extended BPF on PPC32") used a fixed
BPF-to-PPC register mapping with no register reallocation, so an unseen
argument register could not be overwritten by a remapped register.

The remapping that causes this problem, including the tail call case where
SEEN_FUNC is not set and the full reallocation applies, was introduced by:

  Fixes: 40272035e1d0 ("powerpc/bpf: Reallocate BPF registers to volatile registers when possible on PPC32")

The a8936569a07b tag looks correct, since it enabled reallocation of
BPF_REG_5, BPF_REG_AX and TMP_REG even when SEEN_FUNC is set.  Should the
51c66ad849a7 tag be replaced with 40272035e1d0?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/46701268444
--===============2767553197117449277==--
