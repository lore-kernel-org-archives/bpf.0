Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797196440;
	b=nFNl0tdIzNghuWqpX8/dBHGpSfUSr3QUuLn/4NZsN7OXsn3tQ8yR7zNXC1DwYKRAX7vN
	 FWt4hl4B1BOQEAWQHSNKW+lFDHCfadfDIs1H8h/1DaD4f4WxSUIg616OTQbm3hCRKFJxz
	 NQSitcdyHKSvJnvYIqyE+i+X00jZAdfkdFwLUfoHA/7GYshXXqalGoNna/dzJ21lsttlg
	 hM4izvBfAY7p87P/vt+AAgnsUTMfIJEt47qXvoRakODUwf3kezXYGbNe5ss/cZtbA8gY+
	 rQ+/4N0G9ekjiGw5x6gJFuJXZO+puHOUOKFXBKF1NGIGjCLqdZDeodUtjrFZzuOg7zQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797196440;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=A1p6RKgBcq/wIl3EbtDtNTol4HXI0BnQv6B975ubHok=;
	b=OuUvovNzxWpGvkUMSq9Kui6VioxJMKoIGsPBe8YZWsISjxmNqGMyeUI38/BkitpfCJN0
	 S+TA0saaMLEvGXng09oAXF6RLtWYI4N2NncW9JOFaPS0V/muxo/taVyqPppV3xcjgcTZI
	 aHoV2mf+FrPnk5mtewhYJB1iweov9QcpTzNNaYNhCZhP/rtBHNGL/XJw+Htt7cDkL2ehG
	 wKUtL9ah9Fyjmx/a549A0wWJq+yrGXHWZRVpfuxG7oOtyR56U++/p3XNaXJts9U/1zrQR
	 xkjFlAFWk0TkMJz7OEr9tuAWlH6X8flmamnlnjrIiaZ2yHgvtsH+lu7zZeuJJdYGC9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=blackwall.org;
	spf=none smtp.mailfrom=blackwall.org;
	dkim=pass header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=VWcIghOz;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38212606A31D
	for <bpf@vger.kernel.org>; Sun, 13 Dec 2026 21:14:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38212606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=blackwall.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=blackwall.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=VWcIghOz
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bc39f8eb98so6312445e9.3
        for <bpf@vger.kernel.org>; Sun, 13 Dec 2026 13:14:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blackwall.org; s=google; t=1797196439; x=1797801239; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=A1p6RKgBcq/wIl3EbtDtNTol4HXI0BnQv6B975ubHok=;
        b=VWcIghOzLlnNINIn7Lzyll9UF5RFfIevFVHmQkaxO40gIhTitmvsLlYOvP7ew1Q2An
         F7Jlv0SIVLrB/SNMg5tOKoyGbYSNFUAfofMgECpunOBp+1e9aOT0NePYnSlUv5GKVr8S
         fmGwQfE8N0o+ymEJJ5rBOS4sLdvtSM081pAteZF4K1hAStMDUIWESbRvE8RBhLWLkoC8
         URU7pJ9KQOu7yZOQUYdEZAJGILWeAqlgHmjgjm4G1bf/cmbNNF85zLXTK4MrhOvGcTY+
         MYk/2zxX5dyoOEHV+KEXlwdlsBpQSil7iP3ZZzWhBrvLlFpbydLw/GpT1f9gQWJJwqAS
         jAGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797196439; x=1797801239;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=A1p6RKgBcq/wIl3EbtDtNTol4HXI0BnQv6B975ubHok=;
        b=wdh/dk79iNdB52Kl8UDyCBsCVe4cBNoV7oyMmHzWLiXX1ur42uw9Dtxjo+9IC7Qbsh
         4TF6l5RPRrsJsPNojYUyEb89mK/0dwflXKpOLPv8vo4ynn93wEVbB6DvcAaFlP047lDs
         ktDpk6vd0atJ+PcRfpgxb7ZvRGV1O8Z0SRjwCJZN/UmP+F3DX48qHOvUO61nNI6ix9EW
         A975Q786u1xiV1Tg8WDBtzaFgXZDSePnkk1h2nhcmbr9/AJlJwTjKNBLjSBVeUCqspVm
         GhS1W8zTN6zCEmclpw5hd9ANoKSXsbDPrTDnBxxUOIKXktuM+naSp0vzBHUuXvoKzyhp
         PYxw==
X-Gm-Message-State: APuU4Z+T/WFl91e1WT6bKsUzB9+dq0e4+mrGGOsyAT18mf/WR92vn2mc
	xWAXE+EK9cItONn/VWt7VdvYs7+SKt0dZx1oH+T3iqIsff9HaRIywcSmlHbadxU2OY7JsgPEG0I
	EKhG2h84=
X-Gm-Gg: AZFdTZcWoFIsoqI8lJcWD/LE/UJYjJJv/AH9XZB7vhe8ycCcAxbOAz2k2oWQ/SFg+1Z
	kSSzjZwbEa1OM2pmVbRyp+pbIE19pUb85Y0KRLg1up4NVmbpbbuP+rUGyPi9g/fy8iLvoS0QfUE
	7iboLuqtFts2myROIizJ2JRg/L0Many0ng1nkNUJmvloeMDmcA6JkbTW1J810MOlnScf4GpB89R
	SeNI1pZmXrxdihWzMLhxyLSRh+qCmR/hn2+jORKZViDC3Org9b7qoUJjCfAZTk/Y7R19i/lOKZE
	PfD791APzCAeAC5Putpi743kqwsJrziCpKjwBAAy2TuvOgoQnU2HvTr8XiXe5N6DhAs+M3esSAq
	BfgHXj3KSQMfDME2ccenahwTQQYYifIypXLiittKrFNK8ivhM7AN/Q8alOmyIGkSNy07UiCW2lX
	N2ZxE9eTBNPsJOOSzrfh8I4BUVERK9Cn89ABHSbBPc82rIoevSMUN3lbDTHvxRiEDCpqPMNvBGZ
	kIPyApFAhyre13eo4nOCrsS1qqUXGgWodBZd7dHu/fyJaJq9SbPmq3IwZGYTOu9AQc9JDyUNS4I
	uUTiTwVpi7zZXulInduu7YzM+UZMOkiBAhocXsXUA4cs5pN1oq0=
X-Received: by 2002:a05:600c:64c7:b0:4bd:828c:22f3 with SMTP id 5b1f17b1804b1-4bd828c258fmr18179545e9.22.1797196438604;
        Sun, 13 Dec 2026 13:13:58 -0800 (PST)
Received: from localhost (78-154-14-127.ip.btc-net.bg. [78.154.14.127])
        by smtp.gmail.com with UTF8SMTPSA id 5b1f17b1804b1-4bc2a4a86fcsm210518685e9.10.2026.12.13.13.13.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 13:13:57 -0800 (PST)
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
Subject: [PATCH bpf-next v2 10/12] bpftool: show XDP multi attachments
Date: Sun, 13 Dec 2026 23:13:32 +0200
Message-ID: <20261213211334.3483437-11-razor@blackwall.org>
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

Show the attach type and mode of XDP links, and list XDP multi
attachments per device in execution order in bpftool net. Leave devices
with only multi links out of the xdp section, which would otherwise show
them without a program.

For example, with a native legacy program and three native multi links
on veth0, xdp_monitor attached last with BPF_F_BEFORE xdp_ddos, and a
generic multi link on veth1:

  $ bpftool net show
  xdp:
  veth0(12) driver id 13

  xdp_multi:
  veth1(11) xdp_ingress xdp_sample prog_id 12 link_id 6
  veth0(12) xdp_ingress xdp_monitor prog_id 9 link_id 5
  veth0(12) xdp_ingress xdp_ddos prog_id 10 link_id 3
  veth0(12) xdp_ingress xdp_lb prog_id 11 link_id 4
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
v2:
 - List only the multi links, now that the query reports neither the
   legacy program nor a mode. bpftool link show reports the mode
   (Alexei)

Notes to Sashiko:
 - An ifindex reused between the netlink dump and the query can show a
   new device's links under the old name. Pre-existing display race,
   same as __show_dev_tc_bpf() for tcx and netkit.
---
 .../bpftool/Documentation/bpftool-link.rst    |  5 +++
 .../bpf/bpftool/Documentation/bpftool-net.rst | 17 ++++++----
 tools/bpf/bpftool/link.c                      | 34 +++++++++++++++++--
 tools/bpf/bpftool/net.c                       |  7 ++++
 tools/bpf/bpftool/netlink_dumper.c            |  3 +-
 5 files changed, 56 insertions(+), 10 deletions(-)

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
index 22da07087e42..57ce481c4f70 100644
--- a/tools/bpf/bpftool/Documentation/bpftool-net.rst
+++ b/tools/bpf/bpftool/Documentation/bpftool-net.rst
@@ -50,13 +50,16 @@ bpftool net { show | list } [ dev *NAME* ]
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
+    runs after them is shown in the xdp section.
 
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
index dba28755d284..5bdf1e90ea90 100644
--- a/tools/bpf/bpftool/net.c
+++ b/tools/bpf/bpftool/net.c
@@ -85,6 +85,7 @@ static const char * const attach_loc_strings[] = {
 	[BPF_TCX_EGRESS]		= "tcx/egress",
 	[BPF_NETKIT_PRIMARY]		= "netkit/primary",
 	[BPF_NETKIT_PEER]		= "netkit/peer",
+	[BPF_XDP_INGRESS]		= "xdp_ingress",
 };
 
 const size_t net_attach_type_size = ARRAY_SIZE(attach_type_strings);
@@ -967,6 +968,12 @@ static int do_show(int argc, char **argv)
 	NET_END_ARRAY("\n");
 
 	if (!ret) {
+		NET_START_ARRAY("xdp_multi", "%s:\n");
+		for (i = 0; i < dev_array.used_len; i++)
+			__show_dev_tc_bpf(&dev_array.devices[i],
+					  BPF_XDP_INGRESS);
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

