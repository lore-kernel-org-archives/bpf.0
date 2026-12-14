Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797284070;
	b=cdoSyeu6UxChEyfJd7IoNLJc5PXDbaC/L73qHLW5gaGhukj9vnHQTAFDsGednCtmjXaC
	 AX8zzGcD3hrD2nRK9c/kyKGo88EnVRXePVTXd1JhfVVSV7VONbsWB/xmo1KcVdf/H8VuF
	 tlxlBIl9zk0Vpgy5x2B8ZeIM0zBIwGjCXyzPFeSvZTweu7IdnwZWQ5M+UuC8QTjun4cGy
	 Jogf+DthgsE3zkYVYk00mwJSh2NSVz980Iu5zDlBtEh8mKiGjImuNSVOei/vhihyG637/
	 GIUnoZnUgB7FisJpXHmsqKD2VV/T+XiIgbpZ0PrNXdKbIQZ8du8f9blkaJp+NW4TY+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797284070;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=2GT1nC2zY5uPgA4xDhMh2MpEGUH4sGZTNLW2bNZCzSo=;
	b=XIxeZgTNgHbBkXSxnlVysTcRR7YYrC7WPirz4Z7VIiNg/XFlGs68yeCFYwe6EvVJlytZ
	 UYeQXgUvf2ujpCTWbND7JQHlFf/6g5Z9BI4QTpFCN1JIB/FvEi+2f2TlwR6T+KJh4gluV
	 Q9FmqYxKvqnxWiYXCS2m232JcEPqXpT9nSkA8y2EqAZUSVgcsDBTMMce3A3gX8mEaA7yT
	 rmCzybbfFaKL07cY3RCGF3VrEqyy1UzQwASIU05ek+4XugTf5zS3SBCdAlqDqpNG9hCOR
	 /RKYR/rNdCszeuTRYVnuTFHtg2dn9bcKHQS84le9ulVRJd8XaQXc7qKwXnzX8dJYfMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hd0juI8V;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85BA9606A69A
	for <bpf@vger.kernel.org>; Mon, 14 Dec 2026 21:34:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hd0juI8V
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 656FD1F00936;
	Mon, 14 Dec 2026 21:34:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797284070;
	bh=2GT1nC2zY5uPgA4xDhMh2MpEGUH4sGZTNLW2bNZCzSo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Hd0juI8V60VDKzZ0QONLcLNdtn52WWrdtlapnBC6EjGnj0MqmmHrLtW4RUjJ93AhH
	 XDo6FSYwcOPP3glrmdBBWAa/jCfllWuhQsHIzjn30jycznUceZDvy3NUJb3Jzmk/M3
	 uUozqv/ASG27mpbrtJ9QCDwgjc9UscaFUwncQxoBqCdqIY1v0zi1S+sNt8uP97AdkR
	 TJSJ3XETBKLersmp18yndNiPD6cNHUirHdwCiovKM3Bh7Wr1ROpqHkkTxaho/bAFcG
	 Q4LyyKZ4zbIrjK/9mLKlQxfIHhHmQ7f9OyuPUcpM+4jMLcQmNOUpG0LivQABt6++gR
	 +3Gk/VBNUg5RQ==
From: Jiri Olsa <jolsa@kernel.org>
To: Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>
Cc: Alan Maguire <alan.maguire@oracle.com>,
	bpf@vger.kernel.org,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Quentin Monnet <qmo@kernel.org>,
	Alan Maguire <almagui@kernel.org>
Subject: [PATCH bpf-next 3/6] libbpf: Add btf__add_loc_param_named function
Date: Mon, 14 Dec 2026 22:33:47 +0100
Message-ID: <20261214213350.856157-4-jolsa@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214213350.856157-1-jolsa@kernel.org>
References: <20261214213350.856157-1-jolsa@kernel.org>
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

The BTF_KIND_LOC_PARAM address can have a name, which is the name of
the ELF section the address is relative to, but there's no interface
to set it, btf__add_loc_param always adds the type without a name.

Adding btf__add_loc_param_named function that takes the name as an
extra argument. The name is allowed only for the BTF_LOC_PARAM_ADDR
location, which is what the kernel accepts.

The btf__add_loc_param function stays and adds the type without
a name as before.

Suggested-by: Alan Maguire <alan.maguire@oracle.com>
Signed-off-by: Jiri Olsa <jolsa@kernel.org>
---
 tools/lib/bpf/btf.c      | 39 ++++++++++++++++++++++++++++++++++-----
 tools/lib/bpf/btf.h      |  3 +++
 tools/lib/bpf/libbpf.map |  1 +
 3 files changed, 38 insertions(+), 5 deletions(-)

diff --git a/tools/lib/bpf/btf.c b/tools/lib/bpf/btf.c
index 189d0496db3b..fd7cb55ec0e5 100644
--- a/tools/lib/bpf/btf.c
+++ b/tools/lib/bpf/btf.c
@@ -3414,9 +3414,11 @@ int btf__add_decl_attr(struct btf *btf, const char *value, int ref_type_id,
 }
 
 /*
- * Append new BTF_KIND_LOC_PARAM with specified size and flags.  Values are
- * added via btf__add_loc_param_value().
+ * Append new BTF_KIND_LOC_PARAM with specified name, size and flags.  Values
+ * are added via btf__add_loc_param_value().
  *
+ * - *name* - name of the ELF section the address is relative to, allowed
+ *   only for BTF_LOC_PARAM_ADDR location, can be NULL or empty;
  * - *byte_sz* - size of the type, in bytes (1 through 16);
  * - *flags* - combination of enum btf_loc_param_flags values
  *
@@ -3424,15 +3426,20 @@ int btf__add_decl_attr(struct btf *btf, const char *value, int ref_type_id,
  *   -  >0, type ID of newly added BTF type;
  *   - <0, on error.
  */
-int btf__add_loc_param(struct btf *btf, __u32 byte_sz, __u32 flags)
+int btf__add_loc_param_named(struct btf *btf, const char *name, __u32 byte_sz,
+			     __u32 flags)
 {
 	struct btf_loc_param *p;
 	struct btf_type *t;
-	int sz, err;
+	int sz, err, name_off = 0;
 
 	if (!byte_sz || byte_sz > 16)
 		return libbpf_err(-EINVAL);
 
+	/* only the address can have a name */
+	if (!str_is_empty(name) && !(flags & BTF_LOC_PARAM_ADDR))
+		return libbpf_err(-EINVAL);
+
 	err = btf_ensure_modifiable(btf);
 	if (err)
 		return libbpf_err(err);
@@ -3442,7 +3449,13 @@ int btf__add_loc_param(struct btf *btf, __u32 byte_sz, __u32 flags)
 	if (!t)
 		return libbpf_err(-ENOMEM);
 
-	t->name_off = 0;
+	if (!str_is_empty(name)) {
+		name_off = btf__add_str(btf, name);
+		if (name_off < 0)
+			return libbpf_err(name_off);
+	}
+
+	t->name_off = name_off;
 	t->info = btf_type_info(BTF_KIND_LOC_PARAM, 0, 0);
 	t->size = byte_sz;
 
@@ -3452,6 +3465,22 @@ int btf__add_loc_param(struct btf *btf, __u32 byte_sz, __u32 flags)
 	return btf_commit_type(btf, sz);
 }
 
+/*
+ * Append new BTF_KIND_LOC_PARAM with specified size and flags.  Values are
+ * added via btf__add_loc_param_value().
+ *
+ * - *byte_sz* - size of the type, in bytes (1 through 16);
+ * - *flags* - combination of enum btf_loc_param_flags values
+ *
+ * Returns:
+ *   -  >0, type ID of newly added BTF type;
+ *   - <0, on error.
+ */
+int btf__add_loc_param(struct btf *btf, __u32 byte_sz, __u32 flags)
+{
+	return btf__add_loc_param_named(btf, NULL, byte_sz, flags);
+}
+
 /*
  * Append *value* to existing BTF_KIND_LOC_PARAM.
  *
diff --git a/tools/lib/bpf/btf.h b/tools/lib/bpf/btf.h
index d74c92056f0f..62c8cdc0402c 100644
--- a/tools/lib/bpf/btf.h
+++ b/tools/lib/bpf/btf.h
@@ -277,6 +277,9 @@ LIBBPF_API int btf__add_decl_attr(struct btf *btf, const char *value, int ref_ty
 /* location construction APIs */
 LIBBPF_API int btf__add_loc_param(struct btf *btf, __u32 size, __u32 flags);
 
+LIBBPF_API int btf__add_loc_param_named(struct btf *btf, const char *name,
+					__u32 size, __u32 flags);
+
 LIBBPF_API int btf__add_loc_param_value(struct btf *btf, __u32 value);
 
 LIBBPF_API int btf__add_loc_proto(struct btf *btf);
diff --git a/tools/lib/bpf/libbpf.map b/tools/lib/bpf/libbpf.map
index 2f257707db6c..08f150476d23 100644
--- a/tools/lib/bpf/libbpf.map
+++ b/tools/lib/bpf/libbpf.map
@@ -480,4 +480,5 @@ LIBBPF_1.9.0 {
 		bpf_program__load;
 		bpf_program__load_strategy;
 		bpf_program__set_load_strategy;
+		btf__add_loc_param_named;
 } LIBBPF_1.8.0;
-- 
2.56.1

