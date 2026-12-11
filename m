Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797001332;
	b=P5NQChqm5S5WBTmX2oQstxorZtsfw5ygy0Ov/a07XZr+bzUf7gQk0EUrlp63LBO0GcY9
	 FySF0PZu+HL8rAaDIVJiXO9TIFNFBmAdzQWvdZa+FqHwoAYJ2uHqbgB3bGdKYbETr+fEa
	 +i7hAR7CDL6wewNI67DTgJJKgNPUr/VC/LUEpBTdnAt65SNLKIsdaCXaSIaVS/mEg1Xnc
	 yxXWw26n5oUqfA/jxNtOxVgMHQF1kT2qdczXWrVSQgdHMQWzhgwmu4N+LWmMZnS3B5Jrb
	 HmkR0/POpe8UwldXTXYI+6c8nM51i6du4fzbbJ4Cx/bctwAsgryDyVvYq3/86h6sTzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797001332;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=8hingIUecDvd4TDjgx9irRFF1vPJDatqUtlJOYWAR80=;
	b=hXXvbfa1JzzrJfBOg5bA8UUp3ZtflqPpxMtESv0zTrcxSpLRHdO4GlmD1Z9/QWIS4u3H
	 5NIAkcze61biOLtblKGHuCcGDt6NzUV/vOZitaKh24Xs7CmdAgg7EbtcDy9cbr/ZWIuEK
	 HrEtRoZ55+/FnZ7Tvng8P+Ctxw+HTJNADRnmrnyeZpUEzhugBr7Yk15hnSeVy9f0BbSTo
	 zKofoX7Lp9WNTF9g2H8rT7Ja8cxoypYw9AbuoNpi+gvVDI6poUYfrneUbsv4ynfHjmK2Q
	 xYRRLyl3IeCGE+8JFmMNUEgmma2XiezWrIeuWlypTMAofhI/saE6dFPm0bbeR/ij8VQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AKHJ89kB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD2DF606A31A
	for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 15:02:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AKHJ89kB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9754E1F01563;
	Fri, 11 Dec 2026 15:02:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797001332;
	bh=8hingIUecDvd4TDjgx9irRFF1vPJDatqUtlJOYWAR80=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=AKHJ89kBl6eODPrLL6gGM4wF8SY3IlpXmm8kUDOT0kruay3jdP7kEvZuh8JtgJyrv
	 jjtI5h3HEIGEh9YepVfv0EzNEadUR2yb9LY1lKtNU+oRi29KbC33dwp0AVFDNp4yUj
	 AZ+wWP72ES4l6rGaV9o3Rg9c/OULbQIxBApBI51WLyY35rP7ITZhu8gE26wq0cIWUr
	 uOA+asqEVQLvngT5m4WrJQs6ze8vFg6ZGUjQSBgNbhg+YPA49ycKlvT+/WjNtAMHcf
	 6IweuCK2Xl+k6hsAGws9CVPShgB+aFG/tURSrfadRGuNDZAYpeShG2KtJTdQJua6G+
	 gTbvIAakw9XIw==
Message-ID: <sashiko-outbox-263765@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v2 3/4] x86/bugs: Implement local IBPB flush
 for BPF classic programs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Viktor Malik" <vmalik@redhat.com>, bpf@vger.kernel.org
In-Reply-To: <3c1faf2bd1b1d66fbbbc1d67db2f612824a66efe.1796999810.git.vmalik@redhat.com>
References: <cover.1796999810.git.vmalik@redhat.com>
 <3c1faf2bd1b1d66fbbbc1d67db2f612824a66efe.1796999810.git.vmalik@redhat.com>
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
Date: Fri, 11 Dec 2026 15:02:12 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Critical] bpf: bpf_prepare_filter() writes to read-only struct
  bpf_prog
- [High] bpf: missing CONFIG_BPF_JIT=3Dn stub for bpf_flush_pred_local()
- [Medium] x86/bugs: unconditional write_ibpb() per cBPF run on
  nohz_full CPUs
- [Medium] bpf: hot-path branch and cacheline overhead on non-nohz_full
  x86 CPUs
- [Medium] bpf: bpf_flush_pred_local() declared inline after being
  called
--

commit 9e0c80762a41fa9b46492d05eb2440e96e1a3b38
Author: Viktor Malik <vmalik@redhat.com>

x86/bugs: Implement local IBPB flush for BPF classic programs

This commit implements bpf_arch_ibpb_local() on x86 to issue a local IBPB
flush and registers it with the bpf_arch_pred_flush_local static call during
Spectre v2 mitigation setup when BPF JIT is enabled and retpoline sequences
are not in use.

> diff --git a/arch/x86/kernel/cpu/bugs.c b/arch/x86/kernel/cpu/bugs.c
> index 4ced10c6ba0db..5355078da285b 100644
> --- a/arch/x86/kernel/cpu/bugs.c
> +++ b/arch/x86/kernel/cpu/bugs.c
> @@ -2261,6 +2261,11 @@ void bpf_arch_ibpb(void)
>  	on_each_cpu(__bpf_arch_ibpb, NULL, 1);
>  }
> =20
> +void bpf_arch_ibpb_local(void)
> +{
> +	__bpf_arch_ibpb(NULL);
> +}
> +

[Severity: Medium]
Should bpf_arch_ibpb_local() avoid issuing write_ibpb() when no BPF JIT pack
memory has been recycled since this CPU last flushed?

__bpf_flush_pred_local() calls bpf_arch_pred_flush_local() on every
unprivileged cBPF run on a nohz_full CPU.  In seccomp_run_filters(), each
stacked filter issues a serializing WRMSR to MSR_IA32_PRED_CMD (plus RSB
stuffing with X86_BUG_IBPB_NO_RET) even when zero JIT memory was reused.

Comparing a per-CPU last-flushed generation against a global generation
incremented on bpf_prog_pack_alloc() flushes would skip redundant flushes.

[ ... ]

> @@ -2351,6 +2356,7 @@ static void __init spectre_v2_apply_mitigation(void)
>  #ifdef CONFIG_BPF_JIT
>  	if (cpu_wants_ibpb_bpf()) {
>  		static_call_update(bpf_arch_pred_flush, bpf_arch_ibpb);
> +		static_call_update(bpf_arch_pred_flush_local, bpf_arch_ibpb_local);
>  		static_branch_enable(&bpf_pred_flush_enabled);
>  		pr_info("Enabling IBPB for BPF\n");
>  	}

[Severity: Medium]
Does sharing bpf_pred_flush_enabled for bpf_flush_pred_local() add permanent
hot-path overhead on x86 systems without nohz_full?

With bpf_pred_flush_enabled active whenever cpu_wants_ibpb_bpf() is true,
every __bpf_prog_run() (e.g. XDP via bpf_prog_run_xdp()) takes the cold
static_branch_unlikely() jump and loads cacheline 0 for prog->unpriv_cbpf
(while bpf_func and insnsi are in cacheline 1).

Unprivileged cBPF runs also make an out-of-line call to
__bpf_flush_pred_local() only to return immediately on housekeeping CPUs.

Since housekeeping_init() runs before arch_cpu_finalize_init(), gating
bpf_flush_pred_local() on a separate static key enabled only when
housekeeping_enabled(HK_TYPE_KERNEL_NOISE) is true would keep non-nohz_full
systems at zero overhead.

[Severity: High]
In earlier commit "bpf: Flush branch predictors before classic progs on
nohz_full CPUs", does include/linux/filter.h break builds with
CONFIG_BPF_JIT=3Dn?

__bpf_prog_run() unconditionally forward-declares and calls
bpf_flush_pred_local(), while its only definition is inside #ifdef
CONFIG_BPF_JIT and the #else section omits a stub.  Any translation unit
calling __bpf_prog_run() fails to compile and link when CONFIG_BPF_JIT is
disabled (for example on x86_32 or with CONFIG_BPF_SYSCALL=3Dn).

[Severity: Medium]
In that same commit "bpf: Flush branch predictors before classic progs on
nohz_full CPUs", is bpf_flush_pred_local() in include/linux/filter.h
declared inline after being called?

The forward declaration before __bpf_prog_run() is plain static void, while
the definition later in the file uses static __always_inline.  GCC warns on
this mismatch, which fails builds under CONFIG_WERROR=3Dy and risks skipping
inlining in __bpf_prog_run(); marking the forward declaration static
__always_inline or moving the definition above __bpf_prog_run() avoids it.

[Severity: Critical]
In earlier commit "bpf: Track unprivileged classic BPF programs", can
bpf_prepare_filter() write to read-only struct bpf_prog memory?

net/core/filter.c:bpf_prepare_filter() {
	...
	if (!fp->jited)
		fp =3D bpf_migrate_filter(fp);

	if (!IS_ERR(fp))
		fp->unpriv_cbpf =3D !ns_capable_noaudit(&init_user_ns, CAP_SYS_ADMIN);
	...
}

When CONFIG_BPF_JIT_ALWAYS_ON=3Dn and !fp->jited, bpf_migrate_filter() ->
bpf_prog_select_runtime() -> bpf_prog_lock_ro() marks struct bpf_prog
read-only via set_memory_ro().  An unprivileged setsockopt(SO_ATTACH_FILTER)
then faults on the write to fp->unpriv_cbpf and triggers a kernel oops.

Setting fp->unpriv_cbpf before bpf_jit_compile() and bpf_migrate_filter()
avoids writing after the pages are locked read-only.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796999810.gi=
t.vmalik@redhat.com?part=3D3
