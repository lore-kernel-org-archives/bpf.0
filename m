Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797201208;
	b=wQ5qWoHMUtGT9moAnM5/n7kW587pNmmHleISfQ/98jaoRA1BquQUdadH5BIVlhBykMwz
	 eVbqDfTtDP8yGxeb5h0yC3qIKwzcDiAMjeEWoX1EYptFUG6NOs5gjNSCCj4rfu5TOPN4o
	 FX6Dx5wwzedJMUF23G3PG/Lo56la83tgjnUTkGVhsFLVPyWtA273Y3SytOXhEwuLfVFjO
	 lEc1o9zkJUVm63QLI4Vz+mmQ7U9xpfNCR+Rnmm/QSImCF8fkHn3HaqIQFn1pn80zsN283
	 Z2liHYYw9+a/RKcFVEP+SYDJEshVOJ1QCiJZRmPSvaK5XbUJJyfFDrctlF+hv3KvhQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797201208;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=PQ+fAv1AlwUZkM4bfQ0BHBbn5ykVvm7hez91UImQQcQ=;
	b=VJ0l/kLxLhLbokfxOOPpUYK969b5SLhfPl2Q6pYv6qc6Bw/FDI6CDRPFX/cxfiZxm83g
	 r7YYaZMOxBvNyDadmTGC6sw+tQbLwGke4P58Oeu7ELSu45YBjyNwoSvZpfD5g2Nqx+MXn
	 WB7mn3rdXUsIXGCOPbRdGOYL2w38Y3+CaTjbKSqrF/lmEYezBRvKteZ/nzJdtG7iavuBr
	 wP3Zpg3/oHLSS4mTpvGo5cjuo9b18jwZ6GpoxCrlyJ1llaST29tiWWNaTy2fnL/7aBon/
	 9Y3kmcI2w8xBcTEOJp/U3NZuygxkSLd9S+Os3aPf3CtEbvJUaFdTPXHBgK4KmnfLpTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RYLDas9T;
	arc=none smtp.remote-ip=209.85.215.176
Received: from mail-pg1-f176.google.com (mail-pg1-f176.google.com [209.85.215.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0787606A32E
	for <bpf@vger.kernel.org>; Sun, 13 Dec 2026 22:33:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0787606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RYLDas9T
Received: by mail-pg1-f176.google.com with SMTP id 41be03b00d2f7-cd60c5da24cso1743520a12.0
        for <bpf@vger.kernel.org>; Sun, 13 Dec 2026 14:33:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797201207; x=1797806007; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PQ+fAv1AlwUZkM4bfQ0BHBbn5ykVvm7hez91UImQQcQ=;
        b=RYLDas9TKyTqB0s/lDQv6n6lgO5RddbcLjelqXYKxFoLHFCHKYAuIkFSuaZzlL4xAE
         ngev+jZLfQt0IR0QUWTxuR1SpuvRB4gMsUBV4KQ6HLYMuucUubSYyfIFhZfJP5QizJHk
         YhWDD5eOEGZRnkQefb3Liej12616VDDK2rM8fNKxCEWvfxSUOSWXUZfxGXBubyq+ip6w
         A06ZFXnpzdMvT9PW0LSR9KQ59h180OmaIhraIjt/GromwUTbORswrgp5Fv3Hocs1ZaMM
         myKCs84RL+GFs/rB+w25Vp2vG3xNQIpNKKp/Gk9/a1M+v6boLk5tFt30K3YZkMJoLvs7
         fxQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797201207; x=1797806007;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PQ+fAv1AlwUZkM4bfQ0BHBbn5ykVvm7hez91UImQQcQ=;
        b=c1KGiXFWIAKVgk0QQ0lT8zOgEaujsmqV+4CzbB8E+6UEzu9Ulrnp9LNNr4CF80Ax06
         BZLFXrB+xg/3TryAMkNr5a0tWzaQ5Kx7ree29dWNycj3NgM48eVTuco6c3vBlRnYACfn
         o1/yCFwKUtbRLwPVIVxi9JFZw3+orcqFp60ex+CLl/CrIzMbvmt0GWNTIk9shi0A51bh
         ByJi7NHClBKwIoEPSJH4ej3fNJlhidrZ4NE0IYywKdjTgWqAl481oz0ZixX9FuLnnYej
         vNxIoIlMr58xmxWkw7Gz3abMHt94W86uls7VxYp9xBvVNsdKIGspB1acjztKn8L6W7Mu
         30bg==
X-Gm-Message-State: APuU4Z/w2ZFJt2shozeGAyioO+8aD+pQSSZR0k+GQPVakbQ18yd9mqrT
	DzQTTPPIE8nM+RfSP8PVGDxTbzv8gDq6UrJz+JF5z0HlcPaWqrdhYMT+gPE0wg==
X-Gm-Gg: AZFdTZcIKwOo8w1rNSYPogKLdg6DRd+xDXJhIWKi4V6Diff2J5EQI+cSHki9qA8fm6f
	0EyCLf6ka7g26Tc3bzWOKxpXNF6exCzqVAugJTVe5ejvi5PMILFlQIPGltbr56T2L/ViWDtQqoC
	JQQ8F9iSuihIbVGLUKmmyn0zSOjqDdQAiNXYfCLCwyFWOVi0k3n2W6DSsX7Br5E3pDLSSfvKq49
	dgGRMFE56SK868n0RvvbUBdZFHEw8hKR2XnRB2Hly8t6d9nDQ/zplMPqgZj1OY5MAOyrdrjpSEi
	an8FAHXyUZ6/AO2Y8/fDReqIZyarVeQJ0cP8BLZhlr5qSgQRRbYYqlxXzs9c+L/MID0d1Minjg1
	2cHP0cfj826aJFQ1tUDYziz5b6mfzt8LA28QYCtCfMd4ZthrcKh4ujN0NNEeNmv0mR7oS6+qEIf
	NcGjBcQdi75eAhQCTsFcK2/VJrKYl+sVPbchSOkHTog7BnSm403b+jky+VePrZH14sSX1Y8hoCF
	hcBVBUfZYNPCoo0meNqyrMI2gUSmfcyhBFahsXHjjXVuttGuFjzgd1gU593L9CWjF8F4zcNz8fu
	XqNvqsMz6XdhN1UbfbGD3nGFEaMsOSYEoP5xM/q/4ElBLpuSXtzI4/pgJoy8AjQOmaoM2YDtUmY
	edzkr22A2NtAoNdHazqNo3ac8L2f4hqtuZGOS6ew/PGk24N9iSabDcKH8rOQLeZ6Yi8l5HO5DA/
	s=
X-Received: by 2002:a05:6a21:9196:b0:3e2:21c0:3dfa with SMTP id adf61e73a8af0-4234221988cmr3882613637.66.1797201206824;
        Sun, 13 Dec 2026 14:33:26 -0800 (PST)
Received: from coder-ast-ast-dev-ml-0.tail2dda0.ts.net ([153.61.198.242])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1bbbf4c06sm1583710a12.27.2026.12.13.14.33.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 14:33:26 -0800 (PST)
From: Alexei Starovoitov <alexei.starovoitov@gmail.com>
To: bpf@vger.kernel.org
Cc: daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	a.s.protopopov@gmail.com
Subject: [PATCH bpf-next 19/22] selftests/bpf: Test the heuristics for fmod_ret tags
Date: Sun, 13 Dec 2026 22:31:23 +0000
Message-ID: <20261213223126.3689016-20-alexei.starovoitov@gmail.com>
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

Add test functions for these rules:

 - The function has a teardown name.
 - The function returns an unsigned type.
 - A failure gets to a WARN() after more branches.
 - The function has a generic errno.

Also add similar functions that must keep their tags.

Signed-off-by: Alexei Starovoitov <ast@kernel.org>
---
 .../selftests/bpf/prog_tests/fmodret_retval.c | 12 +++
 .../bpf/test_kmods/bpf_testmod_retval.c       | 84 ++++++++++++++++++-
 2 files changed, 95 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/bpf/prog_tests/fmodret_retval.c b/tools/testing/selftests/bpf/prog_tests/fmodret_retval.c
index 1ce6887f182f..19712456bcc8 100644
--- a/tools/testing/selftests/bpf/prog_tests/fmodret_retval.c
+++ b/tools/testing/selftests/bpf/prog_tests/fmodret_retval.c
@@ -15,9 +15,12 @@ static const struct {
 	{ "bpf_testmod_retval_long",		"-22,-14" },
 	{ "bpf_testmod_retval_ssize_t",		"-14,-12" },
 	{ "bpf_testmod_retval_size_t",		"" },
+	{ "bpf_testmod_retval_unsigned",	"" },
+	{ "bpf_testmod_retval_syscall_ulong",	"-22,-12" },
 	{ "bpf_testmod_retval_zero_extended",	"" },
 	{ "bpf_testmod_retval_minus_one",	"" },
 	{ "bpf_testmod_retval_eperm",		"-2,-1" },
+	{ "bpf_testmod_retval_generic",		"-12,-1" },
 	{ "bpf_testmod_retval_denied",		"-28" },
 	{ "bpf_testmod_retval_eintr_eexist",	"-28" },
 	{ "bpf_testmod_retval_backlog",		"-28" },
@@ -38,6 +41,15 @@ static const struct {
 	{ "bpf_testmod_retval_open",		"-34,-2" },
 	{ "bpf_testmod_retval_embedded",	"" },
 	{ "bpf_testmod_retval_stop",		"" },
+	{ "bpf_testmod_retval_free",		"" },
+	{ "bpf_testmod_retval_freeze",		"-34,-2" },
+	{ "bpf_testmod_retval_delete",		"-34,-2" },
+	{ "bpf_testmod_retval_caller_name",	"" },
+	{ "bpf_testmod_retval_wrapper_name",	"" },
+	{ "bpf_testmod_retval_wrapper_u32",	"" },
+	{ "bpf_testmod_retval_user_visible",	"-34,-2" },
+	{ "bpf_testmod_retval_cond_warn",	"" },
+	{ "bpf_testmod_retval_release",		"" },
 	{ "bpf_testmod_retval_err_ptr",		"-22,-14" },
 	{ "bpf_testmod_retval_no_branch",	"-14" },
 	{ "bpf_testmod_retval_pointer",		"-22" },
diff --git a/tools/testing/selftests/bpf/test_kmods/bpf_testmod_retval.c b/tools/testing/selftests/bpf/test_kmods/bpf_testmod_retval.c
index bf162c6b7021..8ebefe7f6781 100644
--- a/tools/testing/selftests/bpf/test_kmods/bpf_testmod_retval.c
+++ b/tools/testing/selftests/bpf/test_kmods/bpf_testmod_retval.c
@@ -33,6 +33,24 @@ static __used noinline size_t bpf_testmod_retval_size_t(struct file *file, int v
 	return value ? -EFAULT : -ERANGE;
 }
 
+/* Nor has another unsigned type, unless it goes to user space as that of mmap() does */
+static __used noinline u32 bpf_testmod_retval_unsigned(int value)
+{
+	if (value < 0)
+		return -EACCES;
+	return value > 8 ? -EFAULT : value;
+}
+
+static __used noinline unsigned long bpf_testmod_retval_syscall_ulong(int value)
+{
+	return value ? -EINVAL : -ENOMEM;
+}
+
+static __used noinline long __bpf_testmod_sys_retval(int value)
+{
+	return bpf_testmod_retval_syscall_ulong(value);
+}
+
 /* 0xffffffea is not an error in 64 bits */
 static __used noinline s64 bpf_testmod_retval_zero_extended(int value)
 {
@@ -52,6 +70,14 @@ static __used noinline int bpf_testmod_retval_eperm(int value)
 	return value > 8 ? -ENOENT : value;
 }
 
+/* Next to a generic errno only -EPERM is left of the others */
+static __used noinline int bpf_testmod_retval_generic(int a, int b)
+{
+	if (a > 8)
+		return -EPERM;
+	return b ? -EOPNOTSUPP : -ENOMEM;
+}
+
 /* Errors which tell the caller that something goes on are not listed */
 static __used noinline int bpf_testmod_retval_denied(int a, int b, int c, int d)
 {
@@ -175,6 +201,14 @@ RETVAL_CALLEE(deny_callee)
 RETVAL_CALLEE(open)
 RETVAL_CALLEE(embedded)
 RETVAL_CALLEE(stop)
+RETVAL_CALLEE(free)
+RETVAL_CALLEE(freeze)
+RETVAL_CALLEE(delete)
+RETVAL_CALLEE(caller_name)
+RETVAL_CALLEE(wrapper_name)
+RETVAL_CALLEE(wrapper_u32)
+RETVAL_CALLEE(user_visible)
+RETVAL_CALLEE(cond_warn)
 
 static __used const struct retval_ops bpf_testmod_retval_ops = {
 	.open = bpf_testmod_retval_open,
@@ -231,7 +265,55 @@ void bpf_testmod_retval_dev_caller(struct retval_dev *dev, struct retval_obj *ob
 /* It takes a request of user space */
 static __used noinline int bpf_testmod_retval_handler(struct file *file, struct retval_obj *obj)
 {
-	return bpf_testmod_retval_warn_on(obj);
+	WRITE_ONCE(obj->value, bpf_testmod_retval_free(obj));
+	return bpf_testmod_retval_warn_on(obj) ?: bpf_testmod_retval_delete(obj) ?:
+	       bpf_testmod_retval_user_visible(obj);
+}
+
+/* It goes on after an error. That does not count for one which the handler returns */
+static __used noinline void bpf_testmod_retval_cleanup(struct retval_obj *obj)
+{
+	WRITE_ONCE(obj->value, bpf_testmod_retval_caller_name(obj));
+	WRITE_ONCE(obj->value, bpf_testmod_retval_user_visible(obj));
+}
+
+/* The name or the type of a wrapper counts for its callees, with the same exception */
+static __used noinline int bpf_testmod_retval_unregister(struct retval_obj *obj)
+{
+	return bpf_testmod_retval_wrapper_name(obj) ?: bpf_testmod_retval_user_visible(obj);
+}
+
+static __used noinline u32 bpf_testmod_retval_get_u32(struct retval_obj *obj)
+{
+	return bpf_testmod_retval_wrapper_u32(obj);
+}
+
+/* Its caller, __fput(), is not in the module */
+static noinline int bpf_testmod_retval_release(struct inode *inode, struct file *file)
+{
+	return file->private_data ? 0 : -ENODEV;
+}
+
+static __used const struct file_operations bpf_testmod_retval_fops = {
+	.release = bpf_testmod_retval_release,
+};
+
+/* Only an error gets to the WARN() */
+static __used noinline void bpf_testmod_retval_warn_on_error(struct retval_obj *obj)
+{
+	int err = bpf_testmod_retval_cond_warn(obj);
+
+	WARN_ON(err && READ_ONCE(obj->value));
+	WRITE_ONCE(obj->value, err);
+}
+
+/* A success gets to it too */
+static __used noinline void bpf_testmod_retval_warn_unrelated(struct retval_obj *obj)
+{
+	int err = bpf_testmod_retval_freeze(obj);
+
+	WARN_ON(READ_ONCE(obj->value));
+	WRITE_ONCE(obj->value, err);
 }
 
 /* PTR_ERR() of the ERR_PTR() of an inlined helper */
-- 
2.55.0

