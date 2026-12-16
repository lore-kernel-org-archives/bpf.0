Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797385330;
	b=W3FiBpKqyqXOUKl2La0IZP37La3wP+EYPaUUM4XD9CutjlcNFhZ5VX8U1gxmFZRTdbG4
	 gFkMLLgm6uFzdpEsp1b+zEjn5kfh147oVIWSylXaUbAjpUkOoT6mOHG5c/S6r3XYaXQPD
	 mbegz+v2dl9SqR/42wjQL513b2TXNevJtWC92WT/sCXJkjOvFU6X+ZMl1cdO6YMXPWVsO
	 PfBSxwZflO7S65cn0cuoUoH8Hhu+wbgR1lTfYPqL+RLBXTlgM6cMroKG+0rSDgnMQ4xR0
	 BZXremLPah9R7EDUjr1sElKySAutdfExnoHEG5tC5nCSuYMYV4FqWuvfIuyP9d1b08A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797385330;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=PEu9Ff+bthd6wmFYG5y9t3IkrYtW3HY1tUr9T/BElNQ=;
	b=GkiFnQCGqEE7vmLU28Jxr9b8H9njdk6BFsj2N1XlNR7HiTBKkj8zbuivnuapmpp8n8dW
	 aInm3xJj+XmZCL0xY1O6UByZ0569lpFJJYE4id2gZ/xN/GWABEYibuZ+RTUCCuGAk9kXx
	 lyGyk8HDHbLgbWI6K4XK3IBJfPs3A09fYRJD0110KA0PfWmuRlJpyfb66gumQ1Wt9JIhc
	 G/F5/kqrZdePl8O9c0IhhBC1QFezkxdzG6WFQeCbShkhybwEwAOmjMndwA7CDe7nV9EI1
	 a1mgqBhCqUU/ALKAHemWoOWysyZlZluFOTHUadHmHgWnQErD0OZj+wUQ2CAns0adcyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=kernel.org;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.160.175
Received: from mail-qt1-f175.google.com (mail-qt1-f175.google.com [209.85.160.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6FE6606A688
	for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 01:42:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6FE6606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-qt1-f175.google.com with SMTP id d75a77b69052e-55eba406428so14477751cf.0
        for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 17:42:06 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797385326; x=1797990126;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PEu9Ff+bthd6wmFYG5y9t3IkrYtW3HY1tUr9T/BElNQ=;
        b=IYLVqP1K3PoHOOzU86262VzPf/v7R5GpeL7CfNPxKlCTr3NlaqQJ8nIfd776U13cqB
         X21SuwPjAVG5Crlj8JnWeg9mSu7VQv7y9yo5dEE8JqvfmWMzjirwBPS//e4WHF+mmfJ7
         djLEoqjCAdnnZR+HqY+Be1ySrg8jTt9tbMdo4y6NLhO3TwZzxzDidvyQZnSkLDvWs95B
         2qOZXjf4pqm5zhc04nB6Tbuwr1zwWH6mHHVtTULU1mZv2Wq01xJjqNI1Sd+wt9d9gwDx
         XBPtqaxSXFfUih6xM2P4MmkLr34dc62TFfgkljcYIZnuyiLLIzo2TtrNOFw3A2MWZ8eQ
         M7TQ==
X-Forwarded-Encrypted: i=1; AL+hErHPOFLjqr9DNmI8dlUDg2JuRAYTReD5M9T6xcSaTTYpne+vuK0m7zvKmY2rMVqdAWJ6h2Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uF6CpeToOtTQuOPMalsF6y1/Mt+KzVKQvi+5emr88V1R32nYz8c
	W4l1jWrMaBANufTAx7FXm0DX+X4j1+1VWnKMur37DmTRqlcbsHuAh/HF
X-Gm-Gg: AZFdTZf6b4GyrEsUYMj5Wlubx4pAgDXMTNa3nLwh2j8F+XDOz+raSQbmDjDFdbO31xV
	NlUxO39AqH/kdUlBB0UzR1jMnNKfyWynobWhLwFKIJd7c6TIfYDCeIp8Hm657To5JqCIXVPVUPY
	ZEw9MLCav503t/4iNJZ/Hzqt9PrxjapgCh3ensot8p32X2M7k5Nzq+Ze+7gcZPDz6ARnMYyrjrw
	VxZsmUF/e2vVSfnPEgeK0WwwKv+c7bhCR457Xpwlr0HSyLYmf5dID8nmaeHHKBPDW/IEGAJyrSQ
	YTC6gz9L+5NkeYR+lUDdINIlnyymhmAcwAX6H622dOSEox78jqNPKelsD9xzMk5fRDMrxCvH1Bv
	AOawEEmt4Mp9OywtwwlUCV1X+E4gsQMuRXedV8CejbNsQ4oFN8W+qBZqGKvxIXLytwQ9fV2hW04
	EYYoBVxZTiei0sjSaknyGOpxmcNWPCS5RJPFw/YnydziadR/o1TAjHjBoWNqsp6okjdeiUv4o1l
	OAsZ5Oeg92NjuXD6oGcXHIUEYt6wGD2TN3Ecom5sAKi9TqT6WtMLiJpmknIKYJ/ozDHE5qeI6fp
	dSPV0Ztz61Sbw6aj0xOoIGccXFN029toeje+sftdEmrSgUbbwwfNyi4H2X8ZIUuDWquCexM8ZeL
	+FR6nHACByYm4bDi1xnd6IhxYA9m0ndSjbr02PBiwHsykQPUkZTlQvlMG4YTPoJfc+jwxcT9FxA
	==
X-Received: by 2002:a05:622a:4c1a:b0:535:a5fb:6459 with SMTP id d75a77b69052e-5603ffb7dd1mr9979221cf.68.1797385325483;
        Tue, 15 Dec 2026 17:42:05 -0800 (PST)
Received: from localhost ([199.170.132.196])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603e09d06bsm8127881cf.15.2026.12.15.17.42.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 17:42:05 -0800 (PST)
From: Tamir Duberstein <tamird@kernel.org>
Date: Tue, 15 Dec 2026 20:40:12 -0500
Subject: [PATCH bpf-next v4 5/5] selftests/bpf: Verify ringbuf callback
 semantics
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-bpf-ringbuf-fixes-v4-5-4cf8b13d31ed@kernel.org>
References: <20261215-bpf-ringbuf-fixes-v4-0-4cf8b13d31ed@kernel.org>
In-Reply-To: <20261215-bpf-ringbuf-fixes-v4-0-4cf8b13d31ed@kernel.org>
To: Andrea Righi <arighi@nvidia.com>, Andrii Nakryiko <andrii@kernel.org>, 
 Kumar Kartikeya Dwivedi <memxor@gmail.com>, Xu Kuohai <xukuohai@huawei.com>, 
 Bing-Jhong Billy Jheng <billy@starlabs.sg>, 
 Martin KaFai Lau <martin.lau@linux.dev>, 
 Daniel Borkmann <daniel@iogearbox.net>, Song Liu <song@kernel.org>, 
 Jiri Olsa <jolsa@kernel.org>, Yonghong Song <yonghong.song@linux.dev>, 
 Alexei Starovoitov <ast@kernel.org>, Emil Tsalapatis <emil@etsalapatis.com>, 
 Shuah Khan <shuah@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
 Ihor Solodrai <ihor.solodrai@linux.dev>, David Vernet <void@manifault.com>
Cc: linux-kselftest@vger.kernel.org, Andrii Nakryiko <andriin@fb.com>, 
 linux-kernel@vger.kernel.org, bpf@vger.kernel.org, 
 Andrew Werner <awerner32@gmail.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=3319; i=tamird@kernel.org;
 h=from:subject:message-id; bh=fM+AtHHMVF3vlz89cUHYr8aGbQi82HHju3rByrUhDfk=;
 b=owGbwMvMwCV2wYdPVfy60HTG02pJDNmKbwKennsndetf7XW7Z1O4FhWffCBekPnNxKGjK+hix
 JT8MrmWjoksDGJcDJZiiiyJoof2pqfe3iOb+e44zBxWJpAh0iINDEDAwsCXm5hXaqRjpGeqbahn
 aKRjoGPMwMUpAFNtKcHI8GznUivjMIEDcVtf3LujlvWL66wx391JBj4h15ecL33VeJLhf2yqXeQ
 k+Zl79gj4dT/MzJX9PXfJv5bpATccP+/SKUrjZQAA
X-Developer-Key: i=tamird@kernel.org; a=openpgp;
 fpr=5A6714204D41EC844C50273C19D6FF6092365380

Callback consumption ignores positive return values and publishes each
record's consumer position before invoking the next callback. Both
behaviors must survive changes to the consumption core.

Record these behaviors in ringbuf_n. Use an explicitly padded userspace
sample and a fixed-width BPF global value to match the BPF target's
64-bit layout on 32-bit systems.

Signed-off-by: Tamir Duberstein <tamird@kernel.org>
---
 tools/testing/selftests/bpf/prog_tests/ringbuf.c   | 34 +++++++++++++++++++---
 tools/testing/selftests/bpf/progs/test_ringbuf_n.c |  2 +-
 2 files changed, 31 insertions(+), 5 deletions(-)

diff --git a/tools/testing/selftests/bpf/prog_tests/ringbuf.c b/tools/testing/selftests/bpf/prog_tests/ringbuf.c
index 2d5f03674df8..6a513037123f 100644
--- a/tools/testing/selftests/bpf/prog_tests/ringbuf.c
+++ b/tools/testing/selftests/bpf/prog_tests/ringbuf.c
@@ -472,13 +472,35 @@ static void ringbuf_subtest(void)
 /* Sample value to verify the callback validity */
 #define SAMPLE_VALUE	42L
 
+/* Match the BPF target's 64-bit long and padding. */
+struct sample_n {
+	int pid;
+	int pad;
+	__s64 value;
+	char comm[16];
+};
+
+struct process_n_ctx {
+	struct ring *ring;
+	unsigned long consumer_pos;
+	int callback_count;
+};
+
 static int process_n_sample(void *ctx, void *data, size_t len)
 {
-	struct sample *s = data;
+	struct process_n_ctx *callback_ctx = ctx;
+	struct sample_n *s = data;
+	unsigned long consumer_pos;
 
 	ASSERT_EQ(s->value, SAMPLE_VALUE, "sample_value");
-
-	return 0;
+	consumer_pos = ring__consumer_pos(callback_ctx->ring);
+	if (callback_ctx->callback_count)
+		ASSERT_GT(consumer_pos, callback_ctx->consumer_pos,
+			  "callback_consumer_pos");
+	callback_ctx->consumer_pos = consumer_pos;
+	callback_ctx->callback_count++;
+
+	return 1;
 }
 
 static int process_noop_sample(void *ctx, void *data, size_t len)
@@ -675,8 +697,9 @@ static void ringbuf_n_subtest(void)
 	if (!ASSERT_OK(err, "test_ringbuf_n_lskel__load"))
 		return;
 
+	struct process_n_ctx callback_ctx = {};
 	ringbuf = ring_buffer__new(skel_n->maps.ringbuf.map_fd,
-				   process_n_sample, NULL, NULL);
+				   process_n_sample, &callback_ctx, NULL);
 	if (!ASSERT_OK_PTR(ringbuf, "ring_buffer__new"))
 		return;
 
@@ -693,6 +716,7 @@ static void ringbuf_n_subtest(void)
 
 	if (!ASSERT_OK_PTR(ring, "ring_buffer__ring"))
 		return;
+	callback_ctx.ring = ring;
 
 	err = ring_buffer__consume_n(ringbuf, 0);
 	if (!ASSERT_EQ(err, 0, "ringbuf_consume_zero"))
@@ -708,6 +732,8 @@ static void ringbuf_n_subtest(void)
 		if (!ASSERT_EQ(err, N_SAMPLES, "rb_consume"))
 			return;
 	}
+	ASSERT_EQ(callback_ctx.callback_count, N_TOT_SAMPLES,
+		  "positive_callback");
 }
 
 static int process_map_key_sample(void *ctx, void *data, size_t len)
diff --git a/tools/testing/selftests/bpf/progs/test_ringbuf_n.c b/tools/testing/selftests/bpf/progs/test_ringbuf_n.c
index 8669eb42dbe0..a95d4f597175 100644
--- a/tools/testing/selftests/bpf/progs/test_ringbuf_n.c
+++ b/tools/testing/selftests/bpf/progs/test_ringbuf_n.c
@@ -22,7 +22,7 @@ struct {
 } ringbuf SEC(".maps");
 
 int pid = 0;
-long value = 0;
+__s64 value = 0;
 
 SEC("fentry/" SYS_PREFIX "sys_getpgid")
 int test_ringbuf_n(void *ctx)

-- 
2.56.1

