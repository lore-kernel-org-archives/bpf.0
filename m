Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.254.224.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796726004;
	b=F/wOQBM+cv6xIjax42AOdAbr1pmfwIMTdaPwTscJGYTnnm/rO8ksmUz8XUUX1EqymRjM
	 3M5BnkmqzH8ipqEoYQ+gnZMsttk1mkBwjvcxUWZg3lbPDN3tOZUz7gTs4fFsL6I8r2qE8
	 3oc5q1k+4IoYMyZsJ/O01qeWVwGjIpnaTcNrsgOSM4R8PCvjfOem9EcKEysRzMVIqoQZ6
	 sEtcKB9QeIXgXspu1LwdRRjFeMAwHPqKvvS4Q7tM0UEnCqknjZYIlg3DZ7A0AB8VUrlzS
	 gcRDtQU/nKfMyww6tLJmiQ7R12PpYwizZeuSp5nmbYRzaRmgcTun7u2FHlzsxEk87dQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796726004;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:MIME-Version:Content-Transfer-Encoding:X-CMS-MailID:
	 X-Msg-Generator:Content-Type:CMS-TYPE:X-CPGSPASS:cpgsPolicy:
	 X-CFilter-Loop:X-CMS-RootMailID:References;
	bh=8O71Uygg3L4Vzy8NMxJCJQcB5oohocKuHxjsBS2BLL8=;
	b=Dwy6YxL9eBi0KlPw65pDOvoIWEN6bsygPCUneGQ7gxBM4QRI0E/A5bZs/FmZx4YlwCOS
	 SQBlrkTDzH5yWEOYeksqg7lumKg2kev13ANZjyRZc7Jfut+MmJ9na83BaUe1dcGKyK/Ot
	 B7Pfspfa5aXN8trl7PfwTZLgo5jv1CbqrEBjOnyZnzyDvOmJoVKY9cyjAqvrvIulbu00v
	 xZibdAsdDGxt/LzbytQsm5GX/8vX6rnEyv33/23XElC6lF/7TL6UXlQhXGX/FGagp1/YL
	 JMgyZoGlkNGBywEcr6Cr85gkruS4azvpNaVW1tjj7rNnzbBpZ4q+Ma+Gm9/2bQoJavA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=IIg9aPln;
	arc=none smtp.remote-ip=203.254.224.34
Received: from mailout4.samsung.com (mailout4.samsung.com [203.254.224.34])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1D67606A336
	for <bpf@vger.kernel.org>; Tue,  8 Dec 2026 10:33:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1D67606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=IIg9aPln
Received: from epcas5p2.samsung.com (unknown [182.195.41.40])
	by mailout4.samsung.com (KnoxPortal) with ESMTP id 20261208103321epoutp04f04c63f977ebcf970a2243aa22c643bc~vQMd9R-_a1617516175epoutp04Q
	for <bpf@vger.kernel.org>; Tue,  8 Dec 2026 10:33:21 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout4.samsung.com 20261208103321epoutp04f04c63f977ebcf970a2243aa22c643bc~vQMd9R-_a1617516175epoutp04Q
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1796726001;
	bh=8O71Uygg3L4Vzy8NMxJCJQcB5oohocKuHxjsBS2BLL8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=IIg9aPlncK3XrSj2Yx8NuAJWfAWRFOe+IFyjdFhWMmgJnNrzxZPlPTZVOXdqy2bW0
	 7tJ6bhlwCbcx0ctENmNrqaddcn5D9m0HzY97gQ+eEDaz4PAuGa9fR76+ddnNh8WFwo
	 HttnB3LpOd+H+i+b/Q5G/8TJwIgMS7tifueEnBA0=
Received: from epsnrtp03.localdomain (unknown [182.195.42.155]) by
	epcas5p1.samsung.com (KnoxPortal) with ESMTPS id
	20261208103320epcas5p1d73612690742951a610c518bc434fdd2~vQMdGJitq2130821308epcas5p11;
	Tue,  8 Dec 2026 10:33:20 +0000 (GMT)
Received: from epcas5p2.samsung.com (unknown [182.195.38.87]) by
	epsnrtp03.localdomain (Postfix) with ESMTP id 4jkFg41pn7z3hhTB; Tue,  8 Dec
	2026 10:33:20 +0000 (GMT)
Received: from epsmtip1.samsung.com (unknown [182.195.34.30]) by
	epcas5p3.samsung.com (KnoxPortal) with ESMTPA id
	20261208103319epcas5p317b2c2d14ecb575ccce9b48fbb51ad50~vQMbjvYsX2840028400epcas5p3r;
	Tue,  8 Dec 2026 10:33:19 +0000 (GMT)
Received: from ws2030076956.sa.corp.samsungelectronics.net (unknown
	[107.99.235.31]) by epsmtip1.samsung.com (KnoxPortal) with ESMTPA id
	20261208103315epsmtip1e09028e093ef47d631b7f1a8410e6990~vQMX1F4aT2803328033epsmtip1q;
	Tue,  8 Dec 2026 10:33:15 +0000 (GMT)
From: Irlanki Sandeep <irlanki.s@samsung.com>
To: kuniyu@google.com
Cc: alexei.starovoitov@gmail.com, ameryhung@gmail.com, andrii@kernel.org,
	ast@kernel.org, bpf@vger.kernel.org, corbet@lwn.net, cpgs@samsung.com,
	daeil2.hwang@samsung.com, daniel@iogearbox.net, davem@davemloft.net,
	edumazet@google.com, g.pokhra@samsung.com, irlanki.s@samsung.com,
	kuba@kernel.org, linux-kernel@vger.kernel.org, lorenzo@google.com,
	madhan.raj@samsung.com, maze@google.com, motomuman@google.com,
	ncardwell@google.com, netdev@vger.kernel.org, pabeni@redhat.com,
	r.kumawat@samsung.com, raj.kumars@samsung.com, ramyashree.s@samsung.com,
	sharmasagarika@google.com, sporeba@google.com, srihari.k@samsung.com,
	ts413.lee@samsung.com
Subject: [PATCH bpf-next v11 2/2] selftests/bpf: add selftests for
 bpf_tcp_ops ecn_init
Date: Tue,  8 Dec 2026 16:03:56 +0530
Message-Id: <20261208103356.495507-3-irlanki.s@samsung.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261208103356.495507-1-irlanki.s@samsung.com>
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
X-CMS-MailID: 20261208103319epcas5p317b2c2d14ecb575ccce9b48fbb51ad50
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
CMS-TYPE: 105P
X-CPGSPASS: Y
cpgsPolicy: CPGSC10-065,Y
X-CFilter-Loop: Reflected
X-CMS-RootMailID: 20261208103319epcas5p317b2c2d14ecb575ccce9b48fbb51ad50
References: <20261127132411.2523201-1-irlanki.s@samsung.com>
	<20261208103356.495507-1-irlanki.s@samsung.com>
	<CGME20261208103319epcas5p317b2c2d14ecb575ccce9b48fbb51ad50@epcas5p3.samsung.com>

Add a bpf_tcp_ops struct_ops selftest for the new ecn_init callback. It
runs over IPv4 and IPv6 loopback connections. For each case the test sets
net.ipv4.tcp_ecn, and the BPF program returns the ECN mode for the active
and the passive side. The seven cases are:

- BPF enables classic RFC3168 ECN while the sysctl disables ECN.
- BPF enables AccECN while the sysctl disables ECN.
- Client requests AccECN, server accepts only classic ECN: negotiation
  ends at RFC3168.
- Server BPF refuses ECN while the sysctl allows it.
- Client BPF returns no ECN while the sysctl allows it.
- Out-of-range return value (6) falls back to the sysctl.
- Negative return value falls back to the sysctl.

For each case the test checks that ecn_init() runs once on the
active side. On the passive side it runs once when the SYN requests
ECN (AccECN or ECE+CWR). If the client's SYN requests neither, the
kernel skips the call and the test expects no passive invocation.
When the program runs, bpf_get_retval() must be seeded with the
sysctl value on that side. The negotiated ECN mode on the client
and accepted sockets must match the expected value.

Signed-off-by: Irlanki Sandeep <irlanki.s@samsung.com>
---
v10 -> v11:
 - No changes.

 .../bpf/prog_tests/bpf_tcp_ops_ecn.c          | 224 ++++++++++++++++++
 .../selftests/bpf/progs/bpf_tcp_ops_ecn.c     |  57 +++++
 2 files changed, 281 insertions(+)
 create mode 100644 tools/testing/selftests/bpf/prog_tests/bpf_tcp_ops_ecn.c
 create mode 100644 tools/testing/selftests/bpf/progs/bpf_tcp_ops_ecn.c

diff --git a/tools/testing/selftests/bpf/prog_tests/bpf_tcp_ops_ecn.c b/tools/testing/selftests/bpf/prog_tests/bpf_tcp_ops_ecn.c
new file mode 100644
index 000000000000..f74791676585
--- /dev/null
+++ b/tools/testing/selftests/bpf/prog_tests/bpf_tcp_ops_ecn.c
@@ -0,0 +1,224 @@
+// SPDX-License-Identifier: GPL-2.0
+/* Copyright (c) 2026 Samsung Electronics Co., Ltd. */
+
+#include <test_progs.h>
+#include <network_helpers.h>
+#include "cgroup_helpers.h"
+#include "bpf_tcp_ops_ecn.skel.h"
+
+#define CGROUP_PATH	"/bpf_tcp_ops_ecn"
+#define TEST_NETNS	"bpf_tcp_ops_ecn"
+
+/* Must match progs/bpf_tcp_ops_ecn.c */
+#define TCP_ECN_MODE_DISABLED	0x00
+#define TCP_ECN_MODE_RFC3168	0x01
+#define TCP_ECN_MODE_ACCECN	0x10
+
+struct ecn_case {
+	const char *name;
+	int sysctl_ecn;		/* net.ipv4.tcp_ecn in the test netns */
+	int retval_active;	/* ecn_init() return value, active open */
+	int retval_passive;	/* ecn_init() return value, passive open */
+	__u32 mode_client;	/* expected ECN mode on the client socket */
+	__u32 mode_server;	/* expected ECN mode on the accepted socket */
+	bool passive_runs;	/* ecn_init() runs on passive side: SYN requests ECN */
+};
+
+/*
+ * net.ipv4.tcp_ecn / ecn_init() values (enum tcp_ecn_mode): 0 == no ECN,
+ * 1 == accept + request RFC3168 ECN, 3 == accept + request AccECN.
+ */
+static const struct ecn_case ecn_cases[] = {
+	{
+		/* The sysctl disables ECN; BPF negotiates RFC3168 ECN. */
+		.name = "bpf_enables_classic",
+		.passive_runs = true,
+		.sysctl_ecn = 0,
+		.retval_active = 1,
+		.retval_passive = 1,
+		.mode_client = TCP_ECN_MODE_RFC3168,
+		.mode_server = TCP_ECN_MODE_RFC3168,
+	},
+	{
+		/* The sysctl disables ECN; BPF negotiates AccECN. */
+		.name = "bpf_enables_accecn",
+		.passive_runs = true,
+		.sysctl_ecn = 0,
+		.retval_active = 3,
+		.retval_passive = 3,
+		.mode_client = TCP_ECN_MODE_ACCECN,
+		.mode_server = TCP_ECN_MODE_ACCECN,
+	},
+	{
+		/*
+		 * The client requests AccECN but the server only accepts
+		 * RFC3168 ECN (< 3): negotiation degrades to RFC3168.
+		 */
+		.name = "passive_clamps_accecn",
+		.passive_runs = true,
+		.sysctl_ecn = 0,
+		.retval_active = 3,
+		.retval_passive = 1,
+		.mode_client = TCP_ECN_MODE_RFC3168,
+		.mode_server = TCP_ECN_MODE_RFC3168,
+	},
+	{
+		/* The server refuses ECN although the sysctl allows it. */
+		.name = "passive_refuses_ecn",
+		.passive_runs = true,
+		.sysctl_ecn = 1,
+		.retval_active = 3,
+		.retval_passive = 0,
+		.mode_client = TCP_ECN_MODE_DISABLED,
+		.mode_server = TCP_ECN_MODE_DISABLED,
+	},
+	{
+		/*
+		 * The client does not request ECN although the sysctl
+		 * allows it, so there is nothing for the server to accept.
+		 */
+		.name = "active_disables_ecn",
+		.passive_runs = false,
+		.sysctl_ecn = 1,
+		.retval_active = 0,
+		.retval_passive = 3,
+		.mode_client = TCP_ECN_MODE_DISABLED,
+		.mode_server = TCP_ECN_MODE_DISABLED,
+	},
+	{
+		/*
+		 * Return values above TCP_ECN_IN_ACCECN_OUT_NOECN fall back
+		 * to the sysctl on both sides.
+		 */
+		.name = "fallback_above_range",
+		.passive_runs = true,
+		.sysctl_ecn = 1,
+		.retval_active = 6,
+		.retval_passive = 6,
+		.mode_client = TCP_ECN_MODE_RFC3168,
+		.mode_server = TCP_ECN_MODE_RFC3168,
+	},
+	{
+		/* Negative return values fall back to the sysctl too. */
+		.name = "fallback_negative",
+		.passive_runs = true,
+		.sysctl_ecn = 1,
+		.retval_active = -1,
+		.retval_passive = -1,
+		.mode_client = TCP_ECN_MODE_RFC3168,
+		.mode_server = TCP_ECN_MODE_RFC3168,
+	},
+};
+
+/*
+ * Connect over loopback and accept() the child socket, so that
+ * passive_established is guaranteed to have run: the listener is woken
+ * up only after tcp_rcv_state_process() moved the child to established.
+ */
+static void do_ecn_connect(int family)
+{
+	const char *addr = family == AF_INET ? "127.0.0.1" : "::1";
+	int server_fd, client_fd, accepted_fd;
+
+	server_fd = start_server(family, SOCK_STREAM, addr, 0, 0);
+	if (!ASSERT_GE(server_fd, 0, "start_server"))
+		return;
+
+	client_fd = connect_to_fd(server_fd, 0);
+	if (ASSERT_OK_FD(client_fd, "connect_to_fd")) {
+		accepted_fd = accept(server_fd, NULL, NULL);
+		if (ASSERT_OK_FD(accepted_fd, "accept"))
+			close(accepted_fd);
+		close(client_fd);
+	}
+
+	close(server_fd);
+}
+
+static void test_ecn(int cgroup_fd, struct bpf_tcp_ops_ecn *skel, int family)
+{
+	struct bpf_link *link;
+	char buf[128];
+	int i;
+
+	link = bpf_map__attach_cgroup_opts(skel->maps.ecn_ops, cgroup_fd, NULL);
+	if (!ASSERT_OK_PTR(link, "attach_ecn_ops"))
+		return;
+
+	for (i = 0; i < ARRAY_SIZE(ecn_cases); i++) {
+		const struct ecn_case *c = &ecn_cases[i];
+
+		snprintf(buf, sizeof(buf), "%d", c->sysctl_ecn);
+		if (!ASSERT_OK(write_sysctl("/proc/sys/net/ipv4/tcp_ecn", buf),
+			       "write_sysctl_tcp_ecn"))
+			break;
+
+		skel->bss->ecn_retval_active = c->retval_active;
+		skel->bss->ecn_retval_passive = c->retval_passive;
+		skel->bss->ecn_seed_active = -1;
+		skel->bss->ecn_seed_passive = -1;
+		skel->bss->ecn_active_cnt = 0;
+		skel->bss->ecn_passive_cnt = 0;
+		skel->bss->ecn_mode_client = 0xdead;
+		skel->bss->ecn_mode_server = 0xdead;
+
+		do_ecn_connect(family);
+
+		/*
+		 * ecn_init() runs once on the active side. On the passive side it
+		 * runs only if the SYN requested ECN (tcp_ecn_create_request()).
+		 */
+		snprintf(buf, sizeof(buf), "%s: active_cnt", c->name);
+		ASSERT_EQ(skel->bss->ecn_active_cnt, 1, buf);
+		snprintf(buf, sizeof(buf), "%s: passive_cnt", c->name);
+		ASSERT_EQ(skel->bss->ecn_passive_cnt, c->passive_runs ? 1 : 0, buf);
+
+		/* bpf_get_retval() must be seeded with the sysctl value. */
+		snprintf(buf, sizeof(buf), "%s: seed_active", c->name);
+		ASSERT_EQ(skel->bss->ecn_seed_active, c->sysctl_ecn, buf);
+		snprintf(buf, sizeof(buf), "%s: seed_passive", c->name);
+		ASSERT_EQ(skel->bss->ecn_seed_passive,
+			  c->passive_runs ? c->sysctl_ecn : -1, buf);
+
+		snprintf(buf, sizeof(buf), "%s: mode_client", c->name);
+		ASSERT_EQ(skel->bss->ecn_mode_client, c->mode_client, buf);
+		snprintf(buf, sizeof(buf), "%s: mode_server", c->name);
+		ASSERT_EQ(skel->bss->ecn_mode_server, c->mode_server, buf);
+	}
+
+	bpf_link__destroy(link);
+}
+
+static void run_ecn_subtest(int family)
+{
+	struct bpf_tcp_ops_ecn *skel = NULL;
+	struct netns_obj *ns = NULL;
+	int cgroup_fd;
+
+	cgroup_fd = test__join_cgroup(CGROUP_PATH);
+	if (!ASSERT_GE(cgroup_fd, 0, "join_cgroup"))
+		return;
+
+	ns = netns_new(TEST_NETNS, true);
+	if (!ASSERT_OK_PTR(ns, "netns_new"))
+		goto done;
+
+	skel = bpf_tcp_ops_ecn__open_and_load();
+	if (!ASSERT_OK_PTR(skel, "open_and_load"))
+		goto done;
+
+	test_ecn(cgroup_fd, skel, family);
+
+done:
+	bpf_tcp_ops_ecn__destroy(skel);
+	netns_free(ns);
+	close(cgroup_fd);
+}
+
+void test_bpf_tcp_ops_ecn(void)
+{
+	if (test__start_subtest("ipv4"))
+		run_ecn_subtest(AF_INET);
+	if (test__start_subtest("ipv6"))
+		run_ecn_subtest(AF_INET6);
+}
diff --git a/tools/testing/selftests/bpf/progs/bpf_tcp_ops_ecn.c b/tools/testing/selftests/bpf/progs/bpf_tcp_ops_ecn.c
new file mode 100644
index 000000000000..596566148858
--- /dev/null
+++ b/tools/testing/selftests/bpf/progs/bpf_tcp_ops_ecn.c
@@ -0,0 +1,57 @@
+// SPDX-License-Identifier: GPL-2.0
+/* Copyright (c) 2026 Samsung Electronics Co., Ltd. */
+
+#include "vmlinux.h"
+#include <bpf/bpf_helpers.h>
+#include <bpf/bpf_tracing.h>
+
+/* TCP_ECN_MODE_* bits of tcp_sock::ecn_flags, from include/net/tcp.h */
+#define TCP_ECN_MODE_RFC3168	0x01
+#define TCP_ECN_MODE_ACCECN	0x10
+#define TCP_ECN_MODE_ANY	(TCP_ECN_MODE_RFC3168 | TCP_ECN_MODE_ACCECN)
+
+int ecn_retval_active;		/* ecn_init() return value, active open */
+int ecn_retval_passive;		/* ecn_init() return value, passive open */
+int ecn_seed_active;		/* bpf_get_retval() seen on active open */
+int ecn_seed_passive;		/* bpf_get_retval() seen on passive open */
+__u32 ecn_active_cnt;
+__u32 ecn_passive_cnt;
+__u32 ecn_mode_client;		/* negotiated ECN mode, client socket */
+__u32 ecn_mode_server;		/* negotiated ECN mode, accepted socket */
+
+SEC("struct_ops")
+int BPF_PROG(ecn_ops_ecn_init, struct sock *sk, struct request_sock *req)
+{
+	if (req) {
+		ecn_passive_cnt++;
+		ecn_seed_passive = bpf_get_retval();
+		return ecn_retval_passive;
+	}
+
+	ecn_active_cnt++;
+	ecn_seed_active = bpf_get_retval();
+	return ecn_retval_active;
+}
+
+SEC("struct_ops")
+void BPF_PROG(ecn_ops_active_established, struct sock *sk,
+	      struct sk_buff *skb)
+{
+	ecn_mode_client = ((struct tcp_sock *)sk)->ecn_flags & TCP_ECN_MODE_ANY;
+}
+
+SEC("struct_ops")
+void BPF_PROG(ecn_ops_passive_established, struct sock *sk,
+	      struct sk_buff *skb)
+{
+	ecn_mode_server = ((struct tcp_sock *)sk)->ecn_flags & TCP_ECN_MODE_ANY;
+}
+
+SEC(".struct_ops.link")
+struct bpf_tcp_ops ecn_ops = {
+	.ecn_init = (void *)ecn_ops_ecn_init,
+	.active_established = (void *)ecn_ops_active_established,
+	.passive_established = (void *)ecn_ops_passive_established,
+};
+
+char _license[] SEC("license") = "GPL";
-- 
2.34.1

