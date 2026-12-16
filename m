Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797423698;
	b=yLoQltU2XG5AyBgVHkb2aD/fyeKZwBjLOTAWmamJOnUUuRz9R1lsP6BoQSle35ASdoXe
	 x/a6hDI43sZiWgcalGZZgEC0ZokDHEW8tHFtixeib+WUXg9qTZtI7f40f6qx5BnUDvpkE
	 d6p6Qn3AfG12mwBW6F9MObYo3fwcKyUdAszjKc2QX1C6RtVBa9jk4VarNtc5xu5Syqt7l
	 XeqL0WzTy86q6UNspp4RaB6xOloe5t0+is5Ejf9AmLeZWZAQR+09v9pZWamvvzciBZjNw
	 SjP/DScpwHfh+5c23LjoL+vSH92k1fsiHVoMr308X+7v1/DIXBLrhvbSMYtGE4BegDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797423698;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=AqThY/5VMF5YGVe+1qx7OPmfYq7d7pRIvJnweWiFYhI=;
	b=PHW/rz/pJD4HmuCwHksN+DiDH9y2x7STFRTmwmbOoB7/mK0uEKzz76Apf3MSMxUoIjZ1
	 BBTGZmlJSkuy+wqFJzY8mChMBUuUW5Br5+LFbGEIs8CCmMmlAzO13OSijOfvaLmKn3CJr
	 YTiunoNN9glZ+t20u42enwWJDVsDnnhbUkAwoadgjgW/KNMM2NIUIFYbl5DLaVRguG3e6
	 YdMCjqFcHmW//OUSmo8vkK6RebKhYaNxfIKXWAIgeBr3NwAZfPgdQAfHmB6uuexWUSSlg
	 kzmg/apXF8giRv/RSh40190CoRmdw5troyXKPFf6fZVABMFlF+9KXFXWzOi1/bRSJSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qaqhzIQ9;
	arc=none smtp.remote-ip=209.85.222.170
Received: from mail-qk1-f170.google.com (mail-qk1-f170.google.com [209.85.222.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8374E606A320
	for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 12:21:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8374E606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qaqhzIQ9
Received: by mail-qk1-f170.google.com with SMTP id af79cd13be357-94caa6bc4d1so255848485a.1
        for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 04:21:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797423697; x=1798028497; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AqThY/5VMF5YGVe+1qx7OPmfYq7d7pRIvJnweWiFYhI=;
        b=qaqhzIQ9O86uF+2hU8tIT9ezNZitTSFfn29W9vxyOb4czeZC0A8v+6qEVkAZ75VMVX
         Poddig9u9Z718km7GjtZpnypRi8D6aj6HflS9A6bVtzF+7v4W/5Wl2iIfzOdFioBEbns
         Ix1sQdk83i6ebk3hJda4Zja6sGI+NE4o8ITbZJgxF8E8AYiFc3Ruc80HlEdlBm0JSbrz
         hZge8MLCVPmjSfq485lmtlNp1DGRJvfSBSavXzsZSMP1qBe4igPFNqIQCdoeEIwUjRTH
         7u6QO6FVmWjsfO5oC2yxX1EOhlf1X9afpr8y2tGGaeR5pbUWHal3GBOpmscQ/C8zVtin
         mf+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797423697; x=1798028497;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AqThY/5VMF5YGVe+1qx7OPmfYq7d7pRIvJnweWiFYhI=;
        b=eQ87A9uogpdP3MqNR1baUackZWNTpNAxo3j0Dg+SprGfSJYLG53m7Q/KEVhXN4Vvp0
         L9kcjfTYOOfG/07A6frtiD2hEfQPC5DaoK7zPjOxXTMZt6XLbDlBBCYvhybTW76znM6o
         hKqo0eHXhjKZ+0AoAFNOg25KPUC4MxIzlnGXLjGFRXA365044NZtgXNHUdgh0938xEa8
         LpqafUcM+L9lLx3FvYhYXgwloUJIQyTzTHkBnSGXuc+O0PHDwEyfttTMY5/v9x9D5OE7
         xJ+hmZct/FyhPMgLOJ5vA3zlL6zfBLjCNr3hiDCf9DBLP1MkSrftdWnj8KUGUrhMw6IC
         wWcw==
X-Gm-Message-State: AB4q+uGhUK5eUDDTjeXYEXH/BQMZeCv6VcJ7JtA8C+UpmU1tWCXr0Y9D
	y1EFqkD2kY+U0qsqWsWp/wqBUfPvlaczqpGcncfaG7FrTZ0pEAUjxBwMknwV6UP+CRA=
X-Gm-Gg: AZFdTZdb4lVe97nujCWtx97SCTF15n4amI5wN8OVuw90/Rzwdp9iBbyNGm9MteG7P6x
	bWIqN+mRbZ/TN+kyAjJ69iNnf281+Ud11+KtLAOyJ2qBI+x11DSmdwCHd8tvkvjtIVZBxTqUUbu
	2GPT0dNlROaldfxubmKyJPpQgf/b3tohx5soyftTQd3QplUoJtHR361MmPGzIn9s8e7ZPBK03lp
	YKX7IRPpdYG2+WMhgjstBPleG3/TJPb3/G1t4qC2cHUa478Kaxqg8ZeCoCgsfBRC5g8K51Lrd1l
	qmDyCVyrCxAKyZleRmVgqXm5lVCSCVrSxryTIP3/EGyHf0y0W+Ut6Y2sGrcxp3dNmg/AGzbZ0FI
	oL7Lfj1QK+3hoBM3buc9rzJlcZHlRBXyF2K7HMLBtwVkvfy3WDmvQRdNk5ziG40ifN/DN70YDOn
	WsCtLhzfnZDyP6mlpW5nYlLHmJdRCm9x51IMH1GN7QWUOVN1AU69cmbpADP9DKJVG2XQ699FAuf
	C/jMbZlbZWMPQry4XA5Y1/wkZIfo7Np/7OECpKHdcrucdFPC3Ro0BWdPR5VDSCcVaekXdbArkAG
	g1vLgVS2LjyyaYgTKuvFPxRQMcZczquMGeqNtw9I
X-Received: by 2002:a05:620a:4550:b0:939:f49c:1b30 with SMTP id af79cd13be357-94d7fc5ec95mr306877185a.13.1797423697322;
        Wed, 16 Dec 2026 04:21:37 -0800 (PST)
Received: from localhost ([2a03:2880:30ff:5::])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3df7249asm169895985a.11.2026.12.16.04.21.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 04:21:37 -0800 (PST)
From: Mykyta Yatsenko <mykyta.yatsenko5@gmail.com>
Date: Wed, 16 Dec 2026 04:21:27 -0800
Subject: [PATCH bpf-next v2 3/4] libbpf: Check enum bpf_features when a
 feature probe fails with -EPERM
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
Message-Id: <20261216-token_narrow-v2-3-fdee7a31c2ae@meta.com>
References: <20261216-token_narrow-v2-0-fdee7a31c2ae@meta.com>
In-Reply-To: <20261216-token_narrow-v2-0-fdee7a31c2ae@meta.com>
To: bpf@vger.kernel.org, ast@kernel.org, andrii@kernel.org, 
 daniel@iogearbox.net, kernel-team@meta.com, eddyz87@gmail.com
Cc: Mykyta Yatsenko <yatsenko@meta.com>
X-Mailer: b4 0.16-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797423688; l=7879;
 i=yatsenko@meta.com; s=20260324; h=from:subject:message-id;
 bh=+Klp7x//km5opnHw5bR3kU0fAkBoBdVOgo58lgo+0BQ=;
 b=/akcf9l8apYNvWwRKCF93cOgF5gMG7v60NfV7pusQ08KlP4hXiKNIzVNkGRRMIMpQcR7n9Af+
 GdoiOsMb+EpDitH6zCRGiNyROcJyAdytmGc8GhHX0zJJApAOBnAvMVH
X-Developer-Key: i=yatsenko@meta.com; a=ed25519;
 pk=1zCUBXUa66KmzfjNsG8YNlMj2ckPdqBPvFq2ww3/YaA=

From: Mykyta Yatsenko <yatsenko@meta.com>

Per-CPU data and the fd_array and arena features are newer than BPF
tokens, so libbpf still probes them. If the token does not allow the
program type of a probe program, the load fails with -EPERM. Then look
for the feature in enum bpf_features of the kernel BTF. The per-CPU
data probe still creates its PERCPU_ARRAY map first, so a token that
does not allow this map type makes the feature missing. A new column of
the feature table gives the name in the enum.

libbpf reads the kernel BTF only once in a process, except after a
temporary error.

Signed-off-by: Mykyta Yatsenko <yatsenko@meta.com>
---
 tools/lib/bpf/features.c | 103 ++++++++++++++++++++++++++++++++++++++++++-----
 1 file changed, 93 insertions(+), 10 deletions(-)

diff --git a/tools/lib/bpf/features.c b/tools/lib/bpf/features.c
index 658676dd75b0f..9249817cb75f5 100644
--- a/tools/lib/bpf/features.c
+++ b/tools/lib/bpf/features.c
@@ -103,15 +103,18 @@ static int probe_kern_fd_array_cnt(int token_fd)
 			     &map_opts);
 	if (map < 0) {
 		ret = -errno;
-		pr_warn("Error in %s(): %s. Couldn't create simple array map.\n",
-			__func__, errstr(ret));
+		/* a BPF token can deny the map type, see feat_probe_token() */
+		if (ret != -EPERM)
+			pr_warn("Error in %s(): %s. Couldn't create simple array map.\n",
+				__func__, errstr(ret));
 		return ret;
 	}
 
 	prog_opts.fd_array = &map;
 	ret = bpf_prog_load(BPF_PROG_TYPE_SOCKET_FILTER, NULL, "GPL", insns, insn_cnt, &prog_opts);
 	close(map);
-	return probe_fd(ret);
+	/* a BPF token can deny the program type, see feat_probe_token() */
+	return ret == -EPERM ? ret : probe_fd(ret);
 }
 
 /*
@@ -145,12 +148,13 @@ static int probe_kern_excl_map_fd_array_cnt(int token_fd)
 	map = bpf_map_create(BPF_MAP_TYPE_ARRAY, "libbpf_det_excl", sizeof(int), sizeof(int), 1,
 			     &map_opts);
 	if (map < 0)
-		return 0;
+		return map == -EPERM ? map : 0;
 
 	prog_opts.fd_array = &map;
 	ret = bpf_prog_load(BPF_PROG_TYPE_SOCKET_FILTER, NULL, "GPL", insns, insn_cnt, &prog_opts);
 	close(map);
-	return probe_fd(ret);
+	/* a BPF token can deny the program type, see feat_probe_token() */
+	return ret == -EPERM ? ret : probe_fd(ret);
 }
 
 static int probe_kern_btf(int token_fd)
@@ -606,8 +610,10 @@ static int probe_ldimm64_full_range_off(int token_fd)
 	map_fd = bpf_map_create(BPF_MAP_TYPE_ARRAY, "arr", sizeof(int), 1, 1, &map_opts);
 	if (map_fd < 0) {
 		ret = -errno;
-		pr_warn("Error in %s(): %s. Couldn't create simple array map.\n",
-			__func__, errstr(ret));
+		/* a BPF token can deny the map type, see feat_probe_token() */
+		if (ret != -EPERM)
+			pr_warn("Error in %s(): %s. Couldn't create simple array map.\n",
+				__func__, errstr(ret));
 		return ret;
 	}
 	insns[0].imm = map_fd;
@@ -623,6 +629,9 @@ static int probe_ldimm64_full_range_off(int token_fd)
 		close(prog_fd);
 		return -EINVAL;
 	}
+	/* a BPF token can deny the program type, see feat_probe_token() */
+	if (ret == -EPERM)
+		return ret;
 
 	/*
 	 * Feature is allowed if we're not failing with the error message
@@ -716,6 +725,9 @@ static int probe_kern_percpu_data(int token_fd)
 	map = bpf_map_create(BPF_MAP_TYPE_PERCPU_ARRAY, "libbpf_percpu", sizeof(int), 8, 1,
 			     &map_opts);
 	if (map < 0) {
+		/* a BPF token can deny the map type, then .percpu cannot be created */
+		if (map == -EPERM)
+			return 0;
 		pr_warn("Error in %s(): %s. Couldn't create simple percpu_array map.\n",
 			__func__, errstr(map));
 		return map;
@@ -725,7 +737,8 @@ static int probe_kern_percpu_data(int token_fd)
 
 	ret = bpf_prog_load(BPF_PROG_TYPE_SOCKET_FILTER, NULL, "GPL", insns, insn_cnt, &prog_opts);
 	close(map);
-	return probe_fd(ret);
+	/* a BPF token can deny the program type, see feat_probe_token() */
+	return ret == -EPERM ? ret : probe_fd(ret);
 }
 
 typedef int (*feature_probe_fn)(int /* token_fd */);
@@ -739,6 +752,8 @@ static struct kern_feature_desc {
 	bool pre_token;
 	/* With a token, a pre_token feature also needs a map of this type */
 	enum bpf_map_type map_type;
+	/* The name of the feature in enum bpf_features of the kernel BTF */
+	const char *kern_enum;
 } feature_probes[__FEAT_CNT] = {
 	[FEAT_PROG_NAME] = {
 		"BPF program name", probe_kern_prog_name,
@@ -817,6 +832,7 @@ static struct kern_feature_desc {
 	},
 	[FEAT_LDIMM64_FULL_RANGE_OFF] = {
 		"full range LDIMM64 support", probe_ldimm64_full_range_off,
+		.kern_enum = "BPF_FEAT_LDIMM64_FULL_RANGE_OFF",
 	},
 	[FEAT_UPROBE_SYSCALL] = {
 		"kernel supports uprobe syscall", probe_uprobe_syscall,
@@ -829,15 +845,74 @@ static struct kern_feature_desc {
 	},
 	[FEAT_PERCPU_DATA] = {
 		"kernel supports percpu data", probe_kern_percpu_data,
+		.kern_enum = "BPF_FEAT_PERCPU_DATA",
 	},
 	[FEAT_FD_ARRAY_CNT] = {
 		"continuous fd_array (fd_array_cnt)", probe_kern_fd_array_cnt,
+		.kern_enum = "BPF_FEAT_FD_ARRAY_CNT",
 	},
 	[FEAT_EXCL_MAP_FD_ARRAY_CNT] = {
 		"exclusive map bound through fd_array_cnt", probe_kern_excl_map_fd_array_cnt,
+		.kern_enum = "BPF_FEAT_EXCL_MAP_FD_ARRAY_CNT",
 	},
 };
 
+/* Check if the enum or enum64 type @t has a value with @name */
+static bool btf_enum_has(const struct btf *btf, const struct btf_type *t, const char *name)
+{
+	__u32 name_off;
+	int i;
+
+	if (!t || !name)
+		return false;
+	for (i = 0; i < btf_vlen(t); i++) {
+		name_off = btf_is_enum(t) ? btf_enum(t)[i].name_off : btf_enum64(t)[i].name_off;
+		if (strcmp(btf__name_by_offset(btf, name_off), name) == 0)
+			return true;
+	}
+	return false;
+}
+
+/* Find enum bpf_features in the kernel BTF */
+static const struct btf_type *btf_find_feat_enum(const struct btf *btf)
+{
+	int id;
+
+	if (!btf)
+		return NULL;
+	id = btf__find_by_name_kind(btf, "bpf_features", BTF_KIND_ENUM);
+	if (id < 0)
+		id = btf__find_by_name_kind(btf, "bpf_features", BTF_KIND_ENUM64);
+	if (id < 0)
+		return NULL;
+	return btf__type_by_id(btf, id);
+}
+
+/* Check if the kernel lists a feature in enum bpf_features of its BTF */
+static bool feat_in_kern_enum(enum kern_feature_id feat_id)
+{
+	static enum kern_feature_result res[__FEAT_CNT];
+	const struct btf_type *t;
+	struct btf *btf;
+	bool found;
+	int i;
+
+	if (READ_ONCE(res[feat_id]) != FEAT_UNKNOWN)
+		return READ_ONCE(res[feat_id]) == FEAT_SUPPORTED;
+
+	btf = btf__load_vmlinux_btf();
+	/* after a temporary error, read the kernel BTF again on the next call */
+	if (!btf && (errno == ENOMEM || errno == EMFILE || errno == ENFILE))
+		return false;
+	t = btf_find_feat_enum(btf);
+	for (i = 0; i < __FEAT_CNT; i++) {
+		found = btf_enum_has(btf, t, feature_probes[i].kern_enum);
+		WRITE_ONCE(res[i], found ? FEAT_SUPPORTED : FEAT_MISSING);
+	}
+	btf__free(btf);
+	return READ_ONCE(res[feat_id]) == FEAT_SUPPORTED;
+}
+
 /* Check that the BPF token allows a map type */
 static int probe_token_map(enum bpf_map_type map_type, int token_fd)
 {
@@ -854,14 +929,22 @@ static int probe_token_map(enum bpf_map_type map_type, int token_fd)
 	return 1;
 }
 
-/* A token can deny a probe program, so do not probe features older than tokens */
+/*
+ * A token can deny a probe program. Do not probe features older than tokens,
+ * and look for the newer ones in enum bpf_features after -EPERM.
+ */
 static int feat_probe_token(enum kern_feature_id feat_id, int token_fd)
 {
 	const struct kern_feature_desc *feat = &feature_probes[feat_id];
+	int ret;
 
 	if (feat->pre_token)
 		return feat->map_type ? probe_token_map(feat->map_type, token_fd) : 1;
-	return feat->probe(token_fd);
+
+	ret = feat->probe(token_fd);
+	if (ret == -EPERM && feat->kern_enum)
+		return feat_in_kern_enum(feat_id);
+	return ret;
 }
 
 bool feat_supported(struct kern_feature_cache *cache, enum kern_feature_id feat_id)

-- 
2.53.1-Meta

