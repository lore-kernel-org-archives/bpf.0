Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796612711;
	b=RF+QhlpGxpNfBE6RqZavcaeZT+PssUNnbmPUcan+bk63YL8oLDU8Tiq9k7ZiPhwk4hAO
	 0tczfkTQMj7Shn7pUl6IPuhAOI6GC4czqFhrieIvQlIpX65eHvoruxHlOMH5tqNWWINml
	 ugCjXB0vLDUc0ytfM9OcYQGjE+PIVaDVZi9oIDen4I/PbCa60SH4zXXpP2WkwkCT1HgTG
	 zSCKJXfloXHEtHn+CtBuUDvN0XPOk99yjKnNp/NK2v5gMw9IR/fDG4cPITJa2o9qVtUEq
	 aSEiPQ+3o/jVHT7xzEmPkJoSAts+eaFB2uPSvj6SOEJBAtvu/Cf25kEl4+Htx0EHZ9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796612711;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=SEKK7UKu7oaa0b32ykhbabGLNo7WUCD6guqelLhToJE=;
	b=Kws6+4SF7fe42g6YRSAKp8SNFSDRRF8dPALOBz0nUE4DJoFoDpEDXsWmt3bLzR4cLyLh
	 LS0fl9ecK1MPqQtQqGlCzlIZ1FV90No8Bt0K7njhxpLXUhlGbUpk4Y8yusVrpLJIj6cFi
	 jNDwhIVSd+93/y7xn4E1Ue2KOpDKkZ6MEHhto/7gJF8XDOdFGgOALkHiXwBIbPcZMj4Rc
	 d5TQuujq9ZntWBf5HTGqqRxJ7buWdxBxlSEbm4VYdX/nasbIbHKZumxq7DV/C8WmAg2k8
	 IngifAfVKxNtF2iOCuYSQAFRC2LbOD7Oq5goSAsCsM+GDILc3VlHrFiqM897l1G+BUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lAzeg2j9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C65F2606A31F
	for <bpf@vger.kernel.org>; Mon,  7 Dec 2026 03:05:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lAzeg2j9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 096C51F00936;
	Mon,  7 Dec 2026 03:05:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796612711;
	bh=SEKK7UKu7oaa0b32ykhbabGLNo7WUCD6guqelLhToJE=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=lAzeg2j9TjsSeGCuUd35SiZV/eYljycVFh1LvMY0CJ406tLQ9uJcWBHH4ziKsHSNk
	 e0LIGeS77kHplR7VUPo7VxOkmES2pXOFNA8xvi9Bk5FouW+lUy1sW5MeQmyt37B1up
	 G1Re1I4GQ/n8EqUFUEpkEHjM6T9LTUyarHDsyUMPIRp7yjusVaB7mFdQiVSQ5zEMX4
	 A7c1tapUDTrB8wz3tQVzxrn/snaSJCHsmhXFhbHOhQo2idTZMIuYAyuH+FK1VrBSHz
	 Qwl77MCbNemqoJOtjG2AEpVdwm1ciYbgDAnKXvg82Ay0npb+Y2GcoulzO9t7EN0DrG
	 RtNciLvCw8ulQ==
Message-ID: <sashiko-outbox-253162@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v13 02/10] riscv: add infrastructure for preemptible
 this_cpu operations
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yunhui Cui" <cuiyunhui@bytedance.com>, pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, dennis@kernel.org, tj@kernel.org, cl@gentwo.org, oleg@redhat.com, ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org, eddyz87@gmail.com, memxor@gmail.com, martin.lau@linux.dev, song@kernel.org, yonghong.song@linux.dev, jolsa@kernel.org, emil@etsalapatis.com, ihor.solodrai@linux.dev, bjorn@kernel.org, pulehui@huawei.com, puranjay@kernel.org, broonie@kernel.org, dave@stgolabs.net, david.laight.linux@gmail.com, jszhang@kernel.org, tglx@kernel.org, conor.dooley@microchip.com, thuth@redhat.com, ajones@ventanamicro.com, ben.dooks@codethink.co.uk, rkrcmar@ventanamicro.com, samuel.holland@sifive.com, zong.li@sifive.com, debug@rivosinc.com, seanwascoding@gmail.com, andybnac@gmail.com, menglong8.dong@gmail.com, cyrilbur@tenstorrent.com, wangruikang@iscas.ac.cn, atishp@rivosinc.com, apatel@ventanamicro.com, arnd@arndb.de, nathan@kernel.org, nick.desaulniers+lkml@gmail.com, 
 morbo@google.com, justinstitt@google.com, qingfang.deng@siflower.com.cn, linux-mm@kvack.org, bpf@vger.kernel.org
In-Reply-To: <20261207023553.4591-3-cuiyunhui@bytedance.com>
References: <20261207023553.4591-1-cuiyunhui@bytedance.com>
 <20261207023553.4591-3-cuiyunhui@bytedance.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 03:05:05 +0000
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] riscv: thread_info reordering spills syscall_work into second
  cache line
--

commit 3ffa0e07d317a203c62cf46226a4dea95f6f01cc
Author: Yunhui Cui <cuiyunhui@bytedance.com>

riscv: add infrastructure for preemptible this_cpu operations

This commit adds per-CPU GPR tracking in thread_info and pt_regs along with
exception entry/exit fixup helpers so RISC-V this_cpu operations can remain
preemptible across CPU migrations.

Link: https://lore.kernel.org/r/20261108213254.67805ef0@pumpkin
Link: https://lore.kernel.org/r/avG07pmpcLGkq5i-@xhacker

[ ... ]

> diff --git a/arch/riscv/include/asm/thread_info.h b/arch/riscv/include/as=
m/thread_info.h
> index 523e95c1eedb8..7889ffe8ecc72 100644
> --- a/arch/riscv/include/asm/thread_info.h
> +++ b/arch/riscv/include/asm/thread_info.h
> @@ -61,14 +61,20 @@ struct thread_info {
>  	 */
>  	long			kernel_sp;	/* Kernel stack pointer */
>  	long			user_sp;	/* User stack pointer */
> -	unsigned long		syscall_work;	/* SYSCALL_WORK_ flags */
>  #ifdef CONFIG_SMP
> +	/*
> +	 * Keep the offset and frequently written GPR state on the same
> +	 * cache line. Match the state width to pt_regs and assembly accesses.
> +	 */
>  	unsigned long		pcpu_offset;
> +	unsigned long		pcpu_gprs;
>  #endif
>  #ifdef CONFIG_SHADOW_CALL_STACK
> +	/* Keep both pointers on one cache line for shadow-stack checks. */
>  	void			*scs_base;
>  	void			*scs_sp;
>  #endif
> +	unsigned long		syscall_work;	/* SYSCALL_WORK_ flags */
>  #ifdef CONFIG_64BIT
>  	/*
>  	 * Used in handle_exception() to save a0, a1 and a2 before knowing if we

[Severity: Medium]
Does moving syscall_work below scs_base and scs_sp spill it into the second
cache line on RV64 SMP with CONFIG_SHADOW_CALL_STACK?

Adding pcpu_gprs fills bytes 0..63 through scs_sp and pushes syscall_work to
offset 64.  Because syscall_enter_from_user_mode_work() and
syscall_exit_to_user_mode_work() read it on every syscall, this adds a seco=
nd
cache-line touch and shares that line with task_struct.__state and on_cpu.

Since scs_base is cold (only used on task setup/teardown, idle reset, and
debug checks), keeping syscall_work and scs_sp in bytes 48..63 while moving
scs_base after them would keep syscall_work in cache line 0.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207023553.4591=
-1-cuiyunhui@bytedance.com?part=3D2
