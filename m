Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796992510;
	b=uOCWxCEv9AII/f613fXA7+XssX26pclJMVBA2QzOLrbIA6tKjVXNOkx04OSw0YrTNtUE
	 Eng0MdJslbnRWOpme0n5lZnuOdjXhfVZtXxBfywonAAbi/MkYh2mhK8/lSnN9KO4D1gw1
	 89HWK82cjKa9HQcXV+YfL0fUEhucWnWARiYF5QAN522OfIkU4tzzPt3BwQAyUJJUSjAsQ
	 1be6CJiQx2dAZleIJYq7cGxCIEU8y5D1Lrd+Ycqz4gNUF4haPpmZRhruC2Uy2UHEwfdMJ
	 au66LK+FHxly7HdnlbY3NTqPeohNUyAKyl3/BEpDWTrC3wBfNIwOcokfoozoi78X8XQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796992510;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=hHkibaWeKLzYL4EniGxWLODNelmfuHi19MSmlWuI99k=;
	b=haUlpJ98Wu4+d/XGFciP6FG3OuZNLPkbR2nsIaD7mkkUazEuayFH6LHzNKFbo3uR5woc
	 s8+Eenm20q7X3AT/usVMOpBUmGGD9UVfbYNn2dL1m2GH/azuRNpU+2tAPmMdExrQeRd9F
	 ue1Vy+lRwN0dMU13ZYuGlQN+mBMIKYLp1soqh/Z2NVmAcAsTCk2gbad9kr1C3wzACSVe0
	 AsBPU7iYUVPCTwXLCS89B/dpuZvIV5Yl3s+JwwSoOTk21c4/SpaZHvmYcPgaXU5NZKTGl
	 4vIF4/bNpgQjHeY36jY+kRJaBxBjurlpd4M/alNYC5CJfB7kHgTJLh6yddnPYwh7mLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=blackwall.org;
	spf=none smtp.mailfrom=blackwall.org;
	dkim=pass header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=JsFiybZM;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52421606A6B8
	for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 12:35:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52421606A6B8
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=blackwall.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=blackwall.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=JsFiybZM
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bb6adaf0f1so6770375e9.0
        for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 04:35:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blackwall.org; s=google; t=1796992508; x=1797597308; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hHkibaWeKLzYL4EniGxWLODNelmfuHi19MSmlWuI99k=;
        b=JsFiybZMl/+YLi9qWj0HfhIqOTlK5bdeHMJkmghKHTTNK0v8Zrn6lcrjYr5A02HdNW
         AsnK8qWn63ERKhnKxWQMwujiEJVF+dFTWhGgZ/KhJOZth5spmGNG7gMsNdXrKMaDdPBr
         Qc37pX4sDHManfU7zPIWVspkPIiNHKiFijAgkbeJcIjumqCiOT1NbXkEGI/rxXg1734S
         8slvEzLCez6T/Lpgtq3Epg+8nXHusWSmbN2Dgi7Y/xMjUm39eHAVFA1yjntBL1qohuVo
         q/hpBeGKZFJTdTGV+1gUFdpcYcwoIRsmpFDXspuzRxCr8Yrzt2VaE3T6yFlLgf/VEk91
         kF6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796992508; x=1797597308;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hHkibaWeKLzYL4EniGxWLODNelmfuHi19MSmlWuI99k=;
        b=ldpLAIp4KIpLxUpvjlgFAuzCHTYbnX/Zd54ioc/9bjx4nj/+I0RCs1/yyT4b//9APu
         i7tBFtHFGXYcwyMHrrFBBENxc2xACWRU7a5R41WF4RL8nl9evBp0cy6Un2ACqDPLp5Ip
         zUaLnNTEE3aspkWfMRAu1qPjC+pcpTkmVdF7185DV1Cjv466iP4koxZ2dAVozoOpF1DA
         ajGdIYkMH2grZNskOI9gvTJVLB2v9Bzt8tHPxWgMNAakso9Ei8xXyQELdyrCkBnMZmiW
         5/idIZVhj7cB1uWMeizu2/RGzvLeuBId3PbkZGZiRW8XrLEFE/fs8QqhKeUcmLcETVUV
         xIHg==
X-Gm-Message-State: APuU4Z+GPedznUQ+4MbfqOIalDtm8SJa11USkZm+lY0QO+XML+6Km3aW
	ftrlBh5U7+0k3nU10x/6jloxPsd2IRENXodQvpwYsl73cQxQ3ahZGV7ktyasiIec37by8NPnKEK
	rvEJMLsI=
X-Gm-Gg: AZFdTZdxJkeCpVKd/hO8+UI7SIoNdaKZY9R3U9J0HOSy3FWaE8pEa3tsA29aog4dU+h
	FJ91hdVoy6Nth4Nb6Vmd5dQZDXLbSRioSwR71i7Ky8ZH3RXEQagjQr0HVgei//orge1J3Tmn9e/
	WceC7ezYID9QByxIQw78hdPER7LabeTV8o2k47um5ZnwulHsh+IBcGqivBtZKJNUlX+AOnIYuVG
	WBDfKvdFyvSR4F30jqw6U/LjO54O8vC22KVqd0X/OheoquvQH11xcksFSQ+RJu/m/MVIdAgRT7H
	DzBEU2Bkg3Ef79Zu0BzoHJwoVoaOW6bAL2Zsvtrl7/AhhJ+kv0VrfW+yOep/shrpNWUGg29Zq7w
	iGnH/d7+TqADJZyGw0ahj6EPwUoYXgHqQ9WwQv5sHvaxMLtckXpixGzDHchBlcuCbvTGQNRXnz7
	JK8h3+1+mpoCCpyZl5yjJ32cqigPhWmFlQ5CpzVrJcORLq71/ChXVBa9KXr+PpRqd1DSUKdy8Os
	iLj6L9awd8+XT5vV2xYkZSK/AX9iBObVe1IqM4hEbM/JfXi+3qxIb9sKz1DBqQggqhWV07zzM2c
	1qSXiYiYqQdzTs4uhaNcZxpc27vcmh3JYKftkKaKZg0RTqwXxEc=
X-Received: by 2002:a05:600c:3b19:b0:4bb:b7a7:8377 with SMTP id 5b1f17b1804b1-4bc27a4d940mr46996685e9.32.1796992507505;
        Fri, 11 Dec 2026 04:35:07 -0800 (PST)
Received: from localhost (78-154-14-127.ip.btc-net.bg. [78.154.14.127])
        by smtp.gmail.com with UTF8SMTPSA id 5b1f17b1804b1-4bc2a4a86fcsm48350325e9.10.2026.12.11.04.35.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 04:35:07 -0800 (PST)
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
Subject: [PATCH bpf-next 07/15] net: support XDP multi links
Date: Fri, 11 Dec 2026 14:30:36 +0200
Message-ID: <20261211123044.4037985-8-razor@blackwall.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261211123044.4037985-1-razor@blackwall.org>
References: <20261211123044.4037985-1-razor@blackwall.org>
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
driver and stacked device supports multi links, and adding or removing
a link does not reconfigure the driver. A redirect requested by a
program that then returns XDP_NEXT is discarded, so the next program
never acts on a stale target.

For now a mode has either multi links or the single program attached
through netlink or a BPF_XDP link, called the legacy program. Attaching
one while the other is present fails with EBUSY. The next patch lets
them coexist.

Signed-off-by: Nikolay Aleksandrov <razor@blackwall.org>
---
Notes to Sashiko:
 - A driver refusing to remove the wrapper on the last link release
   leaves an empty chain installed (packets get XDP_PASS, the mode
   stays reported active). Link release cannot fail; the old BPF_XDP
   link path WARNs and leaves the real program running instead.
   Attaching and detaching again retries the removal.
 - The EBUSY exclusion between multi links and the legacy program is
   temporary and removed by the next patch.
 - A netlink XDP detach with only multi links attached succeeds and
   leaves the chain running. By design: netlink manages the legacy
   program only, and with none attached the detach is a no-op, as
   upstream when nothing is attached. Documented in xdp-multi.rst.
 - BPF_LINK_UPDATE does not run dev_xdp_check_upper(). By design: the
   upstream BPF_XDP link update does not either; only attach checks.

 MAINTAINERS                    |   1 +
 include/linux/filter.h         |   1 +
 include/linux/netdevice.h      |   2 +
 include/trace/events/xdp.h     |   3 +-
 include/uapi/linux/bpf.h       |  18 +-
 kernel/bpf/syscall.c           |   1 +
 net/core/Makefile              |   2 +-
 net/core/dev.c                 |  45 +++--
 net/core/filter.c              |  12 ++
 net/core/xdp_mprog.c           | 345 +++++++++++++++++++++++++++++++++
 net/core/xdp_mprog.h           |  69 +++++++
 tools/include/uapi/linux/bpf.h |  18 +-
 12 files changed, 497 insertions(+), 20 deletions(-)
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
index f17bc3fb8f09..e5ce41a61f24 100644
--- a/include/linux/filter.h
+++ b/include/linux/filter.h
@@ -1660,6 +1660,7 @@ int xdp_do_redirect_frame(struct net_device *dev,
 			  struct xdp_frame *xdpf,
 			  const struct bpf_prog *prog);
 void xdp_do_flush(void);
+void xdp_clear_redirect(void);
 
 void bpf_warn_invalid_xdp_action(const struct net_device *dev,
 				 const struct bpf_prog *prog, u32 act);
diff --git a/include/linux/netdevice.h b/include/linux/netdevice.h
index 81c6deb33f5b..ea1b74398de0 100644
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
index 4cc342c8163a..57dfbe6ae691 100644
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
@@ -6761,9 +6770,11 @@ struct bpf_xdp_sock {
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
@@ -6771,6 +6782,7 @@ enum xdp_action {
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
index 1b208b408506..6a11b4c85861 100644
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
@@ -10705,6 +10706,7 @@ static void dev_xdp_uninstall(struct net_device *dev)
 	ASSERT_RTNL();
 
 	for (mode = XDP_MODE_SKB; mode < __MAX_XDP_MODE; mode++) {
+		xdp_mprog_destroy(dev, mode);
 		prog = dev_xdp_prog(dev, mode);
 		if (!prog)
 			continue;
@@ -10748,6 +10750,12 @@ static int dev_xdp_replace_legacy(struct net_device *dev,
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
@@ -10878,7 +10886,11 @@ static void bpf_xdp_link_release(struct bpf_link *link)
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
@@ -10962,8 +10974,11 @@ static int bpf_xdp_link_update(struct bpf_link *link, struct bpf_prog *new_prog,
 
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
@@ -11012,7 +11027,10 @@ int bpf_xdp_link_attach(const union bpf_attr *attr, struct bpf_prog *prog,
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
@@ -11021,7 +11039,10 @@ int bpf_xdp_link_attach(const union bpf_attr *attr, struct bpf_prog *prog,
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
index b87e99ec7441..e6fd33aa17d8 100644
--- a/net/core/filter.c
+++ b/net/core/filter.c
@@ -4773,6 +4773,18 @@ __xdp_do_redirect_frame(struct bpf_redirect_info *ri, struct net_device *dev,
 	return err;
 }
 
+void xdp_clear_redirect(void)
+{
+	struct bpf_redirect_info *ri = bpf_net_ctx_get_ri();
+
+	WRITE_ONCE(ri->map, NULL);
+	ri->tgt_value = NULL;
+	ri->tgt_index = 0;
+	ri->map_type = BPF_MAP_TYPE_UNSPEC;
+	ri->map_id = 0;
+	ri->flags = 0;
+}
+
 int xdp_do_redirect(struct net_device *dev, struct xdp_buff *xdp,
 		    const struct bpf_prog *xdp_prog)
 {
diff --git a/net/core/xdp_mprog.c b/net/core/xdp_mprog.c
new file mode 100644
index 000000000000..bc59e6045b0b
--- /dev/null
+++ b/net/core/xdp_mprog.c
@@ -0,0 +1,345 @@
+// SPDX-License-Identifier: GPL-2.0-or-later
+
+#include <linux/bpf.h>
+#include <linux/bpf_mprog.h>
+#include <linux/filter.h>
+#include <linux/netdevice.h>
+#include <linux/rtnetlink.h>
+#include <net/net_namespace.h>
+
+#include "xdp_mprog.h"
+
+struct xdp_mprog_snapshot {
+	struct bpf_prog *progs[BPF_MPROG_MAX];
+	struct bpf_prog *image;
+	u32 count;
+};
+
+struct xdp_mprog {
+	struct xdp_mprog_snapshot snapshots[2];
+	const struct xdp_mprog_snapshot __rcu *active;
+	struct bpf_mprog_bundle bundle;
+	struct bpf_mprog_entry *entry;
+	struct bpf_prog *wrapper;
+};
+
+static const struct xdp_mprog_snapshot xdp_mprog_empty;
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
+	const struct xdp_mprog_snapshot *snapshot;
+	u32 act, i;
+
+	snapshot = rcu_dereference_check(chain->active,
+					 rcu_read_lock_bh_held());
+	if (snapshot->image && !static_branch_unlikely(&bpf_stats_enabled_key))
+		return __bpf_prog_run(snapshot->image, ctx,
+				      BPF_DISPATCHER_FUNC(xdp));
+	for (i = 0; i < snapshot->count; i++) {
+		act = __bpf_prog_run(snapshot->progs[i], ctx,
+				     BPF_DISPATCHER_FUNC(xdp));
+		if (act != XDP_NEXT)
+			return act;
+		xdp_clear_redirect();
+	}
+	return XDP_PASS;
+}
+
+struct bpf_prog *xdp_mprog_wrapper(const struct xdp_mprog *chain)
+{
+	return chain->wrapper;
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
+	chain->entry = &chain->bundle.a;
+	chain->wrapper = wrapper;
+	RCU_INIT_POINTER(chain->active, &xdp_mprog_empty);
+	return chain;
+}
+
+static struct xdp_mprog_snapshot *
+xdp_mprog_snapshot_build(struct xdp_mprog *chain, struct bpf_mprog_entry *entry)
+{
+	const struct xdp_mprog_snapshot *old = rtnl_dereference(chain->active);
+	struct bpf_mprog_jit_opts opts = {
+		.on_next = xdp_clear_redirect,
+		.next = XDP_NEXT,
+		.end = XDP_PASS,
+	};
+	struct xdp_mprog_snapshot *next;
+	const struct bpf_mprog_fp *fp;
+	struct bpf_prog *prog;
+
+	next = &chain->snapshots[old == &chain->snapshots[0]];
+	next->count = 0;
+	bpf_mprog_foreach_prog(entry, fp, prog)
+		next->progs[next->count++] = prog;
+	next->image = bpf_mprog_compile(next->progs, next->count, &opts);
+	return next;
+}
+
+static void xdp_mprog_publish(struct xdp_mprog *chain,
+			      const struct xdp_mprog_snapshot *next)
+{
+	const struct xdp_mprog_snapshot *old;
+
+	old = rcu_replace_pointer_rtnl(chain->active, next);
+	if (old != &xdp_mprog_empty)
+		synchronize_net();
+	bpf_prog_change_xdp(old->image, next->image);
+	if (old->image)
+		bpf_mprog_image_free(old->image);
+}
+
+static int xdp_mprog_install(struct net_device *dev, enum bpf_xdp_mode mode,
+			     struct xdp_mprog *chain,
+			     const struct xdp_mprog_snapshot *next,
+			     struct netlink_ext_ack *extack)
+{
+	u32 flags = mode == XDP_MODE_SKB ? XDP_FLAGS_SKB_MODE :
+					   XDP_FLAGS_DRV_MODE;
+	int err;
+
+	chain->wrapper->aux->xdp_has_frags = mode == XDP_MODE_DRV &&
+					    next->progs[0]->aux->xdp_has_frags;
+	/* RX can enter the wrapper before XDP_SETUP_PROG returns */
+	rcu_assign_pointer(chain->active, next);
+	err = dev_xdp_install(dev, mode, dev_xdp_bpf_op(dev, mode), extack,
+			      flags, chain->wrapper);
+	if (err) {
+		xdp_mprog_publish(chain, &xdp_mprog_empty);
+		return err;
+	}
+	bpf_prog_change_xdp(NULL, next->image);
+	dev->xdp_state[mode].mprog = chain;
+	return 0;
+}
+
+static void xdp_mprog_free(struct net_device *dev, enum bpf_xdp_mode mode,
+			   struct xdp_mprog *chain)
+{
+	xdp_mprog_publish(chain, &xdp_mprog_empty);
+	dev->xdp_state[mode].mprog = NULL;
+	bpf_prog_put(chain->wrapper);
+}
+
+static int xdp_mprog_uninstall(struct net_device *dev, enum bpf_xdp_mode mode,
+			       struct netlink_ext_ack *extack)
+{
+	int err;
+
+	err = dev_xdp_install(dev, mode, dev_xdp_bpf_op(dev, mode), extack, 0,
+			      NULL);
+	if (err)
+		netdev_warn(dev, "Failed to remove XDP multi wrapper: %d\n",
+			    err);
+	return err;
+}
+
+static void xdp_mprog_remove(struct net_device *dev, enum bpf_xdp_mode mode,
+			     struct xdp_mprog *chain)
+{
+	if (xdp_mprog_uninstall(dev, mode, NULL)) {
+		xdp_mprog_publish(chain, &xdp_mprog_empty);
+		return;
+	}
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
+	struct bpf_prog *prog = link->link.prog;
+	u32 flags = attr->link_create.flags;
+	struct xdp_mprog_snapshot *next;
+	struct bpf_mprog_entry *entry;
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
+	if (!ns_capable(dev_net(dev)->user_ns, CAP_NET_ADMIN))
+		return -EPERM;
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
+	err = bpf_mprog_attach(chain->entry, &entry, prog, &link->link, NULL,
+			       flags, attr->link_create.xdp.relative_fd,
+			       attr->link_create.xdp.expected_revision);
+	if (err)
+		goto out_free;
+
+	next = xdp_mprog_snapshot_build(chain, entry);
+	if (new_chain) {
+		err = xdp_mprog_install(dev, mode, chain, next, extack);
+		if (err)
+			goto out_free;
+	} else {
+		xdp_mprog_publish(chain, next);
+	}
+	chain->entry = entry;
+	bpf_mprog_commit(entry);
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
+	struct xdp_mprog_snapshot *next;
+	struct bpf_mprog_entry *entry;
+	bool empty;
+
+	if (WARN_ON_ONCE(!chain) ||
+	    WARN_ON_ONCE(bpf_mprog_detach(chain->entry, &entry, link->link.prog,
+					  &link->link, 0, 0, 0)))
+		return;
+
+	empty = !bpf_mprog_total(entry);
+	if (!empty) {
+		next = xdp_mprog_snapshot_build(chain, entry);
+		xdp_mprog_publish(chain, next);
+	}
+	chain->entry = entry;
+	bpf_mprog_commit(entry);
+	if (empty)
+		xdp_mprog_remove(dev, mode, chain);
+}
+
+int xdp_mprog_update_link(struct net_device *dev, struct bpf_xdp_link *link,
+			  struct bpf_prog *prog)
+{
+	enum bpf_xdp_mode mode = dev_xdp_mode(dev, link->flags);
+	struct xdp_mprog *chain = dev_xdp_mprog(dev, mode);
+	struct xdp_mprog_snapshot *next;
+	struct bpf_mprog_entry *entry;
+	int err;
+
+	err = xdp_mprog_validate(dev, mode, prog, NULL);
+	if (err)
+		return err;
+
+	err = bpf_mprog_attach(chain->entry, &entry, prog, &link->link,
+			       link->link.prog, BPF_F_REPLACE, 0, 0);
+	if (err)
+		return err;
+	next = xdp_mprog_snapshot_build(chain, entry);
+	xdp_mprog_publish(chain, next);
+	chain->entry = entry;
+	bpf_mprog_commit(entry);
+	return 0;
+}
+
+void xdp_mprog_destroy(struct net_device *dev, enum bpf_xdp_mode mode)
+{
+	struct xdp_mprog *chain = dev_xdp_mprog(dev, mode);
+	const struct bpf_mprog_fp *fp;
+	struct bpf_xdp_link *link;
+	struct bpf_mprog_cp *cp;
+	struct bpf_tuple tuple;
+
+	if (!chain)
+		return;
+
+	bpf_mprog_foreach_tuple(chain->entry, fp, cp, tuple) {
+		link = container_of(tuple.link, struct bpf_xdp_link, link);
+		link->dev = NULL;
+	}
+	if (xdp_mprog_uninstall(dev, mode, NULL))
+		bpf_prog_change_xdp(chain->wrapper, NULL);
+	xdp_mprog_free(dev, mode, chain);
+}
diff --git a/net/core/xdp_mprog.h b/net/core/xdp_mprog.h
new file mode 100644
index 000000000000..f08e27bd1b8f
--- /dev/null
+++ b/net/core/xdp_mprog.h
@@ -0,0 +1,69 @@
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
index 4cc342c8163a..57dfbe6ae691 100644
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
@@ -6761,9 +6770,11 @@ struct bpf_xdp_sock {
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
@@ -6771,6 +6782,7 @@ enum xdp_action {
 	XDP_PASS,
 	XDP_TX,
 	XDP_REDIRECT,
+	XDP_NEXT,
 };
 
 /* user accessible metadata for XDP packet hook
-- 
2.47.3

