Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796261261;
	b=fkrffJmliDjLB1eRuBo3arUcxx20LU4knxlncrCVTtoT14AchXEtt4FUKrdxFEZD4e5C
	 hBPWs2nrz8rsLHKSARevRjGCUBxRsv4I6rpJRKkJm+AvO9nmlHmaxv8cXsl1JGUr9prPE
	 olYBr3rseuPboRFcrB6YUUzKEYlgzD43BgcdyMKx2n9+LNffthB6w5LAAIqV3rMGoqR/H
	 TExgVPlq+DnIcKm0/JGeNemDox0Zpgj02hnVzg/dWcQtnJ+EjEBeAqRcDXE5CNNz5r8uf
	 Be2LzdPB+o5vmvWkw6E44tmFyJ1apwuPAawsSrEcRGbvcPbgB0H3zbZpFHIA7sh2HRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796261261;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8KoM9ToBxCz3x6PqAtlzo2AW/AfDYpRfqx+6z/AMaME=;
	b=0ptUZj1msflzWzV7HuuzITJRqVX2KCXmo8iuUJYe0QvQlvvEn84b6KMeNFUSg15CVRjn
	 JCnettXnKYCTn8+Axqyx2ZCfODq4LYXVgyR+GM4y/IvJweWDNMkgGSeiWTBatwszFnyBT
	 lHLN9vDWeh1cLGWNVHVMDLPg7faW1m4zAjJXKyOtsoXUf0WfD6/9ZFRsOT6u1v4cS/t5p
	 MW1BsOSi16Li5IywDQylG8+im3I1fRMH8Ul/kjU6jQS5gTSMT8y4ezWn2njlzn9YjHgeB
	 0CwkEbrNTDKaOfjqGVKb/6VVNeuMIF6XcHdNZ0bby/maUC07/dj5sVxDkZqBlVxASpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aAptEt3e;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26A8C606A332
	for <bpf@vger.kernel.org>; Thu,  3 Dec 2026 01:27:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26A8C606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aAptEt3e
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f04b676219so74876205ad.0
        for <bpf@vger.kernel.org>; Wed, 02 Dec 2026 17:27:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796261260; x=1796866060; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8KoM9ToBxCz3x6PqAtlzo2AW/AfDYpRfqx+6z/AMaME=;
        b=aAptEt3edBQaMr52h+Xmu23BQirYXUW8P/ZgoMtZgFtLW2CgYhqOP15S5NMFcZmPGS
         6Oby2j6C7wI6P5SZmgk48GSKwLqW4bGYvXCZ2lQlaQUH+KsmP3/7nuVr3s74ZxBAKl32
         KotnNzgZfv+8OEz4kiD4kvpaxCamBgRsmOxbVxo1W50X9wMPxObdV26LvMPNDL0y/lJF
         K4vinBTmV33baFuZHNbOGN+IdSmckUSquJVbDmyt675AlDAhHMo729yGrfP9UD9J/tnK
         gMiVOSQQV2/O9qQnjM60bf+6o83nQjtnIQux4wocEJy+qUcb5F9dAV2vvWURuG1xXbz5
         HT5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796261260; x=1796866060;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8KoM9ToBxCz3x6PqAtlzo2AW/AfDYpRfqx+6z/AMaME=;
        b=pGDoL1FSy62DCSbWt5QxPUhbgqEMBtxeI57sTobcIaYjUdMnXuWNlX0lp3vho+u/fc
         NTlh4+nsNYs12F7hKH9JRWrqmM4Y9xDWHX95NPyeyOmgYusRmBzRCXs03ccviIlVLbEB
         /zwAhYltdB4sL5AZ6NwpnrxqZ0sk7SoMfgZ2Fcv3PQnhqdGPa9AElRaW4i6TzHL/E3zz
         aSCxyR+BSj3L5isUqOKUBFurG/19CtHEmvP2PDC321bCBjUYJWE6blakuSEkOlRBDnhA
         QV1AuOwrzWVgeLGdON/v30I5rOtcty+HLxnEIg5tRndg0iI/4evBhHcYmXo90pE3XWYs
         ZK1w==
X-Gm-Message-State: APuU4Z8sAeuYcoRGPx2k7v7LGqI08c6KE+x24W/H4FOXcW+7hKQAdgs3
	RH0droPaJGXtoWSPNDMhDsS4ll8cbBz1mVGNXEvP/yCCff0Ql5DQDz0psDHNDQ==
X-Gm-Gg: AZFdTZeuS8VBtBgkdhonoERGicyMEft5PTy3RIe8wFlQIABtQzsn2oX8JFpG7yh1l1f
	BKYjrfPlxa1aYpOYL2j8WGCSDimbPeoocyUaaiY6Xs8xEdlcyOWbURKf44SBVPUyFfgi5KJlEki
	6ZkUJYCP0F5COVr3Ts5/AkDHEvkYq9onVfieP4Coqw+/mdklYZ8teHwsj7ylnKmR5S8zpQnrcKu
	b9BK3Im5zgczAOtkOGvmqM0Kb6LypVPWRsAmvRqVb8yMRvFavVVY6Nc0SM0wRNwmk1oa9DIAEik
	9WIUXUgOOCyfyZL43UYBQT9RzVFyx1b4hrZ3/yPaY5IJWaeMefEFPYjFpZYRfN+A8F8tBMzY51k
	EYNqcRigg6d+Qv/ZRx9jlh+WFKZ9AxJrkdhinTncH2Znq1tCFXhRJMQkFqyxwsdmZ3Wg2Jr6lb/
	UjIASgYXxDVZWXXv0HdJWxK9Y4lAkXj+DqmxsBbh58NWokdrvwnccUEECC7Jet8K7qFJnEvt4hz
	qU/D3wV/7ZodOEDcA5VJ0IR6yCeMI5GaKo8uegnk7yQKQE0400WlJxtkFrMeqdGh4NRn3FKwyBv
	AAaCrBEwgwEPIaYxjerqmbcUNQeEPvQYcVTu27FK/mMMJ9ccIGsHtEs7rq0zez1OkK6qeFcgrhJ
	3SohO01Zp383739m1Szvi39OwXZMlT1RuRvc9GoGYCBfmh1RqNlgHnnaJMvsAVqj5H1y+/F8jRw
	==
X-Received: by 2002:a17:902:e542:b0:2e9:3dd2:a90c with SMTP id d9443c01a7336-2f03f15617dmr431828375ad.20.1796261260083;
        Wed, 02 Dec 2026 17:27:40 -0800 (PST)
Received: from coder-ast-ast-dev-ml-0.tail2dda0.ts.net ([153.61.198.242])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03ee844acsm215781995ad.2.2026.12.02.17.27.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 17:27:39 -0800 (PST)
From: Alexei Starovoitov <alexei.starovoitov@gmail.com>
To: bpf@vger.kernel.org
Cc: daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com
Subject: [PATCH bpf-next 3/3] selftests/bpf: Test global functions that are checked once
Date: Thu,  3 Dec 2026 01:27:20 +0000
Message-ID: <20261203012720.2449662-4-alexei.starovoitov@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261203012720.2449662-1-alexei.starovoitov@gmail.com>
References: <20261203012720.2449662-1-alexei.starovoitov@gmail.com>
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

From: Alexei Starovoitov <ast@kernel.org>

Check that a global function is verified once, and that it's verified
again when a kfunc below it is for one member only, when unwind_exit
gives the result of the member, when it reads the ctx, and when it uses
a map that is not for sleepable programs.

Signed-off-by: Alexei Starovoitov <ast@kernel.org>
---
 .../selftests/bpf/prog_tests/share_subprogs.c | 32 ++++++++-
 .../selftests/bpf/progs/share_subprogs.c      | 68 +++++++++++++++++++
 2 files changed, 99 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/bpf/prog_tests/share_subprogs.c b/tools/testing/selftests/bpf/prog_tests/share_subprogs.c
index d3382d40a118..607af342aede 100644
--- a/tools/testing/selftests/bpf/prog_tests/share_subprogs.c
+++ b/tools/testing/selftests/bpf/prog_tests/share_subprogs.c
@@ -113,6 +113,29 @@ static int run_tp(int fd)
 	return bpf_prog_test_run_opts(fd, &opts) ?: opts.retval;
 }
 
+static void test_once(void)
+{
+	static char log[1 << 20];
+	LIBBPF_OPTS(bpf_object_open_opts, opts, .kernel_log_buf = log, .kernel_log_level = 2,
+		    .kernel_log_size = sizeof(log));
+	struct share_subprogs *skel = share_subprogs__open_opts(&opts);
+	struct bpf_program *prog;
+	char *safe;
+
+	if (!ASSERT_OK_PTR(skel, "open"))
+		return;
+	bpf_object__for_each_program(prog, skel->obj)
+		bpf_program__set_autoload(prog, false);
+	bpf_map__set_autocreate(skel->maps.once, true);
+	if (ASSERT_OK(share_subprogs__load(skel), "load")) {
+		ASSERT_NEQ(owner_of(bpf_program__fd(skel->progs.once_2)), 0, "shared");
+		safe = strstr(log, "('set_opt') is safe");
+		if (ASSERT_OK_PTR(safe, "checked"))
+			ASSERT_NULL(strstr(safe + 1, "('set_opt') is safe"), "once");
+	}
+	share_subprogs__destroy(skel);
+}
+
 static void test_signed(void)
 {
 	struct share_subprogs_signed_lskel *skel = share_subprogs_signed_lskel__open();
@@ -146,7 +169,8 @@ static void test_pair(const char *name)
 void serial_test_share_subprogs(void)
 {
 	static const char * const pairs[] = {
-		"helper", "kfunc", "context", "cookie", "sleep", "rcu",
+		"helper", "kfunc", "nested", "callback", "unwind", "context",
+		"cookie", "sleep", "rcu", "rcu_global",
 	};
 	struct share_subprogs *skel;
 	int i, fd;
@@ -169,6 +193,12 @@ void serial_test_share_subprogs(void)
 		ASSERT_EQ(owner_of(bpf_program__fd(skel->progs.global_1)), 0, "copies");
 	if (test__start_subtest("stuck"))
 		ASSERT_EQ(owner_of(bpf_program__fd(skel->progs.stuck_1)), 0, "copies");
+	if (test__start_subtest("tp_ctx")) {
+		ASSERT_NEQ(owner_of(bpf_program__fd(skel->progs.tp_2)), 0, "shared");
+		ASSERT_EQ(run_tp(bpf_program__fd(skel->progs.tp_2)), -EINVAL, "no ctx");
+	}
+	if (test__start_subtest("once"))
+		test_once();
 	if (test__start_subtest("arena"))
 		test_arena();
 	if (test__start_subtest("value"))
diff --git a/tools/testing/selftests/bpf/progs/share_subprogs.c b/tools/testing/selftests/bpf/progs/share_subprogs.c
index 7382b9499370..6c903de39e66 100644
--- a/tools/testing/selftests/bpf/progs/share_subprogs.c
+++ b/tools/testing/selftests/bpf/progs/share_subprogs.c
@@ -206,6 +206,46 @@ __noinline int watchdog(struct Qdisc *sch __arg_trusted)
 	return 0;
 }
 
+__noinline int nested_fn(struct Qdisc *sch __arg_trusted)
+{
+	return watchdog(sch);
+}
+
+static int arm(__u32 i, struct Qdisc **sch)
+{
+	bpf_qdisc_watchdog_schedule(*sch, 0, 0);
+	return 0;
+}
+
+__noinline int loops(struct Qdisc *sch __arg_trusted)
+{
+	return bpf_loop(1, arm, &sch, 0);
+}
+
+__noinline int leaves(int x)
+{
+	/* unwind_exit */
+	if (x)
+		asm volatile ("r0 = 5; .byte 0x95, %0, 0, 0, 0, 0, 0, 0;" ::
+			      "i"(__BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__ ? 0x10 : 0x01) : "r0");
+	return 0;
+}
+
+static __noinline int throws_or_leaves(int x)
+{
+	if (x == 7)
+		bpf_throw(0);
+	return leaves(x);
+}
+
+__noinline int arg1(__u64 *ctx __arg_ctx)
+{
+	return ctx[1];
+}
+
+SEC("raw_tp") int tp_1(__u64 *ctx) { return arg1(ctx); }
+SEC("raw_tp") int tp_2(__u64 *ctx) { return arg1(ctx); }
+
 __noinline int pid(__u64 *ctx __arg_ctx)
 {
 	struct task_struct *task = (void *)ctx[1];
@@ -233,13 +273,41 @@ static __noinline int lookup(int *key)
 	return 0;
 }
 
+__noinline int find(void)
+{
+	return traced = !bpf_map_lookup_elem(&devmap, &zero);
+}
+
 PAIR(sleep, ".s", bpf_testmod_ops3, test_2, test_1, sleeps, &traced);
 PAIR(rcu, ".s", bpf_testmod_ops3, test_2, test_1, lookup, &zero);
 PAIR(helper, "", tcp_congestion_ops, init, release, set_opt, (void *)ctx[0]);
 PAIR(kfunc, "", Qdisc_ops, dequeue, reset, watchdog, (void *)ctx[0]);
+PAIR(nested, "", Qdisc_ops, dequeue, reset, nested_fn, (void *)ctx[0]);
+PAIR(callback, "", Qdisc_ops, dequeue, reset, loops, (void *)ctx[0]);
+PAIR(unwind, "", Qdisc_ops, reset, dequeue, throws_or_leaves, zero);
+PAIR(once, "", tcp_congestion_ops, init, cwnd_event, set_opt, (void *)ctx[0]);
 PAIR(context, "", bpf_testmod_ops, test_maybe_null, test_2, pid, ctx);
 PAIR(cookie, "", Qdisc_ops, reset, dequeue, throws, zero);
 
+/* The sleepable one comes second */
+SEC("?struct_ops") long rcu_global_1(__u64 *ctx)
+{
+	return find();
+}
+
+SEC("?struct_ops.s/second") long rcu_global_2(__u64 *ctx)
+{
+	bpf_rcu_read_lock();
+	find();
+	bpf_rcu_read_unlock();
+	return 0;
+}
+
+SEC("?.struct_ops") struct Qdisc_ops rcu_global = {
+	.reset = (void *)rcu_global_1,
+	.destroy = (void *)rcu_global_2,
+};
+
 /* They return 2 and 1 when they are cancelled. What throws() leaves with is passed on. */
 PAIR(value, "", tcp_congestion_ops, ssthresh, undo_cwnd, down1, big);
 PAIR(thrown, "", tcp_congestion_ops, ssthresh, undo_cwnd, throws, zero);
-- 
2.55.0

