Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796671275;
	b=NN6/4eZoB9yuk75bxHzJfZKOPDpShb6SLwTEeupIuB3rXYM5hjw2YddJByOzR1AzwDax
	 R0R3nsperJeE7eLFLoXVyOcvzd6zqboBKwVpnxLJZtbbYyT9lB16W+Z2fQ4GdY68uhZce
	 uC1ELv6AvjtiGZZVXxmbj/VW+ZJYVMu6T8hVVNLBhnStV+VS0XbXihMu3stfups6GX9G0
	 p336vxqcdJFQcIRsXQK12Oe8y6rpR3X92zpeWhMs5FDygXfztb5JA5OnH+QkANwlL0z8P
	 xs+eVsSKgqGCk3UuB6UmVAGeYvfKPzwDHZtYCMnL5M8iZeaZNeanwtLQODQqWukvlcA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796671275;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=+KZatyN4yNtBqMz3DPCjlxHjikmzigwEehfmXiNR5ow=;
	b=SMK9mzhV+VH783dMo5sxViEt3F35uX7fH4wRy28+1DmoNO2Nl382buPA3TNPE15WSpLo
	 NbL1ynkAst2N6OUIGD5PTb3tiaec4IQFUgsG5pV/EbryZYvv/krhBBu+jI50a7aqwsYdZ
	 VDBkomP9J9CHdteyTWzpWgF4H1i9udn7HxIS4wrcHRs86YO2AxSPDfqVj9MxJf5ihnXva
	 HtXCYkgZm1cwfp/4aUsF5258qgQymxJVl0/Oe5u0/uMi8R2cUi8eJzjty0TrZaSpu0oQg
	 NyY/3BrEECtBJad3Iwj4B4JsdSaXIzg/DFfBUXeFd8a4VRULXaThO+iNJoF5DWcPhqg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=g7AO7KId;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.181
Received: from mail-qt1-f181.google.com (mail-qt1-f181.google.com [209.85.160.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74D72606A32F
	for <bpf@vger.kernel.org>; Mon,  7 Dec 2026 19:21:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74D72606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=g7AO7KId
Received: by mail-qt1-f181.google.com with SMTP id d75a77b69052e-55df91cf1e0so34791cf.0
        for <bpf@vger.kernel.org>; Mon, 07 Dec 2026 11:21:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796671274; cv=none;
        d=google.com; s=arc-20260327;
        b=oiJNZxgEFbJnc4nojtArIGQa6kOmjuXkUoHIIXRjYRH43bkF3DZ8nqFyEqsrvDs1O8
         wphwx0g0p2jFu6lrYmF8ePNbUEsVH0rUTMxgnSHd/P8phNAk5M+rfwU8pXwGJnaFSglM
         wy0s2sXLncacYhLxqO+rc4FwNUlK7DGFTUUsPKKO6ODhBUPRBmZvrda/66cKcRosmXLl
         VD8Hsdx0oYzc/j/pplYvd6LTEn8733nvzmKW2qHweC5eHEHk2papQV/t4kejTBT9+s8k
         ijsHoG06MEFb0SmGyGu5bJzEE/Ec7kCchFNEo2QPNhtOogZkt3A1BW3mOrSMaWeP5hMt
         +5+w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=+KZatyN4yNtBqMz3DPCjlxHjikmzigwEehfmXiNR5ow=;
        fh=+DUzhC98ldfxoYXzNBGfzn3Xb8QiZLEpIJmyJJFXilQ=;
        b=mssRsNLxLnpD3/D2tgIq5mb6F0fcTVqpFsGbdN2ufgi8nkg/Ik/t/hn7+Mr2sF41hB
         2jXoxGhfRQhwlviMceXI984ipWLGIrRXZLz43fSMcQrsYAFQP2Yy2yAvzir9YQN1IN1z
         mLfkhBtyzn8ep3YStHF4Nfahj9PKpQVqXGZtwqZudK2kZMzX9TeqcSYVyMOxq8oZBlV0
         IRna00LD/68ilVgGBwqY5nE1E4/rTGB0j9FkESOrIB4gbYZ/syECgpbqQMfSjJljL0ib
         WZ1sIStxYJFVTUl/0sh0AKPpOgGVL8oinh0jz3rT7FXF6QCTgMQJoGRLO4PQEjGQdUvy
         z+nA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796671274; x=1797276074; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+KZatyN4yNtBqMz3DPCjlxHjikmzigwEehfmXiNR5ow=;
        b=g7AO7KIdgg9r7wnhEDcZZ1UBct4LNP7hKH8l5ek0XM9/TbE5htbcrRLy/I5P+2yAlL
         pXQi6+zfux2m7y9WZz1SVejMUVZqvaF+anP4taqrjXI3d0oWjCh8p7zolH3/1Ji1axyx
         LrKE419tAKs+T8aQccg435cUwQoSTXwwJ4+Y+7nD2a8ScBMJyUTi9wM7x4TH7gwfJDEm
         0wQVPRpi4oZPfVLrZQo1N3G8wnjyixzsQjNuRr3uEc87AsihBu8LTfi1rDO2NDJ3vQX8
         HGk7cYb7CiMYIpDPjrwl+r+Y+tmjLjZ/I3/d/ThnfT0F1hLTN3thtJO2nCWbRgjcO2li
         Hfgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796671274; x=1797276074;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=+KZatyN4yNtBqMz3DPCjlxHjikmzigwEehfmXiNR5ow=;
        b=ikAuhGSgQ3TFZX67LhwBy4ekA5dbYK0zQaUqLeEH9UUfzBHc+AeRt87pkSPjlaZ7uT
         enY4YONiGdp1kPFeVLyO4+v35DkrhxjfD0wazdZgetlRUS32T1NhisShDtgYTnq4QGBK
         6O3n6npMtqXa3fSYNvqVHdXFr5eCcD0cdoEzjnaTLiSM+IBFoZoLEpHy6PGtKCROohiU
         0AVZXf1miARK0AsNjcsojklO7RQFsqX57XtwNpk4776GdlbQXPJzWgS6onfE8+BOoZxd
         Hxvjn82TNsREnDnEHSKI9EjjbUSr6cUEXSEfdbqusJcIgAR/VtJ2kzaR1UIER1sIMyZN
         25iw==
X-Forwarded-Encrypted: i=1; AL+hErEldt2s0obitBWJJ++iAMe4uEapwermqXnmnJ0SVLIsYgGaipwgOqWsBizf7ocuu8F80Xg=@vger.kernel.org
X-Gm-Message-State: APuU4Z+aibj5yRl1oztmk2MSaDrSjlzpiLhobo1loNgoocKD0DBrO3Tl
	5qv6xULrFRKpVq+2d91fOXSOtGSi6aTnvV33Y6B+WYL6fsY/Wtinlyw5au6EfRDg1vYNLhgT5Ky
	3abN46sNzE6IAArLbhfqX6DJN3gYbTAnbLlw1iGe/
X-Gm-Gg: AZFdTZfwQ+jaC2PD/yND7FzrS2Rd+sMDZJuDvdJaSg2Bgy153j6Scwns1YRuyY31jZZ
	9L6yEyavohBJjZKDFt6877AZv/Cn/Ln1OTa9+gBPmtd/xgSI5eKQKrQSzHE6LDauvxhsB+4Qi8o
	sw4RwWKQZ13nILQIBGGJqIW9ipVDzMF++lI50uYFmqSUq03JF2gTGEypZJah5aiXieYKbgyJBfh
	u9ClBsDEaBC6GtvNi6OUzNfBFIQ7sUyNIWaP80JoBKXZd1rXpj+F7GM/ITXWVphSHn7WhTqEhxZ
	Cec14kaWtWty9pMpg4Oj4cIefFXTZrphVpxATdOjb7bynN7opInYMgdB5Wh1x2R0CEPimUVBzdr
	U2jrIhUh4sgNd9WIz3qsQUk6lBEXDQKegexPISkb5t1Vo7vWL1iHRYy8EDEJv3vKu9Mk=
X-Received: by 2002:a05:622a:191b:b0:55b:d494:187f with SMTP id
 d75a77b69052e-55e6847295amr908901cf.5.1796671273721; Mon, 07 Dec 2026
 11:21:13 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261125061523.1540234-1-irogers@google.com> <20261202133835.GJ2883950@noisy.programming.kicks-ass.net>
In-Reply-To: <20261202133835.GJ2883950@noisy.programming.kicks-ass.net>
From: Ian Rogers <irogers@google.com>
Date: Mon, 7 Dec 2026 11:21:02 -0800
X-Gm-Features: Aa3M54qdfq3-mpCDCMAzaTXzMznYtZWpAMsizzE1eIwL9kUTqFNrbbwponGaphQ
Message-ID: <CAP-5=fVW6A-UGYWTUH_DMfHrxs4M_iXXkJnwLuKVDyw6iT9pAA@mail.gmail.com>
Subject: Re: [RFC PATCH v2 00/30] unwind: Minimal DWARF CFI unwinding for user
 and kernel space
To: Peter Zijlstra <peterz@infradead.org>
Cc: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	linux-arch@vger.kernel.org, jpoimboe@kernel.org, rostedt@goodmis.org, 
	mingo@redhat.com, tglx@kernel.org, bp@alien8.de, dave.hansen@linux.intel.com, 
	x86@kernel.org, catalin.marinas@arm.com, will@kernel.org, 
	mark.rutland@arm.com, linux-arm-kernel@lists.infradead.org, pjw@kernel.org, 
	palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, 
	linux-riscv@lists.infradead.org, acme@kernel.org, namhyung@kernel.org, 
	linux-perf-users@vger.kernel.org, mhiramat@kernel.org, ast@kernel.org, 
	daniel@iogearbox.net, andrii@kernel.org, bpf@vger.kernel.org, 
	nathan@kernel.org, llvm@lists.linux.dev, nsc@kernel.org, 
	linux-kbuild@vger.kernel.org, ojeda@kernel.org, 
	rust-for-linux@vger.kernel.org, ardb@kernel.org, linux-efi@vger.kernel.org, 
	maz@kernel.org, oupton@kernel.org, kvmarm@lists.linux.dev, shuah@kernel.org, 
	linux-kselftest@vger.kernel.org, indu.bhagat@oracle.com, jremus@linux.ibm.com, 
	wnliu@google.com, dylanbhatch@google.com
Content-Type: text/plain; charset="UTF-8"

On Wed, Dec 2, 2026 at 5:38 AM Peter Zijlstra <peterz@infradead.org> wrote:
>
> On Tue, Nov 24, 2026 at 10:14:53PM -0800, Ian Rogers wrote:
> >  - x86-64 (arch/x86/kernel/unwind_dwarf.c & stacktrace.c): Unwinds
> >    vmlinux and RCU module .eh_frame tables, recovers CFA-keyed
> >    ftrace_graph and rethook return addresses, sets state->error on any
> >    missing or invalid FDE, and rejects stacks containing in-kernel
> >    pt_regs boundaries in arch_stack_walk_reliable() (matching
> >    CONFIG_FRAME_POINTER because inline asm such as pushf; pop adjusts
> >    %rsp without .cfi_adjust_cfa_offset across preemption).
>
> I'm thinking we very much to not want .eh_frame unwinding for kernel
> space on x86_64. There is no interest in adding .cfi annotations to the
> asm files and even less interest in chasing toolchain bugs in this area.
>
> ORC works and is fully under our own control.

Hi Peter,

Thanks for the feedback. Minified .eh_frame does produce smaller unwind
tables than ORC in my measurements, so I think optional kernel-space
CFI is still worth revisiting once the toolchain issues are addressed,
but I understand the reluctance to touch x86 assembly files or chase
toolchain bugs right now.

To avoid blocking the user-space work on x86 kernel unwinding, I am
restructuring RFC v3 into smaller, focused series:

1. RFC v3 (8 patches): User-space deferred unwinding (unwind_user /
   PERF_RECORD_CALLCHAIN_DEFERRED) only -- the core Minimal DWARF CFI
   interpreter, KUnit tests, generic unwind_user CFI support, x86/arm64/
   riscv unwind_user hooks, and the perf_events kselftest. All kernel
   unwinders, x86 .cfi_* assembly annotations, kbuild changes, and the
   build-time minifier are deferred out of this series.

2. Companion RFC (9 patches): The optional standalone libLLVM static
   verifier under tools/unwind/, renamed from verify_cfi to
   verify_unwind and extended with standalone x86-64 ORC verification so
   it can verify stock CONFIG_UNWINDER_ORC=y vmlinux binaries directly
   without .eh_frame, as well as user-space ELF .eh_frame tables. Your
   point about toolchain bugs is well taken -- verify_unwind has already
   caught real CFI bugs in LLD 21 (--eh-frame-hdr unsigned sorting),
   Clang 21 (AArch64 post-RA prologue CFI scheduling), and GCC 15.2
   (AArch64 epilogue CFI scheduling), so having an optional static
   verifier helps surface and fix toolchain/assembly issues for both
   user-space CFI and ORC before revisiting optional kernel-space CFI
   support down the road.

Sending out RFC v3 for unwind_user shortly.

Thanks,
Ian
