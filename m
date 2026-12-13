Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797201184;
	b=lSlGCBLrBHSHCOQSrhUoO8xRmv2g6tcANE1tfcqMMioKd73aDJuSRYvy3LlyDz4rm1sR
	 XHu6637jq+BWsUQVvhdI4PfkEZ1ePKklRNB0e75/inzCekLExdNhidviI+2wBcm5CPAZn
	 /KueaC6THmqe1ZvKMNWJz8r5nxqRgkQN59dGOw5yL2t1ERDe380Wdgn6N2n4rRBvkHsLs
	 v6sLCzHEUaa89ecNaB0T81zjf0cvU3kb92UKY30E649mzS0gmIRL+T9PweBrtgIO4CHxX
	 8vZnmiWqd2U+5OZ/ddsHOVySGQlSgzBCHtzfzH3ocJ8mGqUa/35PFVcXYWMyswap2LQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797201184;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Y0oVc9EYaxOhYEqxgi9J9rk/B2ZDX33hbqwYUvq58Tg=;
	b=VQIDRfHtq3U161xD08d3+nSNIC4NTo5RIADM2uh0zFp+JzNIYTVpDxtB3tIbf+g7DDk1
	 iBfhMMUTAQziq6oAKOGxbtgNcM2ZrzhsicE8duWs9PGWfJEJ0dzDEylwOn3p+eXgUg0s2
	 myAtSLXG/g+6/ybpfBU4nl+9OvYHds7cUR4JW1P/ulVrLlKd0+yzjso47bPrsKqWhKuC/
	 UWy3hzYBjjHfIRaWfISMBACLWcGK07WF9cvBqmrL0c4r0c07NgG3nwLuQnRCQw051HAKI
	 JBA0YkqzDwnRUGLCSv5WGKAmJOAnQIu0fzkNesyECrwAMO/hWmehD1v7D+DTv6Tp7+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eqRXF1CE;
	arc=none smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 690ED606A31D
	for <bpf@vger.kernel.org>; Sun, 13 Dec 2026 22:33:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 690ED606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eqRXF1CE
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8c5ebbc5150so1824826b3a.3
        for <bpf@vger.kernel.org>; Sun, 13 Dec 2026 14:33:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797201184; x=1797805984; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Y0oVc9EYaxOhYEqxgi9J9rk/B2ZDX33hbqwYUvq58Tg=;
        b=eqRXF1CE2uG2oe0mBbgeW0uW9p/5TvAp6g+xiYlNzYGABfRZZdkkGUmsYM74y1OT7c
         mvOhTAG+l/j/RZteQJMwhWKk2eV9QQBAbIfFRFmLQEtTpNvwks8CfHBIH6ilz/CKDlea
         6MpBlqatppAFnd6kNchffATyn1yRo8plo4PnM7KZ1eYKK6UFHK+t+fty+V+xQM1cTH2f
         LTOeNak2KumPqelhdwwbok4ydbHpbsME5bKl9nDRR4ASMpm7YEtSGYrrknTONjhYEJMg
         HkOHIiktgYz6//YDaCs+47XXNEPDgN5416mxbLy+EzGsKLPd3NUipA/Q8xhgK0iEV9Ak
         DR3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797201184; x=1797805984;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Y0oVc9EYaxOhYEqxgi9J9rk/B2ZDX33hbqwYUvq58Tg=;
        b=Vto+vwgyI9GQlBxX8UIryISvhalTKNWcDcecqSA0MF3O3lpUeYdJRz0QGXGGmkUFkS
         VteB1R3V1fVW37V417eZPqeqntzmwvlrlI7PkxE007cBRKDzCRYMUjKhpW2tve/QfkoF
         yn1eJomhSlh7u9rlxuePVwxoZkTaRVT6nvlKB5521rWGOVgifTLLDpDMG1nKKCthHiOa
         3vSqCVWdpH/W7Sdj6PUZFCA8E4UNjvHHFUnBXtIylbYCokcH5i9FbHzCLIkNjXq0hhqf
         VAliHNM+ZlQJKorX777Dfs+4L6+3g/pkYtn3XkWS4sXcfLs4+WKqpc/hyjbWMHwl0PNA
         IM5g==
X-Gm-Message-State: AB4q+uFimNefd+/8PG7QgKD/ME3jpBU90aRfmuKxstfxqaf8qsRgT2es
	8sO2YCRXppBe6HGDuSTNqtV0VHom2xLaWgHJIM7cR8sD9H5KqPUYlH86ed2XwA==
X-Gm-Gg: AZFdTZdqBgHKbtS69TnNFzIn9qC8YCpk9kaqmEFNoCuzUaeCZ3cH9OPJgO4L/C2Tp0f
	hAxBBXzqiZfxWM3yW1i1ftmb5G6EUyTCL7pUjwwmHA7lIeWmBE/vXX1lLewMbPHN1wuKYXuJpij
	e2enZQG61kJ38uWPJo5C+vHTOeeal4wrTgtZDFdrYALx0kYQJLqo16RpKU3uft2jGqhuaT+oWCl
	m5I9FloXCLMd7Ddx65e9nET3+EtTdud43uGISrQuWKb/N2w/5LrfgrKqWAbScvuxKeR9YM0QA9o
	G7O+gjI/0G5SEx15cOuD0p5FCq50AjghbH76Qg6kZWXQLkcLzg9mQ/J0j1kYilrkw3QvH/43oxq
	Q9bvFs4mdaEbwA1g8oYm26HMpk4GGW7R6JCQmJ1ATDG43/kA8ZlI+hzNpSFt39McJOShoiBlwyt
	DoCGP7dOtT99wIdvm5Nci9OmdGDuardoeTFrn0Pc5wwm4ECprNGTCLZQu9+6WnK1Qfo8wRWn9K3
	vpQdXK0R3F7Jab8+3ySbE3e5nzM/gDOL2zWiyj8hHHV71kkKsMe5ccyApg6W7CUKuMgQtcXBmkX
	YA+wNF6ADRt0AeryJ6WqDBVy2mZ5eP8TnP0UfEfJ7H9XHDbFKpPKCevl9DsyfrjXh0OqU/McneT
	Wi15cZUH1T04aSbeOJRWmmF4M2fIz5IZ4zmvngJ+QpXbTTePg4GDPS7rS1+oFJiISIVrfVZH78n
	Q=
X-Received: by 2002:a17:90b:5643:b0:3ad:a462:f07f with SMTP id 98e67ed59e1d1-3b8ea01b906mr3954018a91.45.1797201183465;
        Sun, 13 Dec 2026 14:33:03 -0800 (PST)
Received: from coder-ast-ast-dev-ml-0.tail2dda0.ts.net ([153.61.198.252])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf0c58d9sm13236274a91.15.2026.12.13.14.33.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 14:33:03 -0800 (PST)
From: Alexei Starovoitov <alexei.starovoitov@gmail.com>
To: bpf@vger.kernel.org
Cc: daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	a.s.protopopov@gmail.com
Subject: [PATCH bpf-next 15/22] selftests/bpf: Prepare the fmod_ret tag tests for more rules
Date: Sun, 13 Dec 2026 22:31:19 +0000
Message-ID: <20261213223126.3689016-16-alexei.starovoitov@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261213223126.3689016-1-alexei.starovoitov@gmail.com>
References: <20261213223126.3689016-1-alexei.starovoitov@gmail.com>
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

The next patches add rules that look at the name, the types and the errnos
of a function. These rules also match some existing test functions. Some
tests would fail, and other tests would pass for the wrong reason.

Change the errnos, the names and the types of these test functions.

Some tests use a kernel function that also matches an unrelated rule. Use
different functions in these tests:

  old function                 unrelated rule
  sock_map_delete_elem()       its name contains "delete"
  sk_skb_adjust_room()         it returns an unsigned type
  range_tree_set()             a caller ignores its result
  copy_from_kernel_nofault()   a caller ignores its result

sk_skb_adjust_room() is a BPF helper, and all helpers return u64. Replace
it with a kfunc, and with an int function that has a helper's typedef.

Signed-off-by: Alexei Starovoitov <ast@kernel.org>
---
 .../selftests/bpf/prog_tests/fmodret_retval.c | 37 +++++++------
 .../bpf/prog_tests/fmodret_untagged.c         |  7 +--
 .../selftests/bpf/progs/fmodret_retval.c      | 20 +++----
 .../bpf/test_kmods/bpf_testmod_retval.c       | 55 +++++++++++++------
 4 files changed, 69 insertions(+), 50 deletions(-)

diff --git a/tools/testing/selftests/bpf/prog_tests/fmodret_retval.c b/tools/testing/selftests/bpf/prog_tests/fmodret_retval.c
index 2e6c0de9ddd6..1ce6887f182f 100644
--- a/tools/testing/selftests/bpf/prog_tests/fmodret_retval.c
+++ b/tools/testing/selftests/bpf/prog_tests/fmodret_retval.c
@@ -11,22 +11,22 @@
 static const struct {
 	const char *func, *errors;
 } fixtures[] = {
-	{ "bpf_testmod_retval_called",		"-27,-22" },
-	{ "bpf_testmod_retval_long",		"-28,-14" },
-	{ "bpf_testmod_retval_ssize_t",		"-27,-14" },
+	{ "bpf_testmod_retval_called",		"-22,-14" },
+	{ "bpf_testmod_retval_long",		"-22,-14" },
+	{ "bpf_testmod_retval_ssize_t",		"-14,-12" },
 	{ "bpf_testmod_retval_size_t",		"" },
 	{ "bpf_testmod_retval_zero_extended",	"" },
 	{ "bpf_testmod_retval_minus_one",	"" },
 	{ "bpf_testmod_retval_eperm",		"-2,-1" },
-	{ "bpf_testmod_retval_denied",		"-13" },
+	{ "bpf_testmod_retval_denied",		"-28" },
 	{ "bpf_testmod_retval_eintr_eexist",	"-28" },
 	{ "bpf_testmod_retval_backlog",		"-28" },
-	{ "bpf_testmod_retval_effect",		"-22" },
-	{ "bpf_testmod_retval_effect_late",	"-22" },
-	{ "bpf_testmod_retval_effect_two_regs",	"-22" },
-	{ "bpf_testmod_retval_no_effect",	"-28,-22,-16" },
-	{ "bpf_testmod_retval_store",		"-22" },
-	{ "bpf_testmod_retval_checked",		"-22,-2" },
+	{ "bpf_testmod_retval_effect",		"-34" },
+	{ "bpf_testmod_retval_effect_late",	"-34" },
+	{ "bpf_testmod_retval_effect_two_regs",	"-34" },
+	{ "bpf_testmod_retval_no_effect",	"-34,-28,-16" },
+	{ "bpf_testmod_retval_store",		"-34" },
+	{ "bpf_testmod_retval_checked",		"-34,-2" },
 	{ "bpf_testmod_retval_ignored",		"" },
 	{ "bpf_testmod_retval_wrapper_ignored",	"" },
 	{ "bpf_testmod_retval_spilled",		"" },
@@ -34,11 +34,11 @@ static const struct {
 	{ "bpf_testmod_retval_retried",		"" },
 	{ "bpf_testmod_retval_warn",		"" },
 	{ "bpf_testmod_retval_warn_on",		"" },
-	{ "bpf_testmod_retval_compared",	"-22" },
-	{ "bpf_testmod_retval_open",		"-22,-2" },
+	{ "bpf_testmod_retval_compared",	"-34" },
+	{ "bpf_testmod_retval_open",		"-34,-2" },
 	{ "bpf_testmod_retval_embedded",	"" },
-	{ "bpf_testmod_retval_release",		"" },
-	{ "bpf_testmod_retval_err_ptr",		"-34,-14" },
+	{ "bpf_testmod_retval_stop",		"" },
+	{ "bpf_testmod_retval_err_ptr",		"-22,-14" },
 	{ "bpf_testmod_retval_no_branch",	"-14" },
 	{ "bpf_testmod_retval_pointer",		"-22" },
 	{ "bpf_testmod_retval_argument",	"" },
@@ -47,6 +47,9 @@ static const struct {
 	{ "bpf_testmod_retval_init",		"" },
 	{ "bpf_testmod_retval_deny_list",	"" },
 	{ "bpf_testmod_retval_deny_callee",	"" },
+	{ "bpf_testmod_retval_helper",		"" },
+	/* A kfunc of bpf_testmod.c */
+	{ "bpf_kfunc_call_kernel_connect",	"" },
 };
 
 /* Return the errors in the tag of FUNC, or NULL */
@@ -93,14 +96,14 @@ static void test_run(void)
 		goto out;
 	skel->bss->pid = getpid();
 
-	ASSERT_EQ(write_errno(7), -EFBIG, "before");
+	ASSERT_EQ(write_errno(7), -EFAULT, "before");
 	if (!ASSERT_OK(fmodret_retval__attach(skel), "attach"))
 		goto out;
-	ASSERT_EQ(write_errno(7), -EFBIG, "called");
+	ASSERT_EQ(write_errno(7), -EFAULT, "called");
 	skel->bss->deny = true;
 	ASSERT_EQ(write_errno(7), -EINVAL, "skipped");
 	fmodret_retval__detach(skel);
-	ASSERT_EQ(write_errno(7), -EFBIG, "after");
+	ASSERT_EQ(write_errno(7), -EFAULT, "after");
 out:
 	fmodret_retval__destroy(skel);
 }
diff --git a/tools/testing/selftests/bpf/prog_tests/fmodret_untagged.c b/tools/testing/selftests/bpf/prog_tests/fmodret_untagged.c
index 2fb20837263d..d7572ae699b4 100644
--- a/tools/testing/selftests/bpf/prog_tests/fmodret_untagged.c
+++ b/tools/testing/selftests/bpf/prog_tests/fmodret_untagged.c
@@ -8,18 +8,15 @@
 static const char * const funcs[] = {
 	/* They work on BPF objects */
 	"tracing_iter_filter",
-	"sock_map_delete_elem",
-	/* A helper */
-	"sk_skb_adjust_room",
+	"sock_map_get_next_key",
 	/* Takes a seq_file and returns void * */
 	"vmstat_start",
 	/* By name */
-	"copy_from_kernel_nofault",
 	"pidfd_pid",
 	/* By prefix */
 	"bpf_sk_storage_clone",
 	/* Of kernel/bpf */
-	"range_tree_set",
+	"range_tree_find",
 };
 
 /* Has the build tagged the function FUNC_ID, or any function if FUNC_ID is 0? */
diff --git a/tools/testing/selftests/bpf/progs/fmodret_retval.c b/tools/testing/selftests/bpf/progs/fmodret_retval.c
index bc1c4f351625..fff3fe846812 100644
--- a/tools/testing/selftests/bpf/progs/fmodret_retval.c
+++ b/tools/testing/selftests/bpf/progs/fmodret_retval.c
@@ -36,7 +36,7 @@ int tagged_ctx(unsigned long long *ctx __arg_ctx)
 }
 
 SEC("fmod_ret/bpf_testmod_retval_called")
-__failure __msg("At program exit the register R0 should be 0 or one of -27,-22")
+__failure __msg("At program exit the register R0 should be 0 or one of -22,-14")
 int BPF_PROG(other_error, size_t len, int ret)
 {
 	return -EPERM;
@@ -49,7 +49,7 @@ __naked void two_paths(void)
 {
 	asm volatile (
 	"r2 = *(u64 *)(r1 + 0);"
-	"r0 = -27;"
+	"r0 = -14;"
 	"if r2 == 7 goto 1f;"
 	"r0 = -22;"
 "1:"
@@ -59,13 +59,13 @@ __naked void two_paths(void)
 
 /* Both ends of the range are in the list, the values between them are not */
 SEC("fmod_ret/bpf_testmod_retval_called")
-__failure __msg("R0 should be 0 or one of -27,-22")
+__failure __msg("R0 should be 0 or one of -22,-14")
 __naked void range(void)
 {
 	asm volatile (
 	"r0 = *(u64 *)(r1 + 0);"
-	"if r0 s< -27 goto 1f;"
-	"if r0 s> -22 goto 1f;"
+	"if r0 s< -22 goto 1f;"
+	"if r0 s> -14 goto 1f;"
 	"exit;"
 "1:"
 	"r0 = 0;"
@@ -88,7 +88,7 @@ __naked void negated_bool(void)
 
 /* 0 for the trampoline and for the caller, but not one of the 64-bit values of the list */
 SEC("fmod_ret/bpf_testmod_retval_called")
-__failure __msg("R0 should be 0 or one of -27,-22")
+__failure __msg("R0 should be 0 or one of -22,-14")
 __naked void high_bits(void)
 {
 	asm volatile (
@@ -100,7 +100,7 @@ __naked void high_bits(void)
 
 /* The function returns long, so all 64 bits count: this is 4294967282 */
 SEC("fmod_ret/bpf_testmod_retval_long")
-__failure __msg("R0 should be 0 or one of -28,-14")
+__failure __msg("R0 should be 0 or one of -22,-14")
 __naked void zero_extended(void)
 {
 	asm volatile (
@@ -131,7 +131,7 @@ __naked void pointer(void)
 
 /* The default exception callback returns the cookie */
 SEC("fmod_ret/bpf_testmod_retval_denied")
-__failure __msg("At program exit the register R1 should be 0 or one of -13")
+__failure __msg("At program exit the register R1 should be 0 or one of -28")
 int BPF_PROG(throws, int a, int b, int c, int d, int ret)
 {
 	if (a)
@@ -147,7 +147,7 @@ __noinline int returns_eperm(u64 cookie)
 
 SEC("fmod_ret/bpf_testmod_retval_called")
 __exception_cb(returns_eperm)
-__failure __msg("R0 should be 0 or one of -27,-22")
+__failure __msg("R0 should be 0 or one of -22,-14")
 int BPF_PROG(exception_cb, size_t len, int ret)
 {
 	if (len)
@@ -161,7 +161,7 @@ __noinline int returns_two_errors(u64 cookie)
 	register int err asm("r0");
 
 	asm volatile (
-	"r0 = -27;"
+	"r0 = -14;"
 	"if %[cookie] == 7 goto 1f;"
 	"r0 = -22;"
 "1:"
diff --git a/tools/testing/selftests/bpf/test_kmods/bpf_testmod_retval.c b/tools/testing/selftests/bpf/test_kmods/bpf_testmod_retval.c
index 0abfc30fe166..bf162c6b7021 100644
--- a/tools/testing/selftests/bpf/test_kmods/bpf_testmod_retval.c
+++ b/tools/testing/selftests/bpf/test_kmods/bpf_testmod_retval.c
@@ -9,28 +9,32 @@
 static noinline int bpf_testmod_retval_called(size_t len)
 {
 	if (len == 7)
-		return -EFBIG;
+		return -EFAULT;
 	return len ? 0 : -EINVAL;
 }
 
 static __used noinline long bpf_testmod_retval_long(int value)
 {
-	return value ? -EFAULT : -ENOSPC;
+	if (value < 0)
+		return -EINVAL;
+	return value > 8 ? -EFAULT : value;
 }
 
 /* An ssize_t has errors, a size_t has none */
 static __used noinline ssize_t bpf_testmod_retval_ssize_t(int value)
 {
-	return value ? -EFAULT : -EFBIG;
+	if (value < 0)
+		return -ENOMEM;
+	return value > 8 ? -EFAULT : value;
 }
 
-static __used noinline size_t bpf_testmod_retval_size_t(int value)
+static __used noinline size_t bpf_testmod_retval_size_t(struct file *file, int value)
 {
 	return value ? -EFAULT : -ERANGE;
 }
 
 /* 0xffffffea is not an error in 64 bits */
-static __used noinline u64 bpf_testmod_retval_zero_extended(int value)
+static __used noinline s64 bpf_testmod_retval_zero_extended(int value)
 {
 	return value ? (u32)-EINVAL : 0;
 }
@@ -54,7 +58,7 @@ static __used noinline int bpf_testmod_retval_denied(int a, int b, int c, int d)
 	if (a > 1)
 		return -EMSGSIZE;
 	if (a)
-		return -EACCES;
+		return -ENOSPC;
 	if (b)
 		return -EAGAIN;
 	if (c)
@@ -82,7 +86,7 @@ static __used noinline int bpf_testmod_retval_backlog(int free, int may_backlog)
 static __used noinline int bpf_testmod_retval_effect(struct mutex *lock, int value)
 {
 	if (value < 0)
-		return -EINVAL;
+		return -ERANGE;
 	mutex_unlock(lock);
 	return value > 8 ? -EBUSY : value;
 }
@@ -93,7 +97,7 @@ static __used noinline int bpf_testmod_retval_effect_late(int value, struct mute
 	int err = 0;
 
 	if (value < 0)
-		return -EINVAL;
+		return -ERANGE;
 	if (value == 1)
 		err = -EBUSY;
 	else if (value == 2)
@@ -107,7 +111,7 @@ static __used noinline int bpf_testmod_retval_effect_two_regs(sockptr_t ptr, str
 							      int value)
 {
 	if (value < 0)
-		return -EINVAL;
+		return -ERANGE;
 	mutex_unlock(lock);
 	return value > 8 ? -EBUSY : value;
 }
@@ -120,7 +124,7 @@ int bpf_testmod_retval_no_effect(struct mutex *lock, struct mutex **other, int v
 		return -EBUSY;
 	mutex_unlock(*other);
 	if (value < 0)
-		return -EINVAL;
+		return -ERANGE;
 	if (value & 1)
 		mutex_unlock(lock);
 	return mutex_is_locked(lock) ? -ENOSPC : 0;
@@ -130,7 +134,7 @@ int bpf_testmod_retval_no_effect(struct mutex *lock, struct mutex **other, int v
 static __used noinline int bpf_testmod_retval_store(int *len, int value)
 {
 	if (value < 0)
-		return -EINVAL;
+		return -ERANGE;
 	*len = 0;
 	return value > 8 ? -EBUSY : value;
 }
@@ -143,7 +147,7 @@ struct retval_obj {
 struct retval_ops {
 	int (*open)(struct retval_obj *obj);
 	int (*reset)(struct retval_obj *obj);
-	int (*release)(struct retval_obj *obj);
+	int (*stop)(struct retval_obj *obj);
 };
 
 /* Their callers decide which errors are left. __LINE__ keeps GCC from merging them */
@@ -154,7 +158,7 @@ int bpf_testmod_retval_##name(struct retval_obj *obj)				\
 	int value = obj->value;							\
 										\
 	if (value < 0)								\
-		return -EINVAL;							\
+		return -ERANGE;							\
 	return value > __LINE__ ? -ENOENT : value;				\
 }
 
@@ -170,12 +174,12 @@ RETVAL_CALLEE(compared)
 RETVAL_CALLEE(deny_callee)
 RETVAL_CALLEE(open)
 RETVAL_CALLEE(embedded)
-RETVAL_CALLEE(release)
+RETVAL_CALLEE(stop)
 
 static __used const struct retval_ops bpf_testmod_retval_ops = {
 	.open = bpf_testmod_retval_open,
 	.reset = bpf_testmod_retval_embedded,
-	.release = bpf_testmod_retval_release,
+	.stop = bpf_testmod_retval_stop,
 };
 
 /* Its result is ignored. That does not count for a callee which is in a table */
@@ -198,7 +202,7 @@ int bpf_testmod_retval_caller(struct retval_obj *obj)
 
 	if (err)
 		return err;
-	obj->ops->release(obj);
+	obj->ops->stop(obj);
 	bpf_testmod_retval_ignored(obj);
 	bpf_testmod_retval_wrapper(obj);
 	WARN_ON(bpf_testmod_retval_warn_on(obj));
@@ -207,7 +211,7 @@ int bpf_testmod_retval_caller(struct retval_obj *obj)
 		cpu_relax();
 	err = bpf_testmod_retval_compared(obj);
 	/* This is not a status errno, so it stays in the tag */
-	if (err == -EINVAL)
+	if (err == -ERANGE)
 		obj->value = 0;
 	return err == -ENOENT ? 0 : err;
 }
@@ -224,11 +228,17 @@ void bpf_testmod_retval_dev_caller(struct retval_dev *dev, struct retval_obj *ob
 	dev->ops.reset(obj);
 }
 
+/* It takes a request of user space */
+static __used noinline int bpf_testmod_retval_handler(struct file *file, struct retval_obj *obj)
+{
+	return bpf_testmod_retval_warn_on(obj);
+}
+
 /* PTR_ERR() of the ERR_PTR() of an inlined helper */
 static __always_inline int *bpf_testmod_retval_slot(int *buf, int idx)
 {
 	if (idx < 0)
-		return ERR_PTR(-ERANGE);
+		return ERR_PTR(-EINVAL);
 	return idx > 8 ? ERR_PTR(-EFAULT) : &buf[idx];
 }
 
@@ -285,6 +295,15 @@ static __used noinline int bpf_testmod_retval_deny_list(struct retval_obj *obj,
 	return bpf_testmod_retval_deny_callee(obj) ?: bpf_testmod_retval_open(obj);
 }
 
+/* A helper is known by the typedef which BPF_CALL_x() gives it */
+typedef int (*btf_bpf_testmod_retval_helper)(int value);
+
+static __used noinline int bpf_testmod_retval_helper(int value)
+{
+	BTF_TYPE_EMIT(btf_bpf_testmod_retval_helper);
+	return value ? -EINVAL : -ENOSPC;
+}
+
 /* vmlinux has a do_epoll_create() of this type, which returns errors */
 static __used noinline int do_epoll_create(int flags)
 {
-- 
2.55.0

