Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798002728;
	b=NPBAFcZnet7+FnPq2S8ZXTORAPSHcsN7eWrI0TUgki0CmvKvIUG/qCj74M+YtqAvTnqi
	 pAOG0rXY72D4CwD8mcIfOEuOY7w5tAkZchE84VwYzt1HkaBD1YhpnjaU+cvmnbpF0y2D4
	 oj7Y/nR1fbyJ7E/0TsPUwIjTtwLrFDgdHta1/UrdpzkCsXV0BDvySw+PdH13fU1ipn+6+
	 3UUPA02YtZeprS6YJ8//VxXQPZw+GfICIJlylVEQ6xvAka/iowlb3EdelRi26IjtDNNuL
	 GnfOyhZmPAjVFhk8Htxy2Gv6EJi6PGQHyz2jysD43ZtSS6N1uDrpErBMVtnqcI4z6jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798002728;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=E5gnskI+3BUVJlRbCsouKqlvNNHFfOk5FZcTmptJ4QQ=;
	b=3wO0EibX+TbysfFjOsMKDmzw+hnWqsqkWO0lEcsG09t1QM+V1RkkNrgJCs4ixNhnWFHx
	 iQIz7//sm6VqRD7JTlLDUvkayx0ez1ACV3ePZkOtGbMqLC85EZSzDycjnPUUYjWs/fbbQ
	 /aA1kR6QQUoIlyRd+w2sDzhDC0GZU7EB69Huo4X+kPBf4q7KtC+yc0L0NwkGAx/5seHT+
	 x/fAzL1XgTll/g77Q/U3+BIQsEbOQCknKhPk5hHugzy5YAAQTbTvl4vPv6BzuREMUgeIm
	 w4EPZRnltwIRoDj4xBqEg0o8vCVbNhslEModQggfE8h59jk3L6bpMhjd+6uGbLUJutg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="T+KeR/U0";
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5C2C606A33C
	for <bpf@vger.kernel.org>; Wed, 23 Dec 2026 05:12:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5C2C606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T+KeR/U0
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4efc3dab70bso807046f8f.3
        for <bpf@vger.kernel.org>; Tue, 22 Dec 2026 21:12:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798002726; x=1798607526; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=E5gnskI+3BUVJlRbCsouKqlvNNHFfOk5FZcTmptJ4QQ=;
        b=T+KeR/U03FGL6+dTzmk4h8kpHsE3VrBCQdAUNB0ulZ+2T0fU2ZJecigsBJrqvu7Vsa
         JcATwhmMQVSi2vBn/EucjbAZdoZ4O8W61JYjHlD7IcT6VL6gz5Z8vqcwCuvJWvLRZZhH
         1+0BIXboJFquSYsZtG2dBdgQS0IgWQn4RmPP3S1t0z5GisyLLgrkGfYtsq+/P51FDxw3
         tI2h/CfDPbjDDFVqOlMsfPHy8GFKmZCwcHYBmzl4kPoMvsaVBXOv4Bk5NIlrZ5NewRqB
         V3DmEfYfsGAU/5omzrvqMFQ3xXVrhCzJdIhqsR6uW3NmNLTBo474ix1IOIsrOef84i1y
         ZkJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798002726; x=1798607526;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=E5gnskI+3BUVJlRbCsouKqlvNNHFfOk5FZcTmptJ4QQ=;
        b=h4ofN9vcc9vDyFhrxaDpVIs9Qqy1PkYIscezzzx/RiQxhmVNYID3VRVORLLuYYEpoK
         +JDcAAtcoYaDzXhwGTreZhi68aIhz7f5GPV3LeoNUdkir+FOfnqvnDZS9usxQJ7uxtJr
         VIL3VWqr+euI3t5VRUtym3wC3RGxMtqnf7gklP9v/wqjNYjin55l2FmQGW1FWc7/ivDE
         MeeVkWtqgQ1/AKzmNw9dV64q1AcPXMTZcBeJeDYg6lFIx2dBhjEwmRF9l+Brh5qrsYbJ
         iY8oVHoZGzgQG8Z43pP6Qg/WptuibRFRGV5pK5rBoiJWv655KdGGifuxehXpyYvVBHx7
         kkMw==
X-Gm-Message-State: AB4q+uGoYHyNTBaD9J90i+nNFbcmZqJwYaRlFR6FL0Ra8qCi7lNamzEQ
	nU9sDRzXEY2suPIWR6D91MohyVZi3y1l19X7TDnI915dXuFh5FbTzboDH3OZneDetow=
X-Gm-Gg: AZFdTZfYwEX0t1uQ0t3v3Dr3a967+R3Uo1in7VIfOcjLJ38yTpnaDTeE5SS0yIW9pS0
	K+VXPloJEmPyRpO0dVRzbxwB7TsyrpSEYFQ+7WyrhBAAGXaPP3ZU0YfPZIdBBsDa/cSawFE6OLj
	P+LQ6EhcqM7VZuHfZfMb8V5mIaq4j7KB+e/aN1HJ3fphBHK4I+R91PgLXkAmJWRc5qslXlNV15V
	Y06Ap9VD0/weS59EZm8r8np0bvtqGBGKc878mUefpjZ9MKgD02Wz3wXz0qaZIYCYE4dKg5qHU4o
	L6lUmOdhVSJyIjNlrbLYfnm2ukMu34aCLHeS2U7+4A1TNYt2oBuzvXc6L+mtesiZhSTc6iFAnX5
	443IyMpFkMurb1vvNzbojteM8/EtMILSyizPcQn4rD+Fhn4O1HZeIDYqHtq5u3PrGPhI8QM+y39
	d1HpNmt9riZyR8FzgLg29S0g7ZLtyX2Dpo2T5sMP1hn4UNiEuGXVDXWjm6ny4qgBG3O6VSHIGQm
	MgmfmRQOgfsvMbREifS3C6o7YeN4r9tayakgcSGBv79Ztf5f4SmQBaNSc/aDAVL3OscuAaHvzrg
	INQMjrpKvGdnX/itTtUf4KXi0Yn6c1ENpid8U55YT5Y+3C98K4vPI7aDriivjWBjb/AsJxHbxn2
	G3ZQVJdxGeezrq9HQGrZRLnCuIKZs0arZxTyf2QAj7gdKFGh5rbCQxqUTey+v8KJlMDe1oXE73v
	ipuG1cSPpAOj1r5j5muNy7rGibqt9jVEFvDi98Ve5NXYIy7zz7bAK4xLyuEbJ5WcOFQHmlwd/YA
	XLSQTsR5nxC7cGUixKaGNj+mcikLwTDmVC3kGvsgBNZPJEfdaAE//usk9HMtrPDt6Is+aSKkDv8
	5DOWYo1oZA==
X-Received: by 2002:a05:6000:1887:b0:4eb:d1b:e52a with SMTP id ffacd0b85a97d-4effb7972admr8045114f8f.6.1798002726075;
        Tue, 22 Dec 2026 21:12:06 -0800 (PST)
Received: from DESKTOP-CFF38A7 (ppp-94-67-74-170.home.otenet.gr. [94.67.74.170])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff8187493sm10587120f8f.33.2026.12.22.21.12.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 21:12:05 -0800 (PST)
From: nullKratos <jorgeekratos@gmail.com>
To: bpf@vger.kernel.org
Cc: linux-riscv@lists.infradead.org,
	linux-kselftest@vger.kernel.org,
	bjorn@kernel.org,
	pulehui@huawei.com,
	shuah@kernel.org
Subject: [RFC PATCH bpf-next v2 6/6] selftests/bpf: Exercise rewrites at instruction page boundaries
Date: Wed, 23 Dec 2026 07:10:31 +0200
Message-ID: <5b4948b5b8dfb4e941539b21f9ff228c890fe9fb.1798001241.git.jorgeekratos@gmail.com>
In-Reply-To: <cover.1798001241.git.jorgeekratos@gmail.com>
References: <cover.1798001241.git.jorgeekratos@gmail.com>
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

Place a map value load before, across and after a page boundary. Follow
it with a subprogram call and check the result after two different map
updates. Include a run of consecutive relocations across the same
boundary.

Derive the boundary from the system page size so the test works with
larger pages.

Signed-off-by: nullKratos <jorgeekratos@gmail.com>
---
 .../selftests/bpf/prog_tests/insn_pages.c     | 82 +++++++++++++++++++
 1 file changed, 82 insertions(+)
 create mode 100644 tools/testing/selftests/bpf/prog_tests/insn_pages.c

diff --git a/tools/testing/selftests/bpf/prog_tests/insn_pages.c b/tools/testing/selftests/bpf/prog_tests/insn_pages.c
new file mode 100644
index 0000000000000000000000000000000000000000..bccf6648c5884e501bc7950fea8fa157511ecb38
--- /dev/null
+++ b/tools/testing/selftests/bpf/prog_tests/insn_pages.c
@@ -0,0 +1,82 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/* Check map relocations and subprogram rewrites at instruction page boundaries. */
+#include <test_progs.h>
+
+static void check_map_load(int map_fd, __u32 first, __u32 loads)
+{
+	struct bpf_insn load[] = {
+		BPF_LD_MAP_VALUE(BPF_REG_1, map_fd, sizeof(__u32)),
+		BPF_LDX_MEM(BPF_W, BPF_REG_2, BPF_REG_1, 0),
+		BPF_ALU64_REG(BPF_ADD, BPF_REG_6, BPF_REG_2),
+	};
+	struct bpf_insn end[] = {
+		BPF_CALL_REL(2),
+		BPF_ALU64_REG(BPF_ADD, BPF_REG_0, BPF_REG_6),
+		BPF_EXIT_INSN(),
+		BPF_MOV64_IMM(BPF_REG_0, 7),
+		BPF_EXIT_INSN(),
+	};
+	__u32 i, key = 0, value[2] = { 91, 13 };
+	struct bpf_insn *insns, *p;
+	char packet[64] = {};
+	int fd, err;
+
+	LIBBPF_OPTS(bpf_test_run_opts, opts,
+		    .data_in = packet,
+		    .data_size_in = sizeof(packet),
+		    .repeat = 1,
+	);
+
+	insns = calloc(first + loads * ARRAY_SIZE(load) + ARRAY_SIZE(end), sizeof(*insns));
+	if (!ASSERT_OK_PTR(insns, "insns"))
+		return;
+	p = insns;
+	*p++ = BPF_MOV64_IMM(BPF_REG_6, 0);
+	for (i = 1; i < first; i++)
+		*p++ = BPF_ALU64_IMM(BPF_ADD, BPF_REG_6, 1);
+	for (i = 0; i < loads; i++) {
+		memcpy(p, load, sizeof(load));
+		p += ARRAY_SIZE(load);
+	}
+	memcpy(p, end, sizeof(end));
+
+	fd = bpf_prog_load(BPF_PROG_TYPE_SCHED_CLS, NULL, "GPL", insns,
+			   p - insns + ARRAY_SIZE(end), NULL);
+	free(insns);
+	if (!ASSERT_OK_FD(fd, "prog_load"))
+		return;
+
+	/* Both runs must observe the live map at the requested value offset. */
+	for (i = 0; i < 2; i++) {
+		err = bpf_map_update_elem(map_fd, &key, value, BPF_ANY);
+		if (!ASSERT_OK(err, "map_update"))
+			break;
+		err = bpf_prog_test_run_opts(fd, &opts);
+		if (!ASSERT_OK(err, "prog_run"))
+			break;
+		ASSERT_EQ(opts.retval, first - 1 + loads * value[1] + 7, "result");
+		value[1] += 11;
+	}
+	close(fd);
+}
+
+void test_insn_pages(void)
+{
+	__u32 n = getpagesize() / sizeof(struct bpf_insn);
+	int fd;
+
+	fd = bpf_map_create(BPF_MAP_TYPE_ARRAY, NULL, sizeof(__u32), 2 * sizeof(__u32), 1, NULL);
+	if (!ASSERT_OK_FD(fd, "map_create"))
+		return;
+
+	/* The two halves of an LD_IMM64 can occupy different pages. */
+	if (test__start_subtest("before_boundary"))
+		check_map_load(fd, n - 2, 1);
+	if (test__start_subtest("split_pair"))
+		check_map_load(fd, n - 1, 1);
+	if (test__start_subtest("after_boundary"))
+		check_map_load(fd, n, 1);
+	if (test__start_subtest("consecutive_pairs"))
+		check_map_load(fd, n - 1, 33);
+	close(fd);
+}
