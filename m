Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796089965;
	b=PhQghRySKU+b03K6EoieQtadH9BU0PsPS0/FuwcPInj/la/tH1trrrqqe4O1MxZBTSlE
	 Hpa5em2rFzbi1MI9txCBN1rhuu+mkJXVc2eIDB8BHHThF+oFM92kCLhBejr94THHBFRUV
	 ZzYANaxAnl2Zc23rLCR8AhR0ZoPrSDO2gw9ujfKY6JdOBFKNQZerHGNMTcN+xGeLGdTJl
	 tFy0Qie30EXYCMRuQv5RGXTt+X/Z4zk/pKnYqktQELZFeXnX9mP8f1vJAjMVUW1Uz+oLm
	 LzkeOqhdt3qjSHPXDDTEt6rC0bV34tu6QwbTHewVV3duFWvzspjoXPF3akKx+ddOQzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796089965;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=iC1RNAsTi86xRlCA/iV6XGBcki5hyqoMB82WvI4AHpo=;
	b=sx1vtvCRD6f8r3oxXxDsIMvVVj1cE3ARsVqS/0M+nCVApsMnTMNC/405+ps+vqH1FEir
	 k87Srr4BatRQYz7LgDKQCBuO0nJ4q49oNgYU4BwZgnZ52nNb4odHwAaWAaBvkZ3ISQFXp
	 ppxvPr4sWZOizKrq9MqEJYT7OFZy1JT8GJ8nxIZjdrSA/pT8AqQ/V5YSdWW2yFMD66Sul
	 M4ISqpxBt3RZ4N8Qz2yKBVZ25fLeSvttyuF3A24fN9EvA5eRxb7510lrc41TgwNuCXFBE
	 VN/N4Y2oy7oh3Up9o7u7jC0ysSsb1REJMVlXTE5o1UiQrdh+uSFL5yI/eXqITsrZcjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v5VJUags;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 176BF606A320
	for <bpf@vger.kernel.org>; Tue,  1 Dec 2026 01:52:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 176BF606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v5VJUags
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4a3517554f7so100883555e9.2
        for <bpf@vger.kernel.org>; Mon, 30 Nov 2026 17:52:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796089963; x=1796694763; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=iC1RNAsTi86xRlCA/iV6XGBcki5hyqoMB82WvI4AHpo=;
        b=v5VJUagsZZc2quy0/BHfCTzPJ1wgY3vYzQwGPDYx2AowszgTxt4wRhrxocEAOzKpMZ
         O6hYk3sb+USNSPp1Z6Yw6AUprBNxOrkoiClDobC8aVeYVX7WR2UwhFbJg17knJAI3Sn5
         T4heuwlwmIKEa+HjWbagheGHe3CbuEYr4QeWtu6FRsOE24BJQG3Sq05vngtfwKH+Q+Tq
         F/KmPYZRYzeweEJ9ORO6UG5xCpM9MbhfKVtm1rHBtLT882mnmk1zzZlo48XKcNEecyCJ
         l8WrvhnIyZ92yMsczKjZF5oHUW8+KylwTPwzJTrDbgywDV2vwYXrwAaHJIlXpKf/jiSy
         qHnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796089963; x=1796694763;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iC1RNAsTi86xRlCA/iV6XGBcki5hyqoMB82WvI4AHpo=;
        b=yrVgJTGwZqB4FSdXs/HF8B5/bCFRas4Z9FiNcguv788vOJjH3Mgwa8nGATpG/KbJB9
         HhSaqPA/JEBrFKhbOXIRzgh4KIMu7wZE+F4qTnDylwBnWln3GNBsulqNd42KWeNE+VVk
         OE/KUPTYuTP0rXS1+TNk+Z2BPQbjM3foHuzpG/ft5OeulOPK1WyH4lFdgiN+0iAjyz3D
         RgBITudxHuUu4nOV8QJWEBmP+VDXzWV6sV9+53XOK7gjHHKqsHmMQyDgItaXCLAoeWDt
         B0V+RK1AtgKqTcXkXj6V6EfrjXqp4Npwz1/vkX6bApjcQs7Ahr3mUZcGPP9FHHjLKwxH
         2xwQ==
X-Forwarded-Encrypted: i=1; AL+hErFyXnNz+jMGnvVJeiEJR5+Jg/qRbe/ezdobTn42sm3yeAvjeugm92d39qekxfSJN6FAr+c=@vger.kernel.org
X-Gm-Message-State: APuU4Z+nEmY27IqiS0tmuD3T284wpxQRWB1OAMl7hmq+OVk8Tlr9zQpd
	Iu0FdiVhuqixtvU5+o34BRVA+Kf7Fus6q33HJel5qRLEOQRReSCYOS4o
X-Gm-Gg: AZFdTZfCplL7BM5GX0E+VdcL4bM2fjpsRsjbJkLTysIPsEuZ/gwkPgk8znyBfE/pRUX
	7acxiWWFccVeG510kxAObTdE0FAZQ1amH1AUcBNnqVbBlS/Qt6v2Y1AzoemN1ryF/lOxBOnY0GJ
	jT9HHYMs3fsr9YI5O9Ic32oNOeM76jJa2iLiHdMM37qDQWwWXZ9JgtH8EAuho+bGKWMOTfPAMrH
	9D0kmNTm94ex/FFeNJgdoTB5oRZlnyfcEzmAVPcG8ofbWn/DgMHcuiibu3rdB7hZQKfjPUjjpp/
	BeZRKV7qT61KmlhOxUfNTEer7ji/fRwcto/6SJSuN9ickCGaE7B95bHbMHYHZQk9lz5m+A0Itzs
	hhjcIYS8IWc2VmKHZPSeeFx3DvHDZA4d9TBkmSHRR+uNBIHn5KH+HOErSImcWOVjg0RfzR+yJtZ
	SwBn/FyYBNOWhp/Qu8IIKCbASwai4A8EA06uYLJ8vX6jYrphPm6jzYCfsWifp3f6YAX2c//LdEr
	DbG93Sih6hT/sPVVkzMe3AHlCbLwksMMcOkgMM92cVOcAo6tc3fSecbs90HGiE1rH/YUo7662Hz
	s5YHaRnWBniqPrTFeKM3Bg5EEmiaQT5iIb25Bg==
X-Received: by 2002:a05:600c:a087:b0:4a2:5267:3cd4 with SMTP id 5b1f17b1804b1-4bb887c9fbamr742460255e9.3.1796089963155;
        Mon, 30 Nov 2026 17:52:43 -0800 (PST)
Received: from NULL.Home.net ([2001:8a0:7280:4000:12d:c3b9:cecc:8966])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884911e3sm1199037055e9.6.2026.11.30.17.52.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 17:52:42 -0800 (PST)
From: Eric Curtin <ericcurtin17@gmail.com>
To: linux-arm-kernel@lists.infradead.org
Cc: Eric Curtin <eric.curtin@docker.com>,
	Ryan Roberts <ryan.roberts@arm.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Anshuman Khandual <anshuman.khandual@arm.com>,
	Ard Biesheuvel <ardb@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	David Hildenbrand <david@redhat.com>,
	Greg Marsden <greg.marsden@oracle.com>,
	Ivan Ivanov <ivan.ivanov@suse.com>,
	Kalesh Singh <kaleshsingh@google.com>,
	Marc Zyngier <maz@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Matthias Brugger <mbrugger@suse.com>,
	Miroslav Benes <mbenes@suse.cz>,
	Will Deacon <will@kernel.org>,
	Vlastimil Babka <vbabka@suse.cz>,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Guo Ren <guoren@kernel.org>,
	linux-riscv@lists.infradead.org,
	bpf@vger.kernel.org,
	linux-csky@vger.kernel.org
Subject: [RFC PATCH v2 00/43] Boot-time page size selection for arm64 (core)
Date: Tue,  1 Dec 2026 01:51:32 +0000
Message-ID: <20261201015240.1017259-1-ericcurtin17@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Eric Curtin <eric.curtin@docker.com>

This is a continuation of Ryan Roberts's boot-time page size selection
series [1]. I have rebased it onto v7.4-rc5, folded in the feedback from
the v1 thread and Ryan's v2 work-in-progress branches [2], and split it
up as Ryan proposed. This posting is the core: the PAGE_SIZE_MIN/MAX
infrastructure, the mm and kernel changes it needs and the arm64
implementation. The conversions of individual subsystems and drivers
(fs, net, sound, drm, block, ...) follow as separate series to the
relevant maintainers; they only depend on patch 1. Ryan, I hope you are
happy for me to carry this forward; shout if you would rather post it
yourself.

arm64 supports 4K, 16K and 64K base pages, but the size is fixed at
compile time, so distributions that want several sizes ship several
kernels. With CONFIG_ARM64_BOOT_TIME_PAGE_SIZE=y the size is chosen at
boot with arm64.pagesize=4k|16k|64k (default set by
ARM64_BOOT_TIME_PAGE_SIZE_DEFAULT), and PAGE_SIZE, PAGE_SHIFT, PAGE_MASK
and the pgtable geometry macros become __ro_after_init variables. Where
a constant is unavoidable (static arrays, struct layouts, BUILD_BUG_ON(),
case labels) code uses PAGE_SIZE_MIN/PAGE_SIZE_MAX. For fixed page size
configurations these collapse to the old constants and the generated
code is meant to be unchanged.

Patches 1-13 are generic: the macros (patch 1), section alignment,
page_frag, the split pmd lock, THREAD_SIZE and a few core users. Patches
14-33 and 40 are the arm64 plumbing, 34-39, 41 and 42 are further core
conversions found while building, and patch 43 adds the Kconfig option
and documentation last, so every patch builds with fixed page sizes.

Changes since v1:
 - Rebased onto v7.4-rc5; picked up Ryan's v2-1-wip fixes and the review
   comments from the v1 thread.
 - Split into this core series plus per-subsystem series.
 - Fixed bugs found in an independent review of the whole series (KVM
   stage-2 mapping size on demotion, map_fdt() state, hibernate image
   buffers, module constructor ordering vs module_param, others).
 - Added -Werror=undef when the option is enabled. #if PAGE_SIZE ...
   otherwise silently evaluates the runtime variable as 0.
 - Added arm64.pagesize= documentation and a Kconfig default size.
 - Dropped patches that are already upstream.

Testing:
 - arm64 defconfig with the option enabled builds and boots to userspace
   with 4K, 16K and 64K, under QEMU/KVM on an NVIDIA GB10 (DGX Spark),
   and with 4K and 16K under QEMU/HVF on an Apple M1. A small userspace
   test (fork/COW, mremap, mincore, memfd, THP, tmpfs and ext4-on-loop
   I/O) passes at each size; the kernel log is checked for warnings.
 - allmodconfig with the option enabled (KASAN off) builds cleanly with
   all the per-subsystem conversions applied.
 - defconfig builds with fixed 4K, 16K and 64K pages are unchanged, and
   this series alone builds at all three.
 - Not done: mm selftests, LTP, KASAN or LPA2 runs, and no new
   performance numbers; Ryan's v1 numbers [1] still stand as a guide. Most
   driver conversions are compile-tested only.

Known limitations: 48-bit VA only, MMAP_RND_BITS, SECTION_SIZE_BITS and
ARCH_FORCE_MAX_ORDER are sized for the worst case (64K) and the image
carries the static buffers for the largest page size.

The full tree, including the subsystem conversions, is at:
  https://github.com/ericcurtin/linux/tree/boot-time-page-size-v2

Tool use: the rebase conflict resolution, most of the build-fix
conversions in the subsystem series, the review pass and the commit
message drafting were done with an LLM coding assistant (opencode with
Claude Sonnet), driven and tested as described above. Ryan's original
patches keep his authorship and sign-off; I have not hand-reviewed every
driver change, so please read them with that in mind.

[1] https://lore.kernel.org/all/20241014105514.3206191-1-ryan.roberts@arm.com/
[2] https://gitlab.arm.com/linux-arm/linux-rr, features/boot-time-page-size-v2-1-wip

Eric Curtin (9):
  mm: page_frag: Add _MIN/_MAX variants of PAGE_FRAG_CACHE_MAX_SIZE
  arm64: pi: Clear the FDT ptes on every remap in map_fdt()
  arm64: Convert remaining page-size switches to if/else
  vdso: Lay out the data pages in VDSO_PAGE_SIZE units
  mm: Use fixed sizes for shmem str_dup and swap cache PFN bits
  crash: Size the vmcoreinfo page array for the smallest page size
  arm64: Size kasan and pKVM stacktrace arrays for PAGE_SIZE_MAX
  exit: Use THREAD_SIZE_MAX for lowest_to_date
  tracing: Use PAGE_SIZE_MIN/MAX in the uprobe check and undefsyms page

Ryan Roberts (34):
  mm: Add macros ahead of supporting boot-time page size selection
  vmlinux.lds: Align page-aligned sections to PAGE_SIZE_MAX
  mm: page_frag: Use PAGE_SIZE_MIN/MAX limits in page_frag_cache
  mm: Avoid split pmd ptl if pmd level is run-time folded
  mm/vmstat: Use THREAD_SIZE_MAX for the KSTACK_* counters
  fork: Permit boot-time THREAD_SIZE determination
  cgroup: Use DEFINE_GLOBAL_PAGE_SIZE_VAR for the kernfs_ops tables
  bpf: Do not embed page-aligned members in struct bpf_ringbuf
  PM: hibernate: Do not size swap structures to exactly PAGE_SIZE
  perf/core: Handle a boot-time PAGE_SIZE in format attrs and mlock
  KVM: Check struct kvm_run against PAGE_SIZE_MIN
  crash: Check crash_notes size against PAGE_SIZE_MIN
  arm64: Make INIT_DIR_SIZE and INIT_IDMAP_DIR_SIZE usable from C
  arm64: pi: Pass the early pgtable allocation limit to map_range()
  arm64: Introduce macros required for boot-time page size selection
  arm64: Parameterise early pgtable size macros by page shift
  arm64: Add arm64.pagesize= command line override
  arm64: pi: Select the page size at runtime during early boot
  arm64: Test PAGE_SIZE instead of CONFIG_ARM64_*K_PAGES
  arm64: Align image sections to PAGE_SIZE_MAX
  arm64: Map the trampoline rodata at its aligned offset
  arm64: fixmap: Size slots and page tables for PAGE_SIZE_MIN
  arm64: Size and align the zero page and FDT ptes for PAGE_SIZE_MAX
  arm64: Convert KVM and hugetlb size switches to if/else
  arm64: mm: Make page size dependent BUILD_BUG_ON() checks runtime
  arm64: cpufeature: Add capabilities for the page size in use
  arm64: Look up the page size at runtime in assembly code
  arm64: Support runtime folding of the pmd level
  arm64: Support runtime folding in idmap_kpti_install_ng_mappings
  arm64: Patch TRAMP_VALIAS into instructions at boot
  arm64: Determine THREAD_SIZE at boot time
  mm/damon/lru_sort: Initialise the stub access pattern at boot
  mm/zsmalloc: Size static limits for the worst-case page size
  arm64: Enable boot-time page size selection

 .../admin-guide/kernel-parameters.txt         |  11 +
 Documentation/arch/arm64/booting.rst          |   4 +-
 Documentation/arch/arm64/memory.rst           |  21 ++
 arch/alpha/include/asm/page.h                 |   1 +
 arch/arc/include/asm/page.h                   |   1 +
 arch/arm/include/asm/page.h                   |   1 +
 arch/arm64/Kconfig                            |  54 ++++-
 arch/arm64/Makefile                           |   5 +
 arch/arm64/include/asm/assembler.h            |  78 ++++++-
 arch/arm64/include/asm/cpufeature.h           |  44 +++-
 arch/arm64/include/asm/efi.h                  |   2 +-
 arch/arm64/include/asm/fixmap.h               |  28 ++-
 arch/arm64/include/asm/hugetlb.h              |  15 +-
 arch/arm64/include/asm/kernel-pgtable.h       | 153 +++++++++----
 arch/arm64/include/asm/kvm_arm.h              |  23 +-
 arch/arm64/include/asm/kvm_hyp.h              |  11 +
 arch/arm64/include/asm/kvm_pgtable.h          |   6 +-
 arch/arm64/include/asm/linkage.h              |   2 +-
 arch/arm64/include/asm/memory.h               |  55 +++--
 arch/arm64/include/asm/page-def.h             |   9 +
 arch/arm64/include/asm/pgalloc.h              |  15 +-
 arch/arm64/include/asm/pgtable-geometry.h     |  46 ++++
 arch/arm64/include/asm/pgtable-hwdef.h        |  34 ++-
 arch/arm64/include/asm/pgtable-prot.h         |   2 +-
 arch/arm64/include/asm/pgtable.h              | 147 ++++++++----
 arch/arm64/include/asm/processor.h            |  10 +-
 arch/arm64/include/asm/sections.h             |   1 +
 arch/arm64/include/asm/smp.h                  |   1 +
 arch/arm64/include/asm/sparsemem.h            |  15 +-
 arch/arm64/include/asm/stacktrace/nvhe.h      |   2 +-
 arch/arm64/include/asm/sysreg.h               |  54 +++--
 arch/arm64/include/asm/tlb.h                  |   3 +
 arch/arm64/kernel/asm-offsets.c               |   2 +-
 arch/arm64/kernel/cpu_errata.c                |  53 +++++
 arch/arm64/kernel/cpufeature.c                |  68 ++++--
 arch/arm64/kernel/efi.c                       |   2 +-
 arch/arm64/kernel/entry.S                     |  48 +++-
 arch/arm64/kernel/head.S                      |  46 +++-
 arch/arm64/kernel/hibernate-asm.S             |   6 +-
 arch/arm64/kernel/image-vars.h                |  14 ++
 arch/arm64/kernel/image.h                     |   4 +
 arch/arm64/kernel/pi/idreg-override.c         |  50 +++-
 arch/arm64/kernel/pi/map_kernel.c             | 186 +++++++++++----
 arch/arm64/kernel/pi/map_range.c              | 214 ++++++++++++++++--
 arch/arm64/kernel/pi/pi.h                     |  68 +++++-
 arch/arm64/kernel/relocate_kernel.S           |  10 +-
 arch/arm64/kernel/vdso-wrap.S                 |   4 +-
 arch/arm64/kernel/vdso.c                      |   4 +-
 arch/arm64/kernel/vdso32-wrap.S               |   4 +-
 arch/arm64/kernel/vmlinux.lds.S               |  56 ++---
 arch/arm64/kvm/arm.c                          |  10 +
 arch/arm64/kvm/hyp/nvhe/Makefile              |   1 +
 arch/arm64/kvm/hyp/nvhe/host.S                |  12 +
 arch/arm64/kvm/hyp/nvhe/hyp.lds.S             |   4 +-
 arch/arm64/kvm/hyp/nvhe/mm.c                  |  30 ++-
 arch/arm64/kvm/hyp/nvhe/pgtable-geometry.c    |  16 ++
 arch/arm64/kvm/hyp/nvhe/stacktrace.c          |   3 +-
 arch/arm64/kvm/mmu.c                          |  31 +--
 arch/arm64/lib/copy_page.S                    |  59 +++--
 arch/arm64/lib/mte.S                          |  27 ++-
 arch/arm64/mm/Makefile                        |   1 +
 arch/arm64/mm/fault.c                         |  12 +-
 arch/arm64/mm/fixmap.c                        |  38 ++--
 arch/arm64/mm/hugetlbpage.c                   |  55 ++---
 arch/arm64/mm/init.c                          |  27 +--
 arch/arm64/mm/kasan_init.c                    |  25 +-
 arch/arm64/mm/mmu.c                           | 126 +++++++++--
 arch/arm64/mm/pgd.c                           |  12 +-
 arch/arm64/mm/pgtable-geometry.c              |  32 +++
 arch/arm64/mm/proc.S                          | 131 +++++++----
 arch/arm64/mm/ptdump.c                        |   6 +-
 arch/arm64/tools/cpucaps                      |   3 +
 arch/csky/include/asm/page.h                  |   3 +
 arch/hexagon/include/asm/page.h               |   2 +
 arch/loongarch/include/asm/page.h             |   2 +
 arch/m68k/include/asm/page.h                  |   1 +
 arch/microblaze/include/asm/page.h            |   1 +
 arch/mips/include/asm/page.h                  |   1 +
 arch/nios2/include/asm/page.h                 |   2 +
 arch/openrisc/include/asm/page.h              |   1 +
 arch/parisc/include/asm/page.h                |   1 +
 arch/powerpc/include/asm/page.h               |   2 +
 arch/riscv/include/asm/page.h                 |   1 +
 arch/s390/include/asm/page.h                  |   1 +
 arch/sh/include/asm/page.h                    |   1 +
 arch/sparc/include/asm/page.h                 |   3 +
 arch/um/include/asm/page.h                    |   2 +
 arch/x86/include/asm/page_types.h             |   2 +
 arch/xtensa/include/asm/page.h                |   1 +
 drivers/firmware/efi/libstub/arm64.c          |   3 +-
 drivers/irqchip/irq-gic-v3-its.c              |   2 +-
 include/asm-generic/pgtable-geometry.h        |  86 +++++++
 include/asm-generic/vmlinux.lds.h             |  44 ++--
 include/linux/linkage.h                       |   4 +-
 include/linux/mm.h                            |  17 +-
 include/linux/mm_types.h                      |   2 +-
 include/linux/mm_types_task.h                 |   4 +-
 include/linux/page_frag_cache.h               |   2 +-
 include/linux/percpu-defs.h                   |   4 +-
 include/linux/perf_event.h                    |   2 +-
 include/linux/pgtable.h                       |   2 +-
 include/linux/sched.h                         |   4 +-
 include/linux/thread_info.h                   |  10 +-
 include/linux/vm_event_item.h                 |  14 +-
 include/linux/vmcore_info.h                   |   1 +
 include/vdso/datapage.h                       |  10 +-
 include/vdso/page.h                           |   4 +
 init/main.c                                   |   7 +-
 kernel/bpf/core.c                             |  11 +-
 kernel/bpf/ringbuf.c                          |  67 +++---
 kernel/cgroup/cgroup.c                        |   8 +-
 kernel/crash_core.c                           |   4 +-
 kernel/events/core.c                          |   3 +-
 kernel/exit.c                                 |  16 +-
 kernel/fork.c                                 |  57 ++---
 kernel/module/main.c                          |   4 +-
 kernel/power/power.h                          |   3 +-
 kernel/power/snapshot.c                       |  10 +-
 kernel/power/swap.c                           | 129 +++++++++--
 kernel/trace/trace_uprobe.c                   |   2 +-
 kernel/trace/undefsyms_base.c                 |   3 +-
 lib/vdso/datastore.c                          |  34 +--
 lib/vdso/gettimeofday.c                       |   4 +-
 mm/Kconfig                                    |   8 +
 mm/damon/lru_sort.c                           |   4 +-
 mm/kasan/report.c                             |   3 +-
 mm/mm_init.c                                  |   2 +-
 mm/page_frag_cache.c                          |  17 +-
 mm/shmem.c                                    |   4 +-
 mm/swap.h                                     |   7 +-
 mm/vmstat.c                                   |  14 +-
 mm/zsmalloc.c                                 |  18 +-
 virt/kvm/kvm_main.c                           |   2 +-
 133 files changed, 2244 insertions(+), 793 deletions(-)
 create mode 100644 arch/arm64/include/asm/pgtable-geometry.h
 create mode 100644 arch/arm64/kvm/hyp/nvhe/pgtable-geometry.c
 create mode 100644 arch/arm64/mm/pgtable-geometry.c
 create mode 100644 include/asm-generic/pgtable-geometry.h


base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
