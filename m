Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797421349;
	b=UI7k9l2SyR5ZWkiP20kjhKGLZwqgC/zQUSWplrwU/uZyCdvtQ6fw3xfdEGGPcY5e6sUU
	 p7WYcSp9g1ddcwrAIUwTsmUaROMpu3RphAxs3bajabE+BPxqOMwXAd7iKHbouNggD2PHN
	 geUlHTze5whu4QBySJrIGNtMdjx+imhz8v2sKZ21lEix8AaVGhSGP2Gkao7E1nCZjaIIH
	 mxOVsrwckJEwrRXUqwDvdXAnihPjhZaHgvMN/ejr0lEOJvCTtxK/1XeFiJ5e+HCJi0K7c
	 AmCEKVMhpF3c8IoTkYHFCwy5StzJ085miGul7BTYO5Z9gOUT2uzgD4H6A5UA5BiaLrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797421349;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=IdATYcqdt4OCL56OC9mC42tmZ2+Bjm83CsZ5y8LTea4=;
	b=sZK6ze1/od2D+krgW7ooHkU2hKB1CuXYzYbq2IcYQM2v5IBDO7h2EnuXbLxCL1HVywQT
	 FgQRl+RglZtI3JFofyqy/ZsrXlpRf/+DExM4DC0w3CCS9H1+h7aAZxw4zKmSM7d2TAs8B
	 wAi/+jKSo69MH79kDZMsxg8mp1q0RMWuCZTy7tnF3C/JH61vYRoW7Sn/glrz86GZR0utd
	 315fThjiiJZ4u70QH+voavePEjHU4qaxG5ul3sIPtUqNMx22POOEz+5p3FtaUdqYVrqTp
	 ChK9Hkk4cpH9tf3TSmV4V80FjCNu0JQkSOZWQZB7tt6vCEEoVKBrl8zDfLYvCWYWUsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XyXJcbAD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 107AB606A31D
	for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 11:42:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XyXJcbAD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 13A471F00936;
	Wed, 16 Dec 2026 11:42:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797421348;
	bh=IdATYcqdt4OCL56OC9mC42tmZ2+Bjm83CsZ5y8LTea4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XyXJcbADPQiC3ta0VMzp0enfAhUUAwcW+Fqvot0+JealC2SVMEaN1Oa1LzdEAfhNi
	 4gAOZckm/wYDwOqpzA5NE1T02HXaSTFiNzSlwpmwkwM3ioLSG0jN4qrsEJ9GUuLJMq
	 0yVhQ1EmLjBrsWjhF8jazqopzQCz2i3bi4ge0OxvmkVIETbmwmUJXh14HLwjZ8RoIe
	 p9amycE+CnPB7G+oU30vW3c00quDoUfjCKteonUWR/QnEdHnP9Q3PCGBHp76RnCQ1Z
	 XgPx2n4pU8u1CP1aBcPih1UyhV1kPD1rIBk1n6PIhxrCZBZgMv3QbsKE0MjjhNbj94
	 /26t4P7tlM6Aw==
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
Subject: [PATCHv2 bpf-next 3/6] libbpf: Add btf__add_loc_param_opts function
Date: Wed, 16 Dec 2026 12:41:50 +0100
Message-ID: <20261216114153.1076562-4-jolsa@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216114153.1076562-1-jolsa@kernel.org>
References: <20261216114153.1076562-1-jolsa@kernel.org>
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

Adding btf__add_loc_param_opts function that takes the name and
flags in the new struct btf_loc_param_opts. The name is allowed only
for the BTF_LOC_PARAM_ADDR location, which is what the kernel accepts.

The btf__add_loc_param function stays and adds the type without
a name as before.

Suggested-by: Alan Maguire <alan.maguire@oracle.com>
Signed-off-by: Jiri Olsa <jolsa@kernel.org>
---
 tools/lib/bpf/btf.c      | 52 +++++++++++++++++++++++++++++++++++-----
 tools/lib/bpf/btf.h      | 13 ++++++++++
 tools/lib/bpf/libbpf.map |  1 +
 3 files changed, 60 insertions(+), 6 deletions(-)

diff --git a/tools/lib/bpf/btf.c b/tools/lib/bpf/btf.c
index 189d0496db3b..b94d9ef8853e 100644
--- a/tools/lib/bpf/btf.c
+++ b/tools/lib/bpf/btf.c
@@ -3414,25 +3414,41 @@ int btf__add_decl_attr(struct btf *btf, const char *value, int ref_type_id,
 }
 
 /*
- * Append new BTF_KIND_LOC_PARAM with specified size and flags.  Values are
- * added via btf__add_loc_param_value().
+ * Append new BTF_KIND_LOC_PARAM with specified size.  Values are added via
+ * btf__add_loc_param_value().
  *
  * - *byte_sz* - size of the type, in bytes (1 through 16);
- * - *flags* - combination of enum btf_loc_param_flags values
+ * - *opts* - optional settings:
+ *   - *flags* - combination of enum btf_loc_param_flags values;
+ *   - *name* - name of the ELF section the address is relative to, allowed
+ *     only for BTF_LOC_PARAM_ADDR location, can be NULL or empty;
  *
  * Returns:
  *   -  >0, type ID of newly added BTF type;
  *   - <0, on error.
  */
-int btf__add_loc_param(struct btf *btf, __u32 byte_sz, __u32 flags)
+int btf__add_loc_param_opts(struct btf *btf, __u32 byte_sz,
+			    const struct btf_loc_param_opts *opts)
 {
 	struct btf_loc_param *p;
 	struct btf_type *t;
-	int sz, err;
+	int sz, err, name_off = 0;
+	const char *name;
+	__u32 flags;
+
+	if (!OPTS_VALID(opts, btf_loc_param_opts))
+		return libbpf_err(-EINVAL);
 
 	if (!byte_sz || byte_sz > 16)
 		return libbpf_err(-EINVAL);
 
+	name = OPTS_GET(opts, name, NULL);
+	flags = OPTS_GET(opts, flags, 0);
+
+	/* only the address can have a name */
+	if (!str_is_empty(name) && !(flags & BTF_LOC_PARAM_ADDR))
+		return libbpf_err(-EINVAL);
+
 	err = btf_ensure_modifiable(btf);
 	if (err)
 		return libbpf_err(err);
@@ -3442,7 +3458,13 @@ int btf__add_loc_param(struct btf *btf, __u32 byte_sz, __u32 flags)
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
 
@@ -3452,6 +3474,24 @@ int btf__add_loc_param(struct btf *btf, __u32 byte_sz, __u32 flags)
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
+	LIBBPF_OPTS(btf_loc_param_opts, opts, .flags = flags);
+
+	return btf__add_loc_param_opts(btf, byte_sz, &opts);
+}
+
 /*
  * Append *value* to existing BTF_KIND_LOC_PARAM.
  *
diff --git a/tools/lib/bpf/btf.h b/tools/lib/bpf/btf.h
index d74c92056f0f..dae47b16cf5d 100644
--- a/tools/lib/bpf/btf.h
+++ b/tools/lib/bpf/btf.h
@@ -277,6 +277,19 @@ LIBBPF_API int btf__add_decl_attr(struct btf *btf, const char *value, int ref_ty
 /* location construction APIs */
 LIBBPF_API int btf__add_loc_param(struct btf *btf, __u32 size, __u32 flags);
 
+struct btf_loc_param_opts {
+	size_t sz;
+	/* name of the ELF section the BTF_LOC_PARAM_ADDR address is relative to */
+	const char *name;
+	/* combination of enum btf_loc_param_flags values */
+	__u32 flags;
+	size_t:0;
+};
+#define btf_loc_param_opts__last_field flags
+
+LIBBPF_API int btf__add_loc_param_opts(struct btf *btf, __u32 size,
+				       const struct btf_loc_param_opts *opts);
+
 LIBBPF_API int btf__add_loc_param_value(struct btf *btf, __u32 value);
 
 LIBBPF_API int btf__add_loc_proto(struct btf *btf);
diff --git a/tools/lib/bpf/libbpf.map b/tools/lib/bpf/libbpf.map
index 2f257707db6c..d91512dd521b 100644
--- a/tools/lib/bpf/libbpf.map
+++ b/tools/lib/bpf/libbpf.map
@@ -480,4 +480,5 @@ LIBBPF_1.9.0 {
 		bpf_program__load;
 		bpf_program__load_strategy;
 		bpf_program__set_load_strategy;
+		btf__add_loc_param_opts;
 } LIBBPF_1.8.0;
-- 
2.56.1

