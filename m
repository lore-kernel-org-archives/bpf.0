Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797921025;
	b=c40vUlzGtli+ySODn+PjhXPylL3wmL2H3gFQrnbYbpKRtcRbYj+3rFTK/3P0OszF/W8K
	 4MWDLnkzbNXMspx89l2FyT/1KP+hJ45CFUBrJCdxvd864TOFix2hxDvYyl0YujhnOsZ2P
	 OJghiFZW+eszLkisWgutrVGgSRHo684QsQz0b/e31vP27yZYNSTFrAX1baShkAiOIRYSa
	 At8xGg6i/teCNxdhTN17NfohKWtWjGt8g1NUWOsBNXqhgXYbTscE0t3VTBbzQuLW8YwH1
	 VO6efNX+HM/xgCJxll5zSy7zAB2vtYxtKxwJ6zkuZP8bTvgwfFF1beC/DHZ9TGgroqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797921025;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=gqMmTmcEubnVo9SUgcyi/ATOKSd1CUVMUoxSmmii4Es=;
	b=z6csNmpqQmfwoT2B91NCQaQvGyPxg2dvQDyzmNzlcAt1KLvP6xSVskEJ+1WxvcDmYpp/
	 1TGqArEFDsoNzdzaG8aIDYb9gCR7HwwkXcL+wpUE4Xp3vHvjf9ZX0pxyfZrDgoX9WaiYu
	 fPOr76x/c7i1Ga8q7hMscSTk+pEewZcKENecQ5rbGGWA8mkACnrfENTZt1hgPZU4DHgMs
	 vvSrlLB4eNQDi+jZp3+lDGkOJsI4tetIgRD2Lr2TF80lkinCMmYw21+ehMVUYZS+N1WA4
	 5jWo+Mrdk4LGRPlHP1z+mVWOtlkPQe08Bq3JPiZyiFJjhAHtdq/St29lh1p8ENslbbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=gX85EqeC;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A45E8606A31A;
	Tue, 22 Dec 2026 06:30:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A45E8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=gX85EqeC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=gq
	MmTmcEubnVo9SUgcyi/ATOKSd1CUVMUoxSmmii4Es=; b=gX85EqeCCKfu7gG4xa
	nAHZoFYR/HRhNxLtxd6QS+HWKV6yUBAIdcn/OGFkou1M/kMWRE8/3PJ23Hgf9hCk
	8ei91MNL6Ue6CtZZXNM76ySr4/tAdd0SICB1ju8S21+RmxUg76JS/rvt36Y/8swX
	l1SB+HW6Fi2seN0gH8Pgegg9U=
Received: from shaos.localdomain (unknown [])
	by gzsmtp1 (Coremail) with SMTP id PCgvCgDnj4TfGCprSwB_Lw--.1941S2;
	Tue, 22 Dec 2026 14:29:51 +0800 (CST)
From: Shawn Shao <shawnq1@163.com>
To: bpf@vger.kernel.org
Cc: ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@kernel.org,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH bpf] bpf: check token permissions for attachment commands
Date: Tue, 22 Dec 2026 06:29:51 +0000
Message-Id: <20261222062951.1681609-1-shawnq1@163.com>
X-Mailer: git-send-email 2.34.1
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
X-CM-TRANSID:PCgvCgDnj4TfGCprSwB_Lw--.1941S2
X-Coremail-Antispam: 1Uf129KBjvJXoW3AF1kKF4UWF1rtFW3Jw4rAFb_yoWfZr48pF
	Z5X34Utr4UJr4aqwn5t34xuryjya10q343GrWDury3ZFsrXrs2qryrKayagr13WFZ5X3Wf
	Z34ayayDXry2vFUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jxyCJUUUUU=
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbC0ACjsWsqGOCLnwAA3v

bpf: check token permissions for attachment commands

BPF tokens use delegate_cmds to limit the commands available to token-backed
programs. The command mask is checked when loading a program, but not for
attachment operations. A program loaded through a token can therefore be
attached or updated with commands that the token did not delegate.

Check the token command mask for raw tracepoint opens, program attachment,
link creation, and link updates. Add selftests for the denied commands.

Fixes: 6fe01d3cbb92 ("bpf: Add BPF token delegation mount options to BPF FS")
Signed-off-by: Shawn Shao <shawnq1@163.com>

---
Tested: Baseline and patched x86-64 QEMU tests for BPF_PROG_ATTACH,
        BPF_LINK_CREATE, BPF_LINK_UPDATE, and BPF_RAW_TRACEPOINT_OPEN;
        positive controls for delegated commands; BPF token selftest object
        build; git apply --check; strict checkpatch.pl.
Reproducer: A deterministic reproducer, kernel configuration, and
        baseline/patched logs are available to maintainers on request.
Patch summary:
https://gist.github.com/shaos26/8db2138686dae492ac41f48a9888138b

 kernel/bpf/syscall.c                           |   20 +++
 tools/testing/selftests/bpf/prog_tests/token.c |  187 ++++++++++++++++++++++++
 2 files changed, 207 insertions(+)

diff --git a/kernel/bpf/syscall.c b/kernel/bpf/syscall.c
index 91d078bb13d2d..ebb4bb81a5aca 100644
--- a/kernel/bpf/syscall.c
+++ b/kernel/bpf/syscall.c
@@ -4462,6 +4462,11 @@ static int bpf_raw_tracepoint_open(const union bpf_attr *attr)
 	prog = bpf_prog_get(attr->raw_tracepoint.prog_fd);
 	if (IS_ERR(prog))
 		return PTR_ERR(prog);
+	if (prog->aux->token &&
+	    !bpf_token_allow_cmd(prog->aux->token, BPF_RAW_TRACEPOINT_OPEN)) {
+		bpf_prog_put(prog);
+		return -EPERM;
+	}
 
 	tp_name = u64_to_user_ptr(attr->raw_tracepoint.name);
 	cookie = attr->raw_tracepoint.cookie;
@@ -4682,6 +4687,11 @@ static int bpf_prog_attach(const union bpf_attr *attr)
 	prog = bpf_prog_get_type(attr->attach_bpf_fd, ptype);
 	if (IS_ERR(prog))
 		return PTR_ERR(prog);
+	if (prog->aux->token &&
+	    !bpf_token_allow_cmd(prog->aux->token, BPF_PROG_ATTACH)) {
+		ret = -EPERM;
+		goto out;
+	}
 
 	if (bpf_prog_attach_check_attach_type(prog, attr->attach_type)) {
 		bpf_prog_put(prog);
@@ -5895,6 +5905,11 @@ static int link_create(union bpf_attr *attr, bpfptr_t uattr)
 	prog = bpf_prog_get(attr->link_create.prog_fd);
 	if (IS_ERR(prog))
 		return PTR_ERR(prog);
+	if (prog->aux->token &&
+	    !bpf_token_allow_cmd(prog->aux->token, BPF_LINK_CREATE)) {
+		ret = -EPERM;
+		goto out;
+	}
 
 	ret = bpf_prog_attach_check_attach_type(prog,
 						attr->link_create.attach_type);
@@ -6046,6 +6061,11 @@ static int link_update(union bpf_attr *attr)
 		ret = PTR_ERR(new_prog);
 		goto out_put_link;
 	}
+	if (new_prog->aux->token &&
+	    !bpf_token_allow_cmd(new_prog->aux->token, BPF_LINK_UPDATE)) {
+		ret = -EPERM;
+		goto out_put_progs;
+	}
 
 	if (flags & BPF_F_REPLACE) {
 		old_prog = bpf_prog_get(attr->link_update.old_prog_fd);
diff --git a/tools/testing/selftests/bpf/prog_tests/token.c b/tools/testing/selftests/bpf/prog_tests/token.c
index f2f5d36ae00a4..7860c797bc598 100644
--- a/tools/testing/selftests/bpf/prog_tests/token.c
+++ b/tools/testing/selftests/bpf/prog_tests/token.c
@@ -719,6 +719,152 @@ static int userns_prog_load(int mnt_fd, struct token_lsm *lsm_skel)
 	return err;
 }
 
+static int token_test_cgroup_fd = -1;
+
+static int userns_raw_tp_cmd_denied(int mnt_fd, struct token_lsm *lsm_skel)
+{
+	LIBBPF_OPTS(bpf_prog_load_opts, prog_opts);
+	struct bpf_insn insns[] = {
+		BPF_MOV64_IMM(BPF_REG_0, 0),
+		BPF_EXIT_INSN(),
+	};
+	int err, token_fd = -1, prog_fd = -1, link_fd = -1;
+
+	token_fd = bpf_token_create(mnt_fd, NULL);
+	if (!ASSERT_GT(token_fd, 0, "token_create")) {
+		err = -EINVAL;
+		goto cleanup;
+	}
+
+	prog_opts.prog_flags = BPF_F_TOKEN_FD;
+	prog_opts.token_fd = token_fd;
+	prog_fd = bpf_prog_load(BPF_PROG_TYPE_RAW_TRACEPOINT,
+				"token_raw_tp", "GPL", insns,
+				ARRAY_SIZE(insns), &prog_opts);
+	if (!ASSERT_GT(prog_fd, 0, "prog_load")) {
+		err = -EINVAL;
+		goto cleanup;
+	}
+
+	link_fd = bpf_raw_tracepoint_open("sched_process_exec", prog_fd);
+	if (!ASSERT_EQ(link_fd, -EPERM, "raw_tp_command_denied")) {
+		zclose(link_fd);
+		err = -EINVAL;
+		goto cleanup;
+	}
+
+	err = 0;
+cleanup:
+	zclose(link_fd);
+	zclose(prog_fd);
+	zclose(token_fd);
+	return err;
+}
+
+static int userns_prog_attach_cmd_denied(int mnt_fd, struct token_lsm *lsm_skel)
+{
+	LIBBPF_OPTS(bpf_prog_load_opts, prog_opts);
+	struct bpf_insn insns[] = {
+		BPF_MOV64_IMM(BPF_REG_0, 1),
+		BPF_EXIT_INSN(),
+	};
+	int err, token_fd = -1, prog_fd = -1, link_fd = -1;
+
+	token_fd = bpf_token_create(mnt_fd, NULL);
+	if (!ASSERT_GT(token_fd, 0, "token_create")) {
+		err = -EINVAL;
+		goto cleanup;
+	}
+
+	prog_opts.prog_flags = BPF_F_TOKEN_FD;
+	prog_opts.token_fd = token_fd;
+	prog_opts.expected_attach_type = BPF_CGROUP_INET_INGRESS;
+	prog_fd = bpf_prog_load(BPF_PROG_TYPE_CGROUP_SKB, "token_cgroup_skb",
+				"GPL", insns, ARRAY_SIZE(insns), &prog_opts);
+	if (!ASSERT_GT(prog_fd, 0, "prog_load")) {
+		err = -EINVAL;
+		goto cleanup;
+	}
+
+	err = bpf_prog_attach(prog_fd, token_test_cgroup_fd,
+			      BPF_CGROUP_INET_INGRESS, 0);
+	if (!ASSERT_EQ(err, -EPERM, "prog_attach_command_denied")) {
+		if (!err)
+			bpf_prog_detach2(prog_fd, token_test_cgroup_fd,
+					 BPF_CGROUP_INET_INGRESS);
+		err = -EINVAL;
+		goto cleanup;
+	}
+
+	link_fd = bpf_link_create(prog_fd, token_test_cgroup_fd,
+				  BPF_CGROUP_INET_INGRESS, NULL);
+	if (!ASSERT_EQ(link_fd, -EPERM, "link_create_command_denied")) {
+		zclose(link_fd);
+		err = -EINVAL;
+		goto cleanup;
+	}
+
+	err = 0;
+cleanup:
+	zclose(link_fd);
+	zclose(prog_fd);
+	zclose(token_fd);
+	return err;
+}
+
+static int userns_link_update_cmd_denied(int mnt_fd, struct token_lsm *lsm_skel)
+{
+	LIBBPF_OPTS(bpf_prog_load_opts, prog_opts);
+	struct bpf_insn insns[] = {
+		BPF_MOV64_IMM(BPF_REG_0, 1),
+		BPF_EXIT_INSN(),
+	};
+	int err, token_fd = -1, prog_fd = -1, new_prog_fd = -1, link_fd = -1;
+
+	token_fd = bpf_token_create(mnt_fd, NULL);
+	if (!ASSERT_GT(token_fd, 0, "token_create")) {
+		err = -EINVAL;
+		goto cleanup;
+	}
+
+	prog_opts.prog_flags = BPF_F_TOKEN_FD;
+	prog_opts.token_fd = token_fd;
+	prog_opts.expected_attach_type = BPF_CGROUP_INET_INGRESS;
+	prog_fd = bpf_prog_load(BPF_PROG_TYPE_CGROUP_SKB, "token_cgroup_skb",
+				"GPL", insns, ARRAY_SIZE(insns), &prog_opts);
+	if (!ASSERT_GT(prog_fd, 0, "prog_load")) {
+		err = -EINVAL;
+		goto cleanup;
+	}
+	new_prog_fd = bpf_prog_load(BPF_PROG_TYPE_CGROUP_SKB, "token_cgroup_skb",
+				    "GPL", insns, ARRAY_SIZE(insns), &prog_opts);
+	if (!ASSERT_GT(new_prog_fd, 0, "new_prog_load")) {
+		err = -EINVAL;
+		goto cleanup;
+	}
+
+	link_fd = bpf_link_create(prog_fd, token_test_cgroup_fd,
+				  BPF_CGROUP_INET_INGRESS, NULL);
+	if (!ASSERT_GT(link_fd, 0, "link_create")) {
+		err = -EINVAL;
+		goto cleanup;
+	}
+
+	err = bpf_link_update(link_fd, new_prog_fd, NULL);
+	if (!ASSERT_EQ(err, -EPERM, "link_update_command_denied")) {
+		err = -EINVAL;
+		goto cleanup;
+	}
+
+	err = 0;
+cleanup:
+	zclose(link_fd);
+	zclose(new_prog_fd);
+	zclose(prog_fd);
+	zclose(token_fd);
+	return err;
+}
+
 static int userns_obj_priv_map(int mnt_fd, struct token_lsm *lsm_skel)
 {
 	LIBBPF_OPTS(bpf_object_open_opts, opts);
@@ -1142,6 +1288,47 @@ static int userns_bpf_token_info(int mnt_fd, struct token_lsm *lsm_skel)
 
 void serial_test_token(void)
 {
+	if (test__start_subtest("raw_tp_cmd_denied")) {
+		if (libbpf_probe_bpf_prog_type(BPF_PROG_TYPE_RAW_TRACEPOINT, NULL) != 1) {
+			test__skip();
+		} else {
+			struct bpffs_opts opts = {
+				.cmds = bit(BPF_PROG_LOAD),
+				.progs = bit(BPF_PROG_TYPE_RAW_TRACEPOINT),
+				.attachs = ~0ULL,
+			};
+
+			subtest_userns(&opts, userns_raw_tp_cmd_denied);
+		}
+	}
+	if (test__start_subtest("prog_attach_cmd_denied")) {
+		struct bpffs_opts opts = {
+			.cmds = bit(BPF_PROG_LOAD),
+			.progs = bit(BPF_PROG_TYPE_CGROUP_SKB),
+			.attachs = bit(BPF_CGROUP_INET_INGRESS),
+		};
+
+		token_test_cgroup_fd = test__join_cgroup("/token_prog_attach_cmd_denied");
+		if (ASSERT_OK_FD(token_test_cgroup_fd, "join_cgroup")) {
+			subtest_userns(&opts, userns_prog_attach_cmd_denied);
+			close(token_test_cgroup_fd);
+			token_test_cgroup_fd = -1;
+		}
+	}
+	if (test__start_subtest("link_update_cmd_denied")) {
+		struct bpffs_opts opts = {
+			.cmds = bit(BPF_PROG_LOAD) | bit(BPF_LINK_CREATE),
+			.progs = bit(BPF_PROG_TYPE_CGROUP_SKB),
+			.attachs = bit(BPF_CGROUP_INET_INGRESS),
+		};
+
+		token_test_cgroup_fd = test__join_cgroup("/token_link_update_cmd_denied");
+		if (ASSERT_OK_FD(token_test_cgroup_fd, "join_cgroup")) {
+			subtest_userns(&opts, userns_link_update_cmd_denied);
+			close(token_test_cgroup_fd);
+			token_test_cgroup_fd = -1;
+		}
+	}
 	if (test__start_subtest("map_token")) {
 		struct bpffs_opts opts = {
 			.cmds_str = "map_create",

