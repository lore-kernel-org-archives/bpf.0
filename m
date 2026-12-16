Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797426294;
	b=ZeAJi/QukcPwzf67v+9Td0xix04PJJI9uIzcO8NO+JjkCUSs8hB1ysVhhvzU/Yu9bCUJ
	 u++85ZEWc7m3L3t517qUcYlUFqVpHY/kzHeUScq50VroyOQxd0CQhZoZjl/cUXQvgSgeW
	 eTZQFQOY9/xbGA9H8eeKQCUBJWSXGKlcI3+gx84io5QQV8B/QJbsV/wctB0AkNkJk0aty
	 uGn+NmKXPwrDDM8nhHIheJ6uA8IDG+Dz32zd0lOZba9UgdrDbjvlFkH0Q9b3a5R26J9ek
	 obl+m/GTuJEjQBXDNHaLOIuuSLv3n0nLMYmAgFdXsLUjvvVaqiL1AfNU9R0TnxfpuyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797426294;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3ob2QcHGCUB4AxOqiEUTPl3aJ3c/G6RTz7ge164D7L8=;
	b=ogoXhGqRYmoLCkN54bvBqk8ucGr59gn9div7BCTZxc9B13V13Wf1h+pSiBXfq+mfJtl6
	 yVP4rJeF6FDvjDVzW2SLbnGYImsBSN8EZ/vXasRX12P3Iksk0KA0v1Jf8cVxHDHzNN/ft
	 gKf7b84MDu5x5bDP4lw8vGDDAspq+DXH6QCT7TgpjsDjS2YO3XJjx/4BUkxvsfU8q8dU8
	 LHjKtwAfmZ1Yp32o3kKZTJ6KguCv9T1Beo2caTFq98LiuYzlN15jKvvA0Ax7TmvIgeeio
	 507ZWpJncTSfrxr1CwpIugLuI27WhdJ8VgFzDJtJZQ6TRUBs4e++YRf3mpdEF4v0kgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YGdunevA;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 940B3606A329
	for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 13:04:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 940B3606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YGdunevA
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4eb1151b3easo319883f8f.3
        for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 05:04:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797426292; x=1798031092; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3ob2QcHGCUB4AxOqiEUTPl3aJ3c/G6RTz7ge164D7L8=;
        b=YGdunevAcTSx0ik9h/o2omzsHsCFd5UqREhbQlt1onnT4zfRygHS9eH/y5PVXMGI+A
         8gyPt4aDCG4+cbyIHMYk9uwtDvran5y34DHjDURuRhl9WI0j/LeF8dkvLz848+7QE/5/
         JxNVxIY5U5Kq7eRKMwuYw79C7lSkFFaMO/uJr4pFpdUrRvBZvVu+tVQ19sPNaxiBT55g
         ae3Z6zobD4bJ9ksuxzNZQJEb7jIx6hLRxZbG+w1CPU089P/4xNyDGQxuBnOR7kvz/MV/
         3oeqRAhKvSDUaYI32fibRltOVAUS6pww011fhUBGERfLCHwtEDhCHSaTlRIaSNrwzPXo
         I4DQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797426292; x=1798031092;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3ob2QcHGCUB4AxOqiEUTPl3aJ3c/G6RTz7ge164D7L8=;
        b=u7N9c4/I74DM83Zewbv1yo3EMhhsf7hd4IrscJJdcL7TdrqTKmmiA/PS5Wnsbz4FDe
         ZOVn+Bs/vLerUC3rolCchRyrhIatQiGt3a2sKYgFp+E50nE+9L8WDKiiYUHOirfzF5cR
         Lv0cswv+EJSOowEohLlt8EHvfHWoqMpICMKqLUdnt8RgSvXydFu+DM++3lTeNppKuXE6
         kXpd6ZbrxsJaJlNs9QkQTkHxPC6gkJxDS0W5ToADoaTSvfcd6tB634gu3gIH+5JLsg5j
         wuh8qT40jLgGePWJ3p63xyQIg2fPsCFAHOQ7+07bRrHNQaJtip3MDuHcNIxR00GgtMre
         RQLA==
X-Gm-Message-State: AB4q+uFel0DhRwxu/H0U6XcBaf2rtQYHHDG6PacM9vTDdKDq+BsVs+5A
	2Ju1B98XTqFjhFPF/4mVLOeQ3g6Vrcv3DKwRwfDOKgG0SVp73Ixes0PyusZ6WLSg
X-Gm-Gg: AZFdTZe1jKsEGo8wDpA6qWqBGfR5NfsSOoVCgcIi+j01P+4hUsQBKkMb01AKjl3XYbB
	u1jtgEaZM2iodGtiQPpOXq4NsjYEtFYnbFS3jjx86hY3D0Y9wm8E4tiJX212KRCRryENTdep3tE
	aoyZttti/gIS30YYWoHVxx4Vz/QAmOvRswosdzOykemsK1L/onr/yy/RrJFY8PzlSCMD4qxPVWU
	XGfa/3tu96XpdCvVvZrykXcYvNpV6m6mdQ9icB8RC82s3uJhY1AA0DiqwPn0VYSpT0z6UzBJpR9
	kd8OmhuwNOWnjENzKf578l9VKFPziWzhBsZXRWzxIrtJu1+V9URDKZbecZjeC3xcfG1mX4aGZbi
	9bPzIw1UzOCr1d/yrEY2bAyNuvLP8jjBZ+4oQ0VKfRejqV6Ar8Pt/3rW7hEAc0tDvhRMnWiBsA5
	XRtRqHFbTQxHG5VgpbUv7uq6VOW5kEoo02oLNjK6TV0/CM68wgWql+MEDwBzgKCLIWn5L5EZJ8A
	bg6OPIODR2apPQLAPEjJlNRipiFp6i0u4FfWEABzwyawOiMxpSV/OCAVlks5xM5Cn+hf6+s4zY2
	k3mAnzkQ45mG9oSToMhmkxeZzbv/BfeqByVSA0qHS351qbbtA9JRnYbQh6CtekKKYE5Y/h/98ti
	2kMdDXTSHFc7AqVE=
X-Received: by 2002:a05:6000:1848:b0:4cd:b144:5cfc with SMTP id ffacd0b85a97d-4ea7ff10737mr4423769f8f.33.1797426291821;
        Wed, 16 Dec 2026 05:04:51 -0800 (PST)
Received: from localhost.localdomain ([2a04:ee41:4:b2de:1ac0:4dff:fe0f:3782])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89e640sm5590294f8f.16.2026.12.16.05.04.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 05:04:51 -0800 (PST)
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
Subject: [PATCH bpf-next v5 4/5] libbpf: Take only functions of a module for a module glob
Date: Wed, 16 Dec 2026 13:16:39 +0000
Message-ID: <20261216131642.27619-5-a.s.protopopov@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216131642.27619-1-a.s.protopopov@gmail.com>
References: <20261216131642.27619-1-a.s.protopopov@gmail.com>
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
index 84f51ed00fd5..28e6eaeff5e3 100644
--- a/tools/lib/bpf/libbpf.c
+++ b/tools/lib/bpf/libbpf.c
@@ -9741,12 +9741,13 @@ static int bpf_object__sanitize_maps(struct bpf_object *obj)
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
@@ -9758,28 +9759,30 @@ static int libbpf_kallsyms_parse(kallsyms_cb_t cb, void *ctx)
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
@@ -13424,7 +13427,7 @@ static int avail_func_cmp(const void *a, const void *b)
 }
 
 static int avail_kallsyms_cb(unsigned long long sym_addr, char sym_type,
-			     const char *sym_name, void *ctx)
+			     const char *sym_name, const char *sym_mod, void *ctx)
 {
 	struct avail_kallsyms_data *data = ctx;
 	struct kprobe_multi_resolve *res = data->res;
@@ -13942,12 +13945,63 @@ bool btf_type_is_traceable_func(const struct btf *btf, const struct btf_type *t)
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
@@ -13956,7 +14010,6 @@ collect_btf_func_ids_by_glob(const struct btf *btf, const char *pattern, __u32 *
 	for (type_id = 1; type_id < nr_types; type_id++) {
 		const struct btf_type *t = btf__type_by_id(btf, type_id);
 		const char *name;
-		int err;
 
 		if (btf_kind(t) != BTF_KIND_FUNC)
 			continue;
@@ -13973,27 +14026,42 @@ collect_btf_func_ids_by_glob(const struct btf *btf, const char *pattern, __u32 *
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
@@ -14009,6 +14077,7 @@ static int collect_func_ids_by_glob(const struct bpf_program *prog, const char *
 			goto cleanup;
 		}
 		btf = mod->btf;
+		mod_name = mod->name;
 		pattern = sep + 1;
 	} else {
 		/* Program is loaded for kernel module. */
@@ -14019,7 +14088,7 @@ static int collect_func_ids_by_glob(const struct bpf_program *prog, const char *
 		btf = obj->btf_vmlinux;
 	}
 
-	err = collect_btf_func_ids_by_glob(btf, pattern, ids);
+	err = collect_btf_func_ids_by_glob(btf, mod_name, pattern, ids);
 
 cleanup:
 	bpf_object_cleanup_btf(obj, false);
