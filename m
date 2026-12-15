Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797343099;
	b=32fQcah2PR4WiUI6utdbkfATr6zP2z7lDuhLZ7Mhy/3p6SXS3iGfQVX4tLMrqr2PbOqD
	 ekdYnJa69RdhE56RqOkrZy76+efrpGr0YKA5NOa54vu9va+Vwa75x5VMc+gPbC9wgRJla
	 I77yDLLlD1oAQK1COfZb4mbZmYLspxckrMpYdmlHkKNpCJ1wU3mtiqlvRf7H1SD4YP5nD
	 NTpG9j4/8+9767MPy5WmQXG7kd3aPau5VIIbxpHe+oiWrqT0G5Z1bx4mMNQVkHzcHeXSL
	 WJgeypSNlANLPH8uQMSgphfprdwcwRy+RzboyyW+SNnT/n+fK2BPH5qLxYzpDbUy0Fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343099;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=ev3uYG80kzb7jf2I4rj+huFy/Abwyf15EY4ffdnZU68=;
	b=CZ/mI739LkNkAbTFZrBlq9z9iQjypjzITDpVhu+F0Wk4LtuohaIVKpTfZhlAT82J8PsI
	 JwC/M4jBTRiYDiKALR/1tcegM2sXKP2JwEmbDSKC9Wg4w/KdyO+MgKGiu8zohOJvBSuNo
	 AAqyluIKTp153zZ5Z1RI8UrbKIIf96aVLbiMcdgu1a16e+WX9eRiA9zSCun7zaql2n4Gy
	 iV1PwpnJ+tw/NUtq7lTgMlw9oZrlQWuxoPGk2syOBny3YhUrgYec6uA0+I+rDNlUNVP7d
	 PZv8C3ti08PhioJH1Afu1Z5ntEaoLr6KCQBljn0ksSQo5ke0n/roXjnB/DxuyvGTIXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=ev8VZOiU;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E43E606A324
	for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 13:58:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E43E606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=ev8VZOiU
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id B4DDA1A1AC9;
	Tue, 15 Dec 2026 13:58:16 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 856CE60080;
	Tue, 15 Dec 2026 13:58:16 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 40A55103C1415;
	Tue, 15 Dec 2026 14:58:11 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797343094; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=ev3uYG80kzb7jf2I4rj+huFy/Abwyf15EY4ffdnZU68=;
	b=ev8VZOiUn14YPhEA5yxfT/2yJvnKb6+CPgW/se6JO/PCs/KWLprKnRbHmoJGgSbAoQM4Ne
	3UvYkoxivVXJEyuxSsSE2gD17Z3r2rlZhUfpqYI77ha1XXSDxJtJTi2ScndIRErgNb7d1+
	YuGiIw2dWR5/0vXy2AOUX/bLfRNB5h5OjM0wFsvLgT0YmXWfp+oy9B/76VKKZzL1f/V3g7
	E1FFLPW0FVQQFM1YIW9s0xC4/g577eEHSbyN6//Q/6Kn0i1rYtkynMKPQtccXkMIWTXjqf
	KR/5E9sro4fAp8QunKCFTXzD8NDfvlQp3L36GC1IZZ2DE3PaSOvdaKEFwHw2xg==
From: =?utf-8?q?Alexis_Lothor=C3=A9_=28eBPF_Foundation=29?= <alexis.lothore@bootlin.com>
Date: Tue, 15 Dec 2026 14:57:55 +0100
Subject: [PATCH bpf-next 3/6] selftests/bpf: Add tests for other bpf_perf_
 helpers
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261215-clean_bpf_samples-v1-3-2095cdeda6a4@bootlin.com>
References: <20261215-clean_bpf_samples-v1-0-2095cdeda6a4@bootlin.com>
In-Reply-To: <20261215-clean_bpf_samples-v1-0-2095cdeda6a4@bootlin.com>
To: Alexei Starovoitov <ast@kernel.org>, 
 Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, 
 Eduard Zingerman <eddyz87@gmail.com>, 
 Kumar Kartikeya Dwivedi <memxor@gmail.com>, 
 Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
 Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
 Emil Tsalapatis <emil@etsalapatis.com>, 
 Ihor Solodrai <ihor.solodrai@linux.dev>, 
 "Daniel T. Lee" <danieltimlee@gmail.com>, Shuah Khan <shuah@kernel.org>
Cc: ebpf@linuxfoundation.org, 
 Bastien Curutchet <bastien.curutchet@bootlin.com>, 
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>, bpf@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org, 
 =?utf-8?q?Alexis_Lothor=C3=A9_=28eBPF_Foundation=29?= <alexis.lothore@bootlin.com>
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3

bpf_perf_event_read() and bpf_perf_prog_read_value have no selftest
coverage, even though they are showcased in some samples in sample/bpf;
only bpf_perf_event_read_value variant is exercised.

Add two small subtests in perf_event_helpers to validate the basic
behavior of those helpers.
- bpf_perf_event_read can be used in raw_tp programs, so make the test
  similar to those already existing in test_perf_event_helpers, and use
  BPF_PROG_TEST_RUN to execute the test
- bpf_perf_prog_read_value can only be used in a perf_event program, so
  create a dedicated perf_event program and run it for real, ensure that
  it is indeed triggered and able to retrieve a counter value with
  bbpf_perf_prog_read_value.

Refactor the existing test method to share it between subtests, and
while at it, use proper ASSERT macros.

Signed-off-by: Alexis Lothoré (eBPF Foundation) <alexis.lothore@bootlin.com>
---
 .../selftests/bpf/prog_tests/perf_event_helpers.c  | 112 ++++++++++++++++-----
 .../selftests/bpf/progs/test_perf_event_helpers.c  |  33 ++++++
 2 files changed, 119 insertions(+), 26 deletions(-)

diff --git a/tools/testing/selftests/bpf/prog_tests/perf_event_helpers.c b/tools/testing/selftests/bpf/prog_tests/perf_event_helpers.c
index 9721f5bbd37a..5cefd135109d 100644
--- a/tools/testing/selftests/bpf/prog_tests/perf_event_helpers.c
+++ b/tools/testing/selftests/bpf/prog_tests/perf_event_helpers.c
@@ -4,12 +4,10 @@
 #include <linux/bpf.h>
 #include "test_perf_event_helpers.skel.h"
 
-static int duration;
-
-static void test_one_map(struct bpf_map *map, struct bpf_program *prog,
-			 bool has_share_pe)
+static int setup_and_run(struct bpf_map *map, struct bpf_program *prog,
+			 int *prog_retval)
 {
-	int err, key = 0, pfd = -1, mfd = bpf_map__fd(map);
+	int err, key = 0, pfd = -1;
 	DECLARE_LIBBPF_OPTS(bpf_test_run_opts, opts);
 	struct perf_event_attr attr = {
 		.size = sizeof(struct perf_event_attr),
@@ -19,36 +17,92 @@ static void test_one_map(struct bpf_map *map, struct bpf_program *prog,
 
 	pfd = syscall(__NR_perf_event_open, &attr, 0 /* pid */,
 		      -1 /* cpu 0 */, -1 /* group id */, 0 /* flags */);
-	if (CHECK(pfd < 0, "perf_event_open", "failed\n"))
-		return;
+	if (!ASSERT_GT(pfd, 0, "perf_event_open"))
+		return pfd;
 
-	err = bpf_map_update_elem(mfd, &key, &pfd, BPF_ANY);
+	err = bpf_map_update_elem(bpf_map__fd(map), &key, &pfd, BPF_ANY);
 	close(pfd);
-	if (CHECK(err < 0, "bpf_map_update_elem", "failed\n"))
-		return;
+	if (!ASSERT_OK(err, "bpf_map_update_elem"))
+		return err;
 
 	err = bpf_prog_test_run_opts(bpf_program__fd(prog), &opts);
-	if (CHECK(err < 0, "bpf_prog_test_run_opts", "failed\n"))
-		return;
-	if (CHECK(opts.retval != 0, "bpf_perf_event_read_value",
-		  "failed with %d\n", opts.retval))
+	if (!err)
+		*prog_retval = opts.retval;
+
+	return err;
+}
+
+static void test_one_map(struct bpf_map *map, struct bpf_program *prog,
+			 bool has_share_pe)
+{
+	int err, prog_retval;
+	DECLARE_LIBBPF_OPTS(bpf_test_run_opts, opts);
+
+	err = setup_and_run(map, prog, &prog_retval);
+	if (!ASSERT_EQ(err, 0, "bpf run syscall") ||
+	    !ASSERT_EQ(prog_retval, 0, "bpf_perf_event_read_value prog_retval"))
 		return;
 
 	/* closing mfd, prog still holds a reference on map */
-	close(mfd);
+	close(bpf_map__fd(map));
 
 	err = bpf_prog_test_run_opts(bpf_program__fd(prog), &opts);
-	if (CHECK(err < 0, "bpf_prog_test_run_opts", "failed\n"))
+	if (!ASSERT_OK(err, "bpf_prog_test_run_opts"))
 		return;
 
-	if (has_share_pe) {
-		CHECK(opts.retval != 0, "bpf_perf_event_read_value",
-		      "failed with %d\n", opts.retval);
-	} else {
-		CHECK(opts.retval != -ENOENT, "bpf_perf_event_read_value",
-		      "should have failed with %d, but got %d\n", -ENOENT,
-		      opts.retval);
+	if (has_share_pe)
+		ASSERT_OK(opts.retval, "bpf_perf_event_read_value");
+	else
+		ASSERT_EQ(opts.retval, -ENOENT, "bpf_perf_event_read_value");
+}
+
+/* bpf_perf_event_read() returns the counter value directly, not an error. */
+static void test_legacy_read(struct bpf_map *map, struct bpf_program *prog)
+{
+	int err, prog_retval;
+
+	err = setup_and_run(map, prog, &prog_retval);
+
+	if (ASSERT_EQ(err, 0, "bpf run syscall"))
+		ASSERT_GT(prog_retval, 0, "bpf_perf_event_read retval");
+}
+
+static void test_prog_read_value(struct test_perf_event_helpers *skel)
+{
+	struct perf_event_attr attr = {
+		.size = sizeof(struct perf_event_attr),
+		.type = PERF_TYPE_SOFTWARE,
+		.config = PERF_COUNT_SW_CPU_CLOCK,
+		.sample_type = PERF_SAMPLE_IP,
+		.freq = 1,
+		.sample_freq = read_perf_max_sample_freq(),
+	};
+	struct bpf_link *link;
+	int pfd;
+
+	pfd = syscall(__NR_perf_event_open, &attr, -1 /* pid */,
+		      0 /* cpu */, -1 /* group id */, 0 /* flags */);
+	if (pfd < 0) {
+		printf("%s:SKIP:perf_event_open failed (errno %d)\n", __func__, errno);
+		test__skip();
+		return;
 	}
+
+	link = bpf_program__attach_perf_event(skel->progs.read_prog_value, pfd);
+	if (!ASSERT_OK_PTR(link, "attach_perf_event")) {
+		close(pfd);
+		return;
+	}
+
+	usleep(100);
+
+	ASSERT_OK(skel->data->read_prog_value_ret, "bpf_perf_prog_read_value");
+	ASSERT_GT(skel->bss->read_prog_value_counter, 0, "read_prog_value_counter");
+	ASSERT_GT(skel->bss->read_prog_value_enabled, 0, "read_prog_value_enabled");
+	ASSERT_GT(skel->bss->read_prog_value_running, 0, "read_prog_value_running");
+
+	bpf_link__destroy(link);
+	close(pfd);
 }
 
 void test_perf_event_helpers(void)
@@ -56,11 +110,17 @@ void test_perf_event_helpers(void)
 	struct test_perf_event_helpers *skel;
 
 	skel = test_perf_event_helpers__open_and_load();
-	if (CHECK(!skel, "skel_open", "failed to open skeleton\n"))
+	if (!ASSERT_OK_PTR(skel, "skel_open"))
 		return;
 
-	test_one_map(skel->maps.array_1, skel->progs.read_array_1, false);
-	test_one_map(skel->maps.array_2, skel->progs.read_array_2, true);
+	if (test__start_subtest("preserve_elems")) {
+		test_one_map(skel->maps.array_1, skel->progs.read_array_1, false);
+		test_one_map(skel->maps.array_2, skel->progs.read_array_2, true);
+	}
+	if (test__start_subtest("legacy_read"))
+		test_legacy_read(skel->maps.array_3, skel->progs.read_array_1_legacy);
+	if (test__start_subtest("prog_read_value"))
+		test_prog_read_value(skel);
 
 	test_perf_event_helpers__destroy(skel);
 }
diff --git a/tools/testing/selftests/bpf/progs/test_perf_event_helpers.c b/tools/testing/selftests/bpf/progs/test_perf_event_helpers.c
index 1249a945699f..2fc926327a87 100644
--- a/tools/testing/selftests/bpf/progs/test_perf_event_helpers.c
+++ b/tools/testing/selftests/bpf/progs/test_perf_event_helpers.c
@@ -19,6 +19,13 @@ struct {
 	__uint(map_flags, BPF_F_PRESERVE_ELEMS);
 } array_2 SEC(".maps");
 
+struct {
+	__uint(type, BPF_MAP_TYPE_PERF_EVENT_ARRAY);
+	__uint(max_entries, 1);
+	__type(key, int);
+	__type(value, int);
+} array_3 SEC(".maps");
+
 SEC("raw_tp/sched_switch")
 int BPF_PROG(read_array_1)
 {
@@ -35,4 +42,30 @@ int BPF_PROG(read_array_2)
 	return bpf_perf_event_read_value(&array_2, 0, &val, sizeof(val));
 }
 
+SEC("raw_tp/sched_switch")
+int BPF_PROG(read_array_1_legacy)
+{
+	return bpf_perf_event_read(&array_3, 0);
+}
+
+long read_prog_value_ret = 1;
+long read_prog_value_counter = 0;
+long read_prog_value_enabled = 0;
+long read_prog_value_running = 0;
+
+SEC("perf_event")
+int read_prog_value(struct bpf_perf_event_data *ctx)
+{
+	struct bpf_perf_event_value value;
+
+	read_prog_value_ret =
+		bpf_perf_prog_read_value(ctx, &value, sizeof(value));
+	if (!read_prog_value_ret) {
+		read_prog_value_counter = value.counter;
+		read_prog_value_enabled = value.enabled;
+		read_prog_value_running = value.running;
+	}
+	return 0;
+}
+
 char LICENSE[] SEC("license") = "GPL";

-- 
2.56.1

