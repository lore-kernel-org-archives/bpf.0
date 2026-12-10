Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.145
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796897640;
	b=p6NgVhn04y4WtaZyI4SO+B8ndo/+DMCGhacvtONDmdVfnWeNV9AbXUN7SDThpNeMYA9h
	 qyfZsCIteN8ewur8ICr73hdSSyNn3+Y5DFFc/frqd3xr30s00r8NQa3ejYNMEwBijU5Tq
	 sTW8JyBAz9whCe9iXq2XS3dA9aWbsobPL8FAC8cvOl2Y5HTvorPKrAATEqa8lJcO23qYI
	 WXXJydQttYamwoWp5fmZSHFIa6Uw3SkVD1WZJ+m9Y7z8oahngcZOjA8p5+GNpymDBhIzv
	 6Epkp5xmrklFjg0whxYVhNOqk1i0RLXL4Xw6cXOUvOlwm/2u6xiW6Xrm+r9zKL2tMJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796897640;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=e1KerXSP/bp+KVgNQMfyX/EZLhty0pLCyr+wcHsitVA=;
	b=CCOjGHP96JFsS2qffFdb9Cn8CLwGDL5XrSFHTbWn/B/nzfsLqdJ6GmnTpCCHMnqBnNIq
	 DdFvnX5zrwVJnedow362fFke72F7BCZUyHLmCUPVtjcw1Seobfbf886MAmzfu3InriYua
	 vRQVZaD5rYujrGGya3FGneSob9W76OMb2R2syYZ9K8p6Uj1cPQCdZDgOlECFMKQQoUDlO
	 3ulDvqyDN6w1ANsrJHiCspKDMnRGtAgXnIH8uW3QV/5XAwFCPt5JA1yqxOjfqbDI0ezyl
	 xDiHsMmkQpJPvCUKaaUgZvf86tRF5DtwWOk5Ffkd+9nsohv04g7A4mK1hm7SGluf/Yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=pumputis.org;
	spf=pass smtp.mailfrom=pumputis.org;
	dkim=pass header.d=pumputis.org header.i=@pumputis.org header.a=rsa-sha256 header.s=fm1 header.b=Z3rkxv+n;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Lt08if5J;
	arc=none smtp.remote-ip=103.168.172.145
Received: from fout-a2-smtp.messagingengine.com (fout-a2-smtp.messagingengine.com [103.168.172.145])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61784606A685
	for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 10:13:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61784606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pumputis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pumputis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pumputis.org header.i=@pumputis.org header.a=rsa-sha256 header.s=fm1 header.b=Z3rkxv+n;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Lt08if5J
Received: from phl-compute-09.internal (phl-compute-09.internal [10.202.2.49])
	by mailfout.phl.internal (Postfix) with ESMTP id AE301EC018B
	for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 05:13:58 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-09.internal (MEProxy); Thu, 10 Dec 2026 05:13:58 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pumputis.org; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm1; t=1796897638; x=
	1796984038; bh=e1KerXSP/bp+KVgNQMfyX/EZLhty0pLCyr+wcHsitVA=; b=Z
	3rkxv+n5fuCv3uvjxtF4z4pQavWnFG7cL6OuaWLGE6+6mlpPISD4Iu6cr6UE20cm
	Bj0dvwkK4OkjBfmx6qp6MrlSyIykAPhqpoeYe0OzRhQEeOT5F+x/cBwct3RxBwxN
	rLqQCLzDmLWNN1BOd1EzmtUkow99cBvxKqmA9zseb/985DdZDThD0pT1E/hUaKPJ
	efwF9tScSSHK1+dQA7I/Ajc6dWyLurDS3oBU69Em2IuuUlApjYEO+LHSne9Ud56p
	plhDHFm2mswF+b4qPoTHJ9p2u1bg43xqBAlj7a4TuIWh1TWRnd4Sikirk5Bclq/f
	e23d3GdmkTdRjKIKPcnrg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm1; t=1796897638; x=1796984038; bh=e
	1KerXSP/bp+KVgNQMfyX/EZLhty0pLCyr+wcHsitVA=; b=Lt08if5JCWDRvsxf9
	xCsD5Pn2ANAs1kVlstu0wVCrR4fngADzhG9HOhQnoUwwEEqacby8zE2I7oM1QQ2Z
	uDcZRlWyN3CYgHiIdxx5GrtSqLxIuX2OqkTggrLy4R4dTRqPYmgV07FgX25JD2SS
	Mf49aNeKm5vIo6ayGBDUVHVcqD7kFnucsNGg0B6H+cc6GmknZyIO+1zG61lrRYUd
	qv5qZnfA9LlvPIArjRk63UPps8OEEv+frcK8kK+52dTOyDXOWuNLeFXS6Vkc9lp4
	4R0MAsTG88OWtnKQ3gLi73SSGH+qDo+a72ZAwEg7LZ2d9kbcuMYeJb1721PvAlrv
	zxjLg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pumputis.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796897638; d=pumputis.org;
	mf=PG1hcnR5bmFzQHB1bXB1dGlzLm9yZz4=;
	rt=PGJwZkB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:rsv6RXgwWNrNVwW77NYo4hDKhRiCCg7LH/bbfRO6Ld1H/mO
	jNhurvQJtaom8x9JcejCfaULzKxYrDDoGKl+xBwMw4VXLhyBGI/ML+PE/f4zLK+c
	Gc9hHslJyQ6BPMAP5rbEvuGXn21a2M2Wru9iGw70leJkB/boUlo6OWkuPCiRkg4j
	5tocOF9HwROlAFtMd1Sg65d3DkxVA6oo6/I7Cu7rzvuOOXVlxlinB3hm8SzgfTdN
	AifQzlExuLZqy1I9GcVa9n605cc8MmswMKRYM7126MpnolkpzsJCiwwqdEr43LDn
	je0C+Y5UIJdkYVODAmbARcH6QUbXUYfgno4A4tQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:qv7wxAbUefgSBl5xSV44dQORCZSDf5dPD67wyl0AIPU=:kGvdQD74BU4x+lppHgBRiNnRnNVb2T+VFAw5XKqMglw=;
X-ME-Sender: <xms:Znsaa-A6Fj2ATyQcZsQ4kUBGaz3l-npGV_f-K9QpWjRzOcZOm_25Ng>
    <xme:Znsaa-7PRtSNe5mDC4eUFlzIHX5I_l4xiMgRl5rVAStafQOHW5aucXK-Q8XAv5rXT
    ehE2bzJCyHjRr4UyxvzU3QPvpTrUdr2MGUorHRMuhICVPNtkZVY-dcd>
X-ME-Received: <xmr:Znsaa919TpGPXquPCb8u0lF_OuCDU7yObtrAQgj3Z92DxN8cpCYGfHuANs9drI8A7BB0Tnfo8mQ>
X-ME-Proxy-Cause: dmFkZTE0dG2BDEmT/WbU4rzDjDXsl+qvOU/DfZ7+16rqjIwmNX4EhPtqdaL73/vsH6E8JS
    /FlTM8bgHF/S5cdEFkWc0Dcl+/eUBxwonrLzdKNezoGFUD4NCyq3tEiPPcUTJrIEmS0PIG
    AyqcdVSlT4BOri1rkUc0Nuy7qaUvbvfJkbLslJpMiCCpoqK66zcM9lMEwEFBhHBAV4zb/m
    1R9LH1MxZ2uNFL9CJYob9cmgY2nwtCCHpBFfkxiNYP4O3ttjMg4E/UoBmUl9CiDEhrPyuB
    Z+iDf81uKyiVsNcdU36sm19B8CBGoK3RcUZsH2X5TPFcnkcmMER9rQFl/44uRaIJ2Cudny
    irGs8cJPGcbi+EgR2Gv3iEWOxEXk9/f8MOejA9NX+NGRAIDWb8yNbl4hOWH4Z3T4EmB0OW
    xts+xiEoOSqgrk0QMHKxibrq4N23XtTdr18qiXfzqFmyycEO4tA75q1sabUo8c+jU9Bypv
    bTMR9yKl6nXhZ767hlS0ki8s1I0esZbl6bozvA6ilsJHqK19SD3hZAty4N6hWifey5qqKG
    LUBMPuW11gE+0i7lEvWHddduFXtLQhOj+QHKKRfJYcKjjhEfRquBBZKgBLAU0V1n63A4FX
    F60DDAyUpNLiu+cXA0Nec07nDelHGttWnnvU9TLetHzLhrE0Xo+TgYYKU65w
X-ME-Proxy: <xmx:Znsaa6nEqXZKViKKrhFGWCQmohBEDV-aXZxQItRpNQK96shbTxsF5g>
    <xmx:Znsaa76crn_cMI1CpDXt_seBE2kncRpVaArBy9q5rDbGgHKO0H87Tw>
    <xmx:Znsaa9m8_Y6bJUui2f5Ybn4X6DoCjadefUpOVyFZ-Vq8L47_3A37dA>
    <xmx:Znsaa2VBrpklbzuRAoYGja5Ls6o7iHCxUtbG8p0f_y0qTwXh-q_lGQ>
    <xmx:Znsaaxm4WDZg2KgcQOhd8pAmQKlatbYRifgvgkchEaFhs1YDZxvvahIf>
Feedback-ID: i1781490e:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 10 Dec 2026 05:13:56 -0500 (EST)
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
	Martynas Pumputis <martynas@pumputis.org>,
	Anton Protopopov <a.s.protopopov@gmail.com>
Subject: [PATCH bpf-next v2 2/4] selftests/bpf: Test BPF_PROG_GET_FD_BY_ID from a syscall prog
Date: Thu, 10 Dec 2026 11:13:41 +0100
Message-ID: <20261210101343.753227-3-martynas@pumputis.org>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261210101343.753227-1-martynas@pumputis.org>
References: <20261210101343.753227-1-martynas@pumputis.org>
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

Reviewed-by: Anton Protopopov <a.s.protopopov@gmail.com>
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

