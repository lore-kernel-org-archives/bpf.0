Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796952845;
	b=LTw34GCpHxYtXn5RVfnUcHBgTZQqe2hxVrisgFKgvWpw3lraThezqZ1Q1+JzEnbckNCx
	 g2oKRtZvFVt32A8p9cXEwNjqdlC5oMSQ5Sre6xZoqTiEubKzuuUaNQS2TPixqPQLYDywx
	 mTQNUWdv91cSWqcYKmHFrXB25GkuZdMXk4JLxvs4isEXtd/wAOZ+/hKaEZpQKlma9wGRe
	 zzDFHF66FsVwDh7Y8zrajzB8LCcQnshDsX0hTFmVb8FOATFzEWLYlszfYcPgTYllJ9o+L
	 0Ui2fZLmNaYZefXrU37DcqZF79ncDC6T2NE5QHfmESmF/9W3gVV0OBs+2WOmh8GBEgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796952845;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=uxOaKsHrkUXb4R5jZSp0IPW1IQm0JP8lN3IumZ/ejeU=;
	b=TVqd/yGZxhhiAq9rHyggeRWNHyYHTLlUH9ODRLGekIiM4q4ZORrJjDIADA4ZFcQ5BxCE
	 oB9pJOR5Muu0rXRkNDJMgrTmAPdlzCuYw36ilZUOaQk3PHmYpLrp+UFUvkocoeEntyu9+
	 nXmE2vIv/RrH8b8lmQaSU3vsqj3pjh1axyAi0LRdbStV00jfFiHZQdExlZZb6oiCIHilC
	 PYtQ3E9+3YiKcB2VLVbU12WE+IIcKV1S2VKD1Sg8tN0/gaEHu1gV+LErqg0Ap3D4di4Ep
	 yzyKWt4tdy1mTr66o9d+p40aTPhjGl41uB+Ad22jrTtDCPWBeX4jetH80DFulnmRzsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--wusamuel.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=DpqPR+oK;
	arc=none smtp.remote-ip=74.125.82.197
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E85F5606A32E
	for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 01:34:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E85F5606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--wusamuel.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=DpqPR+oK
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-341eff9e381so647587eec.1
        for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 17:34:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796952844; x=1797557644; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uxOaKsHrkUXb4R5jZSp0IPW1IQm0JP8lN3IumZ/ejeU=;
        b=DpqPR+oKEWyx5ywfzdw+JbRYzlR2lm7NiNUzGlrXtQpKpIiXzFqKrWQwsZx6qm8X9l
         ssIdA3qxKAjwKSfOSFdFUJiJkGfdIbi8MtBj5vd8HQctIzTxxIZkSOZcYT9vJv85/Eik
         4ymZ7L5UpopUe/RBawt/OVeupaP3lQ+gbuZ826R+qCFqH5n8gVCF1ozf+keoHL83fgR7
         Sdql0JAXLXxqttciGsnQutWMYho+drshFVooG0sxnOGtMmPtTFSO8hxZLRo5fORdb4r1
         fKPIyq0ecayZZRnLeA/1FN+Ovuw5Jqy+5h9DQiZxI3XduQ8+2z83RXVQjv4gV2/ZALC2
         XvgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796952844; x=1797557644;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uxOaKsHrkUXb4R5jZSp0IPW1IQm0JP8lN3IumZ/ejeU=;
        b=f3tCGr6zCf30Pgaipym+1XP4bL7G6ykuSo1hbCqGcWx78PbG2NLynMGiv1v6d9utUl
         YdsPOxsL4pyZl3JWmqkm4Wvvm/ywbeUqA18oQs4O2V/f8Y4dIukZ6mvXbL1GCkY244RF
         ibM+DYEl7sUMZiyWnHsSxl0kZI8nm1b0y/5T0nnUFeSWqZKm/eFng/ith/IDeyjrVyw7
         vryT9umVSWlTvE5bR773BEGd3xosQGVkF3Nib5fmXtcbcF2BeryyFCaayfiRZUJthTG+
         wC1ZUvQV9GqsVh2QXmtbozbUVskxb/4BSzt1bCZjSPIWDdEJ8Pv47RmhJ+Em1oPfilIN
         gROA==
X-Forwarded-Encrypted: i=1; AL+hErHxdaUqtaSFrQUiQgs0VbOrACQzK+DrqnluGP8R1rK+0Dc5RughWWF1d/4Fm9kBNk8vkyI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFv6J/q1yyRuWtPZgDnSt1Er2FTdVlEjQ6Z2LVN1OMqtEAww6fJ
	w5kycc1y85sssS7F0+c0EN4xc1cS7Sd5eUqdQZa9aqo9ogmBc/HAfLv49EimM4iGFjRpw8aVD9A
	UbHUra3RaVjxnvA==
X-Received: from dybvk12.prod.google.com ([2002:a05:7301:53cc:b0:387:27c3:7fd9])
 (user=wusamuel job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7300:6c84:b0:387:db0:ed7d with SMTP id 5a478bee46e88-389e361240amr999650eec.15.1796952843611;
 Thu, 10 Dec 2026 17:34:03 -0800 (PST)
Date: Thu, 10 Dec 2026 17:32:17 -0800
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
Message-ID: <20261211013215.2443888-15-wusamuel@google.com>
Subject: [PATCH v5 5/8] kallsyms: Add KALLSYMS_QUERY_BY_ADDR ioctl to /proc/kallsyms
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

Symbolizers such as Perfetto read all of /proc/kallsyms and keep a
sorted copy in memory to resolve addresses.

Add the KALLSYMS_QUERY_BY_ADDR ioctl. It returns the symbol that covers
an address, from the same sources and in the same order as %pS. BPF JIT
symbols are hidden when /proc/kallsyms hides them. query_flags must be
0; it is reserved for other modes.

The command uses 'f' 0x31; register 0x31 in ioctl-number.rst.

Suggested-by: Andrii Nakryiko <andrii@kernel.org>
Acked-by: Andrii Nakryiko <andrii@kernel.org>
Signed-off-by: Samuel Wu <wusamuel@google.com>
---
 .../userspace-api/ioctl/ioctl-number.rst      |  2 +-
 include/uapi/linux/fs.h                       | 13 +++++
 kernel/kallsyms.c                             | 57 +++++++++++++++++++
 3 files changed, 71 insertions(+), 1 deletion(-)

diff --git a/Documentation/userspace-api/ioctl/ioctl-number.rst b/Documentation/userspace-api/ioctl/ioctl-number.rst
index f5dbb597257a..d9b66e7a29b7 100644
--- a/Documentation/userspace-api/ioctl/ioctl-number.rst
+++ b/Documentation/userspace-api/ioctl/ioctl-number.rst
@@ -250,7 +250,7 @@ Code  Seq#    Include File                                             Comments
 'f'   00-0F  fs/ocfs2/ocfs2_fs.h                                       conflict!
 'f'   10-11  linux/fs.h                                                conflict! procfs ioctls (PROCFS_IOCTL_MAGIC)
 'f'   13-27  linux/fscrypt.h
-'f'   30     linux/fs.h                                                procfs kallsyms ioctls (PROCFS_IOCTL_MAGIC)
+'f'   30-31  linux/fs.h                                                procfs kallsyms ioctls (PROCFS_IOCTL_MAGIC)
 'f'   81-8F  linux/fsverity.h
 'g'   00-0F  linux/usb/gadgetfs.h
 'g'   20-2F  linux/usb/g_printer.h
diff --git a/include/uapi/linux/fs.h b/include/uapi/linux/fs.h
index 19978ee7950b..27e43689d206 100644
--- a/include/uapi/linux/fs.h
+++ b/include/uapi/linux/fs.h
@@ -676,6 +676,7 @@ struct procmap_query {
 
 /* /proc/kallsyms ioctls. -EPERM if the opener cannot see kernel addresses. */
 #define KALLSYMS_QUERY_BY_NAME	_IOC(_IOC_READ | _IOC_WRITE, PROCFS_IOCTL_MAGIC, 48, 0)
+#define KALLSYMS_QUERY_BY_ADDR	_IOC(_IOC_READ | _IOC_WRITE, PROCFS_IOCTL_MAGIC, 49, 0)
 
 enum kallsyms_query_flags {
 	/* Match query_name as a prefix. */
@@ -719,6 +720,18 @@ struct kallsyms_query_by_name {
 	__u64 sym_len;		/* in - sizeof(struct kallsyms_query_sym) */
 };
 
+/*
+ * Find the /proc/kallsyms entry that covers query_addr, or return -ENOENT.
+ * ftrace trampolines and kprobe pages are not resolved yet.
+ */
+struct kallsyms_query_by_addr {
+	__u64 size;		/* in - sizeof(struct kallsyms_query_by_addr) */
+	__u64 query_flags;	/* in - must be 0 */
+	__u64 query_addr;	/* in - kernel address */
+	__u64 sym;		/* in - user ptr to struct kallsyms_query_sym */
+	__u64 sym_len;		/* in - sizeof(struct kallsyms_query_sym) */
+};
+
 /*
  * Shutdown the filesystem.
  */
diff --git a/kernel/kallsyms.c b/kernel/kallsyms.c
index b3833babd498..55f443165919 100644
--- a/kernel/kallsyms.c
+++ b/kernel/kallsyms.c
@@ -1204,6 +1204,61 @@ static int do_kallsyms_query_by_name(struct kallsyms_query_by_name __user *uarg)
 	return kallsyms_copy_sym_to_user(karg.sym, karg.sym_len, &ksym, &bufs->m);
 }
 
+/*
+ * Look up symbol from addr. Copy the module name under RCU, and hide BPF JIT
+ * symbols as /proc/kallsyms hides them.
+ */
+static int kallsyms_query_addr(unsigned long addr, struct kallsyms_sym_match *m)
+{
+	unsigned long offset;
+	char *modname;
+
+	guard(rcu)();
+	if (!kallsyms_lookup_buildid(addr, &m->size, &offset, &modname, NULL, m->name))
+		return -ENOENT;
+
+	/* Outside vmlinux, only BPF JIT symbols have no module name. */
+	if (!modname && !is_ksym_addr(addr)) {
+		if (!bpf_jit_kallsyms_enabled())
+			return -ENOENT;
+		modname = "bpf";
+	}
+
+	m->addr = addr - offset;
+	strscpy(m->modname, modname ?: "", MODULE_NAME_LEN);
+	return 0;
+}
+
+static int do_kallsyms_query_by_addr(struct kallsyms_query_by_addr __user *uarg)
+{
+	struct kallsyms_query_by_addr karg;
+	struct kallsyms_query_sym ksym;
+	struct kallsyms_sym_match m;
+	int err;
+
+	err = kallsyms_copy_query_from_user(&karg, sizeof(karg),
+					    offsetofend(struct kallsyms_query_by_addr, sym_len),
+					    uarg);
+	if (err)
+		return err;
+
+	if (karg.query_flags)
+		return -EINVAL;
+
+	err = kallsyms_copy_sym_from_user(&ksym, karg.sym, karg.sym_len);
+	if (err)
+		return err;
+
+	if (karg.query_addr > ULONG_MAX)
+		return -ENOENT;
+
+	err = kallsyms_query_addr(karg.query_addr, &m);
+	if (err)
+		return err;
+
+	return kallsyms_copy_sym_to_user(karg.sym, karg.sym_len, &ksym, &m);
+}
+
 static long kallsyms_ioctl(struct file *file, unsigned int cmd, unsigned long arg)
 {
 	struct seq_file *m = file->private_data;
@@ -1213,6 +1268,8 @@ static long kallsyms_ioctl(struct file *file, unsigned int cmd, unsigned long ar
 	switch (cmd) {
 	case KALLSYMS_QUERY_BY_NAME:
 		return iter->show_value ? do_kallsyms_query_by_name(uarg) : -EPERM;
+	case KALLSYMS_QUERY_BY_ADDR:
+		return iter->show_value ? do_kallsyms_query_by_addr(uarg) : -EPERM;
 	default:
 		return -ENOIOCTLCMD;
 	}
-- 
2.56.1.987.g2ec0ab4260-goog

