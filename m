Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797324978;
	b=nfGNHihEVv1NA3jfRsMLEI3uegN4UpJr+7Eie440s8aFRKl6wNBT7scrxsTTQzjMzADW
	 OJqX7RUeu3LOFNeXUus3buXyRNXXbd9uhyPmjDA8hEzSoz2JAFdL5AO9HbgmnCzh4DAo8
	 F0R9Kt0iUA7cs0zn7LsNqHanbzGrN8gw5q8xu+E1WQxb5L5i3ybbzFQtNpxfVHt0n33RZ
	 fYAF465RwASd9V8mh6yKDjoaKATO3A9ifDsyicbb4r87NAAti0Ow922jAd/TaRCtB+mKA
	 +MAtjt3JlJ+O3s5pcJownP+Vj0Hb4JQTbuSG53hu/xRQVhVNBKhpHvJd/uAOqorvAdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797324978;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=duwgpBDx16d3bqcYFpiCdr595FozkEu5yQ9+VeDn+XU=;
	b=T8eIr8ZrmurOvUSGaD9bn9wz+dTtJE3n2Kx5eu5XJh0nr4wa9PyizzLpuIkDDmClWRXd
	 33Nl/J2x0GG7TcS5aV83VBZreESmVj/yhptOZWOeMkchHZTgtcFY43v5s0XONz9p9954z
	 XTLF9BHZ3qM536LHR8rNsuIpsQKdyxfUz83W3Wejmt106Ujq/JUcg9sXrfLCVTgQAYkzf
	 xsGGs4F6iqn9oypYsThiiCIl0dlvreOpGctAs36vV7wK5c5oi82UIwqYMvoaKb5wwD6Pe
	 rst3dtdPwkEFKxE74949BiCpiOzer2jhWwKEwzCVlO8UMiolN45ZzuL3qRR9r+Mh0MA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LBfE4peO;
	arc=none smtp.remote-ip=198.175.65.12
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D243F606A31D
	for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 08:56:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D243F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LBfE4peO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797324978; x=1828860978;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=duwgpBDx16d3bqcYFpiCdr595FozkEu5yQ9+VeDn+XU=;
  b=LBfE4peOx1Mqff7H9qM5Rrwyb81LoGmZbWmVKfphPGEiO2Zwc2gpoWOo
   SY2NRNmDm74ZGxwHCyPwvOtR7jyXHrNl/DVHt4ZfqnSM7YlDSeOk4/kMC
   XtP3q3JNrh+KEPf9qAsffEI13TgzwERIFFSs68QxGkr42X1Su6LE1dOEA
   k7Xz8zX7P05nMgo+qXR8t+TNYnokSXTte5Sgh664+vHJ4fALal9OlS6mP
   phjYB+XTtieACORxVUfmNahsPZjHxtuVqzFwdRtJT9IA2g+CLNrMt7TK+
   AI3MlKbR3REmtqK+ieQK7Mikw+Rq7TdovdsUgYNJPRMcb/Dbol71sP4qV
   Q==;
X-CSE-ConnectionGUID: 72ysiymCTwGM2aUDV82ZTQ==
X-CSE-MsgGUID: r+3B4/mSQgio8z6vHFeExQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6291260"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="6291260"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 00:56:17 -0800
X-CSE-ConnectionGUID: 2GWzsFPETeGjHZlGB5CoVA==
X-CSE-MsgGUID: fXW57T71QkKxZMsfkGVbpQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="16824444"
Received: from guptapa-desk.jf.intel.com (HELO desk) ([10.165.239.46])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 00:56:16 -0800
Date: Tue, 15 Dec 2026 00:56:07 -0800
From: Pawan Gupta <pawan.kumar.gupta@linux.intel.com>
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>
Cc: Viktor Malik <vmalik@redhat.com>, bpf@vger.kernel.org, 
	Daniel Borkmann <daniel@iogearbox.net>, John Fastabend <john.fastabend@gmail.com>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Martin KaFai Lau <martin.lau@linux.dev>, 
	Song Liu <song@kernel.org>, Yonghong Song <yonghong.song@linux.dev>, 
	Jiri Olsa <jolsa@kernel.org>, Emil Tsalapatis <emil@etsalapatis.com>, 
	Ihor Solodrai <ihor.solodrai@linux.dev>, Thomas Gleixner <tglx@kernel.org>, 
	Borislav Petkov <bp@alien8.de>, Peter Zijlstra <peterz@infradead.org>, 
	Josh Poimboeuf <jpoimboe@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
	Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, "H. Peter Anvin" <hpa@zytor.com>, 
	Valentin Schneider <vschneid@redhat.com>, Tomas Glozar <tglozar@redhat.com>, 
	Anna-Maria Behnsen <anna-maria@linutronix.de>, Frederic Weisbecker <frederic@kernel.org>
Subject: Re: [PATCH bpf-next v2 2/4] bpf: Flush branch predictors before
 classic progs on nohz_full CPUs
Message-ID: <rzcxk5ds6es4axxyc6tzdtjhffywo2owmwww322bpjdo52nt4l@usfapve3khih>
References: <cover.1796999810.git.vmalik@redhat.com>
 <32465d9850ed0b3bf1a32dcca6dc3657b4efbb68.1796999810.git.vmalik@redhat.com>
 <DNII70NNQ3TZ.2JAR26TBGNRTP@gmail.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <DNII70NNQ3TZ.2JAR26TBGNRTP@gmail.com>

On Fri, Dec 11, 2026 at 09:26:43PM -0800, Alexei Starovoitov wrote:
> On Fri, Dec 11, 2026 at 06:42 AM Viktor Malik <vmalik@redhat.com> wrote:
> > To address the issue, introduce an alternative mechanism on nohz_full
> > CPUs - flushing before each unprivileged cBPF program execution in
> > __bpf_prog_run(). This will allow to omit nohz_full CPUs from broadcast
> 
> This still penalizes eBPF.
> bpf_pred_flush_enabled is on by default with eIBRS, even without
> nohz_full. Every run of XDP, tc, cgroup prog now does:
> 
>       jmp   1f                // bpf_pred_flush_enabled
>   2:  <call the prog>
> 
>   1:  testb $0x4,0x4(%rdx)    // prog->unpriv_cbpf
>       je    2b
> 
> A check in __bpf_prog_run() is not an option.
> 
> > flushes while keeping the mitigation in place, since unprivileged cBPF
> > programs reusing stale branch predictors are the real attack space. For
> 
> IBPB before the run is not enough, it seems. The prediction from
> the last run stays. Say A and B are unprivileged filters:
> 
>   nohz_full CPU                        HK CPU
>   IBPB
>   sk_filter() calls A
>                                        free A
>                                        B reuses the chunks of A
>                                        IBPB on HK CPUs only
>   sk_filter() calls root's filter
>     unpriv_cbpf == 0, no IBPB
>     predicts A, speculates into B
> 
> > +static void bpf_flush_pred_local(const struct bpf_prog *prog);
> 
> x86 defconfig doesn't build. The CONFIG_BPF_JIT=n stub is still missing.
> 
> >  	cant_migrate();
> > +	bpf_flush_pred_local(prog);
> 
> In the v1 thread you said it's more efficient than separate packs.
> I don't think so. A socket filter does IBPB for every packet.
> A seccomp filter does it for every syscall that misses seccomp cache.
> 
> Let's give unprivileged cBPF its own packs. eBPF never gets into them.
> Then it's enough to mark the CPU in the epilogue of unprivileged cBPF.
> 
> What a nohz_full CPU pays:
> 
>                             today       v2       diff below
>   ------------------------  ----------  -------  --------------------
>   eBPF run                  -           3 insns  -
>   unprivileged cBPF run     -           IBPB     1 store
>   cBPF reuses dirty chunks  IPI + IBPB  -        IPI + IBPB if marked
>   cBPF needs a new pack     IPI + IBPB  -        IPI + IBPB
> 
> A new pack does flush_tlb_all() in set_memory_rox() anyway.
> bpf_mt() can migrate when nft_compat calls it, so the diff pins it.
> 
> No need for unpriv_cbpf, the 2nd static call and the exports.
> 
> There are no numbers in v1 or v2.
> Pls add max latency on the nohz_full CPU, before and after.
> 
> Pls respin with this instead of patches 1-4.
> 
> diff --git a/arch/x86/kernel/cpu/bugs.c b/arch/x86/kernel/cpu/bugs.c
> index 4ced10c..c6ed7f7 100644
> --- a/arch/x86/kernel/cpu/bugs.c
> +++ b/arch/x86/kernel/cpu/bugs.c
> @@ -13,6 +13,7 @@
>  #include <linux/module.h>
>  #include <linux/nospec.h>
>  #include <linux/prctl.h>
> +#include <linux/sched/isolation.h>
>  #include <linux/sched/smt.h>
>  #include <linux/pgtable.h>
>  #include <linux/bpf.h>
> @@ -2253,12 +2254,19 @@ static void __init spectre_v2_update_mitigation(void)
>  #ifdef CONFIG_BPF_JIT
>  static void __bpf_arch_ibpb(void *unused)
>  {
> +	this_cpu_write(bpf_pred_dirty, false);
>  	write_ibpb();
>  }
>  
> +static bool bpf_cpu_needs_ibpb(int cpu, void *unused)
> +{
> +	return housekeeping_cpu(cpu, HK_TYPE_KERNEL_NOISE) ||
> +	       READ_ONCE(per_cpu(bpf_pred_dirty, cpu));

Since now we are already tracking which CPUs ran cBPF, why not just send
IPIs to only the CPUs that set bpf_pred_dirty?

> +}
> +
>  void bpf_arch_ibpb(void)
>  {
> -	on_each_cpu(__bpf_arch_ibpb, NULL, 1);
> +	on_each_cpu_cond(bpf_cpu_needs_ibpb, __bpf_arch_ibpb, NULL, 1);
>  }
>  
>  static bool __init cpu_wants_ibpb_bpf(void)
> diff --git a/arch/x86/net/bpf_jit_comp.c b/arch/x86/net/bpf_jit_comp.c
> index 85bae9e..c8d0bc0 100644
> --- a/arch/x86/net/bpf_jit_comp.c
> +++ b/arch/x86/net/bpf_jit_comp.c
> @@ -13,6 +13,7 @@
>  #include <linux/bpf_unwind.h>
>  #include <linux/bpf_verifier.h>
>  #include <linux/memory.h>
> +#include <linux/sched/isolation.h>
>  #include <linux/sort.h>
>  #include <linux/extable.h>
>  #include <asm/extable.h>
> @@ -4403,6 +4404,13 @@ emit_jmp:
>  			    !ns_capable_noaudit(&init_user_ns, CAP_SYS_ADMIN)) {
>  				if (emit_spectre_bhb_barrier(&prog, ip, bpf_prog))
>  					return -EINVAL;
> +				if (static_branch_unlikely(&bpf_pred_flush_enabled) &&
> +				    housekeeping_enabled(HK_TYPE_KERNEL_NOISE)) {

This(and other) housekeeping conditions can then go away. If a CPU
(isolated or not) ran a cBPF program, it gets an IBPB, otherwise not?

This should help fix the other regression report (without nohz_full):

https://lore.kernel.org/all/202608191340.98574fe2-lkp@intel.com/

> +					/* mov byte ptr gs:[bpf_pred_dirty], 1 */
> +					EMIT4_off32(0x65, 0xC6, 0x04, 0x25,
> +						    (u32)(unsigned long)&bpf_pred_dirty);
> +					EMIT1(1);
> +				}
