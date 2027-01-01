Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798807715;
	b=e3/LXPJ+LfdTe5YwueQRnYrOgEtTPmvG8RpbPidNkUwLKAS+Ba3j9iNbkCtrM1VMHjko
	 F+rXJPGsabU/YUNW9SbO0A4/7G0u94XEZ6ScXe3DccFAw8xTM3wObYh+jvaeSGtI7cOop
	 GMSd1kLjmLpGTxqLaUCM64k87H0n1YeQzA4AzuC+zUgdKzg/8TWjI0usVs14AYzywtdkK
	 V+63/gcr+XA75UmWbsKzSe7S5LcIw2chqwsGBMpo5iG3X8lty8vvPXolwPImy8D4LFdfD
	 DvM6FXEdYepWIeSkemD8Ikooa1Aq53VgNBFj+3K2mY4Dkse5hRHWo7nKzSJD0gcScbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798807715;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:In-Reply-To:References:Date:Message-ID:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=SGLig3VbYMT/aR7cgvPgTyBfbCytQSVhjv0qmt0zIGs=;
	b=XTHlguS1Gve6rlFaH5zOWavKytKPPn4V6GP2yPXQ9LA7SGtGDq9CznxJYZ3PwpGjrK7y
	 cbaDl9u+HobrZsbxiBkkKjw76UWZFGxdcXLxHi2Ov0/fsGEzv94zZA1n8yb1Vx6DuhP0J
	 biQe0T7YqlmZbZKXzSu+EuZB1kAYnO4xfS5z6DPy7iwcegp5D8KJPXHAOW6Nh3C4gGACN
	 ABkncXQihypzlmbSWTm6bjC8XUpybOnRNCi8cc5H0u2obXvc9tKIB5S7PUz019JTPJDPR
	 c9JOfoZQWEXFhIjNQl3uUqJ/NA810yEQ7lr94LErZM4aBgRpUQfuvVIohHtNbilE0kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=YOzJqhBt;
	arc=none smtp.remote-ip=111.22.67.137
Received: from cmccmta4.chinamobile.com (cmccmta4.chinamobile.com [111.22.67.137])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 15FB660A2601;
	Fri,  1 Jan 2027 12:48:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15FB660A2601
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=YOzJqhBt
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=YOzJqhBtAth41SxTZxr9jrHTR/jj8FQJ+F4Z+GwmDtXx/snjOxSBHYUA4s5J1QAda7rIK/+q3/edH
	 JtvcWoi+CyCGCIaZcp/4hFAjomQ3ZsRVe9/5Hotpta+KWfYRP6t83XllusftEUw4SxdUmyoq16wVFS
	 ZaHf6Wze60Rln++A=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app08-12008 (RichMail) with SMTP id 2ee86b37a09601a-3c028;
	Fri, 01 Jan 2027 20:48:23 +0800 (CST)
X-RM-TRANSID:2ee86b37a09601a-3c028
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from [198.18.0.60] (unknown[112.23.106.205])
	by rmsmtp-syy-appsvr01-12001 (RichMail) with SMTP id 2ee16b37a095ef7-efd9b;
	Fri, 01 Jan 2027 20:48:23 +0800 (CST)
X-RM-TRANSID:2ee16b37a095ef7-efd9b
From: Xia Yan <yanxia@cmss.chinamobile.com>
To: bpf@vger.kernel.org, Quentin Monnet <qmo@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>
Cc: netdev@vger.kernel.org, linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org, Alexei Starovoitov <ast@kernel.org>, Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>, Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, Shuah Khan <shuah@kernel.org>, "David S. Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, Jesper Dangaard Brouer <hawk@kernel.org>, John Fastabend <john.fastabend@gmail.com>, Stanislav Fomichev <sdf@fomichev.me>, "Daniel T. Lee" <danieltimlee@gmail.com>, Gyutae Bae <gyutae.bae@navercorp.com>, Siwan Kim <siwan.kim@navercorp.com>, Tianyi Chen <hi@tychen.cc>, yana06070@163.com
Subject: [PATCH bpf-next v2 3/4] bpftool: Add 'before' and 'after' to TCX attach
In-Reply-To: <20270101124817.822fd55ae1d04112.cover@cmss.chinamobile.com>
References: <20270101124817.822fd55ae1d04112.cover@cmss.chinamobile.com>
Date: Fri, 01 Jan 2027 20:48:23 +0800
Message-ID: <20270101124823.822fd55ae1d04112.tcx@cmss.chinamobile.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

If a classifier sets skb->mark and the next program returns TCX_PASS,
a counter keyed by that mark has to run between the two. bpftool can
only prepend or append it today.

Add "before id PROG_ID" and "after id PROG_ID" to "bpftool net attach"
for tcx_ingress and tcx_egress. Pass the reference program's ID in
relative_id to bpf_prog_attach_opts() with BPF_F_BEFORE or BPF_F_AFTER.
The reference program can be attached through a BPF link. If the
program is missing from the selected chain, the command fails
without changing the chain.

Reject a zero reference ID since it would select the head or tail
of the chain. Check the range before converting to u32 so that a
truncated ID can't select a different program.

Link: https://lore.kernel.org/bpf/545a9978-41fb-485b-8ad8-fe759322d4a4@iogearbox.net/
Signed-off-by: Xia Yan <yanxia@cmss.chinamobile.com>
Tested-by: Tianyi Chen <hi@tychen.cc>
---
 .../bpf/bpftool/Documentation/bpftool-net.rst |  44 +++++--
 tools/bpf/bpftool/bash-completion/bpftool     |  18 ++-
 tools/bpf/bpftool/net.c                       | 113 +++++++++++-------
 3 files changed, 123 insertions(+), 52 deletions(-)

diff --git a/tools/bpf/bpftool/Documentation/bpftool-net.rst b/tools/bpf/bpftool/Documentation/bpftool-net.rst
index 22da07087e42..18df03854d56 100644
--- a/tools/bpf/bpftool/Documentation/bpftool-net.rst
+++ b/tools/bpf/bpftool/Documentation/bpftool-net.rst
@@ -24,12 +24,14 @@ NET COMMANDS
 ============
 
 | **bpftool** **net** { **show** | **list** } [ **dev** *NAME* ]
-| **bpftool** **net attach** *ATTACH_TYPE* *PROG* **dev** *NAME* [ **overwrite** | **prepend** ]
+| **bpftool** **net attach** *ATTACH_TYPE* *PROG* **dev** *NAME* [*ATTACH_OPT*]
 | **bpftool** **net detach** *ATTACH_TYPE* **dev** *NAME*
 | **bpftool** **net help**
 |
 | *PROG* := { **id** *PROG_ID* | **pinned** *FILE* | **tag** *PROG_TAG* | **name** *PROG_NAME* }
 | *ATTACH_TYPE* := { **xdp** | **xdpgeneric** | **xdpdrv** | **xdpoffload** | **tcx_ingress** | **tcx_egress** }
+| *ATTACH_OPT* := { **overwrite** | **prepend** |
+|     { **before** | **after** } **id** *PROG_ID* }
 
 DESCRIPTION
 ===========
@@ -58,7 +60,7 @@ bpftool net { show | list } [ dev *NAME* ]
     then all bpf programs attached to non clsact qdiscs, and finally all bpf
     programs attached to root and clsact qdisc.
 
-bpftool net attach *ATTACH_TYPE* *PROG* dev *NAME* [ overwrite | prepend ]
+bpftool net attach *ATTACH_TYPE* *PROG* dev *NAME* [*ATTACH_OPT*]
     Attach bpf program *PROG* to network interface *NAME* with type specified
     by *ATTACH_TYPE*.
 
@@ -74,15 +76,23 @@ bpftool net attach *ATTACH_TYPE* *PROG* dev *NAME* [ overwrite | prepend ]
     **xdpoffload**), the **overwrite** option can be used to replace a
     previously attached bpf program.
 
-    For **tcx_ingress** and **tcx_egress** attach types, the **prepend** option
-    can be used to attach the program at the beginning of the chain instead of
-    at the end.
+    For **tcx_ingress** and **tcx_egress**, the program is appended to the
+    chain by default. Use **prepend** to insert it at the beginning.
+    Use **before id** *PROG_ID* or **after id** *PROG_ID* to insert it
+    immediately before or after another program in the same chain.
+    Use the nonzero **prog_id** shown by **bpftool net show dev** *NAME*
+    for the same interface and direction, even when a **link_id** is also
+    shown. If the reference program is absent from this chain, the command
+    fails without attaching *PROG*.
 
 bpftool net detach *ATTACH_TYPE* dev *NAME*
     Detach bpf program attached to network interface *NAME* with type specified
     by *ATTACH_TYPE*. To detach bpf program, same *ATTACH_TYPE* previously used
     for attach must be specified.
 
+    For TCX, this command targets the last program in the chain and fails
+    if that program is attached through a BPF link.
+
 bpftool net help
     Print short help message.
 
@@ -186,6 +196,21 @@ EXAMPLES
 
       xdp:
 
+Start with an empty TCX ingress chain on **lo**. Attach a single program
+and detach it.
+
+|
+| **# bpftool net attach tcx_ingress name tc_prog dev lo**
+| **# bpftool net detach tcx_ingress dev lo**
+| **# bpftool net**
+|
+
+::
+
+      tc:
+
+Attach two programs to the empty chain and insert a third between them.
+
 |
 | **# bpftool net attach tcx_ingress name tc_prog dev lo**
 | **# bpftool net**
@@ -208,11 +233,16 @@ EXAMPLES
       lo(1) tcx/ingress tc_prog prog_id 29
 
 |
-| **# bpftool net attach tcx_ingress name tc_prog dev lo**
-| **# bpftool net detach tcx_ingress dev lo**
+| **# bpftool net attach tcx_ingress name tc_prog3 dev lo before id 29**
 | **# bpftool net**
 |
 
 ::
 
       tc:
+      lo(1) tcx/ingress tc_prog2 prog_id 30
+      lo(1) tcx/ingress tc_prog3 prog_id 31
+      lo(1) tcx/ingress tc_prog prog_id 29
+
+In this chain, **bpftool net detach** would remove program 29 and leave
+programs 30 and 31 attached.
diff --git a/tools/bpf/bpftool/bash-completion/bpftool b/tools/bpf/bpftool/bash-completion/bpftool
index a28af31937ad..8dbe74cb621b 100644
--- a/tools/bpf/bpftool/bash-completion/bpftool
+++ b/tools/bpf/bpftool/bash-completion/bpftool
@@ -1155,7 +1155,11 @@ _bpftool()
                         8)
                             case ${words[3]} in
                                 tcx_ingress|tcx_egress)
-                                    _bpftool_once_attr 'prepend'
+                                    local opt
+                                    for opt in prepend before after; do
+                                        [[ $opt == "$cur"* ]] &&
+                                            COMPREPLY+=("$opt")
+                                    done
                                     ;;
                                 *)
                                     _bpftool_once_attr 'overwrite'
@@ -1163,6 +1167,18 @@ _bpftool()
                             esac
                             return 0
                             ;;
+                        9|10)
+                            [[ ${words[3]} == tcx_ingress ||
+                               ${words[3]} == tcx_egress ]] || return 0
+                            [[ ${words[8]} == before ||
+                               ${words[8]} == after ]] || return 0
+                            if [[ $cword -eq 9 ]]; then
+                                [[ id == "$cur"* ]] && COMPREPLY=(id)
+                            elif [[ $prev == id ]]; then
+                                _bpftool_get_prog_ids
+                            fi
+                            return 0
+                            ;;
                     esac
                     ;;
                 detach)
diff --git a/tools/bpf/bpftool/net.c b/tools/bpf/bpftool/net.c
index 143b71953583..521619939a7b 100644
--- a/tools/bpf/bpftool/net.c
+++ b/tools/bpf/bpftool/net.c
@@ -4,8 +4,10 @@
 #ifndef _GNU_SOURCE
 #define _GNU_SOURCE
 #endif
+#include <ctype.h>
 #include <errno.h>
 #include <fcntl.h>
+#include <stdint.h>
 #include <stdlib.h>
 #include <string.h>
 #include <time.h>
@@ -673,17 +675,54 @@ static int get_tcx_type(enum net_attach_type attach_type)
 	}
 }
 
-static int do_attach_tcx(int progfd, enum net_attach_type attach_type, int ifindex, bool prepend)
+static int parse_tcx_opts(int argc, char **argv,
+			  struct bpf_prog_attach_opts *opts)
 {
-	int type = get_tcx_type(attach_type);
+	unsigned long id;
+	char *end;
+
+	if (!argc)
+		return 0;
+
+	if (is_prefix(*argv, "prepend")) {
+		if (argc != 1) {
+			p_err("unexpected argument: '%s'", argv[1]);
+			return -EINVAL;
+		}
+		opts->flags = BPF_F_BEFORE;
+		return 0;
+	}
+
+	if (is_prefix(*argv, "before")) {
+		opts->flags = BPF_F_BEFORE;
+	} else if (is_prefix(*argv, "after")) {
+		opts->flags = BPF_F_AFTER;
+	} else {
+		p_err("expected 'prepend', 'before' or 'after', got: '%s'",
+		      *argv);
+		return -EINVAL;
+	}
+
+	if (argc < 3 || !*argv[1] || !is_prefix(argv[1], "id")) {
+		p_err("expected 'id PROG_ID' after '%s'", *argv);
+		return -EINVAL;
+	}
+	if (argc > 3) {
+		p_err("unexpected argument: '%s'", argv[3]);
+		return -EINVAL;
+	}
 
-	if (prepend) {
-		LIBBPF_OPTS(bpf_prog_attach_opts, opts,
-			.flags = BPF_F_BEFORE
-		);
-		return bpf_prog_attach_opts(progfd, ifindex, type, &opts);
+	/* A zero relative_id would select the head or tail instead. */
+	errno = 0;
+	id = strtoul(argv[2], &end, 0);
+	if (errno || *end || !isdigit((unsigned char)argv[2][0]) ||
+	    !id || id > UINT32_MAX) {
+		p_err("invalid program ID: '%s'", argv[2]);
+		return -EINVAL;
 	}
-	return bpf_prog_attach(progfd, ifindex, type, 0);
+
+	opts->relative_id = id;
+	return 0;
 }
 
 static int do_detach_tcx(int targetfd, enum net_attach_type attach_type)
@@ -697,8 +736,6 @@ static int do_attach(int argc, char **argv)
 {
 	enum net_attach_type attach_type;
 	int progfd, ifindex, err = 0;
-	bool overwrite = false;
-	bool prepend = false;
 
 	/* parse attach args */
 	if (!REQ_ARGS(5))
@@ -730,27 +767,14 @@ static int do_attach(int argc, char **argv)
 		err = -EINVAL;
 		goto cleanup;
 	}
-	if (argc) {
-		if (is_prefix(*argv, "overwrite")) {
-			if (attach_type != NET_ATTACH_TYPE_XDP &&
-			    attach_type != NET_ATTACH_TYPE_XDP_GENERIC &&
-			    attach_type != NET_ATTACH_TYPE_XDP_DRIVER &&
-			    attach_type != NET_ATTACH_TYPE_XDP_OFFLOAD) {
-				p_err("'overwrite' is only supported for xdp types");
-				err = -EINVAL;
-				goto cleanup;
-			}
-			overwrite = true;
-		} else if (is_prefix(*argv, "prepend")) {
-			if (attach_type != NET_ATTACH_TYPE_TCX_INGRESS &&
-			    attach_type != NET_ATTACH_TYPE_TCX_EGRESS) {
-				p_err("'prepend' is only supported for tcx_ingress/tcx_egress");
-				err = -EINVAL;
-				goto cleanup;
-			}
-			prepend = true;
-		} else {
-			p_err("expected 'overwrite' or 'prepend', got: '%s'?", *argv);
+
+	switch (attach_type) {
+	case NET_ATTACH_TYPE_XDP:
+	case NET_ATTACH_TYPE_XDP_GENERIC:
+	case NET_ATTACH_TYPE_XDP_DRIVER:
+	case NET_ATTACH_TYPE_XDP_OFFLOAD:
+		if (argc && !is_prefix(*argv, "overwrite")) {
+			p_err("expected 'overwrite', got: '%s'", *argv);
 			err = -EINVAL;
 			goto cleanup;
 		}
@@ -759,21 +783,20 @@ static int do_attach(int argc, char **argv)
 			err = -EINVAL;
 			goto cleanup;
 		}
-	}
-
-	switch (attach_type) {
-	/* attach xdp prog */
-	case NET_ATTACH_TYPE_XDP:
-	case NET_ATTACH_TYPE_XDP_GENERIC:
-	case NET_ATTACH_TYPE_XDP_DRIVER:
-	case NET_ATTACH_TYPE_XDP_OFFLOAD:
-		err = do_attach_detach_xdp(progfd, attach_type, ifindex, overwrite);
+		err = do_attach_detach_xdp(progfd, attach_type, ifindex,
+					   argc == 1);
 		break;
-	/* attach tcx prog */
 	case NET_ATTACH_TYPE_TCX_INGRESS:
-	case NET_ATTACH_TYPE_TCX_EGRESS:
-		err = do_attach_tcx(progfd, attach_type, ifindex, prepend);
+	case NET_ATTACH_TYPE_TCX_EGRESS: {
+		LIBBPF_OPTS(bpf_prog_attach_opts, opts);
+
+		err = parse_tcx_opts(argc, argv, &opts);
+		if (err)
+			goto cleanup;
+		err = bpf_prog_attach_opts(progfd, ifindex,
+					   get_tcx_type(attach_type), &opts);
 		break;
+	}
 	default:
 		break;
 	}
@@ -1029,13 +1052,15 @@ static int do_help(int argc, char **argv)
 
 	fprintf(stderr,
 		"Usage: %1$s %2$s { show | list } [dev <devname>]\n"
-		"       %1$s %2$s attach ATTACH_TYPE PROG dev <devname> [ overwrite | prepend ]\n"
+		"       %1$s %2$s attach ATTACH_TYPE PROG dev <devname> [ ATTACH_OPT ]\n"
 		"       %1$s %2$s detach ATTACH_TYPE dev <devname>\n"
 		"       %1$s %2$s help\n"
 		"\n"
 		"       " HELP_SPEC_PROGRAM "\n"
 		"       ATTACH_TYPE := { xdp | xdpgeneric | xdpdrv | xdpoffload | tcx_ingress\n"
 		"                        | tcx_egress }\n"
+		"       ATTACH_OPT := { overwrite | prepend |\n"
+		"                       { before | after } id PROG_ID }\n"
 		"       " HELP_SPEC_OPTIONS " }\n"
 		"\n"
 		"Note: Only xdp, tcx, tc, netkit, flow_dissector and netfilter attachments\n"


