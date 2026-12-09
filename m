Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796812346;
	b=iVO5RjKTlewoWJFui4mwjjPoygBi/p3wulNLFG+qWcA8Xi+2iMQ8AnlWpz+1vCYjst8V
	 7O7qHWxNHS0WlZAcEi2Qi7JC0Cy6/Fr95frwgzW3iYVBJiKPCYcw7BzbS7P1fHkDV32Jh
	 O3O4eaDQHp6t/c/U8kN/R6ekaeTYKFdJ6iVD9HK9kJpyVocwN97UyVbrLutt3eTSeaH9Z
	 hkMZDogoSJpJGl/6smy0sUiNNswAlbsnJPIQ968yDGZj9JakU0yuzaZOvdCNk+ZR6GRfM
	 Dhye/recRUY8tKB3/6ozXDY6FHGw2yJz3h1LVIqIkG6YyL7BBY4nYy8zDuMrJulw4OQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796812346;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=pAjNKSybE+zgIbKFnANgkfSQR8KucRIBiAsXH8q9FNU=;
	b=Fwr+BkUxitzadtqBKgh25ds8bVsRTIYN0+O4GsSji8Tkch5PxcPPpBH/ceFfd/LEkoXE
	 hs2VMdwkUNvefAZoIK1oqD1brChERkTViaQoqLsVBzsKuxhUHip9p5xHbOZwjP/eR2p7x
	 RWLCHP/V1Y6lLu3Fr7egKtuz2SsGD1NFEE+sbnHvtvwqtviEZteT3Npvcmm1Q/XWWuQzK
	 6BBlQBwiNiZhOcf3NjMa9sLvmqA35Vs4w6Lp2vkujMJgeyKnWb9n0P3sPS28Ods2kMR1D
	 +diV0SHcRq2Jgfd+roMh4X4W1X7Gkfb2zVLCFDgqXzeqh1qFlVBnFo5yHKJ9yV+qSgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=pumputis.org;
	spf=pass smtp.mailfrom=pumputis.org;
	dkim=pass header.d=pumputis.org header.i=@pumputis.org header.a=rsa-sha256 header.s=fm1 header.b="YZWMKX/S";
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Y+XZZn8c;
	arc=none smtp.remote-ip=202.12.124.151
Received: from fout-b8-smtp.messagingengine.com (fout-b8-smtp.messagingengine.com [202.12.124.151])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E61B5606A32D
	for <bpf@vger.kernel.org>; Wed,  9 Dec 2026 10:32:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E61B5606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pumputis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pumputis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pumputis.org header.i=@pumputis.org header.a=rsa-sha256 header.s=fm1 header.b=YZWMKX/S;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Y+XZZn8c
Received: from phl-compute-09.internal (phl-compute-09.internal [10.202.2.49])
	by mailfout.stl.internal (Postfix) with ESMTP id 3FFA41D000FE
	for <bpf@vger.kernel.org>; Wed,  9 Dec 2026 05:32:25 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-09.internal (MEProxy); Wed, 09 Dec 2026 05:32:25 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pumputis.org; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm1; t=1796812345; x=
	1796898745; bh=pAjNKSybE+zgIbKFnANgkfSQR8KucRIBiAsXH8q9FNU=; b=Y
	ZWMKX/SkIFGZMoN24tO3kjLBcEO2KWrH9iKD3++MAFrv+pbZirg6iHugHVJfieIS
	8q3LapilTtZHkv+6RQEMYV3nsNShD3Qo6yCuf7xwq2UjZfFp3lxQ/4YiadhMZa/X
	afYeib5/PmRZcfXxBUxUwMZF+mNUr9yNnjuXZ0HmM8NUGIPhL8nYpUjumXfme6Vc
	906sY/4vQUcaKrFF5r/bTxF4J34bZqH+E+c7twVJcNHvi68awL3yx+rB2Fg6OdI5
	r3wsVl9F0Nr22PLyfzdNZovJPvkVXpqEwlrUkyjjKdzaHgFthPnsp+XTXQfh7KxC
	PfJs9fWq0o0uvC+vxnvlg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm1; t=1796812345; x=1796898745; bh=p
	AjNKSybE+zgIbKFnANgkfSQR8KucRIBiAsXH8q9FNU=; b=Y+XZZn8cO1XW13vrV
	pc38X8ESvk7QRmACIDAWTG5Hr/KzVsrfeUiRZk6ZEOfQpghW+zNkBDdXqFjec880
	1vUy+fTVLnjpPX6oOWbDYnGfTbeKoAYdDGRKyzmVf1Wd0Exi2oVvsdlsaj3m9AhR
	RoKVQ2FAhUs9TL35yZrHtM2GF6PirWIYwpSQ5510Mub64hEdKv2Hnj1RJRe/7adk
	gyCyxEmKQeQm6/QuZbRlJsyhvpDjsBd5Q4EQ9H9DDv2pw/SlglG+GrSeut4Y+bDS
	1/J8EUFx6zcAuVHEWGMWhVZUiD92K2s/43MlbGH2zf9atQTRluvatJOsRIg9PEZC
	6IGYg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pumputis.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796812345; d=pumputis.org;
	mf=PG1hcnR5bmFzQHB1bXB1dGlzLm9yZz4=;
	rt=PGJwZkB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:zNCMzKSC1LMAMoUh2TTRhlKiMg3t5+RGcfMBkPiVQWByEzy
	nlaDqgEeelhfCzjmStBdD9lejp8ifojh9kJxHzSPUuVGcM7MIBBbFrbb2skoSCTX
	wDT1rPJ9CjCD5TSLXlRhLUdC20qeph6jF7TM1gqFzo9Je5fOb48MnWME5FOINIFB
	ebNlZ43U9DkheqsATsnlr6mhxaoCzXGzSLcxLIqkytGA5mf8fzZl2JJyT66dEq3e
	61SNVu8TTVpKG/S2C7CxMPfojCbJHeQFY6l50aBjqEbpZN7/t2DeCDBunBU0Iahe
	jIE89kFmrqDYiGObu2w8S0AJx4KIfS+7ZYoENVQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:gkvLOMUdAF3RpUk/Jm6RNPiXR2tOs/lVq6+Nnwmdz0s=:gqFviWJilx4SQ5rXMBFy7yqHBmWytFd3RXJRGZQWDi0=;
X-ME-Sender: <xms:OC4Za5qtvFSZlxaObimRa4HvYAyap6598oXrhvN-yEUtNosCv5mfNA>
    <xme:OC4Za3exd-sfFAKyGsLxclKRZeGRAPypiaabzzQwg-tuC-8DsGpRldLbw-Qw-syeX
    A6b_WifPUizpnmWVdp0SQhIDB10wSVcqDuSdxC3N-Oyr6rSyaCpOavW>
X-ME-Received: <xmr:OC4ZaxmzbF9gzclAmj6VFYqLUXrXJhIkR85mp1QiWvf3i0rNuebGXoWKPGUe6Y2jXXg3HnK0ky8>
X-ME-Proxy-Cause: dmFkZTGa2nbwS0CCGak45TaqnW4AbcGQsH4B8MSRoF/v8hQOjzvuwOBVbhLEEhWx1NPIOc
    NXdIPDgc+eRA+tUSIpO0OtnEZqzFwEzgZ8+Ur92dEG618wD+JzGWQOJdy0caWtBiG0skee
    UrqYrWMWh2lHpQLcFn6stsWlcJqX5BiSPNKbFDT6ci3/BGMTEUX+uxdnMfeABzsGijKuAU
    AxEkWCYEy6paqI+Q/LCx4e+BWhQV72n8L1/rxksB/haX85NpSHI9c14XSmFSFsfZGzQdaK
    wUJI2IC4rSe7hD5Nuim63DfaY84VTCO6jpuAW0ulNJV6nUBvHW7/4Si/EshYRPWWyqkSjb
    Gz6RvKcSrZQvp3idhVWiqDeW5uhc6+Qa+seMvQFx6Kg/NGy1bG7joGQCIbZMGffR1yNA5+
    G/JMHDSPwHIgAM5fpyzpyVVIFvCdk5rq6mz+4G3wNysl1e8esIp429u3SK6tcDJErhTEQ6
    kHNU2ApM3cubT4oLfIppbBzle6AVhGrJJJ6bwbW3LsKiVs0vMG9oLZvLMygyJQQAPCzj5s
    K/16PFmYj8oHhHD+srW+7uzdSsxF3itpUlTS8vu7IraNJELIlE/K0lW/e7y2UcuOE0gaUp
    1LctUsm96VyVF6hHJPZqkrj4KPeuSfjQ0C4T1XM1FbaoquSLNglkHytn74nQ
X-ME-Proxy: <xmx:OC4Za-b06kXe5O7evlNJklQ3Vi07F8Tp6Q8MyDxC3j296QiWD54zJw>
    <xmx:OC4Za26Ao1u20eoVcb5gWAGrbx5f6qRAMIrmfnZJveZDaFNJAo7uxw>
    <xmx:OC4Za4BUZ96DsmU7sRLmdzLjdNK3riTdxK7qYxt4fXsjvxwpl74R5g>
    <xmx:OC4Za08Igzcdr5HowR74NmtMwlDnXjI3misU7k8sZ05KlfZUmkf5Gg>
    <xmx:OS4Za1t34DDu5Xl6alVTg0VKKC5BQE29Sux2fFGP-yUTrCByypk4h7E6>
Feedback-ID: i1781490e:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 9 Dec 2026 05:32:22 -0500 (EST)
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
Subject: [PATCH bpf-next 2/4] selftests/bpf: Test BPF_PROG_GET_FD_BY_ID from a syscall prog
Date: Wed,  9 Dec 2026 11:31:31 +0100
Message-ID: <20261209103133.599935-3-martynas@pumputis.org>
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

A syscall program opens its own ID through bpf_sys_bpf(), and the test
checks that the fd it returns refers to the same program.

Signed-off-by: Martynas Pumputis <martynas@pumputis.org>
---
 .../selftests/bpf/prog_tests/syscall.c        | 44 +++++++++++++++++++
 tools/testing/selftests/bpf/progs/syscall.c   | 16 +++++++
 2 files changed, 60 insertions(+)

diff --git a/tools/testing/selftests/bpf/prog_tests/syscall.c b/tools/testing/selftests/bpf/prog_tests/syscall.c
index 0be8301c0ffd..9dc9bd3fff63 100644
--- a/tools/testing/selftests/bpf/prog_tests/syscall.c
+++ b/tools/testing/selftests/bpf/prog_tests/syscall.c
@@ -72,10 +72,54 @@ static void test_syscall_update_outer_map(void)
 	syscall__destroy(skel);
 }
 
+struct prog_fd_args {
+	__u32 prog_id;
+	int prog_fd;
+};
+
+static void test_syscall_prog_get_fd_by_id(void)
+{
+	struct prog_fd_args ctx = { .prog_fd = -1 };
+	LIBBPF_OPTS(bpf_test_run_opts, opts,
+		.ctx_in = &ctx,
+		.ctx_size_in = sizeof(ctx),
+	);
+	struct bpf_prog_info info = {};
+	__u32 info_len = sizeof(info);
+	struct syscall *skel;
+	int err, prog_fd;
+
+	skel = syscall__open_and_load();
+	if (!ASSERT_OK_PTR(skel, "skel_load"))
+		return;
+
+	prog_fd = bpf_program__fd(skel->progs.prog_get_fd_by_id);
+	err = bpf_prog_get_info_by_fd(prog_fd, &info, &info_len);
+	if (!ASSERT_OK(err, "prog_get_info"))
+		goto cleanup;
+
+	ctx.prog_id = info.id;
+	err = bpf_prog_test_run_opts(prog_fd, &opts);
+	if (!ASSERT_OK(err, "test_run"))
+		goto cleanup;
+	if (!ASSERT_OK_FD(ctx.prog_fd, "ctx.prog_fd"))
+		goto cleanup;
+
+	memset(&info, 0, sizeof(info));
+	err = bpf_prog_get_info_by_fd(ctx.prog_fd, &info, &info_len);
+	ASSERT_OK(err, "fd_get_info");
+	ASSERT_EQ(info.id, ctx.prog_id, "fd_prog_id");
+	close(ctx.prog_fd);
+cleanup:
+	syscall__destroy(skel);
+}
+
 void test_syscall(void)
 {
 	if (test__start_subtest("load_prog"))
 		test_syscall_load_prog();
 	if (test__start_subtest("update_outer_map"))
 		test_syscall_update_outer_map();
+	if (test__start_subtest("prog_get_fd_by_id"))
+		test_syscall_prog_get_fd_by_id();
 }
diff --git a/tools/testing/selftests/bpf/progs/syscall.c b/tools/testing/selftests/bpf/progs/syscall.c
index b698cc62a371..a8145976ff78 100644
--- a/tools/testing/selftests/bpf/progs/syscall.c
+++ b/tools/testing/selftests/bpf/progs/syscall.c
@@ -206,3 +206,19 @@ int update_outer_map(void *ctx)
 		bpf_sys_close(outer_fd);
 	return ret;
 }
+
+struct prog_fd_args {
+	__u32 prog_id;
+	int prog_fd;
+};
+
+SEC("syscall")
+int prog_get_fd_by_id(struct prog_fd_args *ctx)
+{
+	union bpf_attr attr = {};
+
+	attr.prog_id = ctx->prog_id;
+	ctx->prog_fd = bpf_sys_bpf(BPF_PROG_GET_FD_BY_ID, &attr,
+				   offsetofend(union bpf_attr, open_flags));
+	return 0;
+}
-- 
2.43.0

