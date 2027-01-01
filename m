Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.134
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798783155;
	b=yu7MATzWq+tZU9+nMUdKs4EsE2VKIOIVbPZcqMmCCCIRLjxxSim3hzcGaF/Kkxw93DYx
	 ocSls4SWuhu3f0lCpxWlnP4aj7Ou8UT0F9b1XQme6F/DEIh+mMY7aB7utDiv+kWimYGB/
	 XunD7iLLR9mZuHn3rJq4a4BnIE2iDOdJchM8M2diD/7uQsTJz4KSe4g3EOp98xpBpciWZ
	 vRc883UXPSWpFaZbRK49JpgKD2eYCMz1WRwwbHcJRgeMEPAoZz9tQXf7Z71iPLqDZa9ZW
	 gnNmtIpz+XbJ3J0Pfvj3u15LMzg7Qt8+PLkzP4YpfpQ9+JHSxe4JnafaUgThdxF5N0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798783155;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=fG61nYyLwgOrtsQ+/O+t+108Zp3CBUEUGFl4D26++rg=;
	b=aU01diXVs6Eb64TN4LYnBXfaln4n568NrHP0qxlbqiGP/bohpoJBvdnUrwcJ5M9QJ2co
	 0aW6mSFdGh1Y1xU2ymCxCMqjVN44TmpkLO9aeUaTjIU7ywRLUIJ8B0VJTS/Sp0OkwNcgU
	 nQCWEGazRRaLIIXp+7FB3joxJ5R0KNv6d+vX9K4r7OH6Hsz4ubHRUj96b4ylvF7fLK5oS
	 z7aVCzny4Eq24VfCf3bUCOI7DxdNL1lzQn5yieN/2fwV5KLm+/idCdjkaPDhgaOkJcEvv
	 fsFmU4AjudPRL5NqJZ0dLIRrgeivKRIaQV3CHErc6kJwTA/sBDEEya3SBHI9LISn+AQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z0T+e80F;
	arc=none smtp.remote-ip=74.125.227.134
Received: from mail-pj2-f6.google.com (mail-pj2-f6.google.com [74.125.227.134])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4ABC7606A31F
	for <bpf@vger.kernel.org>; Fri,  1 Jan 2027 05:59:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4ABC7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z0T+e80F
Received: by mail-pj2-f6.google.com with SMTP id 98e67ed59e1d1-3bca033a6aaso1499009a91.1
        for <bpf@vger.kernel.org>; Thu, 31 Dec 2026 21:59:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798783153; x=1799387953; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fG61nYyLwgOrtsQ+/O+t+108Zp3CBUEUGFl4D26++rg=;
        b=z0T+e80FdXAb8j/KEcrA08eIGlvJrU3Yo6zn1zO9fxUMQdXU7uLquP4ID0cwyLGwGM
         CAdEHiHz2dkz/nof+oDMKBDjK3MDUDkiy8o3TqW3P5Z1ADEOvorZng2WKKHMqji3S4qM
         BLoP1nhWBCsipoKlJyH3HP4L+Eiuj0hsBZzGS3FHwyX3ixgCl0230ieXee3ErbsxYoF5
         /K/SnGr+/NHzed+s+XgKt+bhup0OmlbhVwlXKuHvXc55ZXLSkHLMD0nBbzTgZASt7ORx
         9LTUzpDhkDO4VDemhe79NF/rpS1WfiRW2E/NAoY0789AcsVh/eJ2csK7nceMuR5rLgn9
         ho+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798783153; x=1799387953;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fG61nYyLwgOrtsQ+/O+t+108Zp3CBUEUGFl4D26++rg=;
        b=y1QdH+sWsZdbyWUjwbXEnc0TQ5YjFbcCKBBphMqDSjkUWYuRqgdzU5ZfFOd3QV7WuH
         bysLbHbr0XnFruO7Veg9sjDbKWnJx+bbVhRUkrn+AoMw+02TpUCv7TRTRA0/COm87BZ2
         6emhvh1XZ9MRGUaQCghCQp6BGCPyLI7so0f7faOvMuQnd96VQU3fb5oxDr5s9gLK/Uw9
         Id0flpKNkE2+o9FCsEJk55aMc2u0Fd4aKu1O/9OnzI57mi6do2SuPeG/CdS9jmUYDvgG
         oWOR051UwO43Ls6ASLI8Mf5UBr6By/8kmtYcHUrUA5t11nLeMgSF/iCnZAPRSMf62apC
         HB7A==
X-Gm-Message-State: AB4q+uGm6qkeeScoZlik3ik3O2x3JVNeWh51BcfDXxfPkxKwf0AJ3Erj
	7yIzx3s6INkSe/TE5eT+4avcv24RdjWWz09dR9es+F0gynuMgO3IUgLqoaGajsSGLwjYBg==
X-Gm-Gg: AZFdTZfESv7Lhv+fA8/ox0bar1ckOHEl68OdxOBPzttMfNeND3noiurnS93snPKSN5D
	o6SVm4VEjt3Zgx6ic7y6nvDVeTNU1NiqyJzcL3o7lHREO2CBkimGVkBzHs2uHea4p/6jKqwUstu
	4LAeuQqR26MXNFtZ9SwLTVSr7VGzdESxLwh/G5DN9U1Z9WJhAt2blUPSiG32zQZcMuOKby7++go
	bUC8oSFPGjHVQQv2lQImdy1RHbc1J6gQQ707QQY4bX1uQLLIvsROWECbaN4uMmwPZiyHY5StNGl
	ZcouxX/xuEPlVr+iMnqnMMlPM2T0KeKB+h2XcXRmAbR54T3oaA2X0OJs9wcK9RqX9UWDAr7l9Gp
	D/SCoj19bShrroHSnuWv+hLNl0uaOxFwv4FqTIIWrdkGlTKzm65fNgCIyJuwLmEDSFMALYCo0wX
	HcR9IP+ClIuHteY5I9KX0SgFIrQwPLGOqzOYFT5JFACQOu2ULe63fBWaPUTnUCu1WUEtPyd7WgX
	JTXMr8w420dLbJyoueIuuWE3/tig3P3oVscFOvDddhS/7ATy4eBXpEnzvCycToqlrlUoOKEUZ0i
	FAF4YoNphjvd594FpACb/yXq6XBbi6gAVDw+IAqBOnVtKy9QwMCfv+ezoRQ=
X-Received: by 2002:a17:90b:570e:b0:3bb:9909:b837 with SMTP id 98e67ed59e1d1-3bbbb7c6c97mr23798368a91.40.1798783153618;
        Thu, 31 Dec 2026 21:59:13 -0800 (PST)
Received: from VM-0-12-ubuntu.. ([111.231.166.127])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bcb508ed91sm10393684a91.3.2026.12.31.21.59.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 21:59:13 -0800 (PST)
From: JT Wang <ewilde1311@gmail.com>
To: bpf@vger.kernel.org
Cc: JT Wang <skyman-wftw@hotmail.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	John Fastabend <john.fastabend@gmail.com>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org
Subject: [PATCH bpf 2/2] selftests/bpf: Test bpf_throw() in a subprog of an async callback
Date: Fri,  1 Jan 2027 13:58:58 +0800
Message-ID: <20270101055858.3684963-2-ewilde1311@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20270101055858.3684963-1-ewilde1311@gmail.com>
References: <20270101055858.3684963-1-ewilde1311@gmail.com>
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

From: JT Wang <skyman-wftw@hotmail.com>

A bpf_timer callback of a cgroup_skb/egress program calls a static
subprog that throws 99, which is not a valid return value of the
program. Without the previous patch the program is rejected:

  At program exit the register R1 has smin=99 smax=99 should have been in [0, 3]

This patch and its commit message were prepared and tested with AI
assistance; I reviewed the code change, commit message, and test results.

Signed-off-by: JT Wang <skyman-wftw@hotmail.com>
---
 .../selftests/bpf/progs/exceptions_fail.c     | 39 +++++++++++++++++++
 1 file changed, 39 insertions(+)

diff --git a/tools/testing/selftests/bpf/progs/exceptions_fail.c b/tools/testing/selftests/bpf/progs/exceptions_fail.c
index 9481ee977..9ed0e3207 100644
--- a/tools/testing/selftests/bpf/progs/exceptions_fail.c
+++ b/tools/testing/selftests/bpf/progs/exceptions_fail.c
@@ -447,4 +447,43 @@ int reject_subprog_throw_irq_lock(void *ctx)
 	return 0;
 }
 
+struct async_throw_timer_elem {
+	struct bpf_timer t;
+};
+
+struct {
+	__uint(type, BPF_MAP_TYPE_ARRAY);
+	__uint(max_entries, 1);
+	__type(key, __u32);
+	__type(value, struct async_throw_timer_elem);
+} async_throw_timer_map SEC(".maps");
+
+static __noinline int static_subprog_throw_99(int x)
+{
+	if (x)
+		bpf_throw(99);
+	return 0;
+}
+
+static int async_throw_timer_cb(void *map, int *key, struct bpf_timer *timer)
+{
+	return static_subprog_throw_99(1);
+}
+
+SEC("?cgroup_skb/egress")
+__success
+int async_cb_static_subprog_throw(struct __sk_buff *skb)
+{
+	__u32 k = 0;
+	struct async_throw_timer_elem *v;
+
+	v = bpf_map_lookup_elem(&async_throw_timer_map, &k);
+	if (!v)
+		return 1;
+	bpf_timer_init(&v->t, &async_throw_timer_map, 1);
+	bpf_timer_set_callback(&v->t, async_throw_timer_cb);
+	bpf_timer_start(&v->t, 1000, 0);
+	return 1;
+}
+
 char _license[] SEC("license") = "GPL";
-- 
2.53.0

