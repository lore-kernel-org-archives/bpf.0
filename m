Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796721623;
	b=awKdKE8EvFiMTnRRnk6KTlYapXqdDlNfAf/h4/eTSAeE/FAslpL82Kw4RJ18748GzCL6
	 XW0grZXZdWiRAm+Zxbs81pHKZ1OJxNc2EVFxxB1aJBTBQY7K+oxISZZ74JIONrlmDOD9q
	 bn9TfgfdLFkx61NI9/21Chx+Wg88aEC2YmFdSrE4hZ3Sfya09ntNzyEv27bfrnAOLLswd
	 vl6XSJ6NWm7S/1Bj446pTZGWZcThHHKCApwniLQT2t70G2Wh8x1B/5bArbbG7Irr4en1n
	 kkPObJ0Ek9r8QM5QMXH67XiTJodI1deg9vFWVIe14Y5oG/6jpwHk45FJC39zEsozfjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796721623;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=j6jaZYVSpjFsuJ0HsmKUVWO8slroNKDWUbWfWYtJZRo=;
	b=4FTWsrtSAAQ8ToJXFg1p8y1FJrfO4/dhm3EL5wZijAKTza4G7M0J5F/QxLNfoEru6MCV
	 zF0hdfpQNb4DkT6TkYf/zYjAH43MB+Dt8XCliJA7yWIZU/Ql6uQoV+0Fc8REEKr83CM8L
	 y2qeMjD5riKysRfX1RTfOAmNvw6BiAe1ucGjVdPn7sYvOLNMfLozVhYsmqHuHQK8VQJiS
	 PDpx79Gv9W6ymBZppsehbQCIaNDUMdGRixOe9wMcb1s/Z0sPGv/+Udh+IFk1tFumcRlFt
	 CU2fdO3CUwMuel8SFQEZA1QXS1MrhZ7C14NRXm3A4STkwRXVxeTzSE/cuhNo50mcV1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I8+MYePD;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E1A1606A33C
	for <bpf@vger.kernel.org>; Tue,  8 Dec 2026 09:20:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E1A1606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I8+MYePD
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-48e47347279so3096101f8f.1
        for <bpf@vger.kernel.org>; Tue, 08 Dec 2026 01:20:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796721622; x=1797326422; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=j6jaZYVSpjFsuJ0HsmKUVWO8slroNKDWUbWfWYtJZRo=;
        b=I8+MYePDEy13DFcb1uisCm7njhe/xF0pD+DLDIAdkV0q1AnBiXBmVCbm11NsywOsan
         Byrfg9yZ0sc2aMqAEFZvr/6m5aSYPFD0FJ3rXTLGiHAXpe8MEOLL9S/0o0UdRLoJ5ydH
         ftNmoDaudO1gfSnabsvHcdOjQKlh4Oxgjr/WSd74JAqLyDkDLjG1KfajbRcdrGgAJTAn
         dcZaBhi25a3uqRMWSvuVC1y1etle8pN7U+jV3CpLwqcsoaZ2a/7dkGU2ZklSHFEKREt7
         +/PKWHO3zu2IjNcfNqKtofQ4vYpW6u4tC/daCnZm1iz9Ddw1wSW6DPupopcQAubAeF6O
         DHDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796721622; x=1797326422;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=j6jaZYVSpjFsuJ0HsmKUVWO8slroNKDWUbWfWYtJZRo=;
        b=1tWInrTg3+no4F4fMzpBDNMo1vB5Oo8fS++DFs3f1hhodRDbOCRZ0aXMQACkOhdDAz
         XV21BNCYdwAzbMfVMjRsydupURJqjH+oEY7wW+CDymL6TeSfBe4q0YHEyv4zai5kuQD5
         sNib9hFVoEsUgL7GfFbzfZxtmz3FP1y4BnfMsqtrvD+IJkmMUTqL+cn8FbqH4SqWTq5+
         ZFHc6s8uExNXZwV4UojguIj+XJOsT2oK5YdzlYPQES/OuK/2M8SqNA7Ou6u6a59lyoPb
         jwAwDv2YXwEIKJL3UEyR2uF+DC3GwSE+9ZlyNOtdaHpg/Y5+80l/Bk+aFsBbVDdKL4VE
         ZZ0g==
X-Gm-Message-State: AB4q+uHdHRt1Xa9O1bfBhNHZ46kf/R3OH74bXmy0bEL/UmpuoZjRXJNk
	t3WjKW5gjZQTgEtJTlU6O1z1esiCjHBo/1UNbl0qJHB4TGIR/z+dc3l3xj2zNhYs
X-Gm-Gg: AZFdTZdcXQtee+iQJLvslti51KgnZDWfgdSyjla/S8mfnfBef0uuh9qD+SwtWF0XLkY
	bLMst1Bh65gKurNwg8sYRmAxgEH/o8b5vz0ojP8eLqaf6QqVWqKeg7I/pdJSdt3nsH9Qj2YlIHw
	NPYc7Ol01RrzOtfOk4NArFNf7x1SE4VLbREQNUyFSNaPAl7kSBTO6g3MDk1OxklJnXAlTD5HT8q
	eaPchkPhLzX4RKHNNAyIIr1nUZrdW5Eg2uG7uMzGlVvoAAem5v2Y/vlkFFtSr+LtFLWjopi4eNE
	/BFQEPDZTC2k0htSn7l8VG0UnngCIICfnEAbO55SrFSUQ3KMx6tvK//boNJuGxryhCunT/BZysR
	sldcTy+q2/C1jP8VHGQyYlZKslFljXlqLw5L4uEfmFXYOix/Cv3JRm9UmcIYImifpmyEVZ5GNUx
	BeX9/hvtLGcTkgc+FuQf24FdtckPYb4e8x7xBCqfDUwokuuGXNNoEdVqPNHMVy+ZMpdgrNzAjRv
	p/Xoh8CuVPN6g44q80t/9DK3/mTNDkBQZ9YivlzdzvjfL0eBBBbE2kIjFP/iWrD6Sl+usHGnB3S
	YPNO57bmbFWdJrwSLDu+n+7C0ZJhO9DyREYTvh3sDVyc7zLJSoKdq0ytG3u/0MxVUYFX
X-Received: by 2002:a05:6000:490e:b0:4a7:a52f:a2be with SMTP id ffacd0b85a97d-4d1e7b82966mr26732468f8f.13.1796721621362;
        Tue, 08 Dec 2026 01:20:21 -0800 (PST)
Received: from localhost.localdomain ([2a04:ee41:4:b2de:1ac0:4dff:fe0f:3782])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d172e41d76sm28673100f8f.23.2026.12.08.01.20.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 01:20:21 -0800 (PST)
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
Subject: [PATCH v4 bpf-next 3/5] libbpf: Look up the functions of a module first
Date: Tue,  8 Dec 2026 09:32:06 +0000
Message-ID: <20261208093209.291091-4-a.s.protopopov@gmail.com>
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

For "mod:func" libbpf looks func up in the BTF of the module, and
that lookup searches the types of vmlinux first. If vmlinux has a
function of that name too, libbpf takes its ID, and the program
attaches to the module function with the vmlinux prototype. The
kernel now takes the function of the module for such an ID, but older
kernels don't. A glob of a tracing multi program for a module walks
the types of vmlinux too, and takes both IDs for such a name. The
kernel now refuses them, as they are one target.

Look up the function of the module first, and take the one of
vmlinux only if the module has no function of that name. The dedup
of BTF merges a module function of the same prototype into the
vmlinux one, which is then the type of the module function. Only
FUNCs are looked up this way. The typedefs of raw tracepoints are
looked up as before, as the kernel finds a tracepoint by name itself.

Fixes: 8f8a024272f3 ("libbpf: support "module: Function" syntax for tracing programs")
Fixes: f2aa370dfe57 ("libbpf: Add support to create tracing multi link")
Signed-off-by: Anton Protopopov <a.s.protopopov@gmail.com>
---
 tools/lib/bpf/libbpf.c | 23 +++++++++++++++++++++--
 1 file changed, 21 insertions(+), 2 deletions(-)

diff --git a/tools/lib/bpf/libbpf.c b/tools/lib/bpf/libbpf.c
index 4fc5cbdd5a5b..558469f62138 100644
--- a/tools/lib/bpf/libbpf.c
+++ b/tools/lib/bpf/libbpf.c
@@ -11899,7 +11899,16 @@ static int find_btf_by_prefix_kind(const struct btf *btf, const char *prefix,
 	 */
 	if (ret < 0 || ret >= sizeof(btf_type_name))
 		return -ENAMETOOLONG;
-	return btf__find_by_name_kind(btf, btf_type_name, kind);
+	if (kind != BTF_KIND_FUNC || !btf__base_btf(btf))
+		return btf__find_by_name_kind(btf, btf_type_name, kind);
+	/*
+	 * A function of a module first, then the one of vmlinux, which the
+	 * dedup of BTF merges a module function of the same prototype into
+	 */
+	ret = btf__find_by_name_kind_own(btf, btf_type_name, kind);
+	if (ret > 0)
+		return ret;
+	return btf__find_by_name_kind(btf__base_btf(btf), btf_type_name, kind);
 }
 
 static inline int find_attach_btf_id(struct btf *btf, const char *name,
@@ -13920,12 +13929,14 @@ bool btf_type_is_traceable_func(const struct btf *btf, const struct btf_type *t)
 static int
 collect_btf_func_ids_by_glob(const struct btf *btf, const char *pattern, __u32 **ids)
 {
-	__u32 type_id, nr_types = btf__type_cnt(btf);
+	const struct btf *base_btf = btf__base_btf(btf);
+	__u32 type_id, start_id, nr_types = btf__type_cnt(btf);
 	size_t cap = 0, cnt = 0;
 
 	if (!pattern)
 		return -EINVAL;
 
+	start_id = base_btf ? btf__type_cnt(base_btf) : 1;
 	for (type_id = 1; type_id < nr_types; type_id++) {
 		const struct btf_type *t = btf__type_by_id(btf, type_id);
 		const char *name;
@@ -13941,6 +13952,14 @@ collect_btf_func_ids_by_glob(const struct btf *btf, const char *pattern, __u32 *
 			continue;
 		if (!btf_type_is_traceable_func(btf, t))
 			continue;
+		/*
+		 * A FUNC of vmlinux only if the module has no FUNC of its own of
+		 * that name: the dedup merges a module function of the same
+		 * prototype into the vmlinux one
+		 */
+		if (type_id < start_id &&
+		    btf__find_by_name_kind_own(btf, name, BTF_KIND_FUNC) > 0)
+			continue;
 
 		err = libbpf_ensure_mem((void **) ids, &cap, sizeof(**ids), cnt + 1);
 		if (err) {
-- 
2.43.0

