Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796992501;
	b=ryDvlCfGJzCtt9MK6wKMZy5pwqviy2skm8L/+lakmUaASH1Rvhu+3MeT1xFrkN7/o7fK
	 nD8P1dlgApitRINittsASnmApW0zjGUvb4OP9uAFGhuglo9NS9LHqXP/FD2NGs4WWd4AR
	 Dq80cGvdLLI20AyS1/qhfigPthdlRO9o/yV++nmP6xZtna5CdHfDKQfxSLmptAvwuX5mn
	 Fi0PjEY4aR7qc9LHu6MtmTUmN9FFX4kwv0BP2eP0ui50zI0DH2urTdP14dvr5rH5VeO44
	 Q+P/E02YZ7Y3npQjJD9lKK7CGzDEClQqYS08s0jZPn9+EnnmzFlkzZIDTn/XZkJ4I4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796992501;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=En0ED2xKMcTizVSFjGckHeCzCOTweaLiMUs1MZJfxSo=;
	b=JjGcLXnlggvZa1/k5WH0W0ElnIokdxZ/3ascM8X09TGnN+haeyFLDf4M3hvyD1ihWHPn
	 3lnI0ob+g4e14xrBTVqW2XOTTPTYlIvMMVrbNMLajiDvoSXJI3HGWib/8rGaMJMNTkUX3
	 mxJYjLZR13xkJmwnlbsLWu2dKpEgEBfykAGrBLbqka+q/w8RAQk2WmqcpafUBbfLzn3Hq
	 4ZsFdGppnGEl1H+9KG6aQ2c4Iuo3fcTmdLWJv9Gr7EPDNuPJgfeRzbaYxCr7f+IlYj/VZ
	 B9TiqVEnkI9Z7m0waCHKdU4NEDn1O8I65Ob18Y2ndoxuUgoHXnpWGnEoarrpwtlZFVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=blackwall.org;
	spf=none smtp.mailfrom=blackwall.org;
	dkim=pass header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=Pksi7vkj;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B2C7606A31A
	for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 12:35:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B2C7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=blackwall.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=blackwall.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=Pksi7vkj
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4a2000d5fb1so4817665e9.1
        for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 04:35:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blackwall.org; s=google; t=1796992499; x=1797597299; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=En0ED2xKMcTizVSFjGckHeCzCOTweaLiMUs1MZJfxSo=;
        b=Pksi7vkjLMXJnH9YY47NVzwLgdKaIeN0E1mph6zqwWLyKh9HcqzeeNzDRW7XrlJyvh
         6LPHZLTGHqSx6R3Qbd2BMxAeXuRW8do3vXY1Zk6xZ5Rb+Dcxhp+yXWPP+8R6vDL3RkA1
         5h7AQtb8hZSTtudMRI7XVOYeT1yGfg/dFRc0RF9CcjkzEasBUboRnMqD9SXF9JhPKd5c
         13kp6agAZ2V/str/39lwaSojt8jZ9F7L9pypx8FlsnyZDoedNz5eeFEC/jI/iQFegOYa
         6ZbpQKlzzBzT2Wl47PDUlIBbY+yHYoPRMSfUuA/xrEUEuCWmj45xbkwaaVmY/JjmWHOu
         W66g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796992499; x=1797597299;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=En0ED2xKMcTizVSFjGckHeCzCOTweaLiMUs1MZJfxSo=;
        b=fGtSgXNfssWNoigxH0EGGIEaf47WMr1g9A0ig8qEHScyv28hl+Z1x92juV9utqRtZF
         y8xJLtB8G/h8LriihO6SYE58GLf1TvsBUIMX2GfsYE1bMveh8LfM2RITOFF66662737y
         R+lsr+rjV2Mj48Fk6RRFA8QEsssbW63kM7GXdgz76oAPap0Qv+tIcrHbDc/hiB4pVD/N
         SStrVwqipl12DyRn2A7LaQK8TjcHimg1jhRLsyLKZH35IDqzuNUzK1nnPTu4Quq9+ZUT
         R2Ukh8RCXrIftuK426cIrqncEcY4SNfKynhWlGgCNgnmIMi9rhXfSZQ/R8iwZ7cxuNgD
         8d/A==
X-Gm-Message-State: APuU4Z8300lg2uKddwgifyH9zXIL50Yad5SUCtlbkj/ihre4iM5hFT5G
	qFmyv8Gu7c9wKS3GfitgtXZBNOg66zPelquuNssFd0jntnWBfXHSCBbQ0lIsMRaHNE2QOYZyly9
	4kD2xDw4=
X-Gm-Gg: AZFdTZftiSaw0WqZpF9P0DNvWIZvpy4HROvJGzcdZopVh+hEx6AHvqw3CL875Xwhuul
	usBUcFL95fsx83NKA7ay0bzdOrrsL4/gDzktQELgXW1SWT3WNoEw3zNOjoGhBX1oGKadsIG92j5
	6yC201iF0gIgCXDMvukbIptb4NeAz57jOe1Db/fdk4hvagQV+MDihfRIllTTi3fLv3DhBK0AQ1R
	UuaxWyTFZ1xxeUUKpQ1QnKmqOsDOf0HDbK7gvaROzC6b3wmQ/HAT0LZu77TRhkSSPThfbUHUsyQ
	b6/+AnMnJKyPkilXLGHKJMgDc7pZw08eTt/izypyqMXKrMsikYwwngpb16BmEQ/CXo1DcQa09M/
	vblTFjznWOkwp4/oslp9kOcTlEWH0u1ioRFbTqNTQlp6zszKtVJfit1cYU/XKxJujhU4z19+j6C
	70000vE4Q//rj/pWeC7X09yYFmlZYohuk6QFbEPlW/sKbt6hwRCaq4bpzCY1jEpvywRRw9hi70k
	smUzR2H1Vxt3BMOQdGj6N8YCIstVzwPDcND/pmjej589e3sxr8x80FmjS8Yu+LpuDsE+kHKCXmZ
	/xJ1BvQiBLJUoHofMKUFWJVjXdtjDcVks+Vh7afXoNEWTfUzi3pOTpd8lA28ysf3kdWUaCi9
X-Received: by 2002:a05:600c:e557:20b0:4bb:fb24:c508 with SMTP id 5b1f17b1804b1-4bc279f8be6mr29845195e9.11.1796992498564;
        Fri, 11 Dec 2026 04:34:58 -0800 (PST)
Received: from localhost (78-154-14-127.ip.btc-net.bg. [78.154.14.127])
        by smtp.gmail.com with UTF8SMTPSA id 5b1f17b1804b1-4bc2a3f92aasm48998725e9.2.2026.12.11.04.34.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 04:34:58 -0800 (PST)
From: Nikolay Aleksandrov <razor@blackwall.org>
To: bpf@vger.kernel.org
Cc: Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Jakub Kicinski <kuba@kernel.org>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	Stanislav Fomichev <sdf@fomichev.me>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Mykola Lysenko <mykolal@meta.com>,
	Willem de Bruijn <willemb@google.com>,
	Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org,
	Nikolay Aleksandrov <razor@blackwall.org>
Subject: [PATCH bpf-next 00/15] bpf, xdp: multi-program XDP attachment
Date: Fri, 11 Dec 2026 14:30:29 +0200
Message-ID: <20261211123044.4037985-1-razor@blackwall.org>
X-Mailer: git-send-email 2.47.3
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

Hi,
This series lets several BPF programs share the XDP hook of a network
device. Each program is attached with its own bpf_link through the new
BPF_XDP_INGRESS attach type, programs are ordered and queried with the
bpf_mprog API that tcx and netkit already use, and a program returns
the new XDP_NEXT verdict to hand the packet to the next one. The
existing netlink and BPF_XDP link interfaces keep working unchanged,
and their program runs after the links.

Why
===

A device accepts a single XDP program per mode, yet XDP is used by many
independent applications: load balancers, DDoS mitigation, firewalls,
CNIs and observability agents. On the same host they have no safe way
to share a device. With netlink the last writer silently replaces the
others; with a BPF_XDP link the first owner locks everybody else out.
The only workaround today is the libxdp dispatcher, which chains
programs with freplace. It works only if every application uses libxdp
and its pinned state, needs freplace support, and nothing in the kernel
stops a non-libxdp user from replacing the dispatcher.

tc could already run several programs but had the same ownership problem,
and solved it with links on top of bpf_mprog in tcx. XDP is the remaining
networking hook without kernel-arbitrated multi user support and this
series closes that gap with the same model so applications get ownership,
ordering and introspection from the kernel instead of from a userspace
convention.

Design
======

1. Links only, one attach type, the mode in link_create.
   Links give each application ownership of its attachment and detach
   automatically when the owner goes away, as with tcx and netkit. A
   single BPF_XDP_INGRESS attach type is used because attach types are
   scarce (BPF tokens track them in a 64-bit mask), and XDP already
   names its modes with XDP_FLAGS_SKB_MODE and XDP_FLAGS_DRV_MODE.

2. bpf_mprog for ordering, revisions and queries.
   BPF_F_BEFORE/BPF_F_AFTER placement, expected_revision and
   BPF_PROG_QUERY behave exactly as for tcx and netkit, and libbpf and
   bpftool reuse their mprog support. Reusing bpf_mprog keeps the XDP
   specific part small: the wrapper, the legacy slot and XDP_NEXT
   (items 3-5).

3. A wrapper program installed through XDP_SETUP_PROG.
   Drivers see one ordinary XDP program, so no driver changes are
   needed, stacked devices such as bonds propagate it unchanged, and
   driver reference counting stays the same. The chain state is
   allocated together with the wrapper because a driver may hold the
   wrapper after the device is unregistered.

4. The legacy program keeps a dedicated slot and runs last.
   Netlink and BPF_XDP link users need no opt-in and keep their verdict
   semantics. A device with only a legacy program does not use the
   wrapper, so its fast path is untouched.

5. A new XDP_NEXT verdict.
   Every existing verdict, XDP_PASS included, is terminal, so passing a
   packet on needs its own verdict, mirroring TCX_NEXT. XDP_NEXT from
   the last link means XDP_PASS, and a redirect left pending by a
   program that returned XDP_NEXT is discarded.

6. An RCU-published, double-buffered snapshot of the members.
   The fast path reads one pointer and walks a flat array with no
   locking or allocation. Updates run under RTNL and the device instance
   lock, like the existing XDP control path.

7. A JIT-generated direct-call image, built in kernel/bpf/mprog.c.
   Calling every member indirectly costs a retpoline or an IBT/FineIBT
   check per program. The image calls the members directly and stops
   at the first verdict other than "next". Members are called with a
   resolved BPF_CALL, as for helpers, which the JIT turns into a direct
   call. It is gated per architecture by bpf_jit_supports_prog_calls(),
   shows up in kallsyms as bpf_mprog, and is generic so tcx and netkit
   can use it later. The wrapper falls back to a C loop while BPF
   statistics are enabled, since those are accounted per program, or when
   no image can be built.

   Only x86-64 is enabled. The resolved call encodes the member as an
   s32 offset from __bpf_call_base, which always fits on x86-64, where
   kernel text and BPF JIT images share the top 2 GB. arm64 allocates
   BPF JIT images anywhere in vmalloc, so the offset usually does not
   fit and the wrapper would run the C loop. arm64 needs a
   kernel-internal call form that names the member instead of encoding
   its address, and since it has no retpolines the gain has to be
   measured on arm64 hardware first.

8. Fragment support is fixed per native chain.
   Drivers size their buffers from the installed program, so the first
   native link fixes fragment support until the last attachment is
   removed. Generic mode chains always see linear packets.

9. One query view of the execution order.
   BPF_PROG_QUERY returns the links in order followed by the legacy
   program, flagged with BPF_XDP_LEGACY_PROG.

10. Kernel-internal programs stay invisible.
    The wrapper and the images never get a program ID and emit no
    unload audit records or perf events.

11. Introspection and tracing.
    bpftool net show lists each chain in execution order and bpftool
    link show reports the attach type and mode of every XDP link.
    rtnetlink reports a mode with multi links as attached, but only
    reports a program ID for the legacy program. XDP tracepoints and
    invalid-action warnings raised by drivers name the program the
    driver ran, the wrapper, so they carry no program ID. fexit on a
    member program sees its verdict whether the member is called from
    the C loop or the image, and BPF_PROG_QUERY gives tools the member
    list. A tracepoint that reports the member which ended the chain,
    behind a static key so the fast path is unchanged while it is off,
    could be added as follow-up work.

Performance
===========

Dispatch cost per packet, measured in a VM on an AMD Ryzen 9 3950X
(Zen 2, retpolines) by running the installed generic XDP program in a
loop on a prepared xdp_buff; members do a bounds check and an ethertype
compare and return XDP_NEXT. Median of three runs:

  programs   C loop   direct-call image
         1   17.7 ns             9.6 ns
         2   30.0 ns            13.4 ns
         4   65.2 ns            21.3 ns
         6   95.1 ns            30.3 ns

A single legacy program without the wrapper costs 3.3 ns, unchanged by
this series. A quick prototype that uses the same image for tcx and
netkit, with the skb data pointer refresh between programs emitted
inline, cuts their dispatch cost by roughly 40-50% with four to six
programs. CPUs with eIBRS and no retpolines will see smaller, but
still per program, savings.

Series layout
=============

Patches 1-2 split XDP program validation from installation and track
whether a mode is active through the installed program, so the core can
install a wrapper while the legacy program stays in its slot.

Patches 3-5 add the generic pieces: no unload events for programs
without an ID, the JIT capability hook and the direct-call image
generator.

Patch 6 declares the existing XDP attach helpers in net/core/dev.h.
Patch 7 adds XDP multi links, mutually exclusive with a legacy program,
and patch 8 runs the legacy program after them. Patch 9 factors out
the per-member mprog query writes for patch 10, the query, and patch 11
adds the link info. Patches 12-13 add libbpf and bpftool support,
patch 14 the selftests and patch 15 the documentation.

Testing
=======

The new xdp_multi selftest covers ordering, verdicts, the legacy slot,
redirects, fragments and device unregister in generic and native mode.
The existing xdp, tc_links, tc_opts and tc_netkit selftests pass on a
kernel with lockdep, KASAN and kmemleak, and netdevsim was used to
exercise drivers that reject program removal and the ethtool
header-data-split interaction. Builds were checked with and without
CONFIG_BPF_JIT.

Using the direct-call image for tcx and netkit, and enabling it on
arm64, is left to a follow-up series. Offload mode is not supported.

Thanks,
 Nik

Nikolay Aleksandrov (15):
  net: separate XDP program validation from installation
  net: track XDP activity through the installed program
  bpf: skip unload events for programs that were never published
  bpf: let JITs report support for direct program calls
  bpf: generate direct-call images for mprog chains
  net: declare the XDP attach helpers in dev.h
  net: support XDP multi links
  net: run the legacy XDP program after multi links
  bpf: factor out per-member mprog query writes
  bpf: query XDP multi attachments
  bpf: report XDP link attach type and mode
  libbpf: support XDP multi links
  bpftool: show XDP multi attachments
  selftests/bpf: test XDP multi attachments
  Documentation: bpf: describe XDP multi attachment

 Documentation/bpf/index.rst                   |   1 +
 Documentation/bpf/xdp-multi.rst               | 103 ++++
 MAINTAINERS                                   |   1 +
 arch/x86/net/bpf_jit_comp.c                   |   5 +
 include/linux/bpf_mprog.h                     |  26 +
 include/linux/filter.h                        |   2 +
 include/linux/netdevice.h                     |   5 +
 include/trace/events/xdp.h                    |   3 +-
 include/uapi/linux/bpf.h                      |  24 +-
 kernel/bpf/core.c                             |   5 +
 kernel/bpf/mprog.c                            | 141 ++++-
 kernel/bpf/syscall.c                          |  14 +-
 net/core/Makefile                             |   2 +-
 net/core/dev.c                                | 214 +++++---
 net/core/dev.h                                |  12 +
 net/core/filter.c                             |  12 +
 net/core/rtnetlink.c                          |  35 +-
 net/core/xdp_mprog.c                          | 482 ++++++++++++++++++
 net/core/xdp_mprog.h                          |  86 ++++
 .../bpftool/Documentation/bpftool-link.rst    |   5 +
 .../bpf/bpftool/Documentation/bpftool-net.rst |  18 +-
 tools/bpf/bpftool/link.c                      |  34 +-
 tools/bpf/bpftool/net.c                       |  30 +-
 tools/bpf/bpftool/netlink_dumper.c            |   3 +-
 tools/include/uapi/linux/bpf.h                |  24 +-
 tools/lib/bpf/bpf.c                           |  17 +
 tools/lib/bpf/bpf.h                           |   6 +
 tools/lib/bpf/libbpf.c                        |  57 ++-
 tools/lib/bpf/libbpf.h                        |  15 +
 tools/lib/bpf/libbpf.map                      |   1 +
 .../selftests/bpf/prog_tests/xdp_multi.c      | 473 +++++++++++++++++
 .../selftests/bpf/progs/test_xdp_multi.c      | 113 ++++
 32 files changed, 1834 insertions(+), 135 deletions(-)
 create mode 100644 Documentation/bpf/xdp-multi.rst
 create mode 100644 net/core/xdp_mprog.c
 create mode 100644 net/core/xdp_mprog.h
 create mode 100644 tools/testing/selftests/bpf/prog_tests/xdp_multi.c
 create mode 100644 tools/testing/selftests/bpf/progs/test_xdp_multi.c

-- 
2.47.3

