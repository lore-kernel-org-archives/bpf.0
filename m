Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.153
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796812356;
	b=v3aQmgbY7TI6Loztvbl5RaOt5GUAg5LDmc/5g8U17Uh9TDAEc5lQyXH9uYPI8LnGFFEK
	 uq5eb+lWn1jXgpuUR0Fd48QvSFcYoB+9LPl07iNQipbxKxnqKp4l3xmPJU3UAlPkfbWSO
	 gUjSLdVRO5EYuZ3BJIJzkLovhufBuEZ1jhGY5wz7O3qZDfsMMvh13vv/uYeW4ow3t3Uw6
	 n98bVS47zYhCmszngZzI1BuyVn3shacQHLJnrJs2Qip+loF7mlrE+Cr2pbbVa0iXqde3T
	 8HwdgtH6sG/k1JyavbwoJwb9Yl9xhO2kEVE01FFvZkufTzuKnjfe+mOOQ9TBZxlsUeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796812356;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=YP3zbjej6POZ5Zak7yDdY9j6CFjFUwvxhdDsYQK8wM8=;
	b=Brof5bANU4Y1zEIjUpU3/05AO303n72cufP5MbSK0im58kN//PUxkWIlhsjNIXyaT/lw
	 TNhr0ZEMDOOi2moRN/Qpxw3FekEapa0nmgiE/0UzGHMrP+MJ3ZvMZxeCv4JyA3IO4Q/pc
	 diOVoPsJTClqWdka0Mh/vUEDMjDB6HY180Kk8DF964VnHa+5UymeN9vrgmEDT8ahS9Vj7
	 f17jkjouYI/dryLssPBmufwlDth7KpbaLXwGSM9cfOd8d64Wg5LDgwHO8tXcSzPe9D1mE
	 /LMvmufmeKcICM2Avt4FLTK9Vb49Z9C+f5MT0tYg++7xRFI1xsQ16sMzf9jMqOKhFVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=pumputis.org;
	spf=pass smtp.mailfrom=pumputis.org;
	dkim=pass header.d=pumputis.org header.i=@pumputis.org header.a=rsa-sha256 header.s=fm1 header.b=bOtB4MrD;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=GIKvT4vN;
	arc=none smtp.remote-ip=202.12.124.153
Received: from fhigh-b2-smtp.messagingengine.com (fhigh-b2-smtp.messagingengine.com [202.12.124.153])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72E11606A32D
	for <bpf@vger.kernel.org>; Wed,  9 Dec 2026 10:32:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72E11606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pumputis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pumputis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pumputis.org header.i=@pumputis.org header.a=rsa-sha256 header.s=fm1 header.b=bOtB4MrD;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=GIKvT4vN
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
	by mailfhigh.stl.internal (Postfix) with ESMTP id C6AE37A0289
	for <bpf@vger.kernel.org>; Wed,  9 Dec 2026 05:32:35 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-10.internal (MEProxy); Wed, 09 Dec 2026 05:32:35 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pumputis.org; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm1; t=1796812355; x=
	1796898755; bh=YP3zbjej6POZ5Zak7yDdY9j6CFjFUwvxhdDsYQK8wM8=; b=b
	OtB4MrD8g5/DP8hQUBRAgaoAQ0Onc4zwknMeyTbThP9WI6KxWVKbbqfvMAuysQJU
	fmZk5c7H/N/vqR1p+eqFWJACalWco+j0yQWQnjlwfG0JY1dLOWjeulj6s45J8hr9
	srjwRSRuM8DnSUjOdswk1sEAgsZaBRnjIwraIxfyCCqoRrmcAayPsxRqBEhkPfFt
	A1YozZEdbA8/0TZXvksp0aec1bjKtSAimvNs1006s0Td5DVEZM5y7It2qmEi3TCo
	7OX1P9y0AElUqP50N8ddWAgvq25KH3+2cMqG0bkJmeTn704BkckM+Iz24JF1/DrF
	iIoVxcTX2oUhvK2wYiABg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm1; t=1796812355; x=1796898755; bh=Y
	P3zbjej6POZ5Zak7yDdY9j6CFjFUwvxhdDsYQK8wM8=; b=GIKvT4vNXv5ha4Zro
	Qcq/jdKksFjBZEb5KVt2QtWjzgiLV2nO5o6s+qlBkCVKjRGHRkhEYv9iUIG38arM
	3eI9t6+J2nfmphc3tNQgenzM+iPcxP2aA3aidBXkUeX2CSy3ADVBzcZdcIZINB6J
	83Ss5yiclcrvWL8iu0tNm33i19xxM3ec/wgF+fWV07w8GxybKiEiR319Dp5A3Prv
	QUKIY1dgO71pex2Pp72sLNbP/5Gc9fzza0/lBGKJpR9LGujuQmpXSBh7ASx+rRVM
	ibAbjQUwUVB1GXtNp5DjNXSnnAKoI3M8cIIwP0ldm19J/aE2wxThRim0AS/LakA3
	6jpcw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pumputis.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796812355; d=pumputis.org;
	mf=PG1hcnR5bmFzQHB1bXB1dGlzLm9yZz4=;
	rt=PGJwZkB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:Wo/4QoCDruVfmNj8MtLXxh6aeaSEMoJjx1/X3KSDgfe3RZ1
	MWJT28IWxIEWQRJsrJ27AUILzzlNvV9mFsMyuqtFt8OcbVzVklButqyxF9gd7lMy
	wzeqCBpOxOiZecFb7cGPTn+h/AGnYaR1KUTi1xoAZnyLXUtiJvtD0O8+eE1lm2DE
	YPf42/+O0nRTpB3Y3ZxcqMQvapeYfx9sa07u5w1hvbyy8XFt2AUq+eym+YVwJc/P
	UTC6rvXnz7HvZ1vJuQkX0NDVjY5o8Bbf0QeXhiXL9zqblG71g/uhok9RI8Z3pZIq
	9GatSMXno7BzZMr76eqNSV4WUgnmtvqrmblEefg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:Ss7Xu7jkB9hvEf6zQBpHSibHxAy8kHFIt7O/53AiDoY=:fHGH893bV5I+q6A+1z659IufGCXyUDUyPt/zvEIUYfg=;
X-ME-Sender: <xms:Qy4Za4metqnHYuzEYK7Fi3-v1ajkpvssLkku3xE0w_wz7XLUhuDq_Q>
    <xme:Qy4ZazoBrgaeZr3uCpSrW5nIsBSCKvrRK-3PwSyXREHl9J3-j3y6qrtGe433z_SxE
    fOUZ-MCgk7Tx9NPF__YyZk0WqlhVFZ7aRogEQxhlXW1IoGWqhLQEMb9>
X-ME-Received: <xmr:Qy4ZayDb-WLIdoJxKpRAevn6VHEJS1Yh7s4eVW_tVq1sFs-zOZRvWvHF4_Anx29IlVilAolTzJ0>
X-ME-Proxy-Cause: dmFkZTETJFRAflniYLY5J1uYgU4XZaOdmfV/Qv1855MDfMQz+cVB5nF2WGl/n9DeBxA60x
    Gi7alQFZmMpRwLmWboabTw2AxSJTTURyAOCHuVYgiZ1bKRfS8/lU87m7gB2FBhQssfOlpT
    rBz7LTOyNgNuTovBnbDz3wz/CYtIHauz48CqrFinuizN3Zp587j4WfmHaUaFeurbq8QkqG
    Nz1cbCVXcOfwVGcqj9q43687Sody4cqWbdBK9YvkfUEzfbTwDRcBK/s6qKCR9a6D8aqrjY
    1uS84r3ZEG8xPDD4Tb3RgoTB47h6N3v3cuugP04krikzLVldPyq+fgpVtoyF5XJ9AwFjNF
    f4utVGgDl7+Y+izo9Cd0mmxBLUpUeQm1CEHFrmAgRyCTPrKRwXg8eboRyjLe2S6NlD7eEo
    3VA93klrUNXB4Iw+s9bjO046080Hu2UnfXl+3qHhJBYUZPhqrHlcBNBioTI8S4fyfEl9TP
    TGWq2Q1XtDnpzrv38SRi7k2zaKtiHnHarESDUcafdG5JUf7UFx0olVMN0IvJo+tbxxzGq+
    T77R/pW6QXluRpnd5WspK0mEVaKU8wfQcxqcPSdgcqmJBf5m2n/rxdACciv1BrPBq85yCz
    qDLniW3f/linubVUQ9gDza+QU/C6QwYW7sHZUItoAOzrrlxaV1T2/cxwJzNg
X-ME-Proxy: <xmx:Qy4Za-FJb5P18aerEjCHX2R8AEqLl9P5U5UCDDhcKp_y63zmTYRZ8w>
    <xmx:Qy4Za00xuUJHxTzkgy1PKlReFUVw5EK_XPnSM4a31PFQtuZO8phNjQ>
    <xmx:Qy4Za3P9Hy9XaT2ZJTASO8jcjG9ojYpDSulnkL-3YvNVfSNqpONtRA>
    <xmx:Qy4Za8ZJ8fcabjBF-2S5yWYE-dPoxtVFoXK3C8clVJjEsIUasspxsg>
    <xmx:Qy4Za_IaS58TZTOJOuVbqqZxpSkpF1p_3xFBYJPe5eA-jWrjzdYDndMt>
Feedback-ID: i1781490e:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 9 Dec 2026 05:32:33 -0500 (EST)
From: Martynas Pumputis <martynas@pumputis.org>
To: bpf@vger.kernel.org
Cc: ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	martin.lau@linux.dev,
	eddyz87@gmail.com,
	song@kernel.org,
	yonghong.song@linux.dev,
	john.fastabend@gmail.com,
	memxor@gmail.com,
	jolsa@kernel.org,
	Martynas Pumputis <martynas@pumputis.org>
Subject: [PATCH bpf-next 4/4] selftests/bpf: Test the BPF program iterator
Date: Wed,  9 Dec 2026 11:31:33 +0100
Message-ID: <20261209103133.599935-5-martynas@pumputis.org>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261209103133.599935-1-martynas@pumputis.org>
References: <20261209103133.599935-1-martynas@pumputis.org>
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

A syscall program walks the programs, finds itself and reads its type,
and can call bpf_sys_bpf() in the middle of the walk. Without
CAP_SYS_ADMIN, new() fails with -EPERM and the walk is empty. It also
fails in a bpf_wq callback, even though the kworker has CAP_SYS_ADMIN.

Signed-off-by: Martynas Pumputis <martynas@pumputis.org>
---
 .../testing/selftests/bpf/bpf_experimental.h  |   5 +
 .../testing/selftests/bpf/prog_tests/iters.c  |  82 +++++++++++++
 .../selftests/bpf/progs/iters_bpf_prog.c      | 109 ++++++++++++++++++
 .../bpf/progs/iters_bpf_prog_failure.c        |  82 +++++++++++++
 4 files changed, 278 insertions(+)
 create mode 100644 tools/testing/selftests/bpf/progs/iters_bpf_prog.c
 create mode 100644 tools/testing/selftests/bpf/progs/iters_bpf_prog_failure.c

diff --git a/tools/testing/selftests/bpf/bpf_experimental.h b/tools/testing/selftests/bpf/bpf_experimental.h
index 92ed34e8233f..8c0aa644666f 100644
--- a/tools/testing/selftests/bpf/bpf_experimental.h
+++ b/tools/testing/selftests/bpf/bpf_experimental.h
@@ -356,6 +356,11 @@ extern int bpf_iter_kmem_cache_new(struct bpf_iter_kmem_cache *it) __weak __ksym
 extern struct kmem_cache *bpf_iter_kmem_cache_next(struct bpf_iter_kmem_cache *it) __weak __ksym;
 extern void bpf_iter_kmem_cache_destroy(struct bpf_iter_kmem_cache *it) __weak __ksym;
 
+struct bpf_iter_bpf_prog;
+extern int bpf_iter_bpf_prog_new(struct bpf_iter_bpf_prog *it) __weak __ksym;
+extern struct bpf_prog *bpf_iter_bpf_prog_next(struct bpf_iter_bpf_prog *it) __weak __ksym;
+extern void bpf_iter_bpf_prog_destroy(struct bpf_iter_bpf_prog *it) __weak __ksym;
+
 struct bpf_iter_dmabuf;
 extern int bpf_iter_dmabuf_new(struct bpf_iter_dmabuf *it) __weak __ksym;
 extern struct dma_buf *bpf_iter_dmabuf_next(struct bpf_iter_dmabuf *it) __weak __ksym;
diff --git a/tools/testing/selftests/bpf/prog_tests/iters.c b/tools/testing/selftests/bpf/prog_tests/iters.c
index c0b6082f345a..6656cb37bd23 100644
--- a/tools/testing/selftests/bpf/prog_tests/iters.c
+++ b/tools/testing/selftests/bpf/prog_tests/iters.c
@@ -21,6 +21,9 @@
 #include "iters_css_task.skel.h"
 #include "iters_css.skel.h"
 #include "iters_task_failure.skel.h"
+#include "iters_bpf_prog.skel.h"
+#include "iters_bpf_prog_failure.skel.h"
+#include "cap_helpers.h"
 
 static void subtest_num_iters(void)
 {
@@ -295,6 +298,82 @@ static void subtest_css_iters(void)
 	iters_css__destroy(skel);
 }
 
+static void run_walk_progs(struct iters_bpf_prog *skel)
+{
+	LIBBPF_OPTS(bpf_test_run_opts, opts);
+	int err;
+
+	skel->bss->new_ret = 1;
+	skel->bss->nr_progs = 0;
+	skel->bss->found_self = 0;
+	err = bpf_prog_test_run_opts(bpf_program__fd(skel->progs.walk_progs), &opts);
+	ASSERT_OK(err, "test_run");
+}
+
+static void subtest_bpf_prog_iters(void)
+{
+	LIBBPF_OPTS(bpf_test_run_opts, opts);
+	struct bpf_prog_info info = {};
+	__u32 info_len = sizeof(info);
+	struct iters_bpf_prog *skel;
+	__u64 old_caps, res = ~0ULL;
+	int err, fd;
+
+	skel = iters_bpf_prog__open_and_load();
+	if (!ASSERT_OK_PTR(skel, "open_and_load"))
+		return;
+
+	err = bpf_prog_get_info_by_fd(bpf_program__fd(skel->progs.walk_progs),
+				      &info, &info_len);
+	if (!ASSERT_OK(err, "prog_get_info"))
+		goto cleanup;
+	skel->bss->self_id = info.id;
+
+	run_walk_progs(skel);
+	ASSERT_EQ(skel->bss->new_ret, 0, "new_ret");
+	ASSERT_GE(skel->bss->nr_progs, 2, "nr_progs");
+	ASSERT_EQ(skel->bss->found_self, 1, "found_self");
+	ASSERT_EQ(skel->bss->found_type, BPF_PROG_TYPE_SYSCALL, "found_type");
+
+	err = bpf_prog_test_run_opts(bpf_program__fd(skel->progs.open_while_held), &opts);
+	ASSERT_OK(err, "test_run_open");
+	fd = skel->data->self_fd;
+	if (ASSERT_OK_FD(fd, "self_fd")) {
+		struct bpf_prog_info fd_info = {};
+
+		info_len = sizeof(fd_info);
+		ASSERT_OK(bpf_prog_get_info_by_fd(fd, &fd_info, &info_len), "fd_get_info");
+		ASSERT_EQ(fd_info.id, info.id, "fd_prog_id");
+		close(fd);
+	}
+
+	/* Without CAP_SYS_ADMIN the walk is empty, as with BPF_PROG_GET_NEXT_ID. */
+	if (!ASSERT_OK(cap_disable_effective(1ULL << CAP_SYS_ADMIN, &old_caps),
+		       "cap_disable_effective"))
+		goto cleanup;
+	run_walk_progs(skel);
+	ASSERT_EQ(skel->bss->new_ret, -EPERM, "unpriv_new_ret");
+	ASSERT_EQ(skel->bss->nr_progs, 0, "unpriv_nr_progs");
+	ASSERT_OK(cap_enable_effective(old_caps, NULL), "cap_enable_effective");
+
+	/* In a bpf_wq callback, new() refuses, though the kworker is capable. */
+	err = bpf_prog_test_run_opts(bpf_program__fd(skel->progs.start_wq_walk), &opts);
+	if (!ASSERT_OK(err, "test_run_wq") || !ASSERT_OK(opts.retval, "start_wq_walk"))
+		goto cleanup;
+	for (int i = 0; i < 1000; i++) {
+		res = __atomic_load_n(&skel->data->async_result, __ATOMIC_RELAXED);
+		if (res != ~0ULL)
+			break;
+		usleep(1000);
+	}
+	if (!ASSERT_NEQ(res, ~0ULL, "async_done"))
+		goto cleanup;
+	ASSERT_EQ((int)(__u32)res, -EPERM, "async_new_ret");
+	ASSERT_EQ(res >> 32, 0, "async_nr_progs");
+cleanup:
+	iters_bpf_prog__destroy(skel);
+}
+
 void test_iters(void)
 {
 	RUN_TESTS(iters_state_safety);
@@ -319,5 +398,8 @@ void test_iters(void)
 		subtest_css_task_iters();
 	if (test__start_subtest("css"))
 		subtest_css_iters();
+	if (test__start_subtest("bpf_prog"))
+		subtest_bpf_prog_iters();
 	RUN_TESTS(iters_task_failure);
+	RUN_TESTS(iters_bpf_prog_failure);
 }
diff --git a/tools/testing/selftests/bpf/progs/iters_bpf_prog.c b/tools/testing/selftests/bpf/progs/iters_bpf_prog.c
new file mode 100644
index 000000000000..4aba0440f465
--- /dev/null
+++ b/tools/testing/selftests/bpf/progs/iters_bpf_prog.c
@@ -0,0 +1,109 @@
+// SPDX-License-Identifier: GPL-2.0
+
+#include "vmlinux.h"
+#include <bpf/bpf_helpers.h>
+#include "bpf_misc.h"
+#include "bpf_experimental.h"
+#include "errno.h"
+
+char _license[] SEC("license") = "GPL";
+
+__u32 self_id;
+int new_ret;
+int nr_progs;
+int found_self;
+int found_type;
+int self_fd = -1;
+
+SEC("syscall")
+int walk_progs(void *ctx)
+{
+	struct bpf_iter_bpf_prog it;
+	struct bpf_prog *p;
+
+	new_ret = bpf_iter_bpf_prog_new(&it);
+	while ((p = bpf_iter_bpf_prog_next(&it))) {
+		nr_progs++;
+		if (p->aux->id != self_id)
+			continue;
+
+		found_self = 1;
+		found_type = p->type;
+	}
+	bpf_iter_bpf_prog_destroy(&it);
+	return 0;
+}
+
+/* No lock is held between next() calls, so the walk can call bpf_sys_bpf(). */
+SEC("syscall")
+int open_while_held(void *ctx)
+{
+	union bpf_attr attr = {};
+	struct bpf_prog *p;
+
+	bpf_for_each(bpf_prog, p) {
+		if (p->aux->id != self_id)
+			continue;
+		attr.prog_id = p->aux->id;
+		self_fd = bpf_sys_bpf(BPF_PROG_GET_FD_BY_ID, &attr,
+				      offsetofend(union bpf_attr, open_flags));
+		break;
+	}
+	return 0;
+}
+
+/*
+ * In a bpf_wq callback, current is a kworker, whose capabilities are not
+ * those of the task that scheduled it: new() refuses.
+ */
+struct wq_value {
+	struct bpf_wq work;
+};
+
+struct {
+	__uint(type, BPF_MAP_TYPE_ARRAY);
+	__uint(max_entries, 1);
+	__type(key, __u32);
+	__type(value, struct wq_value);
+} wq_map SEC(".maps");
+
+/*
+ * The callback publishes new()'s return value in the low 32 bits and the
+ * number of programs walked in the high 32 bits with a single store, so
+ * userspace needs no ordering between two variables. A release store is
+ * not available with -mcpu=v2. ~0 means the callback has not run yet.
+ */
+__u64 async_result = ~0ULL;
+
+static int walk_in_wq(void *map, int *key, void *value)
+{
+	struct bpf_iter_bpf_prog it;
+	__u32 nr = 0;
+	int ret;
+
+	ret = bpf_iter_bpf_prog_new(&it);
+	while (bpf_iter_bpf_prog_next(&it))
+		nr++;
+	bpf_iter_bpf_prog_destroy(&it);
+	async_result = (__u64)nr << 32 | (__u32)ret;
+	return 0;
+}
+
+SEC("syscall")
+int start_wq_walk(void *ctx)
+{
+	struct wq_value *value;
+	__u32 key = 0;
+	int err;
+
+	value = bpf_map_lookup_elem(&wq_map, &key);
+	if (!value)
+		return -ENOENT;
+	err = bpf_wq_init(&value->work, &wq_map, 0);
+	if (err)
+		return err;
+	err = bpf_wq_set_callback(&value->work, walk_in_wq, 0);
+	if (err)
+		return err;
+	return bpf_wq_start(&value->work, 0);
+}
diff --git a/tools/testing/selftests/bpf/progs/iters_bpf_prog_failure.c b/tools/testing/selftests/bpf/progs/iters_bpf_prog_failure.c
new file mode 100644
index 000000000000..982de391a338
--- /dev/null
+++ b/tools/testing/selftests/bpf/progs/iters_bpf_prog_failure.c
@@ -0,0 +1,82 @@
+// SPDX-License-Identifier: GPL-2.0
+
+#include "vmlinux.h"
+#include <bpf/bpf_helpers.h>
+#include <bpf/bpf_tracing.h>
+#include "bpf_misc.h"
+#include "bpf_experimental.h"
+
+char _license[] SEC("license") = "GPL";
+
+/* The kfuncs are registered for syscall programs only. */
+SEC("?fentry.s/" SYS_PREFIX "sys_getpgid")
+__failure __msg("calling kernel function bpf_iter_bpf_prog_new is not allowed")
+int BPF_PROG(iter_bpf_prog_not_syscall)
+{
+	struct bpf_prog *p;
+
+	bpf_for_each(bpf_prog, p) {
+	}
+	return 0;
+}
+
+/* KF_SLEEPABLE keeps them out of bpf_timer callbacks. */
+struct timer_value {
+	struct bpf_timer timer;
+};
+
+struct {
+	__uint(type, BPF_MAP_TYPE_ARRAY);
+	__uint(max_entries, 1);
+	__type(key, __u32);
+	__type(value, struct timer_value);
+} timer_map SEC(".maps");
+
+static int walk_in_timer(void *map, int *key, struct bpf_timer *timer)
+{
+	struct bpf_prog *p;
+
+	bpf_for_each(bpf_prog, p) {
+	}
+	return 0;
+}
+
+SEC("?syscall")
+__failure __msg("program must be sleepable to call sleepable kfunc bpf_iter_bpf_prog_new")
+int iter_bpf_prog_in_timer_cb(void *ctx)
+{
+	struct timer_value *value;
+	__u32 key = 0;
+
+	value = bpf_map_lookup_elem(&timer_map, &key);
+	if (!value)
+		return 0;
+	bpf_timer_init(&value->timer, &timer_map, 1 /* CLOCK_MONOTONIC */);
+	bpf_timer_set_callback(&value->timer, walk_in_timer);
+	return 0;
+}
+
+/* destroy() drops the reference on the last program and ends the walk. */
+SEC("?syscall")
+__failure __msg("expected an initialized iter_bpf_prog")
+int iter_bpf_prog_next_after_destroy(void *ctx)
+{
+	struct bpf_iter_bpf_prog it;
+
+	bpf_iter_bpf_prog_new(&it);
+	bpf_iter_bpf_prog_destroy(&it);
+	bpf_iter_bpf_prog_next(&it);
+	return 0;
+}
+
+/* Every new() must be paired with destroy(). */
+SEC("?syscall")
+__failure __msg("Unreleased reference")
+int iter_bpf_prog_no_destroy(void *ctx)
+{
+	struct bpf_iter_bpf_prog it;
+
+	bpf_iter_bpf_prog_new(&it);
+	bpf_iter_bpf_prog_next(&it);
+	return 0;
+}
-- 
2.43.0

