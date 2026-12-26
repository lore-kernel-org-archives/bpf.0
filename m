Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798267271;
	b=3NGRZiEKuPDWQ/sF5yaW/O9xkuHgfNI6GbMbMHOJ/0Qu5CbzmDthX8aVvakHNjaZg0lr
	 HlH0+k4rVpGxciamShHpS7dveYtuIqMWLj7wNi2PmLSSMyrP1N1wsLugyJs4U378N255r
	 XUQa/bruhNv3O4NjytjvUGq21GvVIsNL2DYRbBxuv6aTksImRppnfWzjLXQlEzgzAZ8Ab
	 s4jfyQAGb2yBobpUw3kH/8M5/WtKa+zlUlqOEEgwaTetOiWFI3cK3noDaz9kTIx4fAA8k
	 YpT6lycYIOtvTRtay62p/i2ZWKWD6e7Mu65ycG9BURrh+YaojQKOu71OtFyjAMAbwjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798267271;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jMKTEo4/g9sER63xssJ9WUowv+dGWR+AWRcTFbSa0G8=;
	b=s52OPhrJRuGunmIcDFSV6nCzwkyr6G/pstD0v4YfNTPOsjR5mUTaKJvb56zeAaK5v0fe
	 yRUYZA6gc9cBkETtxOR1XSYKC7007otuqpWFQTt1b0yUMFHYh4uQInReeGxyMrcq30xph
	 RxYH+lBUsuQBY3Lef+5ys6Wr3OFV0FpsMLidkL4rntgeEEcBKnR/f+yBUy6aqD5dYjxVI
	 ohjtNAhAG8ogCVWeiHa5H6iEJeyXWv3bBSE4ccEFFr4gA09FYL7WU2pqAqm/Z5fRqy//f
	 wQe2qdLdDWKTH8hdU6YukNzCdjNFS7X1AACUfxHE3m2QTYSbVOKSWZU6CbkgGnEx1Nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UFNUtM+t;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66DD5606A320
	for <bpf@vger.kernel.org>; Sat, 26 Dec 2026 06:41:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66DD5606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UFNUtM+t
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f7a4fad4a4so15791455ad.1
        for <bpf@vger.kernel.org>; Fri, 25 Dec 2026 22:41:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798267270; x=1798872070; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jMKTEo4/g9sER63xssJ9WUowv+dGWR+AWRcTFbSa0G8=;
        b=UFNUtM+twTTAYynOrCxukAwb1JeB36DHav6O6whHDhDN8TxH8XlUGYeFmZdfFfct97
         jppJg12HGu7wkrWqueUYk1AESd7sMUVk0eDwdWQ/zSLIdh2GvyuGaHLp/LlHdEYXtG0/
         L70ef3HcerGgADWaNjDf2FbcbsSajdD99EYeHg60a/1jSJ+8bu9kU21rGjGZaqx+82Jd
         dED4X/V70S6f2S1Y2M0prHSQnQtTM/QqMByhgcrLxG4D+gHTaUrWQzWbXRzUD7vPHAXK
         W2BwbCd1IiX5vjv6TH+p8SieTV8j+pMdQ0DMyiLwLmg+TbK9P0lUJOUPWiZpga22xu6w
         7/Lg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798267270; x=1798872070;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jMKTEo4/g9sER63xssJ9WUowv+dGWR+AWRcTFbSa0G8=;
        b=BOIOczRvp4uhhd+LTapk7CtRbQq7jYEjtV701ZZLEhLiGUw5uXvD+ND+bgRBSksyfR
         MsaRDQZ+a8AwTvHSlTl4x8m6bwpP2Rp3Mh9cg1Ji/A8qLc5NPptQ8Lz5Plw0o4Zm95lb
         HrJchdGlOfvST49CFssXtSgNiHgBfJVQdLWSlFaPR/ucSnuIfI9oa1Yggx4i7/WDEqcD
         7R9jQJycGgA/X4/Qos4T0SmEEAvvzaJ0ROnZy6ywT9ptW0/TYtvDv5bd4fnUVNy8bt/U
         W2st3f+9Lo9zR9vxzrJrKUGJ7BEYw8WPOACjIvou25ED3MjrHdLjdL5g9nPzajQluZnF
         3N2g==
X-Gm-Message-State: AB4q+uEBTFMxPsGaaVxThSPM0TGh7UHsHEtRTAM6HoUp/hlsMErGYGip
	WurYZbGCTj4HqTw0LdLTOp7gAWWbjRVfWNEdHfgC8vzEWs3+rqeYlu5TETdU1zKNc+WQgg==
X-Gm-Gg: AZFdTZfrtfG2bV8DC/434rOPMV0zC9zKhGeGaCeqTdBifgPqIdFKdn6AVXrXOkJzd88
	Ae3MrfiQBlrCqu6t6hWc6nt/AQ5hlJbxoJaalT8zu1CNJQ0BRR/Pfct0q4osRb1zxBHiHsf4i6J
	rha4pEFGJxyc4AW+cx5bIEOpcsxCUh5+/wWjE8+FBAkPPCVTuW+ZsmQ9tQuXdgi/2wD2IffU8V0
	M2o8lzOSJfAW/yhTt6Yyvq/2kuriIqmGnoIKWNIuhQeURmLmsL0EjDFiCl9ye7hTTWXqUuHwZbx
	fVa/94lid8jRYyWdYPh+8mAMaxdxyJtcXi8GBovpLLNQjIoau2/O5atGo1q1BZwDjQgztFGalxw
	TGxTWJ4Cd7dTIfIqE7CE7Cn0Z6V3h0kChsX6LSklGFUyJGjVTvXxK8YyqPjKTu3dhGUxvhCSQqK
	EgCyfK2zmklPmOEC7Nx/z8/jPL0vmeEOb2KatnWNp/r/8Gl1ewZhQHXKnoOv6Aig6WD6WZPFSps
	5Cinikxoj2FIbueXQeRXxeI8P2OXD5tb0nP6MPtKCI8pSGk4Xxea01RlzAvdFEqTSgRb0t6MYMR
	8bGtNyhnojW1J1ixzT23NZMsmoJoRg9XKCaglC0FnFKiVXc68cMVi16OGfb+COIRX0qECvCFJVt
	wHr9QeVqeEOC8bYEUOUvU
X-Received: by 2002:a17:903:32c3:b0:2f5:a1c5:bdf5 with SMTP id d9443c01a7336-2f76549dc4fmr102820555ad.2.1798267269255;
        Fri, 25 Dec 2026 22:41:09 -0800 (PST)
Received: from zhenzhongw-System-Product-Name.tail07b66e.ts.net ([188.253.121.157])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7b3cb9493sm40953315ad.27.2026.12.25.22.41.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 22:41:08 -0800 (PST)
From: Zhenzhong Wu <jt26wzz@gmail.com>
To: bpf@vger.kernel.org
Cc: Alexei Starovoitov <ast@kernel.org>,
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
	Quentin Monnet <qmo@kernel.org>,
	Tamir Duberstein <tamird@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-api@vger.kernel.org,
	Alejandro Colomar <alx@kernel.org>,
	linux-man@vger.kernel.org
Subject: [PATCH bpf-next 2/2] bpftool: Show the expected attach type in prog show
Date: Sat, 26 Dec 2026 14:38:47 +0800
Message-ID: <20261226063847.400359-3-jt26wzz@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261226063847.400359-1-jt26wzz@gmail.com>
References: <20261226063847.400359-1-jt26wzz@gmail.com>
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

Include expected_attach_type in both plain and JSON output. Omit the
field when the attach type is unspecified or the field holds a
struct_ops member index.

Signed-off-by: Zhenzhong Wu <jt26wzz@gmail.com>
---
 tools/bpf/bpftool/prog.c | 43 ++++++++++++++++++++++++++++++++++++----
 1 file changed, 39 insertions(+), 4 deletions(-)

diff --git a/tools/bpf/bpftool/prog.c b/tools/bpf/bpftool/prog.c
index 1d048f194ba0..eae005fc864f 100644
--- a/tools/bpf/bpftool/prog.c
+++ b/tools/bpf/bpftool/prog.c
@@ -443,7 +443,32 @@ static void print_prog_header_json(struct bpf_prog_info *info, int fd)
 		jsonw_uint_field(json_wtr, "recursion_misses", info->recursion_misses);
 }
 
-static void print_prog_json(struct bpf_prog_info *info, int fd, bool orphaned)
+static void show_expected_attach_type(const struct bpf_prog_info *info)
+{
+	__u32 type = info->expected_attach_type;
+	const char *name;
+
+	/* struct_ops stores a member index in expected_attach_type. */
+	if (info->type == BPF_PROG_TYPE_STRUCT_OPS)
+		return;
+	if (!type && info->type != BPF_PROG_TYPE_CGROUP_SKB)
+		return;
+
+	name = libbpf_bpf_attach_type_str(type);
+	if (json_output) {
+		if (name)
+			jsonw_string_field(json_wtr, "expected_attach_type", name);
+		else
+			jsonw_uint_field(json_wtr, "expected_attach_type", type);
+	} else if (name) {
+		printf("\n\texpected_attach_type %s", name);
+	} else {
+		printf("\n\texpected_attach_type %u", type);
+	}
+}
+
+static void print_prog_json(struct bpf_prog_info *info, int fd, bool orphaned,
+			    bool has_attach_type)
 {
 	char *memlock;
 
@@ -483,6 +508,9 @@ static void print_prog_json(struct bpf_prog_info *info, int fd, bool orphaned)
 	if (info->btf_id)
 		jsonw_int_field(json_wtr, "btf_id", info->btf_id);
 
+	if (has_attach_type)
+		show_expected_attach_type(info);
+
 	if (info->owner_prog_id)
 		jsonw_uint_field(json_wtr, "owner_prog_id", info->owner_prog_id);
 
@@ -532,7 +560,8 @@ static void print_prog_header_plain(struct bpf_prog_info *info, int fd)
 	printf("\n");
 }
 
-static void print_prog_plain(struct bpf_prog_info *info, int fd, bool orphaned)
+static void print_prog_plain(struct bpf_prog_info *info, int fd, bool orphaned,
+			     bool has_attach_type)
 {
 	char *memlock;
 
@@ -575,6 +604,9 @@ static void print_prog_plain(struct bpf_prog_info *info, int fd, bool orphaned)
 	if (info->btf_id)
 		printf("\n\tbtf_id %u", info->btf_id);
 
+	if (has_attach_type)
+		show_expected_attach_type(info);
+
 	if (info->owner_prog_id)
 		printf("\n\towner_prog_id %u", info->owner_prog_id);
 
@@ -589,6 +621,7 @@ static int show_prog(int fd)
 {
 	struct bpf_prog_info info = {};
 	__u32 len = sizeof(info);
+	bool has_attach_type;
 	int err;
 
 	err = bpf_prog_get_info_by_fd(fd, &info, &len);
@@ -597,10 +630,12 @@ static int show_prog(int fd)
 		return -1;
 	}
 
+	has_attach_type = !err &&
+		len >= offsetofend(struct bpf_prog_info, expected_attach_type);
 	if (json_output)
-		print_prog_json(&info, fd, err == -ENODEV);
+		print_prog_json(&info, fd, err == -ENODEV, has_attach_type);
 	else
-		print_prog_plain(&info, fd, err == -ENODEV);
+		print_prog_plain(&info, fd, err == -ENODEV, has_attach_type);
 
 	return 0;
 }
-- 
2.43.0

