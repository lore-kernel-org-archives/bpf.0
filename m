Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798896411;
	b=2VOgEMUMagI9jPvIx+7u6O0/zszhLmnoiPn4KkgNtGAvH1Qpm+0hwhvf1NjZTuphC9xy
	 MOelejZGEsPv9OmGhI8Y1blHeCZRjoZ/2AfAOB+LOSpNfuZjl25ykzaM95RpmDSgpSsr4
	 AfT315eUj93TJEVXQn8rKcHzGyPxKPonZbLa6epSUgSp0mWr4sSsPzzbm0GopJ4jEYLW3
	 v1EwcB10WA4FVtON22hDiPvrFPMcTQ3oRGYf0wnaJ96yNyTrGge1DLZ9WlNfc+7ZGChKb
	 sDi0bG2TefiSjTahFj2exSqyvnK5KTJjieFETI7pNF9gcakmpbdGu+0ZspF+oHhm4SQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798896411;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=WgOEnoLYYbz9wPYsqmqr7MpuzYOuncV8TRUfpTwRQhM=;
	b=pVpfXAHIdas6e94rp6a4yfOKllOeWdZbFQVL5TYHrfTDkkqx6sdRcspJymfPN3w9APJI
	 noCqJJsy7LdbpCJ/IfF6aVNu20lHD88wMxPhC+ecM4qKOvwH34WKygUfrFbUHAIJHQ7Oi
	 +yV225KF7sYGCtS+VXAW9/nqYvvaCB+jkbHB0I/fs+DaUCZQ3sIwgeKzTXAFfx6ZCeoM3
	 qUHXypg/NRlVHrESXyydjZUN2DUq3PLoQ5Mo7+GxpgTs37M6FadN1UnPtGP2SsXiTwp/p
	 /J3j+JVB68j/UydSa4ASDzpo9HFZ3TpthmkfefIoNisAB6Jb1Tm+XMQS1ydPIYU/kRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WtYP7LHp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57A22606A31F
	for <bpf@vger.kernel.org>; Sat,  2 Jan 2027 13:26:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WtYP7LHp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BE9D51F000C4;
	Sat,  2 Jan 2027 13:26:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798896410;
	bh=WgOEnoLYYbz9wPYsqmqr7MpuzYOuncV8TRUfpTwRQhM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WtYP7LHpzjauohxumwGiYTYT2/Rum+fMXaux+hxzro9aAQxCibIEPNOWa4QOb1CBC
	 BAJNx28Vk1Kf+ANX0bQQP+K9WnKzMXVJSQvcIwc/+K7lFUhKTz1jbbAjzsCo5UzrI5
	 CylTtdIu9mKVpkb1Rkkgvm4gvR/f+tr8G0cwCmABqYK7I+wvtREXUI18Iti9DiP8EW
	 em2bKHZyKKmZR9A0Rx9FUzKn1njfEFAruuokGvNPMVPB3cJ3cd7k8yQTGcRfwEM6tK
	 yynRnuyqP8yd7qHwtNCX28DmXK6NWOF8t3l4GYjvbvcFvzPZ3mJhsbe69Me+v2Dnmf
	 66jY0/PueuuxA==
Message-ID: <sashiko-outbox-295456@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH bpf-next 7/7] bpf: Allow CONFIG_BPF_FMODRET_SCAN on
 LoongArch
Reply-To: sashiko-reviews@lists.linux.dev
To: "George Guo" <dongtai.guo@linux.dev>
Cc: bpf@vger.kernel.org
In-Reply-To: <20270102130601.362621-8-dongtai.guo@linux.dev>
References: <20270102130601.362621-1-dongtai.guo@linux.dev>
 <20270102130601.362621-8-dongtai.guo@linux.dev>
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
Date: Sat, 02 Jan 2027 13:26:50 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] bpf: LoongArch64 fmodret scan never prunes status errnos via
  cmp_errnos
- [Medium] bpf: LoongArch64 masked selects break fmodret callee pruning
  propagation
- [Medium] bpf: LoongArch64 fmodret scan never prunes IS_ERR() trap or
  retry callers
- [Low] resolve_btfids: missing EM_LOONGARCH fallback breaks older glibc
  builds
--

commit af83feaf634cce3628f10318a2e9c4442088e509
Author: George Guo <guodongtai@kylinos.cn>

bpf: Allow CONFIG_BPF_FMODRET_SCAN on LoongArch

This commit enables CONFIG_BPF_FMODRET_SCAN on 64-bit LoongArch and adds
LoongArch to the trampoline comment in check_fmodret_retval().

> diff --git a/kernel/bpf/Kconfig b/kernel/bpf/Kconfig
> index 307aa5a2b2938..91f59b26309ce 100644
> --- a/kernel/bpf/Kconfig
> +++ b/kernel/bpf/Kconfig
> @@ -115,7 +115,7 @@ source "kernel/bpf/preload/Kconfig"
>  config BPF_FMODRET_SCAN
>  	bool "Find the functions which fmod_ret programs can attach to"
>  	depends on BPF_SYSCALL && DEBUG_INFO_BTF
> -	depends on X86_64 || ARM64
> +	depends on X86_64 || ARM64 || (LOONGARCH && 64BIT)
>  	depends on DYNAMIC_FTRACE_WITH_DIRECT_CALLS
>  	depends on $(success,$(srctree)/tools/bpf/resolve_btfids/llvm-mc.sh $(S=
RCARCH))
>  	help

[Severity: Medium]
Can status-errno pruning ever trigger on LoongArch64 once
CONFIG_BPF_FMODRET_SCAN is enabled?

In tools/bpf/resolve_btfids/text_retval.c, cmp_errnos is only populated
by eval_cmp() on TEXT_CMP_IMM with a negative errno immediate;
walk_path() passes imm =3D 0 for TEXT_COND_BRANCH.
tools/bpf/resolve_btfids/text_mc_loongarch.c defines no TEXT_CMP_IMM or
BEQ/BNE patterns, and analyze_func() runs collect_call_sites() before
text_flow_fold(), so register comparisons against constants are not
folded before text_flow_track_retval() runs.

As a result, call->retval.cmp_errnos is always zero on LoongArch64,
leaving status errnos such as -ENOENT and -EBUSY in bpf_fmodret_retval
tags even when callers explicitly branch on them, and failing the
fmodret_retval/tags selftest for bpf_testmod_retval_compared.

[Severity: Low]
Will enabling this break resolve_btfids host builds on glibc older than
2.36?

tools/bpf/resolve_btfids/text_mc_loongarch.c uses EM_LOONGARCH directly
from host <elf.h> without a fallback definition, while llvm-mc.sh only
checks for LLVM 17+.  On older build hosts such as Ubuntu 22.04 or
RHEL 9 with LLVM 17+ installed, compiling resolve_btfids will fail with
EM_LOONGARCH undeclared.  Adding an #ifndef EM_LOONGARCH fallback to 258
(as in tools/objtool/arch/loongarch/include/arch/elf.h) would avoid
this.

[Severity: Medium]
Does enabling the scan on LoongArch64 miss recursive callee pruning
across branchless masked selects?

In tools/bpf/resolve_btfids/fmodret_scan.c, analyze_func() calls
collect_call_sites() before text_flow_solve(), so complementary
TEXT_OR_REG sequences have not been rewritten to TEXT_SELECT when
text_flow_track_retval() runs.  Meanwhile, simulate_insn() in
text_retval.c has no cases for TEXT_MASK_EQZ, TEXT_MASK_NEZ, or
TEXT_OR_REG and clears insn->dst from s->retval_regs.

Because call.retval.returned stays false across those sequences,
prune_callee() in fmodret_calls.c does not propagate pruning from
deny-list, fs_commit, or teardown callers to their callees, leaving
unsafe functions tagged as fmod_ret targets.

[Severity: Medium]
Is IS_ERR() trap and retry pruning functional on LoongArch64?

IS_ERR() lowers to loading -MAX_ERRNO followed by either BLTU/BGEU or
SLTU with BEQZ/BNEZ, and collect_call_sites() runs before
text_flow_fold() can fold those comparisons.  In text_mc_loongarch.c,
BLTU and BGEU have no .cond predicate while walk_path() calls eval_cmp()
with imm =3D 0, and SLTU (TEXT_CMP) has no case in simulate_insn(),
leaving s->flags as FLAGS_UNKNOWN.

In both cases, may_be_true and may_be_false are both true on both passes
of walk_path(), so s.err_branch stays false and the non-error pass still
reaches any trap.  Neither trap_or_retry nor trap_on_error pruning can
trigger, leaving ERR_PTR-returning functions whose callers execute
BUG_ON(IS_ERR(p)), WARN_ON(IS_ERR(p)), or retry loops exposed as
fmod_ret targets.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270102130601.3626=
21-1-dongtai.guo@linux.dev?part=3D7
