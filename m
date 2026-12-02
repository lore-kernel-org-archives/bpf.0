Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796170528;
	b=1gUoddYBmubv+40SyatpaB87To0cW00HHC+NsBLAv2N8dRzN/7BBmyY02XLitRQq/lTH
	 pFkBb6Z/7+Cmbx3laCOGliggoius7AsOOfXfe28HHscDxfj2zA4AX/CN8k69SH3wqr1Sq
	 r7VN64wJUDqYv9mrn3MYWvDUXxV67sRZMCj4xnwMb8Rkpy2QTty3h4YxYa94Q8+tVUSsr
	 u46MaAVP/NZWUuuNm9nPbTYXnZBrLwm612kUWf3+Aka04f/GZTzK7Q6MQVcFHsVr+jbYO
	 eq0Qhopj4FdYP5M47AP9Uh2Vff36aAgO8b1Sc+0DOrL756J4++3Xc8ZMHNhrYXKhVbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796170528;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=+YO74jUsRJeU0v9iw2EfH1hYPiD14M5RZd7IgkhTETY=;
	b=hKwCr7x2UG9r/wFRGZxYB6nYzbMalob7k9QzgfXUap4q+z3fEMlQmq3TFCAOawjeTcK8
	 G0TkwfbmOFJHAxx0NXDHFuxeS78ItoLWbsN0RmgOr1Cfk53p9I22ciGFB839Bz03Otjoa
	 JG7hfHFzTJKguUXI1fUYp52MOesl2nyIU6JScZEER5F/sRcIW7oLT25fHR3T/7LujsEC0
	 pdgLvrqiNAT6cmtiVMKoQMFla/0g99vsmN1SILH80jnc1SOLKh/V0Ih8B0YT0kFxKzKSF
	 Jngp5rT7DJGsveNBZKApJFqhyhiy7AVjK9aH683f6AWbQazyj1J6TSVFmdAnxmrKHeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--wusamuel.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Tkr5QORA;
	arc=none smtp.remote-ip=209.85.161.70
Received: from mail-oo1-f70.google.com (mail-oo1-f70.google.com [209.85.161.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A22DD606A32A
	for <bpf@vger.kernel.org>; Wed,  2 Dec 2026 00:15:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A22DD606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--wusamuel.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Tkr5QORA
Received: by mail-oo1-f70.google.com with SMTP id 006d021491bc7-71acf48ae14so11631555eaf.0
        for <bpf@vger.kernel.org>; Tue, 01 Dec 2026 16:15:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796170526; x=1796775326; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+YO74jUsRJeU0v9iw2EfH1hYPiD14M5RZd7IgkhTETY=;
        b=Tkr5QORAllLI7hqzWuJkdNDjW63IgNsFz5VsPHiK77KFyKqyV7ovYIgZxatwwrMt7M
         rDNlQQD4m/2Lg8vxZmmY66ioAcX5Tinbnl4Y5ybyZNMoTw3wA5Ryepi3+UwvuNgc7mbF
         WYqSg7nzcqbCFSEJG23QpFZ2CMJZTsFoXB+xTX7H1TTltJFNZphxdXW64+NHJwh1r5XV
         AWn5x5JMKjIBPqUv87neuAKQQfcMBBcCKrfgBJRRHmq0tCjs56nSfbTLkRD455EAEE7j
         Pesam3hcpFwHfeKlk02Z32K/fiFeAuEl5yeQQBvXr2MGuWzr+d6GNBtPzQlq8buiUbOf
         R+bw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796170526; x=1796775326;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+YO74jUsRJeU0v9iw2EfH1hYPiD14M5RZd7IgkhTETY=;
        b=O5dBhyF3ebOPORwIg3ixs/GjxEWEWd9ISL7vhMACHPnqbJt5zGItme8Oxu3mYrGufl
         2lwrSdlTw1eC8GPAuZo4dD7OdartpahVZiajctCk++e+qo9SfISf6NpqEpqmINnXL8YG
         NvQY1IQr1pDDpFxy1viTk5LALebLHiuPFoz6k/snrENbFlTIGWyuIQKZrFvO1dSeNZ/K
         J7T/TgNqu5u4yUkvW29FG3HHTFRHeEoYyvsjb5IRFSCoHW7eC7t3t0Hn5mUP2GWUaKuf
         ZdFI3bkwZDf9XrteEYRy6f7jGYTKGqxue0YdyYebP9BuFx8c/Mv2V2kBWlLzaCy+BhK1
         iwhg==
X-Forwarded-Encrypted: i=1; AL+hErHVvVFtJTemEuyB8Q3H5fUKWKh78tbyMYb1fM4xYhoLzNaHbiNDKHGGaxXoqXYX7fggR/I=@vger.kernel.org
X-Gm-Message-State: APuU4Z9JHgECaPGFj7f5IAG9Yl4xFIb8HHho+Pjhe9RLbE8lJxV6g+WN
	2Ha04m6lPWfmokZARYDh59FgebUrRizWoSzcLAumQvDfnqQCYIEAC14v6aOq4SwIX3yoIFmxwwP
	wMH/G7EBacQKEYQ==
X-Received: from oaca6.prod.google.com ([2002:a05:6870:d186:b0:49e:5a8:3cb6])
 (user=wusamuel job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:4a16:b0:71a:e73d:afbc with SMTP id 006d021491bc7-71b395bd931mr26742551eaf.67.1796170526366;
 Tue, 01 Dec 2026 16:15:26 -0800 (PST)
Date: Tue,  1 Dec 2026 16:13:43 -0800
In-Reply-To: <20261202001344.2721429-12-wusamuel@google.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261202001344.2721429-12-wusamuel@google.com>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261202001344.2721429-14-wusamuel@google.com>
Subject: [PATCH bpf-next v4 02/10] module: Add module_kallsyms_query_name()
From: Samuel Wu <wusamuel@google.com>
To: Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Alexei Starovoitov <ast@kernel.org>, 
	Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, 
	Eduard Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>, 
	Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	John Fastabend <john.fastabend@gmail.com>, Luis Chamberlain <mcgrof@kernel.org>, 
	Petr Pavlu <petr.pavlu@suse.com>, Daniel Gomez <da.gomez@kernel.org>, 
	Sami Tolvanen <samitolvanen@google.com>, Aaron Tomlin <atomlin@atomlin.com>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>, 
	Nathan Chancellor <nathan@kernel.org>, Nick Desaulniers <ndesaulniers@google.com>, 
	Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>
Cc: david.laight.linux@gmail.com, akpm@linux-foundation.org, pmladek@suse.com, 
	Samuel Wu <wusamuel@google.com>, kernel-team@android.com, linux-kernel@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, linux-doc@vger.kernel.org, bpf@vger.kernel.org, 
	linux-modules@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	llvm@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

KALLSYMS_QUERY_BY_NAME, added later in this series, needs to find a
symbol name or prefix across module symbols in one pass.
module_get_kallsym() walks the module list from the head and runs an
export bsearch() for every symbol index.

Add module_kallsyms_query_name(), and put the shared query struct in
linux/kallsyms.h, so we have a more efficient linear walk.

Reviewed-by: Petr Pavlu <petr.pavlu@suse.com>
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
2.56.1.911.g883d8bcb20-goog

