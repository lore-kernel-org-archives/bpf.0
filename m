Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797007767;
	b=DYd0mxtVFxUcVgSSUrOkVGz/qEapN2XeDY8dqEXnvJk2P2G1Cp2bohs+NAdnVs1zWFiJ
	 7PLZu8JfUzPY+bRW1CuG3zYFb59weh/PIEzW80o00QeujTKzzxPSKtYsLYdiZCa61NL66
	 /dmaIApI+dxNMPYL+1j/r4+lAyil680e6hCgsidOnGBof2ccY+aZLdxIlQcBteFaXQhht
	 96zw7kiQXTxn9lXo1tTOuKuDALLCLK0DCUqUtWOYRv0XclgHU5whkzKeAdagvu8OnFKr6
	 X5xwMi5qP8ipU1MbwsrRfM08ciIJymtt1/I0415IlMtpgVbPRzGDeuXnCdVTk/PVsmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007767;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=229P4Y+qD1Xe/AftypLEXcnYltnfLRPFCvPm/M1Iwp4=;
	b=2xX7pGLrcqKSW9gGVmHYP6blaBi8+HwdzEquKlah8xelUapcOgUeI15slcPBYtVCeBJB
	 BHv0zunflJGzbjO2UO01aSq+rzbvZSS5hE4w70tq16r+iJdiEvraENJpef1S0dYuAh+hJ
	 Z7uvRPpCEnKykbWaQsJud4f/SItBqUcah/qrBWWs6GgQHmKS5vnZxQzUhT+tKXeLrtGH+
	 kvbz6hBTsHXYZtPn3fBBoeiWQGD/Q5ASOIu+tyacr8glHkmTVG+/LabsvdH2FhDONToOE
	 XVqFVLaJXo7uH3hBvOpahAhd5mKi7By90l1k5duKAPZeWKK9dsyx+STodOflyamOXyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eYJvtgSO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 684CF606A330
	for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 16:49:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eYJvtgSO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ED9CB1F01566;
	Fri, 11 Dec 2026 16:49:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797007767;
	bh=229P4Y+qD1Xe/AftypLEXcnYltnfLRPFCvPm/M1Iwp4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=eYJvtgSOK2fYad8DlSvHxBKzwOG9d/O35WpHEl6vhpFojcIvsijYvq+p7+iKvpEku
	 3+Su8MNmU+A4i2oJHMCM8+9PK9n5uWdUXqujTNR6lWw7sEjm18q4mPZWthQ+c/tZvh
	 bJmbed1AuPi5pft90S6oRjsQM1LWXNhvbUznYbJBedpBdGKbr8eQPVjr/UdCK7ibp8
	 2SPWHN6yY4csh90kC4Dn+htW6sSes4aOZdjssyiOLbTBVMQBExgTutnLp/7RBBZeeJ
	 HZZVNHth+zxDJmikmE4Is197DuxEiUPEG1LjY4G6dDKVHPZed8bbGdT8AP2tPVSO/3
	 C2C6TAfC7893w==
Message-ID: <sashiko-outbox-264006@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v3] bpf: Preserve interpreter stack depth for
 tail calls
Reply-To: sashiko-reviews@lists.linux.dev
To: langston@galois.com
Cc: bpf@vger.kernel.org
In-Reply-To: <20261211163317.4035150-1-langston@galois.com>
References: <20261211163317.4035150-1-langston@galois.com>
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
Date: Fri, 11 Dec 2026 16:49:26 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] bpf: commit message omits affected non-subprog-tailcall JIT
  architectures
--

commit db8b83b52d2dcf58ccbd38a029b021b2358f295d
Author: Langston Barrett <langston@galois.com>

bpf: Preserve interpreter stack depth for tail calls

This commit keeps the larger of prog->aux->stack_depth and
subprogs[0].stack_depth when finalizing stack_depth in
bpf_do_misc_fixups().

> This affects kernels built with the interpreter, i.e. with
> CONFIG_BPF_JIT_ALWAYS_ON=3Dn, when net.core.bpf_jit_enable=3D0 or on
> architectures without a JIT. x86_64 and arm64 always use the JIT.

[Severity: Low]
Is this impact description accurate for JIT-enabled kernels?

In bpf_do_misc_fixups(), reserving MAX_BPF_STACK is guarded by
!bpf_allow_tail_call_in_subprogs(env).  That also holds when
net.core.bpf_jit_enable=3D1 on JIT architectures without
bpf_jit_supports_subprog_tailcalls() (x86_32, arm32, sparc64, etc.).

Those JITs size the caller's frame from prog->aux->stack_depth and skip
the callee prologue on tail calls (e.g. build_prologue() in
arch/sparc/net/bpf_jit_comp_64.c), so the stack-out-of-bounds bug and
this fix also affect JIT-enabled kernels on those architectures.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211163317.4035=
150-1-langston@galois.com?part=3D1
