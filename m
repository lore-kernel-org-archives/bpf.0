Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796659835;
	b=TLslU82OF1YIOMSiqrYzxC9E7FFwCx4RLrnJU1/6BCidTavR3fsk1iWUtQkCqiBcuLlG
	 3k6LNomp+kgKBdiMLtzgFAjzMSv0fBeBdmnABYsBX9yxZRTf5V63KPxHI7ppp81Z0qIhc
	 tbx+8Vov3Ccgi6/lFf+DCodN/uVSQURjUQwvUEtOW26TPptSgC0sDkiSqX1tVL2LwHvMr
	 vBk2+Lo5SzBCHqKyjQNesnDUyTlJhif45NaalDgQzcL79D8S2tQ1f13JKZYwqMj2+UMY9
	 S2zYeM3K6I2x7/yLGsaX24ThLeaKvbvTh9y/9AY4oZZnGc2Pv3e9EBf0RK1kbQEEqCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796659835;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8e2HTWW5rkcZ/HcQmm/QSe9CvSl4XPKWzAyo5yEIRVU=;
	b=h/+o+QiTG42s/yfEYtutw5Bn+7xsklshx0MCYKudq95fA68sPQMIpy09gq/m9fbqThF9
	 Ks+U14N/DdU/+d7QwKCFQNwAblUhlEXXD2IfFK8+deMb5+wTuAUHK2304tAW0hoSrK4XI
	 4qY/YS3VTPCcaOtFY5OpJ1oBOHj3Gl0k2yBK9QI2TVBNioY1mrOVWVReWDwtRELH6vYpd
	 gsEyZeozJwi1x5pqwlvAz0kNhYL1w4ympHOVsgsp/VpwOhtOhNjz61xKLtnU5QGu3M1Rd
	 P+j770Q+itJLmCcpQvQDEBUiOzR4qzdfcuiZLmnVeZ05Ywp/3kCBbAFzmFgjLGV7ibg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ji0vr1So;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99DA0606A322
	for <bpf@vger.kernel.org>; Mon,  7 Dec 2026 16:10:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99DA0606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ji0vr1So
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4cf418d85bbso2440367f8f.2
        for <bpf@vger.kernel.org>; Mon, 07 Dec 2026 08:10:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796659833; x=1797264633; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8e2HTWW5rkcZ/HcQmm/QSe9CvSl4XPKWzAyo5yEIRVU=;
        b=Ji0vr1SogIHJrH5Htas7t3+QQOWeKxRSS8sdvCjNX+eplAJyKZml4QVrCM3issg+wx
         V9IwBW1Hwi9PzDn/y5k7B7m01pO1UDNI7PGWDZNmLFxok+9wuzFWUK86I2lT33i5Zj9F
         hzLsWEAiML2zXDd7f1vZvxmQ/YIs+DjQR3Zn9ZE29JLP66skc7wJeQwSyMuRVIOdkPiP
         ZGaja+qTdUqZ4IJtNRuED5u14VQzntxkP3eIpaUDo9eTVOYLbz/eZw8BXEirfjdlQVDm
         BbFSjYN1IoxjNDcTKq31uMFsJ+A8NYtiHQ/Hg61Dnw3UsYqZNijScwmr8DdflprGld3U
         p63A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796659833; x=1797264633;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8e2HTWW5rkcZ/HcQmm/QSe9CvSl4XPKWzAyo5yEIRVU=;
        b=rWQLAb17b1te3V5pLYpk7zotp2X5BNRWwn+6D0OXDDoMUIJH2sT1CtJcuCKpVm+N79
         5tPhLRPP4R1tt0Ltkyw0rM257SqKQYbdobuJQiGCXyhqevYyg8s/j1MkUxKJ9lHJ7her
         gvExczl1uv0j2dwX+r+tF50Dqr8RBKR6g3nWOoKAdzyM01pMOLGpcpeEwypI0x5SaA1F
         ML24/FlefAtsQhhrhfmVMocH8xQoUehext238QPZbTl4qR+Xze/FF7SfbDLJzV11geeJ
         DPzDYGQr/pcBmEyt3qv4Ko54t7dhZmI5EtpahvUnViyMrZQy2LnIBt0ZPRB3+IZXJU4h
         nWFQ==
X-Gm-Message-State: AB4q+uFOQ6zxW2nNWd/OsXVjgKssPAcS4ZktGYuSjSVYfyOTFUjnChGx
	ISFQrUf/Sd9CpSaQWwvb3854RfaGEnOV97CuQUczS2APjTtuA5Ox0XsISC54oMpY
X-Gm-Gg: AZFdTZftGInM0NsW57ZQKTVJYtiVIK/ZHelht7kACzRLqzY7QyuiKPPJh5pkdXec6MN
	qXqB+d7NfsD9MlssYM8qNgIz9hVKVmcBkBtLIUMohBGASbKBW/VZMyYdk7qtr5P5wafnLcx0EnL
	tVRKKF8xVuyGgYsFVtp4QY2mkgTGhcWQJgmYNi2qFtB1RP4gOTKvQX7iowkHzlg39+psqZFRLy/
	kCTrf3SQBRrPa0eBPdzRW57vrovt/Iy3k3OGtMun/334e1Cuwjj7ThBg7dEYY8BusM4ME29fR8r
	LelM40glImHwrpAzlSMiW421sYy/O+cWm2hDq2pOlW2RdSE5gwl3cnkFxI7fC0BYbgd55RSq5Lf
	wsJ8ZRk8JrjXiK4yCMH2emoV28eQVuap4ozH6qGgUGe1f7XS/2rBw6rKO7Q93AItWHmaNagwt2d
	0JEX4FQobcgVmMzQvfg5l2qSLOtnHTTvYTMLCnagpl8uUO7ksPBGk1XVa35GZRmJ317YJwYe5FU
	GfuaA/FSLEiFFR3sxOtkC9x8TjXM6SEMCnmoFAW6pywa/EmeU6AQfVPjOZ6xRkOB1kju1nW9yns
	BFzGEw3Qd2EjKbJfCOBtXEJPosN9alFNOHaLsmekW2KKS1ST0M3wcsgWwt5iHktd8a9o
X-Received: by 2002:adf:f0c7:0:b0:4ae:c8ff:2302 with SMTP id ffacd0b85a97d-4d1ec81dc3emr18413971f8f.49.1796659832980;
        Mon, 07 Dec 2026 08:10:32 -0800 (PST)
Received: from localhost.localdomain ([2a04:ee41:4:b2de:1ac0:4dff:fe0f:3782])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17435e113sm25427835f8f.52.2026.12.07.08.10.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:10:32 -0800 (PST)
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
Subject: [PATCH v3 bpf-next 1/5] bpf: Use the prototype of a module function for a vmlinux ID
Date: Mon,  7 Dec 2026 16:22:19 +0000
Message-ID: <20261207162225.83915-2-a.s.protopopov@gmail.com>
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

A program can be loaded with the BTF of a module and the ID of a
vmlinux function. It then attaches to the function of the same name
in the module, but with the prototype of the vmlinux one. When the
two prototypes differ the program reads the arguments as wrong
types. And if the module function takes more arguments the
trampoline doesn't save them, so the BPF programs can clobber them.
libbpf passes such an ID for "mod:func" when vmlinux has a function
of that name.

Take the FUNC of the module instead when the module has one of that
name. Otherwise the dedup of BTF merged the module function into the
vmlinux FUNC of the same prototype and the vmlinux ID is right.
Loaders which pass the vmlinux ID keep working and get the prototype
of the module function.

Fixes: 31bf1dbccfb0 ("bpf: Fix attaching fentry/fexit/fmod_ret/lsm to modules")
Suggested-by: Alexei Starovoitov <ast@kernel.org>
Signed-off-by: Anton Protopopov <a.s.protopopov@gmail.com>
---
 include/linux/btf.h  |  1 +
 kernel/bpf/btf.c     | 46 ++++++++++++++++++++++++++++++++++++--------
 kernel/bpf/syscall.c |  1 +
 3 files changed, 40 insertions(+), 8 deletions(-)

diff --git a/include/linux/btf.h b/include/linux/btf.h
index 6014282feacb..06f6c6b78782 100644
--- a/include/linux/btf.h
+++ b/include/linux/btf.h
@@ -254,6 +254,7 @@ int btf_check_and_fixup_fields(const struct btf *btf, struct btf_record *rec);
 bool btf_type_is_void(const struct btf_type *t);
 bool btf_type_is_arena_ptr(const struct btf *btf, const struct btf_type *t);
 s32 btf_find_by_name_kind(const struct btf *btf, const char *name, u8 kind);
+u32 btf_remap_func_id(const struct btf *btf, u32 id);
 s32 bpf_find_btf_id(const char *name, u32 kind, struct btf **btf_p);
 struct btf *btf_get_module_btf(const struct module *module);
 __u32 btf_relocate_id(const struct btf *btf, __u32 id);
diff --git a/kernel/bpf/btf.c b/kernel/bpf/btf.c
index 3597ba1b5594..0d6258036733 100644
--- a/kernel/bpf/btf.c
+++ b/kernel/bpf/btf.c
@@ -664,19 +664,13 @@ static s32 btf_find_by_name_kind_bsearch(const struct btf *btf, const char *name
 	return btf_nr_types(btf);
 }
 
-s32 btf_find_by_name_kind(const struct btf *btf, const char *name, u8 kind)
+/* Look up only the types of btf, not of its base */
+static s32 btf_find_by_name_kind_own(const struct btf *btf, const char *name, u8 kind)
 {
-	const struct btf *base_btf = btf_base_btf(btf);
 	const struct btf_type *t;
 	const char *tname;
 	s32 id, total;
 
-	if (base_btf) {
-		id = btf_find_by_name_kind(base_btf, name, kind);
-		if (id > 0)
-			return id;
-	}
-
 	total = btf_nr_types(btf);
 	if (btf->named_start_id > 0 && name[0]) {
 		id = btf_find_by_name_kind_bsearch(btf, name);
@@ -707,6 +701,42 @@ s32 btf_find_by_name_kind(const struct btf *btf, const char *name, u8 kind)
 	return -ENOENT;
 }
 
+s32 btf_find_by_name_kind(const struct btf *btf, const char *name, u8 kind)
+{
+	const struct btf *base_btf = btf_base_btf(btf);
+	s32 id;
+
+	if (base_btf) {
+		id = btf_find_by_name_kind(base_btf, name, kind);
+		if (id > 0)
+			return id;
+	}
+
+	return btf_find_by_name_kind_own(btf, name, kind);
+}
+
+/*
+ * The address of an attach target is looked up by name in the module. Take
+ * the FUNC of the module when it has one of that name. Otherwise the dedup
+ * merged it into the FUNC of vmlinux.
+ */
+u32 btf_remap_func_id(const struct btf *btf, u32 id)
+{
+	const struct btf_type *t;
+	s32 own_id;
+
+	if (id >= btf->start_id)
+		return id;
+
+	t = btf_type_by_id(btf, id);
+	if (!btf_type_is_func(t))
+		return id;
+
+	own_id = btf_find_by_name_kind_own(btf, btf_name_by_offset(btf, t->name_off),
+					   BTF_KIND_FUNC);
+	return own_id > 0 ? own_id : id;
+}
+
 s32 bpf_find_btf_id(const char *name, u32 kind, struct btf **btf_p)
 {
 	struct btf *btf;
diff --git a/kernel/bpf/syscall.c b/kernel/bpf/syscall.c
index b9cd3d50dee5..79e2d2d4436c 100644
--- a/kernel/bpf/syscall.c
+++ b/kernel/bpf/syscall.c
@@ -3069,6 +3069,7 @@ static struct bpf_prog *bpf_prog_alloc_attr(union bpf_attr *attr, bpfptr_t uattr
 					goto put_token;
 				}
 			}
+			attach_btf_id = btf_remap_func_id(attach_btf, attach_btf_id);
 		} else if (dst_prog->aux->is_entry &&
 			   dst_prog->aux->func_info[0].type_id != attr->attach_btf_id) {
 			/* what an entry calls is a function of its owner */
-- 
2.43.0

