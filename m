Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797352955;
	b=vwxig5hHOyK+ZHjIOt5MzNoVLg5xBzjoWgTP3Xqx6jSX09ikEV8F7c7ZP6GS07HzhnJq
	 UA7F7F8420DJB4tFnVw8y9CxZpKU8t32wEFIvy43qhcTo2coZx5eEH7GnoH7L5i13cylc
	 vBkZuYmQhgrNpmLOyLJxaW6TsgzjEDpNHf12R7J3ngnGtOUYNPpzE2AsZkiE4d2R+GM1v
	 DTVHUvxYPLUJOIlIjDedHeDx1z3eRG3Kyf7ehnRGXLlGIEybbEPHjytl6Yk8KZ+CyKqcn
	 2uYPKmI9AjQQojN/SSPxhBGA56TVWIUix+evJcYkEvMDz2RwfH1iCEgIvW8Ox6g3caQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797352955;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=5Wv6XBV8VRfRvPFwPHfAMVXjUEdM59DTOIuyUQ15u+0=;
	b=EbUQcmt7p3eADiRD3HyvYF5EpqP4Q/EWCDw6pAGQkDpDjT+f5o494pFYFWVphBJlH4+n
	 7oHZwAU+jWV2jIbgvwP9vaJwqpTRAJQyAmC6vfeOGGm6t7v7RQZWjBjP6JO2DWNc6AIA4
	 LnwLptBZiAg1PawyIKmaUrhsUK9MVTTIs2Dh4Rw/EsdVYo6obOJXm5FCfGapk/cOoFeNW
	 5HDi2bQwcoCdvkX/dqEGM/x2g8HbyQox8NJ2Y6dWdHJ1b8YpvgVJ+Ozv/RfVycUf/J+k0
	 nehC2mECL+lTw/owCn5DrQw4o60Y9tWreDNDeYF8FgNt7CI3P/9qyszhqKMYX9vbufg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gPLzuDIM;
	arc=none smtp.remote-ip=209.85.160.180
Received: from mail-qt1-f180.google.com (mail-qt1-f180.google.com [209.85.160.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9E7C606A32F
	for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 16:42:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9E7C606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gPLzuDIM
Received: by mail-qt1-f180.google.com with SMTP id d75a77b69052e-5361e313e63so8756261cf.3
        for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 08:42:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797352954; x=1797957754; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5Wv6XBV8VRfRvPFwPHfAMVXjUEdM59DTOIuyUQ15u+0=;
        b=gPLzuDIMVNOjuaqJs5F3121ZuoL5D6KIOwI6UiRMF31lz1JuqhmknxT+Jq32MGtRwE
         YvmqyjtZImdUxS1fPUSQZrvKSIL2mMVYv+Uj7mYqLWno8ZC85E+mhImkwnQq3UhpdTjt
         HLnBG0Oq+oSVUfqY9imbjV1vh2eonNcbgX8Ainfu4ErKsPD7KsWAJOCeRL37plopVwNX
         v9r6ZETFUsye5OTdWLBa7kxHlJjG9UW6RH3gKLQGS1HGC375CTRMg6LJTAdTo+8iz1ea
         DAaCDn4RGBYWW962+uMmjT+5Xs3sx4JxOVyU0b7rAxSKfaZWcyhKnzKpwVXl59iS4dho
         zraQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797352954; x=1797957754;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5Wv6XBV8VRfRvPFwPHfAMVXjUEdM59DTOIuyUQ15u+0=;
        b=XwgFUQOPM3wsm7Ddje7Kex6x/AKjvxHQ8bXcaKpk0ZZ4x/X0TiOAJWXU9iTec7716D
         POqV7H3+LmArlozFiZ13ILK6llRTFXEtXkSGm/AlB7rfOFgg8TdINQOwJI2RE4nyM16N
         AVxCG1ABfxs5C2Dx53bDj48uFkZLYybtLBHdFZ12BlqzOyTJwJlncfBvvdp1LBCtAecY
         5GWzvICreMFU09l40cBEe43opVGKoRnp5oVDiLX4nBAQt4bsNvzZ+7e8dNNmCfBvKpZe
         WYw344tIALDfjEjYhBNX3SI/ZPblxCF5GfHMOdllAuaJayn3KOlQFre4r77uWBnCne+r
         By3A==
X-Gm-Message-State: AB4q+uFhovE8oY6tvbYrLGgu0pQdZMHzW2iciZMHC8a6JbzGM6rW6dIg
	KFng+XT4REcxxgPtWgVb/CfrTFf0bRiPfetAI0HrvnZ710XRhMNS8oTW
X-Gm-Gg: AZFdTZcnjJ7fplFwE0ifiHWWngC670PyJKXYBtIBgXaMTAD6+gHVHmBaIZLvEEUwzE1
	a2CGM3nxZqQqmM8N0g3ZK8SyOtRpQjKA1uvvMEsCHTDcKIPaswIJCeycPSpWl77ni/Z30DZ2iul
	xowjQXD7qRbc3xSaZ56efhjI6aVgBKOAxpAGNRfW65jZ80Rd8DijuBf6PPbEcZ0oXGMNpnijIdy
	sn/WMaaX5HwePo7jbcbtaN9X4c72tTaRI7EybKjP1XyitwoVnDseVmJKzgwokA3ZCTNYHBsoYX2
	wtsWweNkM3S2MB3KxsDZe+1/ZvTKcRjvsxko3yhEPrS8ER9+GncveiPzqctE1gb1pmynRu1kTJj
	2/j1vrZrhoJpPXZp1r2HH92AQW5LmeXa9pl0WPXUb5sBB7D6WukOLhGZxMAxhBsUWmgHvkh6bZQ
	WwTrNmmyjcmdtsLhX97EUJvaA6RqHqpM/dLDEnRY22L4wkOR/dZv+wFN4rUzM/nhifdsBCuNI16
	DMb0OO6/+ZDHVlggQ0MjJd5LVVmOB2d0OzTzsFx0mD5uMwgZdugZ9+IHA9jDtYqfpl8dE8vuSHI
	4LggsXzPb12Kuo4BgueCzz/eyFJSUUwyFjvRl3n7ypQ=
X-Received: by 2002:a05:622a:58a:b0:55e:c53e:6b58 with SMTP id d75a77b69052e-5602fdffaebmr49810781cf.20.1797352953390;
        Tue, 15 Dec 2026 08:42:33 -0800 (PST)
Received: from localhost ([2a03:2880:30ff:74::])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924269d64f2sm14149356d6.15.2026.12.15.08.42.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 08:42:33 -0800 (PST)
From: Mykyta Yatsenko <mykyta.yatsenko5@gmail.com>
Date: Tue, 15 Dec 2026 08:41:43 -0800
Subject: [PATCH bpf-next 2/4] libbpf: Do not probe features that are older
 than BPF tokens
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
Message-Id: <20261215-token_narrow-v1-2-be792d64622b@meta.com>
References: <20261215-token_narrow-v1-0-be792d64622b@meta.com>
In-Reply-To: <20261215-token_narrow-v1-0-be792d64622b@meta.com>
To: bpf@vger.kernel.org, ast@kernel.org, andrii@kernel.org, 
 daniel@iogearbox.net, kernel-team@meta.com, eddyz87@gmail.com
Cc: Mykyta Yatsenko <yatsenko@meta.com>
X-Mailer: b4 0.16-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797352947; l=5665;
 i=yatsenko@meta.com; s=20260324; h=from:subject:message-id;
 bh=vNTC8Vas4Ve9XCzQkMjB0iamHm13UmTE6J1lfOYEUEc=;
 b=zLQolDRmC6pef3Z7ELGWqTfwpsApDhRP9Fvl6fowyuxHIcRu4CD9zaruxUcmINfB2YWZUsUkn
 OaFQwyFAOIUAo6BGUkP46LwdePixcuFQnhy4FFn12mmiYAyhQRkN/Hd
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
 tools/lib/bpf/bpf.c      |  4 ++--
 tools/lib/bpf/features.c | 45 ++++++++++++++++++++++++++++++++++++++++++++-
 2 files changed, 46 insertions(+), 3 deletions(-)

diff --git a/tools/lib/bpf/bpf.c b/tools/lib/bpf/bpf.c
index 363e997b327a5..0091514e608ae 100644
--- a/tools/lib/bpf/bpf.c
+++ b/tools/lib/bpf/bpf.c
@@ -277,7 +277,7 @@ int bpf_map_create(enum bpf_map_type map_type,
 		return libbpf_err(-EINVAL);
 
 	attr.map_type = map_type;
-	if (map_name && feat_supported(NULL, FEAT_PROG_NAME))
+	if (map_name && (OPTS_GET(opts, token_fd, 0) || feat_supported(NULL, FEAT_PROG_NAME)))
 		libbpf_strlcpy(attr.map_name, map_name, sizeof(attr.map_name));
 	attr.key_size = key_size;
 	attr.value_size = value_size;
@@ -365,7 +365,7 @@ int bpf_prog_load(enum bpf_prog_type prog_type,
 	attr.kern_version = OPTS_GET(opts, kern_version, 0);
 	attr.prog_token_fd = OPTS_GET(opts, token_fd, 0);
 
-	if (prog_name && feat_supported(NULL, FEAT_PROG_NAME))
+	if (prog_name && (attr.prog_token_fd || feat_supported(NULL, FEAT_PROG_NAME)))
 		libbpf_strlcpy(attr.prog_name, prog_name, sizeof(attr.prog_name));
 	attr.license = ptr_to_u64(license);
 
diff --git a/tools/lib/bpf/features.c b/tools/lib/bpf/features.c
index adb5d2e7fdfa2..639c2c2ef79da 100644
--- a/tools/lib/bpf/features.c
+++ b/tools/lib/bpf/features.c
@@ -735,12 +735,18 @@ static struct kern_feature_cache feature_cache;
 static struct kern_feature_desc {
 	const char *desc;
 	feature_probe_fn probe;
+	/* Older than BPF tokens (v6.9): a kernel with a token has the feature */
+	bool pre_token;
+	/* With a token, the feature also needs a map of this type */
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
+		.pre_token = true,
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
@@ -826,6 +838,34 @@ static struct kern_feature_desc {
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
+		return fd;
+	close(fd);
+	return 1;
+}
+
+/* A token can deny a probe program, so do not probe features older than tokens */
+static int feat_probe_token(enum kern_feature_id feat_id, int token_fd)
+{
+	const struct kern_feature_desc *feat = &feature_probes[feat_id];
+
+	if (!feat->pre_token)
+		return feat->probe(token_fd);
+	if (feat->map_type)
+		return probe_token_map(feat->map_type, token_fd);
+	return 1;
+}
+
 bool feat_supported(struct kern_feature_cache *cache, enum kern_feature_id feat_id)
 {
 	struct kern_feature_desc *feat = &feature_probes[feat_id];
@@ -836,7 +876,10 @@ bool feat_supported(struct kern_feature_cache *cache, enum kern_feature_id feat_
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

