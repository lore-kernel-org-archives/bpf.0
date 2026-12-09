Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796836846;
	b=bxcPe3AzthyjR9ayo4o6Q/E0itYu1a/vphSIdWajFRFI8g9XgkeVaoLCBM6g6Yfb/O/r
	 rTCmK40dQQDE3Xa8+o0iS/+lfEeXX/ouTNQ4pBgoJWCdN2cLdi3oidJMBYYKcxp2iov7h
	 mgysJiPB5wHFzp8j4CARj3JgjHCOQJZGe9EwfYMzuVq8AfMbLro/T7pKrJUG0La4Kd3rX
	 bOAycGc9LxNl7qbjW0JZc6fmggBCJMJzSMVi303dVe+JwY0rmrsmTQX2IKJ9gDkTZ67b5
	 /KI2BmY2TO9dTsdipr7n2D70JrtumTmylW/TbXPCilIVYa/ZHHXKrOMlqcTy9wNhunQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796836846;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=w1tnW+HPhjrxNC/0+aPd8+wnwpCVFC8LxpkNZWkNcJE=;
	b=zkFmpOWK5sVLqDcMju6s4Cx0J1NBhCIlPDQRwoMejbFsiI8/C4o4OdTfej64EgvoWmJu
	 3pL+BpVbt3eKbN6AzpYAt8Y3gKpxtQMHll6nIWlK8PrjaBOFl7d7vsAQ6xK9Zb6syT8oG
	 G7KgBkaRXoS4vWbhNCFRpFTcDg6CcUxbGHMI7hmgBxPGigUFrmF81OW+adBeEwgaSfdzq
	 9tWfUytlXQf929NhSZFRsoeMJevHNDN37Dmb/P2CBbLOGGLLV9HJ0oAO7ZJNonEqTsvqj
	 FN+tjcse3wTJ4Id9I4MzwkdrEBV+6H4iPnORkiWDke76y77JheiBEOdtXl/AEmKFFzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="UkHe9/c0";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B042606A32D
	for <bpf@vger.kernel.org>; Wed,  9 Dec 2026 17:20:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UkHe9/c0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 418651F0092B;
	Wed,  9 Dec 2026 17:20:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796836845;
	bh=w1tnW+HPhjrxNC/0+aPd8+wnwpCVFC8LxpkNZWkNcJE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UkHe9/c0/EyuHdaqghcuMR6/YxSdumWRDSiwxSGNaCTmCZUHb0HRMYCa+U6sFpstE
	 Sh8PjtAavrWo7zkbH6ENcMQLK9l//WOE+Xmsil5Cpx1vUO02SRhZ6jAklpE9NE7Qqs
	 lrxofKKweOl2viSBWYdMflkTtGYR3J0Iew4a90ReWNrzbMZ7YUzpMteJZ/ykt2SbiZ
	 SG4iOeO95sDJPoVezMBpEjWw4L2iLPRcyGF4+0UuBFnuNTiF4XtQ2btlFR3ekFCzM0
	 dCt9KeAIlKG1XoTextzbfuCKvvmRqjvvlQUm6CfVxsRRAazpxpJL78+XC/+JnADHjL
	 UbV0THPgshGhQ==
Message-ID: <sashiko-outbox-259265@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: bpf: tail call in interpreter results in OOB stack write
Reply-To: sashiko-reviews@lists.linux.dev
To: "Langston Barrett" <langston@galois.com>
Cc: bpf@vger.kernel.org
In-Reply-To: <CAJgWQApi88Ad7cPOFLLFgCc9pk0CURQ8K5KFpxHGZeujn-x7qg@mail.gmail.com>
References: <CAJgWQApi88Ad7cPOFLLFgCc9pk0CURQ8K5KFpxHGZeujn-x7qg@mail.gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 17:20:44 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] bpf: commit message is missing mandatory Signed-off-by trailer
- [Low] bpf: commit message is missing Fixes trailer for commit
  011832b97b31
--

commit 0384c412ad17cb4320ad18f92ad0ad76b338a38c
Author: Langston Barrett <langston@galois.com>

> bpf: tail call in interpreter results in OOB stack write
>
> Hi there -
>
> This bug was discovered by an LLM, but this email is written by a
> human. Following the security bug reporting guidelines, I'm treating
> this as public. I have a reproducer available upon request.
>
> Line numbers are relative to b83b037f934ea2bca81cc159e11e6814bb435ac7
> in torvalds/linux on GitHub.
>
> When an eBPF program performs a call, it must reserve sufficient stack
> space for the callee. For dynamic tail calls, the kernel can't know
> how much stack space is sufficient ahead of time. From fixups.c:
>
> > If we tail call into other programs, we cannot make any assumptions sin=
ce they can be replaced dynamically during runtime in the program array.
>
> Thus, at fixups.c:2272 in `bpf_do_misc_fixups`, the verifier
> conservatively sets `prog->aux->stack_depth =3D MAX_BPF_STACK`. However,
> at 2782, the stack depth is reset to `subprogs[0].stack_depth`, which
> may be smaller. This smaller size is used in
> `bpf_prog_select_interpreter` at core.c:2645. This becomes the size of
> an allocation made on the *kernel's own* stack to hold the eBPF stack,
> so a normal eBPF stack write becomes an OOB kernel stack write.
>
> Here's a snippet of the KASAN report:
>
> BUG: KASAN: stack-out-of-bounds in ___bpf_prog_run+0x150c/0x39f0
> Write of size 8 at addr [...] by task loader/35
>
> The repro requires loading eBPF programs, which generally only an
> administrator can do. However, if eBPF programs of the right shape are
> loaded and attached to a listening socket as a socket filter, I
> believe that the bug may be triggered remotely over the network. It
> requires CONFIG_BPF_SYSCALL=3Dy, CONFIG_BPF_JIT_ALWAYS_ON=3Dn, and
> net.core.bpf_jit_enable=3D0 to hit the interpreter path instead of the
> JIT.
>
> I've attached:
>
> - A snippet of a log from a run of the reproducer against
> 4df3737acb8f5e3a8728d9669edfa0f738f7c05c (after 7.4.0-rc5) in QEMU,
> full log available on request
> - A simplistic candidate patch
>
> It appears that this bug was introduced in v6.9-rc1 in
> 011832b97b311bb9e3c27945bc0d1089a14209c9.
>
> Please let me know if there's any additional information I can
> provide, or how I can improve my bug reports in the future. Thank you
> for your hard work as maintainers!
>
> - Langston

[Severity: High]
This patch is missing a Signed-off-by trailer, which is required for
merging into the kernel tree.

[Severity: Low]
This fixes a kernel stack out-of-bounds write regression introduced by
011832b97b31 ("bpf: Introduce may_goto instruction").  Should this
include a Fixes trailer?

  Fixes: 011832b97b31 ("bpf: Introduce may_goto instruction")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/CAJgWQApi88Ad7cPOFL=
LFgCc9pk0CURQ8K5KFpxHGZeujn-x7qg@mail.gmail.com?part=3D1
