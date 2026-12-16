Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797422049;
	b=zlHNwov+ReUCgtCRQ6+d9SWpdIkDvrnbJNcFdLA6RSdBK+SBX5fUI32PkHmnLW4Qv/Qh
	 3biXnnSRdK7nU5T9SbQ16GCglH6+VkjDOl3E8uv4NQRo17Lx/ud0y1oCZxiiNo7LwFYQO
	 t++62JiZL7mt8D308W1cuD2d5UAExl8V3rmmO8TZ2K7UdRY4k38nOGbyurNgFrS4j8NwX
	 TXd+SzZ4H6DpP551HqQ2Rfw+YI1d07jlNwHU5K8nW5u5olXLbUmAvgAJzeoG5RtVP0x34
	 4JZQu5AJ4Zguz3pt36IoSIgPXAhy724GdUD/NmzAM6iLeeXVjvM7iawXdoPGbFZsYRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797422049;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=bSV6kpqzGoZGHdUl5yd6ADsWeRFHDA76ifOfqfhDFeQ=;
	b=paznTo9hNNIW34vBR4snducnhfMGC0LJRTmUptnDRJb9fhfHnUqOq+WqBc3VV9sFDhsd
	 hSsnkecU9M2p88kT4hPyIKxJOSShhP+Vy34R5hTw8HAkKFpVUAYWk4Y7ra/qY5KToNCDJ
	 lUrtNwiywKg/VqPhNEDzigP9hWuCQ9opcq8u0G5oUDc7wix9rRmAC5PH5mE4MK3lkW1G+
	 1TPJ5Y4u6IeuUGzS64BpVrCbqUrq/boYG4hNv2aMnVtLWL5q4HlKuRB1/r48dHeox94/F
	 wuKK9jVJvwDL72arWJWrxYh804OnPYF+VMWro1V6SlJf8mjdV803YgfzgV+15JhC6Qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Tb6Iz5gV;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37A19606A31D
	for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 11:54:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37A19606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Tb6Iz5gV
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4a42b34e930so1492599f8f.2
        for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 03:54:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797422048; x=1798026848; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bSV6kpqzGoZGHdUl5yd6ADsWeRFHDA76ifOfqfhDFeQ=;
        b=Tb6Iz5gVbywIKhR+lISfRpIGGKpr5PE8V+bwJRy8pW1WwB3jiUxC4zM8jR3bCn46OR
         MzMaz0H3C2oGMuS8noAjqK4iKWaLwmdMEn9qn5H6EsOuW3UxaW1OPk/Cd2lyAWptCwPt
         89w6O43f5zud74PVD+avtrPQgccFkflajiq60o2z0LXuA5qrigBcC9t6VjVZmg0fOuSv
         Jy3j4CvtdPebykVy4K+nVxpBevcXzCSnybiV5f8nNWcxtTDW/YqHDFHdfpeTLWGdDwqU
         tG1l4DZuqmhcAAfmL7uUnOmcfn5Ovl/ozevvWod68PnxddSM1CtE9hit4wUJy08ZXMHU
         1PaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797422048; x=1798026848;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bSV6kpqzGoZGHdUl5yd6ADsWeRFHDA76ifOfqfhDFeQ=;
        b=2uOGBUlw647WXe4Ca75XxrKEPa7iXyzqgADa9LHdJBaBIOQ3qFFNICxPyWZV+NLTLq
         X51fR8dxQIB8pG+kKA8k5LbbH7WU1XDDnjYCgjW423IeXXx6LK1AN0eLJp2XzEEMffew
         iQcdl3DFcbq1B/b/aU27uFNmLmYG60avNS218DBvCpXaEvKO+8NFcX9Y80qxbc4khzmd
         XRMRkvkqebHAVLsx1xxG+guxQDDygy6MdKB41k/bbqnFTpD7RArGPWGGS0zySKRdQLRs
         ZWR0oCheGQUA3g4V16NOjf8NStd5wk/G1+vaWYcua58upZwJWKQHxC6dnpV0rVvuiWSp
         Hq9g==
X-Gm-Message-State: AB4q+uHZh1DOTNYxsNMN/JKr4IovLUhjEAF6ZGuY4kEvYfmAIDn3HYc9
	sAR1aOHUpVseOp1GxN9i288gBxuK5ufb2ffyRREh5eE2NFi9CEGoBp+RvxbMdo3a
X-Gm-Gg: AZFdTZdIO2fkbNMUxR/aU6KpgQYeCT9fESJeGdjz/t12h8zJQjL0+03oKBj1errm9BR
	4tHbCCyM8m5r7TmRYcQKuJQLeH6xt6/464sXQMsuSt6h84cYOzBqzAvrNY/VspqglBTDyv5c7JH
	eP2IJgqeianzTrYQwAad5tLnDVOIvLO1F5gvvIvLoo2igOrAvsiyHoNf/+sMvtbjhmkVBskh7lj
	11EN6xHQiVeMcS4jigqh/uI9vVJxqaoqZ+wcX2BERzmwQ5hq2pAqwdWXMC+1SOobr4LbE7ekTe3
	dheGRx6dnxhZyiY8ztW2HBLVpgRWd98apXTGv/LczIEh9OWrFWmFXttJRLJlbybqZB1AV2K79uz
	dNN0Q25HHny4TNVCe2lqnTvqGO/z7PI79hmUCH9oyPyfUiO2yG34ondNuhMbuXKP8y+j8maHaqS
	CbjcdsbCKmG0lSCzyBvKWNPtQmz5GA2m1idkDZ0Kvs3wLBOwF5HLFSwGrL1SgWOUB0UPowTLLy/
	VF9cg2Q1pXTxSWEBPVc3xr+l+2wMkKm6mIjagO5Uwn6egUcXx1/P8IbU3bOOThGQLovX0VLe7JJ
	6C/6XgtT0+bfp8yfj9B6Vk6+pRpF/qmZpPxKRqoy0WQtPmYZqKmKrDWeuvieO32gJFcA
X-Received: by 2002:a05:6000:24ca:b0:490:9fe2:6a39 with SMTP id ffacd0b85a97d-4ea5bc7393cmr4284394f8f.20.1797422047527;
        Wed, 16 Dec 2026 03:54:07 -0800 (PST)
Received: from localhost.localdomain ([2a04:ee41:4:b2de:1ac0:4dff:fe0f:3782])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5848ad3csm5250141f8f.6.2026.12.16.03.54.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 03:54:07 -0800 (PST)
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
	Alan Maguire <alan.maguire@oracle.com>
Cc: Anton Protopopov <a.s.protopopov@gmail.com>
Subject: [PATCH bpf-next 2/2] selftests/bpf: Test FUNCs of split BTF in dedup
Date: Wed, 16 Dec 2026 12:06:02 +0000
Message-ID: <20261216120606.15089-2-a.s.protopopov@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216120606.15089-1-a.s.protopopov@gmail.com>
References: <20261216120606.15089-1-a.s.protopopov@gmail.com>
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

Check that btf__dedup() keeps a FUNC of split BTF which is identical
to a FUNC of base BTF, merges duplicate FUNCs within split BTF, and
merges into base BTF with merge_base_funcs.

Signed-off-by: Anton Protopopov <a.s.protopopov@gmail.com>
---
 .../bpf/prog_tests/btf_dedup_split.c          | 77 +++++++++++++++++++
 1 file changed, 77 insertions(+)

diff --git a/tools/testing/selftests/bpf/prog_tests/btf_dedup_split.c b/tools/testing/selftests/bpf/prog_tests/btf_dedup_split.c
index 5c15a6b7f4fb..5e0feaf46d17 100644
--- a/tools/testing/selftests/bpf/prog_tests/btf_dedup_split.c
+++ b/tools/testing/selftests/bpf/prog_tests/btf_dedup_split.c
@@ -668,6 +668,81 @@ static void test_split_loc(void)
 	btf__free(btf1);
 }
 
+static struct btf *btf_new_split_funcs(struct btf *base)
+{
+	struct btf *btf;
+
+	btf = btf__new_empty_split(base);
+	if (!ASSERT_OK_PTR(btf, "empty_split_btf"))
+		return NULL;
+
+	if (!ASSERT_EQ(btf__add_func_proto(btf, 1), 4, "split_proto") ||
+	    !ASSERT_OK(btf__add_func_param(btf, "p1", 1), "split_param") ||
+	    !ASSERT_EQ(btf__add_func(btf, "foo", BTF_FUNC_STATIC, 4), 5, "split_foo1") ||
+	    !ASSERT_EQ(btf__add_func(btf, "foo", BTF_FUNC_STATIC, 4), 6, "split_foo2") ||
+	    !ASSERT_EQ(btf__add_func(btf, "bar", BTF_FUNC_STATIC, 4), 7, "split_bar")) {
+		btf__free(btf);
+		return NULL;
+	}
+
+	return btf;
+}
+
+static void test_split_funcs(void)
+{
+	LIBBPF_OPTS(btf_dedup_opts, opts, .merge_base_funcs = true);
+	struct btf *btf1, *btf2 = NULL;
+	int err;
+
+	btf1 = btf__new_empty();
+	if (!ASSERT_OK_PTR(btf1, "empty_main_btf"))
+		return;
+
+	if (!ASSERT_EQ(btf__add_int(btf1, "int", 4, BTF_INT_SIGNED), 1, "base_int") ||
+	    !ASSERT_EQ(btf__add_func_proto(btf1, 1), 2, "base_proto") ||
+	    !ASSERT_OK(btf__add_func_param(btf1, "p1", 1), "base_param") ||
+	    !ASSERT_EQ(btf__add_func(btf1, "foo", BTF_FUNC_STATIC, 2), 3, "base_foo"))
+		goto cleanup;
+
+	/* Split BTF keeps its own foo, but only one */
+	btf2 = btf_new_split_funcs(btf1);
+	if (!btf2)
+		goto cleanup;
+	err = btf__dedup(btf2, NULL);
+	if (!ASSERT_OK(err, "btf_dedup"))
+		goto cleanup;
+
+	VALIDATE_RAW_BTF(
+		btf2,
+		"[1] INT 'int' size=4 bits_offset=0 nr_bits=32 encoding=SIGNED",
+		"[2] FUNC_PROTO '(anon)' ret_type_id=1 vlen=1\n"
+		"\t'p1' type_id=1",
+		"[3] FUNC 'foo' type_id=2 linkage=static",
+		"[4] FUNC 'foo' type_id=2 linkage=static",
+		"[5] FUNC 'bar' type_id=2 linkage=static");
+	btf__free(btf2);
+
+	/* With merge_base_funcs foo of split BTF is merged into the one of base */
+	btf2 = btf_new_split_funcs(btf1);
+	if (!btf2)
+		goto cleanup;
+	err = btf__dedup(btf2, &opts);
+	if (!ASSERT_OK(err, "btf_dedup_merge_base_funcs"))
+		goto cleanup;
+
+	VALIDATE_RAW_BTF(
+		btf2,
+		"[1] INT 'int' size=4 bits_offset=0 nr_bits=32 encoding=SIGNED",
+		"[2] FUNC_PROTO '(anon)' ret_type_id=1 vlen=1\n"
+		"\t'p1' type_id=1",
+		"[3] FUNC 'foo' type_id=2 linkage=static",
+		"[4] FUNC 'bar' type_id=2 linkage=static");
+
+cleanup:
+	btf__free(btf2);
+	btf__free(btf1);
+}
+
 void test_btf_dedup_split()
 {
 	if (test__start_subtest("split_simple"))
@@ -682,4 +757,6 @@ void test_btf_dedup_split()
 		test_split_module();
 	if (test__start_subtest("split_loc"))
 		test_split_loc();
+	if (test__start_subtest("split_funcs"))
+		test_split_funcs();
 }
