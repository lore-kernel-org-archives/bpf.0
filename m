Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797514880;
	b=CkaWdzYcmPV12k9uxLggE5SNjRu+xaa3LK4+NtJ06Kize3vWJz+vzQQAxUbp3GUHKchx
	 Q9vGQViEnKHh1P13j+f4jGZXU05eNzPXcTSwwMWP9HG7BPE9G9lmbsyvBq1CQxtgWimIr
	 tLPp1r2TCopEupsprSOo3XBMuShKzsIPFeeTCH2kFTCUTNPTa2et7YebmurCjVakNiQKL
	 9r1SMvGepuVpBGOfna5Hi8rJHOmbcY5CLH3QBKRux6j2/XXu3DLWdCi/x0sd+IkTDnn8T
	 2VpQygeWcMyrPNxd08kDPejHz6ky/ZCQ5tT9nivo4vBgJbHF9FHK1qDf5BKZcTOCcGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797514880;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=A1p6RKgBcq/wIl3EbtDtNTol4HXI0BnQv6B975ubHok=;
	b=DjeeNTtQtDSs/Bol8CKZZAfaDXysZ3FQUWzJEh6zE8C6GrfOdIhSNfdLY08mxycHZpFe
	 TF8Q+glmW8mFM3ofDpX4Nuo4JBv9PAFbL7SOF+7u8ocxByVGpLEv4NFbYoou1iRzitOKZ
	 ZaLDidmldQx+2V/wkg/yVMU9YKHdihpwtccJJC33MSSp3Vh6B7Ul2Kpj1iuDZjVXPn2X/
	 jhffXrNsk5/WKiQ6H5nyeoeg1hIEn2J/lPFLtEkFe04GBhqzhkwXTr3xrWchzW40+ELrh
	 MRK/SVRKhOCmRH6c0zoNjQS/AvSGLinHokLC4NvZz71ZiyZWclfW7v25PgDl7P5D+hQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=blackwall.org;
	spf=none smtp.mailfrom=blackwall.org;
	dkim=pass header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=aefII3Hp;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA740606A6BF
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 13:41:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA740606A6BF
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=blackwall.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=blackwall.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=aefII3Hp
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bc3442ac14so4999045e9.0
        for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 05:41:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blackwall.org; s=google; t=1797514878; x=1798119678; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=A1p6RKgBcq/wIl3EbtDtNTol4HXI0BnQv6B975ubHok=;
        b=aefII3HpiNDnHxtV+pOvNToOzlT0a4gZJnde12b7GjgFQbtIY9Q9da24jaDj9UZwgx
         OytOJZTlLYk5SmYQ6i25fzSPeWUZcZDJ7ypI8qD6wUhrGPIrK3FbJ7xAagpPnQzuu2ih
         Whv9xu/9YAbD+ekpyN4M0Ci/zKDpuomrQLokmZEr/dPhxmJn4GRvQDtYTI8d6NHNfccf
         j/DiTz/93fAmkK71Bu6xgRhMeDASY3FrJzRTERuIU7kAnB97HjleOQQlE5RH7FNE5Onr
         jVSzqiMAvzcTq+Cu6l9mMgLi1Zf3VKyObtaXBpgel0I9j4AomxqN850h/e31RKGtSEyt
         oNXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797514878; x=1798119678;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=A1p6RKgBcq/wIl3EbtDtNTol4HXI0BnQv6B975ubHok=;
        b=YbtyGobt2Qw7soN5j8gbS68AOT0Nq7pYdbkKJue7wINj9uESgxRG/ytsvMsI4AKu6F
         9z2Miws29YkvoSb7i3I0niVHEvCMu0jdiDqo2GzwnWtPcbO/1ZPqvPijLo5c1dT+L7Ua
         gz5LyVT73uiXHJS+n5q0aaFioGLKOcDJa3jOwPzoTtcSmnoYXGVvvTy81w0YKftMS+1Y
         hMkB0q0IzRtUW1+a+Isk6uXNfBcrsXNJ8bJuFDQAXKBcOIXIGOhIHNdApAXWcev1aNgW
         ntn8Yhj94VdoY6bqOKZaL9/U5nGZgl4/x2Appcb24OWjsscXFDQNLu3COqK/YOPcjmCe
         G2zg==
X-Gm-Message-State: AB4q+uGINl0CqRNo6rBZWp4AAKxiywRH5cFdD1WOFgq0pwm+mFCWbYOQ
	U2NZpAWDahFXasPZ9fjRvSJRyJCO/wxzLLZrXwub+w9mpXQljhd3zUiPExIUz/e9sJqLbmtn1j7
	+j4SQ
X-Gm-Gg: AZFdTZeXZl46383zR7hbbv/DbwYwASJaWyCmnCpN+aSBo39JrXXJiahzwYjfmH1Mp7L
	DO6wnI5tirl0p3PEUaFdvh7yHLS4XJYcod2TgvjAluf0+cfdI2OBIm+H9QZ/ut7E4cEfSwIFK5J
	HEOs3y5CfeaNHMw5F0yv88oOc9NZ4kSuq+Scl6WdxPoxIhLSggXgw74NOlZNzsOQhjES8LMclpe
	mENCnF/W1kXGkO6+F3ES4WOJ6grkIIdel4x7bWbxJ3TkEar9kyx/RrhRdYGH+Kkph3qosBmZAQx
	e1zN781/M+mnnZJfhYj0wcgMiW3KVInEF/E5J0V5qeDDBuQud7GW/YsbDZ578VSzT1RZe/ZqFHI
	QEy28lDwBXeO/xSlqwtQJ9adb65X9TbjE3JEMZBOaOX3kJwpIENZa6FZ7oV85xAU68r9Q+d0HDC
	S52JHn4IGSx2/ZgBxk0HBIlXaTd5/q/VhVLQIKb+7yiuiui0TX8yAYrB93RhQLwT5Avy/Oyd9m3
	fZZENMIlruJE/a1Rm/L8bhnic9UuNGiodI202ixgRi/gYel6myx6/OqzhdRhOnvR4irqDqyk5if
	NSfKnCFqjqsNNmm6EIPJ7HqC/xt71uB1dVe9074HpQkAB/4EoKbpgd6LFvcQAxLKZSZqKtOvdcN
	zRe6a+n1Bh6VL7TEkjA==
X-Received: by 2002:a05:600d:1c:b0:4bd:980a:6aae with SMTP id 5b1f17b1804b1-4bd9e0ec16cmr26577425e9.28.1797514878374;
        Thu, 17 Dec 2026 05:41:18 -0800 (PST)
Received: from localhost (78-154-14-127.ip.btc-net.bg. [78.154.14.127])
        by smtp.gmail.com with UTF8SMTPSA id ffacd0b85a97d-4ea5848ad47sm14197612f8f.4.2026.12.17.05.41.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 05:41:17 -0800 (PST)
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
Subject: [PATCH bpf-next v3 10/12] bpftool: show XDP multi attachments
Date: Thu, 17 Dec 2026 15:41:00 +0200
Message-ID: <20261217134102.1002987-11-razor@blackwall.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261217134102.1002987-1-razor@blackwall.org>
References: <20261217134102.1002987-1-razor@blackwall.org>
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

