Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796992520;
	b=Kdiql3Bie6IRC/tQFRQ2FMNpUkcrysSFMqrnS26+W8/YYHB3wDnMNCrx9Yel3MJm5Vwj
	 grE/UFcfOdJcYQfFrlxbZ6CMX7MC5AgGMBVRQPUzUQzG9KkkosHJ6jCKswTQ6f5upPWH8
	 t+upiEYfPPoov6fjWARHshJoMpStOpLZV9m8zrahB1gTCq4zn/x1ttzrb/CjRPV98yZUo
	 jGzS8qBMTlpjLprnjkgCb3UFW+qiTzVlNrfFktMhVisB2//tytQim4nmr9EyOr/M4rGtN
	 6SKpj8sNGaufxZWVy+rdccXJYqS5O+vTXo+xqXsx5ey8R5Gy/F7r7oSgJehf/7nrjqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796992520;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=rHSy5cdGAShF9rnefHtpVgrxvHQKjZkKBHL1Zhf8IrI=;
	b=AekWYB6uy3iVFdtMu72ftxsyByavdWzo7va7aIP8AAWhEQlF41T4yLbKvr2b+c47EWgS
	 AjJZGkUcJUalSLFrZBmasTRMIzCZByiOfNPaELKMuKmd4gGPjKKL5N2WT4w5ex/uM/+g9
	 rAs69Rqg5RUZ7inovgjIC+F2fRhAbxiG07h3ULrqveHRkHdgYsCCp1fF4fHhFz50DzTol
	 SXLb9r0hPlxxslRGspB09DA3SulEa0u9TsD8tB5chd93SoYuISwVu7xW83p69QDgrnQZk
	 TXa6CKZ7gAzPpAJq2tj2NeyehtZT1hwcp3bBRZEkfkbPSnukwVwzGvNo3cjRPwQ2/vA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=blackwall.org;
	spf=none smtp.mailfrom=blackwall.org;
	dkim=pass header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=YNRvpKpF;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB65B606A692
	for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 12:35:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB65B606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=blackwall.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=blackwall.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=YNRvpKpF
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bb5b8ef642so8835205e9.1
        for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 04:35:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blackwall.org; s=google; t=1796992518; x=1797597318; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rHSy5cdGAShF9rnefHtpVgrxvHQKjZkKBHL1Zhf8IrI=;
        b=YNRvpKpFysypTNbZVVRYX5R5s6mKDMPTDjmxImiGb/aYO64vGntuqpgfNDZw5kf7Pw
         dvvtUND5sQjDpz5W0ItSn2o6vqQsx5Bbsn7S8UCYQO97VkqMDpK9S5X48IMHqYyvCTfp
         FYCLIvk/5L6v7UdMQH+Ut9XQPhEmmBUAtahD2086cHg++gTekqKV5PE/JGqEBZdQ72yR
         Tu28zjnv/a0ExVJbFcVmoG0dymPSVvgiUSh1AMIxh1Ri6n5RfOGvI5H/aTqxWLlnxKp2
         SRKtc2l34dCK/ahLqsEbybWgSFVoWT1t6w9grgFWtGay2/4ZhjovY5iEbrt0Tfcr65hP
         4UTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796992518; x=1797597318;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rHSy5cdGAShF9rnefHtpVgrxvHQKjZkKBHL1Zhf8IrI=;
        b=fsN1BUTNP//EbEtPhXrmITM+W8cU1hQSxib5pGl3zV7rNqoYMUzLsj/AMm0IlCZgGN
         KxYe64hCLIl+he4x/qKk/iEx3TYAI9DPj0ozFE6hwxGl9hf+MqIDT1PAOzyc/UNbZjoX
         EjB5ebgnCyMHWQLz7lUpHi2kVydw+B+4qmjVfKkazJ1jXu4DKOEUVIprpFEaMN1PGBng
         biAJkDiWN5dYsIwpDg/iF/DCGGUkdZA206+l30PsxqWdxUYlMRUokqQwVOxeANG9U7zX
         MKYaNJUgpveAtpm3hctzRT/bW95exsDoqmf9MwxjFHK+CQxJ1pWYbgxSjSnsDKklCuEL
         ioRw==
X-Gm-Message-State: APuU4Z/hnCE972F6ye20bnF+/7hK5lM0SJDZqijGWIavP+OsblLq8bWv
	ENtY1MrCRwVlRppU6StIxDh0j9h3RkU1a22yu1b7SOwfxqB7nEeD+5JSLjTEHfTjl73UL4+MavI
	Pz1PU9Lg=
X-Gm-Gg: AZFdTZe5jOmH9oOmabBjuoZKFeEvr7KCvs2FsbzbA6sydiJVa6yHsv+VJFuuo5+ASFf
	tfrP1LZbo0R3xuCxeuFJFELEgS6PEOTH1ZfhpLnrsW5ex/l1hYP2/ntteiLNay4f8Oet38bclnW
	MSx3e1URC6JTi5hyU/yaen6VEu08/pjIvUssHZ0CAGwgn7LSjLK6x7QuQqkzMOAE5LHHSqlEhtA
	klcnzkhOZKaogjyJy1uRd8QDu1ocwG28bWqwD0eKPQL+LtG23PohK+T8/9FIXh6HTq9nwdrB65s
	s0hMBBKvxRP+51V1Qfm5dgpG9Uy+dTzKJ3ZHvgPKi6mCFQ2umdxN9zMQ33CA4VxMQFk2miS/yhT
	DOn7m+SyxNlsvz0AghobAewCt/34e4TU4CRcV8fgJMMQ62YX906iSZnJ+dWIHAuBDulB4+X9Ntd
	b7Rqp/oojGPmnY/77G5cXYD67MsFs2Pqn17zcppQLw4wLkjQoAy/EIizIhcg199reaCdq3mu2jl
	D/BjaIfI1Fg6wt7avfWat9Xmmj4UEgyDgkYIdgvc484TMtuwiv0plTDHhw5t53GkU07bt0eKm26
	Q16CqZ6PJIhLC8YbdwfKM3jf1OH3AjcC0fldji6C9Xw2C/KFgM4=
X-Received: by 2002:a05:600c:45d5:b0:4bb:7bee:5496 with SMTP id 5b1f17b1804b1-4bc27a12d52mr48777745e9.13.1796992518004;
        Fri, 11 Dec 2026 04:35:18 -0800 (PST)
Received: from localhost (78-154-14-127.ip.btc-net.bg. [78.154.14.127])
        by smtp.gmail.com with UTF8SMTPSA id ffacd0b85a97d-4e3418b3661sm5545993f8f.20.2026.12.11.04.35.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 04:35:16 -0800 (PST)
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
Subject: [PATCH bpf-next 13/15] bpftool: show XDP multi attachments
Date: Fri, 11 Dec 2026 14:30:42 +0200
Message-ID: <20261211123044.4037985-14-razor@blackwall.org>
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

Show the attach type and mode of XDP links, and list XDP multi
attachments per device and mode in bpftool net, skipping devices whose
only attachment is the legacy program already shown in the xdp section.
Leave devices with only multi links out of the xdp section, which would
otherwise show them without a program.

For example, with a native legacy program and three native multi links
on veth0, xdp_monitor attached last with BPF_F_BEFORE xdp_ddos, and a
generic multi link on veth1:

  $ bpftool net show
  xdp:
  veth0(12) driver id 13

  xdp_multi:
  veth1(11) xdp_ingress/generic xdp_sample prog_id 12 link_id 6
  veth0(12) xdp_ingress/driver xdp_monitor prog_id 9 link_id 5
  veth0(12) xdp_ingress/driver xdp_ddos prog_id 10 link_id 3
  veth0(12) xdp_ingress/driver xdp_lb prog_id 11 link_id 4
  veth0(12) xdp_ingress/driver xdp_firewall prog_id 13 prog_flags 1
  [...]

  $ bpftool link show
  [...]
  5: xdp  prog 9
          ifindex veth0(12)  attach_type xdp_ingress  mode driver
          pids loader(340)
  6: xdp  prog 12
          ifindex veth1(11)  attach_type xdp_ingress  mode generic
          pids loader(340)

Signed-off-by: Nikolay Aleksandrov <razor@blackwall.org>
---
Notes to Sashiko:
 - An ifindex reused between the netlink dump and the query can show a
   new device's links under the old name. Pre-existing display race,
   same as __show_dev_tc_bpf() for tcx and netkit.

 .../bpftool/Documentation/bpftool-link.rst    |  5 +++
 .../bpf/bpftool/Documentation/bpftool-net.rst | 18 ++++++----
 tools/bpf/bpftool/link.c                      | 34 +++++++++++++++++--
 tools/bpf/bpftool/net.c                       | 30 ++++++++++++++--
 tools/bpf/bpftool/netlink_dumper.c            |  3 +-
 5 files changed, 77 insertions(+), 13 deletions(-)

diff --git a/tools/bpf/bpftool/Documentation/bpftool-link.rst b/tools/bpf/bpftool/Documentation/bpftool-link.rst
index 6f09d4405ed8..6b5db55bbac7 100644
--- a/tools/bpf/bpftool/Documentation/bpftool-link.rst
+++ b/tools/bpf/bpftool/Documentation/bpftool-link.rst
@@ -41,6 +41,11 @@ bpftool link { show | list } [*LINK*]
     Output will start with link ID followed by link type and zero or more named
     attributes, some of which depend on type of link.
 
+    XDP links report their attach type and, while attached, their interface
+    and mode on kernels that supply this information. Multi links use the
+    **xdp_ingress** attach type. Use **bpftool net show** to see a multi
+    link's position in the chain.
+
     Since Linux 5.8 bpftool is able to discover information about processes
     that hold open file descriptors (FDs) against BPF links. On such kernels
     bpftool will automatically emit this information as well.
diff --git a/tools/bpf/bpftool/Documentation/bpftool-net.rst b/tools/bpf/bpftool/Documentation/bpftool-net.rst
index 22da07087e42..e060632ce56e 100644
--- a/tools/bpf/bpftool/Documentation/bpftool-net.rst
+++ b/tools/bpf/bpftool/Documentation/bpftool-net.rst
@@ -50,13 +50,17 @@ bpftool net { show | list } [ dev *NAME* ]
     tools, e.g., iproute2.
 
     The current output will start with all xdp program attachments, followed by
-    all tcx, netkit, then tc class/qdisc bpf program attachments, then
-    flow_dissector and finally netfilter programs. Both xdp programs and
-    tcx/netkit/tc programs are ordered based on ifindex number. If multiple bpf
-    programs attached to the same networking device through **tc**, the order
-    will be first all bpf programs attached to tcx, netkit, then tc classes,
-    then all bpf programs attached to non clsact qdiscs, and finally all bpf
-    programs attached to root and clsact qdisc.
+    xdp multi attachments, all tcx, netkit, then tc class/qdisc bpf program
+    attachments, then flow_dissector and finally netfilter programs. Both xdp
+    programs and tcx/netkit/tc programs are ordered based on ifindex number. If
+    multiple bpf programs attached to the same networking device through **tc**,
+    the order will be first all bpf programs attached to tcx, netkit, then tc
+    classes, then all bpf programs attached to non clsact qdiscs, and finally
+    all bpf programs attached to root and clsact qdisc.
+
+    XDP multi attachments are listed in execution order. A legacy program that
+    runs after the multi links is included, with **BPF_XDP_LEGACY_PROG** (1) in
+    its **prog_flags**.
 
 bpftool net attach *ATTACH_TYPE* *PROG* dev *NAME* [ overwrite | prepend ]
     Attach bpf program *PROG* to network interface *NAME* with type specified
diff --git a/tools/bpf/bpftool/link.c b/tools/bpf/bpftool/link.c
index 546b9e257ce7..0e987c166fb0 100644
--- a/tools/bpf/bpftool/link.c
+++ b/tools/bpf/bpftool/link.c
@@ -3,6 +3,7 @@
 
 #include <errno.h>
 #include <linux/err.h>
+#include <linux/if_link.h>
 #include <linux/netfilter.h>
 #include <linux/netfilter_arp.h>
 #include <linux/perf_event.h>
@@ -579,6 +580,20 @@ show_perf_event_event_json(struct bpf_link_info *info, json_writer_t *wtr)
 		free((void *)perf_config);
 }
 
+static const char *xdp_mode_name(__u32 mode)
+{
+	switch (mode) {
+	case XDP_FLAGS_SKB_MODE:
+		return "generic";
+	case XDP_FLAGS_DRV_MODE:
+		return "driver";
+	case XDP_FLAGS_HW_MODE:
+		return "offload";
+	default:
+		return NULL;
+	}
+}
+
 static int show_link_close_json(int fd, struct bpf_link_info *info)
 {
 	struct bpf_prog_info prog_info;
@@ -641,9 +656,17 @@ static int show_link_close_json(int fd, struct bpf_link_info *info)
 		jsonw_uint_field(json_wtr, "map_id", info->sockmap.map_id);
 		show_link_attach_type_json(info->sockmap.attach_type, json_wtr);
 		break;
-	case BPF_LINK_TYPE_XDP:
+	case BPF_LINK_TYPE_XDP: {
+		const char *mode = xdp_mode_name(info->xdp.mode);
+
 		show_link_ifindex_json(info->xdp.ifindex, json_wtr);
+		if (info->xdp.attach_type)
+			show_link_attach_type_json(info->xdp.attach_type,
+						   json_wtr);
+		if (mode)
+			jsonw_string_field(json_wtr, "mode", mode);
 		break;
+	}
 	case BPF_LINK_TYPE_STRUCT_OPS:
 		jsonw_uint_field(json_wtr, "map_id",
 				 info->struct_ops.map_id);
@@ -1087,10 +1110,17 @@ static int show_link_close_plain(int fd, struct bpf_link_info *info)
 		printf("map_id %u  ", info->sockmap.map_id);
 		show_link_attach_type_plain(info->sockmap.attach_type);
 		break;
-	case BPF_LINK_TYPE_XDP:
+	case BPF_LINK_TYPE_XDP: {
+		const char *mode = xdp_mode_name(info->xdp.mode);
+
 		printf("\n\t");
 		show_link_ifindex_plain(info->xdp.ifindex);
+		if (info->xdp.attach_type)
+			show_link_attach_type_plain(info->xdp.attach_type);
+		if (mode)
+			printf("mode %s  ", mode);
 		break;
+	}
 	case BPF_LINK_TYPE_KPROBE_MULTI:
 		show_kprobe_multi_plain(info);
 		break;
diff --git a/tools/bpf/bpftool/net.c b/tools/bpf/bpftool/net.c
index dba28755d284..9e493003c084 100644
--- a/tools/bpf/bpftool/net.c
+++ b/tools/bpf/bpftool/net.c
@@ -461,8 +461,9 @@ static int __show_dev_tc_bpf_name(__u32 id, char *name, size_t len)
 	return ret;
 }
 
-static void __show_dev_tc_bpf(const struct ip_devname_ifindex *dev,
-			      const enum bpf_attach_type loc)
+static void __show_dev_mprog(const struct ip_devname_ifindex *dev,
+			     const enum bpf_attach_type loc,
+			     __u32 query_flags, const char *kind)
 {
 	__u32 prog_flags[64] = {}, link_flags[64] = {}, i, j;
 	__u32 prog_ids[64] = {}, link_ids[64] = {};
@@ -475,15 +476,19 @@ static void __show_dev_tc_bpf(const struct ip_devname_ifindex *dev,
 	optq.link_ids = link_ids;
 	optq.link_attach_flags = link_flags;
 	optq.count = ARRAY_SIZE(prog_ids);
+	optq.query_flags = query_flags;
 
 	ret = bpf_prog_query_opts(dev->ifindex, loc, &optq);
 	if (ret)
 		return;
+	if (loc == BPF_XDP_INGRESS && optq.count == 1 &&
+	    (prog_flags[0] & BPF_XDP_LEGACY_PROG))
+		return;
 	for (i = 0; i < optq.count; i++) {
 		NET_START_OBJECT;
 		NET_DUMP_STR("devname", "%s", dev->devname);
 		NET_DUMP_UINT("ifindex", "(%u)", (unsigned int)dev->ifindex);
-		NET_DUMP_STR("kind", " %s", attach_loc_strings[loc]);
+		NET_DUMP_STR("kind", " %s", kind);
 		ret = __show_dev_tc_bpf_name(prog_ids[i], prog_name,
 					     sizeof(prog_name));
 		if (!ret)
@@ -514,6 +519,20 @@ static void __show_dev_tc_bpf(const struct ip_devname_ifindex *dev,
 	}
 }
 
+static void __show_dev_tc_bpf(const struct ip_devname_ifindex *dev,
+			      const enum bpf_attach_type loc)
+{
+	__show_dev_mprog(dev, loc, 0, attach_loc_strings[loc]);
+}
+
+static void show_dev_xdp_multi(const struct ip_devname_ifindex *dev)
+{
+	__show_dev_mprog(dev, BPF_XDP_INGRESS, XDP_FLAGS_SKB_MODE,
+			 "xdp_ingress/generic");
+	__show_dev_mprog(dev, BPF_XDP_INGRESS, XDP_FLAGS_DRV_MODE,
+			 "xdp_ingress/driver");
+}
+
 static void show_dev_tc_bpf(struct ip_devname_ifindex *dev)
 {
 	__show_dev_tc_bpf(dev, BPF_TCX_INGRESS);
@@ -967,6 +986,11 @@ static int do_show(int argc, char **argv)
 	NET_END_ARRAY("\n");
 
 	if (!ret) {
+		NET_START_ARRAY("xdp_multi", "%s:\n");
+		for (i = 0; i < dev_array.used_len; i++)
+			show_dev_xdp_multi(&dev_array.devices[i]);
+		NET_END_ARRAY("\n");
+
 		NET_START_ARRAY("tc", "%s:\n");
 		for (i = 0; i < dev_array.used_len; i++) {
 			show_dev_tc_bpf(&dev_array.devices[i]);
diff --git a/tools/bpf/bpftool/netlink_dumper.c b/tools/bpf/bpftool/netlink_dumper.c
index 0a3c7e96c797..6006ba0848cb 100644
--- a/tools/bpf/bpftool/netlink_dumper.c
+++ b/tools/bpf/bpftool/netlink_dumper.c
@@ -39,7 +39,8 @@ static int do_xdp_dump_one(struct nlattr *attr, unsigned int ifindex,
 		return 0;
 
 	mode = libbpf_nla_getattr_u8(tb[IFLA_XDP_ATTACHED]);
-	if (mode == XDP_ATTACHED_NONE)
+	if (mode == XDP_ATTACHED_NONE ||
+	    (mode != XDP_ATTACHED_MULTI && !tb[IFLA_XDP_PROG_ID]))
 		return 0;
 
 	NET_START_OBJECT;
-- 
2.47.3

