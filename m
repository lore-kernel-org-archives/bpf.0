Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797504853;
	b=FU8tWDbIwGdTM7DrX1SckoJMf7T55nrVIx7iKNAGP3LcLAEf8OoMTuqD4DoEPnI0yA5D
	 TYhQzhNRe7rR10Ab3+vWQB/YK2doTA03ff5s76FUBZecUsFdq7Le0JbHILiba4SWSgY0G
	 Wmnv8q2N2AbkdufWqXc+JO9fvs9bRF65QvKFzCY0G75OCbe5zQuXCRk1eoEbB0954/pAt
	 xi1pL7MniavAzCn4burXa/7pZBL9X+iPdxuV4h1+9SsNOYNeehqpjdH1TZDJxsURmE3T4
	 sAgVUpgTBXvMRDyhOcHRCQRKH5AdMcA+UhrHVum6r08krzNEQWBvteOiErCLQ1JUjiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797504853;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=g0pwLhLmGD0UTN1Lbi3lmhSYXb2pEdOgWQn1zqs6X4U=;
	b=iF24pinSH8RePQqGgFUyC8mkFp5R8hewoR377hZZ9r0zh6lM5oyb5zZWgHi34IjSYith
	 9IHjotnSo/2NUD66P6X7KPpj9OSrfiWTF27/hBpmPDmbDPMbNE0bLc33wqV44f89QLkgF
	 QGcA6pVR9Y2eJVzHV0t7EEyND1mCMNE3UHq3SI2Sv79yzk751oaTZquOXzAW5+2YmKDBl
	 IlkHpsTdJLlhZhwwegONZvacd5RJbiZ5Ggmoj4Nm4s98iEzhC+q7gGAzrhsMsqJYDwb5w
	 /jMdvm6IAc1rnzMC711wUmktDMM/dqwMD1ybQQ4m1aRV59KsJX8li/hlW6iXW5bHGVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i4wFxOqz;
	arc=none smtp.remote-ip=209.85.222.177
Received: from mail-qk1-f177.google.com (mail-qk1-f177.google.com [209.85.222.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90FFF606A31D
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 10:54:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90FFF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i4wFxOqz
Received: by mail-qk1-f177.google.com with SMTP id af79cd13be357-94c95320a9fso79002385a.3
        for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 02:54:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797504851; x=1798109651; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=g0pwLhLmGD0UTN1Lbi3lmhSYXb2pEdOgWQn1zqs6X4U=;
        b=i4wFxOqzgGltIbqTYEzFcdAUnSAbNSZdGI+jc1hPaAyqfh6S0Vo2etNlbLFBBvhTmm
         nzSbkFUWJygAQ7oPRbOjXlkOgWs03GBJeI1IVZHTB1cfiZDQmeC3fRTuSUVtIMihxfOg
         A+XtVBxtdi8n3deSSNT4EBZMVyriReh2oLAEs/Z/K+ePKKxjESD5M9YyDee3w62cLCH3
         o3jXUMN/9TYfWxuIgAlVd2ELcq6E3Sh2Z5lVUL9mNUABdOCSKiFKZx6rfcFEbY8xcjSf
         XJrZIeCgkkVBPvYdii6E3ndfLmrMrXohOoCjVqKEV2CAwtZ3OZc5LzvErU1hU6CS40W6
         oMdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797504851; x=1798109651;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=g0pwLhLmGD0UTN1Lbi3lmhSYXb2pEdOgWQn1zqs6X4U=;
        b=f/sH1V7jTp0PI2CqGnIYeyQOY8n6KGplLZlofJEF4Bs0pqBSXUdiBEEjGd1uNyxppM
         Rc7KsRlVFEzDaJwJIsRZHh8Rez1tg/4sSJ+BQTrTv5nKhMGED7arUkSfOYzUbItMe1Mh
         B89ZNq6nCxjoR2XypVtkdd+AnH7ZUuT+IF9KWf/zhL0++W7tb8Kcnw0bDi1H37VPSpkn
         7F+h2QaRjad2St5Jf8yjdQM8l9QIv8aMqd7xm5paztk+E1wXG2g+jFPtrpWLKYKnHdv5
         2XduK+zfKmxsx7aT5SC/XlqyRpvViyNpUYLz0J44f15QwjJQWQPwPiHXK8OImtmsrnUj
         NFBA==
X-Gm-Message-State: AB4q+uFzTIacXeRJ2mYuLgC5UPdnDucMeOIs0CraQHegrK06VP5LVC5b
	wwz6hcq1vRMwUjj0rwPfksH8baC96mMpmzdvo/SnACaM7q7jgF1ZrMKA
X-Gm-Gg: AZFdTZdVtoxFFBBGFhDYqF3hWi9hs9SZrFzFNy+IFmZvfz817RXYgd+OmX5r7RLJaxR
	g1KjuQy9oS0kFKX5msGg9OovojSk53n1W32PYGbQ9a+8p1jjrjl46sdDgghvgO+c0zaoLZITpjJ
	BBIYPBBDy8s8lq3LufCzqOTALNNGh3G5nzXlORmr4El2mWMhjK/G6c/Ts011RmoQdPE8HzJECMO
	0IOKaor6alDxzTNZWSal0tuFmFJ3lsFkjVmiqgmTtcM1krongPlRSZbWXPs7s55gt+Bqo27V8LS
	YgXMyrjELxJxx9rFRcu5vflU39M7FkLdjLj+1IdFpxWVHef/I7aeRSJBKHMONeboINr0t5fZ73d
	PeXWHLIXUx1IKBDwAJDFQyP9BilZidEaBhzjWHN0PLzc7oZmzqg18D5xgrrSl5HXcSBx6uT2kEA
	mAr9rudoX13lga5ptPl1XwTPxU1SaMGpv64HhOLm0i0y6kk9PFsAIgLuZgDxfa5OUy0n/S9j12r
	rfbvxmwg/CjVGq9jYYrmWBnQnuLSEYpFkDRTzDA7+o/I0sdfHcmEGraTJykWrrgof914HQHfu0o
	9TV37/JBTUnekTncxvv9g9pTbwin+rNiAl/VVBbKuw==
X-Received: by 2002:a05:620a:29cf:b0:949:7069:3fa6 with SMTP id af79cd13be357-94f1384b239mr221619185a.75.1797504851551;
        Thu, 17 Dec 2026 02:54:11 -0800 (PST)
Received: from localhost ([2a03:2880:30ff:46::])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3f07f3c6sm392061785a.35.2026.12.17.02.54.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:54:11 -0800 (PST)
From: Mykyta Yatsenko <mykyta.yatsenko5@gmail.com>
Date: Thu, 17 Dec 2026 02:54:00 -0800
Subject: [PATCH bpf-next v3 1/3] libbpf: Do not probe features that are
 older than BPF tokens
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-token_narrow-v3-1-1a0032f1df47@meta.com>
References: <20261217-token_narrow-v3-0-1a0032f1df47@meta.com>
In-Reply-To: <20261217-token_narrow-v3-0-1a0032f1df47@meta.com>
To: bpf@vger.kernel.org, ast@kernel.org, andrii@kernel.org, 
 daniel@iogearbox.net, kernel-team@meta.com, eddyz87@gmail.com
Cc: Mykyta Yatsenko <yatsenko@meta.com>
X-Mailer: b4 0.16-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797504847; l=6962;
 i=yatsenko@meta.com; s=20260324; h=from:subject:message-id;
 bh=gnRFzYpZuXl2jlvF0qGTAChEE7207+WYocBCLgHucHk=;
 b=/MXX81tpQmL0EBcWkbbx90sRrrmMxXX/Cwo14zZleV2rUi+aHfzegtQ6rw0bdT03AW8phMHx+
 jKQyeSft+2OC9lU81mYn5bKQ7tgaH3JmmW4XFWzRYoUveKL/+4fBCIf
X-Developer-Key: i=yatsenko@meta.com; a=ed25519;
 pk=1zCUBXUa66KmzfjNsG8YNlMj2ckPdqBPvFq2ww3/YaA=

From: Mykyta Yatsenko <yatsenko@meta.com>

With a BPF token, a feature probe can fail if the token does not allow
the program type or the attach type of the probe program. libbpf then
marks the feature as missing, although the kernel has it.

A kernel with BPF tokens is v6.9 or later. Thus with a token, libbpf
does not probe the features that are older than tokens and whose probe
loads a program. A new column of the feature table marks them. If such
a feature also needs a map, for example global data, libbpf checks that
the token allows the map type.

bpf_prog_load() and bpf_map_create() check program names in the global
feature cache, which does not use the token. A kernel that takes a
token also takes names, so they now send the names with a token.

bump_rlimit_memlock() checks FEAT_MEMCG_ACCOUNT in the same global
cache. A kernel that takes a token has memcg-based accounting, so with
a token, bpf_map_create(), bpf_prog_load() and bpf_btf_load() do not
increase RLIMIT_MEMLOCK.

With a token, a program now always keeps its expected attach type. If
the token does not allow it, the load fails.

Signed-off-by: Mykyta Yatsenko <yatsenko@meta.com>
---
 tools/lib/bpf/bpf.c      | 15 ++++++++++-----
 tools/lib/bpf/features.c | 44 +++++++++++++++++++++++++++++++++++++++++++-
 2 files changed, 53 insertions(+), 6 deletions(-)

diff --git a/tools/lib/bpf/bpf.c b/tools/lib/bpf/bpf.c
index 363e997b327a5..9a5032c5dd748 100644
--- a/tools/lib/bpf/bpf.c
+++ b/tools/lib/bpf/bpf.c
@@ -269,7 +269,8 @@ int bpf_map_create(enum bpf_map_type map_type,
 	union bpf_attr attr;
 	int fd;
 
-	bump_rlimit_memlock();
+	if (!(OPTS_GET(opts, map_flags, 0) & BPF_F_TOKEN_FD))
+		bump_rlimit_memlock();
 
 	memset(&attr, 0, attr_sz);
 
@@ -277,7 +278,8 @@ int bpf_map_create(enum bpf_map_type map_type,
 		return libbpf_err(-EINVAL);
 
 	attr.map_type = map_type;
-	if (map_name && feat_supported(NULL, FEAT_PROG_NAME))
+	if (map_name && ((OPTS_GET(opts, map_flags, 0) & BPF_F_TOKEN_FD) ||
+			 feat_supported(NULL, FEAT_PROG_NAME)))
 		libbpf_strlcpy(attr.map_name, map_name, sizeof(attr.map_name));
 	attr.key_size = key_size;
 	attr.value_size = value_size;
@@ -343,7 +345,8 @@ int bpf_prog_load(enum bpf_prog_type prog_type,
 	union bpf_attr attr;
 	char *log_buf;
 
-	bump_rlimit_memlock();
+	if (!(OPTS_GET(opts, prog_flags, 0) & BPF_F_TOKEN_FD))
+		bump_rlimit_memlock();
 
 	if (!OPTS_VALID(opts, bpf_prog_load_opts))
 		return libbpf_err(-EINVAL);
@@ -365,7 +368,8 @@ int bpf_prog_load(enum bpf_prog_type prog_type,
 	attr.kern_version = OPTS_GET(opts, kern_version, 0);
 	attr.prog_token_fd = OPTS_GET(opts, token_fd, 0);
 
-	if (prog_name && feat_supported(NULL, FEAT_PROG_NAME))
+	if (prog_name && ((attr.prog_flags & BPF_F_TOKEN_FD) ||
+			  feat_supported(NULL, FEAT_PROG_NAME)))
 		libbpf_strlcpy(attr.prog_name, prog_name, sizeof(attr.prog_name));
 	attr.license = ptr_to_u64(license);
 
@@ -1410,7 +1414,8 @@ int bpf_btf_load(const void *btf_data, size_t btf_size, struct bpf_btf_load_opts
 	__u32 log_level;
 	int fd;
 
-	bump_rlimit_memlock();
+	if (!(OPTS_GET(opts, btf_flags, 0) & BPF_F_TOKEN_FD))
+		bump_rlimit_memlock();
 
 	memset(&attr, 0, attr_sz);
 
diff --git a/tools/lib/bpf/features.c b/tools/lib/bpf/features.c
index adb5d2e7fdfa2..0367fe520a74a 100644
--- a/tools/lib/bpf/features.c
+++ b/tools/lib/bpf/features.c
@@ -735,12 +735,18 @@ static struct kern_feature_cache feature_cache;
 static struct kern_feature_desc {
 	const char *desc;
 	feature_probe_fn probe;
+	/* Older than BPF tokens (v6.9): a kernel with a token has the feature */
+	bool pre_token;
+	/* With a token, a pre_token feature also needs a map of this type */
+	enum bpf_map_type map_type;
 } feature_probes[__FEAT_CNT] = {
 	[FEAT_PROG_NAME] = {
 		"BPF program name", probe_kern_prog_name,
+		.pre_token = true,
 	},
 	[FEAT_GLOBAL_DATA] = {
 		"global variables", probe_kern_global_data,
+		.pre_token = true, .map_type = BPF_MAP_TYPE_ARRAY,
 	},
 	[FEAT_BTF] = {
 		"minimal BTF", probe_kern_btf,
@@ -760,12 +766,15 @@ static struct kern_feature_desc {
 	[FEAT_EXP_ATTACH_TYPE] = {
 		"BPF_PROG_LOAD expected_attach_type attribute",
 		probe_kern_exp_attach_type,
+		.pre_token = true,
 	},
 	[FEAT_PROBE_READ_KERN] = {
 		"bpf_probe_read_kernel() helper", probe_kern_probe_read_kernel,
+		.pre_token = true,
 	},
 	[FEAT_PROG_BIND_MAP] = {
 		"BPF_PROG_BIND_MAP support", probe_prog_bind_map,
+		.pre_token = true, .map_type = BPF_MAP_TYPE_ARRAY,
 	},
 	[FEAT_MODULE_BTF] = {
 		"module BTF support", probe_module_btf,
@@ -775,6 +784,7 @@ static struct kern_feature_desc {
 	},
 	[FEAT_PERF_LINK] = {
 		"BPF perf link support", probe_perf_link,
+		.pre_token = true,
 	},
 	[FEAT_BTF_DECL_TAG] = {
 		"BTF_KIND_DECL_TAG support", probe_kern_btf_decl_tag,
@@ -784,9 +794,11 @@ static struct kern_feature_desc {
 	},
 	[FEAT_MEMCG_ACCOUNT] = {
 		"memcg-based memory accounting", probe_memcg_account,
+		.pre_token = true,
 	},
 	[FEAT_BPF_COOKIE] = {
 		"BPF cookie support", probe_kern_bpf_cookie,
+		.pre_token = true,
 	},
 	[FEAT_BTF_ENUM64] = {
 		"BTF_KIND_ENUM64 support", probe_kern_btf_enum64,
@@ -799,6 +811,7 @@ static struct kern_feature_desc {
 	},
 	[FEAT_ARG_CTX_TAG] = {
 		"kernel-side __arg_ctx tag", probe_kern_arg_ctx_tag,
+		.pre_token = true,
 	},
 	[FEAT_BTF_QMARK_DATASEC] = {
 		"BTF DATASEC names starting from '?'", probe_kern_btf_qmark_datasec,
@@ -826,6 +839,32 @@ static struct kern_feature_desc {
 	},
 };
 
+/* Check that the BPF token allows a map type */
+static int probe_token_map(enum bpf_map_type map_type, int token_fd)
+{
+	LIBBPF_OPTS(bpf_map_create_opts, opts,
+		.token_fd = token_fd,
+		.map_flags = BPF_F_TOKEN_FD,
+	);
+	int fd;
+
+	fd = bpf_map_create(map_type, "libbpf_token", sizeof(int), sizeof(int), 1, &opts);
+	if (fd < 0)
+		return fd == -EPERM ? 0 : fd;
+	close(fd);
+	return 1;
+}
+
+/* A token can deny a probe program, so do not probe features older than tokens */
+static int feat_probe_token(enum kern_feature_id feat_id, int token_fd)
+{
+	const struct kern_feature_desc *feat = &feature_probes[feat_id];
+
+	if (feat->pre_token)
+		return feat->map_type ? probe_token_map(feat->map_type, token_fd) : 1;
+	return feat->probe(token_fd);
+}
+
 bool feat_supported(struct kern_feature_cache *cache, enum kern_feature_id feat_id)
 {
 	struct kern_feature_desc *feat = &feature_probes[feat_id];
@@ -836,7 +875,10 @@ bool feat_supported(struct kern_feature_cache *cache, enum kern_feature_id feat_
 		cache = &feature_cache;
 
 	if (READ_ONCE(cache->res[feat_id]) == FEAT_UNKNOWN) {
-		ret = feat->probe(cache->token_fd);
+		if (cache->token_fd)
+			ret = feat_probe_token(feat_id, cache->token_fd);
+		else
+			ret = feat->probe(0);
 		if (ret > 0) {
 			WRITE_ONCE(cache->res[feat_id], FEAT_SUPPORTED);
 		} else if (ret == 0) {

-- 
2.53.1-Meta

