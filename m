Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796819045;
	b=qrpk0ESMa4QIuvfsng2WcCcb63PolNVp0eZi3QmR5I6k/RMrGsNtcv4YuB6S6DuIuITG
	 XuBUQQWxU0MfvbCcCwxUzrx9/582575G0QY1e+BC8Gafavl1YX8ePPrniLEG3g+POStvz
	 MK1AZFd0V9xfeUErVMQZj/x2G4+xVZq4NbonNxszgh3Gcm7DFJdnvipVOBXlhUYh2KbYW
	 EpRi0DpwThZJx31daoxWfEG9LirKGN53PQvImSB9/2ZEPur2fi1hyT4ekp0SUzyDz+0oJ
	 PMlbG7rvYUXXNxiz1XHdxSnUvkOaYLc0L4KYwHLDMIfCiiXl7cpx6CrNJZ81hKNCzAg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796819045;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=QDJGqkCaM570oWAJa9xjDI9M2Q3195NvtqAKdNGKPJ0=;
	b=lQiVk8iz6K6KK3UguN19Yb1tRSYy0PsA7w4yfv6d2JlHBW3KDlGBKggaSt1IsghRnYgq
	 dXBOjTwjg9jf2KdVx9HaXX5pol0FsOHWlMZBAXJCrQUa9Uf4iCwEez9x2i4bra5ovTlAm
	 1mQwRL+vOlEQVlsPM0QRAnIzjXUFjRGFDcGvCqAZ0QNO3FksQ7hJfySdox5D+Xcs/phD1
	 4tJbHxdmRVOEdFf5Vqb8MptVwzZmpkg5jbL71BzR4yXxTZTjU3VEDcsI7CCPmTKjS2P2K
	 k8IlYUX/LAOme9x/plROzwnkNGoNksQz6t/3lHaHlAFmbN5Zmi6iXGyCSBmWtSnXLEg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jpTtBPMu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69568606A685;
	Wed,  9 Dec 2026 12:24:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jpTtBPMu
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796819045;
	b=YZjrfEdXqLcyZGv3C/J2GtWkVnO3/jd411jfE/3u7zAhMFdFbs8dspSiyTgYWPMXN0jM
	 zErQMT9K5wSfIGpvW4JCnawL2dO9ndXs4r72yNi++w9ENbC8Jf7A3lDe62zFuLVYsgyc4
	 Ih8GckMi9vEqRhXTdIkm1FFEsmlwpL9SMR3sXrIoftznUm4cu85uej62RuT/wwyaXmIWG
	 QhwXMfHA8byrNMxVH7NW3/00Xgisy4fu2qoKAU3urgZkC0HG3q6V2G/t/HNa83ts0S6Vz
	 f0OG1K5JOz8YjBdin8eS97c61p8s3gsezz7jIasEDk3rjYA6LOuTsTV80vKznZClSdg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796819045;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=QDJGqkCaM570oWAJa9xjDI9M2Q3195NvtqAKdNGKPJ0=;
	b=HMWlEO0OX9ombHvZ1TbWTBpW6L1f2xp1zDyZyN2s0NHU8gqbJaVavn4mWoXRbvrITH/I
	 BPxuJMaLJ6deRAnPimBjBLEB+Vw2w5I/eRQK3SkWWrql4Btzd0Jn17XvBTH3ezNP8BAUB
	 rT4EoDLrohNzDThaNz2eAcvmgLnAUzUiEWJUm+IFbwm97PfTqiqgt1/KA6uWBUUTamOgs
	 CeexE9jJoCLySILzPL7oEspfJfUrbXtJ9m0D49h16mtX5evNi7Duuk7OKO3NnLi1C/TV2
	 qdqL4eklDcfXzo6e84em/x6QG8Lj6Rbcq/e3Xvix9ZlUDXLvTMPGYr/36njRRh5oSug==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 05B901F00A06;
	Wed,  9 Dec 2026 12:24:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796819045;
	bh=QDJGqkCaM570oWAJa9xjDI9M2Q3195NvtqAKdNGKPJ0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=jpTtBPMuQl9l8NDGP2sCwMSfbWs8I7fSgLK2PkSR8FgcC5btnmtiWWISDC/QLyzEo
	 Mc4lsnrWU1SWlq7yNpelWDhy2mSqg7ps7aRXd8bxKs3KgbBKtY1Gn6x9RoIOmXAwR8
	 ZGbKN28TCB92v5+1Z3im4lvQXEOQo/3yqwmw3ephl7W5r9gPSJQBor/BeOTOZQebuI
	 GcGwmZDNE0sYAvM9+f+SM8cUNfwPlGb4v09AvqioVxnrSTS4pj2CmpDUCOzWqEXW47
	 3ygxL9Wxn2Z6++guk5fq8FimxXoG4lLBDVFczxtOjL0CT1QhAN5Sj0NYFOsFJ9rKwg
	 SiUu9FbWto1Jg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8A910518FC;
	Wed,  9 Dec 2026 12:24:03 +0000 (UTC)
From: =?utf-8?q?Geyslan_Greg=C3=B3rio_via_B4_Relay?= <devnull+gg.condado.dev@kernel.org>
Date: Wed, 09 Dec 2026 09:24:03 -0300
Subject: [PATCH bpf-next v3 3/3] selftests/bpf: Test weak typed ksyms
 without vmlinux BTF
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261209-libbpf-weak-typed-ksyms-no-vmlinux-btf-v3-3-a2edc9dd0560@condado.dev>
References: <20261209-libbpf-weak-typed-ksyms-no-vmlinux-btf-v3-0-a2edc9dd0560@condado.dev>
In-Reply-To: <20261209-libbpf-weak-typed-ksyms-no-vmlinux-btf-v3-0-a2edc9dd0560@condado.dev>
To: bpf@vger.kernel.org
Cc: Andrii Nakryiko <andrii@kernel.org>, 
 Eduard Zingerman <eddyz87@gmail.com>, 
 Ihor Solodrai <ihor.solodrai@linux.dev>, 
 Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
 Kumar Kartikeya Dwivedi <memxor@gmail.com>, 
 Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
 Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
 Emil Tsalapatis <emil@etsalapatis.com>, Samuel Wu <wusamuel@google.com>, 
 Shuah Khan <shuah@kernel.org>, linux-kselftest@vger.kernel.org, 
 linux-kernel@vger.kernel.org, tweek@google.com, 
 =?utf-8?q?Geyslan_Greg=C3=B3rio?= <gg@condado.dev>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796819042; l=4785;
 i=gg@condado.dev; s=20261205; h=from:subject:message-id;
 bh=gRW7NCFJmXtxM+wB5nfDA3sdUup8lSxBlX3uP3FCK2c=;
 b=Ifx/6JMO4iImjCZSZ3suMHHBED8SOENZDuTzqyIubjCHGEAWjCLjV55eST69SXPe6cz1XTP70
 p7NyXkVZ45ODi+7Hwm8aplPSx42o0+qe0O7gE3bLK9g9KjXZ4R/hFX6
X-Developer-Key: i=gg@condado.dev; a=ed25519;
 pk=iqdtnNU73f31AFToNb/1HhaWgNZlFWKaIzcm7iTVwI4=
X-Endpoint-Received: by B4 Relay for gg@condado.dev/20261205 with
 auth_id=1757
X-Original-From: =?utf-8?q?Geyslan_Greg=C3=B3rio?= <gg@condado.dev>
Reply-To: gg@condado.dev
Content-Transfer-Encoding: 8bit

From: Geyslan Gregório <gg@condado.dev>

Add a subtest that loads an object whose typed ksyms are all weak, a
variable and a kfunc pair, when libbpf finds no kernel BTF. It has to
load, and its program has to see them as absent. The object also has a
typeless ksym, so libbpf reads /proc/kallsyms, which lists the typed
variable too.

The test kernel has BTF, so the subtest runs in a child that hides
/sys/kernel/btf in a mount namespace of its own. It is skipped where
libbpf still finds kernel BTF in a vmlinux image.

Signed-off-by: Geyslan Gregório <gg@condado.dev>
---
 tools/testing/selftests/bpf/prog_tests/ksyms_btf.c | 67 ++++++++++++++++++++++
 .../selftests/bpf/progs/test_ksyms_weak_no_btf.c   | 33 +++++++++++
 2 files changed, 100 insertions(+)

diff --git a/tools/testing/selftests/bpf/prog_tests/ksyms_btf.c b/tools/testing/selftests/bpf/prog_tests/ksyms_btf.c
index 1bc3089f10fc..2cf0a8827b88 100644
--- a/tools/testing/selftests/bpf/prog_tests/ksyms_btf.c
+++ b/tools/testing/selftests/bpf/prog_tests/ksyms_btf.c
@@ -1,6 +1,10 @@
 // SPDX-License-Identifier: GPL-2.0
 /* Copyright (c) 2020 Google */
 
+#define _GNU_SOURCE
+#include <sched.h>
+#include <sys/mount.h>
+#include <sys/wait.h>
 #include <test_progs.h>
 #include <bpf/libbpf.h>
 #include <bpf/btf.h>
@@ -8,6 +12,7 @@
 #include "test_ksyms_btf_null_check.skel.h"
 #include "test_ksyms_weak.skel.h"
 #include "test_ksyms_weak.lskel.h"
+#include "test_ksyms_weak_no_btf.skel.h"
 #include "test_ksyms_btf_write_check.skel.h"
 #include "test_ksyms_strong_typeless.lskel.h"
 
@@ -139,6 +144,65 @@ static void test_weak_syms_lskel(void)
 	test_ksyms_weak_lskel__destroy(skel);
 }
 
+/*
+ * Runs in a child, which hides /sys/kernel/btf in a mount namespace of its
+ * own: libbpf then finds no kernel BTF, as on a kernel built without it.
+ */
+static int weak_syms_no_vmlinux_btf(void)
+{
+	LIBBPF_OPTS(bpf_test_run_opts, topts);
+	struct test_ksyms_weak_no_btf *skel;
+	struct btf *btf;
+	int prog_fd, ret = 1;
+
+	if (unshare(CLONE_NEWNS) ||
+	    mount("", "/", "", MS_REC | MS_PRIVATE, NULL))
+		return 1;
+	if (mount("none", "/sys/kernel/btf", "tmpfs", 0, NULL) &&
+	    errno != ENOENT)
+		return 1;
+
+	/* libbpf also reads kernel BTF from a vmlinux image, if it finds one */
+	btf = btf__load_vmlinux_btf();
+	if (!libbpf_get_error(btf)) {
+		btf__free(btf);
+		return 2;
+	}
+
+	skel = test_ksyms_weak_no_btf__open_and_load();
+	if (!skel)
+		return 1;
+
+	prog_fd = bpf_program__fd(skel->progs.handler);
+	if (!bpf_prog_test_run_opts(prog_fd, &topts))
+		ret = skel->data->out__typed_var || skel->data->out__kfunc;
+	test_ksyms_weak_no_btf__destroy(skel);
+	return ret;
+}
+
+static void test_weak_syms_no_vmlinux_btf(void)
+{
+	int status;
+	pid_t pid;
+
+	pid = fork();
+	if (!ASSERT_GE(pid, 0, "fork"))
+		return;
+	if (pid == 0)
+		_exit(weak_syms_no_vmlinux_btf());
+
+	if (!ASSERT_EQ(waitpid(pid, &status, 0), pid, "waitpid") ||
+	    !ASSERT_TRUE(WIFEXITED(status), "exited"))
+		return;
+	if (WEXITSTATUS(status) == 2) {
+		printf("%s:SKIP:kernel BTF found outside /sys/kernel/btf\n",
+		       __func__);
+		test__skip();
+		return;
+	}
+	ASSERT_EQ(WEXITSTATUS(status), 0, "weak ksyms without vmlinux BTF");
+}
+
 static void test_strong_typeless_lskel(void)
 {
 	struct test_ksyms_strong_typeless_lskel *skel;
@@ -199,6 +263,9 @@ void test_ksyms_btf(void)
 	if (test__start_subtest("weak_ksyms_lskel"))
 		test_weak_syms_lskel();
 
+	if (test__start_subtest("weak_ksyms_no_vmlinux_btf"))
+		test_weak_syms_no_vmlinux_btf();
+
 	if (test__start_subtest("strong_typeless_lskel"))
 		test_strong_typeless_lskel();
 
diff --git a/tools/testing/selftests/bpf/progs/test_ksyms_weak_no_btf.c b/tools/testing/selftests/bpf/progs/test_ksyms_weak_no_btf.c
new file mode 100644
index 000000000000..67c9e2ddcd27
--- /dev/null
+++ b/tools/testing/selftests/bpf/progs/test_ksyms_weak_no_btf.c
@@ -0,0 +1,33 @@
+// SPDX-License-Identifier: GPL-2.0
+
+#include "vmlinux.h"
+
+#include <bpf/bpf_helpers.h>
+
+int out__typed_var = -1;
+int out__kfunc = -1;
+__u64 out__typeless;
+
+extern const struct rq runqueues __ksym __weak;
+/* a typeless ksym makes libbpf read /proc/kallsyms, which has runqueues */
+extern const void bpf_prog_active __ksym;
+void bpf_rcu_read_lock(void) __ksym __weak;
+void bpf_rcu_read_unlock(void) __ksym __weak;
+
+SEC("raw_tp")
+int handler(const void *ctx)
+{
+	out__typed_var = bpf_ksym_exists(&runqueues);
+	out__typeless = (__u64)&bpf_prog_active;
+
+	out__kfunc = 0;
+	if (bpf_ksym_exists(bpf_rcu_read_lock)) {
+		bpf_rcu_read_lock();
+		bpf_rcu_read_unlock();
+		out__kfunc = 1;
+	}
+
+	return 0;
+}
+
+char _license[] SEC("license") = "GPL";

-- 
2.56.1


