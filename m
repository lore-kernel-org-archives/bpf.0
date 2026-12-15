Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.224
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797330064;
	b=RktCjINllShUonQkF5KDTC+C+5E7qBOz5306ECU8gW8oaRdadlEqQ25dwmy4UBMgEfoh
	 egFX0U+0wybqWk+g+4UHw5sF22v4jtQyh0XF79rWOxgXDcMW2y9/Phvp0mHIn7y7NUiXX
	 KIURbfa+Z7Q/uz2fCXz0gozP9f3I8ceoqLhXXIHM4XyIODZi8yDNHNLEjCnk4Sx9hTtgO
	 aUgH57hgV4hu41sV+zLsTHewMz6ZZgMnaXZYKUi2Y55SWUnvHc24hD08OlrsLrA77x/Nt
	 4r+TujUVQ6ckHzKkqjiIKCSUV+nzIhADg2pgt6dbJpNCOX8/5viL5JbhcyKDg9PG1tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797330064;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jD5lZgETEAiN4INgGVJH74E3xlhlPrrxvFwZuXJ1kX8=;
	b=QahjCLUlAvcjZsAEiYghs5D5cEhb/p+nLmcx6sqS9Nrdqqz9iR1S7DXCRl7yt1LePzUS
	 NHMg/AM+f0dZWk2iRoU1Uz+PJnyqF6kxy1y53uFQXSBujx23rZFyi0uSRqASz3DF/kSHx
	 LsEcWWp6ys+F/ge9MrHMgVLL6bB/APRhmZgsFQh/EZdQK3NC9slZnY0Db8w0/4PhTw22O
	 lPLa1XDbnnne/lLIwZo2qoA55X8I7WK7R4U8RMBCRw4ZMhr+xdzyHZZ0L/n+hxx4yktZU
	 TEVRNZKxSym3HIbMr2DuiaWrCATa/mCK56KSyo9KCT9ltZrNt3fzbWt32rwS1uMZ89A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="Kqv/76It";
	arc=none smtp.remote-ip=95.215.58.224
Received: from mta1.migadu.com (out-224.mta1.migadu.com [95.215.58.224])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28B78606A322
	for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 10:21:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28B78606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Kqv/76It
X-Envelope-To: bpf@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=I4cwTmZYW3wGsNod+aBAYeJklVT/fhJqNanblnj98h8=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797330062; v=1; x=1797934862;
 b=Kqv/76ItwIPV8E9qXBwwy6TOL+idaOxgK0OXuoZoTIajcCmuD8VTS/+9Gy3VT+Z9SistyTAf
 xpBz74qY7FPJVxVH9wPMf1au6ZE+KKnyoB3RdAeN1FOVkQDlBQyivOR1d6AU/nSyVfEew2spKqQ
 aqFLz0TwX5qxlWdLyNCyttio=
X-Envelope-To: bpf@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id e283b686de517869;
	Tue, 15 Dec 2026 10:21:02 +0000
X-Mizu-Trace-ID: e283b686de517869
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
Subject: [PATCH bpf-next 3/4] selftests/bpf: Test cgroup struct_ops query without type_id
Date: Tue, 15 Dec 2026 18:18:09 +0800
Message-ID: <20261215101923.12874-4-jiayuan.chen@linux.dev>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261215101923.12874-1-jiayuan.chen@linux.dev>
References: <20261215101923.12874-1-jiayuan.chen@linux.dev>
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

