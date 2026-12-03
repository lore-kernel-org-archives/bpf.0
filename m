Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796263563;
	b=DmYV9qZpcyyGpYXgXKErpIVWj77+PDI4/lNUmo23BLonykvmV0BsjVqkqSEnohl/w0g9
	 W5RrnIA7RdXSjFoxRQua/245isTwykEJPZRpC4afdrlhRk8lUZ8PT2rlBTDXLNfDOCN5o
	 Qn1vwffsmnVCP5hgPqovaz1owON3WoGQmviICRXnDKObDcavE8o/t3LMDOzVP6nxhyu5z
	 6UCw+IT/9W/PpxkOQj2sjyy2dbcHgbbIEbhfcz3F/pYu+4x27i1P2fVPxeDQ8vyzmz8Wq
	 oo3Af4Xpnn92NIULLWIwQdR74YxSRnWUK0p1CFHAr/ijrcjFIl/ThHUhGEgJPbh0YtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796263563;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=H7kGv1C/wiCCPNLD6Y8tLL2jB8sgHSQMS5b6eV1SWjc=;
	b=w9IwfUXW3eyffpT47fqdAGsq3/AxXYxX3OeS5+erkuprjDtZnXkJUZfFYj1VeOmVR+ER
	 nE1AB6XgstBFfDyDNqrd6nCfu3sZYbaJjtEJ1xLvPDhuXcEtIDVB+PF7ikVHfXhCEp4Rz
	 3013MZgys616+Gq0+kglDfEFiFykt0/ADkrObfWbvu1jBx2qmmmb1bMqIEVwHEwhkVMHx
	 Ze7bdPPF9tKKIaX6U4zuSlSmL3bJFNB+gpE7+RCrLe4NaqszQZ81kPM+vwEvJV5B9hIJ7
	 fbJS8usd39lZKL/DXOXUvNOZqGLrzawmV+cs3wnvX5ZDBj2lPHQDecyblY/1f3bJIow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GJCk3p9C;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0715F606A322
	for <bpf@vger.kernel.org>; Thu,  3 Dec 2026 02:06:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GJCk3p9C
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 965A41F00893;
	Thu,  3 Dec 2026 02:06:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796263562;
	bh=H7kGv1C/wiCCPNLD6Y8tLL2jB8sgHSQMS5b6eV1SWjc=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=GJCk3p9Cx+0dPksmyaqUg0XX6UTX4I9wjEL72cnzarOGr6LkpkkKsCt7hIfMDw5WT
	 xipioL+LjwPUPVpYA4twizgV6uWxW7iA9dwSe+WT3D5u8wUixxpwkI3rTnk1Hf91yC
	 4h8eOmKAqWJKNtkmg2iUEF5FRY6bGnX/KFCeJfIVx22TIx4PYFqGxuBdB5GRpq0QhS
	 S6moXW4R/nSSHy4ydTjY8W9mBUWPT/OM1hIMR06o/qZQ8MrZCpOYeRPfhIs48ml4sD
	 nzlLSJ07excH//e9WGxvtSOnaXDfUcoYr62Qh6u2Tz+HLZVh3xvDzPRY7a1VfE0bjF
	 SRUy6mfydqKig==
Content-Type: multipart/mixed; boundary="===============1192305331532358423=="
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <11b9b2feb137681cc3970a38070dea166761654b9a6bb534ddf51651d188b6da@mail.kernel.org>
In-Reply-To: <20261203012720.2449662-4-alexei.starovoitov@gmail.com>
References: <20261203012720.2449662-4-alexei.starovoitov@gmail.com>
Subject: Re: [PATCH bpf-next 3/3] selftests/bpf: Test global functions that are checked once
From: bot+bpf-ci@kernel.org
To: alexei.starovoitov@gmail.com,bpf@vger.kernel.org
Cc: daniel@iogearbox.net,andrii@kernel.org,eddyz87@gmail.com,memxor@gmail.com,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Thu,  3 Dec 2026 02:06:01 +0000 (UTC)

--===============1192305331532358423==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> selftests/bpf: Test global functions that are checked once

TL;DR: Nits only, in the selftests: the hand-encoded unwind_exit asm could use
the existing __imm_insn() idiom, and the PAIR(once) line needs a comment or a
move.

> diff --git a/tools/testing/selftests/bpf/progs/share_subprogs.c b/tools/testing/selftests/bpf/progs/share_subprogs.c
> --- a/tools/testing/selftests/bpf/progs/share_subprogs.c
> +++ b/tools/testing/selftests/bpf/progs/share_subprogs.c

[ ... ]

> +__noinline int leaves(int x)
> +{
> +	/* unwind_exit */
> +	if (x)
> +		asm volatile ("r0 = 5; .byte 0x95, %0, 0, 0, 0, 0, 0, 0;" ::
> +			      "i"(__BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__ ? 0x10 : 0x01) : "r0");
> +	return 0;
> +}

This isn't a bug, but would the existing __imm_insn() idiom work here, with
a struct bpf_insn that sets .src_reg = BPF_UNWIND_EXIT, as in stream.c or
unwind_attach.c?

That way the src_reg nibble would not have to be chosen by hand per
endianness.

[ ... ]

> +PAIR(unwind, "", Qdisc_ops, reset, dequeue, throws_or_leaves, zero);
> +PAIR(once, "", tcp_congestion_ops, init, cwnd_event, set_opt, (void *)ctx[0]);
> PAIR(context, "", bpf_testmod_ops, test_maybe_null, test_2, pid, ctx);

This isn't a bug, but PAIR(once) is meant to load, unlike the pairs around
it, which are expected to fail.

Could it move next to the value/thrown pairs, or get a short comment, so the
comment above the PAIR() macro ("The shared function is valid for one member,
and not for the other one") doesn't seem to cover it?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/47013580055
--===============1192305331532358423==--
