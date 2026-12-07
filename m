Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796659839;
	b=WykESoIS9ELCsbGmfOhEzUi3kq37tVieCOyhuxgYsD7kHb1Ig/GUMGvdTwc/Kq52qbrg
	 PRCLwgCA+gZKGtPp02lnoVvNQEyn3mhaSKhb6CXaFEGtDytb05RqTtbvM9GoAmnEPNGkF
	 VjRVt4tZTkg19KlKvAf6FK8d6K9CmYxkYwI+/e7Q0S+7w3BspKwcRN8qfH3dFg1Ek2X+D
	 FejgeW//U/kTKF7hXBY+HgcTCiaX8fv1p9g0kxI0uYqdFSCuVIybWLahQXnH7AAOn9mK9
	 AeCN7j+p9nlUp4C0MzJAAWyPu7MZbcKXplHwqVxExKtUTKzgLn3oVggqyNl8/HFR+aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796659839;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=L5gpTAbxMtJXYpniWRSvY9HZu7Ps0jm/87sOsppfTZw=;
	b=12EQ8FHxhkJo+yUKrLTx6qhwj+m43he4OpQFH2sqW0qOksKwwKW1lnxqMwL1nD4OkNdg
	 DKjnGljeO50+8fFYH1Qa6S6vgUBu0wRGGYkm3ZU3OzB+3n5ZlRFV6JtIh8vLlx+3OkFA7
	 D78s78jrXJcuWFmaEN+zgLhw/t0+bKUvmOYcO5f0LQgLd+sEVkElyXBh5/KotmdeYOuLZ
	 yVArJWqTE4+VYoObwE68pBmRAo/sW6tm+erGcTi4ImFnnOnx2O5w7BSPmzOLrIXKGq1Xj
	 2mKDBJIZ/qHNkEXo3seHlZVVLsf08h2RZre4T+kI3FwmJ63LpuuBQ86AQNLIkZbCfFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B9gZPGOU;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEE6F606A330
	for <bpf@vger.kernel.org>; Mon,  7 Dec 2026 16:10:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BEE6F606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B9gZPGOU
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-48dfc0421d9so2978388f8f.1
        for <bpf@vger.kernel.org>; Mon, 07 Dec 2026 08:10:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796659837; x=1797264637; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=L5gpTAbxMtJXYpniWRSvY9HZu7Ps0jm/87sOsppfTZw=;
        b=B9gZPGOUDEtsAUM5FWjbsGk+F9LunNx+VgkStM5x/k1f8V00cAtjbW+Qu4zJRy+PVU
         ebGHj1JaKgq5IjrRqGQebJDJ16F8/WjfcL4uClY5e3pvnrx0tRnSOWhl7e0Cs/kqRay8
         MMaFZO5YE87lbmIfmEwnk4TQCY2ynnMLKS1r7AU90Id3YLN7NcL97VJzDWudYSxQG9YG
         Rrr0Y8A61+/JzO8vBi5fkrG4HhQh7s3YEqD3bIUXKFeoLr9eMG0Z0ocDKXKA6dThUe8/
         GYWXFQ4BB/QL23OuaUele7fbONWOCp/0INm4qn18Ned/LtDkGM41FJ/eGFJ4czH2BplF
         gANA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796659837; x=1797264637;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=L5gpTAbxMtJXYpniWRSvY9HZu7Ps0jm/87sOsppfTZw=;
        b=zPI18fNa7l60QPcWD2rxzpM4UroA16mQQECiN31DMv7MkZbKwKC1IZ1KKx2SaCrqou
         MXfDLqCthIZf93IMGxnA2z7uwSc8h3RmTszXNuAzM91AHdTDUyTmoH3tBkDM43Vpdvor
         IX69qW+uAbsOBfiU1dVS2VhudSYx7uMAlvOYVKMCnGyWimP5wV6uAT9FuCkT+GnzzB/2
         cF2XCgn+P3Wf+eNHJnnTUMur9brmVhxNks3VOgoDNLhGJRlCFOY1dZG8SuKrCvvcm5H0
         ttAcXIeSHktrBlJ9UlxfvNElArshimLvHFB3GmieOxRagIB6egebqgC/BJbxH2mL16Wc
         3EUg==
X-Gm-Message-State: AB4q+uEpiC80DaTUYQQDKVMQ5jtrEuCppgr2Hg9FB2RxWAaQODeZ8inR
	SiG1oz5udt+4E49l54X5pQpkOJ5BJWyZ/XEN6VFQKzKh7GexgqOR8/MXd251Q2Sv
X-Gm-Gg: AZFdTZeE5DLS/hdDqP9ZcmvbZrzO0jIner6/ZAJJBinWtRGsZpyiN33VlnWokCV/gws
	fLxoCP7OH0wFdRcYVIP2PFYzOjqckmZFcnIppZ5A0nLepmO1FcqtafAK0t3HZvo6/oG6S6P7gAY
	4b+toEeHdKVe/VLw1+pUg4eKg7sr/9/THLPRoASVWbkBGCr7R/LgRSt3QmoN9kHeVQj0yuW/kJz
	n35prp4Ysx8xrMjJ1sesjcAj0NotyvsMOyO+pNmDihIgzMDRhEG+OxDzXLzGMbcLHdS7rsXlEe4
	7CrIMaRH1aWp0TfrRqExRcdoS+ZZT74UDXrXBxLCsALJfdjbXtLUktFxXX/R4H8O+MSt3UR8B5t
	jHYeKWEoemYLYcZvNEmMDzPuycKwDxGmqE8/5PSkSoCgKdhey1xsKkM4BU5orzCuVnZoAbeKYvR
	qoyfFLy98YplEJZzu5JGY0Bek0QcIsnn6YiZ+a7U7LMvgowoCN46zfBRRVVDVWY/kgv9AkXPmn6
	czfaJjTcABpRuaSYZAm8gFyLUmTyvvt2vMF0I4j+ebSItx1pSqvy34Xn994EEO17XMGOkKAReME
	8UZhRddh7rgGQd/68kTnfAAlzlNvetOpJ5vaKW25GIMnzFU=
X-Received: by 2002:a05:6000:178a:b0:4a9:dcdb:2e11 with SMTP id ffacd0b85a97d-4d1eae458c8mr23323640f8f.41.1796659836149;
        Mon, 07 Dec 2026 08:10:36 -0800 (PST)
Received: from localhost.localdomain ([2a04:ee41:4:b2de:1ac0:4dff:fe0f:3782])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17435e113sm25427835f8f.52.2026.12.07.08.10.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:10:35 -0800 (PST)
From: Anton Protopopov <a.s.protopopov@gmail.com>
To: bpf@vger.kernel.org,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	John Fastabend <john.fastabend@gmail.com>,
	Viktor Malik <vmalik@redhat.com>
Cc: Anton Protopopov <a.s.protopopov@gmail.com>
Subject: [PATCH v3 bpf-next 4/5] libbpf: Take only functions of a module for a module glob
Date: Mon,  7 Dec 2026 16:22:22 +0000
Message-ID: <20261207162225.83915-5-a.s.protopopov@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261207162225.83915-1-a.s.protopopov@gmail.com>
References: <20261207162225.83915-1-a.s.protopopov@gmail.com>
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

A glob of a tracing multi program for a module walks the functions of
vmlinux too, as the dedup of BTF merges a module function into the
vmlinux FUNC of the same prototype. But it also takes the vmlinux
functions which the module doesn't have. For example
"bpf_testmod:bpf_fentry_*" takes bpf_fentry_test1() of vmlinux. The
kernel looks the address of each function up by name in the module,
doesn't find it and refuses the whole link.

Take the FUNC of vmlinux only if the module has a symbol of that
name in /proc/kallsyms. The program is still attached to the
function of the module and the vmlinux FUNC only gives its
prototype. The BTF can't tell a merged function from a missing one,
but the symbols of the module can.

Fixes: f2aa370dfe57 ("libbpf: Add support to create tracing multi link")
Signed-off-by: Anton Protopopov <a.s.protopopov@gmail.com>
---
 tools/lib/bpf/libbpf.c | 91 ++++++++++++++++++++++++++++++++++++++----
 1 file changed, 83 insertions(+), 8 deletions(-)

diff --git a/tools/lib/bpf/libbpf.c b/tools/lib/bpf/libbpf.c
index 0384057b54dc..eca9b22f625b 100644
--- a/tools/lib/bpf/libbpf.c
+++ b/tools/lib/bpf/libbpf.c
@@ -13924,8 +13924,67 @@ bool btf_type_is_traceable_func(const struct btf *btf, const struct btf_type *t)
 	return true;
 }
 
+/* The names of the symbols of a module, sorted */
+struct module_syms {
+	char **names;
+	size_t cnt;
+};
+
+static void free_module_syms(struct module_syms *syms)
+{
+	size_t i;
+
+	for (i = 0; i < syms->cnt; i++)
+		free(syms->names[i]);
+	free(syms->names);
+}
+
+static int load_module_syms(const char *mod_name, struct module_syms *syms)
+{
+	char line[1024], sym_name[500], sym_mod[64];
+	size_t cap = 0;
+	int err = 0;
+	FILE *f;
+
+	f = fopen("/proc/kallsyms", "re");
+	if (!f) {
+		err = -errno;
+		pr_warn("failed to open /proc/kallsyms: %s\n", errstr(err));
+		return err;
+	}
+
+	while (fgets(line, sizeof(line), f)) {
+		if (sscanf(line, "%*x %*c %499s [%63[^]]]", sym_name, sym_mod) != 2 ||
+		    strcmp(sym_mod, mod_name))
+			continue;
+		err = libbpf_ensure_mem((void **)&syms->names, &cap, sizeof(*syms->names),
+					syms->cnt + 1);
+		if (err)
+			break;
+		syms->names[syms->cnt] = strdup(sym_name);
+		if (!syms->names[syms->cnt]) {
+			err = -ENOMEM;
+			break;
+		}
+		syms->cnt++;
+	}
+	fclose(f);
+
+	if (err) {
+		free_module_syms(syms);
+		return err;
+	}
+	qsort(syms->names, syms->cnt, sizeof(*syms->names), avail_func_cmp);
+	return 0;
+}
+
+/*
+ * mod_syms is NULL for a function of the module itself and the symbols of the
+ * module for a function of vmlinux
+ */
 static int add_func_id_by_glob(const struct btf *btf, __u32 type_id, const char *pattern,
-			       bool skip_own, __u32 **ids, size_t *cap, size_t *cnt)
+			       const struct module_syms *mod_syms, __u32 **ids, size_t *cap,
+			       size_t *cnt)
 {
 	const struct btf_type *t = btf__type_by_id(btf, type_id);
 	const char *name;
@@ -13937,7 +13996,10 @@ static int add_func_id_by_glob(const struct btf *btf, __u32 type_id, const char
 		return 0;
 	if (!btf_type_is_traceable_func(btf, t))
 		return 0;
-	if (skip_own && btf__find_by_name_kind_own(btf, name, BTF_KIND_FUNC) > 0)
+	if (mod_syms &&
+	    (btf__find_by_name_kind_own(btf, name, BTF_KIND_FUNC) > 0 ||
+	     !bsearch(&name, mod_syms->names, mod_syms->cnt, sizeof(*mod_syms->names),
+		      avail_func_cmp)))
 		return 0;
 
 	if (libbpf_ensure_mem((void **) ids, cap, sizeof(**ids), *cnt + 1))
@@ -13947,10 +14009,12 @@ static int add_func_id_by_glob(const struct btf *btf, __u32 type_id, const char
 }
 
 static int
-collect_btf_func_ids_by_glob(const struct btf *btf, const char *pattern, __u32 **ids)
+collect_btf_func_ids_by_glob(const struct btf *btf, const char *mod_name, const char *pattern,
+			     __u32 **ids)
 {
 	const struct btf *base_btf = btf__base_btf(btf);
 	__u32 type_id, start_id, nr_types = btf__type_cnt(btf);
+	struct module_syms mod_syms = {};
 	size_t cap = 0, cnt = 0;
 	int err;
 
@@ -13963,15 +14027,25 @@ collect_btf_func_ids_by_glob(const struct btf *btf, const char *pattern, __u32 *
 	 */
 	start_id = base_btf ? btf__type_cnt(base_btf) : 1;
 	for (type_id = start_id; type_id < nr_types; type_id++) {
-		err = add_func_id_by_glob(btf, type_id, pattern, false, ids, &cap, &cnt);
+		err = add_func_id_by_glob(btf, type_id, pattern, NULL, ids, &cap, &cnt);
 		if (err)
 			goto err_out;
 	}
+	if (!base_btf)
+		return cnt;
+
+	/* The FUNCs of vmlinux only for the symbols of the module */
+	err = load_module_syms(mod_name, &mod_syms);
+	if (err)
+		goto err_out;
 	for (type_id = 1; type_id < start_id; type_id++) {
-		err = add_func_id_by_glob(btf, type_id, pattern, true, ids, &cap, &cnt);
+		err = add_func_id_by_glob(btf, type_id, pattern, &mod_syms, ids, &cap, &cnt);
 		if (err)
-			goto err_out;
+			break;
 	}
+	free_module_syms(&mod_syms);
+	if (err)
+		goto err_out;
 
 	return cnt;
 
@@ -13984,8 +14058,8 @@ static int collect_func_ids_by_glob(const struct bpf_program *prog, const char *
 {
 	struct bpf_object *obj = prog->obj;
 	const struct module_btf *mod;
+	const char *sep, *mod_name = NULL;
 	struct btf *btf = NULL;
-	const char *sep;
 	int err;
 
 	err = bpf_object__load_vmlinux_btf(obj, true);
@@ -14001,6 +14075,7 @@ static int collect_func_ids_by_glob(const struct bpf_program *prog, const char *
 			goto cleanup;
 		}
 		btf = mod->btf;
+		mod_name = mod->name;
 		pattern = sep + 1;
 	} else {
 		/* Program is loaded for kernel module. */
@@ -14011,7 +14086,7 @@ static int collect_func_ids_by_glob(const struct bpf_program *prog, const char *
 		btf = obj->btf_vmlinux;
 	}
 
-	err = collect_btf_func_ids_by_glob(btf, pattern, ids);
+	err = collect_btf_func_ids_by_glob(btf, mod_name, pattern, ids);
 
 cleanup:
 	bpf_object_cleanup_btf(obj, false);
-- 
2.43.0

