Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796785949;
	b=krL26QTnsS40YYkCSij14mGaPfFY95qClkYTm83FYE8mJM+IaPP7YkaCmTsd1ZVq97vu
	 PNdpeLAf3gK2Tv93Afms5HCghOtphw132pWocNRzIVdJqLtox4MOI9toR8YyYFMGPJjHX
	 SeQgbzMhpFIE32OLfqRX3ywIjTxSDk0k7Vy3p25bqj6AJPrjXkyClsAQJon3PAagtHCmm
	 iWram47kOb0v9D5rlEKMjILpA1ekgHlaLOw+DCM2Fz8L1HgKSm4RJXfPR61O0R6gXEKui
	 3NYtpOlMf4KRMEtQoQ5yY1ILya0AOAVM7WlWcLwyvrEjy1ApDEHJ6+kUZJLANRloFAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796785949;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=i6VNzfBPuZCChnGkoQzPN2WMQno8gnAYwHax4lzS7as=;
	b=LAXcO2OExzn41lw1zdDSA14RwlKJNtzsCMiwCWgANgALy/yLosXZf/36QwGJi+cvmZ8n
	 lxYTlzGUzWUziPczkuAzQ6h133j5u7byeabjj8vZ2b4dSBpZRtiIdbTS3Mdci+qBhFpTX
	 YA/IA/Ru8bdqqsym8lZfsl2xd/WFpgh5eDPcBlhv+u9D8SsLSRmO1UguVfAml9hREPhjI
	 M6L6Szbc1VbvRFGDqPNsFgpalM565lx9fgnInV8PsPnWCCm4QaXatNHvMB5wzmtZ7ec7h
	 mJHWhnry9pXfLyjs9D9/KzD3UVkcoMYO4wW43Rb+dS3noY60mwJMrSob9t2gPZy17jQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hnJ4dfs7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F4AF606A320;
	Wed,  9 Dec 2026 03:12:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hnJ4dfs7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 691001F0092B;
	Wed,  9 Dec 2026 03:12:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796785948;
	bh=i6VNzfBPuZCChnGkoQzPN2WMQno8gnAYwHax4lzS7as=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=hnJ4dfs7UwK9DUdRibURaSbwlFQBsrdgOxN4bqgiDB4Qyc5PLUEmY5C2YUsWUJoVI
	 n2pzx+GY0x1TaxD1FQlH/jauoTDkLSHrvcjF8HJmQvrlSZV4qfZb5tm4FlKyx51ICt
	 ZiWzNDxesON42VDQr70oRi6XKV5UcB+apRFlEVbcOfbGvQCPHIQN1uEEIMg/FD/qZP
	 neiF28leb1g3PWaLrGchmZuydzKyRhFi+FrzYK37Kv5qUwICrJ6GqiYv9dtEv/YaBL
	 4UzZk2WMR65Edk3gYJX5S/r+Htz88xjX0JldME46nLSQmZaCV1EBnzgmZ7+wXn0VYU
	 Q/vSGeBVugp/g==
Content-Type: multipart/mixed; boundary="===============4567059689601048760=="
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <5864ee9150e7755edc9156c615f50d0a570cc1575627ef58980666ac797e1dea@mail.kernel.org>
In-Reply-To: <20261209023520.17347-1-dongtai.guo@linux.dev>
References: <20261209023520.17347-1-dongtai.guo@linux.dev>
Subject: Re: [RFC PATCH] LoongArch: BPF: Support unwind_goto and unwind_exit
From: bot+bpf-ci@kernel.org
To: dongtai.guo@linux.dev,chenhuacai@kernel.org,yangtiezhu@loongson.cn
Cc: hengqi.chen@gmail.com,guodongtai@kylinos.cn,bpf@vger.kernel.org,loongarch@lists.linux.dev,linux-kernel@vger.kernel.org,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Wed,  9 Dec 2026 03:12:28 +0000 (UTC)

--===============4567059689601048760==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> LoongArch: BPF: Support unwind_goto and unwind_exit

TL;DR:
- Static bpf_unwind_target() conflicts with the global declaration in
  filter.h, which likely breaks the LoongArch build
- JIT lacks JMP32 unwind_goto, cancel_goto/cancel_exit and arena unwinding, so
  some programs may fail to load

> diff --git a/arch/loongarch/net/bpf_jit.c b/arch/loongarch/net/bpf_jit.c
> --- a/arch/loongarch/net/bpf_jit.c
> +++ b/arch/loongarch/net/bpf_jit.c

[ ... ]

> @@ -270,6 +271,11 @@ bool bpf_jit_supports_far_kfunc_call(void)
>  	return true;
>  }
>  
> +bool bpf_jit_supports_unwind(void)
> +{
> +	return true;
> +}
> +

[ ... ]

> +static u64 bpf_unwind_target(u64 ret_addr)
> +{
> +	const struct exception_table_entry *e = search_bpf_extables(ret_addr - 1);

Will this file still compile?  include/linux/filter.h declares the function
with external linkage:

    include/linux/filter.h: u64 bpf_unwind_target(u64 ret_addr);

and arch/loongarch/net/bpf_jit.c gets that header through bpf_jit.h
(#include <linux/filter.h>).  The new definition

    static u64 bpf_unwind_target(u64 ret_addr)

is a static declaration that follows a non-static one, which both GCC and
clang reject ("static declaration of 'bpf_unwind_target' follows non-static
declaration").  bpf_jit.o is built for every LoongArch kernel with
CONFIG_BPF_JIT=y, so this breaks the build.

Commit b75ba6758ed0 ("bpf: Let a helper call its callback with an unwind
label") made bpf_unwind_target() a shared global: a __weak default lives in
kernel/bpf/core.c, and arm64 and x86 override it as
"u64 notrace bpf_unwind_target(u64 ret_addr)" plus NOKPROBE_SYMBOL().  The
generic verifier calls it too (func_has_cb_pad()).  The referenced commits
fc85015a5e86 and cff94a3d78d8 predate that change.  Should the LoongArch
version be a non-static override, like the arm64 one?

[ ... ]

> @@ -1257,8 +1342,21 @@ static int build_insn(const struct bpf_insn *insn, struct jit_ctx *ctx, bool ext
>  			return -EINVAL;
>  		break;
>  
> +	/* unwind_goto, the verifier expanded may_goto */
> +	case BPF_JMP | BPF_JCOND:
> +		ret = add_unwind_exentry(ctx, i + 1 + off);
> +		if (ret)
> +			return ret;
> +		break;
> +
>  	/* function return */
>  	case BPF_JMP | BPF_EXIT:
> +		if (bpf_is_unwind_exit(insn) && bpf_prog_can_unwind(ctx->prog)) {

In this tree, bpf_jit_supports_unwind() returning true promises more than
the 16-bit unwind_goto and unwind_exit that this patch implements.  The
verifier uses the flag to enable cancellation.  Commits 65daaff4328f ("bpf:
Give unwind_goto a 32 bit offset and prepare it for arena accesses") and
e922d39d6755 ("bpf: Add cancel_goto and cancel_exit, which only the
verifier emits") added instructions that this JIT does not handle:

- unwind_goto that the verifier adds is BPF_JMP32 | BPF_JCOND with the
  offset in imm (insert_unwind_gotos(), emit_pad() in kernel/bpf/fixups.c).
- cancel_goto is BPF_JMP32 | BPF_JCOND with src_reg BPF_CANCEL_GOTO.
- cancel_exit is BPF_JMP | BPF_EXIT with src_reg BPF_CANCEL_EXIT.
- unwind_goto can follow an arena access, not only a call
  (check_arena_site()).

build_insn() only adds "case BPF_JMP | BPF_JCOND:", and it reads off.  So
the JMP32 form (code 0xe6) reaches

    default:
        pr_err("bpf_jit: unknown opcode %02x\n", code);
        return -EINVAL;

The BPF_JMP | BPF_EXIT case checks only bpf_is_unwind_exit(), so
cancel_exit is JITed as a plain exit.

This affects programs that load today.  Before the patch,
mark_recursive_subprogs() left bail_unwinds false for LoongArch subprogs.
frame_cannot_unwind() then returned BPF_CONFLICT_CANNOT_UNWIND for a
may_goto inside a subprog, the subprog was marked stuck, and the may_goto
stayed a plain jump.  With the flag set:

1. Any static subprog the program calls gets bail_unwinds when the program
   is JIT-requested and loaded with CAP_PERFMON (bpf_may_unwind()).
2. A may_goto there (can_loop / cond_break, or the guard the verifier adds
   to a loop) becomes a BPF_SITE_MAY_GOTO site.  LoongArch already returns
   true from bpf_jit_supports_timed_may_goto().
3. The subprog's landing pad ends in cancel_exit (unwind_exit_insn() via
   bpf_pad_cancel_exits()).
4. The call in the caller becomes a BPF_SITE_CANCEL_CALL
   (check_unwound_return()), and insert_unwind_gotos() appends a JMP32
   cancel_goto after it.

The selftest verifier_budget.c "a loop in a subprog unwinds, the verifier
adds cancel_goto" shows this xlated sequence (call pc+4; cancel_goto pc+1;
...; cancel_exit); it is restricted to __arch_x86_64/__arch_arm64.  On
LoongArch, build_body() fails with -EINVAL on the cancel_goto, and
unwind_exit_insn() has set prog->jit_required, so the program no longer
loads.

Arena accesses made while the frame holds a reference fail the same way.
check_arena_site() now plans a BPF_SITE_FAULT pad, and the verifier appends
a JMP32 unwind_goto after the access.  Even if that opcode were accepted,
add_unwind_exentry() assumes a call sits in front of it ("The call of a
subprog is in front of unwind_goto"), and ex_handler_bpf() still skips the
faulting access instead of going to the pad (LoongArch never calls
bpf_arena_fault()).  Also, bpf_cancel_target() and bpf_fault_unwind_target()
are not overridden.

Should the JIT handle BPF_JMP32 | BPF_JCOND (offset via bpf_jmp_offset()),
cancel_goto and cancel_exit, and arena fault unwinding, as arm64 and x86
do, before it returns true from bpf_jit_supports_unwind()?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/48216548533
--===============4567059689601048760==--
