Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797352957;
	b=sjwG6kugZm+kbVsbmP42xEcWEhpDqlyK5S8sP1maF6kRkJhsS54PtxnGYI+YUYsIvpjh
	 HVhxcaZogWqMND4TLHXFkA8TNAQol1pDF6J+lCT9ZxbNY+mkFiqdkMpnkiH31lv0fh5O0
	 HNWxFZ5S4DMY8mJ7dYTDHKRXQtI3mvrdoJ3ZnfiNyLKAIo7IHv06IfEaZtqCrLgFkS+Bw
	 sUlEiS3RjmePEgPKuanZ7Mb/TR4rT95tk3PbpmxE749e1Isf18tiU2t5Wq8ZdtHY+EESV
	 fYM/dFkbX47TMhwnhllTsuefJBRuGOw9XKTNdo8sntcU9yOi0jx9yzxE527qNJSwyyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797352957;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=7kD6Gg0LwQfCDRG1dXNk9vObR904ww/o+BkzHLfxu+8=;
	b=22Fyw3EfduFc8ypMrHD358H3XNO1Ig+1p13hrc0e72849UMYpB9dEflV5X9NfthZMkyh
	 NKBPR/CGQh6ysC54sZHBYJO9mREQwActVJg2xnlSEs7oTcRITnOkO9jyeX98zplT4OChy
	 /Ki4agEmmkNmHm1/Kufj/+PjnDoBssdGInvSLNHEywpcrIZjyxopq6Zi95lY1HGkA9ozE
	 c/xExP9IwSAjfM5qPx9yYkC7MQUFAJiL8ZiDnV3gu5/mpALS+bzKNislSfth+eB/PfnJp
	 wRBaIG5E+GGGhjg0DQIDk8aqIOY7v9DUQ4Gwd06JsgmAZU1M1yqzPogtt81iO5qNIbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B1ig0nr0;
	arc=none smtp.remote-ip=209.85.160.170
Received: from mail-qt1-f170.google.com (mail-qt1-f170.google.com [209.85.160.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03610606A31D
	for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 16:42:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03610606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B1ig0nr0
Received: by mail-qt1-f170.google.com with SMTP id d75a77b69052e-560292028e5so6773501cf.0
        for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 08:42:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797352956; x=1797957756; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7kD6Gg0LwQfCDRG1dXNk9vObR904ww/o+BkzHLfxu+8=;
        b=B1ig0nr0QX5AlBKnzTCbTUR3lxSJmjgA1pxnbLTbQgpkQ/0Up9H5SFST/UZ/b5ZtmH
         tJ+pjWefxednlIkWH6so6IV//EccOcez2OkFt3z4QDterGiTNV5DS57JYi2NsOahO0ti
         Dg75O05FdjYmiBJ2Qtfec5Hd/G6FX2tAWORLNYhZAVhM/7SQysiXoIX+uyR2ywSBNexz
         ySDDPYzltCQMPKUjBqviOkBUqicSQ1WUAZ5WBMl28Eb69VfSIFwY0Nck6COQQvgypTpC
         27+OD79KfcT4qDbkHHaqE+APxQQVUEchuJQDshiJZiIT+6DuTy6TbCgEMfcCKXdFiPhM
         g8HA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797352956; x=1797957756;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7kD6Gg0LwQfCDRG1dXNk9vObR904ww/o+BkzHLfxu+8=;
        b=TTSfObljxbjPX6L3SySAeICFDqmFT8tKhs23gE6rR9m1qjfqvqT+brddWrReGLg5YR
         umclNZKyCMth5xkpTViBDiHmlJ3BYVcSsEb1/jZLnoViyWP7HX8CkwV/yXinW8LwUWRz
         3ZNikGWNaYZhFsEVbvjmmyAlAZcfOfZK5LUZoFAZ5ZBJ7QRi3ZbF8OmlX1WiiRhsbx0o
         MRgaFsMBSS0Yb9eEeh7Md8YhJFsgLbT56AXSd/6Ml1tjyiUBqQisBa3FgJNv3Ifj8Zfl
         8AQsojig5AU+8VPBZQZrJ26WEHstKzz9ERcllMTUphUX0/AF2B+jJlcYObWGJGscWSdf
         5u3g==
X-Gm-Message-State: AB4q+uEHTHzVgDkkbX3PM9Lme/FIl2dlkXavdgOeaOHeIATbSIOz7Qxm
	PiDYui/RuwCp15q1P8BHW80MytThsdIU8a6pn0lhV+DXoXN/NhXeTssK
X-Gm-Gg: AZFdTZd9TUUlvQD3dLIWw/4cd61H9iwemo0X6egMWpB9/We2OYCGyko5sJUXxL1c86/
	hir2Mt/qa8XyqWsB9LoXenNUqADfOwyR79GHoS/DPcGDzaCVsamc9wn2b04v7P5gbUvoE43ktRe
	Uu/0XB8jf6kLv6M12xDt5k+IEqfcq8REVrBf5DJQZ8wPpp4kicchMp+I4zuMVQBkrmFnKwxbPvX
	5FjCjLBCS7GErj643UAM5dE/oV2ga/xjR4bK/9415Jt/X6WhEe2loFc0TEKBxbPKGyF4JB236vd
	rqq1yww2hIrMSfCmdX/rXGTgvihyVbQu6NDUPl6Dxi3Vc2DtiueyZRty6EXmYtStpXQxhYD90Q9
	VEIjB6jwUKGopBxW5V8ed0DbIcrj/rBEfB7eAGQyh9EBRRZOqx7c52n6sv3gb6USq8Bn7VWHV7J
	LNDPd401ifveg+Ypm+dxEee3s/26491r+2Mvmya/+5P6il1Ym1fUxfC/KsiNNl5fCZ1Fbu+RtPi
	gPQSefABQZL0lZ6odkTr7lwg6e6lrf4gYuv6iuakkeXrf4upQdhV9CDi92wQclKAPdTEVpn4DQh
	kdGdU9CeTHx24rNpKkZf8LCIZk6rXaKcZTtdUkOpaw==
X-Received: by 2002:ac8:5d48:0:b0:560:30ab:4bbe with SMTP id d75a77b69052e-56030ab503emr41616591cf.22.1797352955632;
        Tue, 15 Dec 2026 08:42:35 -0800 (PST)
Received: from localhost ([2a03:2880:30ff:73::])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603305ed5bsm15288281cf.2.2026.12.15.08.42.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 08:42:35 -0800 (PST)
From: Mykyta Yatsenko <mykyta.yatsenko5@gmail.com>
Date: Tue, 15 Dec 2026 08:41:44 -0800
Subject: [PATCH bpf-next 3/4] libbpf: Check enum bpf_features when a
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
Message-Id: <20261215-token_narrow-v1-3-be792d64622b@meta.com>
References: <20261215-token_narrow-v1-0-be792d64622b@meta.com>
In-Reply-To: <20261215-token_narrow-v1-0-be792d64622b@meta.com>
To: bpf@vger.kernel.org, ast@kernel.org, andrii@kernel.org, 
 daniel@iogearbox.net, kernel-team@meta.com, eddyz87@gmail.com
Cc: Mykyta Yatsenko <yatsenko@meta.com>
X-Mailer: b4 0.16-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797352947; l=7181;
 i=yatsenko@meta.com; s=20260324; h=from:subject:message-id;
 bh=FlGH4+nDc9k5wmKkg7zxVpvRSAXmy7kFHkV4jwBVxlM=;
 b=axOVfG9Rzh0P2TK1oJjB6WFjmTsuf0OkhxZJXJdZ488ZvPoSRElYF/qSJgHSfp61RzJO/hLHY
 skCdxh8ZspKBP1oPid1N19aqv0J8ACl+KHwt+kckpabyl/nEEFu++Z1
X-Developer-Key: i=yatsenko@meta.com; a=ed25519;
 pk=1zCUBXUa66KmzfjNsG8YNlMj2ckPdqBPvFq2ww3/YaA=

From: Mykyta Yatsenko <yatsenko@meta.com>

Per-CPU data and the fd_array and arena features are newer than BPF
tokens, so libbpf still probes them. If the token does not allow the
program type of a probe program, the load fails with -EPERM. Then look
for the feature in enum bpf_features of the kernel BTF. For per-CPU
data, also check that the token allows PERCPU_ARRAY maps. A new column
of the feature table gives the name in the enum.

libbpf reads the kernel BTF only once in a process.

Signed-off-by: Mykyta Yatsenko <yatsenko@meta.com>
---
 tools/lib/bpf/features.c | 100 +++++++++++++++++++++++++++++++++++++++++------
 1 file changed, 89 insertions(+), 11 deletions(-)

diff --git a/tools/lib/bpf/features.c b/tools/lib/bpf/features.c
index 639c2c2ef79da..a0a36dd3847e1 100644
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
@@ -725,7 +734,8 @@ static int probe_kern_percpu_data(int token_fd)
 
 	ret = bpf_prog_load(BPF_PROG_TYPE_SOCKET_FILTER, NULL, "GPL", insns, insn_cnt, &prog_opts);
 	close(map);
-	return probe_fd(ret);
+	/* a BPF token can deny the program type, see feat_probe_token() */
+	return ret == -EPERM ? ret : probe_fd(ret);
 }
 
 typedef int (*feature_probe_fn)(int /* token_fd */);
@@ -739,6 +749,8 @@ static struct kern_feature_desc {
 	bool pre_token;
 	/* With a token, the feature also needs a map of this type */
 	enum bpf_map_type map_type;
+	/* The name of the feature in enum bpf_features of the kernel BTF */
+	const char *kern_enum;
 } feature_probes[__FEAT_CNT] = {
 	[FEAT_PROG_NAME] = {
 		"BPF program name", probe_kern_prog_name,
@@ -817,6 +829,7 @@ static struct kern_feature_desc {
 	},
 	[FEAT_LDIMM64_FULL_RANGE_OFF] = {
 		"full range LDIMM64 support", probe_ldimm64_full_range_off,
+		.kern_enum = "BPF_FEAT_LDIMM64_FULL_RANGE_OFF",
 	},
 	[FEAT_UPROBE_SYSCALL] = {
 		"kernel supports uprobe syscall", probe_uprobe_syscall,
@@ -829,15 +842,71 @@ static struct kern_feature_desc {
 	},
 	[FEAT_PERCPU_DATA] = {
 		"kernel supports percpu data", probe_kern_percpu_data,
+		.kern_enum = "BPF_FEAT_PERCPU_DATA", .map_type = BPF_MAP_TYPE_PERCPU_ARRAY,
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
@@ -854,13 +923,22 @@ static int probe_token_map(enum bpf_map_type map_type, int token_fd)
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
 
-	if (!feat->pre_token)
-		return feat->probe(token_fd);
+	if (!feat->pre_token) {
+		ret = feat->probe(token_fd);
+		if (ret != -EPERM || !feat->kern_enum)
+			return ret;
+		if (!feat_in_kern_enum(feat_id))
+			return 0;
+	}
 	if (feat->map_type)
 		return probe_token_map(feat->map_type, token_fd);
 	return 1;

-- 
2.53.1-Meta

