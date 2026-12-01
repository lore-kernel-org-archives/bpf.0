Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796146428;
	b=IJQJR1gdGxuseB7G/5vC6IHChV3KINJiQ2EI7yIH9B/b0AoYKqWzZVN6meY6icZDhB1y
	 mQmPqbUSCCHSv0TfHwyvottm+hNyrB4cpKMFJHO0rC5Cnf5aS1Pd+/SUci+5reroAQvbL
	 bmUQzJfQD1j7EZqf02wH7V89BOFpvxwhFX87cTiBI4UKAikfRtvcUi4ZMJX345wI1btx1
	 ZtYYTVvw/KgluUnONzF+MnKKkbbzTIY7TSXU7tLhh6mTAi4gBJtsbSfcePn+tJXKbsyXd
	 kL8dQOqmTeiQPo+fmaLFWpUm0iQmmWwoP4WQS/q0FOCeo5mJ+opQt5sGYbEFtm12grg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796146428;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=7KEvqQHmsNOWHgQFTzAGaCs6CfehICXJsJlOc6Yb05Y=;
	b=hkofZlJEpfVUG2fPXrHLywPdLthdU/suI8/2GBcRFz9ejViRpM1or9IejgHCWWZFnP86
	 HrVPM5QFkGo9iqc0cVafNuRq9+VkYikprihZFzE3ki7dLP3p0F8C6wH1jWXyMxR0p9DRH
	 EvDAZPEmM/zZ39oqE23Zetcf+FwzYnPKy7TRUFjER1hJCQOoTU/7m8chMwk4QVze7Ce6P
	 TswZsCPRAT2A8xZ6gIGq6Iv3rA6OnTzwrcso7nrACMstvvvqcYT7nfvYswHBnXuTEs6Ah
	 TmiNU7ydWH7K031Hn0PFlBl70UX+An6MRAT54t8Ujo2Q7bPs2pZFvcq4Jy5gnE4rXvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--sidnayyar.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lhhNWg3g;
	arc=none smtp.remote-ip=209.85.222.197
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F00A606A69D
	for <bpf@vger.kernel.org>; Tue,  1 Dec 2026 17:33:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F00A606A69D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--sidnayyar.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lhhNWg3g
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94970ad532bso1147760585a.0
        for <bpf@vger.kernel.org>; Tue, 01 Dec 2026 09:33:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796146427; x=1796751227; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7KEvqQHmsNOWHgQFTzAGaCs6CfehICXJsJlOc6Yb05Y=;
        b=lhhNWg3gxmq6rX8Uu0pAm9zk6Ixq+I3FDy5l8uiKvVPg67CoqmRgPjswGg2mNvMgdc
         QalMl9x7bQRJlU6JZFtRTr9gZ3vhdFj9C3QMBITy5pkdcldFd2hiqXFYXfN3JuYVHLjo
         F4hAHmgMXie88Y48j1CkDBlo2m12Rro9CLDiAnl4tm3IYl5ZYuGsmR7CSvtoGMyb5FDa
         cXNSI44MLeQlmxgEDE65YMJKW9c/XBrpUT/JpkaTDSiaSCIF4VKaJDR9kEcnJ9br/6WZ
         axi4Nua8bMvhW1csWhVWu1Wlh/PEx3ioJu7Rxll5ZFR+4UUcrLQxzvMwfptNNiClGQ6A
         EPxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796146427; x=1796751227;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7KEvqQHmsNOWHgQFTzAGaCs6CfehICXJsJlOc6Yb05Y=;
        b=fH/e0cIbY+Ju7jq/OrtDt0Y6LHIgceHcJ6S181T9gelHeR95RQQ4Q3bu3tPe6NZmxa
         xA0Pf37yClrV62BJt8EQT49c1gQcZieBH60pAAUdo+o7ioT8ESil8wKKmDXdbKvPIwaK
         GJ1aL1jwtk93MjHikEq2k6NxWfN+trow6Aan+4BzEw/iG+oldS0n19KQyct9KPYuXw+3
         x7hYjvy9EfOluIw4MeEFGOtmXjL87MsVMpi9HlFV3dcIb+zc21ngSCl12rGFfsYqexID
         PXXzunNfgSWTHgKi5qxZ0ixtCw7e/GoyuGxxOAVCXW7Pad3wY8h7TQsCnaeSFhMic6Qf
         60GA==
X-Gm-Message-State: APuU4Z/CKJxI77TaI86RmDUrMw/ViZDj7v9Rj/TBhsezAeM3Mep7gdSa
	xj/gJIcnl0p181fn+P2KdUFDbbg7xHDI3Pp2br6F2TZdgHsTm0m+sBw+Agag3QKx8K8Pz/qGQDZ
	UTpG0o+jUf6W3tDVlKA==
X-Received: from qkld23.prod.google.com ([2002:a05:620a:1377:b0:93f:2ede:1069])
 (user=sidnayyar job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:620a:29c5:b0:947:7857:bb7c with SMTP id af79cd13be357-949ba9e257emr6605355585a.33.1796146427014;
 Tue, 01 Dec 2026 09:33:47 -0800 (PST)
Date: Tue, 01 Dec 2026 17:33:40 +0000
In-Reply-To: <20261201-lskel-struct-ops-v3-0-057f3d23ac0c@google.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261201-lskel-struct-ops-v3-0-057f3d23ac0c@google.com>
X-Mailer: b4 0.14.3
Message-ID: <20261201-lskel-struct-ops-v3-4-057f3d23ac0c@google.com>
Subject: [PATCH bpf-next v3 4/4] selftests/bpf: Add light skeleton struct_ops tests
From: Siddharth Nayyar <sidnayyar@google.com>
To: Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	John Fastabend <john.fastabend@gmail.com>, Andrii Nakryiko <andrii@kernel.org>, 
	Eduard Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>, 
	Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	Quentin Monnet <qmo@kernel.org>, Shuah Khan <shuah@kernel.org>
Cc: bpf@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, Anton Protopopov <a.s.protopopov@gmail.com>, 
	Giuliano Procida <gprocida@google.com>, Neill Kapron <nkapron@google.com>, 
	"=?utf-8?q?Thi=C3=A9baud_Weksteen?=" <tweek@google.com>, Maxime Ripard <mripard@kernel.org>, 
	Siddharth Nayyar <sidnayyar@google.com>
Content-Type: text/plain; charset="utf-8"

Add selftests exercising BPF_MAP_TYPE_STRUCT_OPS support in light
skeletons across both vmlinux and kernel module BTF targets:

- struct_ops_vmlinux.c defines a SEC(".struct_ops.link")
  tcp_congestion_ops map in vmlinux BTF, testing open/load, link
  attachment, callback invocation over a loopback TCP connection,
  and unregistration upon detach.
- struct_ops_mod.c defines two SEC(".struct_ops.link") maps targeting
  bpf_testmod_ops in module BTF (including a reordered struct
  bpf_testmod_ops___v2 with a zeroed field absent from the kernel, a
  NULL void * callback placeholder, and a shared callback), testing
  kernel-side object-BTF resolution, scalar member copying, detach, and
  per-map re-attachment.
- invalid_local_btf verifies that BPF_MAP_UPDATE_ELEM rejects crafted
  local BTF structs whose INT members extend past the local struct size,
  use non-byte-aligned bit offsets, or encode non-kflag bitfields.

Signed-off-by: Siddharth Nayyar <sidnayyar@google.com>
---
 tools/testing/selftests/bpf/Makefile.skel          |   3 +-
 .../selftests/bpf/prog_tests/struct_ops_lskel.c    | 200 +++++++++++++++++++++
 tools/testing/selftests/bpf/progs/struct_ops_mod.c |  53 ++++++
 .../selftests/bpf/progs/struct_ops_vmlinux.c       |  42 +++++
 4 files changed, 297 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/bpf/Makefile.skel b/tools/testing/selftests/bpf/Makefile.skel
index 45e4ce5dca4d..334342928d01 100644
--- a/tools/testing/selftests/bpf/Makefile.skel
+++ b/tools/testing/selftests/bpf/Makefile.skel
@@ -34,7 +34,8 @@ LINKED_SKELS := test_static_linked.skel.h linked_funcs.skel.h		\
 LSKELS := fexit_sleep.c trace_printk.c trace_vprintk.c map_ptr_kern.c 	\
 	core_kern.c core_kern_overflow.c test_ringbuf.c			\
 	test_ringbuf_n.c test_ringbuf_map_key.c test_ringbuf_write.c    \
-	test_ringbuf_overwrite.c callx_rodata.c many_progs.c
+	test_ringbuf_overwrite.c callx_rodata.c many_progs.c		\
+	struct_ops_vmlinux.c struct_ops_mod.c
 
 LSKELS_SIGNED := fentry_test.c fexit_test.c atomics.c
 
diff --git a/tools/testing/selftests/bpf/prog_tests/struct_ops_lskel.c b/tools/testing/selftests/bpf/prog_tests/struct_ops_lskel.c
new file mode 100644
index 000000000000..a1fe16af6934
--- /dev/null
+++ b/tools/testing/selftests/bpf/prog_tests/struct_ops_lskel.c
@@ -0,0 +1,200 @@
+// SPDX-License-Identifier: GPL-2.0
+
+#include <linux/btf.h>
+#include <test_progs.h>
+#include "network_helpers.h"
+#include "test_btf.h"
+#include "struct_ops_vmlinux.lskel.h"
+#include "struct_ops_mod.lskel.h"
+
+static int set_tcp_ca_cb(int fd, void *opts)
+{
+	const char *tcp_ca = opts;
+
+	if (!ASSERT_OK(setsockopt(fd, IPPROTO_TCP, TCP_CONGESTION,
+				  tcp_ca, strlen(tcp_ca)), "setsockopt"))
+		return -1;
+	return 0;
+}
+
+static void test_vmlinux(void)
+{
+	char tcp_ca[] = "bpf_lskel_ca";
+	struct network_helper_opts opts = {
+		.post_socket_cb	= set_tcp_ca_cb,
+		.cb_opts	= tcp_ca,
+	};
+	struct struct_ops_vmlinux_lskel *skel;
+	int srv_fd = -1, cli_fd = -1, sock_fd = -1;
+	int err;
+
+	skel = struct_ops_vmlinux_lskel__open_and_load();
+	if (!ASSERT_OK_PTR(skel, "open_and_load"))
+		return;
+
+	err = struct_ops_vmlinux_lskel__attach(skel);
+	if (!ASSERT_OK(err, "attach"))
+		goto cleanup;
+
+	srv_fd = start_server_str(AF_INET6, SOCK_STREAM, NULL, 0, &opts);
+	if (!ASSERT_NEQ(srv_fd, -1, "start_server_str"))
+		goto cleanup;
+
+	cli_fd = connect_to_fd_opts(srv_fd, &opts);
+	if (!ASSERT_NEQ(cli_fd, -1, "connect_to_fd_opts"))
+		goto cleanup;
+
+	ASSERT_GT(skel->bss->ca_init_cnt, 0, "ca_init_cnt");
+
+	close(cli_fd);
+	cli_fd = -1;
+	close(srv_fd);
+	srv_fd = -1;
+
+	struct_ops_vmlinux_lskel__detach(skel);
+	ASSERT_EQ(skel->links.lskel_ca_fd, 0, "lskel_ca_fd_detached");
+
+	/* Verify congestion control was unregistered on detach */
+	sock_fd = socket(AF_INET6, SOCK_STREAM, 0);
+	if (!ASSERT_GE(sock_fd, 0, "socket"))
+		goto cleanup;
+
+	err = setsockopt(sock_fd, IPPROTO_TCP, TCP_CONGESTION,
+			 tcp_ca, strlen(tcp_ca));
+	ASSERT_EQ(err, -1, "setsockopt_after_detach");
+	ASSERT_EQ(errno, ENOENT, "errno_after_detach");
+
+cleanup:
+	if (sock_fd != -1)
+		close(sock_fd);
+	if (cli_fd != -1)
+		close(cli_fd);
+	if (srv_fd != -1)
+		close(srv_fd);
+	struct_ops_vmlinux_lskel__destroy(skel);
+}
+
+static void test_module(void)
+{
+	struct struct_ops_mod_lskel *skel;
+	int err, link_fd;
+
+	if (!env.has_testmod) {
+		test__skip();
+		return;
+	}
+
+	skel = struct_ops_mod_lskel__open_and_load();
+	if (!ASSERT_OK_PTR(skel, "open_and_load"))
+		return;
+
+	err = struct_ops_mod_lskel__attach(skel);
+	if (!ASSERT_OK(err, "attach"))
+		goto cleanup;
+
+	ASSERT_GT(skel->links.testmod_1_fd, 0, "testmod_1_fd");
+	ASSERT_GT(skel->links.testmod_2_fd, 0, "testmod_2_fd");
+	ASSERT_EQ(skel->bss->test_1_cnt, 2, "test_1_cnt");
+	ASSERT_EQ(skel->bss->testmod_1_result, 17, "testmod_1_result");
+	ASSERT_EQ(skel->bss->testmod_2_result, 28, "testmod_2_result");
+
+	struct_ops_mod_lskel__detach(skel);
+	ASSERT_EQ(skel->links.testmod_1_fd, 0, "testmod_1_fd_detached");
+	ASSERT_EQ(skel->links.testmod_2_fd, 0, "testmod_2_fd_detached");
+	memset(skel->bss, 0, sizeof(*skel->bss));
+
+	link_fd = struct_ops_mod_lskel__testmod_1__attach(skel);
+	if (!ASSERT_GT(link_fd, 0, "testmod_1_attach"))
+		goto cleanup;
+
+	ASSERT_EQ(skel->bss->test_1_cnt, 1, "reattach_test_1_cnt");
+	ASSERT_EQ(skel->bss->testmod_1_result, 17, "reattach_testmod_1_result");
+	ASSERT_EQ(skel->bss->testmod_2_result, 0, "reattach_testmod_2_result");
+
+cleanup:
+	struct_ops_mod_lskel__destroy(skel);
+}
+
+static void check_crafted_btf(const char *field_name, __u32 int_off,
+			      __u32 int_bits, __u32 int_sz, __u32 member_bit_off)
+{
+	const char *tname = "tcp_congestion_ops";
+	const char *iname = "u32";
+	struct {
+		struct btf_header hdr;
+		__u32 types[10];
+		char strs[64];
+	} raw = {};
+	LIBBPF_OPTS(bpf_map_create_opts, opts,
+		    .map_flags = BPF_F_LINK,
+		    .btf_value_type_id = 2,
+	);
+	__u32 iname_off, tname_off, fname_off, str_len;
+	__u32 key = 0, val = 0;
+	int btf_fd = -1, map_fd = -1, err;
+
+	str_len = 1;
+	iname_off = str_len;
+	strcpy(raw.strs + str_len, iname);
+	str_len += strlen(iname) + 1;
+	tname_off = str_len;
+	strcpy(raw.strs + str_len, tname);
+	str_len += strlen(tname) + 1;
+	fname_off = str_len;
+	strcpy(raw.strs + str_len, field_name);
+	str_len += strlen(field_name) + 1;
+
+	raw.hdr.magic = BTF_MAGIC;
+	raw.hdr.version = BTF_VERSION;
+	raw.hdr.hdr_len = sizeof(raw.hdr);
+	raw.hdr.type_len = sizeof(raw.types);
+	raw.hdr.str_off = sizeof(raw.types);
+	raw.hdr.str_len = str_len;
+
+	memcpy(raw.types, (__u32 []) {
+		BTF_TYPE_INT_ENC(iname_off, 0, int_off, int_bits, int_sz),
+		BTF_STRUCT_ENC(tname_off, 1, sizeof(val)),
+		BTF_MEMBER_ENC(fname_off, 1, member_bit_off),
+	}, sizeof(raw.types));
+
+	btf_fd = bpf_btf_load(&raw, sizeof(raw.hdr) + sizeof(raw.types) + str_len, NULL);
+	if (!ASSERT_GE(btf_fd, 0, "bpf_btf_load"))
+		return;
+
+	opts.btf_fd = btf_fd;
+	map_fd = bpf_map_create(BPF_MAP_TYPE_STRUCT_OPS, "crafted_st_ops",
+				sizeof(key), sizeof(val), 1, &opts);
+	if (!ASSERT_GE(map_fd, 0, "bpf_map_create"))
+		goto cleanup;
+
+	err = bpf_map_update_elem(map_fd, &key, &val, 0);
+	ASSERT_EQ(err, -EINVAL, "map_update_elem_rejected");
+
+cleanup:
+	if (map_fd >= 0)
+		close(map_fd);
+	if (btf_fd >= 0)
+		close(btf_fd);
+}
+
+static void test_invalid_local_btf(void)
+{
+	/* Matched member whose INT size extends past the local struct */
+	check_crafted_btf("flags", 0, 8, 4, 24);
+	/* Absent member whose INT size extends past the local struct */
+	check_crafted_btf("absent", 0, 8, 4096, 0);
+	/* Non-kflag non-byte-aligned member bit offset */
+	check_crafted_btf("absent", 0, 4, 1, 4);
+	/* Non-kflag bitfield INT with non-zero bit offset */
+	check_crafted_btf("flags", 8, 8, 4, 0);
+}
+
+void test_struct_ops_lskel(void)
+{
+	if (test__start_subtest("vmlinux"))
+		test_vmlinux();
+	if (test__start_subtest("module"))
+		test_module();
+	if (test__start_subtest("invalid_local_btf"))
+		test_invalid_local_btf();
+}
diff --git a/tools/testing/selftests/bpf/progs/struct_ops_mod.c b/tools/testing/selftests/bpf/progs/struct_ops_mod.c
new file mode 100644
index 000000000000..01cbdd39f60b
--- /dev/null
+++ b/tools/testing/selftests/bpf/progs/struct_ops_mod.c
@@ -0,0 +1,53 @@
+// SPDX-License-Identifier: GPL-2.0
+
+#include <vmlinux.h>
+#include <bpf/bpf_helpers.h>
+#include <bpf/bpf_tracing.h>
+#include "../test_kmods/bpf_testmod.h"
+
+char _license[] SEC("license") = "GPL";
+
+int test_1_cnt = 0;
+int testmod_1_result = 0;
+int testmod_2_result = 0;
+
+SEC("struct_ops/test_1")
+int BPF_PROG(test_1)
+{
+	test_1_cnt++;
+	return 0;
+}
+
+SEC("struct_ops/test_2")
+void BPF_PROG(test_2, int a, int b)
+{
+	testmod_1_result = a + b;
+}
+
+SEC("struct_ops/test_2_v2")
+void BPF_PROG(test_2_v2, int a, int b)
+{
+	testmod_2_result = a * b;
+}
+
+SEC(".struct_ops.link")
+struct bpf_testmod_ops testmod_1 = {
+	.test_1 = (void *)test_1,
+	.test_2 = (void *)test_2,
+	.data = 13,
+};
+
+struct bpf_testmod_ops___v2 {
+	int data;
+	int zeroed_missing;
+	void *test_refcounted;
+	void (*test_2)(int a, int b);
+	int (*test_1)(void);
+};
+
+SEC(".struct_ops.link")
+struct bpf_testmod_ops___v2 testmod_2 = {
+	.data = 7,
+	.test_2 = (void *)test_2_v2,
+	.test_1 = (void *)test_1,
+};
diff --git a/tools/testing/selftests/bpf/progs/struct_ops_vmlinux.c b/tools/testing/selftests/bpf/progs/struct_ops_vmlinux.c
new file mode 100644
index 000000000000..1d8b573ad799
--- /dev/null
+++ b/tools/testing/selftests/bpf/progs/struct_ops_vmlinux.c
@@ -0,0 +1,42 @@
+// SPDX-License-Identifier: GPL-2.0
+
+#include "bpf_tracing_net.h"
+#include <bpf/bpf_helpers.h>
+#include <bpf/bpf_tracing.h>
+
+char _license[] SEC("license") = "GPL";
+
+int ca_init_cnt = 0;
+
+SEC("struct_ops/ca_lskel_init")
+void BPF_PROG(ca_lskel_init, struct sock *sk)
+{
+	ca_init_cnt++;
+}
+
+SEC("struct_ops/ca_lskel_cong_control")
+void BPF_PROG(ca_lskel_cong_control, struct sock *sk, __u32 ack, int flag,
+	      const struct rate_sample *rs)
+{
+}
+
+SEC("struct_ops/ca_lskel_ssthresh")
+__u32 BPF_PROG(ca_lskel_ssthresh, struct sock *sk)
+{
+	return tcp_sk(sk)->snd_ssthresh;
+}
+
+SEC("struct_ops/ca_lskel_undo_cwnd")
+__u32 BPF_PROG(ca_lskel_undo_cwnd, struct sock *sk)
+{
+	return tcp_sk(sk)->snd_cwnd;
+}
+
+SEC(".struct_ops.link")
+struct tcp_congestion_ops lskel_ca = {
+	.init = (void *)ca_lskel_init,
+	.cong_control = (void *)ca_lskel_cong_control,
+	.ssthresh = (void *)ca_lskel_ssthresh,
+	.undo_cwnd = (void *)ca_lskel_undo_cwnd,
+	.name = "bpf_lskel_ca",
+};

-- 
2.56.1.839.g22a8290db9-goog

