Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796952828;
	b=moV+nKF25K8TJMlPiAR8dY/POba5dLyXI3Pz6RnGzSiYQDxRM3fLv3qVWQsGk5B4e4iM
	 5u4d2G5UjSuV16ErURPFLnpwWorSniucz6CUSGDTtvkoX3damFSw0cyK+aDuN3s0hgh3d
	 CjYreWzZc5TtxU8e6hqP70pIfme6KRDKxQYD6UybZZZfLrxj1E/kHWfScbWmM4hrbRSKF
	 AbhCESRYJCYnnvplZcB7kbcqWC4AdLv33Hm9vWfU/F+QBhw0JjhdAmEkSttYIbWfp3v91
	 VpyMFehpD03BBhi7fWLY/YKSx10SBecRI+tM9M8o5L0c0a12pRa4NCzcSh2s3con11w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796952828;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=9w8wt8xr9jzzaepazKSBXUbYFe7g42PJq9iM/4bU+i4=;
	b=5dV3gGXrPQtCZKSr3+OGAE53PL1KsFk97iblY8cX0vOVp6St0Vij4Me2K1vY+Ke8Ds02
	 6S3+9lwu/wz/YLrQ3eFchzaURv2Yo5Lwz4z3bkDASjeDrSBP7NwS33trRpy9Ty1M2cqiG
	 62xYNF8fFflOVyIaxzJSf3zJylInmvunsud1rkUbZsOuveG7zyBq8NGA2zjs3+ND6FxYM
	 5Ju3z3gTVKb0nojiCSgt2ofSfP8xB6b+PolzyLiV/YkERLVCxq/k//wl2cqNnXqs+Syb4
	 eJHOKew+eChdWDWeXDbx8GQwqO8cayr1D+lBSHsScfV9B3j8ebXGT+Dde8XKALS9h5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--wusamuel.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kg7Bk9Ez;
	arc=none smtp.remote-ip=209.85.160.71
Received: from mail-oa1-f71.google.com (mail-oa1-f71.google.com [209.85.160.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1039F606A331
	for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 01:33:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1039F606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--wusamuel.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kg7Bk9Ez
Received: by mail-oa1-f71.google.com with SMTP id 586e51a60fabf-492f39f29c4so262169fac.1
        for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 17:33:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796952827; x=1797557627; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9w8wt8xr9jzzaepazKSBXUbYFe7g42PJq9iM/4bU+i4=;
        b=kg7Bk9EzOAXgixn7Kq5+97vsMV5ExeZnLZDRv2i4T0axJobHiGex8Xw+u8w6Kq+RX4
         IKrHiSk95rNo9JhGr6pr8a5WVNCKOIjG0tFgNnaM3xzCHagr0ojsIVHEG8A+pyMKNuC5
         GXQHZKaKVoA7xvE2wIz093u8Kchf3zeQeGHxKpHV2xwwCkHDLLhU2tBui81sccGrmeGF
         RQ1S83Oo7LpdNL4bFOJGaAtCsKF4Q2tD1ZJ+EIC2pc8ihkIKn/yrGq4EVoe0Xf0wP9ln
         q3EdmPy1+9QX+96oyLPIM/TKlpr+8Q5rL5THc5Qp0XAijxpJgmIC4aVVY0/dvmuFlRsh
         9FCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796952827; x=1797557627;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9w8wt8xr9jzzaepazKSBXUbYFe7g42PJq9iM/4bU+i4=;
        b=iIkN7UK8WSTCqbCZLNMhuJ4uw5MRhoJGSKPVK3dnfqTwJVQVYZ7Wc+TDwCvMN7osoH
         27kpgVYN4Q6Vk8F5oHI2j7XRcioOnmC4AV51fPE/uGYXIvvKA40ROi9RPEugORAIl20V
         zUxPtbgLW9hZpnPBZx4y0DuPMIAV9DJMRNptrtQYXXI3Mi9OCt4bEmaPgoS9tLop+iKU
         4Mdwtn3bYnL0xZOzm0USApdZOvHV1lQIaFnt4vgT4WppLfS1iQ49ZFAdivKIiIKjevBG
         veqe6CI0d6eoSX/BttqhvBkt+TDqZtCdOoWGLkvpUYT3HYDLdt7gUrzMYzCB/9iXbyTo
         SMkA==
X-Forwarded-Encrypted: i=1; AL+hErENwJlSfzSolUw98tnKxNV/L25Sf97jiWCFRdfas/RYRZowRoj95pg3l703ggChirBPans=@vger.kernel.org
X-Gm-Message-State: AB4q+uEV0vJBgkxcA+M2sZZUoi/idM2F6zC6+EphjlX5bKFtsVHIEe8Q
	fCiArNigLvemh9ikPqmchCSJ2rJumlb++Nwa32p8YjEsWN6YFwgDTUXuks6bJq0DCBiQWPbLihT
	Mn37YCCuQLhZn8Q==
X-Received: from oatr28-n1.prod.google.com ([2002:a05:6870:739c:10b0:4f6:c50:6194])
 (user=wusamuel job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6871:329c:b0:48f:e107:8e47 with SMTP id 586e51a60fabf-4fac4d33297mr957144fac.40.1796952826714;
 Thu, 10 Dec 2026 17:33:46 -0800 (PST)
Date: Thu, 10 Dec 2026 17:32:14 -0800
In-Reply-To: <20261211013215.2443888-10-wusamuel@google.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261211013215.2443888-10-wusamuel@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261211013215.2443888-12-wusamuel@google.com>
Subject: [PATCH v5 2/8] module: Add module_kallsyms_query_name()
From: Samuel Wu <wusamuel@google.com>
To: Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Alexei Starovoitov <ast@kernel.org>, 
	Daniel Borkmann <daniel@iogearbox.net>, John Fastabend <john.fastabend@gmail.com>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	Luis Chamberlain <mcgrof@kernel.org>, Petr Pavlu <petr.pavlu@suse.com>, 
	Daniel Gomez <da.gomez@kernel.org>, Sami Tolvanen <samitolvanen@google.com>, 
	Aaron Tomlin <atomlin@atomlin.com>, Alexander Viro <viro@zeniv.linux.org.uk>, 
	Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>
Cc: Samuel Wu <wusamuel@google.com>, kernel-team@android.com, 
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	linux-doc@vger.kernel.org, bpf@vger.kernel.org, linux-modules@vger.kernel.org, 
	linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

KALLSYMS_QUERY_BY_NAME, added later in this series, needs to find a
symbol name or prefix across module symbols in one pass.
module_get_kallsym() walks the module list from the head and runs an
export bsearch() for every symbol index.

Add module_kallsyms_query_name(), and put the shared query struct in
linux/kallsyms.h, so we have a more efficient linear walk.

Reviewed-by: Petr Pavlu <petr.pavlu@suse.com>
Acked-by: Andrii Nakryiko <andrii@kernel.org>
Signed-off-by: Samuel Wu <wusamuel@google.com>
---
 include/linux/kallsyms.h | 10 +++++++
 include/linux/module.h   | 13 +++++++++
 kernel/module/kallsyms.c | 57 ++++++++++++++++++++++++++++++++++++++++
 3 files changed, 80 insertions(+)

diff --git a/include/linux/kallsyms.h b/include/linux/kallsyms.h
index d5dd54c53ace..58958e4ef182 100644
--- a/include/linux/kallsyms.h
+++ b/include/linux/kallsyms.h
@@ -24,6 +24,16 @@
 struct cred;
 struct module;
 
+/*
+ * Exact or prefix name query, optionally filtered to one module.
+ * Callers select "vmlinux" separately instead of passing it in modname.
+ */
+struct kallsyms_name_query {
+	const char *name;
+	size_t cmp_len;		/* bytes to compare; includes NUL if exact */
+	const char *modname;	/* module name, or NULL for any module */
+};
+
 static inline int is_kernel_text(unsigned long addr)
 {
 	if (__is_kernel_text(addr))
diff --git a/include/linux/module.h b/include/linux/module.h
index 76f4f3596477..b5ea9698cea9 100644
--- a/include/linux/module.h
+++ b/include/linux/module.h
@@ -42,6 +42,7 @@ struct modversion_info {
 
 struct module;
 struct exception_table_entry;
+struct kallsyms_name_query;
 
 struct module_kobject {
 	struct kobject kobj;
@@ -978,6 +979,10 @@ int lookup_module_symbol_attrs(unsigned long addr,
  */
 int module_get_kallsym(unsigned int symnum, unsigned long *value, char *type,
 		       char *name, char *module_name, int *exported);
+int module_kallsyms_query_name(unsigned int *symnum,
+			       const struct kallsyms_name_query *q,
+			       unsigned long *value, char *name,
+			       char *module_name);
 
 /* Look for this name: can be of form module:name. */
 unsigned long module_kallsyms_lookup_name(const char *name);
@@ -1016,6 +1021,14 @@ static inline int module_get_kallsym(unsigned int symnum, unsigned long *value,
 	return -ERANGE;
 }
 
+static inline int module_kallsyms_query_name(unsigned int *symnum,
+					     const struct kallsyms_name_query *q,
+					     unsigned long *value, char *name,
+					     char *module_name)
+{
+	return -ENOENT;
+}
+
 static inline unsigned long module_kallsyms_lookup_name(const char *name)
 {
 	return 0;
diff --git a/kernel/module/kallsyms.c b/kernel/module/kallsyms.c
index 1ff8ce857d92..3f0edbce43be 100644
--- a/kernel/module/kallsyms.c
+++ b/kernel/module/kallsyms.c
@@ -406,6 +406,63 @@ int module_get_kallsym(unsigned int symnum, unsigned long *value, char *type,
 	return -ERANGE;
 }
 
+/**
+ * module_kallsyms_query_name - Query a module symbol by name or prefix
+ * @symnum: in: index to start at; out: index of the match. The index
+ *          counts the symbols of the searched modules in list order.
+ * @q: name query; if @q->modname is set, only that module is searched
+ * @value: set to the symbol address
+ * @name: set to the symbol name (KSYM_NAME_LEN bytes)
+ * @module_name: set to the module name (MODULE_NAME_LEN bytes)
+ *
+ * Undefined (SHN_UNDEF) symbols are skipped.
+ *
+ * Return: 0 on a match, or -ENOENT.
+ */
+int module_kallsyms_query_name(unsigned int *symnum,
+			       const struct kallsyms_name_query *q,
+			       unsigned long *value, char *name,
+			       char *module_name)
+{
+	unsigned int start = *symnum;
+	unsigned int sym_base = 0;
+	struct module *mod;
+
+	guard(rcu)();
+	list_for_each_entry_rcu(mod, &modules, list) {
+		struct mod_kallsyms *kallsyms;
+		unsigned int i = 0;
+
+		if (mod->state == MODULE_STATE_UNFORMED)
+			continue;
+		if (q->modname && strcmp(q->modname, mod->name))
+			continue;
+
+		kallsyms = rcu_dereference(mod->kallsyms);
+		if (start > sym_base)
+			i = start - sym_base;
+		for (; i < kallsyms->num_symtab; i++) {
+			const Elf_Sym *sym = &kallsyms->symtab[i];
+			const char *symname = kallsyms_symbol_name(kallsyms, i);
+
+			if (sym->st_shndx == SHN_UNDEF)
+				continue;
+			if (strncmp(symname, q->name, q->cmp_len))
+				continue;
+
+			*value = kallsyms_symbol_value(sym);
+			strscpy(name, symname, KSYM_NAME_LEN);
+			strscpy(module_name, mod->name, MODULE_NAME_LEN);
+			*symnum = sym_base + i;
+			return 0;
+		}
+		if (q->modname)
+			break;
+		sym_base += kallsyms->num_symtab;
+	}
+	return -ENOENT;
+}
+
 /* Given a module and name of symbol, find and return the symbol's value */
 static unsigned long __find_kallsyms_symbol_value(struct module *mod, const char *name)
 {
-- 
2.56.1.987.g2ec0ab4260-goog

