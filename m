Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797196423;
	b=fne6PMIbhs9f2+7Old+I+Qvd6A/1/Ytvbl+FmuQZRnAxqIS4bEalS5a2Jerp7xXSApbm
	 gyhR5WieHbjthChfcfJ+usZya8mO6t61wgCNvqX8ESY2vYBjAa9pEY3djfrLuWXT3+nZ7
	 gWzW/PXfibjNbXowXjajGACk91G792C/KUa3vpIqMhdTb3GoaK5GcSi19n4dFkT5rasYy
	 Z1723zca39QhoDpw8uD+Ssg6e7ftIuWeNft63/3ABVfx4AlalYtS5zDY07cc7wEgs90xb
	 2vfgdNN1SAp2g4IdSFKwotQL+zcCT0vI4CsjV9M0N2dQXvWmCUoIImxvAK5gVeb/hhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797196423;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=+2Ag6oZz5nIIqNCiK0oLZGZ+O7r5Kq39GQZHQ0RFfcM=;
	b=k64kN9Ri92JIZO3xHlUjAlawjQGp/5eVTakdsy+7VRrHL5hP+VU6ohEfkh3rRF5fFZRA
	 McySFc/B2xLPRCP2RKNnjukv2wQ9wxy8Rw1eE9EwMgNQPFN5LoplA9BIKHi1UpnEZW8V+
	 d83eF8X30yoZH7sUiDlYnhCmmhygpiQJeBL9PR0852a9yKthp719CoIRPVtN0O9S8HA+C
	 87O0IRBDiXT7yPbb+JtjZlTszb6kEvfYbon32Iy+fDu+E4o3fqCy6WQt0cWR4nSaKNyaq
	 V4Gkk/XYKf4tcxHYc/8QOREL7I0XoYtjoYcjhrblrp1M3Bk3wlT9NDLWgbgnnXgsCZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=blackwall.org;
	spf=none smtp.mailfrom=blackwall.org;
	dkim=pass header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=Acvw+03D;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 994C3606A31D
	for <bpf@vger.kernel.org>; Sun, 13 Dec 2026 21:13:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 994C3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=blackwall.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=blackwall.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=Acvw+03D
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bbcb9bccf6so15599945e9.1
        for <bpf@vger.kernel.org>; Sun, 13 Dec 2026 13:13:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blackwall.org; s=google; t=1797196421; x=1797801221; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+2Ag6oZz5nIIqNCiK0oLZGZ+O7r5Kq39GQZHQ0RFfcM=;
        b=Acvw+03DI2A3mZavtpe3vz5yqEdSmAbCv3T47HcdhV973HRMq5GLEqBVKjz5fVpR5r
         Dccvz8bb7BdZFMpZ8SoFPMMGqCVT4wwWJEdferiY4FsDdbpVJH05mWyO409vECXHtWgU
         kOB0V8tL7xVaG/rVQd2FWFFVWM0FfpX3bcRaaWHy+AiY+lgV0Rh7LORGjuk00Ptgm12K
         BXLDfm1Nf67OxK6jZcfozFP20xAlxRdTX9DUgi+JH2VGmcvAWkUvBZUTMDhOk3Bk4Cwc
         VSCV0YgllY2GA9fU3JdtAgNlHxor/0Qjt0/ENDhv8MSUpNwhAeMtNMW+hL8DHQfu32Mg
         Wm7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797196421; x=1797801221;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+2Ag6oZz5nIIqNCiK0oLZGZ+O7r5Kq39GQZHQ0RFfcM=;
        b=haHFgVbdRmUi1KJ6krGpoZ+chiIJZSLhsFDEmt09ogIVI2gQwMJFFo4V4Fh2n5CVz+
         2PJ7eBXLj4yzDBYCGgyvRKKFsw+Ro+nHq468TBkbBAhn+/jgavCdTqA/Or/PtGx7z12J
         wpNO7Yx4gdd+DeIEW7ry/bfztC3n0lCdVX830thMyg9sdENnvg3QP2WhUPT+Kh1klTR6
         iurWFRx2zy7f925XKm7iAwUkiw15S6vHoGqAQaQlMfBuU/MfIfXW4Vr7CkzTc9Efaxw4
         5PhyV7KopLrjRDeCkOQs3Hwu+lzSxB9LhXe00Q/e6gyWkvfkvSQlRDosH4ZrDlEnbpR/
         KVXw==
X-Gm-Message-State: APuU4Z9cAc8nY7Hbu806BB1rYnYgx17CPeMr4kyB92dwDxHoLBR+vMvG
	wFyw23sB2rWut00aaHzOjvnAXVk65hHhr2C5kgcUMWY8tYxpDwU1kqr/c/11nyMSSpi3irYUv6s
	mtW33FUA=
X-Gm-Gg: AZFdTZdos6TduHQsCAInGYE3VQTi1LaF7lDCUiY3Dwbbecn6hnOLciZ3QKQ0N+jFmrp
	iYcZ9QZskbbZCe95XWMdVPc5Uyaxu8FU8TAEDAd87iK/Gxx/F1KkFSdbPxTe5dqhHJKMixuszss
	0E0yuE+aLFo5HOfTU/xy3jj332RQ0DRP+2f3njvgQTqTGOU2EsulH69uVS3cBMM+VbxQ3b3FW3B
	7d9HVAX5ATJhSzDu3+0FhlhuNoOhgr/70B7xtUYeOAnl+FSK7/SPsMeEOnIVgdCTgir57wO8Z3n
	Qiwxi2ZBBExxsLSE4VQc12wG9Q2GxQX5G5rqQV6K1LZR+zVtKWKtp0RxK6xGpUGoE3x09dfXVaq
	yjiA6hI2S0IDxNlgATmCbr177UMNJuFP+FCnFAqgYw735AFRpgpMSOKGcGmVkIfFKCx3ndB9LRC
	g5sJvLEOZJlbmI+k3OjDgJy5zhh+Axou7/sd7tnPUIRnCxi3urx+k/hFSve4SG6Ihs+BF1ZZHzs
	Mh5QpDBOllbLQoWSoRjE1S55wka7KjLgNkNCK8RV8/HLqfBM6y8ZuDaL9DVetK1StJgwXdy7DOn
	3/Z+XcQyRapOQKeO9Ew3mqOUYgLoR8E2PhcSCjP3oFORz/Abhys6lDERLaCmROeqkZR88FsP
X-Received: by 2002:a05:600c:670e:b0:4a1:c27d:e1a8 with SMTP id 5b1f17b1804b1-4bc31c2b062mr107488585e9.10.1797196420491;
        Sun, 13 Dec 2026 13:13:40 -0800 (PST)
Received: from localhost (78-154-14-127.ip.btc-net.bg. [78.154.14.127])
        by smtp.gmail.com with UTF8SMTPSA id 5b1f17b1804b1-4bc2a4b80e4sm203079715e9.12.2026.12.13.13.13.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 13:13:40 -0800 (PST)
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
Subject: [PATCH bpf-next v2 00/12] bpf, xdp: multi-program XDP attachment
Date: Sun, 13 Dec 2026 23:13:22 +0200
Message-ID: <20261213211334.3483437-1-razor@blackwall.org>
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
bpf_mprog API that tcx and netkit already use and a program returns
the new XDP_NEXT verdict to hand the packet to the next one. The
existing netlink and BPF_XDP link interfaces keep working unchanged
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
   the last link means XDP_PASS, and bpf_redirect_map() accepts
   XDP_NEXT as its lookup failure action, so an AF_XDP program can
   leave packets without a socket to the next program.

6. Members are called through the XDP dispatcher.
   The wrapper walks the active bpf_mprog entry as tcx_run() does and
   calls each member through the XDP dispatcher. Members, and the legacy
   program running after them, are registered in the dispatcher while
   attached. A program attached to several devices takes one dispatcher
   entry, and all wrappers share one. The fast path reads the entry,
   which bpf_mprog already double buffers, and the legacy program
   through RCU pointers, with no locking or allocation. Updates run
   under RTNL and the device instance lock, like the existing XDP
   control path. Each program entering or leaving the dispatcher costs
   one synchronize_rcu(), as a legacy attach does today, so removing a
   chain of N distinct programs on device unregister waits N times.
   Batching the dispatcher update to wait once is left for a follow-up.

7. Fragment support is fixed per native chain.
   Drivers size their buffers from the installed program, so the first
   native link fixes fragment support until the last link is removed.
   Generic mode chains always see linear packets.

8. BPF_PROG_QUERY reports the links.
   The query returns the links in execution order, as for tcx and
   netkit, and needs no mode since native and generic XDP cannot be
   active at the same time. rtnetlink keeps reporting the legacy
   program.

9. Kernel-internal programs stay invisible.
   The wrapper never gets a program ID and emits no unload audit
   records or perf events.

10. Introspection and tracing.
    bpftool net show lists each chain in execution order and bpftool
    link show reports the attach type and mode of every XDP link.
    rtnetlink reports a mode with multi links as attached, but only
    reports a program ID for the legacy program. XDP tracepoints and
    invalid-action warnings raised by drivers name the program the
    driver ran, the wrapper, so they carry no program ID. fexit on a
    member program sees its verdict, and BPF_PROG_QUERY gives tools the
    member list. A tracepoint that reports the member which ended the
    chain, behind a static key so the fast path is unchanged while it
    is off, could be added as follow-up work.

Performance
===========

Dispatch cost per packet, measured in a VM on an AMD Ryzen 9 3950X
(Zen 2, retpolines and return thunks) by running the installed generic
XDP program in a loop on a prepared xdp_buff; members do a bounds check
and an ethertype compare and return XDP_NEXT. Median of three boots:

  programs   per packet
         1       9.9 ns
         2      13.4 ns
         4      21.8 ns
         6      32.0 ns

A single legacy program without the wrapper costs 4.6 ns, unchanged by
this series. Each added program costs about 4.4 ns. A JIT-generated
image that calls the members directly brought that to about 2 ns per
program in a v2 prototype, and with the skb data pointer refresh
emitted inline it cut the tcx and netkit dispatch cost by roughly
40-50% with four to six programs. Since tcx and netkit have no
dispatcher, the image will be proposed for all three hooks in a
follow-up series.

Series layout
=============

Patches 1-2 split XDP program validation from installation and track
whether a mode is active through the installed program, so the core can
install a wrapper while the legacy program stays in its slot.

Patch 3 skips unload events for programs without an ID, and patch 4
declares the existing XDP attach helpers in net/core/dev.h. Patch 5
adds XDP multi links, mutually exclusive with a legacy program, and
patch 6 runs the legacy program after them. Patch 7 adds the query and
patch 8 the link info. Patches 9-10 add libbpf and bpftool support,
patch 11 the selftests and patch 12 the documentation.

Testing
=======

The new xdp_multi selftest covers ordering, verdicts, the legacy slot,
redirects, fragments and device unregister in generic and native mode.
The existing xdp, tc_links, tc_opts and tc_netkit selftests pass on a
kernel with lockdep, KASAN and kmemleak, and netdevsim was used to
exercise drivers that reject program removal and the ethtool
header-data-split interaction. Builds were checked with and without
CONFIG_BPF_JIT.

Offload mode is not supported.

v2:
 - Share one XDP dispatcher entry between all wrappers, so chains do
   not fill the 48 dispatcher slots (sashiko)
 - Wait for readers of the old bpf_mprog entry only when it is reused,
   instead of a synchronize_net() on every change, which cost up to
   three grace periods per device under RTNL on teardown (sashiko)
 - Reinstall the legacy program when the last multi link goes, so a
   device that once had multi links does not keep the wrapper, its
   dispatcher slot and, in generic mode, its single-buffer limit
   (sashiko)
 - Disable IPv6 in the selftest namespace, so XDP always runs on the
   test's CPU and the counters it polls need no extra ordering
   (sashiko)
 - Check the errno of every refused attach, compare every ID of a
   bounded query, check that a redirected frame is not also delivered
   at the original ingress and run the fragment test as a native
   subtest of its own, skipped on pages larger than 64 KiB (sashiko)
 - Place the mode before expected_revision in the libbpf opts, as in
   the kernel attribute, so bpf_xdp_multi_opts has no padding on LP64,
   and give its sz the comment the other opts structs carry (sashiko)
 - Keep dev_xdp_link static; nothing outside dev.c uses it (sashiko)
 - Drop the direct-call image, its JIT capability hook and the member
   snapshots. Members are registered in the XDP dispatcher and the
   wrapper walks the bpf_mprog entry as tcx_run() does; v1 compared the
   image with a loop that missed the dispatcher. The image is left for
   a follow-up together with tcx and netkit (Alexei)
 - Drop the redirect clearing between members which crashed drivers
   that run XDP without a bpf_net_context and accept XDP_NEXT as the
   bpf_redirect_map lookup failure action, so an AF_XDP program can
   share a device (Alexei)
 - Free the chain when the driver fails to remove the wrapper, so the
   next attach installs a new one (Alexei)
 - Query only the multi links, with no mode, which drops
   BPF_XDP_LEGACY_PROG and the patch that factored out the per-member
   query writes (Alexei)
 - Drop the CAP_NET_ADMIN check at attach, which BPF_XDP and tcx links
   do not have either (Alexei)
 - Keep dev_xdp_install in place, wrap it for the multi link code and
   declare dev_xdp_is_active away from a line net-next changes so the
   set merges with net-next without conflicts
 - Refuse generic multi links on devices that are not Ethernet, as
   net-next does for the legacy program

The series applies to bpf-next and merges with net-next without
conflicts. It depends on 3f2be05c96ef ("bpf: Add syscall common attrs
support for xdp link_create") and 32b66b94c86f ("bpf, mprog: Defer RCU
synchronization until peer reuse") in bpf-next, so it does not apply to
net-next alone. Multi links already refuse generic mode on devices that
are not Ethernet, as cdc0da3d282e ("net: xdp: fix generic XDP on skbs
without an Ethernet header") does for the legacy program and
bpf_prog_change_xdp maps a wrapper propagated by f564749b3b26 ("net:
record XDP programs propagated to lower devices") to the shared anchor.

v1: https://lore.kernel.org/bpf/20261211123044.4037985-1-razor@blackwall.org/T/#m7d98f0148c5a086c128f71e276b714785a8495c5

Thanks,
 Nik

Nikolay Aleksandrov (12):
  net: separate XDP program validation from installation
  net: track XDP activity through the installed program
  bpf: skip unload events for programs that were never published
  net: declare the XDP attach helpers in dev.h
  net: support XDP multi links
  net: run the legacy XDP program after multi links
  bpf: query XDP multi attachments
  bpf: report XDP link attach type and mode
  libbpf: support XDP multi links
  bpftool: show XDP multi attachments
  selftests/bpf: test XDP multi attachments
  Documentation: bpf: describe XDP multi attachment

 Documentation/bpf/index.rst                   |   1 +
 Documentation/bpf/xdp-multi.rst               | 102 ++++
 MAINTAINERS                                   |   1 +
 include/linux/filter.h                        |   9 +-
 include/linux/netdevice.h                     |   5 +
 include/trace/events/xdp.h                    |   3 +-
 include/uapi/linux/bpf.h                      |  33 +-
 kernel/bpf/syscall.c                          |  11 +-
 net/core/Makefile                             |   2 +-
 net/core/dev.c                                | 204 +++++---
 net/core/dev.h                                |  10 +
 net/core/filter.c                             |   5 +-
 net/core/rtnetlink.c                          |  35 +-
 net/core/xdp_mprog.c                          | 440 ++++++++++++++++
 net/core/xdp_mprog.h                          |  92 ++++
 .../bpftool/Documentation/bpftool-link.rst    |   5 +
 .../bpf/bpftool/Documentation/bpftool-net.rst |  17 +-
 tools/bpf/bpftool/link.c                      |  34 +-
 tools/bpf/bpftool/net.c                       |   7 +
 tools/bpf/bpftool/netlink_dumper.c            |   3 +-
 tools/include/uapi/linux/bpf.h                |  33 +-
 tools/lib/bpf/bpf.c                           |  17 +
 tools/lib/bpf/bpf.h                           |   6 +
 tools/lib/bpf/libbpf.c                        |  57 ++-
 tools/lib/bpf/libbpf.h                        |  16 +
 tools/lib/bpf/libbpf.map                      |   1 +
 .../selftests/bpf/prog_tests/xdp_multi.c      | 476 ++++++++++++++++++
 .../selftests/bpf/progs/test_xdp_multi.c      | 119 +++++
 28 files changed, 1626 insertions(+), 118 deletions(-)
 create mode 100644 Documentation/bpf/xdp-multi.rst
 create mode 100644 net/core/xdp_mprog.c
 create mode 100644 net/core/xdp_mprog.h
 create mode 100644 tools/testing/selftests/bpf/prog_tests/xdp_multi.c
 create mode 100644 tools/testing/selftests/bpf/progs/test_xdp_multi.c
-- 
2.47.3

