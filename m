Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796721624;
	b=CZopTpljY/CFFXQJpYkTCL+p33xEI++UUPe80ZQ3PMCbx7SiQWoJmrP+kAC0anE+WMx1
	 hf9cvgrXH7s5SWRc+kmteYoo2R9yotvL+sZG2adLC78hRdnLJSYgGQSlSUQ+H5g5Be74R
	 et9gGXXHmdPoFKaHYbs5NSdqIGcjAb8SjxMKra/A3tQdbYKHcOBQY6FgV+SpgNLR4Ui/e
	 P6OyGa9I9AXpDzubnyV20Td31UowBeA172PEVDo1sACNM8d96AUln4aB7u2anzhS9Yri/
	 90NbfSyEv7IRldWQYnv2Qn6SH71jsG+oFf9tkKKK7VPNLWqgBBeMo3n+ygYuybLqJ8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796721624;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=9yKiZKXU8xGLSPTEfzPZUhzmYMrIK1IATqT/Og9D9B0=;
	b=HBFIoTBklI2Au57FBetYm+ejRwNuW/ZgYK36avajbhVchqdh84/5B1VZynPwDPNDURmR
	 LVJSANyXHM7SqU1h6tT724ilWgi9sBtf+UBX34em1gv7TCK/xH9KOUt6NMouKJygJtmJW
	 N6Qt1MvNnQDuIwmZs5c4iFDpiJREs4uQ/I5YVNuM7EAl0JsJ2NS3bfOmH/ddPayC6UXDh
	 9ipk7KJKhu9D7xTISAK1B7zSotkQ8fztoDjXC7NayT8h+3tr+CkImeMbOTq/yqy0kQ5Bd
	 K8kDYircAJ+FYbeWlkqRxeVSIf+rDopRaXU/TKe8VvxmmUMAqGFIppEhS4ZL8jmHVTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0sVz8q9x;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5319D606A31D
	for <bpf@vger.kernel.org>; Tue,  8 Dec 2026 09:20:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5319D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0sVz8q9x
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4a32576da88so2568445f8f.3
        for <bpf@vger.kernel.org>; Tue, 08 Dec 2026 01:20:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796721623; x=1797326423; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9yKiZKXU8xGLSPTEfzPZUhzmYMrIK1IATqT/Og9D9B0=;
        b=0sVz8q9xmJiyF18A3br3Ypmr3/KZZ4X9wJkdXP4J9JTyns9y5aQcvuHXeYDt7ZU4Uf
         ZVCKdgxb0ohBC2KqCr01sUwm2K79w3lju1uNT5mM+AL3qkWmSBmHc7rXO8So2sTK70oz
         OeGWBhoxIaoekFaegLZYufFg0+ufNP1llyZiLyP4fEfj5zDJ1EKkvmyxtX/ad+5PUU4n
         R6i7QFiVk2rMDMjEn2n7xW6dH7ixDYti8IvhdAYTVFN2sBOaUt1isPwYSUd9Pdcr3HFO
         WTBYjvLTQpC83csqPDID9i/hrbq0iFWXifDA76rLGe9QeHgDaVDMorXNwWldTyzD2Qis
         lCrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796721623; x=1797326423;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9yKiZKXU8xGLSPTEfzPZUhzmYMrIK1IATqT/Og9D9B0=;
        b=aCbKn+GS2nqnTVgu2qNmmYdpsH1LQ/LXYNQ1VjQLmZ/z0Kntqs4EfKLolzNqSF9SAG
         QyQjoGk4g58SAZzvHYEBXSco33wAuvj+YjMuIAkuvU6Je/1QgREEorXCmuUvQgCEFSb/
         1GONGRgudQNEXkX2vHAOEMnFjm5CHyAaNHv56OCaQQVj6MFMdi6vFCLD/BeHRrR1FL0Y
         jzqVnLuux533nzmXGNFtgu64+FaD7qViL+gtu6+aMd9WXN7nWYa+VfXlaLVZ7oHY4mVs
         Zl1roCUh2GTBzWmA2TPlPf8zIYJUFQocn8fULQWtEHWoL4iTS8jDX4nmyje8kp9p7pKA
         1mwg==
X-Gm-Message-State: AB4q+uHES367c2BYj17nQ9U/Iuppkw2Df5Lb+jx5hVznlspMtSTavdur
	lJJT3GFLhqXoegX+kgpeGGMbAYRUGa4089qW57sruTaCNhMzNSuEM+Z1LldOjQUN
X-Gm-Gg: AZFdTZdkHq1iFOMm5yc7Sl02Ti2hHOtaN5ixdvd8S8NpjX0BlrGOsAmYmewsvqiSTOq
	o2qf5K2sWFolxYmYC/KXUw65yoe55X14Npuny/SmfysC7NjmAG/8r444yEZecTOZAXb9VWTBZQb
	maP2a4IMix6ErvTpNR97aG4xdqQR1q5FzDoTrqgEDWOTEzky5UrO9umy8tOFQgAAjbeGyHc1hvA
	rgqYrOtoWz1K0tEl7OcZdt+o1rWanTVIaRk7P2GGuUaUlpXsnDpn2gWWiQt6uUNciLILZqLa+U0
	wWbkVaH6IOJDAhE3kLnXNTMyCMkgnWRC4/RQQD9bzNQNrNk7U9Z4OFISORQarNJsXxfDu2unKBZ
	s3gO0g2AbcDsjYJ2Z1S0jzxStakimAf9OJ37AFll0dcIV16pBCsdrwtJ4ejgN6tX++LNmlNRMCR
	2ZiEo88lG8t1wv/Ddu3ZTFr2q846dC/mM+GpvUQIAlmVQO7DQVxEPQVpiG1RRieLCelS5+CDOWN
	Z0YFCEf62NlvG8rFiNBKPUzcK8ye9sNQb1G6wpriuBydA6d/wLbSPM0nGg1fqTEHqb+G930qOqn
	eC/tL1qv0SRDFoiBSWPyyVkjsqDQQIvWOVZXXiQA2ALfvzWpprHe2gcHJqQWTI/WDoWJ
X-Received: by 2002:a05:6000:4707:b0:48d:e61d:68da with SMTP id ffacd0b85a97d-4d1e7999126mr25681275f8f.20.1796721622491;
        Tue, 08 Dec 2026 01:20:22 -0800 (PST)
Received: from localhost.localdomain ([2a04:ee41:4:b2de:1ac0:4dff:fe0f:3782])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d172e41d76sm28673100f8f.23.2026.12.08.01.20.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 01:20:22 -0800 (PST)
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
Subject: [PATCH v4 bpf-next 4/5] libbpf: Take only functions of a module for a module glob
Date: Tue,  8 Dec 2026 09:32:07 +0000
Message-ID: <20261208093209.291091-5-a.s.protopopov@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208093209.291091-1-a.s.protopopov@gmail.com>
References: <20261208093209.291091-1-a.s.protopopov@gmail.com>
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

The symbols are read with libbpf_kallsyms_parse(), which now passes
the module of a symbol to its callback, and only once the glob
matches a FUNC of vmlinux. A glob which matches only functions of the
module doesn't read /proc/kallsyms. One which matches a FUNC of
vmlinux fails if /proc/kallsyms can't be read.

Fixes: f2aa370dfe57 ("libbpf: Add support to create tracing multi link")
Signed-off-by: Anton Protopopov <a.s.protopopov@gmail.com>
---
 tools/lib/bpf/libbpf.c | 113 +++++++++++++++++++++++++++++++++--------
 1 file changed, 91 insertions(+), 22 deletions(-)

diff --git a/tools/lib/bpf/libbpf.c b/tools/lib/bpf/libbpf.c
index 558469f62138..868de3577e1f 100644
--- a/tools/lib/bpf/libbpf.c
+++ b/tools/lib/bpf/libbpf.c
@@ -9730,12 +9730,13 @@ static int bpf_object__sanitize_maps(struct bpf_object *obj)
 	return 0;
 }
 
+/* sym_mod is the name of the module of the symbol, NULL for vmlinux */
 typedef int (*kallsyms_cb_t)(unsigned long long sym_addr, char sym_type,
-			     const char *sym_name, void *ctx);
+			     const char *sym_name, const char *sym_mod, void *ctx);
 
 static int libbpf_kallsyms_parse(kallsyms_cb_t cb, void *ctx)
 {
-	char sym_type, sym_name[500];
+	char line[1024], sym_type, sym_name[500], sym_mod[64];
 	unsigned long long sym_addr;
 	int ret, err = 0;
 	FILE *f;
@@ -9747,28 +9748,30 @@ static int libbpf_kallsyms_parse(kallsyms_cb_t cb, void *ctx)
 		return err;
 	}
 
-	while (true) {
-		ret = fscanf(f, "%llx %c %499s%*[^\n]\n",
-			     &sym_addr, &sym_type, sym_name);
-		if (ret == EOF && feof(f))
-			break;
-		if (ret != 3) {
+	while (fgets(line, sizeof(line), f)) {
+		ret = sscanf(line, "%llx %c %499s [%63[^]]]",
+			     &sym_addr, &sym_type, sym_name, sym_mod);
+		if (ret < 3) {
 			pr_warn("failed to read kallsyms entry: %d\n", ret);
 			err = -EINVAL;
 			break;
 		}
 
-		err = cb(sym_addr, sym_type, sym_name, ctx);
+		err = cb(sym_addr, sym_type, sym_name, ret == 4 ? sym_mod : NULL, ctx);
 		if (err)
 			break;
 	}
+	if (!err && ferror(f)) {
+		pr_warn("failed to read /proc/kallsyms\n");
+		err = -EIO;
+	}
 
 	fclose(f);
 	return err;
 }
 
 static int kallsyms_cb(unsigned long long sym_addr, char sym_type,
-		       const char *sym_name, void *ctx)
+		       const char *sym_name, const char *sym_mod, void *ctx)
 {
 	struct bpf_object *obj = ctx;
 	const struct btf_type *t;
@@ -13408,7 +13411,7 @@ static int avail_func_cmp(const void *a, const void *b)
 }
 
 static int avail_kallsyms_cb(unsigned long long sym_addr, char sym_type,
-			     const char *sym_name, void *ctx)
+			     const char *sym_name, const char *sym_mod, void *ctx)
 {
 	struct avail_kallsyms_data *data = ctx;
 	struct kprobe_multi_resolve *res = data->res;
@@ -13926,12 +13929,63 @@ bool btf_type_is_traceable_func(const struct btf *btf, const struct btf_type *t)
 	return true;
 }
 
+/* The names of the functions of a module, sorted, loaded on the first use */
+struct module_syms {
+	const char *mod_name;
+	char **names;
+	size_t cnt;
+	size_t cap;
+	bool loaded;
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
+static int module_syms_cb(unsigned long long sym_addr, char sym_type,
+			  const char *sym_name, const char *sym_mod, void *ctx)
+{
+	struct module_syms *syms = ctx;
+
+	if (!sym_mod || strcmp(sym_mod, syms->mod_name) || !strchr("tTwW", sym_type))
+		return 0;
+	if (libbpf_ensure_mem((void **)&syms->names, &syms->cap, sizeof(*syms->names),
+			      syms->cnt + 1))
+		return -ENOMEM;
+	syms->names[syms->cnt] = strdup(sym_name);
+	if (!syms->names[syms->cnt])
+		return -ENOMEM;
+	syms->cnt++;
+	return 0;
+}
+
+static int load_module_syms(struct module_syms *syms)
+{
+	int err;
+
+	err = libbpf_kallsyms_parse(module_syms_cb, syms);
+	if (err)
+		return err;
+	if (syms->cnt)
+		qsort(syms->names, syms->cnt, sizeof(*syms->names), avail_func_cmp);
+	syms->loaded = true;
+	return 0;
+}
+
 static int
-collect_btf_func_ids_by_glob(const struct btf *btf, const char *pattern, __u32 **ids)
+collect_btf_func_ids_by_glob(const struct btf *btf, const char *mod_name, const char *pattern,
+			     __u32 **ids)
 {
 	const struct btf *base_btf = btf__base_btf(btf);
 	__u32 type_id, start_id, nr_types = btf__type_cnt(btf);
+	struct module_syms mod_syms = { .mod_name = mod_name };
 	size_t cap = 0, cnt = 0;
+	int err;
 
 	if (!pattern)
 		return -EINVAL;
@@ -13940,7 +13994,6 @@ collect_btf_func_ids_by_glob(const struct btf *btf, const char *pattern, __u32 *
 	for (type_id = 1; type_id < nr_types; type_id++) {
 		const struct btf_type *t = btf__type_by_id(btf, type_id);
 		const char *name;
-		int err;
 
 		if (btf_kind(t) != BTF_KIND_FUNC)
 			continue;
@@ -13957,27 +14010,42 @@ collect_btf_func_ids_by_glob(const struct btf *btf, const char *pattern, __u32 *
 		 * that name: the dedup merges a module function of the same
 		 * prototype into the vmlinux one
 		 */
-		if (type_id < start_id &&
-		    btf__find_by_name_kind_own(btf, name, BTF_KIND_FUNC) > 0)
-			continue;
+		if (type_id < start_id) {
+			if (btf__find_by_name_kind_own(btf, name, BTF_KIND_FUNC) > 0)
+				continue;
+			/* And only if the module has a symbol of that name */
+			if (!mod_syms.loaded) {
+				err = load_module_syms(&mod_syms);
+				if (err)
+					goto err_out;
+			}
+			if (!mod_syms.cnt ||
+			    !bsearch(&name, mod_syms.names, mod_syms.cnt,
+				     sizeof(*mod_syms.names), avail_func_cmp))
+				continue;
+		}
 
 		err = libbpf_ensure_mem((void **) ids, &cap, sizeof(**ids), cnt + 1);
-		if (err) {
-			free(*ids);
-			return -ENOMEM;
-		}
+		if (err)
+			goto err_out;
 		(*ids)[cnt++] = type_id;
 	}
+	free_module_syms(&mod_syms);
 
 	return cnt;
+
+err_out:
+	free(*ids);
+	free_module_syms(&mod_syms);
+	return err;
 }
 
 static int collect_func_ids_by_glob(const struct bpf_program *prog, const char *pattern, __u32 **ids)
 {
 	struct bpf_object *obj = prog->obj;
 	const struct module_btf *mod;
+	const char *sep, *mod_name = NULL;
 	struct btf *btf = NULL;
-	const char *sep;
 	int err;
 
 	err = bpf_object__load_vmlinux_btf(obj, true);
@@ -13993,6 +14061,7 @@ static int collect_func_ids_by_glob(const struct bpf_program *prog, const char *
 			goto cleanup;
 		}
 		btf = mod->btf;
+		mod_name = mod->name;
 		pattern = sep + 1;
 	} else {
 		/* Program is loaded for kernel module. */
@@ -14003,7 +14072,7 @@ static int collect_func_ids_by_glob(const struct bpf_program *prog, const char *
 		btf = obj->btf_vmlinux;
 	}
 
-	err = collect_btf_func_ids_by_glob(btf, pattern, ids);
+	err = collect_btf_func_ids_by_glob(btf, mod_name, pattern, ids);
 
 cleanup:
 	bpf_object_cleanup_btf(obj, false);
-- 
2.43.0

