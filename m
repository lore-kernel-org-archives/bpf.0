Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797201179;
	b=E77Yj35zOeZga8CvYVYktyHFQQ3pUSvvLaMT+6xDRZD3XJZIWQdGU+0q70SYz7UlDCxU
	 JHl1OOQ64jhSJoR3nZRqpvwA3Ddo0IxRHFwhbGkESp+BUsw88EYiC6OaTlQYEECMUJmpo
	 AGUOp3gE7YBZT2sE60EWve8W9+McSNkhIG93hUkn2QelE854vR4tevVeojL0eATiSmjqY
	 mqQ1LiNpIjGvA7UVa3dM6ONuZbpgo68/G4ODcLjDEXL1szERCdjXeP2Td0+B2q9Rw+Owu
	 HUHg6ujfr462M0rSrji+AGF5J9O+S5xVxQhS/v/fR7jFgzgZAxSojSah20l/auSKZng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797201179;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Xk8qymKqMcCqUf6Bx/l8EN1PHJKWX3pOpkAq9KIorTA=;
	b=5alK1c1nKJLPG3/BHL3TpqwHCr6tNQIA1NWqVdds5njNRB1YfvXCiVzjstpbAZ3tW8sZ
	 gVC1wbr0VigP5BEiRoW0mmIM0KvbwBPgf5trccE0XOdLAOgam88SjXwhec9Li5MsZAg9Q
	 W3ldFc4EiaQpcyF6dhVVUQD2BRGGodFelwBXmCiJaYERaWYIAn8VvXmlpGiiQuj/I69Wn
	 neRqvqeWlu1XZztgbzGnUS+Uwmx5P0l5blBqTq1bqH52RP618pBjPYwZHiel5VAmvAZ/K
	 l9Vr+G7guydxo6AvV3DyGUIavVTgBg74TM5oMnAetpUWB3ZGPkr3gqJYt+OqZJ/JTWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FhsJASLZ;
	arc=none smtp.remote-ip=209.85.210.181
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99BF8606A31D
	for <bpf@vger.kernel.org>; Sun, 13 Dec 2026 22:32:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99BF8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FhsJASLZ
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8dfd7870927so1530728b3a.1
        for <bpf@vger.kernel.org>; Sun, 13 Dec 2026 14:32:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797201178; x=1797805978; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Xk8qymKqMcCqUf6Bx/l8EN1PHJKWX3pOpkAq9KIorTA=;
        b=FhsJASLZm3f7iOZOqGisUh9mwBsbgKRMyiZzSIsCsCPP3pPtJ+VLdNtm7acSGau2AK
         wEszUg+2j9XQsInf1vkIyMqDwc7XQl6Ivs6X8YJbZa8+kLE8/9WOnv7W4hfqA63Ic2Bi
         l2h0cjVYps/QAosoWsBdFoeWLgENZah99SzT6dl5hwbhBrx9NPP7vDK+tHmuL16U86Zy
         mhxGRZJBTf2YBKf20/jCFu0EwuQurErK9N0T7M8JtJ2kUFDyLaKXHeey/2a5lEeobkNi
         wxzmQVFkzxiBBp9o8n1NplbABFlhMhxagRuqPtAtOlV8vUKQ/LYGmnI4JhgXDdTq/tUt
         KA0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797201178; x=1797805978;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Xk8qymKqMcCqUf6Bx/l8EN1PHJKWX3pOpkAq9KIorTA=;
        b=EWNboWYyCi7nv006daRuyBUvZFnx6kYKoogD8n1Gb8xr/3hg+q/jdvVk7HXVGQxUGn
         6wJGmUZdHhNGB2g0Iz++SnB2ZUdbUVgU7cTwW562/l4M7WvUhCm8vpHVFnd9LC4uhJT6
         t/EKKI4JOwdObMfu4L+X4AtcbpPQ2sYOwOGe4QhC49AXaf1clwUNQzlYS5OvbfMSw0RX
         Qai33SmP52js9HGfoORkpBSYP+II7tGq3SLvpLfiz7PMFQ2rrm8PIFJVY8irv6bhlPTU
         J9wh8DVzJJ2iyFI1HB9XIiVR2BJd4BNoGwm8I8KXUfAXlx7kreesyGFjIGJcjPKG4yUd
         Jy1w==
X-Gm-Message-State: AB4q+uFA1do2PtgpMLUZEW7ES9NVTgUacFwetLZPNkorMS6A66ZXpcwh
	FQ8wPLiDPbr5EGrMjDucqrL+phYW0IJ/WEsrYwe03IFAeSuYPCTWc9taMnyg3Q==
X-Gm-Gg: AZFdTZePWHsnTJWGQa6lIlPInibsJaQqP5pwcDm5ue+cqFiyFDmqFOTQcgpZvGADAvx
	mKo02tdLBXRQUR3Set+qgMPDr9IW2fJzXGy9EveqfZ//6V1kh5LMLS4a8P361CMmqRMWEWKjGFr
	B4XooWpdtCj+UqX4MoRljptH6GKXs7tKU8mdHcTvj1WyERDsyt8h1UM5KlQ+7Kdo1FWeQNCpnQZ
	FP7SXLvvwt7o0iKCNUDO+Y30fPr8H8cTDVlvz3dux/oLpiyFNNaSVKu/b/nLOh/nE8Ox4dtFFbE
	3AJAXYfSvjsfMqCxkIED2UpLsxRoyB16g6tHNJys35xsZ51tHNYoLSqJZxutraoNsTCE0ezyX1z
	a5EM8ZLoLkh34jiaa8ph3fpKENGjZdKFwdm2GsfoO6SDAw5M6axEEpf6sucmQpa4rckcZv77FSa
	DsTRMypb/dACDJzoLcVgtuLL+gW/jkiaDypVRRn2y5yUsGsEBmYoIA+O6PQlmoO5fAk1PTiJUSs
	eHn+gmUn702Tswbej5TkezZUOQ1EHx1/CFeBQZRpUT2CEdv/c6Q+cWcOmhwfrQN0dyegsxw49KP
	yETskagoWb1VJ8TjKMsP1OlrTnES1Py1YzRBjTyBilMBNMv7uRZ0tKMKwJgmPlkrhKm5MJ459Al
	4+oWY1hTeCfH+moymwhmfDe8qT5691g+Hq/noFKiRRZHeVg2FWhrGZmhok2m2fvQ7m5cvJka5ct
	Y=
X-Received: by 2002:a05:6a00:2986:b0:8e3:873e:ccb8 with SMTP id d2e1a72fcca58-8e981278466mr3607324b3a.7.1797201177541;
        Sun, 13 Dec 2026 14:32:57 -0800 (PST)
Received: from coder-ast-ast-dev-ml-0.tail2dda0.ts.net ([153.61.198.242])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea44d93828sm1883901b3a.31.2026.12.13.14.32.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 14:32:57 -0800 (PST)
From: Alexei Starovoitov <alexei.starovoitov@gmail.com>
To: bpf@vger.kernel.org
Cc: daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	a.s.protopopov@gmail.com
Subject: [PATCH bpf-next 14/22] selftests/bpf: Test the rules that remove errnos from fmod_ret tags
Date: Sun, 13 Dec 2026 22:31:18 +0000
Message-ID: <20261213223126.3689016-15-alexei.starovoitov@gmail.com>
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

Add a test function for each new rule:

 - A caller ignores the result, WARNs, retries or tests for a status
   errno.
 - The function stores through an argument.
 - The function returns size_t, -EINTR or -EEXIST.
 - The function is in the deny list.

Also add three functions that must keep their errnos.

Signed-off-by: Alexei Starovoitov <ast@kernel.org>
---
 tools/bpf/resolve_btfids/fmodret_deny.list    |   3 +
 .../selftests/bpf/prog_tests/fmodret_retval.c |  18 +++
 .../bpf/prog_tests/fmodret_untagged.c         |   1 +
 .../bpf/test_kmods/bpf_testmod_retval.c       | 129 +++++++++++++++++-
 4 files changed, 149 insertions(+), 2 deletions(-)

diff --git a/tools/bpf/resolve_btfids/fmodret_deny.list b/tools/bpf/resolve_btfids/fmodret_deny.list
index c5245b13650d..386ea07fa513 100644
--- a/tools/bpf/resolve_btfids/fmodret_deny.list
+++ b/tools/bpf/resolve_btfids/fmodret_deny.list
@@ -144,3 +144,6 @@ unx_lookup_cred
 
 # security/keys
 call_sbin_request_key
+
+# tools/testing/selftests/bpf/test_kmods
+bpf_testmod_retval_deny_list
diff --git a/tools/testing/selftests/bpf/prog_tests/fmodret_retval.c b/tools/testing/selftests/bpf/prog_tests/fmodret_retval.c
index ef2a57f52dac..2e6c0de9ddd6 100644
--- a/tools/testing/selftests/bpf/prog_tests/fmodret_retval.c
+++ b/tools/testing/selftests/bpf/prog_tests/fmodret_retval.c
@@ -13,15 +13,31 @@ static const struct {
 } fixtures[] = {
 	{ "bpf_testmod_retval_called",		"-27,-22" },
 	{ "bpf_testmod_retval_long",		"-28,-14" },
+	{ "bpf_testmod_retval_ssize_t",		"-27,-14" },
+	{ "bpf_testmod_retval_size_t",		"" },
 	{ "bpf_testmod_retval_zero_extended",	"" },
 	{ "bpf_testmod_retval_minus_one",	"" },
 	{ "bpf_testmod_retval_eperm",		"-2,-1" },
 	{ "bpf_testmod_retval_denied",		"-13" },
+	{ "bpf_testmod_retval_eintr_eexist",	"-28" },
 	{ "bpf_testmod_retval_backlog",		"-28" },
 	{ "bpf_testmod_retval_effect",		"-22" },
 	{ "bpf_testmod_retval_effect_late",	"-22" },
 	{ "bpf_testmod_retval_effect_two_regs",	"-22" },
 	{ "bpf_testmod_retval_no_effect",	"-28,-22,-16" },
+	{ "bpf_testmod_retval_store",		"-22" },
+	{ "bpf_testmod_retval_checked",		"-22,-2" },
+	{ "bpf_testmod_retval_ignored",		"" },
+	{ "bpf_testmod_retval_wrapper_ignored",	"" },
+	{ "bpf_testmod_retval_spilled",		"" },
+	{ "bpf_testmod_retval_no_caller",	"" },
+	{ "bpf_testmod_retval_retried",		"" },
+	{ "bpf_testmod_retval_warn",		"" },
+	{ "bpf_testmod_retval_warn_on",		"" },
+	{ "bpf_testmod_retval_compared",	"-22" },
+	{ "bpf_testmod_retval_open",		"-22,-2" },
+	{ "bpf_testmod_retval_embedded",	"" },
+	{ "bpf_testmod_retval_release",		"" },
 	{ "bpf_testmod_retval_err_ptr",		"-34,-14" },
 	{ "bpf_testmod_retval_no_branch",	"-14" },
 	{ "bpf_testmod_retval_pointer",		"-22" },
@@ -29,6 +45,8 @@ static const struct {
 	{ "bpf_testmod_retval_notrace",		"" },
 	{ "bpf_testmod_retval_variadic",	"" },
 	{ "bpf_testmod_retval_init",		"" },
+	{ "bpf_testmod_retval_deny_list",	"" },
+	{ "bpf_testmod_retval_deny_callee",	"" },
 };
 
 /* Return the errors in the tag of FUNC, or NULL */
diff --git a/tools/testing/selftests/bpf/prog_tests/fmodret_untagged.c b/tools/testing/selftests/bpf/prog_tests/fmodret_untagged.c
index aeb70c75e7ff..2fb20837263d 100644
--- a/tools/testing/selftests/bpf/prog_tests/fmodret_untagged.c
+++ b/tools/testing/selftests/bpf/prog_tests/fmodret_untagged.c
@@ -15,6 +15,7 @@ static const char * const funcs[] = {
 	"vmstat_start",
 	/* By name */
 	"copy_from_kernel_nofault",
+	"pidfd_pid",
 	/* By prefix */
 	"bpf_sk_storage_clone",
 	/* Of kernel/bpf */
diff --git a/tools/testing/selftests/bpf/test_kmods/bpf_testmod_retval.c b/tools/testing/selftests/bpf/test_kmods/bpf_testmod_retval.c
index 7765a05275d6..0abfc30fe166 100644
--- a/tools/testing/selftests/bpf/test_kmods/bpf_testmod_retval.c
+++ b/tools/testing/selftests/bpf/test_kmods/bpf_testmod_retval.c
@@ -18,6 +18,17 @@ static __used noinline long bpf_testmod_retval_long(int value)
 	return value ? -EFAULT : -ENOSPC;
 }
 
+/* An ssize_t has errors, a size_t has none */
+static __used noinline ssize_t bpf_testmod_retval_ssize_t(int value)
+{
+	return value ? -EFAULT : -EFBIG;
+}
+
+static __used noinline size_t bpf_testmod_retval_size_t(int value)
+{
+	return value ? -EFAULT : -ERANGE;
+}
+
 /* 0xffffffea is not an error in 64 bits */
 static __used noinline u64 bpf_testmod_retval_zero_extended(int value)
 {
@@ -51,6 +62,14 @@ static __used noinline int bpf_testmod_retval_denied(int a, int b, int c, int d)
 	return d ? -ERESTARTSYS : -EIOCBQUEUED;
 }
 
+/* Nor are those which tell it that there is a signal, or an object */
+static __used noinline int bpf_testmod_retval_eintr_eexist(int a, int b)
+{
+	if (a)
+		return -EINTR;
+	return b ? -EEXIST : -ENOSPC;
+}
+
 /* As crypto_enqueue_request(): next to -EINPROGRESS, -EBUSY is "queued on the backlog" */
 static __used noinline int bpf_testmod_retval_backlog(int free, int may_backlog)
 {
@@ -94,8 +113,8 @@ static __used noinline int bpf_testmod_retval_effect_two_regs(sockptr_t ptr, str
 }
 
 /* The callee can fail, the pointer is loaded, a path goes around the unlock */
-static __used noinline int bpf_testmod_retval_no_effect(struct mutex *lock, struct mutex **other,
-							int value)
+static __used noinline __no_sanitize_thread
+int bpf_testmod_retval_no_effect(struct mutex *lock, struct mutex **other, int value)
 {
 	if (!mutex_trylock(lock))
 		return -EBUSY;
@@ -107,6 +126,104 @@ static __used noinline int bpf_testmod_retval_no_effect(struct mutex *lock, stru
 	return mutex_is_locked(lock) ? -ENOSPC : 0;
 }
 
+/* A caller which gets -EBUSY may rely on the store */
+static __used noinline int bpf_testmod_retval_store(int *len, int value)
+{
+	if (value < 0)
+		return -EINVAL;
+	*len = 0;
+	return value > 8 ? -EBUSY : value;
+}
+
+struct retval_obj {
+	const struct retval_ops *ops;
+	volatile int value;	/* READ_ONCE() is not a plain load on arm64 with LTO */
+};
+
+struct retval_ops {
+	int (*open)(struct retval_obj *obj);
+	int (*reset)(struct retval_obj *obj);
+	int (*release)(struct retval_obj *obj);
+};
+
+/* Their callers decide which errors are left. __LINE__ keeps GCC from merging them */
+#define RETVAL_CALLEE(name)							\
+static __used noinline __no_sanitize_thread					\
+int bpf_testmod_retval_##name(struct retval_obj *obj)				\
+{										\
+	int value = obj->value;							\
+										\
+	if (value < 0)								\
+		return -EINVAL;							\
+	return value > __LINE__ ? -ENOENT : value;				\
+}
+
+RETVAL_CALLEE(checked)
+RETVAL_CALLEE(ignored)
+RETVAL_CALLEE(wrapper_ignored)
+RETVAL_CALLEE(spilled)
+RETVAL_CALLEE(no_caller)	/* Any indirect call with its prototype may go to it */
+RETVAL_CALLEE(retried)
+RETVAL_CALLEE(warn)
+RETVAL_CALLEE(warn_on)
+RETVAL_CALLEE(compared)
+RETVAL_CALLEE(deny_callee)
+RETVAL_CALLEE(open)
+RETVAL_CALLEE(embedded)
+RETVAL_CALLEE(release)
+
+static __used const struct retval_ops bpf_testmod_retval_ops = {
+	.open = bpf_testmod_retval_open,
+	.reset = bpf_testmod_retval_embedded,
+	.release = bpf_testmod_retval_release,
+};
+
+/* Its result is ignored. That does not count for a callee which is in a table */
+static __used noinline __no_sanitize_undefined
+int bpf_testmod_retval_wrapper(struct retval_obj *obj)
+{
+	int err = bpf_testmod_retval_wrapper_ignored(obj) ?: bpf_testmod_retval_open(obj);
+
+	if (err)
+		return err;
+	obj->value = bpf_testmod_retval_spilled(obj);
+	return obj->value;
+}
+
+/* GCC may spill obj->ops around a check of KASAN or KCSAN, and the scan does not follow that */
+static __used noinline __no_sanitize_address __no_sanitize_thread
+int bpf_testmod_retval_caller(struct retval_obj *obj)
+{
+	int err = bpf_testmod_retval_checked(obj) ? -EIO : obj->ops->open(obj);
+
+	if (err)
+		return err;
+	obj->ops->release(obj);
+	bpf_testmod_retval_ignored(obj);
+	bpf_testmod_retval_wrapper(obj);
+	WARN_ON(bpf_testmod_retval_warn_on(obj));
+	WARN(bpf_testmod_retval_warn(obj), "failed\n");
+	while (bpf_testmod_retval_retried(obj))
+		cpu_relax();
+	err = bpf_testmod_retval_compared(obj);
+	/* This is not a status errno, so it stays in the tag */
+	if (err == -EINVAL)
+		obj->value = 0;
+	return err == -ENOENT ? 0 : err;
+}
+
+/* It has a copy of the table, so the offset of a call is not that in the table */
+struct retval_dev {
+	long regs[8];
+	struct retval_ops ops;
+};
+
+static __used noinline __no_sanitize_address __no_sanitize_thread
+void bpf_testmod_retval_dev_caller(struct retval_dev *dev, struct retval_obj *obj)
+{
+	dev->ops.reset(obj);
+}
+
 /* PTR_ERR() of the ERR_PTR() of an inlined helper */
 static __always_inline int *bpf_testmod_retval_slot(int *buf, int idx)
 {
@@ -160,6 +277,14 @@ static __used noinline __init int bpf_testmod_retval_init(int value)
 	return value ? -EINVAL : -ENOMEM;
 }
 
+/* It is in the fmodret_deny.list of resolve_btfids */
+static __used noinline int bpf_testmod_retval_deny_list(struct retval_obj *obj, int value)
+{
+	if (value)
+		return -EINVAL;
+	return bpf_testmod_retval_deny_callee(obj) ?: bpf_testmod_retval_open(obj);
+}
+
 /* vmlinux has a do_epoll_create() of this type, which returns errors */
 static __used noinline int do_epoll_create(int flags)
 {
-- 
2.55.0

