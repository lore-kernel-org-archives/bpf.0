Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798807727;
	b=Rt2YU9c/899R8TiPAg9pPa1ljav5koJ38uwAxoX3cBRia+bpuZgz4tteqsoQlei8BrfP
	 Ceq3Areqdj2HUGMzA2V1GIm6Bi9xQz1IToRttRt9OO1WadJDM1JrbOm5vU88wZ5A174mO
	 9fqDILYrJ0zoh2WAVaJA+PJhZzDljjvFxwvLRepSmFg23PkPcf/dk82AMIoQpQOWcB3dc
	 OiQTFk7MYv7LVdq7s0xJYS7fHfJdFg+WTmvxzcHXVVunse+JjW63h6Qa/Z0g84/8BMlF/
	 uLPTH76KhayUar5AYf3xCjsXIuDsRBK+ZZ8za3Y8AnkV+Bd5SobJRqc3eQtS6xNmn2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798807727;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:In-Reply-To:References:Date:Message-ID:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=x23fGRiurJRvMw+d/jO7WO3NOnqlAtvyvC9w47/LNdk=;
	b=m7kacZZKEsFDCHHdPfg/DROOep4bLQh9ElsuyLivScDxUNeb8WrTeYE4SYEXAqDzue9W
	 2ph0bpKgZpmlxbk7Ht6gFlmBQwoo2CIiFk0VAqZlwbrRBcckLyZEAPf6Q3xv1Ryq4hwAp
	 jER4KzeErXR6im7KCIA1VOGMUDp8gbKba4bMDRCcMWvbrggPWUMhSztmpnIvJ8xwhwGOV
	 0iJnSMwgTaAEz10Sl9oWLfhQ7phx6Eb66rrAsgWpQlMWfS0HJy0E88alHEW2w6Uo7ww5l
	 iY1bweAvWdpsdovBDNu2xd5gDKscQo43NkpMO3YGr4w7XF3+OyBGLnER/3hjP1mYRIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=WuIePJhY;
	arc=none smtp.remote-ip=111.22.67.139
Received: from cmccmta6.chinamobile.com (unknown [111.22.67.139])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 054DA606A68E;
	Fri,  1 Jan 2027 12:48:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 054DA606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=WuIePJhY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=WuIePJhYuoJs1xCbmGb+f0l0SDJ+VLm/bh/6r+tKcw3OafixwapJzLc/5oGKQcTXcgELkBlQi+7HM
	 WiZkiZ+dqu6zfQLUv40Dr8SC1mMVqSUCftQvu2kow8z+qb2gziYRGiqb0SU7KUHwWNvb8HtiTyCPHj
	 d4KI9qaCfNx0OqOs=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app01-12001 (RichMail) with SMTP id 2ee16b37a099e19-7829a;
	Fri, 01 Jan 2027 20:48:25 +0800 (CST)
X-RM-TRANSID:2ee16b37a099e19-7829a
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from [198.18.0.60] (unknown[112.23.106.205])
	by rmsmtp-syy-appsvr01-12001 (RichMail) with SMTP id 2ee16b37a098efb-efd9f;
	Fri, 01 Jan 2027 20:48:25 +0800 (CST)
X-RM-TRANSID:2ee16b37a098efb-efd9f
From: Xia Yan <yanxia@cmss.chinamobile.com>
To: bpf@vger.kernel.org, Quentin Monnet <qmo@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>
Cc: netdev@vger.kernel.org, linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org, Alexei Starovoitov <ast@kernel.org>, Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>, Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, Shuah Khan <shuah@kernel.org>, "David S. Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, Jesper Dangaard Brouer <hawk@kernel.org>, John Fastabend <john.fastabend@gmail.com>, Stanislav Fomichev <sdf@fomichev.me>, "Daniel T. Lee" <danieltimlee@gmail.com>, Gyutae Bae <gyutae.bae@navercorp.com>, Siwan Kim <siwan.kim@navercorp.com>, Tianyi Chen <hi@tychen.cc>, yana06070@163.com
Subject: [PATCH bpf-next v2 4/4] selftests/bpf: Check TCX attach order with bpftool
In-Reply-To: <20270101124817.822fd55ae1d04112.cover@cmss.chinamobile.com>
References: <20270101124817.822fd55ae1d04112.cover@cmss.chinamobile.com>
Date: Fri, 01 Jan 2027 20:48:26 +0800
Message-ID: <20270101124826.822fd55ae1d04112.selftest@cmss.chinamobile.com>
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

Given a TCX chain A B C, inserting P before C should give A B P C.
Inserting P after A should give A P B C. Use bpf_prog_query()
to check both orders on ingress and egress.

On ingress, first try to insert P before C while C is loaded but
not yet attached. Verify that the command fails, then attach C
through a BPF link and retry with the same program ID.

Also try an empty string in place of "dev", a zero ID, an ID that
would truncate to A's ID, and conflicting options. Check the chain
and the JSON error on failure so a missing bpftool binary can't
make a negative test pass.

Signed-off-by: Xia Yan <yanxia@cmss.chinamobile.com>
---
 .../selftests/bpf/prog_tests/bpftool_tcx.c    | 128 ++++++++++++++++++
 1 file changed, 128 insertions(+)
 create mode 100644 tools/testing/selftests/bpf/prog_tests/bpftool_tcx.c

diff --git a/tools/testing/selftests/bpf/prog_tests/bpftool_tcx.c b/tools/testing/selftests/bpf/prog_tests/bpftool_tcx.c
new file mode 100644
index 000000000000..3f7018e22f27
--- /dev/null
+++ b/tools/testing/selftests/bpf/prog_tests/bpftool_tcx.c
@@ -0,0 +1,128 @@
+// SPDX-License-Identifier: GPL-2.0-only
+#include <test_progs.h>
+#include "bpftool_helpers.h"
+
+#define LOOPBACK 1
+
+enum { A, B, C, P, NR_PROGS };
+
+static void check_attach(enum bpf_attach_type type, int prog_fd, char *cmd,
+			 const char *error, const __u32 *expected, __u32 nr)
+{
+	__u32 ids[NR_PROGS], count = ARRAY_SIZE(ids);
+	int err, ret, i;
+
+	if (error) {
+		char output[256] = {};
+
+		ret = get_bpftool_command_output(cmd, output, sizeof(output));
+		ASSERT_NEQ(ret, 0, cmd);
+		ASSERT_HAS_SUBSTR(output, "\"error\"", cmd);
+		ASSERT_HAS_SUBSTR(output, error, cmd);
+	} else {
+		ret = run_bpftool_command(cmd);
+		ASSERT_OK(ret, cmd);
+	}
+
+	err = bpf_prog_query(LOOPBACK, type, 0, NULL, ids, &count);
+	if (ASSERT_OK(err, "prog_query") && ASSERT_EQ(count, nr, cmd)) {
+		for (i = 0; i < count; i++)
+			ASSERT_EQ(ids[i], expected[i], cmd);
+	}
+
+	/* Also clean up if an invalid command unexpectedly succeeded. */
+	if (!ret) {
+		err = bpf_prog_detach2(prog_fd, LOOPBACK, type);
+		ASSERT_OK(err, "detach_p");
+	}
+}
+
+static void test_tcx_attach(enum bpf_attach_type type, const char *name,
+			    const int *fd, const __u32 *id)
+{
+	const __u32 before[] = { id[A], id[B], id[P], id[C] };
+	const __u32 after[] = { id[A], id[P], id[B], id[C] };
+	char attach[96], cmd[MAX_BPFTOOL_CMD_LEN];
+	int link_fd, err;
+
+	err = bpf_prog_attach(fd[A], LOOPBACK, type, 0);
+	if (!ASSERT_OK(err, "attach_a"))
+		return;
+	err = bpf_prog_attach(fd[B], LOOPBACK, type, 0);
+	if (!ASSERT_OK(err, "attach_b"))
+		goto detach_a;
+
+	snprintf(attach, sizeof(attach), "net attach %s id %u dev lo",
+		 name, id[P]);
+
+	/* C is loaded but not yet on the chain. */
+	if (type == BPF_TCX_INGRESS) {
+		snprintf(cmd, sizeof(cmd), "-j %s before id %u", attach, id[C]);
+		check_attach(type, fd[P], cmd, "attach failed", id, 2);
+	}
+
+	/* Refer to C by program ID even though it is attached by link. */
+	link_fd = bpf_link_create(fd[C], LOOPBACK, type, NULL);
+	if (!ASSERT_OK_FD(link_fd, "link_c"))
+		goto detach_b;
+
+	snprintf(cmd, sizeof(cmd), "%s before id %u", attach, id[C]);
+	check_attach(type, fd[P], cmd, NULL, before, ARRAY_SIZE(before));
+	snprintf(cmd, sizeof(cmd), "%s after id %u", attach, id[A]);
+	check_attach(type, fd[P], cmd, NULL, after, ARRAY_SIZE(after));
+
+	/* Both directions use the same parser. */
+	if (type == BPF_TCX_INGRESS) {
+		snprintf(cmd, sizeof(cmd),
+			 "-j net attach %s id %u '' lo prepend", name, id[P]);
+		check_attach(type, fd[P], cmd, "expected 'dev'", id, 3);
+
+		snprintf(cmd, sizeof(cmd), "-j %s before id 0", attach);
+		check_attach(type, fd[P], cmd, "invalid program ID", id, 3);
+
+		/* Truncating the ID to 32 bits would select A. */
+		snprintf(cmd, sizeof(cmd), "-j %s after id %llu", attach,
+			 (1ULL << 32) + id[A]);
+		check_attach(type, fd[P], cmd, "invalid program ID", id, 3);
+
+		snprintf(cmd, sizeof(cmd), "-j %s prepend before id %u",
+			 attach, id[C]);
+		check_attach(type, fd[P], cmd, "unexpected argument", id, 3);
+
+		snprintf(cmd, sizeof(cmd), "-j %s before id %u prepend",
+			 attach, id[C]);
+		check_attach(type, fd[P], cmd, "unexpected argument", id, 3);
+	}
+
+	close(link_fd);
+detach_b:
+	ASSERT_OK(bpf_prog_detach2(fd[B], LOOPBACK, type), "detach_b");
+detach_a:
+	ASSERT_OK(bpf_prog_detach2(fd[A], LOOPBACK, type), "detach_a");
+}
+
+void test_ns_bpftool_tcx(void)
+{
+	const struct bpf_insn insns[] = {
+		BPF_MOV64_IMM(BPF_REG_0, TCX_NEXT),
+		BPF_EXIT_INSN(),
+	};
+	int fd[NR_PROGS], i;
+	__u32 id[NR_PROGS];
+
+	for (i = 0; i < NR_PROGS; i++) {
+		fd[i] = bpf_prog_load(BPF_PROG_TYPE_SCHED_CLS, NULL, "GPL",
+				      insns, ARRAY_SIZE(insns), NULL);
+		if (!ASSERT_OK_FD(fd[i], "prog_load"))
+			goto out;
+		id[i] = id_from_prog_fd(fd[i]);
+	}
+
+	if (test__start_subtest("ingress"))
+		test_tcx_attach(BPF_TCX_INGRESS, "tcx_ingress", fd, id);
+	if (test__start_subtest("egress"))
+		test_tcx_attach(BPF_TCX_EGRESS, "tcx_egress", fd, id);
+out:
+	while (i--)
+		close(fd[i]);
+}


