Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.194
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797548038;
	b=3c8zPdysuW7P3CS6B7wC6EMHR/ZkJgT/bv6l5Gx7SQzbF2x3/e8Rg+sR6xSBGJnWfMqN
	 De//rT6lJ0AV54lAHfNLJQAwYgs2ROBpF7UTD6S9A2Q2GiTXl5IQy9o18eOifAr1EskZk
	 5m4gRfw5PZ2kxInIPFG/uTBp32XvxICkgksZ7Q7sD9sAQi4Zo+gLRYbKQsWoUzM/AHgFI
	 Smw8B0Vrt0zZl4LeMcNC7KGLUvyZqyM+a40YMX8iR3hUcX/Yxp1OhZTW3BfIGqIn6nDQ3
	 aWcu+PqyMIQz/+Meu97SlcFNZ4L5RBEADQFldHIHMPvYGN7Tr+4wx2HVX++TMEgucrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797548038;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jD5lZgETEAiN4INgGVJH74E3xlhlPrrxvFwZuXJ1kX8=;
	b=OISwLMeYFc2sOswI8QG0nwTR2lxPiIf3jQOqymdHhZrbVAy7Gukxlv3RHyy/pQlwhxN4
	 JVign88JiZ5WrjdoM3VZzHvVWn2HmT4qzCQTB9aApDnGGAqMnD9eMq19/RwbMi3y2Mgyg
	 eS7RMHznB7ppdlbSKTKXhJRE0r+7a40V7BIVRbCHuruJpMT2lyH1HLGjGCRvaJF0c5nWS
	 eZCF3i2lLXiZGPUUJeCmR6Al7Bwk49dgL/fTwcte3XkVuDColXG345VFPg80w38tng2P+
	 W7xPIsu//0ApJTyOWC01Zfb2DEOH9UH/86U1Uen0CpOyaT/Cn1vqgsk9yFLVfI7QA5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=BNWkcynO;
	arc=none smtp.remote-ip=91.218.175.194
Received: from mta0.migadu.com (out-194.mta0.migadu.com [91.218.175.194])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CAA5606A31D
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 22:53:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CAA5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=BNWkcynO
X-Envelope-To: bpf@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=I4cwTmZYW3wGsNod+aBAYeJklVT/fhJqNanblnj98h8=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797548035; v=1; x=1798152835;
 b=BNWkcynOwSEKfe2H20WQ03tvDtToi2Qsc7rGyHb2g3jW3LoQA/GA0U9J+Nza+xt1k2aua3i3
 KLt95Wp2ErLwtkF7ztQPKVzQl3JfcVHuwCM4cWmD13VLH5at6GaHVcTS9jCCxhTjs9P+HAcU8Tm
 W66TFuKsYLinaAgksIDjDRuM=
X-Envelope-To: bpf@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id daceb9358e6687ed;
	Thu, 17 Dec 2026 22:53:55 +0000
X-Mizu-Trace-ID: daceb9358e6687ed
X-Migadu-Flow: FLOW_OUT
From: Jiayuan Chen <jiayuan.chen@linux.dev>
To: bpf@vger.kernel.org
Cc: Jiayuan Chen <jiayuan.chen@linux.dev>,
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
	Quentin Monnet <qmo@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	Hui Su <sh_def@163.com>,
	Amery Hung <ameryhung@gmail.com>,
	linux-kselftest@vger.kernel.org
Subject: [PATCH bpf-next v3 3/4] selftests/bpf: Test cgroup struct_ops query without type_id
Date: Fri, 18 Dec 2026 06:51:03 +0800
Message-ID: <20261217225220.14115-4-jiayuan.chen@linux.dev>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261217225220.14115-1-jiayuan.chen@linux.dev>
References: <20261217225220.14115-1-jiayuan.chen@linux.dev>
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

Check that a BPF_STRUCT_OPS query with no type_id returns the attached
bpf_tcp_ops maps.

Signed-off-by: Jiayuan Chen <jiayuan.chen@linux.dev>
---
 tools/testing/selftests/bpf/prog_tests/bpf_tcp_ops.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/tools/testing/selftests/bpf/prog_tests/bpf_tcp_ops.c b/tools/testing/selftests/bpf/prog_tests/bpf_tcp_ops.c
index 6435ed1c2cf6d..f417ead9c231b 100644
--- a/tools/testing/selftests/bpf/prog_tests/bpf_tcp_ops.c
+++ b/tools/testing/selftests/bpf/prog_tests/bpf_tcp_ops.c
@@ -234,6 +234,16 @@ static void test_query(int cgroup_fd, struct bpf_tcp_ops *skel)
 	ASSERT_EQ(map_ids[0], map1_id, "attached_map_ids[0]");
 	ASSERT_EQ(map_ids[1], map2_id, "attached_map_ids[1]");
 
+	/* query without type_id: expect all struct_ops types */
+	memset(map_ids, 0, sizeof(map_ids));
+	query_opts.type_id = 0;
+	query_opts.count = ARRAY_SIZE(map_ids);
+	ASSERT_OK(bpf_prog_query_opts(cgroup_fd, BPF_STRUCT_OPS, &query_opts),
+		  "query_all");
+	ASSERT_EQ(query_opts.count, 2, "query_all_count");
+	ASSERT_EQ(map_ids[0], map1_id, "all_map_ids[0]");
+	ASSERT_EQ(map_ids[1], map2_id, "all_map_ids[1]");
+
 done:
 	bpf_link__destroy(link2);
 	bpf_link__destroy(link1);
-- 
2.43.0

