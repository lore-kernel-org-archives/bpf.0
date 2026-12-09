Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796850419;
	b=hcqpube8yj7j7uGHwKKCz3R+if59bm5Sd5yA1JWJ0Hgzr25d/Tb7+s/MACYBX2LOm/BU
	 bACXifmbt49oIu2nKmo1iFc591+qLSBUN3dUxN3z1F6LKGDhCtkKevRhiDmwCuJeuCsTZ
	 u5BkJ677ziQhsrA00yktktwKJ2BZIs+JzBx+8FXFnNFazdepycJEcbVjj6LBcxiGyPcv+
	 rlm6asjtzzIWZfNrDp5JD02r3Dc6qhjy8AC3YSy6YAPrJgV9RB6T6Yp5hG3yn8JeUzKf0
	 57vgwCZwOTNmzUHEKr8FARSd/vDfgOqYFF8Sx5wELKZYIeIl89J6LnT34hhMUw1vdHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796850419;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=vyAhqNUYevudygmPrvFe1/InXCLa9laz7EaCfe8ufvg=;
	b=da/Zbp08WHxkIFTz38DPuNAzOt1+eaMYr2p8YTNxXXVIIG3uxcOK9nDZiajlY5BSlrW6
	 bF8psgYcMdYulgIp6jLXKzLz60spCZIwENIpX46Um2X5O7FGp3IKrVxpRElzexDEAsgwO
	 AZdImwFReAwRzsneMa/2kSawCuJKG6DFVZSuvgYnnl5fWEmOHYg4/xcG/GssDpOsbUg14
	 AV1SZsUnakjA76ZYsZ6QX6KUztPUnLRrUggn7PjlApKMOgvaOUrrS7Bw7mYre1cz/2KbG
	 fWCaUeHhj9TIn5DtQ58n9iEtQx68S5qi6dsf8zoxvXngO/yI+rhHIyIH1ZmFd6rFvAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=etsalapatis.com;
	spf=pass smtp.mailfrom=etsalapatis.com;
	dkim=pass header.d=etsalapatis.com header.i=@etsalapatis.com header.a=rsa-sha256 header.s=google header.b=r9AT1oVY;
	arc=none smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31449606A335
	for <bpf@vger.kernel.org>; Wed,  9 Dec 2026 21:06:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31449606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=etsalapatis.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=etsalapatis.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=etsalapatis.com header.i=@etsalapatis.com header.a=rsa-sha256 header.s=google header.b=r9AT1oVY
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3b520f1604fso771764a91.2
        for <bpf@vger.kernel.org>; Wed, 09 Dec 2026 13:06:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=etsalapatis.com; s=google; t=1796850418; x=1797455218; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vyAhqNUYevudygmPrvFe1/InXCLa9laz7EaCfe8ufvg=;
        b=r9AT1oVYuI0SA09iwUawMeSUtICImWjO+NCEHwId42Vc2WT4BWmQY94fXSEZZAvNZ5
         q4RDDNSwykgsiUTfyXZIhGWpFQcjjBteZALmRvdVB8fVxO3wEZbpYoXLPNGKFqE/EfVA
         P+Odaynk3DXHnLUYplaBdJaQE/KmR/WXjct07MjiHgl12v9KdPGYAcIWNQamKkiPJRPg
         kyk1XdreXlj3od1iqCw7OWOAs7ZMvZlcQzAiCCWCVHlnIoPK/W1REQisFAckO45PQYuW
         US/0/xycghNDa/CCJob7Ckz74eH5LKSJmj4DluySBJ9yTBFRAlfxIV4xeWSm9pojqC2G
         /kEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796850418; x=1797455218;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vyAhqNUYevudygmPrvFe1/InXCLa9laz7EaCfe8ufvg=;
        b=ABKRD6sRzFCLGAp9b9Nch2K11VScbBZIqfqDsde55hn+HIgTcA95gRA+w6xBiBpsuh
         B3cm6cp4VxuQPRaW2Mm04/UsAVXdG9u1nUoM4jjmVrQnUFnRJt9dUu7EWcnoOWHBdCwq
         5dWo4wLzbDxCvk/myAJdiPwhAh7Kb0a36rKRCk8e4ITY3bTw3pCGgKiT+vTGckWPvwqM
         XvaRhYPXmSU7WlO7LX5HEMTYQtQG8NZdxdahsG1qfBwjSdI9/PoW3QR5R/lYdz91I30c
         NhL86ofQxjzpUpIQCecZRoo060k4Xa1pYRfn8ZyxLtUw5tZeK1N9qCyL9WAkQt2cbXnX
         Jfgw==
X-Gm-Message-State: AB4q+uFhI1zoKvW3sUce7rlnFUpRVGWUCl35jsDKswA3yWrJ9HHusSEY
	y29sivzTiYHCXm4d7gpXcw9RKWE1AXUVlBaDjpkKqoFiDCqsTktWStuahhzaC7FRC/f4xyNB2PP
	xQ8NM
X-Gm-Gg: AZFdTZeDhx04iQHo1bKQJRBqKf8kIXuywlvmdHKwOWxr33sNnpOdM5ed+/+bQ2j4Xz9
	Xy/bpg46UX3MHWGzLKEUl01sxYRoRBIlAcuihPiXlVSTGQnVtdHui1Z3dLQqWVB9RnL5osgdnKv
	vR2T6s7/Gd+Kmtp7tRKRjlrQFa/If9pu0GwR5UxWnemP97J6M9UrSFz/586uIAG1jZQIpesun+L
	TQtiUiUTzBizFMT/P3TTeE+iNLp1LVWB0/6jB6hA+wEZEM568f2JOC06xpV8wm5JMxtAdAPn1/c
	+3uV4lfAb7J2kRybhHzL3lnEDpHmJw1X5N9sYyZGBPKxBeJpAYtuXW4j/l20+QLZqZzHzCibA4s
	tbrYndq+o6xAfiaJfWM08QpzWsawnadc7JE9y2yJg40CH9yc3PQ7z/KQCpNfgyZiC1ntBCI6W3O
	CzlVkEfFYmOoLPmRxGdi8ctyG8gxWiYkgKBED+CzJpL64Z1JHRpLwwBJajKv65l0vRIejRnsOJw
	iLJON5u5pP01G//4+GNnMno8g1nlYT0/DISgqpCkfYzfFsx0goI5QJceZhMJGrKmW3m+e+BLNDu
	p7w5gicYpaIZVPrTofi0CTQUaEuvPpH9dpgrON0CF3VXp9ts365+sbeyHWG8s+qqG4zXxJUpBme
	hPlQukkHTC2pllKS4bzNyN0s6d1kk
X-Received: by 2002:a17:90a:f94f:b0:3b0:9bfa:72b1 with SMTP id 98e67ed59e1d1-3b86f36147bmr4929023a91.49.1796850418534;
        Wed, 09 Dec 2026 13:06:58 -0800 (PST)
Received: from alpine05.ht.home (107-190-31-93.cpe.teksavvy.com. [107.190.31.93])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8a05289f6sm173105a91.3.2026.12.09.13.06.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 13:06:58 -0800 (PST)
From: Emil Tsalapatis <emil@etsalapatis.com>
To: bpf@vger.kernel.org
Cc: ast@kernel.org,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	daniel@iogearbox.net,
	peterz@infradead.org,
	linux-kernel@vger.kernel.org,
	Emil Tsalapatis <emil@etsalapatis.com>
Subject: [PATCH bpf-next 2/2] bpf: Speed up kallsyms dumps
Date: Wed,  9 Dec 2026 21:06:53 +0000
Message-ID: <20261209210653.7460-3-emil@etsalapatis.com>
X-Mailer: git-send-email 2.54.1
In-Reply-To: <20261209210653.7460-1-emil@etsalapatis.com>
References: <20261209210653.7460-1-emil@etsalapatis.com>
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

BPF kallsyms dumps scan the symbol list from its head for each entry,
making a full dump quadratic on the number of BPF symbols.

Keep an address cursor in each iterator and find the next symbol with a
lower-bound search of the existing latch tree. A sequential dump takes
O(N log N) and emits BPF symbols in address order.

Signed-off-by: Emil Tsalapatis <emil@etsalapatis.com>
---
 include/linux/filter.h | 20 ++++++++++++---
 kernel/bpf/core.c      | 55 +++++++++++++++++++++++++++++++++---------
 kernel/kallsyms.c      |  9 ++++---
 3 files changed, 65 insertions(+), 19 deletions(-)

diff --git a/include/linux/filter.h b/include/linux/filter.h
index e7395cf00e6f..7f9c7d733bab 100644
--- a/include/linux/filter.h
+++ b/include/linux/filter.h
@@ -1647,6 +1647,17 @@ bpf_run_sk_reuseport(struct sock_reuseport *reuse, struct sock *sk,
 }
 #endif
 
+struct bpf_kallsym_cursor {
+	loff_t pos;
+	unsigned long addr;
+};
+
+static inline void bpf_kallsym_cursor_reset(struct bpf_kallsym_cursor *cursor)
+{
+	cursor->pos = -1;
+	cursor->addr = 0;
+}
+
 #ifdef CONFIG_BPF_JIT
 extern int bpf_jit_enable;
 extern int bpf_jit_harden;
@@ -1783,8 +1794,8 @@ static inline bool bpf_jit_kallsyms_enabled(void)
 int bpf_address_lookup(unsigned long addr, unsigned long *size,
 		       unsigned long *off, char *sym);
 bool is_bpf_text_address(unsigned long addr);
-int bpf_get_kallsym(unsigned int symnum, unsigned long *value, char *type,
-		    char *sym);
+int bpf_get_kallsym(struct bpf_kallsym_cursor *cursor, loff_t pos,
+		    bool first, unsigned long *value, char *type, char *sym);
 struct bpf_prog *bpf_prog_ksym_find(unsigned long addr);
 
 void bpf_prog_kallsyms_add(struct bpf_prog *fp);
@@ -1836,8 +1847,9 @@ static inline bool is_bpf_text_address(unsigned long addr)
 	return false;
 }
 
-static inline int bpf_get_kallsym(unsigned int symnum, unsigned long *value,
-				  char *type, char *sym)
+static inline int
+bpf_get_kallsym(struct bpf_kallsym_cursor *cursor, loff_t pos,
+		bool first, unsigned long *value, char *type, char *sym)
 {
 	return -ERANGE;
 }
diff --git a/kernel/bpf/core.c b/kernel/bpf/core.c
index d9d6e2b7db3b..2dfcec0f05e7 100644
--- a/kernel/bpf/core.c
+++ b/kernel/bpf/core.c
@@ -943,6 +943,23 @@ static const struct latch_tree_ops bpf_tree_ops = {
 	.comp	= bpf_tree_comp,
 };
 
+static int bpf_tree_comp_start(void *key, struct latch_tree_node *n)
+{
+	unsigned long addr = (unsigned long)key;
+	unsigned long start = bpf_get_ksym_start(n);
+
+	if (addr < start)
+		return -1;
+	if (addr > start)
+		return 1;
+	return 0;
+}
+
+static const struct latch_tree_ops bpf_tree_start_ops = {
+	.less	= bpf_tree_less,
+	.comp	= bpf_tree_comp_start,
+};
+
 static DEFINE_SPINLOCK(bpf_lock);
 static LIST_HEAD(bpf_kallsyms);
 static struct latch_tree_root bpf_tree __cacheline_aligned;
@@ -1107,28 +1124,44 @@ const struct exception_table_entry *search_bpf_extables(unsigned long addr)
 	return e;
 }
 
-int bpf_get_kallsym(unsigned int symnum, unsigned long *value, char *type,
-		    char *sym)
+int bpf_get_kallsym(struct bpf_kallsym_cursor *cursor, loff_t pos,
+		    bool first, unsigned long *value, char *type, char *sym)
 {
+	struct latch_tree_node *node;
+	unsigned long addr = 0;
 	struct bpf_ksym *ksym;
-	unsigned int it = 0;
 	int ret = -ERANGE;
 
 	if (!bpf_jit_kallsyms_enabled())
 		return ret;
 
-	rcu_read_lock();
-	list_for_each_entry_rcu(ksym, &bpf_kallsyms, lnode) {
-		if (it++ != symnum)
-			continue;
+	/* Start at zero for the first position, otherwise resume the walk. */
+	if (first)
+		goto lookup_ready;
 
-		strscpy(sym, ksym->name, KSYM_NAME_LEN);
+	addr = cursor->addr;
+	switch (pos - cursor->pos) {
+	case 0: /* Retry the saved address. */
+		break;
+	case 1: /* Select a start address strictly after the saved one. */
+		/* Wraparound impossible, BPF JIT symbols always < ULONG_MAX. */
+		addr++;
+		break;
+	default:
+		return -ERANGE;
+	}
 
-		*value = ksym->start;
+lookup_ready:
+	rcu_read_lock();
+	node = latch_tree_find_ge((void *)addr, &bpf_tree, &bpf_tree_start_ops);
+	if (node) {
+		ksym = container_of(node, struct bpf_ksym, tnode);
+		strscpy(sym, ksym->name, KSYM_NAME_LEN);
+		cursor->pos = pos;
+		cursor->addr = ksym->start;
+		*value = cursor->addr;
 		*type  = BPF_SYM_ELF_TYPE;
-
 		ret = 0;
-		break;
 	}
 	rcu_read_unlock();
 
diff --git a/kernel/kallsyms.c b/kernel/kallsyms.c
index aec2f06858af..c1d27c3f828e 100644
--- a/kernel/kallsyms.c
+++ b/kernel/kallsyms.c
@@ -603,6 +603,7 @@ struct kallsym_iter {
 	char module_name[MODULE_NAME_LEN];
 	int exported;
 	int show_value;
+	struct bpf_kallsym_cursor bpf_cursor;
 };
 
 static int get_ksymbol_mod(struct kallsym_iter *iter)
@@ -640,18 +641,17 @@ static int get_ksymbol_ftrace_mod(struct kallsym_iter *iter)
 
 static int get_ksymbol_bpf(struct kallsym_iter *iter)
 {
+	bool first = iter->pos == iter->pos_ftrace_mod_end;
 	int ret;
 
 	strscpy(iter->module_name, "bpf", MODULE_NAME_LEN);
 	iter->exported = 0;
-	ret = bpf_get_kallsym(iter->pos - iter->pos_ftrace_mod_end,
-			      &iter->value, &iter->type,
-			      iter->name);
+	ret = bpf_get_kallsym(&iter->bpf_cursor, iter->pos, first,
+			      &iter->value, &iter->type, iter->name);
 	if (ret < 0) {
 		iter->pos_bpf_end = iter->pos;
 		return 0;
 	}
-
 	return 1;
 }
 
@@ -689,6 +689,7 @@ static void reset_iter(struct kallsym_iter *iter, loff_t new_pos)
 	iter->name[0] = '\0';
 	iter->nameoff = get_symbol_offset(new_pos);
 	iter->pos = new_pos;
+	bpf_kallsym_cursor_reset(&iter->bpf_cursor);
 	if (new_pos == 0) {
 		iter->pos_mod_end = 0;
 		iter->pos_ftrace_mod_end = 0;
-- 
2.54.1

