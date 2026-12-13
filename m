Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797196432;
	b=QDu7Ljxfo7Wo+zWIL+3Zjs++O8at3VC4tbnhRPl+NCGp1ZIdvpQTFgMKaNZEhNV1niYr
	 zb8fkA+XeADPQdmfSI3Wgeb/pKp1LSmAZ/ur7QdRtIXggnC8t5nJ1YrN71zS9gsV7GrZy
	 1NhbLUbuK0wkonJ6lK9W3a78Bfcxfa9ElGirtvdwlMoZx5XzUVnHepwex5n5vD0hrzpxJ
	 2YYrI/CS/3TNd4jvdYrCfO2LmybDIqARIrMOBTYHTdpTgEwnXmVJAggQx/sTcmKikbHop
	 nbUub4OS77cYxhQZizZ8gZafg+1+xiKksjba099JR+u9+yTW8M3yx6uet7dBZLDz8wQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797196432;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LctuFHhntZRtmW7g/fD6XtKjl/a1Cnbd4xEI+YpjtPQ=;
	b=naBBzeEdZgAmBSSzXU7QZzaw+LO0U4dR43/zOESv2rRsgL+jkvBzFi75M2YL7izQxLd7
	 WuGhk2F0xxAQ+cA2/KM+rmXMJvq00oAmFX+Wcsr+dRG8mB85GmxTtAJmA3kWdT2OpuBRV
	 utt0e6JTL4HAjaWa8eGa3pnMI3L5oIT5Mit4C8N9tgZbtlDK/bvuTmaE2Xa6ai6gdx6/1
	 7MeCkfHAr3Qa4g3Gk4vY7nhwppEXnmL+t1OfXas4ONT2zVk5UuTjUnVzhE+kjm0B87kQW
	 ciF1f2Dv/w5oQ68b8e/oSVZKqh/sC91y7jzIDRF9GlQMVQA5WrDpDFGOKbAeUOPvjdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=blackwall.org;
	spf=none smtp.mailfrom=blackwall.org;
	dkim=pass header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=lFPmboUI;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A752606A69C
	for <bpf@vger.kernel.org>; Sun, 13 Dec 2026 21:13:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A752606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=blackwall.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=blackwall.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=lFPmboUI
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-492690dd5daso1987931f8f.1
        for <bpf@vger.kernel.org>; Sun, 13 Dec 2026 13:13:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blackwall.org; s=google; t=1797196430; x=1797801230; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LctuFHhntZRtmW7g/fD6XtKjl/a1Cnbd4xEI+YpjtPQ=;
        b=lFPmboUILIvtw6xdoPf9lk+Y6y4KrfhnUGYA/HA4he8qj8WZolpzKQ5j4Uzh71cJ0o
         sp+iZvBO8ONOclfa9PbEwpcrjsobC6EG7ZMS4P9mFy+2PCetn27D/IllhU5gT2Ma/Ycl
         ryT3N2pK8m4FTq14KKlz/0H3mL/o4nk1OfyCScRJS1idYPaBNPRTdrZaTMw6i2wbuNPA
         0nalZCviEQZaMRFS5Msxxt14qonZEm0WOpH6sSpbcWWx2LxQ30n8wcWjjzQbAsD95wOi
         yzsW9UcywdjpBXIgKGK3VLOWdvn8waPcLRFk2SyW8ZsKtItXQ/wq7kSSwLgWs1qlDnnf
         U5Ow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797196430; x=1797801230;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LctuFHhntZRtmW7g/fD6XtKjl/a1Cnbd4xEI+YpjtPQ=;
        b=cGAodYslv3N8LuckEVN5+ErfwsoM/WFGPAjErM+aobyX7AIrpYmdDYf0WRSXrys9/D
         VEiVMfWvOcOhsBsAssATt5ID+LyLrMAFP3I1YcWZV99frI49Qtm26QXWy1DAzqps8prh
         ORYzt3+jMAVtUysMF/MoGSA79GPAzMSMQQ2NRf5mM4/A1ysn0zcqsOCMyAIRFeoRJyJy
         1Iku3ZBvkYLEHY7dF+kcwDAAgfzEGfT+DrMLCRBLncJ/Qvbj+J0+RzlF3h/+2sHP2B0b
         EPT3yJos04XC7nGaGJJL7D4yB1Xa7rAhUzJIu73lOflgi0LGVHFtms9sibw9p9vCDUfP
         DLjQ==
X-Gm-Message-State: AB4q+uGMpr3aim7zAyl9eKCVL1h26SXpRT6NMICAmZ+iCBq0cnQB0LNG
	7vFzrlncOwt/ndYcKaZFk6BA8Rez+JLZwIRcZ8+RgsmluspTyg/bzFr4Dagcti9iwD8STVf8OdK
	pfZ22WjY=
X-Gm-Gg: AZFdTZfZnbte6dKUSgea8OyfgYyHoddybFxMzAkBLGfRHPS8RYgx4YNl3kIahWhWNvq
	5wMsGyXk7eBanCM8dtq1/cX9z1Q4eSpDRclYjeY0sGmGFg4jZa8q+KhV+489RhxMRFcu8Upm2o+
	yjpUAsr9NVOUZZ3nvK6zfhwjNA5MD4ufyUKs0CbI/6paXPiOtpL8tt3M3FrTjwVN8ZNc3POpvuH
	LHg7CObZPTRVTs13hVrVsRJ4xBvmwW6YBeodN1+2bMUw+oBEtvq7dF7qd953o9FFvg3deDKR8oU
	qcpWlOFDhitI11ORbxcHt4KmbcE/g2Bgk+D62EA02Ed7teWX9cZt6EfJr6GDkBCX7WTw9CJZOfz
	TqIVIQItRyH/tPi007XlB8jAR9JQnZ4VhjieiW+O/erVfH4weVqpY8dbjMb9OURTbvKSCe9Q+Nb
	oCbBn4vWonzpyYLy4EuLySntIV5DbuUUgqnkB4Hzl20t24O1me5ERhmLwdv1kpd/C6encD/QIqv
	tPqo8fkbF9M5iXrrxvXzjDqmd3dPxoVtA6X9AEYujpDUgjJL5LQeZ3WbEOjUFz7paJAeFE2hMaW
	dKpATuBKP8iBPNwzti28ek3XHLEzS4lNlGNdYIHs8gxuHcQcc4s=
X-Received: by 2002:a5d:5f86:0:b0:4dc:87ee:2aa8 with SMTP id ffacd0b85a97d-4e5587fe354mr6905357f8f.21.1797196429685;
        Sun, 13 Dec 2026 13:13:49 -0800 (PST)
Received: from localhost (78-154-14-127.ip.btc-net.bg. [78.154.14.127])
        by smtp.gmail.com with UTF8SMTPSA id ffacd0b85a97d-4e674706b57sm5349911f8f.30.2026.12.13.13.13.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 13:13:49 -0800 (PST)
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
Subject: [PATCH bpf-next v2 05/12] net: support XDP multi links
Date: Sun, 13 Dec 2026 23:13:27 +0200
Message-ID: <20261213211334.3483437-6-razor@blackwall.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261213211334.3483437-1-razor@blackwall.org>
References: <20261213211334.3483437-1-razor@blackwall.org>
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

A device runs a single XDP program per mode, so independent
applications cannot share it: with netlink the last writer silently
replaces the others, and a BPF_XDP link locks everybody else out.
libxdp works around this in userspace with a dispatcher that chains
programs through freplace, but that chain is a convention the kernel
does not enforce. It holds only while every application on the host
uses libxdp with its pinned state and locking. Any other loader can
still replace the dispatcher, or lock it out with a link. tc could
already run several programs, but had the same ownership problem:
another application could replace or delete them. tcx solved that in the
kernel with links on top of bpf_mprog.

Do the same for XDP. Each application attaches its program as its own
link with the new BPF_XDP_INGRESS attach type, using plain
BPF_LINK_CREATE from any loader. The kernel arbitrates: an application
owns its attachment, cannot be replaced by another user, and is
detached automatically when it goes away, with no shared state left to
clean up. Links are ordered and revisioned as for tcx, and a program
returns the new XDP_NEXT verdict to hand the packet to the next one.
Any other verdict ends the chain.

Drivers need no changes. They keep receiving a single program through
XDP_SETUP_PROG, a wrapper that runs the members, so every XDP capable
driver and stacked device supports multi links, and adding or removing a
link does not reconfigure the driver. The wrapper walks the bpf_mprog
entry as tcx_run() does and calls each member through the XDP
dispatcher, where members are registered while they are attached. All
wrappers share one dispatcher entry. bpf_redirect_map() also accepts
XDP_NEXT as its lookup failure action, so an AF_XDP program can take the
packets its map has a socket for and leave the rest to the next program.

For now a mode has either multi links or the single program attached
through netlink or a BPF_XDP link, called the legacy program. Attaching
one while the other is present fails with EBUSY. The next patch lets
them coexist.

Signed-off-by: Nikolay Aleksandrov <razor@blackwall.org>
---
v2:
 - Register all wrappers in the XDP dispatcher through one shared,
   statically defined anchor program, mapped in bpf_prog_change_xdp().
   Each wrapper took its own slot for the same xdp_mprog_run, so 24
   chains filled the 48 slots and pushed other programs out (sashiko)
 - Wait for readers of the old bpf_mprog entry only when it is reused,
   with bpf_mprog_defer_sync(), instead of a synchronize_net() on every
   change. Under RTNL that cost up to three grace periods per device on
   teardown (sashiko)
 - Drop the member snapshots and the direct-call image. The wrapper
   walks the bpf_mprog entry as tcx_run() does, and the members are
   registered in the XDP dispatcher, so each is called directly (Alexei)
 - Drop xdp_clear_redirect() between members. It dereferenced
   bpf_net_context, which some drivers do not set up when they run XDP
   outside NAPI (cpsw ring resize, nicvf queue errors, mana netpoll),
   and bpf_redirect() and bpf_redirect_map() set a new target anyway
   (Alexei)
 - Accept XDP_NEXT as the bpf_redirect_map() lookup failure action.
   An AF_XDP program sharing the device got XDP_ABORTED for every
   packet (Alexei)
 - Free the chain when the driver fails to remove the wrapper, as
   dev_xdp_detach_link() does for a BPF_XDP link. A driver can drop
   the program before it fails (ice), and the kept chain made the next
   attach skip XDP_SETUP_PROG, so its program never ran (Alexei)
 - Drop the CAP_NET_ADMIN check at attach. Loading an XDP program
   already requires it, and BPF_XDP and tcx links do not check it
   (Alexei)
 - Refuse generic multi links on devices that are not Ethernet, as
   cdc0da3d282e ("net: xdp: fix generic XDP on skbs without an
   Ethernet header") in net-next does for the legacy program

Notes to Sashiko:
 - A driver refusing to remove the wrapper on the last link release
   keeps running it with an empty chain (XDP_PASS), while the chain
   state is freed and the mode is no longer reported. Link release
   cannot fail; the BPF_XDP link path WARNs and clears its state the
   same way. The next attach installs a new wrapper. As after a
   failed BPF_XDP link removal, the core then also allows an attach
   in the other mode while the driver still runs the old program.
 - The EBUSY exclusion between multi links and the legacy program is
   temporary and removed by the next patch.
 - A netlink XDP detach with only multi links attached succeeds and
   leaves the chain running. By design: netlink manages the legacy
   program only, and with none attached the detach is a no-op, as
   upstream when nothing is attached. Documented in xdp-multi.rst
   (patch 12).
 - BPF_LINK_UPDATE does not run dev_xdp_check_upper(). By design: the
   upstream BPF_XDP link update does not either; only attach checks.
 - All wrappers share one XDP dispatcher entry through an anchor
   program with the same bpf_func. bpf_prog_change_xdp() maps a wrapper
   to it, so a wrapper installed elsewhere, as an upper propagating its
   program, stays balanced. Members take one entry per distinct
   program, the dispatcher counts users of a program attached to several
   devices. Past the 48 entries a member is called indirectly, as any
   XDP program is today when the dispatcher is full.
 - A change does not wait for readers of the old bpf_mprog entry.
   bpf_mprog_defer_sync() records the RCU state and bpf_mprog_peer()
   waits only if the entry is reused before a grace period passed.
   Member programs and the chain are freed after a grace period anyway.
   The remaining wait is the dispatcher's own synchronize_rcu() when a
   program enters or leaves it, as for a legacy XDP attach today, so
   removing a chain of N distinct programs, as on device unregister,
   waits N times. A batched dispatcher update can bring that down to
   one wait; left for a follow-up, since it changes the dispatcher.
 - A member that calls a redirect helper and returns XDP_NEXT leaves
   its redirect target for the next member. tcx_run does not clear it
   between members either and a program returning XDP_REDIRECT
   without calling a redirect helper misbehaves on its own too. The
   clearing was dropped in v2 because it crashed drivers that run XDP
   without a bpf_net_context.
 - A generic chain marks the wrapper single-buffer, so generic members
   always see linear packets, a generic chain cannot be attached while
   TCP header-data split is enabled and header-data split cannot be
   enabled while one is attached, even if every member supports
   fragments. By design and documented in xdp-multi.rst (patch 12).
 - XDP exception tracepoints and invalid-action warnings raised after
   the wrapper returns name the wrapper, which has no program ID, not
   the member that returned the verdict. Described in the cover
   letter (item 10); fexit on the member sees its verdict.
 - Until the libbpf patch later in the series, the libbpf_str selftest
   has no name for BPF_XDP_INGRESS. Same split as tcx (e420bed02507,
   fe20ce3a5126) and netkit (35dfaad7188c, 05c31b4ab205).
 - A mode with only multi links is reported in IFLA_XDP_ATTACHED
   without a program ID: the wrapper has no ID and netlink has no
   attribute for a chain. BPF_PROG_QUERY (patch 7) lists the members
   and bpftool net show (patch 10) prints them.
 - The wrapper is a bpf_prog built in net/core, as net/core/filter.c
   builds classic BPF programs. The static anchor holds a reference
   that is never dropped, so it is never freed, and the dispatcher
   uses only its bpf_func and reference count.
---
 MAINTAINERS                    |   1 +
 include/linux/filter.h         |   9 +-
 include/linux/netdevice.h      |   2 +
 include/trace/events/xdp.h     |   3 +-
 include/uapi/linux/bpf.h       |  31 +++-
 kernel/bpf/syscall.c           |   1 +
 net/core/Makefile              |   2 +-
 net/core/dev.c                 |  45 +++--
 net/core/filter.c              |   5 +-
 net/core/xdp_mprog.c           | 318 +++++++++++++++++++++++++++++++++
 net/core/xdp_mprog.h           |  75 ++++++++
 tools/include/uapi/linux/bpf.h |  31 +++-
 12 files changed, 487 insertions(+), 36 deletions(-)
 create mode 100644 net/core/xdp_mprog.c
 create mode 100644 net/core/xdp_mprog.h

diff --git a/MAINTAINERS b/MAINTAINERS
index b430b29e3878..ad3402fa827d 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -30498,6 +30498,7 @@ F:	include/trace/events/xdp.h
 F:	kernel/bpf/cpumap.c
 F:	kernel/bpf/devmap.c
 F:	net/core/xdp.c
+F:	net/core/xdp_mprog.*
 F:	samples/bpf/xdp*
 F:	tools/testing/selftests/bpf/*/*xdp*
 F:	tools/testing/selftests/bpf/*xdp*
diff --git a/include/linux/filter.h b/include/linux/filter.h
index 24400661e1e6..c796e7d7afac 100644
--- a/include/linux/filter.h
+++ b/include/linux/filter.h
@@ -2206,11 +2206,14 @@ static __always_inline long __bpf_xdp_redirect_map(struct bpf_map *map, u64 inde
 						   u64 flags, const u64 flag_mask,
 						   void *lookup_elem(struct bpf_map *map, u32 key))
 {
-	const u64 action_mask = XDP_ABORTED | XDP_DROP | XDP_PASS | XDP_TX;
+	const u64 action_mask = XDP_ABORTED | XDP_DROP | XDP_PASS | XDP_TX |
+				XDP_NEXT;
+	u64 action = flags & action_mask;
 	struct bpf_redirect_info *ri;
 
 	/* Lower bits of the flags are used as return code on lookup failure */
-	if (unlikely(!bpf_net_ctx_get() || flags & ~(action_mask | flag_mask)))
+	if (unlikely(!bpf_net_ctx_get() || flags & ~(action_mask | flag_mask) ||
+		     (action > XDP_TX && action != XDP_NEXT)))
 		return XDP_ABORTED;
 
 	ri = bpf_net_ctx_get_ri();
@@ -2223,7 +2226,7 @@ static __always_inline long __bpf_xdp_redirect_map(struct bpf_map *map, u64 inde
 		 */
 		ri->map_id = INT_MAX; /* Valid map id idr range: [1,INT_MAX[ */
 		ri->map_type = BPF_MAP_TYPE_UNSPEC;
-		return flags & action_mask;
+		return action;
 	}
 
 	ri->tgt_index = index;
diff --git a/include/linux/netdevice.h b/include/linux/netdevice.h
index 31b911df20ee..721b79b5087e 100644
--- a/include/linux/netdevice.h
+++ b/include/linux/netdevice.h
@@ -1017,6 +1017,7 @@ struct netlink_ext_ack;
 struct xdp_umem;
 struct xdp_dev_bulk_queue;
 struct bpf_xdp_link;
+struct xdp_mprog;
 
 enum bpf_xdp_mode {
 	XDP_MODE_SKB = 0,
@@ -1028,6 +1029,7 @@ enum bpf_xdp_mode {
 struct bpf_xdp_entity {
 	struct bpf_prog *prog;
 	struct bpf_xdp_link *link;
+	struct xdp_mprog *mprog;
 };
 
 struct netdev_bpf {
diff --git a/include/trace/events/xdp.h b/include/trace/events/xdp.h
index f1d4d0702884..095a03a7adb0 100644
--- a/include/trace/events/xdp.h
+++ b/include/trace/events/xdp.h
@@ -16,7 +16,8 @@
 	FN(DROP)		\
 	FN(PASS)		\
 	FN(TX)			\
-	FN(REDIRECT)
+	FN(REDIRECT)		\
+	FN(NEXT)
 
 #define __XDP_ACT_TP_FN(x)	\
 	TRACE_DEFINE_ENUM(XDP_##x);
diff --git a/include/uapi/linux/bpf.h b/include/uapi/linux/bpf.h
index 4cc342c8163a..ce27aaa8bd68 100644
--- a/include/uapi/linux/bpf.h
+++ b/include/uapi/linux/bpf.h
@@ -1212,6 +1212,7 @@ enum bpf_attach_type {
 	BPF_TRACE_FENTRY_MULTI,
 	BPF_TRACE_FEXIT_MULTI,
 	BPF_TRACE_FSESSION_MULTI,
+	BPF_XDP_INGRESS,
 	__MAX_BPF_ATTACH_TYPE
 };
 
@@ -1973,6 +1974,14 @@ union bpf_attr {
 				};
 				__u64		expected_revision;
 			} netkit;
+			struct {
+				union {
+					__u32	relative_fd;
+					__u32	relative_id;
+				};
+				__u32		mode;
+				__u64		expected_revision;
+			} xdp;
 			struct {
 				union {
 					__u32	relative_fd;
@@ -3186,11 +3195,12 @@ union bpf_attr {
  * 		but this is only implemented for native XDP (with driver
  * 		support) as of this writing).
  *
- * 		The lower two bits of *flags* are used as the return code if
+ * 		The lower three bits of *flags* are used as the return code if
  * 		the map lookup fails. This is so that the return value can be
- * 		one of the XDP program return codes up to **XDP_TX**, as chosen
- * 		by the caller. The higher bits of *flags* can be set to
- * 		BPF_F_BROADCAST or BPF_F_EXCLUDE_INGRESS as defined below.
+ * 		one of the XDP program return codes up to **XDP_TX**, or
+ * 		**XDP_NEXT**, as chosen by the caller. The higher bits of
+ * 		*flags* can be set to BPF_F_BROADCAST or BPF_F_EXCLUDE_INGRESS
+ * 		as defined below.
  *
  * 		With BPF_F_BROADCAST the packet will be broadcasted to all the
  * 		interfaces in the map, with BPF_F_EXCLUDE_INGRESS the ingress
@@ -3199,8 +3209,8 @@ union bpf_attr {
  * 		See also **bpf_redirect**\ (), which only supports redirecting
  * 		to an ifindex, but doesn't require a map to do so.
  * 	Return
- * 		**XDP_REDIRECT** on success, or the value of the two lower bits
- * 		of the *flags* argument on error.
+ * 		**XDP_REDIRECT** on success, or the value of the three lower
+ * 		bits of the *flags* argument on error.
  *
  * long bpf_sk_redirect_map(struct sk_buff *skb, struct bpf_map *map, u32 key, u64 flags)
  * 	Description
@@ -6761,9 +6771,11 @@ struct bpf_xdp_sock {
 #define XDP_PACKET_HEADROOM 256
 
 /* User return codes for XDP prog type.
- * A valid XDP program must return one of these defined values. All other
- * return codes are reserved for future use. Unknown return codes will
- * result in packet drops and a warning via bpf_warn_invalid_xdp_action().
+ * A valid XDP program must return one of these defined values. XDP_NEXT is
+ * only valid for programs attached through BPF_XDP_INGRESS and is treated as
+ * an unknown return code elsewhere. All other return codes are reserved for
+ * future use. Unknown return codes will result in packet drops and a warning
+ * via bpf_warn_invalid_xdp_action().
  */
 enum xdp_action {
 	XDP_ABORTED = 0,
@@ -6771,6 +6783,7 @@ enum xdp_action {
 	XDP_PASS,
 	XDP_TX,
 	XDP_REDIRECT,
+	XDP_NEXT,
 };
 
 /* user accessible metadata for XDP packet hook
diff --git a/kernel/bpf/syscall.c b/kernel/bpf/syscall.c
index 0ffed7345e68..4cc601d1eb74 100644
--- a/kernel/bpf/syscall.c
+++ b/kernel/bpf/syscall.c
@@ -4766,6 +4766,7 @@ attach_type_to_prog_type(enum bpf_attach_type attach_type)
 	case BPF_SK_LOOKUP:
 		return BPF_PROG_TYPE_SK_LOOKUP;
 	case BPF_XDP:
+	case BPF_XDP_INGRESS:
 		return BPF_PROG_TYPE_XDP;
 	case BPF_LSM_CGROUP:
 		return BPF_PROG_TYPE_LSM;
diff --git a/net/core/Makefile b/net/core/Makefile
index c20e520358b8..6e3c7031c7ba 100644
--- a/net/core/Makefile
+++ b/net/core/Makefile
@@ -43,7 +43,7 @@ obj-$(CONFIG_GRO_CELLS) += gro_cells.o
 obj-$(CONFIG_FAILOVER) += failover.o
 obj-$(CONFIG_NET_SOCK_MSG) += skmsg.o
 obj-$(CONFIG_BPF_SYSCALL) += sock_map.o
-obj-$(CONFIG_BPF_SYSCALL) += bpf_sk_storage.o
+obj-$(CONFIG_BPF_SYSCALL) += bpf_sk_storage.o xdp_mprog.o
 ifdef CONFIG_INET
 obj-$(CONFIG_BPF_SYSCALL) += bpf_ksock.o
 endif
diff --git a/net/core/dev.c b/net/core/dev.c
index c0a20946f8e3..13cb2aea80d2 100644
--- a/net/core/dev.c
+++ b/net/core/dev.c
@@ -167,6 +167,7 @@
 #include <linux/phy_link_topology.h>
 
 #include "dev.h"
+#include "xdp_mprog.h"
 #include "devmem.h"
 #include "net-sysfs.h"
 
@@ -10477,12 +10478,6 @@ void netdev_change_proto_down_reason_locked(struct net_device *dev,
 	WRITE_ONCE(dev->proto_down_reason, proto_down_reason);
 }
 
-struct bpf_xdp_link {
-	struct bpf_link link;
-	struct net_device *dev; /* protected by rtnl_lock, no refcnt held */
-	int flags;
-};
-
 enum bpf_xdp_mode dev_xdp_mode(struct net_device *dev, u32 flags)
 {
 	if (flags & XDP_FLAGS_HW_MODE)
@@ -10525,8 +10520,13 @@ struct bpf_prog *dev_xdp_prog(struct net_device *dev, enum bpf_xdp_mode mode)
 static struct bpf_prog *dev_xdp_installed(struct net_device *dev,
 					  enum bpf_xdp_mode mode)
 {
+	struct xdp_mprog *chain;
+
 	if (mode == XDP_MODE_SKB)
 		return netdev_ops_lock_dereference(dev->xdp_prog, dev);
+	chain = dev_xdp_mprog(dev, mode);
+	if (chain)
+		return xdp_mprog_wrapper(chain);
 	return dev_xdp_prog(dev, mode);
 }
 
@@ -10534,7 +10534,8 @@ bool dev_xdp_is_active(struct net_device *dev, enum bpf_xdp_mode mode)
 {
 	if (mode == XDP_MODE_SKB)
 		return rcu_access_pointer(dev->xdp_prog);
-	return dev->xdp_state[mode].prog || dev->xdp_state[mode].link;
+	return dev->xdp_state[mode].mprog ||
+	       dev->xdp_state[mode].prog || dev->xdp_state[mode].link;
 }
 
 u8 dev_xdp_prog_count(struct net_device *dev)
@@ -10711,6 +10712,7 @@ static void dev_xdp_uninstall(struct net_device *dev)
 	ASSERT_RTNL();
 
 	for (mode = XDP_MODE_SKB; mode < __MAX_XDP_MODE; mode++) {
+		xdp_mprog_destroy(dev, mode);
 		prog = dev_xdp_prog(dev, mode);
 		if (!prog)
 			continue;
@@ -10754,6 +10756,12 @@ static int dev_xdp_replace_legacy(struct net_device *dev,
 {
 	bpf_op_t bpf_op;
 
+	if (dev_xdp_mprog(dev, mode)) {
+		NL_SET_ERR_MSG(extack,
+			       "Can't attach an XDP program while XDP multi links are attached");
+		return -EBUSY;
+	}
+
 	bpf_op = dev_xdp_bpf_op(dev, mode);
 	if (!bpf_op) {
 		NL_SET_ERR_MSG(extack, "Underlying driver does not support XDP in native mode");
@@ -10884,7 +10892,11 @@ static void bpf_xdp_link_release(struct bpf_link *link)
 	 */
 	if (xdp_link->dev) {
 		netdev_lock_ops(xdp_link->dev);
-		WARN_ON(dev_xdp_detach_link(xdp_link->dev, NULL, xdp_link));
+		if (bpf_xdp_link_is_multi(link))
+			xdp_mprog_detach_link(xdp_link->dev, xdp_link);
+		else
+			WARN_ON(dev_xdp_detach_link(xdp_link->dev, NULL,
+						    xdp_link));
 		netdev_unlock_ops(xdp_link->dev);
 		xdp_link->dev = NULL;
 	}
@@ -10968,8 +10980,11 @@ static int bpf_xdp_link_update(struct bpf_link *link, struct bpf_prog *new_prog,
 
 	netdev_lock_ops(xdp_link->dev);
 	mode = dev_xdp_mode(xdp_link->dev, xdp_link->flags);
-	err = dev_xdp_replace_legacy(xdp_link->dev, mode, NULL,
-				     xdp_link->flags, new_prog);
+	if (bpf_xdp_link_is_multi(link))
+		err = xdp_mprog_update_link(xdp_link->dev, xdp_link, new_prog);
+	else
+		err = dev_xdp_replace_legacy(xdp_link->dev, mode, NULL,
+					     xdp_link->flags, new_prog);
 	if (!err)
 		old_prog = xchg(&link->prog, new_prog);
 	netdev_unlock_ops(xdp_link->dev);
@@ -11018,7 +11033,10 @@ int bpf_xdp_link_attach(const union bpf_attr *attr, struct bpf_prog *prog,
 	bpf_link_init(&link->link, BPF_LINK_TYPE_XDP, &bpf_xdp_link_lops, prog,
 		      attr->link_create.attach_type);
 	link->dev = dev;
-	link->flags = attr->link_create.flags;
+	if (bpf_xdp_link_is_multi(&link->link))
+		link->flags = attr->link_create.xdp.mode;
+	else
+		link->flags = attr->link_create.flags;
 
 	err = bpf_link_prime(&link->link, &link_primer);
 	if (err) {
@@ -11027,7 +11045,10 @@ int bpf_xdp_link_attach(const union bpf_attr *attr, struct bpf_prog *prog,
 	}
 
 	netdev_lock_ops(dev);
-	err = dev_xdp_attach_link(dev, extack, link);
+	if (bpf_xdp_link_is_multi(&link->link))
+		err = xdp_mprog_attach_link(dev, link, attr, extack);
+	else
+		err = dev_xdp_attach_link(dev, extack, link);
 	netdev_unlock_ops(dev);
 	rtnl_unlock();
 
diff --git a/net/core/filter.c b/net/core/filter.c
index b87e99ec7441..37ab8fb7ff0f 100644
--- a/net/core/filter.c
+++ b/net/core/filter.c
@@ -90,6 +90,7 @@
 #include <net/ip6_route.h>
 
 #include "dev.h"
+#include "xdp_mprog.h"
 
 /* Keep the struct bpf_fib_lookup small so that it fits into a cacheline */
 static_assert(sizeof(struct bpf_fib_lookup) == 64, "struct bpf_fib_lookup size check");
@@ -12333,7 +12334,9 @@ DEFINE_BPF_DISPATCHER(xdp)
 
 void bpf_prog_change_xdp(struct bpf_prog *prev_prog, struct bpf_prog *prog)
 {
-	bpf_dispatcher_change_prog(BPF_DISPATCHER_PTR(xdp), prev_prog, prog);
+	bpf_dispatcher_change_prog(BPF_DISPATCHER_PTR(xdp),
+				   xdp_mprog_dispatcher_prog(prev_prog),
+				   xdp_mprog_dispatcher_prog(prog));
 }
 
 BTF_ID_LIST_GLOBAL(btf_sock_ids, MAX_BTF_SOCK_TYPE)
diff --git a/net/core/xdp_mprog.c b/net/core/xdp_mprog.c
new file mode 100644
index 000000000000..e29683196dce
--- /dev/null
+++ b/net/core/xdp_mprog.c
@@ -0,0 +1,318 @@
+// SPDX-License-Identifier: GPL-2.0-or-later
+
+#include <linux/bpf.h>
+#include <linux/bpf_mprog.h>
+#include <linux/filter.h>
+#include <linux/if_arp.h>
+#include <linux/netdevice.h>
+#include <linux/rtnetlink.h>
+#include <net/net_namespace.h>
+
+#include "xdp_mprog.h"
+
+struct xdp_mprog {
+	struct bpf_mprog_entry __rcu *entry;
+	struct bpf_mprog_bundle bundle;
+	struct bpf_prog *wrapper;
+};
+
+static struct bpf_mprog_entry xdp_mprog_empty;
+
+static unsigned int xdp_mprog_offset(void)
+{
+	return ALIGN(bpf_prog_size(0), __alignof__(struct xdp_mprog));
+}
+
+static const struct xdp_mprog *
+xdp_mprog_from_insns(const struct bpf_insn *insns)
+{
+	const struct bpf_prog *wrapper;
+
+	wrapper = container_of(insns, struct bpf_prog, insnsi[0]);
+	return (const void *)wrapper + xdp_mprog_offset();
+}
+
+static unsigned int xdp_mprog_run(const void *ctx, const struct bpf_insn *insns)
+{
+	const struct xdp_mprog *chain = xdp_mprog_from_insns(insns);
+	const struct bpf_mprog_entry *entry;
+	const struct bpf_mprog_fp *fp;
+	const struct bpf_prog *prog;
+	u32 act;
+
+	entry = rcu_dereference_check(chain->entry, rcu_read_lock_bh_held());
+	bpf_mprog_foreach_prog(entry, fp, prog) {
+		act = __bpf_prog_run(prog, ctx, BPF_DISPATCHER_FUNC(xdp));
+		if (act != XDP_NEXT)
+			return act;
+	}
+	return XDP_PASS;
+}
+
+static struct bpf_prog_aux xdp_mprog_anchor_aux = {
+	.refcnt = ATOMIC64_INIT(1),
+};
+
+static struct bpf_prog xdp_mprog_anchor = {
+	.type = BPF_PROG_TYPE_XDP,
+	.aux = &xdp_mprog_anchor_aux,
+	.bpf_func = xdp_mprog_run,
+};
+
+struct bpf_prog *xdp_mprog_wrapper(const struct xdp_mprog *chain)
+{
+	return chain->wrapper;
+}
+
+struct bpf_prog *xdp_mprog_dispatcher_prog(struct bpf_prog *prog)
+{
+	if (prog && prog->bpf_func == xdp_mprog_run)
+		return &xdp_mprog_anchor;
+	return prog;
+}
+
+static struct xdp_mprog *xdp_mprog_alloc(void)
+{
+	unsigned int size = xdp_mprog_offset() + sizeof(struct xdp_mprog);
+	struct bpf_prog *wrapper;
+	struct xdp_mprog *chain;
+
+	/* A driver can hold the wrapper after unregister. Its last program
+	 * reference also keeps the chain alive
+	 */
+	wrapper = bpf_prog_alloc_no_stats(size, 0);
+	if (!wrapper)
+		return NULL;
+	chain = (void *)wrapper + xdp_mprog_offset();
+	atomic64_set(&wrapper->aux->refcnt, 1);
+	wrapper->type = BPF_PROG_TYPE_XDP;
+	wrapper->bpf_func = xdp_mprog_run;
+
+	bpf_mprog_bundle_init(&chain->bundle);
+	RCU_INIT_POINTER(chain->entry, &chain->bundle.a);
+	chain->wrapper = wrapper;
+	return chain;
+}
+
+static void xdp_mprog_commit(struct xdp_mprog *chain,
+			     struct bpf_mprog_entry *entry,
+			     struct bpf_mprog_entry *entry_new)
+{
+	if (entry != entry_new) {
+		rcu_assign_pointer(chain->entry, entry_new);
+		bpf_mprog_defer_sync(entry);
+	}
+	bpf_mprog_commit(entry);
+}
+
+static int xdp_mprog_install(struct net_device *dev, enum bpf_xdp_mode mode,
+			     struct xdp_mprog *chain, struct bpf_prog *prog,
+			     struct netlink_ext_ack *extack)
+{
+	u32 flags = mode == XDP_MODE_SKB ? XDP_FLAGS_SKB_MODE :
+					   XDP_FLAGS_DRV_MODE;
+	int err;
+
+	chain->wrapper->aux->xdp_has_frags = mode == XDP_MODE_DRV &&
+					    prog->aux->xdp_has_frags;
+	err = dev_xdp_setup(dev, mode, dev_xdp_bpf_op(dev, mode), extack,
+			    flags, chain->wrapper);
+	if (err)
+		return err;
+	dev->xdp_state[mode].mprog = chain;
+	return 0;
+}
+
+static void xdp_mprog_free(struct net_device *dev, enum bpf_xdp_mode mode,
+			   struct xdp_mprog *chain)
+{
+	struct bpf_mprog_entry *entry = rtnl_dereference(chain->entry);
+	const struct bpf_mprog_fp *fp;
+	struct bpf_prog *prog;
+
+	rcu_assign_pointer(chain->entry, &xdp_mprog_empty);
+	bpf_mprog_foreach_prog(entry, fp, prog)
+		bpf_prog_change_xdp(prog, NULL);
+	dev->xdp_state[mode].mprog = NULL;
+	bpf_prog_put(chain->wrapper);
+}
+
+static int xdp_mprog_uninstall(struct net_device *dev, enum bpf_xdp_mode mode,
+			       struct netlink_ext_ack *extack)
+{
+	int err;
+
+	err = dev_xdp_setup(dev, mode, dev_xdp_bpf_op(dev, mode), extack, 0,
+			    NULL);
+	if (err)
+		netdev_warn(dev, "Failed to remove XDP multi wrapper: %d\n",
+			    err);
+	return err;
+}
+
+static void xdp_mprog_remove(struct net_device *dev, enum bpf_xdp_mode mode,
+			     struct xdp_mprog *chain)
+{
+	if (xdp_mprog_uninstall(dev, mode, NULL))
+		bpf_prog_change_xdp(chain->wrapper, NULL);
+	xdp_mprog_free(dev, mode, chain);
+}
+
+static int xdp_mprog_validate(struct net_device *dev, enum bpf_xdp_mode mode,
+			      struct bpf_prog *prog,
+			      struct netlink_ext_ack *extack)
+{
+	struct xdp_mprog *chain = dev_xdp_mprog(dev, mode);
+	int err;
+
+	err = dev_xdp_validate(dev, mode, extack, prog);
+	if (err)
+		return err;
+
+	/* The installed wrapper fixes the driver's fragment capability even
+	 * when replacing the only member
+	 */
+	if (mode == XDP_MODE_DRV && chain &&
+	    chain->wrapper->aux->xdp_has_frags != prog->aux->xdp_has_frags) {
+		NL_SET_ERR_MSG(extack,
+			       "Native XDP chain requires matching fragment support");
+		return -EINVAL;
+	}
+	return 0;
+}
+
+int xdp_mprog_attach_link(struct net_device *dev, struct bpf_xdp_link *link,
+			  const union bpf_attr *attr,
+			  struct netlink_ext_ack *extack)
+{
+	enum bpf_xdp_mode mode = dev_xdp_mode(dev, link->flags);
+	struct bpf_mprog_entry *entry, *entry_new;
+	struct bpf_prog *prog = link->link.prog;
+	u32 flags = attr->link_create.flags;
+	struct xdp_mprog *chain;
+	bool new_chain;
+	int err;
+
+	if (link->flags != XDP_FLAGS_SKB_MODE &&
+	    link->flags != XDP_FLAGS_DRV_MODE) {
+		NL_SET_ERR_MSG(extack,
+			       "XDP multi links require SKB or native mode");
+		return -EINVAL;
+	}
+	if (mode == XDP_MODE_SKB && dev->type != ARPHRD_ETHER &&
+	    dev->type != ARPHRD_LOOPBACK) {
+		NL_SET_ERR_MSG(extack,
+			       "Generic XDP only supports Ethernet devices");
+		return -EOPNOTSUPP;
+	}
+	if (!dev_xdp_bpf_op(dev, mode)) {
+		NL_SET_ERR_MSG(extack,
+			       "Underlying driver does not support XDP in native mode");
+		return -EOPNOTSUPP;
+	}
+	if (flags & ~(BPF_F_BEFORE | BPF_F_AFTER | BPF_F_ID | BPF_F_LINK)) {
+		NL_SET_ERR_MSG(extack, "Invalid flags for XDP multi link");
+		return -EINVAL;
+	}
+
+	if (dev_xdp_prog(dev, mode)) {
+		NL_SET_ERR_MSG(extack,
+			       "Can't attach XDP multi link while an XDP program is attached");
+		return -EBUSY;
+	}
+	err = xdp_mprog_validate(dev, mode, prog, extack);
+	if (err)
+		return err;
+	err = dev_xdp_check_upper(dev, extack);
+	if (err)
+		return err;
+
+	chain = dev_xdp_mprog(dev, mode);
+	new_chain = !chain;
+	if (new_chain) {
+		chain = xdp_mprog_alloc();
+		if (!chain)
+			return -ENOMEM;
+	}
+
+	entry = rtnl_dereference(chain->entry);
+	err = bpf_mprog_attach(entry, &entry_new, prog, &link->link, NULL,
+			       flags, attr->link_create.xdp.relative_fd,
+			       attr->link_create.xdp.expected_revision);
+	if (err)
+		goto out_free;
+	xdp_mprog_commit(chain, entry, entry_new);
+	if (new_chain) {
+		err = xdp_mprog_install(dev, mode, chain, prog, extack);
+		if (err)
+			goto out_free;
+	}
+	bpf_prog_change_xdp(NULL, prog);
+	return 0;
+
+out_free:
+	if (new_chain)
+		bpf_prog_put(chain->wrapper);
+	return err;
+}
+
+void xdp_mprog_detach_link(struct net_device *dev, struct bpf_xdp_link *link)
+{
+	enum bpf_xdp_mode mode = dev_xdp_mode(dev, link->flags);
+	struct xdp_mprog *chain = dev_xdp_mprog(dev, mode);
+	struct bpf_mprog_entry *entry, *entry_new;
+
+	if (WARN_ON_ONCE(!chain))
+		return;
+	entry = rtnl_dereference(chain->entry);
+	if (WARN_ON_ONCE(bpf_mprog_detach(entry, &entry_new, link->link.prog,
+					  &link->link, 0, 0, 0)))
+		return;
+
+	xdp_mprog_commit(chain, entry, entry_new);
+	bpf_prog_change_xdp(link->link.prog, NULL);
+	if (!bpf_mprog_total(entry_new))
+		xdp_mprog_remove(dev, mode, chain);
+}
+
+int xdp_mprog_update_link(struct net_device *dev, struct bpf_xdp_link *link,
+			  struct bpf_prog *prog)
+{
+	enum bpf_xdp_mode mode = dev_xdp_mode(dev, link->flags);
+	struct xdp_mprog *chain = dev_xdp_mprog(dev, mode);
+	struct bpf_mprog_entry *entry, *entry_new;
+	int err;
+
+	err = xdp_mprog_validate(dev, mode, prog, NULL);
+	if (err)
+		return err;
+
+	entry = rtnl_dereference(chain->entry);
+	err = bpf_mprog_attach(entry, &entry_new, prog, &link->link,
+			       link->link.prog, BPF_F_REPLACE, 0, 0);
+	if (err)
+		return err;
+	xdp_mprog_commit(chain, entry, entry_new);
+	bpf_prog_change_xdp(link->link.prog, prog);
+	return 0;
+}
+
+void xdp_mprog_destroy(struct net_device *dev, enum bpf_xdp_mode mode)
+{
+	struct xdp_mprog *chain = dev_xdp_mprog(dev, mode);
+	struct bpf_mprog_entry *entry;
+	const struct bpf_mprog_fp *fp;
+	struct bpf_xdp_link *link;
+	struct bpf_mprog_cp *cp;
+	struct bpf_tuple tuple;
+
+	if (!chain)
+		return;
+
+	entry = rtnl_dereference(chain->entry);
+	bpf_mprog_foreach_tuple(entry, fp, cp, tuple) {
+		link = container_of(tuple.link, struct bpf_xdp_link, link);
+		link->dev = NULL;
+	}
+	xdp_mprog_remove(dev, mode, chain);
+}
diff --git a/net/core/xdp_mprog.h b/net/core/xdp_mprog.h
new file mode 100644
index 000000000000..74de28f7ac6b
--- /dev/null
+++ b/net/core/xdp_mprog.h
@@ -0,0 +1,75 @@
+/* SPDX-License-Identifier: GPL-2.0-or-later */
+#ifndef _NET_CORE_XDP_MPROG_H
+#define _NET_CORE_XDP_MPROG_H
+
+#include <linux/bpf.h>
+#include <linux/netdevice.h>
+#include <linux/rtnetlink.h>
+
+#include "dev.h"
+
+struct bpf_xdp_link {
+	struct bpf_link link;
+	struct net_device *dev; /* protected by rtnl_lock, no refcnt held */
+	int flags;
+};
+
+static inline struct xdp_mprog *dev_xdp_mprog(struct net_device *dev,
+					      enum bpf_xdp_mode mode)
+{
+	return dev->xdp_state[mode].mprog;
+}
+
+static inline bool bpf_xdp_link_is_multi(const struct bpf_link *link)
+{
+	return link->attach_type == BPF_XDP_INGRESS;
+}
+
+#ifdef CONFIG_BPF_SYSCALL
+struct bpf_prog *xdp_mprog_wrapper(const struct xdp_mprog *chain);
+struct bpf_prog *xdp_mprog_dispatcher_prog(struct bpf_prog *prog);
+int xdp_mprog_attach_link(struct net_device *dev, struct bpf_xdp_link *link,
+			  const union bpf_attr *attr,
+			  struct netlink_ext_ack *extack);
+void xdp_mprog_detach_link(struct net_device *dev, struct bpf_xdp_link *link);
+int xdp_mprog_update_link(struct net_device *dev, struct bpf_xdp_link *link,
+			  struct bpf_prog *prog);
+void xdp_mprog_destroy(struct net_device *dev, enum bpf_xdp_mode mode);
+#else
+static inline struct bpf_prog *xdp_mprog_wrapper(const struct xdp_mprog *chain)
+{
+	return NULL;
+}
+
+static inline struct bpf_prog *xdp_mprog_dispatcher_prog(struct bpf_prog *prog)
+{
+	return prog;
+}
+
+static inline int xdp_mprog_attach_link(struct net_device *dev,
+					struct bpf_xdp_link *link,
+					const union bpf_attr *attr,
+					struct netlink_ext_ack *extack)
+{
+	return -EOPNOTSUPP;
+}
+
+static inline void xdp_mprog_detach_link(struct net_device *dev,
+					 struct bpf_xdp_link *link)
+{
+}
+
+static inline int xdp_mprog_update_link(struct net_device *dev,
+					struct bpf_xdp_link *link,
+					struct bpf_prog *prog)
+{
+	return -EOPNOTSUPP;
+}
+
+static inline void xdp_mprog_destroy(struct net_device *dev,
+				     enum bpf_xdp_mode mode)
+{
+}
+#endif
+
+#endif
diff --git a/tools/include/uapi/linux/bpf.h b/tools/include/uapi/linux/bpf.h
index 4cc342c8163a..ce27aaa8bd68 100644
--- a/tools/include/uapi/linux/bpf.h
+++ b/tools/include/uapi/linux/bpf.h
@@ -1212,6 +1212,7 @@ enum bpf_attach_type {
 	BPF_TRACE_FENTRY_MULTI,
 	BPF_TRACE_FEXIT_MULTI,
 	BPF_TRACE_FSESSION_MULTI,
+	BPF_XDP_INGRESS,
 	__MAX_BPF_ATTACH_TYPE
 };
 
@@ -1973,6 +1974,14 @@ union bpf_attr {
 				};
 				__u64		expected_revision;
 			} netkit;
+			struct {
+				union {
+					__u32	relative_fd;
+					__u32	relative_id;
+				};
+				__u32		mode;
+				__u64		expected_revision;
+			} xdp;
 			struct {
 				union {
 					__u32	relative_fd;
@@ -3186,11 +3195,12 @@ union bpf_attr {
  * 		but this is only implemented for native XDP (with driver
  * 		support) as of this writing).
  *
- * 		The lower two bits of *flags* are used as the return code if
+ * 		The lower three bits of *flags* are used as the return code if
  * 		the map lookup fails. This is so that the return value can be
- * 		one of the XDP program return codes up to **XDP_TX**, as chosen
- * 		by the caller. The higher bits of *flags* can be set to
- * 		BPF_F_BROADCAST or BPF_F_EXCLUDE_INGRESS as defined below.
+ * 		one of the XDP program return codes up to **XDP_TX**, or
+ * 		**XDP_NEXT**, as chosen by the caller. The higher bits of
+ * 		*flags* can be set to BPF_F_BROADCAST or BPF_F_EXCLUDE_INGRESS
+ * 		as defined below.
  *
  * 		With BPF_F_BROADCAST the packet will be broadcasted to all the
  * 		interfaces in the map, with BPF_F_EXCLUDE_INGRESS the ingress
@@ -3199,8 +3209,8 @@ union bpf_attr {
  * 		See also **bpf_redirect**\ (), which only supports redirecting
  * 		to an ifindex, but doesn't require a map to do so.
  * 	Return
- * 		**XDP_REDIRECT** on success, or the value of the two lower bits
- * 		of the *flags* argument on error.
+ * 		**XDP_REDIRECT** on success, or the value of the three lower
+ * 		bits of the *flags* argument on error.
  *
  * long bpf_sk_redirect_map(struct sk_buff *skb, struct bpf_map *map, u32 key, u64 flags)
  * 	Description
@@ -6761,9 +6771,11 @@ struct bpf_xdp_sock {
 #define XDP_PACKET_HEADROOM 256
 
 /* User return codes for XDP prog type.
- * A valid XDP program must return one of these defined values. All other
- * return codes are reserved for future use. Unknown return codes will
- * result in packet drops and a warning via bpf_warn_invalid_xdp_action().
+ * A valid XDP program must return one of these defined values. XDP_NEXT is
+ * only valid for programs attached through BPF_XDP_INGRESS and is treated as
+ * an unknown return code elsewhere. All other return codes are reserved for
+ * future use. Unknown return codes will result in packet drops and a warning
+ * via bpf_warn_invalid_xdp_action().
  */
 enum xdp_action {
 	XDP_ABORTED = 0,
@@ -6771,6 +6783,7 @@ enum xdp_action {
 	XDP_PASS,
 	XDP_TX,
 	XDP_REDIRECT,
+	XDP_NEXT,
 };
 
 /* user accessible metadata for XDP packet hook
-- 
2.47.3

