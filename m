Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796102782;
	b=MXcuVhwttndJAU1cvz7Lhchz3vha0/VyByGjQCwhtvUpxBx/kyEMcRdgUotaq47ac5Yw
	 9LPHDbkXvVbxC4EuK8bqooT0oI7QzvZQzd+vUxKooecsjAmm6yIcFJqwO+DjWTpNm06rL
	 Fa0ciVzYselQX9RXxfRb69EPOZWOs4qolPb/32KeeuoKX59I2bPGAjPwQNAMbBIZ/Ad6p
	 ANczSWHr7Oey1Mv49XwNmSkGflxFSMh9XwhI8KtGJG4MEMieT2pSIwjlh7UFTHFrn1/cC
	 F+gMHD8AZUTy3jGeBlyM63CMJKgB1wgNJzL954gle6kwZdAgKauf5IgyDrL0Xm++QIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796102782;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=fC5lXGQW9GoLSYlRSwluJZcJ/PKJL4bNu8LVRfRo6Nc=;
	b=qXJZaUK7SkYuVpwdWWsSoNgzaSVlo6Ix/Zy3STd/ZLdv27SSPwwJb97w7Z9ItDAp7OhL
	 9PzM63IJGWyWSJjkxrxEFkjqMcMArZrvRI8y7iv/w+cIjH7eJvBdcwafErAXspQYWRACi
	 QmUfrlbHlBA3aF8IRsvJc9w5QGHGgrpDa51pG4RHAynBal8c7joENb9ItWEqSyzG5OdGX
	 QLyHvs/oiczC80BC9LdQ6aPGybwQxfz57KBGLEtRLjX5IRln2sW0wCi9WDAAIHY9ezWyJ
	 EodSJ153BhReYPpKE5k2KrrBtooa7cdXPm0UHKp0U9pDPdNxA7GZUqS7iKuQQOm7wAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mLd3pMaH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89B53606A31A
	for <bpf@vger.kernel.org>; Tue,  1 Dec 2026 05:26:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mLd3pMaH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DD4341F00893;
	Tue,  1 Dec 2026 05:26:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796102782;
	bh=fC5lXGQW9GoLSYlRSwluJZcJ/PKJL4bNu8LVRfRo6Nc=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=mLd3pMaH2zzB3t4EGCaXcH1e8/5qJkxw+86+e4OHWvqxD7wZxHSTCBuDmIqL8XPb8
	 q63gDGhhhWgAO4tDmUJzdIThorjLz2U/3PCdkVMJz6o9jYvrgbvG+QNhneFMSQ2sQs
	 t3GLZ7eqqQOFnkJKwxdAzNzL2HOpVt2xaCgLNI9txzfk29VsRyvC8AISQblwkQETDl
	 FuQ4Otbva39oDzpnbm/Aberhj8+B0S0K8N9oylKlQHMYT2p4xITilCPsC/W3INjgEe
	 Ef5zya3hLi5C+hcpH0Cyr1Vtp3fNlJvJP6P3mH9CCfiIE19U9bJkAByFAXBve+b2aZ
	 DFAhwYXJ1ukpg==
Content-Type: multipart/mixed; boundary="===============2505948733141762107=="
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <88a98b32d89eee5c623bac1e962a3c59ea6309b27b74df701ef4517fe66e8585@mail.kernel.org>
In-Reply-To: <2a0ba738d3b79890759270c0f02f510ffbb28481.1796099737.git.memxor@gmail.com>
References: <2a0ba738d3b79890759270c0f02f510ffbb28481.1796099737.git.memxor@gmail.com>
Subject: Re: [PATCH bpf-next v1 31/73] bpf: Give a callee a hidden slot for the reference that it is handed
From: bot+bpf-ci@kernel.org
To: memxor@gmail.com,bpf@vger.kernel.org
Cc: ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,eddyz87@gmail.com,emil@etsalapatis.com,ihor.solodrai@linux.dev,kkd@meta.com,kernel-team@meta.com,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Tue,  1 Dec 2026 05:26:20 +0000 (UTC)

--===============2505948733141762107==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> bpf: Give a callee a hidden slot for the reference that it is handed

TL;DR: Documentation only: verifier.rst paragraphs may now contradict each
other, and the claims that a hand-over stores nothing at run time may no
longer hold for callees that get a hidden slot.

> diff --git a/Documentation/bpf/verifier.rst b/Documentation/bpf/verifier.rst
> --- a/Documentation/bpf/verifier.rst
> +++ b/Documentation/bpf/verifier.rst

[ ... ]

> @@ -1032,7 +1032,11 @@ with ``unwind_exit`` while it owns the reference.
>
>  Where a call hands over, the caller and the functions above it get no hidden
>  slots for references: a slot of the caller would keep the pointer that the
> -callee releases. The callee gets none either.
> +callee releases. The callee can have them. Its entry then stores the argument
> +register in one more slot, however the function is entered. So the callee gets
> +no such slots if it is entered anywhere with nothing to hand over: as a
> +callback, by a call that is checked on its own, or with a pointer that the
> +caller does not hold.

This isn't a bug, but the paragraph just above this hunk, which is not
changed, still says:

  The program is still rejected if the callee has no location for the
  pointer at one of its sites

After this patch that rejection only happens when the callee is entered
somewhere with nothing to hand over.  In the other cases the entry slot is
where the landing pad reads the pointer.  Do the two paragraphs now
contradict each other?

Also, the text before it says "The landing pad of the call releases nothing,
and nothing is added at run time", and the "All passes" description says
the hand-over stores nothing.  Both now hold only for a callee that needs no
hidden slots, since the other kind runs a store at its entry.  Could the
first clause be limited to a callee that gets no hidden slots, that is, one
entered as a callback, on its own, or with a pointer the caller does not
hold?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/46579809730
--===============2505948733141762107==--
