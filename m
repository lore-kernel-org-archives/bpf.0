Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797508337;
	b=YZEFBAcd1LPBRyZshEKkfh0EoOP+XVyUNRYCP2lJ6SeJtLjEIeN59jvDWeNZ7hI3uPBY
	 GMBwXo3nqYtU5/BZ15WVrxHGQemI56jKg3XSXXH2exjjjcL3AZ71t0UAFlqnR0/Pbqk/n
	 APA8P8SLd3JcBTloCmxnpRB/mDayoMpLKpV2kSyMaoWTZWMc+m9k+QinRKOKrvgys/agy
	 LpQsPR/3vdxxkalW+uYbjfb0/inVfZFLgCHitaQv5kFRJE1Fyqaoiv7B1oQqjbLVaAGrC
	 ONxoLOtPoT9BVxX11jg1ED/6/ZXUxD9Qvaq8E1KcFBbdV8hgVJqOEzCByY0V0b+FgpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797508337;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=tGHrCLGmJMd9sB/LheOJF+qYIwB+8xzryXGBXW/tQuA=;
	b=NydBQTOSxJ2G18nVDuHKpYOKQN7JaiQVR/HSpznRZ2rfABakeoMQOCHrXoFYDeTlc+Eh
	 RnYFNA9+m+pd/d92myr3sqB8mYd7X4yHhQzyo0zjhBpvO8TTEBknODJQyhCbnC7EGOlXk
	 3OjYJxRB634UvzxPOknwnpmmNrvW3cumUxyyiVFV9cRx5eye/zRKfE3qr8OaoclZt2KMr
	 vfEgZWG2hDrfoDB6QDAk24wD1h6uEHRwN0kYjozemNZ1C+BNr8FrkEZu28mvwXBUX1p0/
	 GL51XJb3iZMj7dJb1CECTD0uEkNVcF/BTFCaMpuTxk+0dwBkw/C6aYnTwTvX+KofgQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=blackwall.org;
	spf=none smtp.mailfrom=blackwall.org;
	dkim=pass header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=YCBEJPwz;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2E2D606A32D
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 11:52:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2E2D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=blackwall.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=blackwall.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=YCBEJPwz
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bd81927addso5509615e9.2
        for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 03:52:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blackwall.org; s=google; t=1797508335; x=1798113135; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=tGHrCLGmJMd9sB/LheOJF+qYIwB+8xzryXGBXW/tQuA=;
        b=YCBEJPwzvhiARlg9Tco3MIh8XQ7UDFaYDTpA/wknzWEbihcodW1EIHw28zbtdKTDYs
         Q8LkOVfdIlU+HaxLwY/5iClBi9IHIG1/if3gDzxRPooPivUeJn3lPm/B75Y9TwYhL9VX
         SRfeVfKFBRs5NcGScWmG70NEWBq0WaaWVJYL/t9QXuBj1Ponk2fwtBfTuWAPKHJIwNCh
         BR3Y8uGzS+KWDym435PW9SpoG7dgewDF/SJhRloAe8lto/RmiZX6lSybOWgBBMVVgwEY
         xeJHog301Mx4knzQ7HjvqkcJyYuL+Eaklomx6AwOfSTGT0jiOZACD0uMzJGDj97PvPB3
         3Oug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797508335; x=1798113135;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tGHrCLGmJMd9sB/LheOJF+qYIwB+8xzryXGBXW/tQuA=;
        b=zLX9k9tNlKycHDE33RXGoNBDi3PPQ6xY9v3KLoeSfZH9RY+ZN30H2hfzDHxJ+EkjBE
         JFXL3pCLgyNIXcETtH0znsA6PiraeYe+ewSiwRpyGisA3cfUDroECUsJdukBToEaKmxO
         RH2cAKv5+fYtEUNWvPqUz/TtsznciqyksMKXnpUKvCVIWAn+hkLEky8XAptA6yZwjDhV
         V/soUPRIldWVhPO6Aed+VFCDrCkktKfKcrfLoslYIiND24MN19A2L8Y98AyHZ4P40QMh
         HTghJz2JiJ0Wj2poVJEOJ7ENp6X4ELzbsaN7xMTP/LO9pKXWx3lGYt2jJXreBkZbmqra
         CAfA==
X-Gm-Message-State: AB4q+uEDZGg13RgjEvA0teEpICGlTAnquM9kCF25IcESruU5vfnVzbU7
	WOlRvUJGOodSvOZH+ODNqqxHvY6In4fj12nhSNB7XNLpj45S0UGZQiWq5mrbJZCeYaeHkSDfjDN
	eD5HH
X-Gm-Gg: AZFdTZctuP7iQ5sD+CNaUHBOCBTi20j7G33Bu8u04JknPkfqqQaU9t4Nr8Dvyrt2kG7
	pOSDHllKaRn53x/DJJtepjvtVUDN7gxjBDv9K5uwysI87/9w+Qm8dRtBEMskhtFcn5piB6VTjO9
	ttZ0hwwEu6bk50akltheYkBVSk3IuBdBEa50HLZDFGeyZua7mBD9rwhOlmK8+6vFN0RrosxRPiA
	Y7qu5XM226W2W3gMupTKck+g+nVc7Ntexzxtx52tdib6qOycTzU+iv6ee0RoDcxTH3okynKhLo0
	p65Xz2QuNxqNl1Z75cpjiOe0Hqqf/MLkCgKGlKtqK69t4PoZwGS+GTskl6F2t1tuQUFIC3thQdd
	Z40V64joVfmRKfIEZy4pJ5NzX7i0qqGTfvsMXdtrFaTFtdrhj//sWGXY7tR+Gn9A2qTLI85AzE+
	/JaUeIxJtTUit0YUhAEoR37+3mVGkIGkWLw6wcUoGWYohqHYe7Qire8PHK19xJPHp3HMslQKdUY
	R2yMPsGIPDlauNN2PP5kPZdQ/EULEJ2/zZA2f1dr2ug+MOLTmmfSWnwHHkl85Z9FoLa6ujeYLTB
	LBFvYG6g9FaMS35U5yxpIrjScB/Ie8eIhZPcobx9TCrbfn1ialK1VA9xqR5Ln0m639tIBt2e
X-Received: by 2002:a05:600c:8902:b0:4bd:a1eb:9537 with SMTP id 5b1f17b1804b1-4bda1eb9606mr9092265e9.1.1797508334594;
        Thu, 17 Dec 2026 03:52:14 -0800 (PST)
Received: from localhost (78-154-14-127.ip.btc-net.bg. [78.154.14.127])
        by smtp.gmail.com with UTF8SMTPSA id 5b1f17b1804b1-4bd8bd7dbb6sm197555995e9.1.2026.12.17.03.52.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 03:52:14 -0800 (PST)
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
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	Nikolay Aleksandrov <razor@blackwall.org>
Subject: [PATCH bpf-next v3 00/12] bpf, xdp: multi-program XDP attachment
Date: Thu, 17 Dec 2026 13:49:49 +0200
Message-ID: <20261217115001.918841-1-razor@blackwall.org>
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
existing netlink and BPF_XDP link interfaces keep managing a single
program, which runs after the links.

As Alexei pointed out, the series also needs acks from netdev.
I'd greatly appreciate it if someone could find the time to review it.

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

tc could already run several programs but had the same ownership
problem, and solved it with links on top of bpf_mprog in tcx. XDP is the
main networking hook left without kernel-arbitrated multi user support
and this series closes that gap with the same model so applications get
ownership, ordering and introspection from the kernel instead of from a
userspace convention.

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
   wrapper, so its fast path is untouched, unless its driver refused
   to reinstall the legacy program when the last link went away.

5. A new XDP_NEXT verdict.
   Every existing verdict, XDP_PASS included, is terminal, so passing a
   packet on needs its own verdict, mirroring TCX_NEXT. XDP_NEXT from
   the last link runs the legacy program, or means XDP_PASS without
   one, and bpf_redirect_map() accepts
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
   chain of N distinct programs, the legacy program included, on
   device unregister waits up to N + 1 times, the extra one when the
   last wrapper leaves the dispatcher. Freeing a chain that still has
   the legacy program at its tail, when the last link goes or the
   wrapper install fails, first waits for packets in the wrapper with
   synchronize_net(). Attaching or replacing the legacy program while
   links are attached, a rare configuration change, waits until a grace
   period has passed since the last link change, so a program moved from
   a link to the legacy slot cannot run twice on one packet.
   Batching the dispatcher update to wait once is left for a follow-up.

7. Fragment support is fixed per native chain.
   Drivers size their buffers from the installed program, so the
   members and the legacy program of a native chain must match the
   fragment support of the wrapper. It comes from the legacy program
   when the first link is attached next to one, otherwise from the
   first link, and lasts until the chain is freed. Generic mode
   chains always see linear packets.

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

A single legacy program without the wrapper costs 4.6 ns; the series
does not change its path. Each added program costs about 4.4 ns. A
JIT-generated image that calls the members directly brought that to
about 2 ns per program in a v2 prototype. An earlier prototype of the
image, which also emitted the skb data pointer refresh inline, cut the
tcx and netkit dispatch cost by 38-41% with four programs and 49-60%
with six. Since tcx and netkit have no dispatcher, the image will be
proposed for all three hooks in a follow-up series.

Series layout
=============

Patches 1-2 split XDP program validation from installation and track
whether a mode is active through the installed program, so the core can
install a wrapper while the legacy program stays in its slot.

Patch 3 skips unload events for programs without an ID, and patch 4
declares the XDP attach helpers in net/core/dev.h, with new
dev_xdp_validate and dev_xdp_setup wrappers around dev_xdp_install.
Patch 5 adds XDP multi links, mutually exclusive with a legacy program,
and patch 6 runs the legacy program after them. Patch 7 adds the query
and patch 8 the link info. Patches 9-10 add libbpf and bpftool support,
patch 11 the selftests and patch 12 the documentation.

Testing
=======

The new xdp_multi selftest covers ordering, verdicts, the legacy slot,
redirects and device unregister in generic and native mode, and
fragments in native mode. The existing xdp, tc_links, tc_opts and
tc_netkit selftests pass on a kernel with lockdep, KASAN and kmemleak.
On v2, netdevsim was used to exercise drivers that refuse program
removal or the reinstall of the legacy program. Builds were checked with
and without CONFIG_BPF_JIT.

Offload mode is not supported.

v3:
 - Rebased on latest bpf-next and re-tested
 - Empty the chain and clear its legacy tail whenever it is freed,
   also when installing the wrapper fails. A device that keeps the
   wrapper, such as a bond slave that could not be rolled back, called
   member and legacy programs after they were freed. Freeing a chain
   with the legacy program at its tail now waits for packets in the
   wrapper first (Alexei)
 - Store the legacy tail before the driver publishes the wrapper, for
   drivers that publish it with WRITE_ONCE() (Alexei)
 - Share dev_xdp_mode_flags between the link info and the multi link
   code through net/core/dev.h (sashiko)
 - Hold a reference on the legacy tail. Every change of the legacy
   slot in bpf-next updates the tail first, but netif_xdp_propagate()
   in net-next (f564749b3b26) replaces the slot program of a lower
   device and drops its reference without updating the tail
 - Fix the documentation where it did not match the code: the mode is
   required, the legacy program cannot be a placement reference and
   does not change the revision, the first link must match the
   fragment support of the legacy program, and the chain stays when
   the legacy program cannot be reinstalled
 - Wait, if a link changed within the last RCU grace period, before a
   new legacy program runs while links are attached. A member detached
   or replaced in place and then attached as the legacy program could
   run twice on one packet (sashiko)

Both use-after-free cases were reproduced on a KASAN kernel, with
nested bonds over veth and, for the failed rollback, a test-only veth
change that refuses to remove the program: v2 gets a KASAN report and a
panic in xdp_mprog_run, v3 runs clean.

v2:
 - Share one XDP dispatcher entry between all wrappers, so chains do
   not fill the 48 dispatcher slots (sashiko)
 - Wait for readers of the old bpf_mprog entry only when it is reused,
   instead of a synchronize_net() on every change, one of the up to
   three grace periods a device with a chain waited for under RTNL on
   teardown (sashiko)
 - Reinstall the legacy program when the last multi link goes, so a
   device that once had multi links does not keep the wrapper, its
   dispatcher slot and, in generic mode, its single-buffer limit
   (sashiko)
 - Disable IPv6 on the selftest's veth devices, so XDP always runs on
   the test's CPU and the counters it polls need no extra ordering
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
 - Drop the redirect clearing between members, which crashed drivers
   that run XDP without a bpf_net_context (Alexei)
 - Accept XDP_NEXT as the bpf_redirect_map lookup failure action, so
   an AF_XDP program can share a device (Alexei)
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

With net-next, multi links do not check xdp_from_upper from
f564749b3b26 yet, as dev_xdp_attach does. This only matters after a
lower device refused to remove the program of its upper: a multi link
attached on that lower is then overridden by the upper's next program,
stays attached without running, and that program keeps an extra
dispatcher reference. The legacy tail holds its own reference, so
nothing is freed early. A follow-up will add the xdp_from_upper check
to the multi link attach once net-next reaches bpf-next.

v2: https://lore.kernel.org/bpf/20261213211334.3483437-1-razor@blackwall.org/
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
 Documentation/bpf/xdp-multi.rst               | 112 +++++
 MAINTAINERS                                   |   1 +
 include/linux/filter.h                        |   9 +-
 include/linux/netdevice.h                     |   5 +
 include/trace/events/xdp.h                    |   3 +-
 include/uapi/linux/bpf.h                      |  33 +-
 kernel/bpf/syscall.c                          |  11 +-
 net/core/Makefile                             |   2 +-
 net/core/dev.c                                | 192 ++++---
 net/core/dev.h                                |  22 +
 net/core/filter.c                             |   5 +-
 net/core/rtnetlink.c                          |  35 +-
 net/core/xdp_mprog.c                          | 447 ++++++++++++++++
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
 28 files changed, 1643 insertions(+), 118 deletions(-)
 create mode 100644 Documentation/bpf/xdp-multi.rst
 create mode 100644 net/core/xdp_mprog.c
 create mode 100644 net/core/xdp_mprog.h
 create mode 100644 tools/testing/selftests/bpf/prog_tests/xdp_multi.c
 create mode 100644 tools/testing/selftests/bpf/progs/test_xdp_multi.c

-- 
2.47.3

