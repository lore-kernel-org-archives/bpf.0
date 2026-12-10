Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796891883;
	b=m0DayNmo0tdT2RRniMO9gPHjIRXNEYVWnVs6+r6DEXwZXj9kH4cIHHMgzu+wl7/18cZl
	 DoC8Je+rFBhIB+VMGaOvOE6IkxiV9yhSoSgFidT8Oqbid0yf8QoHDX8ee6/toItrVOZ3O
	 dtr9U0DNbwqalLaZJlOmWheUa65XuymCc7P267Z/8cUCoArUhUG+DHC0AKhx1sJH/Go8B
	 nIhXPXo0tJjqajrKyhKxzCnqXMzqEZ9Vrhv+lER6A20Z+nPDAJFPPUYxgbKlsHhSOR1fj
	 +/x/PZbLG/H4KYorScf9QYsVKj7JH2MYWGpS5QrkoQM41nsbXSQltS8Dp8LeQqhJnmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796891883;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=buFrn/RF0KLI9z7WGEHO44WCc5pA+QCHEatm43eKn/w=;
	b=YYSLHPPA0I3CX8e1fbx11lePtpQuySb4Aksz/yVik/AGBEvBwRxdHwIoeRpPq3ZFrJDa
	 sSZn4Q7LPkq6Hk7qs6oPsUeW3EzIqXc19uZ6CgemNpK98i0YP76bWruxsVFF7zndiNOuM
	 UrVGUPOAVC8GLN08APfMA8dyAw1SHJIkpw0GmQ4R36HBvjn/g040QbJvvLOCFnufTzVuK
	 Jx4PP1x26taVPWfwjP/yQ4Y6abzwR97JmQcuu3DHJJ/tQYcbf5ZGLljHnWt1ZfOyp+gKG
	 waietkqCaTIiEY2I0xBH63tbOxFPGAOBHF12PAd2A4Q6GlAfZKU341gvJ3gASC2Ioeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="N0/uTnR0";
	arc=none smtp.remote-ip=209.85.215.182
Received: from mail-pg1-f182.google.com (mail-pg1-f182.google.com [209.85.215.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB2DF606A323
	for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 08:38:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB2DF606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N0/uTnR0
Received: by mail-pg1-f182.google.com with SMTP id 41be03b00d2f7-ce174c97d2cso192786a12.1
        for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 00:38:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796891882; x=1797496682; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=buFrn/RF0KLI9z7WGEHO44WCc5pA+QCHEatm43eKn/w=;
        b=N0/uTnR0Pc9geqFaCDpXxedHr1kchAUdiUIYQtpMa56JuD3QGPw9Q/X3c0fXAwDHmJ
         az/KbO72zjbMhatbE9n8u8d+J0jGoEBABV5GoWQ8xqz0tl7nMIg2NfXwC/Vw0vMNritj
         YcX+xL8Ut1tNnzcgDV3zcNye8/PHpmg12Vx6IvNZJX1D6e5ESnTTPPJ1b+Cij74Sz40r
         oKT1q2EjTBOQikl5krVncHAQxdt2oSSzXDBX0fENki9pzTcReVsylGV27a9clhIBZSK6
         0lwW9wOAXUned+XcVSpaCSglKab7ui9ajNnVlb/ka9KhIeo5gnlhSXWAwrE8osgS4T6i
         O86g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796891882; x=1797496682;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=buFrn/RF0KLI9z7WGEHO44WCc5pA+QCHEatm43eKn/w=;
        b=nmIYfolPAxVxej3HQ2RMQfHz4oLDbH6CNIUEQt5FxA7wpPH7aKLkQI6FC//RW3X6kr
         iGsYCU7fFPuIdEKEQ362eTs7XGxUrjtCzSNc0iP1k7KyW4g8VSsMQQ20uFhp5D5l3EA9
         YvnDVc8UDAxHBxfME2nq9bRQYY9Fx4PxxUZVAHt0wAhl8A4O9Kj8EK0KgRxRBxHTPGID
         TQ+ITTXNnVqaONceaYlzSWMym2Xg8kyKOW9N2Mpex96zBFWopfV0wepSK4/ryiAZ72y5
         cLtC9/gsCyzJNRr0WyuO5JcGca1npW5BS0vkqlKhL7aM2MTB6mRMkt/GFGxNIgvBQN5V
         ikww==
X-Gm-Message-State: APuU4Z9fGznWSpRf8LhhCBeTIvrRy35+IP0ZpxNRq1xdoLbbKdfSm71I
	riW+/TzYHXUTam9zqO5gY328C6sHEN1omvmCaTcZ7NUxCuVYfqhFYXg9c/cdSKrdV58RgQ==
X-Gm-Gg: AZFdTZcLKcznktD91RgCMa5lOvHTgl/nvbcnlqADPG6jNVSG8Gn8ZP+3cby0sZ08Kqh
	3a79x1zVZ9b794EIFE2wjqijjK16N7rR3i+Yv/vFqjLsshcs0Fb7d3AGEYZ602QbKqucyREgwXG
	iGHJ5utNISEZcw0vmaOeCXT8/Of9aBtUVjyF9SEpsjU9rqDe6KI17P/CIdOS69JC5IvVDhNv8O5
	TtA0Wdih+LI2nYdSnluxo7r7HoidUIuUP0jqX7bRL4xfwIlIjgSYyLxQ0rRLS4HEQHUKExc31gH
	iR0JwJZXAiqg/KE2YKSWjbJvkAsimoocAyCnhFr0VBjyQlKBqrKHNvpWWybtFrODd7Nxlwm6ufx
	6dg03EKbXz124ELa3b+tU4NEmE3bN6Qim02Sv7Vtg+iOENF64Rnqum3m3SMbOzHpoUvsfZaOzdP
	41BdVHcCaaNJYvDZuyMEBYoQ1f79Qlxu90u7eHklB186ZXK6oxRQ6GtGMlFXliY+NA9hQpKIyus
	tHkZIyYw1UKhONU4bSEWqd3qoKpErzslj1usaiCAAYCRbZEYJyVMEL3rYlJzbd+IcKDYOMBNZIj
	/gh7RSihdQd3HjSzAzvdyEiRIq+SbCMzTw==
X-Received: by 2002:a05:6a21:9098:b0:3fa:cfec:2270 with SMTP id adf61e73a8af0-41c5ac08cb8mr5244736637.14.1796891882162;
        Thu, 10 Dec 2026 00:38:02 -0800 (PST)
Received: from dreamer-R7000P ([52.141.46.75])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce17473f884sm3034572a12.20.2026.12.10.00.37.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 00:38:01 -0800 (PST)
From: Haowen Deng <denghaowen59@gmail.com>
To: bpf@vger.kernel.org
Cc: ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	martin.lau@linux.dev,
	song@kernel.org,
	yonghong.song@linux.dev,
	jolsa@kernel.org,
	emil@etsalapatis.com,
	ihor.solodrai@linux.dev,
	corbet@lwn.net,
	skhan@linuxfoundation.org,
	rdunlap@infradead.org,
	linux-doc@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH bpf-next v3 2/2] selftests/bpf: Cover CO-RE integer type differences
Date: Thu, 10 Dec 2026 16:37:24 +0800
Message-ID: <20261210083724.1489-3-denghaowen59@gmail.com>
X-Mailer: git-send-email 2.56.0.windows.4
In-Reply-To: <20261210083724.1489-1-denghaowen59@gmail.com>
References: <20261210083724.1489-1-denghaowen59@gmail.com>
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

Use long long in the type_based___diff fixture where the BPF program
expects long. On 64-bit targets these have the same size and signedness
but different BTF names.

Include comm in the local task_struct to check that plain char array
elements match across BPF and kernel builds. Also check that neither
signed char nor unsigned char array elements match the kernel's plain
char elements. Testing both makes the check independent of the default
signedness of plain char.

Codex assisted with adding the char regression cases and running the
CO-RE selftests.

Suggested-by: Alexei Starovoitov <ast@kernel.org>
Signed-off-by: Haowen Deng <denghaowen59@gmail.com>
---
 .../testing/selftests/bpf/prog_tests/core_reloc.c |  2 ++
 .../selftests/bpf/progs/core_reloc_types.h        |  4 +++-
 .../selftests/bpf/progs/test_core_reloc_kernel.c  | 15 +++++++++++++++
 3 files changed, 20 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/bpf/prog_tests/core_reloc.c b/tools/testing/selftests/bpf/prog_tests/core_reloc.c
index 98b3c5fb1..70c05059f 100644
--- a/tools/testing/selftests/bpf/prog_tests/core_reloc.c
+++ b/tools/testing/selftests/bpf/prog_tests/core_reloc.c
@@ -559,6 +559,8 @@ static const struct core_reloc_test_case test_cases[] = {
 			.comm = "test_progs",
 			.comm_len = sizeof("test_progs"),
 			.local_task_struct_matches = true,
+			.signed_char_task_struct_matches = false,
+			.unsigned_char_task_struct_matches = false,
 		},
 		.output_len = sizeof(struct core_reloc_kernel_output),
 		.raw_tp_name = "sys_enter",
diff --git a/tools/testing/selftests/bpf/progs/core_reloc_types.h b/tools/testing/selftests/bpf/progs/core_reloc_types.h
index 6d758e74b..38d9a3c0a 100644
--- a/tools/testing/selftests/bpf/progs/core_reloc_types.h
+++ b/tools/testing/selftests/bpf/progs/core_reloc_types.h
@@ -14,6 +14,8 @@ struct core_reloc_kernel_output {
 	char comm[sizeof("test_progs")];
 	int comm_len;
 	bool local_task_struct_matches;
+	bool signed_char_task_struct_matches;
+	bool unsigned_char_task_struct_matches;
 };
 
 /*
@@ -990,7 +992,7 @@ struct a_complex_struct___diff {
 		struct a_struct___forward *a;
 		void *b;
 	} x;
-	volatile long y;
+	volatile long long y;
 };
 
 union a_union___diff {
diff --git a/tools/testing/selftests/bpf/progs/test_core_reloc_kernel.c b/tools/testing/selftests/bpf/progs/test_core_reloc_kernel.c
index ee4a601dc..38f145c2c 100644
--- a/tools/testing/selftests/bpf/progs/test_core_reloc_kernel.c
+++ b/tools/testing/selftests/bpf/progs/test_core_reloc_kernel.c
@@ -22,6 +22,8 @@ struct core_reloc_kernel_output {
 	char comm[sizeof("test_progs")];
 	int comm_len;
 	bool local_task_struct_matches;
+	bool signed_char_task_struct_matches;
+	bool unsigned_char_task_struct_matches;
 };
 
 struct task_struct {
@@ -37,9 +39,18 @@ struct mm_struct___wrong {
 
 struct task_struct___local {
     int pid;
+    char comm[16];
     struct mm_struct___wrong *mm;
 };
 
+struct task_struct___signed_char {
+	signed char comm[16];
+};
+
+struct task_struct___unsigned_char {
+	unsigned char comm[16];
+};
+
 #define CORE_READ(dst, src) bpf_core_read(dst, sizeof(*(dst)), src)
 
 SEC("raw_tracepoint/sys_enter")
@@ -109,6 +120,10 @@ int test_core_kernel(void *ctx)
 		comm);
 
 	out->local_task_struct_matches = bpf_core_type_matches(struct task_struct___local);
+	out->signed_char_task_struct_matches =
+		bpf_core_type_matches(struct task_struct___signed_char);
+	out->unsigned_char_task_struct_matches =
+		bpf_core_type_matches(struct task_struct___unsigned_char);
 #else
 	data.skip = true;
 #endif
