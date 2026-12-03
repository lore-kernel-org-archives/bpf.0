Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796306530;
	b=N+C2jT0S8iFhDDYLrCoXrH7D84jGLU05cYdscx5BFWsxPfPtNIufHWk2XlXbUEmbjgYL
	 Q5wk/BgJ/XP7CEx9x2xYasb4n8XsRgIB7BSL6AuxHK6pM0gYXIGa3OTZ+mg6kL2tmfHGb
	 3f06ohztp9rjq2tvlUMs8X57MHOtqE+cEdDTaF6xrwCqm81a34KdnwZ9AOHLBWuI7j9M6
	 x9fqvdJfVMdiImxAlT+S0wQ4tw53eZnTHAYWT6rXoTrRi2hN/1EczuW4PDJUcSmd0GYws
	 y5oMraekjTM2cPdrCrcuukA2RgXrlr1UU/EtD2VFt1wr1eRWLQ8IqN+sf0TEBNc9zGg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796306530;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=rThg5+plYnlofF2L9/fRN3Le81p7CX5a7hIQrxZxdmI=;
	b=eoCY1+SPoEN9gh+ocEw2JYRIyJPc8B0Ep1MiKyc6uDm7Xk8HmCqGK3EgZTBbCX6qPD8z
	 yduKzcOQBoteS23hIPuzuWYsyvVNnOA/PVBvQInqPbQlW836d8Fh4n60jOr4lPoeBeqSd
	 Dx4YiiCeIFqDzmERkZnCdi+XBiMpJ7dKuWKDoZqNQ+0/8B49/gvRZRWQ+Zq2RqBBUI1gJ
	 Snw1yFHI/+H2pt80AsNH3H8GsJU6CLknmVTiQG0Z4KZN/33LH95X72yL3P0HQQ9ju8w3u
	 Ec5aku4wVISZBPOBGTxvtnxPSrkGTPCCG0pttA8YiWs0Lmt4uhlfH6ylDNinyiSaXSA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=K6VA7zAr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.44
Received: from mail-oo1-f44.google.com (mail-oo1-f44.google.com [209.85.161.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59781606A32D
	for <bpf@vger.kernel.org>; Thu,  3 Dec 2026 14:02:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59781606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=K6VA7zAr
Received: by mail-oo1-f44.google.com with SMTP id 006d021491bc7-702fd86d674so9857481eaf.2
        for <bpf@vger.kernel.org>; Thu, 03 Dec 2026 06:02:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796306528; cv=none;
        d=google.com; s=arc-20260327;
        b=ClMmwyqrevscHD1PiXHh2dv9eJb+J4uqjTuPPuQTWKD3T2W4VnDW2w0im4bqjvKBV1
         hbru2TH8iuat40BTLHfdValKVBkiDg6sx6bMdUYvWfzJzABJabs7cVhTZJ8PiF94XSFU
         OGq3D70RRZWa4OR6m1mZDhW9wVuU1dOYMtTa+NNIFsm7YXte7wDnWpLO6Oqw8KNIvnYT
         2i4rZpuB6zUrtzuPx6EFN41wqNYjsjYLVmutHhGTtBctjmz7l7RD3uJFHC01/bSRJBBo
         kKuRv3QgyrdTPQWm0eMLka8/2LpJ38SyaDrFmV1CE+fKH5ENx8mTR+wTJZAZK9km6hk1
         WS8A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=rThg5+plYnlofF2L9/fRN3Le81p7CX5a7hIQrxZxdmI=;
        fh=ZOGAiWli6GXi6f8izKsnSIyqBFULZWjr3ydjvN4jGD8=;
        b=MqmmRx8FI08YKZ2FwXzbsjEbumVv5m2hQNwygYGGn6ntUzyDugMv4FNg4c4adidQKX
         rhjyp9EpKtvQqnN1lWNq/xK7REb3tGwVdxgBvmMRDCuYKzm+tQBzClcq+Jgg1N7IO61j
         vhEhVbW80fPdw3YOMX1O1oZMLEUyKpJmLxNMIhoxdBP/2PrVvPtv36Li60UG4F/PzwgO
         GjVwzGC0RduF0nXCJlYkXGkavYhf/kpg2hx/zv6NZiesssAHgxwkApXRDgx4M0LfaR2w
         FOJLoiGO7Qljf3AU/pagBBIcgW1SHt9t3qSYw8M5G8TBymKaZ6xrC24j8UUdcwCvkWY/
         fcQw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796306528; x=1796911328; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rThg5+plYnlofF2L9/fRN3Le81p7CX5a7hIQrxZxdmI=;
        b=K6VA7zAr6NLPXIypPue4AceShbu8tCAc7YINaPLIHuqEuKr+GdNGgsqq9P9ml3ZIfu
         7tzQKUu81+MvuLzSkbfyyW6PxbyyZLIagI9q6C+4+SpKT779RpVtBZ5caE2pE7HQ5pJ3
         Wll8D2SiouuUQjxXPcptRPupnS72un6bg/WjS/nHbwBGAUTaRLigfkzf1xF8k27XXnmi
         cMBHfDDO0Wu+Nwf7QNPfK7S5wlEFTieIISMk7OIK3TMhXxisl1NVQB6877Y8Zu35xUDg
         dhGtii8YgvofzURcd20LwBwMJiOgx3kE4w6lSeYFtJUYLIV6Rqr8F1iANPo1c4QOsc3c
         JjfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796306528; x=1796911328;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rThg5+plYnlofF2L9/fRN3Le81p7CX5a7hIQrxZxdmI=;
        b=0l4sexNiK0dxe9hXLREIJj7+4CDrx+G1ia6C4+jB+T36+CHh/mWCHqkiqXF2EucvRe
         6x+Co9SYsoFC+c130u1l8IkfO+HynX/aPZqC/7McP/sXW6yJEioe4FVYMqF6gW0cM0XY
         FGlmbmUJ4U68eHPMOc8iq8RdfC8EEGXou52uuU/FF69IM9QJdw8n+VBG6NvvxVKBJJh0
         97ycSz0HSDiUgai79CW4qOpbCN6EfGTL81NseBWrBinO9Q3bkadUvrqn73bHdYA/y7pa
         pDmPRVDyZUGway4nPqonIt+WjpanVFWjtw6hH+lQffaBTsPxo3BxVpI9gBRPB2NA7wG/
         FGQw==
X-Forwarded-Encrypted: i=1; AL+hErH1903hpIg2krkwdzVa2Snq+sWkeqF0Wuq0dvAOp/kJCjZcTQZgN7BLqoQxSZHMUjtYPOg=@vger.kernel.org
X-Gm-Message-State: APuU4Z9AJwi/7LuKZpsNjFhfSmwFjL5SkBfcQPGS4jkYXNbno9QrVGbk
	G1wDj6JEWuJmJRUYMOjwVVp7XmkKFe/132+mshaydjFVzlGgi9UTTfkkJGYY+TSUuwCuhAgTO23
	UO4JtZTH9XUHY75VX2e91yQ5opYIP1Bj/zTZenrZqVA==
X-Gm-Gg: AZFdTZeHlpaKZYVClWps0wKa6gNSAY18NVcXE27KeBm3U0dhlwOHmflwuz6XyF+jb66
	vT+E/nRbEPcyDX6p/FKwa8xqbT8Z0b1z/9Yi/14POCGdUQt/uCmgNEA67EuwF3caax4KCFDwBXp
	DOxM8+mZhp9by2/3yatEp+DE9Tqply8kj44KqoMPmiJqf5iswI/Pz0E04Uts+zrKahmHliiAIL0
	ejalICKlvfkpByF0qoMwuQCc3XDIS9o80EBvWhrYSWsNkw3a5fJC6m5kl9vZInvCbKXcvAmM/ul
	scizWJN8mAh4lkjVLU6VJV30D7tHCTVCgy9MISygZjuK1UsUre3Sp/H5ceXa+3K8gJLJHpITxtB
	ucqUIGuVdLllsMi5SXX6Fp8AXPEMKe7/TINwMFTMiW+U=
X-Received: by 2002:a05:6820:1342:b0:71b:78a4:3892 with SMTP id
 006d021491bc7-71b78a43e5emr25854487eaf.85.1796306527954; Thu, 03 Dec 2026
 06:02:07 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261112104149.38589-1-cuiyunhui@bytedance.com> <avWsuYF7R5Qiowp_@xhacker>
In-Reply-To: <avWsuYF7R5Qiowp_@xhacker>
From: yunhui cui <cuiyunhui@bytedance.com>
Date: Thu, 3 Dec 2026 22:01:55 +0800
X-Gm-Features: Aa3M54qxhVHGfg4bHy1f6JJ2CKy7ltyfY6POCa28KLdEsYM5ixF2iuahTwEB4yo
Message-ID: <CAEEQ3wkEo4CRZ-V1DLK=b38YdMQJH2W22KGtTMYQVAN0N4UzMA@mail.gmail.com>
Subject: Re: [External] Re: [PATCH v10 0/9] riscv: optimize percpu access
To: Jisheng Zhang <jszhang@kernel.org>
Cc: pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, 
	dennis@kernel.org, tj@kernel.org, cl@gentwo.org, oleg@redhat.com, 
	ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org, eddyz87@gmail.com, 
	memxor@gmail.com, martin.lau@linux.dev, song@kernel.org, 
	yonghong.song@linux.dev, jolsa@kernel.org, emil@etsalapatis.com, 
	ihor.solodrai@linux.dev, bjorn@kernel.org, pulehui@huawei.com, 
	puranjay@kernel.org, broonie@kernel.org, dave@stgolabs.net, 
	david.laight.linux@gmail.com, tglx@kernel.org, conor.dooley@microchip.com, 
	thuth@redhat.com, ajones@ventanamicro.com, ben.dooks@codethink.co.uk, 
	rkrcmar@ventanamicro.com, samuel.holland@sifive.com, zong.li@sifive.com, 
	debug@rivosinc.com, seanwascoding@gmail.com, andybnac@gmail.com, 
	menglong8.dong@gmail.com, cyrilbur@tenstorrent.com, wangruikang@iscas.ac.cn, 
	atishp@rivosinc.com, apatel@ventanamicro.com, arnd@arndb.de, 
	nathan@kernel.org, nick.desaulniers+lkml@gmail.com, morbo@google.com, 
	justinstitt@google.com, qingfang.deng@siflower.com.cn, 
	linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org, 
	linux-mm@kvack.org, bpf@vger.kernel.org, linux-arch@vger.kernel.org, 
	llvm@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Jisheng,

On Thu, Nov 12, 2026 at 8:31=E2=80=AFPM Jisheng Zhang <jszhang@kernel.org> =
wrote:
>
> On Thu, Nov 12, 2026 at 06:41:40PM +0800, Yunhui Cui wrote:
> > RISC-V has no asm/percpu.h, so this_cpu_*() read-modify-write
> > operations use generic fallbacks that disable local interrupts. Per-CPU
> > addressing also derives the current offset from the CPU number and
> > __per_cpu_offset[].
> >
> > Cache the per-CPU offset in thread_info and implement preemptible this_=
cpu
> > operations using recoverable GPR critical sections. Each operation reco=
rds
> > the registers used to form its per-CPU address so exception return can
> > repair them if the task resumes on a different CPU. Use AMOs for
> > native-width operations. Use Zabha for 8-bit and 16-bit operations when
> > available, or a 32-bit LR/SC fallback otherwise. Finally, select
> > HAVE_CMPXCHG_LOCAL so common per-CPU counter users can use
> > this_cpu_try_cmpxchg().
> >
> > The recoverable-GPR scheme follows the arm64 design. Only the protocol =
is
> > common, however: RISC-V uses a cached offset in thread_info, its own GP=
R
> > encoding and exception entry code, and AMO/LR/SC operation sequences.
> > Factoring these pieces into generic code would share little beyond the
> > field layout while coupling architecture entry paths, so keep the
> > implementation under arch/riscv.
> >
> > As with arm64's SDEI path, independent NMI-like entry paths must
> > participate in the entry-state protocol directly. Keep the save, clear =
and
> > restore operations in common RISC-V assembly macros so SBI Supervisor
> > Software Events (SSE) can preserve an interrupted per-CPU operation. SB=
I
> > SSE support is developed separately and is not a dependency of this
> > series.
> >
> > With CONFIG_PREEMPT_LAZY=3Dy, GCC 15, the same linux-next base and
> > configuration, an in-kernel microbenchmark pinned to one CPU ran each
> > operation 2,000,000 times for 15 rounds. The table reports the median
> > empty-loop-adjusted time; lower is better.
> >
> >   operation                 v9 (ns/op)   v10 (ns/op)   change
> >   this_cpu_read(u64)            5.668         0.333     -94.1%
> >   this_cpu_write(u64)           5.668         0.395     -93.0%
> >   this_cpu_add(u64)             8.002         8.004      +0.0%
> >   this_cpu_add_return(u64)      8.335         8.004      -4.0%
> >   this_cpu_xchg(u64)            8.278         8.004      -3.3%
> >   this_cpu_cmpxchg(u64)        18.713        16.133     -13.8%
>
> Hi Yunhui,
>
> Thanks for this series. Could you plz run some benchmark to compare the
> performance between v9 and v10? We can use some benchmarks used in arm64
> version:
> https://lore.kernel.org/linux-arm-kernel/28978498-348e-4cfd-af72-1146a106=
e96b@arm.com/

The v9 vs. v10 benchmark results are in the v11 cover letter:
https://lore.kernel.org/all/20261203135328.32990-1-cuiyunhui@bytedance.com/

Thanks,
Yunhui

>
> Something in my mind: hackbench, kernbench, sysbench-cpu, sysbench-mutex,
> sysbench-thread, perf/futex , perf/sched and perf/syscall.
>
> I will read the code during this weekend.
>
> Thanks
>
> >
> > With the same configuration, vmlinux .text decreased from 14,369,618 to
> > 14,212,882 bytes (-156,736 bytes, -1.09%). percpu_counter_add_batch()
> > decreased from 330 to 228 bytes.
> >
> > Changes since v9:
> >
> > - Rework the this_cpu operations to remain preemptible using recoverabl=
e
> >   GPR critical sections, as suggested by David Laight and Jisheng Zhang=
.
> > - Put the cached per-CPU offset first, then split the exception/fixup
> >   infrastructure and operation classes into independently reviewable
> >   patches.
> > - Keep GPR-state save and restore in reusable assembly macros for NMI-l=
ike
> >   entry paths such as SBI SSE.
> > - Keep masked LR/SC cmpxchg operands XLEN-wide so RV64 high-byte and
> >   high-halfword comparisons are not affected by LR.W sign extension.
> > - Force both halves of the AMOCAS.Q new value into fixed registers so t=
he
> >   implicit register pair remains valid when either half is zero.
> > - Use TYPEOF_UNQUAL() in wrappers and fully parenthesize this_cpu_write=
()
> >   values.
> >
> > Changes since v8:
> >
> > - Drop the PIO helper patch, which has already been merged.
> > - Rename the first patch and update its changelog as suggested by
> >   Davidlohr Bueso.
> > - Use value-returning AMOs instead of rd=3Dx0 for CPU-local operations.
> > - Remove unnecessary memory clobbers from the new relaxed AMO and LR/SC
> >   code.
> > - Use .option arch,+zabha for the Zabha inline asm, matching the
> >   existing RISC-V cmpxchg implementation.
> > - Isolate arch_cmpxchg_relaxed() behind typed always-inline helpers to
> >   avoid macro variable capture while preserving atomic instrumentation.
> > - Make the cmpxchg128 fallback use the already resolved per-CPU pointer=
,
> >   avoiding the same macro variable capture.
> > - Copy the cached per-CPU offset from prev to next during context switc=
h,
> >   as suggested by Thomas Gleixner.
> > - Initialize secondary idle tasks in the common startup path, covering
> >   parallel bringup and CPU hotplug, and remove the duplicate initializa=
tion
> >   from smp_callin(), as reported by Sashiko.
> > - Select HAVE_CMPXCHG_LOCAL in a separate patch.
> >
> > Yunhui Cui (9):
> >   riscv: store percpu offset into thread_info
> >   riscv: add infrastructure for preemptible this_cpu operations
> >   riscv: implement preemptible this_cpu read and write operations
> >   riscv: implement preemptible this_cpu void RMW operations
> >   riscv: implement preemptible this_cpu add_return operations
> >   riscv: implement preemptible this_cpu xchg operations
> >   riscv: implement preemptible this_cpu cmpxchg operations
> >   riscv: implement preemptible this_cpu cmpxchg128
> >   riscv: select HAVE_CMPXCHG_LOCAL
> >
> >  arch/riscv/Kconfig                   |   1 +
> >  arch/riscv/include/asm/asm.h         |  25 +-
> >  arch/riscv/include/asm/percpu.h      | 701 +++++++++++++++++++++++++++
> >  arch/riscv/include/asm/ptrace.h      |  15 +
> >  arch/riscv/include/asm/switch_to.h   |   9 +
> >  arch/riscv/include/asm/thread_info.h |   4 +-
> >  arch/riscv/kernel/Makefile           |   1 +
> >  arch/riscv/kernel/asm-offsets.c      |   4 +-
> >  arch/riscv/kernel/entry-common.c     |  32 ++
> >  arch/riscv/kernel/entry.S            |  10 +
> >  arch/riscv/kernel/smpboot.c          |  10 +-
> >  arch/riscv/net/bpf_jit_comp64.c      |   9 +-
> >  12 files changed, 805 insertions(+), 16 deletions(-)
> >  create mode 100644 arch/riscv/include/asm/percpu.h
> >  create mode 100644 arch/riscv/kernel/entry-common.c
> >
> >
> > base-commit: ddfe51b0a0f5dc9e415cc2c8ad8db17532dd426b
> > --
> > 2.39.5
> >
