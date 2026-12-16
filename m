Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797423696;
	b=QDLayItJ7Nz0mX+DyIfqViEhNWoweFPC0XvHxj+xe6G1VHRAuTCWe+fv1v85vbhlQQSF
	 MKEr7EuEmqAPn42ZvOmyrhbIEdXIuXOWoiZDRYp54zlpzN63R5HGE/c1q4w7Vwelgt833
	 C3NT0kUhfUeGDVHbV1aO3FU88IsdK0nn7e5HInPCtVB7Hyh2s/yQNx1jhyR9+ua/GhnWf
	 nOa1zH8+P+KO+vfgurL1AeuMAHcgs8wA1cKpAbO5rPcpUqu5ZUq3TDMIxYrD4RtvAhRsV
	 xZcR7B4bKaegXPEVwH4BEGkoP4nIKvOZQt/QKAx2kRetiPFpmrR4Qe2ClSLCmuOgc4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797423696;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=MQKeA1M3jFR+/w+8Wp5CC/mUnyi5qKPVq2b6qn/vBUM=;
	b=5ni9okZ9Zypkp8T7XlXnd4ikMvgXXZ6Ls32ZcUQM7wFksHHNvNPsd65Vx7vKnDJ60grP
	 yj8MChUqCfIgYm6b+DdjxvicPjh8n3Ws4/UlPSzGyYpKZ38Q/UgZzKru9UVjFUEd9GOYP
	 uIyHli5ILvCZ30gPKqq8yrlaRLojrLeaTLb72qQsB4r2/UlJKz5iF9jI62KPJrNfuTe4y
	 NoJJzKDFLzknpJe61gZ71x7bwYcfXwbzGhIzuGvdlm4A2BtPv9Q/YfaEkv2Puqp+pt8Bh
	 2dNfrFCckBzVPjAvUadUj/RkVwiFLSVdI5Xv1W2pD00WbpKTe9Einbl/bB0lw0Vxurg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bEK8BWQx;
	arc=none smtp.remote-ip=209.85.222.169
Received: from mail-qk1-f169.google.com (mail-qk1-f169.google.com [209.85.222.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45D63606A31D
	for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 12:21:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45D63606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bEK8BWQx
Received: by mail-qk1-f169.google.com with SMTP id af79cd13be357-94de109e147so40045885a.1
        for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 04:21:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797423695; x=1798028495; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MQKeA1M3jFR+/w+8Wp5CC/mUnyi5qKPVq2b6qn/vBUM=;
        b=bEK8BWQxzpprkUdT3PB+rdBOM0YDZ2En0tjODd3uBw22ARPzaNA/MxUhYqNodoZZEO
         fT5fAbduIj20PvojIJVHPJtPPKJdFRiruqOPdXC5aifYQALYP0jaOZSccFsKnu0BSMFx
         C96ZjVJBR6rdvCWtF8gx+XyaHCCUcbpaA6jYSNP4xPABQ0m9wYOllBCw8+g+WPXtvB3x
         HyKA+j7oSjklL7mdDTEGVx/M8eHxfthld9ncYVRqD8f7M5JSdZDjPKlpvCrTniGaPpc/
         8lwHGDnGK3NyyPp4bqiWMTMmH75fB4VmRRQIySQTmeyL/yIShJWYUrOgFVspnAOkiAQz
         GU3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797423695; x=1798028495;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MQKeA1M3jFR+/w+8Wp5CC/mUnyi5qKPVq2b6qn/vBUM=;
        b=ZEbG8QhRWGuoxQkd/fP1XK9Bu3urh70AYK5r+1tiFJkBaqst3yGNZcZ/vZcKqfQRk9
         74ead9dSyVxFmiyqsL1zR911vbQ0oChjMvYmMli3AOrgRltQhvsyxst4C94Uu/F9uv/e
         uWahTEN7bW9ybJDWTDu6TSpmy5c9BpKLhza/Fsz1DnUKv91WDDC/CIiHS1FQS0/NFs08
         7Ntk4phNJlAjcqn21nH2yrFL0Bgk48Ts6vAtwXqhI1PVQxuDPgnmnHUcAiuZOpsRXLaq
         NMti7swydehxvFndNVDsuOICHHHPq3FprLR93h+PMYLNjhssAq5/aCFHuyYVFZeTNItW
         gGYA==
X-Gm-Message-State: AB4q+uEqjLVHiJw/H3e4pJ5W5kPKyCDxaYVQN3q9FSsN9Z86xrOelF1K
	MjcRscDFV4zZBrjwnicrq1i1ke8SbwakzctjCxrPeyOkVpo/YUNSZRoG
X-Gm-Gg: AZFdTZdvOa3OdEt5Fe+v46zS2RrCAvVC/Q9b8pk9b8c/oDYQPfdQTozWwGrWPEs30RO
	F4osJiNk5NM29cXUdpUzLBiV1rw1iDB4LmP8ifKS0zTcRFoyTnDF9Ee33rFAykXRsvuo/lD7m/S
	oW87hWIMN0P3WprjQ6LmUpr8I6DA/5mN9pimfuIW/Fy4SW+xteHgbaqnQD5RW8zTo+IF4/4Kvdl
	/LVMSeZgR3ElHPzcRzwELGoD/HAIRNJF8wHPts5a8vbWFVY4QQbhw7M479jKK7AZigZo60kIuN4
	BPb57le9HjtULWL/pWQh4vpEA2+AaftJEfghrDG3Qh24AgMLGQqe4GArbRqTwOP6Es2qcLtfFyb
	x8MtmGD4C+SKkadsgtz8IVlhft/Om8o3GZydGmzUnCIsqkrzlUZYLzAZdaIKCg5b62iMn7X00kd
	mL9nIUco9Qnu7EHS7ZQvwuzYvig7U/dy2K242/EUdb4krgSYIfflTs+fbqrjX9R3r9tKiRq/xif
	z9bmsa+EjhcFXjLrEg/5ozJGNyPZZiWVDTYjentu5eg49oZFVSdFsMAPmQI5D/YYNMYMRxF8Eap
	47rIPJAXKDMLf+OJ+k6DgjOicMY+SJy6pvEXwaZkSoM=
X-Received: by 2002:a05:620a:2952:b0:93f:4a02:ed99 with SMTP id af79cd13be357-94d7edc767fmr279199185a.20.1797423695169;
        Wed, 16 Dec 2026 04:21:35 -0800 (PST)
Received: from localhost ([2a03:2880:30ff:73::])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3e650327sm166746685a.24.2026.12.16.04.21.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 04:21:34 -0800 (PST)
From: Mykyta Yatsenko <mykyta.yatsenko5@gmail.com>
Date: Wed, 16 Dec 2026 04:21:26 -0800
Subject: [PATCH bpf-next v2 2/4] libbpf: Do not probe features that are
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
Message-Id: <20261216-token_narrow-v2-2-fdee7a31c2ae@meta.com>
References: <20261216-token_narrow-v2-0-fdee7a31c2ae@meta.com>
In-Reply-To: <20261216-token_narrow-v2-0-fdee7a31c2ae@meta.com>
To: bpf@vger.kernel.org, ast@kernel.org, andrii@kernel.org, 
 daniel@iogearbox.net, kernel-team@meta.com, eddyz87@gmail.com
Cc: Mykyta Yatsenko <yatsenko@meta.com>
X-Mailer: b4 0.16-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797423688; l=5756;
 i=yatsenko@meta.com; s=20260324; h=from:subject:message-id;
 bh=jaD7W/xsxoncguuTv5DgfwuJdu1lFFJ3BLKDJD/sn3Q=;
 b=jOHVcToWBKWVpwToMC6mW1v0rZK85TcLBAuhFJTECCOF0t2gtDtp5GeGmhk04NsdG+wrHuCtD
 T+uv9qtDMWoCQl+/J/DjR+9IBV+BR+89RgeKHupE+SCQcr3cPY5e5DN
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

With a token, a program now always keeps its expected attach type. If
the token does not allow it, the load fails.

Signed-off-by: Mykyta Yatsenko <yatsenko@meta.com>
---
 tools/lib/bpf/bpf.c      |  6 ++++--
 tools/lib/bpf/features.c | 43 ++++++++++++++++++++++++++++++++++++++++++-
 2 files changed, 46 insertions(+), 3 deletions(-)

diff --git a/tools/lib/bpf/bpf.c b/tools/lib/bpf/bpf.c
index 363e997b327a5..75ecad9b4959b 100644
--- a/tools/lib/bpf/bpf.c
+++ b/tools/lib/bpf/bpf.c
@@ -277,7 +277,8 @@ int bpf_map_create(enum bpf_map_type map_type,
 		return libbpf_err(-EINVAL);
 
 	attr.map_type = map_type;
-	if (map_name && feat_supported(NULL, FEAT_PROG_NAME))
+	if (map_name && ((OPTS_GET(opts, map_flags, 0) & BPF_F_TOKEN_FD) ||
+			 feat_supported(NULL, FEAT_PROG_NAME)))
 		libbpf_strlcpy(attr.map_name, map_name, sizeof(attr.map_name));
 	attr.key_size = key_size;
 	attr.value_size = value_size;
@@ -365,7 +366,8 @@ int bpf_prog_load(enum bpf_prog_type prog_type,
 	attr.kern_version = OPTS_GET(opts, kern_version, 0);
 	attr.prog_token_fd = OPTS_GET(opts, token_fd, 0);
 
-	if (prog_name && feat_supported(NULL, FEAT_PROG_NAME))
+	if (prog_name && ((attr.prog_flags & BPF_F_TOKEN_FD) ||
+			  feat_supported(NULL, FEAT_PROG_NAME)))
 		libbpf_strlcpy(attr.prog_name, prog_name, sizeof(attr.prog_name));
 	attr.license = ptr_to_u64(license);
 
diff --git a/tools/lib/bpf/features.c b/tools/lib/bpf/features.c
index adb5d2e7fdfa2..658676dd75b0f 100644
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
@@ -787,6 +797,7 @@ static struct kern_feature_desc {
 	},
 	[FEAT_BPF_COOKIE] = {
 		"BPF cookie support", probe_kern_bpf_cookie,
+		.pre_token = true,
 	},
 	[FEAT_BTF_ENUM64] = {
 		"BTF_KIND_ENUM64 support", probe_kern_btf_enum64,
@@ -799,6 +810,7 @@ static struct kern_feature_desc {
 	},
 	[FEAT_ARG_CTX_TAG] = {
 		"kernel-side __arg_ctx tag", probe_kern_arg_ctx_tag,
+		.pre_token = true,
 	},
 	[FEAT_BTF_QMARK_DATASEC] = {
 		"BTF DATASEC names starting from '?'", probe_kern_btf_qmark_datasec,
@@ -826,6 +838,32 @@ static struct kern_feature_desc {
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
@@ -836,7 +874,10 @@ bool feat_supported(struct kern_feature_cache *cache, enum kern_feature_id feat_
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

