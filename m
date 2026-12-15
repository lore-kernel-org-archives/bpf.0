Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797371931;
	b=aoXktvhfn2jKpoa+xvABq2aNhaqiaL5IduPfE/aCjL2TXYoeUuLc5ruGx+yIOlnO+AEA
	 ZcbBQM8kQ/51M7o4Egq+AxEk8BpVMVJK4PeWP4JkgS4cDdFw0HLwX42dk3J48l7O7si6e
	 VPnSIZgxCk3s8wJH68bKhEaIqPZsDEuF+AJf+jgmWNgGeDYsBOlGqPTiXkYmxRBb13WRP
	 laAy5oPR8NaFblDRfP+agcJTywp5aEpCVwzUTgDZn11BafRNeRPKlpyUJ741dKjEPI7T0
	 UvS6IU5IRSsEuA4IuuT8f2WFNNs4JI2jCRSiXYKzTPq8gFprPGVcCHJ7qKWHnDN/PNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797371931;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3lYdg+7ps4o9D67zxKMLE8AnXylqnTHN0FXnPM2R+gQ=;
	b=kljPQm9etudyywPhoPeFOBCqJQMY18mEpbQmQb6YiMEu08GGysLaWH1gtObha5XqVUtp
	 XMW8xIQv+F6q3UHYK9W6anWRahhDHSCLfMmxLLHU1mJA6fbqdDXE+21CalWrWLjxLabEI
	 bqjIDxbbwaZKUVnvlhRszRmo0nwAvGRf5ouaECYaULToaeNQ3JIzEF4/VJeKM6jCSR2KN
	 G75TYUuz1ML30XvhlXT+vrSaaNLmhUoptbdHOsYDB60nZ5ehxX5wo5MexC9SX6I6nMvgy
	 jFiAIe9ads4nZx4WiMo8ImIt7aG3MSwctkWjZeMeg6qLwkPdAfkjbMxGIv5dbcgg6cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wKdKg1kV;
	arc=none smtp.remote-ip=209.85.208.176
Received: from mail-lj1-f176.google.com (mail-lj1-f176.google.com [209.85.208.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D290606A322
	for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 21:58:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D290606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wKdKg1kV
Received: by mail-lj1-f176.google.com with SMTP id 38308e7fff4ca-3b532103594so10409301fa.3
        for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 13:58:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797371929; x=1797976729; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3lYdg+7ps4o9D67zxKMLE8AnXylqnTHN0FXnPM2R+gQ=;
        b=wKdKg1kVuCSsd4/aP/2lhug9KjQKWSBk0pFepPJ4DOfQZIJLvulYiMeEBUX6fLBMTo
         m3TiJuAQWIS9x8d6XsrhP8zHDt75XpdDwaBSnGnF+MFbAc3Ze0P7m6nTmEGpu5eCuift
         2/WD5G96Nv+R2cu3/xCwfbY62ZJtu4kVfYfPrlsLzzLSytklteg797Df93PYiuAHJv80
         +HsscJVJpiGc7Zkk+uzsp0mxDWBtVpfUs1m7io9duRvJpDPM9MZ2LcCzzJbfbrQVgVrt
         3Tprgu+rb8MjgO+XKbzDIZyma+lCN5IEtd2jZg4b5dtvzTOtnN7rKlxpl4LxZZc/Ntji
         iJjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797371929; x=1797976729;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3lYdg+7ps4o9D67zxKMLE8AnXylqnTHN0FXnPM2R+gQ=;
        b=1v7o96N3LJwgTxcj/YBIDgui2FdnSZbHO7ZQISSuRLkr0cMeI+qyDU2Cpl0MBcgeOD
         6j2aWr2hepGfHRCmsxcOIOX6M1BB08JVv24iaFQcg0kclfYHEFHvs/+z8ONMxehZIVpQ
         TVus8+9D9uwG1psmsAJpW2F08n47mF+8fYJw0ZTxxv4PrMSBP3Qnz1j0maQqe1ZyCwlC
         bKvNJxY/yd//maHt8XayMhgec+iwppywa1dfjsjkuaCmPdJo85o/NgYNP7253GJTLyy8
         OrWcOXOwgdsd+ZcKiDuUpMM6EU8UaRYCZq3XV+4IMRSQpyxxG7sZX5crgTvhGl4jY9qk
         mFkA==
X-Forwarded-Encrypted: i=1; AL+hErGxsNOy9Ly7F+JhnbQ2jVdqyJfWYTMGUhxyjZL+OOn2n2H8hvbFRjKBMxvxZNWXLqTyxF0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGX79AZTFXthO7+y27qn1mnP6Y5d4BT5svcdVva+DPBdvfWAYhN
	Xff28hSeAxX9hTtwnpsRmqtEkzfyAnoae9muCTC0MJ+/AurQM8fNitHq
X-Gm-Gg: AZFdTZdiC1ku7g1R8sBIiydCz24MKzsLl15BwpcOcWebgv4ukDaBuao1lJzPZVn3jc5
	wLJ+nljGc5FgbAL1cHnK1XnWT28TVn3jS8J+yQaBYwsTuD+K8H8dkD39f46GUaRZNfc1fvi7a24
	U7mDP0ny7AxSiNoUrBwpD0u1ziCrIEVL0h7WrivN1hUZOUgy4kaNCl1E/1C4cN4WuDt8rV5XxRI
	d9XOMngtmv/78nyiOiI7Qv2Pd0Tgf70ki+NA7fYbkMajPsoNZC1ZBuQUi1VVdQa60Z5DSXXqs3l
	qK+HBUeo8ObCAPYCZ3N9p3qpMyfGBOC7TPnjB810Oqm0yH0cz17RHeI+D3DMf3ojM8DA4nG9VPd
	RpCwdFfXYgV6ZNVogDV4t44jf0ZkFw2Xti2rThmlBpa2gzqt103tr3WcV0UsgZAazeChe9U+RT8
	qZSquEv1gXOfDTFRAq63Y5vXS1E89rN68Xg/8k9cG/tIeCUTrnddui5u9RqNmtqJLtbT9pygTH2
	4J4aBfumoEnboLFxyvihMWbJ9rLZ79NBP/P/hMEVUWLqCwJERq72Lhu32Emaq9QyTaJ7ToOK+Mj
	fDnolQNJS5g1T9eJus26o6Jxwk+RZZZNLZEMTbLO3AW1OAanaw2ncGHTqYpGuVbnSJIevJNx+6F
	ALGOhAjh9hGYCziF+onxTiA==
X-Received: by 2002:a05:651c:1143:b0:3ab:f9b:974 with SMTP id 38308e7fff4ca-3ba0b0d779cmr205381fa.29.1797371929374;
        Tue, 15 Dec 2026 13:58:49 -0800 (PST)
Received: from localhost.localdomain (nat-239-161.ksat.no. [192.146.239.161])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b9def7e4c7sm1245611fa.36.2026.12.15.13.58.47
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 15 Dec 2026 13:58:49 -0800 (PST)
From: Odin Bjerke <od.bjerke@gmail.com>
To: Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>
Cc: Odin Bjerke <od.bjerke@gmail.com>,
	bpf@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jiri Olsa <jolsa@kernel.org>,
	Oleg Nesterov <oleg@redhat.com>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>
Subject: [PATCH bpf-next 3/3] selftests/bpf: Add uprobe_multi pid filter tests for fork and leader exit
Date: Tue, 15 Dec 2026 22:58:35 +0100
Message-ID: <20261215215837.43356-4-od.bjerke@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261215215837.43356-1-od.bjerke@gmail.com>
References: <20261215215837.43356-1-od.bjerke@gmail.com>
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

Add two subtests. Each forks a target and attaches a uprobe_multi link
filtered on its pid:

  - filter_fork_remove: the target forks after the attach. Its child
    must remove the breakpoint at its first hit, and the target must
    keep it. Both compare the probed function's first bytes with a
    copy taken before the attach.

  - filter_leader_exit: the target's thread group leader exits before
    the attach, and another thread hits the probe. The program must
    run.

Signed-off-by: Odin Bjerke <od.bjerke@gmail.com>
---
 .../bpf/prog_tests/uprobe_multi_test.c        | 145 ++++++++++++++++++
 1 file changed, 145 insertions(+)

diff --git a/tools/testing/selftests/bpf/prog_tests/uprobe_multi_test.c b/tools/testing/selftests/bpf/prog_tests/uprobe_multi_test.c
index 7fbcfddc3cc3..2a93cd8b7fc0 100644
--- a/tools/testing/selftests/bpf/prog_tests/uprobe_multi_test.c
+++ b/tools/testing/selftests/bpf/prog_tests/uprobe_multi_test.c
@@ -1212,6 +1212,147 @@ static void test_pid_filter_process(bool clone_vm)
 	uprobe_multi_pid_filter__destroy(skel);
 }
 
+static bool func_1_armed(const char *insn, size_t len)
+{
+	return memcmp((void *)uprobe_multi_func_1, insn, len);
+}
+
+/*
+ * The target forks after the attach: the child inherits the breakpoint, and
+ * has it removed at its first hit. The target keeps it.
+ */
+static int pid_filter_fork(int go, int ready)
+{
+	char insn[4];
+	char c = 1;
+	int status;
+	pid_t pid;
+
+	memcpy(insn, (void *)uprobe_multi_func_1, sizeof(insn));
+	if (write(ready, &c, 1) != 1 || read(go, &c, 1) != 1)
+		return 1;
+	uprobe_multi_func_1();
+
+	pid = fork();
+	if (pid < 0)
+		return 2;
+	if (pid == 0) {
+		uprobe_multi_func_1();
+		_exit(func_1_armed(insn, sizeof(insn)) ? 3 : 0);
+	}
+	if (waitpid(pid, &status, 0) != pid)
+		return 4;
+	if (status)
+		return WIFEXITED(status) ? WEXITSTATUS(status) : 5;
+	return func_1_armed(insn, sizeof(insn)) ? 0 : 6;
+}
+
+static int leader_exit_fds[2];
+
+static void *pid_filter_leader_exit_thread(void *arg)
+{
+	int go = leader_exit_fds[0], ready = leader_exit_fds[1];
+	char path[64], buf[512];
+	char *state = NULL;
+	char c = 1;
+	FILE *f;
+	int i;
+
+	snprintf(path, sizeof(path), "/proc/self/task/%d/stat", getpid());
+	for (i = 0; i < 5000; i++) {
+		f = fopen(path, "r");
+		if (!f)
+			_exit(1);
+		state = fgets(buf, sizeof(buf), f) ? strrchr(buf, ')') : NULL;
+		fclose(f);
+		if (state && state[1] == ' ' && state[2] == 'Z')
+			break;
+		usleep(1000);
+	}
+	if (i == 5000)
+		_exit(2);
+	if (write(ready, &c, 1) != 1 || read(go, &c, 1) != 1)
+		_exit(3);
+	uprobe_multi_func_1();
+	_exit(0);
+}
+
+/*
+ * The target's thread group leader exits before the attach, while another
+ * thread carries on.
+ */
+static int pid_filter_leader_exit(int go, int ready)
+{
+	pthread_t thread;
+
+	leader_exit_fds[0] = go;
+	leader_exit_fds[1] = ready;
+	if (pthread_create(&thread, NULL, pid_filter_leader_exit_thread, NULL))
+		return 1;
+	pthread_exit(NULL);
+}
+
+/*
+ * Runs fn in a child, and attaches to it, filtered on its pid, once it
+ * writes to ready. fn reads from go once attached, then hits
+ * uprobe_multi_func_1 once in the child, and returns 0.
+ */
+static void run_pid_filter_child(int (*fn)(int go, int ready))
+{
+	int go[2] = { -1, -1 }, ready[2] = { -1, -1 };
+	struct uprobe_multi_pid_filter *skel;
+	struct bpf_link *link = NULL;
+	int status;
+	char c = 1;
+	pid_t pid;
+
+	skel = uprobe_multi_pid_filter__open_and_load();
+	if (!ASSERT_OK_PTR(skel, "uprobe_multi_pid_filter__open_and_load"))
+		return;
+	if (!ASSERT_OK(pipe(go), "pipe") || !ASSERT_OK(pipe(ready), "pipe"))
+		goto cleanup;
+
+	pid = fork();
+	if (!ASSERT_GE(pid, 0, "fork"))
+		goto cleanup;
+	if (pid == 0) {
+		close(go[1]);
+		close(ready[0]);
+		_exit(fn(go[0], ready[1]));
+	}
+	close(ready[1]);
+	ready[1] = -1;
+
+	if (ASSERT_EQ(read(ready[0], &c, 1), 1, "ready")) {
+		skel->bss->pids[0] = pid;
+		link = bpf_program__attach_uprobe_multi(skel->progs.uprobe_multi_0, pid,
+							"/proc/self/exe", "uprobe_multi_func_1",
+							NULL);
+		if (ASSERT_OK_PTR(link, "bpf_program__attach_uprobe_multi"))
+			ASSERT_EQ(write(go[1], &c, 1), 1, "go");
+	}
+	close(go[1]);
+	go[1] = -1;
+
+	if (ASSERT_EQ(waitpid(pid, &status, 0), pid, "waitpid") && link) {
+		ASSERT_EQ(status, 0, "child_status");
+		ASSERT_EQ(skel->bss->test[0][0], 1, "pid");
+		ASSERT_EQ(skel->bss->test[0][1], 0, "unknown");
+	}
+
+cleanup:
+	bpf_link__destroy(link);
+	if (go[0] >= 0)
+		close(go[0]);
+	if (go[1] >= 0)
+		close(go[1]);
+	if (ready[0] >= 0)
+		close(ready[0]);
+	if (ready[1] >= 0)
+		close(ready[1]);
+	uprobe_multi_pid_filter__destroy(skel);
+}
+
 static void test_session_skel_api(void)
 {
 	struct uprobe_multi_session *skel = NULL;
@@ -1460,6 +1601,10 @@ void test_uprobe_multi_test(void)
 		test_pid_filter_process(false);
 	if (test__start_subtest("filter_clone_vm"))
 		test_pid_filter_process(true);
+	if (test__start_subtest("filter_fork_remove"))
+		run_pid_filter_child(pid_filter_fork);
+	if (test__start_subtest("filter_leader_exit"))
+		run_pid_filter_child(pid_filter_leader_exit);
 	if (test__start_subtest("session"))
 		test_session_skel_api();
 	if (test__start_subtest("session_single"))
-- 
2.50.1 (Apple Git-155)

