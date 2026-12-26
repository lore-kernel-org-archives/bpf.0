Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798312768;
	b=HHXul52roeAUdK7Q8xUrWojqJswJnCda4rl50wiysVmLIUIehu5W5AyVwEhHOONXjNTs
	 8ruTlDhE6YrIUjH3Fc/jT88N/Dctg/aKeYMrSa6Y9Lwi5Fuh2uB+1yzA48t5k1mOrVo1c
	 TYE+6vSv0O996NdwqTCvCSKKF6Y1GQIZl37zcRgTmrbd1oy2kOWzj6bEVhckWMcmme4WA
	 uZYy9b4TzaAZL6kJcOc9DRAoLcgSqyBC3+NxJ0DeOpyJBZLhplwAOZJuQqY2nHHteZSBs
	 zTb/482meuRekT/S3d1rTVPMJ/8RO0MVL13SofGWjyqB25M5j9qLrtJARW1zHbZugjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798312768;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=swDOW1kNwRWCGqF+fjz8HVQxk/+Ih7dhq7DXFAtGzEQ=;
	b=rqvH6nvfgxkw3SgdDT9cMET0FrO1dlfXSFXXU2F/eXHn2gyfwZtphYInOKJ4c9mYoV4b
	 IIKu/ZEXKRwBj1de9rzXVQZS8oSyCSigmBHKDOes3xVIRbVV5g6AzMRR4uXqW7ADuZawc
	 k54Wt++EtqgnHibKUylFhC3wN4GucCnYML8/uyZF15jRe8t8rVmt6NJkGG3sEzHyOyDac
	 BROCoisd6MErTcQLsZ7ovtwdXiUT8xM6icLWQmo63gBJwDnc6oRWYR7Xt+rXA0GzfyY7Q
	 GvsrAi26qTl9c5vvRj5l1f4SPRHooiYBIDJDrSN9LGAKeeE0r8CkiEnbZgMFf1njK4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wlGNOEJd;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A9AF606A32E
	for <bpf@vger.kernel.org>; Sat, 26 Dec 2026 19:19:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A9AF606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wlGNOEJd
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bd46dde6e3so24780165e9.3
        for <bpf@vger.kernel.org>; Sat, 26 Dec 2026 11:19:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798312766; x=1798917566; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=swDOW1kNwRWCGqF+fjz8HVQxk/+Ih7dhq7DXFAtGzEQ=;
        b=wlGNOEJdGvF43q2ejiMdefsDePC6H3s+ZgOJkCZYuYFGxZkt2DjxWUDUm8Rliu1ukG
         dQZFVedK8i9cADsqLQ/cg2UZFcQWlczHDkenGdK+eaqSMfJVGeyPWtcIddkDrHG0MXB3
         a0Wc02L+ogdHyaec1g6L/TpQ2cUNMUUnIs8Go3J6yByQcqr4AZGxgBjlzszQrz1VNCNF
         STf1ev6+NvB0sVSuRkqKJhkeLasmJnlicGgTG4CDCNmoHQXeJEEUu8/TFuMetpKCboTN
         sSMo1vzLxxfvkS4/8pVbt5FGcg2IjQtn1QfP+TiwlMw0uiGnkghdDFn1+R3EXL0Iy/Uj
         Imcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798312766; x=1798917566;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=swDOW1kNwRWCGqF+fjz8HVQxk/+Ih7dhq7DXFAtGzEQ=;
        b=uhQ+iAr0Hx5hNxRayODsJvNl8FxXmPbDIGaGGSiph8eAH6vx38bsLEHMHwUJtk7uLi
         dhyt5TG4BO4qxHvltcmvlaiMCKZtWDyHX+z5pWGWHQNKDFDMGeM2H1HAihxk9uwGCaMF
         PLchE/MJim2jmy/n5LrlmylRxPHBqiazoP0G6FtywekxB2t2XLRKLPbU4EE0ORiBdXcV
         qegQ8k34Zb/mzCJ0C7FExuPyeJWIwZr4HgHJJb8yrYdQPofHbl19CokcSvvMNE0vemX0
         KpVUktmKfmYtvFLBvbUPHFWCCvcvvftKVK/VJOYoqBuEQs8NhnlLissK2qaeCAhKXoi3
         6dAg==
X-Forwarded-Encrypted: i=1; AL+hErG9ZHjc+LrdggvqJIG7pRznXmHFAPArRoSoBYCZFDp+GIfD4ch6mQu1cEt7zs0QH3gYkAs=@vger.kernel.org
X-Gm-Message-State: AB4q+uENfCZABPkcTIbkvthIgXE7bCcL/nwHoO85q+BOfpziSuC9FK4O
	/y3DpD/urpb8fSa11GoHDsNWp9MzQp76Ae5sNXXDEr9AXTaEfIloQjCa
X-Gm-Gg: AZFdTZewShskznpckkjnCTjt5kP7+o9jsQnx/ayHmf3Nz+Yd21UTU5aXVoKSwKkm4yn
	c1z0hHO3xWrLtLOe0dMGE1/dpmVNQLRa1R1Bap9yzVHe2wXFt0IvxztEaGG5msaSDH5H3RoMApH
	HoDnZrxuizCuhl6r8gqiBAPJeUlzRY5KUBpHrKqc61BCojQsiQ115lTcPAdatGPPCodpjVaqgAH
	QWSzD8dlCjkp0E3m5XcM7KQnbLQT7Pw0K93QQsOsA8J6bwNBi2IBfRhVxDMweHBXbLdlNOLKNGZ
	ksDatFzLg46oq47DaUDip0ZQQ6WngMhfpYc9eDg3YklZHtGMy2YHlQgrhHsO8jtupXovE5Mjmle
	Nt3qOEXqwVzHanDPL5RW38WLOeZ8S/ZPNTUyEVzdWbebFpvgDV7OKDlcwwsVcetwvkG/jaAJva0
	X5+Xo2HfCi6YndmXrf2U8wjAiDIA5A5gTY6zMO4FRuyAJY4NQPeKQAUvsyQwUMXHpFwe9FCgPLa
	YRCbW52O50W5La6Luzd6k2s76269FAxAl95dgaaUdv9B8/+Rmj58EcWEVk8UqULh8567jXDMALS
	PzoEYIw3IwfCDrnnEt1VismNDkIk9PTRsFKc2d8JKuUd47TEw7IuqMArdzq1D9Ss7tPcGoUsr52
	IAxGyxBZYE6my8txhKHq46zXlUxMgZeSGR2s=
X-Received: by 2002:a05:600c:c107:b0:4bd:828c:2304 with SMTP id 5b1f17b1804b1-4bdcf85bd45mr198516745e9.1.1798312766431;
        Sat, 26 Dec 2026 11:19:26 -0800 (PST)
Received: from al ([2a00:23ee:21a0:712:7c93:4d67:a40c:a0df])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm42087355f8f.6.2026.12.26.11.19.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 11:19:26 -0800 (PST)
From: Aaron Lloyd <aaron.ilift@gmail.com>
To: "T.J. Mercier" <tjmercier@google.com>,
	Yonghong Song <yonghong.song@linux.dev>,
	Alexei Starovoitov <ast@kernel.org>
Cc: =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
	Sumit Semwal <sumits@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Shuah Khan <shuah@kernel.org>,
	Qiliang Yuan <odys.yuan@gmail.com>,
	bpf@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-media@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	Aaron Lloyd <aaron@iterationlab.io>
Subject: [PATCH bpf v2 2/2] selftests/bpf: Test a retry in the dmabuf iterator
Date: Sat, 26 Dec 2026 19:19:06 +0000
Message-ID: <20261226191906.37326-3-aaron.ilift@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261226191906.37326-1-aaron.ilift@gmail.com>
References: <20261226191906.37326-1-aaron.ilift@gmail.com>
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

From: Aaron Lloyd <aaron@iterationlab.io>

Ask for one retry of the first buffer, read to the end and check that the
program ran for all test buffers. Then check that the next read() doesn't
run it again. Without the fix, the iterator starts over from the first
buffer:

  subtest_dmabuf_iter_check_retry:FAIL:runs after the end unexpected
      runs after the end: actual 5 != expected 3
  #135/5   dmabuf_iter/retry:FAIL

Signed-off-by: Aaron Lloyd <aaron@iterationlab.io>
---
 .../selftests/bpf/prog_tests/dmabuf_iter.c    | 23 +++++++++++++++++++
 .../testing/selftests/bpf/progs/dmabuf_iter.c |  9 ++++++++
 2 files changed, 32 insertions(+)

diff --git a/tools/testing/selftests/bpf/prog_tests/dmabuf_iter.c b/tools/testing/selftests/bpf/prog_tests/dmabuf_iter.c
index 1a5dc1adae73..0b552f6ef599 100644
--- a/tools/testing/selftests/bpf/prog_tests/dmabuf_iter.c
+++ b/tools/testing/selftests/bpf/prog_tests/dmabuf_iter.c
@@ -105,6 +105,8 @@ static int create_sys_heap_dmabuf(size_t bytes)
 	return -1;
 }
 
+#define NUM_TEST_BUFFERS 2
+
 static int create_test_buffers(void)
 {
 	udmabuf = create_udmabuf();
@@ -265,6 +267,25 @@ static void subtest_dmabuf_iter_check_open_coded(struct dmabuf_iter *skel, int m
 	} while (bpf_map_get_next_key(map_fd, key, key));
 }
 
+static void subtest_dmabuf_iter_check_retry(struct dmabuf_iter *skel)
+{
+	int iter_fd, runs;
+	char buf;
+
+	iter_fd = bpf_iter_create(bpf_link__fd(skel->links.dmabuf_retry));
+	if (!ASSERT_OK_FD(iter_fd, "iter_create"))
+		return;
+
+	ASSERT_EQ(read(iter_fd, &buf, sizeof(buf)), -1, "read with retry");
+	ASSERT_EQ(errno, EAGAIN, "errno");
+	ASSERT_EQ(read(iter_fd, &buf, sizeof(buf)), 0, "read to the end");
+	runs = skel->bss->runs;
+	ASSERT_GE(runs, NUM_TEST_BUFFERS + 1, "runs");
+	ASSERT_EQ(read(iter_fd, &buf, sizeof(buf)), 0, "read after the end");
+	ASSERT_EQ(skel->bss->runs, runs, "runs after the end");
+	close(iter_fd);
+}
+
 void test_dmabuf_iter(void)
 {
 	struct dmabuf_iter *skel = NULL;
@@ -315,6 +336,8 @@ void test_dmabuf_iter(void)
 	}
 	if (test__start_subtest("open_coded"))
 		subtest_dmabuf_iter_check_open_coded(skel, map_fd);
+	if (test__start_subtest("retry"))
+		subtest_dmabuf_iter_check_retry(skel);
 
 destroy:
 	destroy_test_buffers();
diff --git a/tools/testing/selftests/bpf/progs/dmabuf_iter.c b/tools/testing/selftests/bpf/progs/dmabuf_iter.c
index 9cbb7442646e..d4da81d52478 100644
--- a/tools/testing/selftests/bpf/progs/dmabuf_iter.c
+++ b/tools/testing/selftests/bpf/progs/dmabuf_iter.c
@@ -59,6 +59,15 @@ int dmabuf_collector(struct bpf_iter__dmabuf *ctx)
 	return 0;
 }
 
+int runs;
+
+SEC("iter/dmabuf")
+int dmabuf_retry(struct bpf_iter__dmabuf *ctx)
+{
+	/* Ask for one retry of the first buffer */
+	return runs++ == 0;
+}
+
 SEC("syscall")
 int iter_dmabuf_for_each(const void *ctx)
 {
-- 
2.53.0

