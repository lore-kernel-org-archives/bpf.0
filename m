Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797472587;
	b=EyJ4wPWUeKjF/C0fmMoUIhYlKg/bcvU5E9iSSa8WzO7TWRR3pS3DTbDSHEINpzYgbRT1
	 LKGYCS5doEv9BB9bVDzzR97wCsgRTvoMNP+LUHzJtKmHA06a1wNzHh8y29He5QLyY6I40
	 JPxxiK8IUFmpcMg9GURQBtMgKCkxjz2PTCnLeINdlLti81NqNffqakq6sv30OIVli76nO
	 sunv9vHicdEgdB2/9jFdac5AD5NPpaBtIHEZI2taIHobxfsxMTnQRqJ1vSlfnI66Vs2PJ
	 qbOuEFgJ3GJNaslRRBh8IQiNjrGsqw7pIAlElsSIWq0MZ8iSooEL8AG1+ZA2jVhwXNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797472587;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DVvEkSPr0+b1TetJmQsvB5A1/2BV7cfrTF5xkTSveaA=;
	b=BOHT3a6wGqD2NcCfP/ye9v9QeJwJABN7wmqXKTXD4/EcCQNIjCZtvTpszeN46/2gfbA/
	 nkczoMq5U/Fogjor188TD4X6vnMw0zoBbmnCNplzdmwFgOf8AEUjBWhGC/aaxbYydv+1j
	 +sjhODhVGPKE93oTBGQ/C5TW7j1wS84EzUoMY34N+nJlXVwgWG30/W41jVLR+mNuIX1T9
	 iFZA5PuWuKDyO9z+eV0HmpxRDG8mH5n5gMMmMKFriJc+bs2fSyTfCAvTKeIJAKWn4xd3K
	 yca5BINh1dOAqOVDsBZHFwunrof+lWUyyce4Twe9fBoMkzD4YqHwJyKto3qcc/V4lOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pzB9YS7r;
	arc=none smtp.remote-ip=209.85.208.171
Received: from mail-lj1-f171.google.com (mail-lj1-f171.google.com [209.85.208.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 978C7606A320
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 01:56:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 978C7606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pzB9YS7r
Received: by mail-lj1-f171.google.com with SMTP id 38308e7fff4ca-3b03abeb440so2030021fa.0
        for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 17:56:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797472585; x=1798077385; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DVvEkSPr0+b1TetJmQsvB5A1/2BV7cfrTF5xkTSveaA=;
        b=pzB9YS7rvtLGd7r3M8WqGOI8uoPBjDgeq0M/mlszpsuUpNaYX3+5TVanzulVA5RFRF
         HM54K+2+7fyDvBpxW0i5DEAht2Xkb3TcNw/6AM4s37mHEqawa51+/5QTNSRVEho/rSUR
         x3mYQD53gTJwc7Ccwwr20SEijBN9lzLbX0h+HvwNgW5FLBwtWSxq+HN1ajVLGkknsEI7
         6lrsEx2FxSepO7k/I5g9AsXAmkNZoro4BSDwYBlS8JcL+e2ADHiRQUQLd11NckpX7J90
         ZeYDkYugwbWMcyOipYBJmywLo8lzg+YypSLNbjoOntV/Ee/C5hGpNFmNSUgvgdqSJdHD
         o1/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797472585; x=1798077385;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DVvEkSPr0+b1TetJmQsvB5A1/2BV7cfrTF5xkTSveaA=;
        b=i93lXbqePwFFqvydoH9vQFvcoWQ2fzB3RMT+ZKlo9LmWJAClCY0RjVShoJ3L1S1adW
         2Dpa8ytOFnXNGpbhtrEPTLY9unr05ytB5D4R9fNziJ4IfZ64muiYJf/7eRx5OarBY8+O
         cLI2WLY9BuQngQ1Nhy2lU6tHakwBEXtngx/tJQ8FzG4Xwj+Du9PDpI7rm4ypG4vA8f3E
         OL5qtqquQiOdq4RfU1u/zkpVnDWJHIjMDcmpYjDlg4cEFXFj+h+e3CYcHTZg222x6eqP
         lPIMzjAR8isiCnLekMMqgUydLH7qacKVu+tZt/L7Ns6NGB1O0EV+vptgEOc+az9tx4Se
         nzxQ==
X-Forwarded-Encrypted: i=1; AL+hErHVucoqo6vTelE0YwmzIaNWGbGtMWJkdYHcApqXgJILDbKSwrcwVTy8lun3mn14hWhsyrU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGsLGPw5qLBxK1QE3XpZz9xO6hyonmlGiDLjob2/sB1KW8p7rVx
	+0KTxzqlyXXY5yii4AQJUILx6pRzZr66kHUcXNDah0h+JwqPGbSUd6yz
X-Gm-Gg: AZFdTZdpMlLvul+qvB7ncY9FpdfQ4jj6/TjNDceevgSX09eH+dg49Vz949Xu1hezQh8
	/B2EFlUwaAVhYZZa+uNPO2LaQ0tQaJGW8AwB+uRpFL0G1WkC3KESkP3L4Qd34JNW7olwQpcT5kO
	CXYJpnHFGx5iVjOG1RFL4VLTKViAkGHLv8R1SJSlX/Lg3qtviRZNFDsuc/WOh3gmo3zlRk0cqRr
	Jc4Vbc6oL9asb1IGYHKN6gwiOZOHdGTLPlqkRd5h2zgMFcexCJwZPHyCzHfPxVUEGxvfPELciBu
	rX3buI7L/IluVBKgOyRnTNTuXmoofDlMPVBnzpcIaG/nvJNjce3AWlGEdHaRhvwVmKpuiNQw0L4
	FrKi1wKwK/ABREVkgdPOAfqhajkAsRGf82wA8l3YZ3CRWKV5v65w0Oc1kqbDkDPVr3t4RST5aH+
	B5Y45kfWSBM3C4RC76iC4v4hOvoKXkxa1dQrV7PB8jRmpi4gC+mLCde7UeX8AzoWW+vlVBBwZjG
	4MdQofLe4+fwNTrFod3zET72VvBP+OVTA32l64J1GzUzvo53WGMSmSX5n1kedmXpyV5YAYt+Do8
	u6L+3nj26FN0XhChZtQ8DHESYMGaKW073b5LtB6NQDVZGXDYZ/YQKwfwQbQw5BEHKh+Bt2YJ4Y2
	qQB7uNz5d8eT+MACZypEUOw==
X-Received: by 2002:a05:6512:3b27:b0:5bf:a209:f81f with SMTP id 2adb3069b0e04-5c55aed0835mr94157e87.37.1797472584667;
        Wed, 16 Dec 2026 17:56:24 -0800 (PST)
Received: from localhost.localdomain (nat-239-161.ksat.no. [192.146.239.161])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54040d1f4sm1468166e87.55.2026.12.16.17.56.20
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 16 Dec 2026 17:56:23 -0800 (PST)
From: Odin Bjerke <od.bjerke@gmail.com>
To: Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>
Cc: Odin Bjerke <od.bjerke@gmail.com>,
	bpf@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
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
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	KP Singh <kpsingh@kernel.org>,
	Matt Bobrowski <matt@bobrowski.net>,
	Shuah Khan <shuah@kernel.org>,
	KaFai Wan <kafai.wan@linux.dev>
Subject: [PATCH bpf-next v2 2/4] selftests/bpf: Add uprobe_multi leader exit test
Date: Thu, 17 Dec 2026 02:55:42 +0100
Message-ID: <20261217015555.30191-3-od.bjerke@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261217015555.30191-1-od.bjerke@gmail.com>
References: <20261217015555.30191-1-od.bjerke@gmail.com>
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

Add filter_leader_exit: the target's thread group leader exits before
the attach, and another thread hits the probe. The program must run.

Signed-off-by: Odin Bjerke <od.bjerke@gmail.com>
---
 .../bpf/prog_tests/uprobe_multi_test.c        | 129 ++++++++++++++++++
 1 file changed, 129 insertions(+)

diff --git a/tools/testing/selftests/bpf/prog_tests/uprobe_multi_test.c b/tools/testing/selftests/bpf/prog_tests/uprobe_multi_test.c
index 7fbcfddc3cc3..bd826f36d5ba 100644
--- a/tools/testing/selftests/bpf/prog_tests/uprobe_multi_test.c
+++ b/tools/testing/selftests/bpf/prog_tests/uprobe_multi_test.c
@@ -1212,6 +1212,133 @@ static void test_pid_filter_process(bool clone_vm)
 	uprobe_multi_pid_filter__destroy(skel);
 }
 
+/*
+ * Other tests attach to uprobe_multi_func_*() without a pid, which would
+ * install the breakpoint in the target regardless of the filter.
+ */
+noinline void uprobe_filter_leader_exit(void)
+{
+	asm volatile ("");
+}
+
+/* The leader has exited once it shows as a zombie. */
+static bool leader_is_zombie(void)
+{
+	char path[64], buf[512], *state;
+	bool zombie = false;
+	FILE *f;
+
+	snprintf(path, sizeof(path), "/proc/self/task/%d/stat", getpid());
+	f = fopen(path, "r");
+	if (!f)
+		return false;
+	if (fgets(buf, sizeof(buf), f)) {
+		/* the state follows the command name in parentheses */
+		state = strrchr(buf, ')');
+		zombie = state && !strncmp(state, ") Z", 3);
+	}
+	fclose(f);
+	return zombie;
+}
+
+static void *leader_exit_thread(void *arg)
+{
+	struct child *child = arg;
+	char c = 0;
+	int i;
+
+	/* wait for the leader to exit */
+	for (i = 0; !leader_is_zombie(); i++) {
+		if (i == 5000)
+			_exit(1);
+		usleep(1000);
+	}
+
+	/* let parent know we are ready */
+	if (write(child->c2p[1], &c, 1) != 1)
+		_exit(1);
+
+	/* wait for parent's kick */
+	if (read(child->go[0], &c, 1) != 1)
+		_exit(1);
+
+	uprobe_filter_leader_exit();
+	_exit(0);
+}
+
+/* Forks a child whose leader exits, while another thread carries on. */
+static int spawn_leader_exit(struct child *child)
+{
+	pthread_t thread;
+	char c;
+
+	/* pipe to notify child to hit the probe */
+	if (pipe(child->go))
+		return -1;
+	/* pipe to notify parent that the leader has exited */
+	if (pipe(child->c2p)) {
+		close(child->go[0]);
+		close(child->go[1]);
+		return -1;
+	}
+
+	child->pid = fork();
+	if (child->pid < 0) {
+		release_child(child);
+		return -1;
+	}
+
+	if (child->pid == 0) {
+		close(child->go[1]);
+		close(child->c2p[0]);
+		if (pthread_create(&thread, NULL, leader_exit_thread, child))
+			_exit(1);
+		pthread_exit(NULL);
+	}
+
+	/* so that read() sees EOF if the child exits before it is ready */
+	close(child->c2p[1]);
+	child->c2p[1] = -1;
+
+	if (read(child->c2p[0], &c, 1) != 1) {
+		release_child(child);
+		return -1;
+	}
+	return 0;
+}
+
+static void test_pid_filter_leader_exit(void)
+{
+	struct uprobe_multi_pid_filter *skel = NULL;
+	struct bpf_link *link = NULL;
+	static struct child child;
+
+	if (!ASSERT_OK(spawn_leader_exit(&child), "spawn_leader_exit"))
+		return;
+
+	skel = uprobe_multi_pid_filter__open_and_load();
+	if (!ASSERT_OK_PTR(skel, "uprobe_multi_pid_filter__open_and_load"))
+		goto cleanup;
+
+	skel->bss->pids[0] = child.pid;
+	link = bpf_program__attach_uprobe_multi(skel->progs.uprobe_multi_0,
+						child.pid, "/proc/self/exe",
+						"uprobe_filter_leader_exit",
+						NULL);
+	if (!ASSERT_OK_PTR(link, "bpf_program__attach_uprobe_multi"))
+		goto cleanup;
+
+	kick_child(&child);
+
+	ASSERT_EQ(skel->bss->test[0][0], 1, "pid");
+	ASSERT_EQ(skel->bss->test[0][1], 0, "unknown");
+
+cleanup:
+	bpf_link__destroy(link);
+	release_child(&child);
+	uprobe_multi_pid_filter__destroy(skel);
+}
+
 static void test_session_skel_api(void)
 {
 	struct uprobe_multi_session *skel = NULL;
@@ -1460,6 +1587,8 @@ void test_uprobe_multi_test(void)
 		test_pid_filter_process(false);
 	if (test__start_subtest("filter_clone_vm"))
 		test_pid_filter_process(true);
+	if (test__start_subtest("filter_leader_exit"))
+		test_pid_filter_leader_exit();
 	if (test__start_subtest("session"))
 		test_session_skel_api();
 	if (test__start_subtest("session_single"))
-- 
2.50.1 (Apple Git-155)

