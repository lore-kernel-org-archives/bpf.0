Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797385322;
	b=RqwdsnVA7+ZPbJbGSgZwUvxF64/AIcAjhpuRqxibOBbCichIU6iwHN04APSmv4HcBiud
	 H8X6WHE22Ejqhap8vxK3Kxvi5zhuPNCxI0cfqdrGeUAy3I7WMtuDtt+97PG13jHPhyd88
	 7Bsw8hoHtH+e4dUVIcBh+Q3AeeWlX7sUGsRi72KIBWz1M/aztCzr16JjyrCbcMPQEgrWN
	 NmNzjQTxx4jXWRXNIpzvIPcU+BfxmuuozIIs4rLQEdj/RVcVsvj9A5GkpC6EDEGCP1J8D
	 oaFeVU7p5N/EuLAkXmtcpFn/UvEXPrl1h2vMNIN7TSsUdlXCl9IiR8f6qL/5224olPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797385322;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=/Bb5ukqEQWIRIRWAnGhATvE+kGOk6Ym1u4OgNvuVOLo=;
	b=Jfkr8D1OAyKxyVjy0k1Wh0M5ElhJPTU9ZY0A77VhA9XOZc1hcZAZ8S2OxXGow110WmvI
	 qi/hDobdL5zFAYcBlku9gEsply4Hkeoi0bNXG9W4ZMOgHFtWxAr9klFGVpSZNLgiq941w
	 ANsyd76mJVRZUH4Ee5vValkiv0Mgdwft7oMKSrreUa+HsCGtvlAqjR/H2295ep5IrprVL
	 DBMNhfFWpyJa5RSySap5qPu0fFRiACrmwTZyLJF6FIyZi9vv39utyB7NlwruqJ/gBd96C
	 J+uwxCMCZIvOCTarh1o8/bYk2DYu3XRBnki9of3clI4jwQNvDiioeyCQJQxdrdwNS/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=kernel.org;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.160.182
Received: from mail-qt1-f182.google.com (mail-qt1-f182.google.com [209.85.160.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A49FB606A338
	for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 01:42:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A49FB606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-qt1-f182.google.com with SMTP id d75a77b69052e-53644ab1f7bso10992241cf.3
        for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 17:42:01 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797385321; x=1797990121;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/Bb5ukqEQWIRIRWAnGhATvE+kGOk6Ym1u4OgNvuVOLo=;
        b=Ab7gkYYjdXbdSmX0sWqM42YaVg8EEW9k5nn2Tor9N/mb26iIVZH2pMLV0TzSITrb/z
         NfOUXmG6e7wIa4AYoHVAq7CYHEBApA5Q7uqBy4ejfXy8RW3REN1vkkdG4u8l9zvlHYQY
         XCdOE6B4vqH427lZcjGPwfhJrEAIg7dP2IwaE8hPcvvLnGjMUPiHfkqVc3T7jCjfXN5d
         X2A7vhozg1vmz00rh0Xa2snT0ab6sEIlHHUqPwvIarwAvUWI89tfqOTNmi0XwnPlhz7M
         97wvWBnMgyQaPGwi7c0dcT8vNDOrMJJBoog04oGhQtOx9y1WNKq2/ifnfEXMnvtY0eTz
         r++A==
X-Forwarded-Encrypted: i=1; AL+hErEJyIQuxK+mcO2jAm9W6frq/eaohFDGSH7TUxErClI4xPjiJK7ka68pWfwldgy5Gco5PAA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFmgpct+R8+qjjJFaICEDNLhmlYkOCyvN4Raulpa8qleYJvWqRb
	VkvVRBvbf4mSgVACpton5I7JSx0hEwWXKKzX0hile8WgSB9x5UcICTSn
X-Gm-Gg: AZFdTZfs0ybQ8stIJfi64+W8tsSXSN4SombCODW3IbXo4334UenzKCkrGFeev6lWc0a
	ZriHPGApJzNGVM1OMJMKTUyxvuILhr+5KKU2ih0JIqEbsYvGWiUUg5CBiZszk00axV4AR1ZRof/
	IOOsl6erOzm+IptAGF/3ZpJgal91KGHrmY9HZB6HhYx1mpQU7Hf3uPJW0BLt5CoBOAh+5UxEOq1
	lN7yi/SmjYXBZzb0tWMr9eDfzw0MKJ5GvUaHzsMdjXIu7OJTo9o8HE+TVinJ/3tXH7RoTDoJfdX
	t5J3VApg0JgFavCDnUcQ+AJZQ+Wgj/6k8eHGGps2o/fd+2Pbok0zYW84xSJ22RpWgH1qcuPeYMp
	aipkaTrVudaOJEwSJsUbIIyrnHtR2D8kOrnun8jTSA0rM3L2JNrM8mXy6LkgfuGAUtcG8VoE6z+
	At6iZBG23BMcgfv0Drzrc2LGCjPVjgUbZM+cxDHhxkdEmXxOhpzobjSAfwatDf7hoMNgtVQqyij
	ZuGd1fFWZAODQTg1FeoGq0hXN0axAAnfNw/PzG4sKpN9R9PV5kXdbkqtXmXpPjoinjcq7+uYUTY
	45DmsuuWOekVuVi/vGatEppAh+1u9/P9BoqOSPbFCek6C/xfFOdSrw4ZvdPD1N9NuKoR608LC08
	7BpmRyyFVzMqsnK9jliPypjXawm/S8BdMAiHW/1b5R5fgVc+9TBzFdRruV++5CLtF6TGO4FCi68
	qkxcyAvZGFrGbQrDAAteg=
X-Received: by 2002:a05:622a:7d8c:b0:560:248a:552b with SMTP id d75a77b69052e-5603da88991mr22398771cf.8.1797385320560;
        Tue, 15 Dec 2026 17:42:00 -0800 (PST)
Received: from localhost ([199.170.132.196])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603e09dd98sm8101641cf.10.2026.12.15.17.41.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 17:42:00 -0800 (PST)
From: Tamir Duberstein <tamird@kernel.org>
Date: Tue, 15 Dec 2026 20:40:11 -0500
Subject: [PATCH bpf-next v4 4/5] selftests/bpf: Test bounded ringbuf
 wakeups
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
Message-Id: <20261215-bpf-ringbuf-fixes-v4-4-4cf8b13d31ed@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3576; i=tamird@kernel.org;
 h=from:subject:message-id; bh=VAT4U6ZKlXoDSZHYqnieC9kJWWP0s9kNg67wDXwa1VE=;
 b=owGbwMvMwCV2wYdPVfy60HTG02pJDNmKbwKcDuw9Y13G9GDKPG2Fg1WtB10czT2lT73ylPty5
 HnF512nOiayMIhxMViKKbIkih7am556e49s5rvjMHNYmUCGSIs0MAABCwNfbmJeqZGOkZ6ptqGe
 oZGOgY4xAxenAEy17iJGhjts3RYbZNjLLRdZXMxezqT1IDOGL11V9fmpmX+OMV+onc7w30vs3PR
 HZozCnHNnTynSWFeQ9dO1ikVo85RvjP9mpS2ayQoA
X-Developer-Key: i=tamird@kernel.org; a=openpgp;
 fpr=5A6714204D41EC844C50273C19D6FF6092365380

Exercise edge-triggered readiness with a concurrent producer. Consume
one record per call and drain until no records remain before waiting
again, so the test covers the wakeup handshake across bounded returns.

Without StoreLoad ordering, the consumer can miss a producer update
while the producer misses the consumer update and skips notification.
The test detects the resulting timeout while the producer drops records
from a full ring.

Signed-off-by: Tamir Duberstein <tamird@kernel.org>
---
 tools/testing/selftests/bpf/prog_tests/ringbuf.c | 84 ++++++++++++++++++++++++
 1 file changed, 84 insertions(+)

diff --git a/tools/testing/selftests/bpf/prog_tests/ringbuf.c b/tools/testing/selftests/bpf/prog_tests/ringbuf.c
index 18c49f506c53..2d5f03674df8 100644
--- a/tools/testing/selftests/bpf/prog_tests/ringbuf.c
+++ b/tools/testing/selftests/bpf/prog_tests/ringbuf.c
@@ -574,6 +574,88 @@ static void ringbuf_null_cb_subtest(void)
 	}
 }
 
+#define N_WAKEUP_SAMPLES 20000
+
+struct wakeup_ctx {
+	bool stop;
+};
+
+static void *wakeup_producer(void *arg)
+{
+	struct wakeup_ctx *ctx = arg;
+
+	while (!__atomic_load_n(&ctx->stop, __ATOMIC_RELAXED))
+		syscall(__NR_getpgid);
+	return NULL;
+}
+
+static void ringbuf_wakeup_subtest(void)
+{
+	int err;
+	struct test_ringbuf_n_lskel *skel_n
+		__attribute__((cleanup(cleanup_test_ringbuf_n_lskel))) =
+			test_ringbuf_n_lskel__open();
+	if (!ASSERT_OK_PTR(skel_n, "test_ringbuf_n_lskel__open"))
+		return;
+
+	skel_n->maps.ringbuf.max_entries = getpagesize();
+	skel_n->bss->pid = getpid();
+	skel_n->bss->value = SAMPLE_VALUE;
+
+	err = test_ringbuf_n_lskel__load(skel_n);
+	if (!ASSERT_OK(err, "test_ringbuf_n_lskel__load"))
+		return;
+
+	err = test_ringbuf_n_lskel__attach(skel_n);
+	if (!ASSERT_OK(err, "test_ringbuf_n_lskel__attach"))
+		return;
+
+	struct ring_buffer *ringbuf
+		__attribute__((cleanup(cleanup_ring_buffer))) =
+			ring_buffer__new(skel_n->maps.ringbuf.map_fd,
+					 process_noop_sample, NULL, NULL);
+	if (!ASSERT_OK_PTR(ringbuf, "ring_buffer__new"))
+		return;
+
+	struct epoll_event event = {
+		.events = EPOLLIN | EPOLLET,
+	};
+	int epoll_fd __attribute__((cleanup(cleanup_fd))) =
+		epoll_create1(EPOLL_CLOEXEC);
+	if (!ASSERT_OK_FD(epoll_fd, "epoll_create1"))
+		return;
+
+	err = epoll_ctl(epoll_fd, EPOLL_CTL_ADD, skel_n->maps.ringbuf.map_fd,
+			&event);
+	if (!ASSERT_OK(err, "epoll_ctl"))
+		return;
+
+	pthread_t producer;
+	struct wakeup_ctx ctx = {};
+
+	err = pthread_create(&producer, NULL, wakeup_producer, &ctx);
+	if (!ASSERT_OK(err, "pthread_create"))
+		return;
+	struct thread_guard producer_guard
+		__attribute__((cleanup(cleanup_thread))) = {
+			.thread = producer,
+			.stop = &ctx.stop,
+			.joined = false,
+		};
+
+	int total = 0;
+
+	while (total < N_WAKEUP_SAMPLES) {
+		err = epoll_wait(epoll_fd, &event, 1, 1000);
+		if (!ASSERT_EQ(err, 1, "epoll_wait"))
+			return;
+		while ((err = ring_buffer__consume_n(ringbuf, 1)) > 0)
+			total += err;
+		if (!ASSERT_OK(err, "ring_buffer__consume_n"))
+			return;
+	}
+}
+
 static void ringbuf_n_subtest(void)
 {
 	struct test_ringbuf_n_lskel *skel_n
@@ -783,6 +865,8 @@ void test_ringbuf(void)
 		ringbuf_n_subtest();
 	if (test__start_subtest("ringbuf_null_cb"))
 		ringbuf_null_cb_subtest();
+	if (test__start_subtest("ringbuf_wakeup"))
+		ringbuf_wakeup_subtest();
 	if (test__start_subtest("ringbuf_map_key"))
 		ringbuf_map_key_subtest();
 	if (test__start_subtest("ringbuf_write"))

-- 
2.56.1

