Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798001810;
	b=SFpWlgrl80fQDo36w02p3WnCQx2Sql0TSKMzcYCE77hyJbuQoiiH4LSC1f5FfZ4Y9PBF
	 yfh/ILq89vCfg4lTZbWrrq4t5VMtdtlv0Jg+a6CsNNWRaEyfcLiWdZibjVTru7l6aGzJZ
	 TE3+HThJv91H8qKZupyEgW7KNuqw9sIxHaHzNYeU9inGMqZDKuAsDFi8DPOZBqyVnR8nA
	 AXE3cHOEj5GeBJua/f9IcT6Wn2uigRa2230PBASDotGmsY8F/XaJ99K5VmfGlineGQyKn
	 zKdmF8YFyQdrN6cDv7bEKEyuGqnQ/zDkGtzHiG0bwJbdHcIBHgpAxY/wGm/H0qLQT9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798001810;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=m5JU1Brd5uXhKFB3X/nS2LLL2bc3LTPvLmVC/wdELQ4=;
	b=JW6uD/bNc4sARfMGMjwsqBz9Fu1Ji/RaTnea5wWOl9nqJ31etLWm5wtV/esfL898wu80
	 9alhQqw/foAHctNFSDDI7M4USKluC+ND7yBnqjak37cx0Lu1NbcmeWcLtEQeQz0tzXvYD
	 OpoztuePjSFit1GsvXt9RVfii3fgPZ777Tv7P3CjjU0Pm6jHJ87dhDPVOZz8RZx2Tiyei
	 hHdkHftK+HBhA10pAFeTKLv7vGOKIDVALPVzqUS6n/5T1ggiPS4Mg7xkZKPGa+7rj+By6
	 SDTOoPWp8ZqkC8kbDsirmummPBrGsI5aluvg0+ghADzOb/pk56mY7T0N4/QPANe22Cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yx9CY5Tg;
	arc=none smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 537D8606A31A
	for <bpf@vger.kernel.org>; Wed, 23 Dec 2026 04:56:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 537D8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yx9CY5Tg
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8e1602a5d15so693084b3a.2
        for <bpf@vger.kernel.org>; Tue, 22 Dec 2026 20:56:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798001810; x=1798606610; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m5JU1Brd5uXhKFB3X/nS2LLL2bc3LTPvLmVC/wdELQ4=;
        b=yx9CY5TgHsa5asraihTfhsjLqfoLxUx5OtSajg7Ox8szs0fTr2xdbYKnuxMHmYkr8d
         R8gURxBg25snhOwqOfM17Ps29WLH7e77Vhbo9hJGVVT7cuItJSZnh/ValhpGkVhpW17T
         sSv28SaMkuGiHRoliTUWHJyl+YfjENu3WMqYYoJIkxptUEQBPxFctyBXsP9aHniWb9vH
         M5+mf94WwFuLFj8PBnXmfdzutinpjnvoTMEmhhN8mbbvOJG2UP9dIHxHUwnR1tN5tA1O
         4N0eB0OkplkIzx01+HJreyRNl4xC1u9iM6myh7V/dYYeCViGgrrFob973PtbUH+kX0E0
         fmKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798001810; x=1798606610;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=m5JU1Brd5uXhKFB3X/nS2LLL2bc3LTPvLmVC/wdELQ4=;
        b=jnfyRWhOAkXjuYSXfVUihb38/56sYJuK4j0RdOuNa5z4x+T16pwTLpQqOqh0jNjGgA
         Ju0VbGyl0NpvTIm/HuUowdVhmKNnwSGir8MzNkhw8njsSvih4Aw49ihcAaE3v8wdkdSs
         lYQqUUQISYa93QTpi6LJwZ4RPF7f73zMyqTPe8CEOOcfHfoxtiqWM7P/3Z/z4Dnmikgm
         f+tem31h3ZEcHAzqowgumfJq21zbGpVqvhOMRQGs469Y85RnzbyyfI9ObHydqMj3JN+a
         zs5hya3Gluu0bQOUY4svReiHC9nO3CVORjJfjgyjx1lkiLBqv9GAMagFVqd2P3Lj/HZQ
         0vRA==
X-Gm-Message-State: AB4q+uF5KKnjOIUerbQ/Zyq41hAHNxXaf1rdif9FDnw/xgua8kHBOHvB
	3w0wsd+nh0HxAgMZJUvaLg3FpfP7DTOFndOAFRCKdDkB2Bq9qvmk5CznmIxEV//9orE=
X-Gm-Gg: AZFdTZcDC4pZFupz5VsFkyYIE7Pl2CsbXOA9SluW3SjZEfrxs1EwdyQxIKVBZ1xjjY5
	KsRLrFphD1+25uVYFrLAtaX+r+3CLQVe4SmgT670OQcg8dlVueEYQjKz63jYN1ljteu48mVnCLW
	z29utqaGeEy6KsT+MxsOagFdLGgmpx8jx12LonFV230PfRFzoNtYbtOi/sCoPMxkL6gjrtf0kt4
	HslWGwhoj0Nki4gVm3Xs+XFo0IUsOwZ32T5+5ggu0HBacvKVw2+qDWotxxCYqin6mLJ6gTR0x4t
	JX1isCoITfJnzEXMqS7Uwm1cAZUWZTD56w3UQjqVUOL8t/1nC26yqnOVqF3SCcXbRY1Tf0jPL3d
	75hL6vAMuElFblleMEOHK/Se9kWCCYcBtobGh7j/Gpk8kGzMWh6hTNEwR/2Q9JrY5U5b2sy/32j
	kzJWAtO+aHVMFVzssD8Jyr2e98wsbWr5Wuy0HhZDeROZgPYNxXTiOC5pNst4Qny656bNSs+DrPC
	UpJ48/oObgY40TSPhaBCbxvTMmUYFswSS6b/BPtlCH4mAOgUVP5HUbXyT5B67tpgdl7e7hIB+7V
	6HWtsSe6xxesjVJrnO6l0V4HoIMuErw9ui6m/YWCn7Jg0eYRzSZdPG4d+ezJTpvFP7SHm2LEY+P
	ma/vgc9XhtpL3wB6W
X-Received: by 2002:a17:90b:268d:b0:3bb:d231:5476 with SMTP id 98e67ed59e1d1-3bbd23155d9mr2368226a91.35.1798001809473;
        Tue, 22 Dec 2026 20:56:49 -0800 (PST)
Received: from FLYINGPENG-MC2.tencent.com ([43.132.141.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bba0b0f367sm10960391a91.4.2026.12.22.20.56.48
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 20:56:49 -0800 (PST)
From: Peng Hao <flyingpenghao@gmail.com>
X-Google-Original-From: Peng Hao <flyingpeng@tencent.com>
To: ast@kernel.org,
	daniel@iogearbox.net
Cc: bpf@vger.kernel.org
Subject: [PATCH 2/2] selftests/bpf: Add kprobe_write_ctx tail call tests
Date: Wed, 23 Dec 2026 12:56:43 +0800
Message-ID: <20261223045643.55814-2-flyingpeng@tencent.com>
X-Mailer: git-send-email 2.47.0
In-Reply-To: <20261223045643.55814-1-flyingpeng@tencent.com>
References: <20261223045643.55814-1-flyingpeng@tencent.com>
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

Add uprobe selftests verifying that kprobe_write_ctx must match across
PROG_ARRAY tail calls in both directions:

  - Reject inserting a ctx-writing callee into a PROG_ARRAY owned by a
    non-writing caller (-EINVAL).
  - Reject loading a non-writing caller that references a PROG_ARRAY
    already populated with a ctx-writing callee (-EINVAL).
  - Allow a ctx-writing uprobe caller to tail call another ctx-writing
    uprobe callee and verify the callee updates pt_regs.

Signed-off-by: Peng Hao <flyingpeng@tencent.com>
---
 .../testing/selftests/bpf/prog_tests/uprobe.c | 120 ++++++++++++++++++
 .../testing/selftests/bpf/progs/test_uprobe.c |  34 +++++
 2 files changed, 154 insertions(+)

diff --git a/tools/testing/selftests/bpf/prog_tests/uprobe.c b/tools/testing/selftests/bpf/prog_tests/uprobe.c
index 86404476c1da..74c00045b368 100644
--- a/tools/testing/selftests/bpf/prog_tests/uprobe.c
+++ b/tools/testing/selftests/bpf/prog_tests/uprobe.c
@@ -230,12 +230,132 @@ cleanup:
 	test_uprobe__destroy(skel);
 }
 
+static void regs_tailcall_caller_first(void)
+{
+	struct test_uprobe *skel;
+	__u32 key = 0, val;
+	int map_fd, err;
+
+	skel = test_uprobe__open();
+	if (!ASSERT_OK_PTR(skel, "skel_open"))
+		return;
+
+	bpf_program__set_autoload(skel->progs.test_tailcall_caller_nowrite, true);
+	bpf_program__set_autoload(skel->progs.test_tailcall_callee_write, true);
+
+	err = test_uprobe__load(skel);
+	if (!ASSERT_OK(err, "skel_load"))
+		goto cleanup;
+
+	map_fd = bpf_map__fd(skel->maps.tailcall_progs);
+	val = bpf_program__fd(skel->progs.test_tailcall_callee_write);
+	err = bpf_map_update_elem(map_fd, &key, &val, BPF_ANY);
+	ASSERT_EQ(err, -EINVAL, "map_update_write_into_nowrite_owner");
+
+cleanup:
+	test_uprobe__destroy(skel);
+}
+
+static void regs_tailcall_callee_first(void)
+{
+	struct test_uprobe *skel1 = NULL, *skel2 = NULL;
+	__u32 key = 0, val;
+	int map_fd, err;
+
+	skel1 = test_uprobe__open();
+	if (!ASSERT_OK_PTR(skel1, "skel1_open"))
+		return;
+
+	bpf_program__set_autoload(skel1->progs.test_tailcall_callee_write, true);
+
+	err = test_uprobe__load(skel1);
+	if (!ASSERT_OK(err, "skel1_load"))
+		goto cleanup;
+
+	map_fd = bpf_map__fd(skel1->maps.tailcall_progs);
+	val = bpf_program__fd(skel1->progs.test_tailcall_callee_write);
+	err = bpf_map_update_elem(map_fd, &key, &val, BPF_ANY);
+	if (!ASSERT_OK(err, "map_update_write_callee"))
+		goto cleanup;
+
+	skel2 = test_uprobe__open();
+	if (!ASSERT_OK_PTR(skel2, "skel2_open"))
+		goto cleanup;
+
+	err = bpf_map__reuse_fd(skel2->maps.tailcall_progs, map_fd);
+	if (!ASSERT_OK(err, "reuse_fd"))
+		goto cleanup;
+
+	bpf_program__set_autoload(skel2->progs.test_tailcall_caller_nowrite, true);
+
+	err = test_uprobe__load(skel2);
+	ASSERT_EQ(err, -EINVAL, "load_nowrite_caller_with_write_owner");
+
+cleanup:
+	test_uprobe__destroy(skel2);
+	test_uprobe__destroy(skel1);
+}
+
+static void regs_tailcall_both_write(void)
+{
+	struct pt_regs before = {}, after = {}, expected = {
+		.rax = 0xc0ffee,
+	};
+	LIBBPF_OPTS(bpf_uprobe_opts, uprobe_opts);
+	struct test_uprobe *skel;
+	__u32 key = 0, val;
+	int map_fd, err;
+
+	skel = test_uprobe__open();
+	if (!ASSERT_OK_PTR(skel, "skel_open"))
+		return;
+
+	bpf_program__set_autoload(skel->progs.test_tailcall_caller_write, true);
+	bpf_program__set_autoload(skel->progs.test_tailcall_callee_write, true);
+
+	err = test_uprobe__load(skel);
+	if (!ASSERT_OK(err, "skel_load"))
+		goto cleanup;
+
+	map_fd = bpf_map__fd(skel->maps.tailcall_progs);
+	val = bpf_program__fd(skel->progs.test_tailcall_callee_write);
+	err = bpf_map_update_elem(map_fd, &key, &val, BPF_ANY);
+	if (!ASSERT_OK(err, "map_update_both_write"))
+		goto cleanup;
+
+	skel->bss->my_pid = getpid();
+	skel->bss->regs = expected;
+
+	uprobe_opts.func_name = "uprobe_regs_change_trigger";
+	skel->links.test_tailcall_caller_write = bpf_program__attach_uprobe_opts(
+						skel->progs.test_tailcall_caller_write,
+						-1,
+						"/proc/self/exe",
+						0 /* offset */,
+						&uprobe_opts);
+	if (!ASSERT_OK_PTR(skel->links.test_tailcall_caller_write,
+			   "bpf_program__attach_uprobe_opts"))
+		goto cleanup;
+
+	uprobe_regs_change(&before, &after);
+	ASSERT_EQ(after.rax, expected.rax, "ax");
+
+cleanup:
+	test_uprobe__destroy(skel);
+}
+
 static void test_uprobe_regs_change(void)
 {
 	if (test__start_subtest("regs_change_common"))
 		regs_common();
 	if (test__start_subtest("regs_change_ip"))
 		regs_ip();
+	if (test__start_subtest("regs_change_tailcall_caller_first"))
+		regs_tailcall_caller_first();
+	if (test__start_subtest("regs_change_tailcall_callee_first"))
+		regs_tailcall_callee_first();
+	if (test__start_subtest("regs_change_tailcall_both_write"))
+		regs_tailcall_both_write();
 }
 #else
 static void test_uprobe_regs_change(void) { }
diff --git a/tools/testing/selftests/bpf/progs/test_uprobe.c b/tools/testing/selftests/bpf/progs/test_uprobe.c
index 12f4065fca20..81b61a198188 100644
--- a/tools/testing/selftests/bpf/progs/test_uprobe.c
+++ b/tools/testing/selftests/bpf/progs/test_uprobe.c
@@ -96,4 +96,38 @@ int BPF_UPROBE(test_regs_change_ip)
 	ctx->ip = ip;
 	return 0;
 }
+
+struct {
+	__uint(type, BPF_MAP_TYPE_PROG_ARRAY);
+	__uint(max_entries, 1);
+	__type(key, __u32);
+	__type(value, __u32);
+} tailcall_progs SEC(".maps");
+
+SEC("?uprobe")
+int BPF_UPROBE(test_tailcall_caller_nowrite)
+{
+	bpf_tail_call(ctx, &tailcall_progs, 0);
+	return 0;
+}
+
+SEC("?uprobe")
+int BPF_UPROBE(test_tailcall_caller_write)
+{
+	pid_t pid = bpf_get_current_pid_tgid() >> 32;
+
+	if (pid != my_pid)
+		return 0;
+
+	ctx->ax = 0;
+	bpf_tail_call(ctx, &tailcall_progs, 0);
+	return 0;
+}
+
+SEC("?uprobe")
+int BPF_UPROBE(test_tailcall_callee_write)
+{
+	ctx->ax = regs.ax;
+	return 0;
+}
 #endif
-- 
2.47.0

