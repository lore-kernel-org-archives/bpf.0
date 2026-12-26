Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798298306;
	b=lMsN8j/TrnLqCNOElGs3+gYkOQ5ZGKX0q5+Y7r55WroyE+4xH44nC9CR/jEP9Ab50Mwi
	 cDDUwakwO2+9PSJyKSjZtM+/O6qMJjKp0HZRchYhk+B03WBEvSqAGzs5nWAKMN7nfVoK6
	 4baHsq7EBVxAbr8Ne6V8a3MvFGEIKIXp3rDZOBpiiyaG2u/5nRVcc2GS29oubOlD8kjGq
	 ga2Hf/9SEU8YqKvt7YVsD1kWI928zTr5ZJz7Z9EJ5uWrrGiL2uHgMO18rI+ng6jrMzE5V
	 JEG7DLevzg3oKEHs33OMCThJ8q5eAdP9qdoO9/aJryXDT0br1XR519DmJ31ZYDd8sOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798298306;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yceWTYATR9LdGJ6lfOdleQrVSP8gjFmdZv/Ri/Mp8DI=;
	b=UqFH1pQqR0dbK4alfIIKvZUBnZr6nSBRrmtw84Uvrj74hpoZ3bOekWCBnFnL4qi0dT0b
	 QEFrJA+JO2c0zoyUWwZJ0iN8dj3KyIQMSiXE9R6NM3C2swSpqiuBslSJMXbB4HjJ0bbUh
	 Ni9nH5ilR10es3sJpIs9UaKngl7RwDNgx8I+oLRpAmGIKt72l5OZH3OdpB6b0vi9FCYKa
	 QbFj5OU78t4wKBlKm5bR1VlKtCffK84RJoRd/5w8I+C2ENymLvgvH2scdrUCHcgC5ptN0
	 seJ+w8TL/O2kUstepWHW3LCJXQG1WJLmbx+CRSEdms1jEsUKFSDJZgLr9Ri3UmEaG7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BFgReAe8;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81D17606A31F
	for <bpf@vger.kernel.org>; Sat, 26 Dec 2026 15:18:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81D17606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BFgReAe8
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bd8159a322so32322605e9.1
        for <bpf@vger.kernel.org>; Sat, 26 Dec 2026 07:18:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798298305; x=1798903105; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yceWTYATR9LdGJ6lfOdleQrVSP8gjFmdZv/Ri/Mp8DI=;
        b=BFgReAe8uYmXcVlXy02uzMSODQQOMXTRL0PfGry8+EzzMLgL43bYJrox+S3V/mJuYY
         dqNmX92xtDVfhXRAAzZbjXeLVVzFtNGC1HxLW6FVuFJelGmpNnxAAY3JwZw+k6QhEMrG
         QWpjLaTVpHB1x0VVdd0VP+bP8HsECxD9fHXi5djohrCyyHuPR+Yum9qTC5bwzzb9b+un
         BpfjficEHnsHo7WQfYbdGd+XmJpQlU/5l+LaXYVOdQyUTPaN8N6Og0yjDKJKDyNNt2uo
         4wmhX6z1rwvY85nIFgInIaqJBkiSz0enNU402U8yuypJUEPfz/oQJ3+3Ddf+vdLSpW7f
         gzlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798298305; x=1798903105;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yceWTYATR9LdGJ6lfOdleQrVSP8gjFmdZv/Ri/Mp8DI=;
        b=JX8tPM2jdz1amOOYwnVBHnG+nt9gXrGF7bjXYrCVmQa1pq5Z7Naa3Knv8iMuRG9ODK
         SobQ2o8IzKcfvpzX2q2f7iqONQYj5UBQU+LnkUWNSa0SkbG4tZAyk4b/DuvbH1kGI5Zt
         QfMT6wMoS+FCMOEjSezEHrwjXoSvF6BVPJyL5eWhH0W7HTiNvXdgwEp59QdlFJoL1sdw
         r/OoWuCoRFRwqgIgxFVvqt/5CighTqQfq634p6k3R2F/hbK026N37KUfBe13hoAJMC3j
         MSm/KIqX+FaKNqdKnL9PToLbqBqD9+u0TvCbDvTGfH+Hz4zI0r02odF7GVG17Uyf5Ocp
         6ECQ==
X-Forwarded-Encrypted: i=1; AL+hErHrYZKETIM50gNdDr7ga0ccfwYa01mSlZMr3yr5BaH7DDw6IsCIs7HUUmltiNYDBGStNn8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEU+rICRaFoDoPIy0VNFWX2j8zSMeLL06xxLme/qmo2mSvICwJp
	lgNcdjdHVYn6NO1FunqtPMJoMyQ6sfNZ1NRpGd3Ph+eyCtsMHQ3dHi+f
X-Gm-Gg: AZFdTZcQxwaSjoIIc0ghHCCB4Q2RBB5VBtmljDraAMsPHaaE4VAG70uEkEq/aK1YZc8
	p90F3CfAQERNXzQ04bAJ5e3qae30W3kg8gOHrJTuokczPhOhhkwr/EDfYS37AkF+ZUpGGUQwNt4
	2O4yNuO1/xOb9tUhxIg3EuorW8v6pLyJxFtIryg6mZFUTt3O8wopjshulnqfUqW8mVfEH7xGzbq
	u2gofID//tHFWwePFDjoz2Tb8kVVZ77QaOQ2jIHB7PE0d8VLzzk5y2OfMg/j43jWxjbLxiBCbOa
	FZ2sxIuszwvFzNwJUlwvahTAfP4S6E+qsSGgQkY9uoZxkikmEizOQPBjnqNFbG/QQqX6uksSuxr
	FUQW178a/G2e5WBew/3g7y9fOdBHnRhMN+DQlkytymQhMB/eJEpdej/P7Hknx7kIBolQJHZyKF/
	b5rx8SWRr78m+HQNesI3mLEpSXMSJiYEZhf568C3t8E4s3uMDkKgjaMcywnLRqSW2Vzir93IiN+
	4d87Bk3AT1QjMnGFzfAntTcmCn7GKB1um+t+MfPpeFVB2T/Bd4RJ/ZlAqUacKvvP9JhkaA8d9xt
	FhyURUVqZXrbuk67BE3RrtiaeBt4lBynzGEw8jea1ganKhVi0wxuhmuUYRJkZe1IVYBDn7XynaT
	JYNoppyLpjm5G+nd1gDZFbYDH6r38qs4i8BBf
X-Received: by 2002:a05:600c:a00f:b0:4bd:c852:6e34 with SMTP id 5b1f17b1804b1-4bdcf8c1cf5mr257561875e9.17.1798298304918;
        Sat, 26 Dec 2026 07:18:24 -0800 (PST)
Received: from al ([2a00:23ee:16c0:366f:c8eb:bfe5:8c68:930c])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5d3a5f4sm516908445e9.15.2026.12.26.07.18.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 07:18:23 -0800 (PST)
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
Subject: [PATCH bpf 2/2] selftests/bpf: Test a retry in the dmabuf iterator
Date: Sat, 26 Dec 2026 15:18:01 +0000
Message-ID: <20261226151801.371978-3-aaron.ilift@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261226151801.371978-1-aaron.ilift@gmail.com>
References: <20261226151801.371978-1-aaron.ilift@gmail.com>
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
next read() doesn't run the program again. Without the fix, the iterator
starts over from the first buffer:

  subtest_dmabuf_iter_check_retry:FAIL:runs after the end unexpected
      runs after the end: actual 5 != expected 3
  #135/5   dmabuf_iter/retry:FAIL

Signed-off-by: Aaron Lloyd <aaron@iterationlab.io>
---
 .../selftests/bpf/prog_tests/dmabuf_iter.c    | 20 +++++++++++++++++++
 .../testing/selftests/bpf/progs/dmabuf_iter.c |  9 +++++++++
 2 files changed, 29 insertions(+)

diff --git a/tools/testing/selftests/bpf/prog_tests/dmabuf_iter.c b/tools/testing/selftests/bpf/prog_tests/dmabuf_iter.c
index 1a5dc1adae73..f6f1acb1623c 100644
--- a/tools/testing/selftests/bpf/prog_tests/dmabuf_iter.c
+++ b/tools/testing/selftests/bpf/prog_tests/dmabuf_iter.c
@@ -265,6 +265,24 @@ static void subtest_dmabuf_iter_check_open_coded(struct dmabuf_iter *skel, int m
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
+	ASSERT_EQ(read(iter_fd, &buf, sizeof(buf)), 0, "read after the end");
+	ASSERT_EQ(skel->bss->runs, runs, "runs after the end");
+	close(iter_fd);
+}
+
 void test_dmabuf_iter(void)
 {
 	struct dmabuf_iter *skel = NULL;
@@ -315,6 +333,8 @@ void test_dmabuf_iter(void)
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

