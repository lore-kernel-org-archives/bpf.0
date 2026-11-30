Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796069669;
	b=rIRn3TP/zxwU19OWvKaG7f6nKJuAb8EVoBMyHD5Bdy9HWydaxHnoPXoEK+3r88YkHq0r
	 D2IeUhNpugZDU0hP3yRQDV6vLWTsuWyrRzJeuaVpwfziXfETiLe9oAMbPxGV93kzBFC4V
	 SFiYkXxzn1RGCPmclkLbI2eIGZ/CJ4oQ1NlSIN8IzJzyNXbKb2MYNtK0v3yFCHJ8xau9P
	 1jHcAFK5EW3LrkrI7GH+sHXeJ7mWa3bxkBoAUPd6e+gsCmM655nn1oT4sVcWPWiHg7f7C
	 lgd1UCC7BwODMPjKaVWqmrk2Cp1rGwGc2dg3wpiTuqYTPTKgQYWbbXzAk2Pg2zkfIbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796069669;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=daRFrpcIrlH42tetS90Eak1tlN3MgASpqpr5j9a3ui4=;
	b=S201ow1eRhP/3kOCfXOnDK5D5fddjh5YT4jFjTmaeK0yEEWqrKtUD6HMds3e+V5BdWWl
	 h4CYyFmi8Kje2nuFf51y+BqjXsXAriDmZJH8BCsCbfiSxUlaAxV7Kgablb+aJ8e3wr+0j
	 agsQfqCJfwUNsinHlXSCUUXanXlTU2MvDkhTFmv7QPG00mRqcBU746vJIzs5ucqN/jcZH
	 EjH9ETxTazQxYpm/wD6OHvWsGr4EFUApShMnFl/wY3yUmdgo/xcnL6EKpAjNoINeTkq3Y
	 pCygwUxNeoK2e3KAkA3eiVcwwLn7qXxGDhIgeulVouSj8vEPMtfMJBiN0pyUUROCDLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c0i2fnhz;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C89A4606A32A
	for <bpf@vger.kernel.org>; Mon, 30 Nov 2026 20:14:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C89A4606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c0i2fnhz
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4c4b8e58c9aso1174355f8f.0
        for <bpf@vger.kernel.org>; Mon, 30 Nov 2026 12:14:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796069667; x=1796674467; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=daRFrpcIrlH42tetS90Eak1tlN3MgASpqpr5j9a3ui4=;
        b=c0i2fnhzaIb8iT/VYr9y4sB3M4SqtjrPucVYJStAiiHSToBIa+oGJDt0hxiRQSM/uS
         8zMjCnHsLOezSfB+3bhaSCNrRAVFE2UENxbq2O5gemBBWaySWmXiLqe2qZ1qqZsLU81v
         PZ5wGVArTLREJ9ulTqE0JhqzGJ4Tdf2MEkR/Blrlcyev7fOlXLZCECke9YWFesc7i1w3
         tLVAq5hAQ4PdNutni6f86bXpXuiJBzFnO1+LdLKnqikgxMxN3dZA2VZlZA0reP2guggt
         SmKlFzmYMnf04qRu5l7pv7vG3JirK7Z5vFYHqIpB/3J6yBVusuJIOKKvwV4HmQPtDlTh
         0xlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796069667; x=1796674467;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=daRFrpcIrlH42tetS90Eak1tlN3MgASpqpr5j9a3ui4=;
        b=vkB6bWsOA+ncBGaxulb42IDy1ycViv+mZ9LutD3HZgmOGNKaG9hlir2p8W945PSNoT
         7rTufBnPzarD6HAe731GduHxgy9yRAGsv9pocQnlGLIMBL8Y79/CApsp+0KX0s1Ic34T
         FdCUJD4R/zw2BzLqjjmHpQgM1px6rErvLn3p//x8VtEA83f7eO+yYqBQeYB5aTMV2sWU
         NQ31ifNKUk4X6rywj3lgB6o0KClpyTIsagOX1Rm20Y47/FCvZFdNAjzK1gySPwDLnktG
         Zn4hBc3BzPpNUt8cU7bUc+d56AQVdhzJ6WF7N6LMyh4awivymT21QkNyiYWqs7lF4Tuw
         PIaQ==
X-Gm-Message-State: APuU4Z+KxUHdTFRs2FN0hjDDhjqsmP8Tht0BKuxL+90qQjF1lL0iV8Aq
	Nhe6eCJdPrScOmeOwUx+h7TLdDW8pssF+clL0Wu56/xXwG2VTwuwuTxLo2nmn1l7jNqmyQ==
X-Gm-Gg: AZFdTZdAyytRplw1+IDlrkGK8neMWoOkdGCx+4kIWjm1uUTbsUIMLnRXj9fYJmz7rL7
	vmywgVU5C2DiCLWs9wLgklBCMB40CaHl+E3N2rIQ87ZPjx/XuXQcMxWntlxkXZb5D8Gb+yVR11y
	qpG/vMBB38ku70WmYRtGcsJMuEbBvteD/hM+H49VkZwvk+bqSmKVc27XAD/zrKZ4oTt3XiwLaSi
	pDmyiNXepUN1FHXWfbjEjpkwKVvNTVU4qytZKaqUo1cpHbEIKKN4NCGJHChj2uqvBXl5Djwbr9D
	XyViBTT88pCatr7gU/h4KJzI+AGgxBINtb4jVbn5YYhNb1XsG0eh269P4mduEScxh9LBtPiIImi
	/tIV93X2r4orW6FlYyZE2t0tYjwUrkEK0d8rtcvHcSpVsRUxwBRA6AIhiePyL2WNmxu4P3lshjx
	Fx5OJ93qYc+bAp15CRJcQ9MrdckVidoLIyJwVMVVdWVkWybLt4lE9TlsZZEa8bmr2eGicoXeVrl
	FfiF1mT0j+SXA6sZOsWirF3WgI8VnqsuvuNbmDqdmRF6JSQ3GEzv8DIwP+QWFQfWMTzbd6DJudJ
	sHCIDJc3rGRl3PPLFb7Z+aYsOel/0Jag5AO0UTTRzMTSDKUSIuyuTWyumfs0db9LN/Wz4halzTN
	c
X-Received: by 2002:a05:600c:470a:b0:4a1:d459:db4b with SMTP id 5b1f17b1804b1-4bb8893071fmr674506945e9.24.1796069667061;
        Mon, 30 Nov 2026 12:14:27 -0800 (PST)
Received: from mtardy-friendly-lvh-runner.europe-west1-c.c.cilium-dev.internal ([2600:1900:4010:1a8::])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bbc98e876asm56580425e9.7.2026.11.30.12.14.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 12:14:26 -0800 (PST)
From: Mahe Tardy <mahe.tardy@gmail.com>
To: bpf@vger.kernel.org
Cc: Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	linux-kernel@vger.kernel.org,
	John Fastabend <john.fastabend@gmail.com>,
	Mahe Tardy <mahe.tardy@gmail.com>
Subject: [PATCH bpf-next v2 3/3] selftests/bpf: test task storage memory accounting
Date: Mon, 30 Nov 2026 20:14:04 +0000
Message-ID: <20261130201404.80321-4-mahe.tardy@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261130201404.80321-1-mahe.tardy@gmail.com>
References: <20261130201404.80321-1-mahe.tardy@gmail.com>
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

This tests that the memory increase as we add elements to a
task_storage. Copy the map_memlock() helper from arena_mem_usage.c.

Signed-off-by: Mahe Tardy <mahe.tardy@gmail.com>
---
 .../bpf/prog_tests/task_local_storage.c       | 61 +++++++++++++++++++
 1 file changed, 61 insertions(+)

diff --git a/tools/testing/selftests/bpf/prog_tests/task_local_storage.c b/tools/testing/selftests/bpf/prog_tests/task_local_storage.c
index 5b2b56cc3a4f..1415782ad72f 100644
--- a/tools/testing/selftests/bpf/prog_tests/task_local_storage.c
+++ b/tools/testing/selftests/bpf/prog_tests/task_local_storage.c
@@ -495,6 +495,65 @@ static void test_uptr_map_failure(const char *map_name, int expected_errno)
 	uptr_map_failure__destroy(skel);
 }

+static long map_memlock(int map_fd)
+{
+	char path[64], line[128];
+	long memlock = -1;
+	FILE *f;
+
+	snprintf(path, sizeof(path), "/proc/self/fdinfo/%d", map_fd);
+	f = fopen(path, "r");
+	if (!ASSERT_OK_PTR(f, "open_fdinfo"))
+		return -1;
+	while (fgets(line, sizeof(line), f)) {
+		if (sscanf(line, "memlock:\t%ld", &memlock) == 1)
+			break;
+	}
+	fclose(f);
+	ASSERT_NEQ(memlock, -1, "parse_memlock");
+	return memlock;
+}
+
+static void test_memory_usage(void)
+{
+	struct task_local_storage_exit_creds *skel;
+	struct bpf_program *prog;
+	int map_fd, task_fd = -1;
+	long baseline;
+	u64 value = 12;
+
+	skel = task_local_storage_exit_creds__open();
+	if (!ASSERT_OK_PTR(skel, "skel_open"))
+		return;
+
+	/* Just load the map */
+	bpf_object__for_each_program(prog, skel->obj) {
+		if (!ASSERT_OK(bpf_program__set_autoload(prog, false), "disable_autoload"))
+			goto out;
+	}
+
+	if (!ASSERT_OK(task_local_storage_exit_creds__load(skel), "skel_load"))
+		goto out;
+
+	map_fd = bpf_map__fd(skel->maps.task_storage);
+	baseline = map_memlock(map_fd);
+	if (!ASSERT_GE(baseline, 0, "baseline_greater_zero"))
+		goto out;
+
+	task_fd = sys_pidfd_open(getpid(), 0);
+	if (!ASSERT_OK_FD(task_fd, "task_fd"))
+		goto out;
+
+	if (!ASSERT_OK(bpf_map_update_elem(map_fd, &task_fd, &value, BPF_NOEXIST), "update_map"))
+		goto out;
+
+	ASSERT_GT(map_memlock(map_fd), baseline, "memory_increase");
+out:
+	if (task_fd >= 0)
+		close(task_fd);
+	task_local_storage_exit_creds__destroy(skel);
+}
+
 void test_task_local_storage(void)
 {
 	if (test__start_subtest("sys_enter_exit"))
@@ -521,5 +580,7 @@ void test_task_local_storage(void)
 		test_uptr_map_failure("empty_uptr_map", EINVAL);
 	if (test__start_subtest("uptr_map_failure_kstruct"))
 		test_uptr_map_failure("kstruct_uptr_map", EINVAL);
+	if (test__start_subtest("memory_usage"))
+		test_memory_usage();
 	RUN_TESTS(uptr_failure);
 }
--
2.43.0

