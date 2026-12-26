Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798295667;
	b=d/yIVvAukw475kGHyyaJyDKAL0izAeXPU2Zvgu5fd8kdYub7FX2ajIdZVtlTiAsjZiAi
	 LYjdrpx0ch8+sTWQbM23hzY9gTuOnmYDQ2DMZ0N1EalHPBeq4NmDmYpI9gYDDu5k7JESx
	 V3sPYA52PXvsFh8O66UiyUCGmauZlkyZw56q6Ofx0TLaWCx7Pv9YhGDuEkiMaa5vG5ALm
	 IjBb0bSjbDyVhGENX2KyuOV8PGMFAI5Mxq6cV4EBhKl44Bso4zjtg5x0Mhxmxlck14qpj
	 Qeb9FnYrca9Wt5emj6p+/RhnEALD2BR7d+UpmXA3no+wrMv1SiQ1qfxwZUwEBNy8Kdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798295667;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2CXlZtmwvj2giI8HEEd4F1dCbVEzUpcsaFOHlSSk1hM=;
	b=Rz0t27bWZXtbNXc3WsasRqjo1lm8D2ePEHtTRYtXDSTQky1eae3L1H9SLc6g5jqCPC5a
	 CrIezLLzvSfRQftJdqjNnBGEnanG/hLy45MrFEjIIQy04PzctEpMAcrtW1EST8FkpUIUK
	 9ILXV8LKDydo0Sg21GLQlScLXQhio4lOvOta4lY++2P8yuOHGoLMxOQGR1Ef6Qa5sLP4Z
	 Kk5WnTBYiP1YUG3vNibFUV8znaqwo05XbdGH3g+mYTMtuZKkIE8o7ipnT57JKqzqI/Gws
	 B3WHDsUPOOB9DU6a3jGEMAwTW8scVxhpPCCnO8NaCqhu+h+SAtJeSYhWV1E4zSscAAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QMZOfYq8;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1385F606A31F
	for <bpf@vger.kernel.org>; Sat, 26 Dec 2026 14:34:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1385F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QMZOfYq8
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4efb90d8790so2556738f8f.0
        for <bpf@vger.kernel.org>; Sat, 26 Dec 2026 06:34:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798295665; x=1798900465; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2CXlZtmwvj2giI8HEEd4F1dCbVEzUpcsaFOHlSSk1hM=;
        b=QMZOfYq82aWHR8AX9fXffEe+dhJ2zMmlWTW6g+KsjtElH6oSIqAdf+3HR7MgjNnwFZ
         DaQNfXZfamhAO307vdOBopjwt3+QjGVB38JbAoUZteJpdSmiAJweaKVcEAVXNrbFC8kw
         IDZI4zPwn/XT/ua3qDyNJpkSi17EkohVSJuc8TNGvKm//qIe4UHl/Mt9WUdFERA4yeSM
         u3EmsBXWNEKgScVOzkGSTmw1aajdoZMgb38/zmY2xWBp95ER/Is4S2RYG0nr3Bu6jlt5
         4PswdAkoMAPJqpUXuyAgoIl2HN0GXDujfQi9VSgjtJmIZPxT/njb6NsP+hU+i7HDNOnY
         9xOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798295665; x=1798900465;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2CXlZtmwvj2giI8HEEd4F1dCbVEzUpcsaFOHlSSk1hM=;
        b=27A1xObYsl84Ya0a1AkluGtipfwWV+UGmCNvhK4TZ9b5rC3QU4DtDVjHtrfXHyBxu5
         LmMJqx+5wbH4b/CRS2MvHOsZOElrxuXv+Y56tNxxnWc3vN/V/omkwzuc0pzL0bQcqnpj
         qNwTthVuJ14ulMV4FMRs0hFoj1y692InHjfByw44NslyhXRuxHAbunT3y3ju2qWAVFUQ
         Ux4a4xDmzoedLPfpM1ohZn5ePiHORSMGmM9GZpUjyBL+imI4nR9XFy73qsEH4BuNoqgP
         o1G25qZvuzujLWKzLFKkagvWVIS2PwIsq9XTn4yooKvMFVnNHFo2oz7KXWQYBaM68yz8
         TCBg==
X-Forwarded-Encrypted: i=1; AL+hErHRglqRMWi2pE90AGUe8jthSHi+qUe+wgr2ttvF79Ge0kgO6HelXGvFPcx4xHLJfPp01h4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHWRSdYGPdZue/JsMmjFBoVpCxeV9hGF1QLusmO6sezJUjfJOh/
	RKlpjaFX0A+v0VRe+hZSlXPa9WSng3zQjGgrK2RtwsRYHfGKheiFTJlF
X-Gm-Gg: AZFdTZfw2ZVUVzMuana6tdSr6f501vIqB5DX88WuujWmyYkkbF8OVWUGs3GhDdTGNES
	n3v9+bUunsIOOrgqT64REbmzVVvwYJBSDhV3YyP1nBNnjUI4t2G5BjIsElTnEKA1Jvpn/q4OLs4
	GhAlVHQ/3WD3kjPeY8HN2jCdOOYzkgYahha7KIkjYyTTLdt22Vma4jYRfCtomy/Ph8L7KNAYEf2
	3RkmXnwS1bWKCCy6gjIYl+1oTocRNqyPtkTX2cirl2UKiokQ9qVPOsYQkCZrrJAE/5GolKbRsBJ
	hLPLGOVVTb3fEf7WVIAjH0LMja7VMPp6d1vG9FwYmUelmLKqGTcCAoNBLYWoy5l2UV4DFWvuoOb
	qrXho69elZK60rWC9pGSElRaJZLU9l+80cmeu3w0KM3qRB/2lJ4vK8PgtdmHashTpUsOxvcagyK
	o0gIP5+VrhXKL6cNarm2+AAqZIrfgSkK7rWpNHmcIprvESovo4LOZNYY1UjctVx1J5Ye4lTxi5j
	Kgqtnkql48mG7YH+ik2lkWdkWQvmAKJFnR9Hrrc8EhwM8IPKVOljMTTtqMACGijAIqRZd+5goN0
	lnU/JJtOAnqHmYm0sLtzZSKSyMV/w1VznMsEkBRMVA/aX7V7Ciky9dyWhfRWMQqSTqYiTrzBI1Y
	ERFU2WLTFEX16kvPFMnHv35Dy3goZQdnGFXuA
X-Received: by 2002:a05:6000:2381:b0:4eb:ef33:8ff3 with SMTP id ffacd0b85a97d-4f005ffb7eemr23716390f8f.16.1798295665318;
        Sat, 26 Dec 2026 06:34:25 -0800 (PST)
Received: from al ([2a00:23ee:16c0:366f:c8eb:bfe5:8c68:930c])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef133a58cesm49135186f8f.17.2026.12.26.06.34.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 06:34:24 -0800 (PST)
From: Aaron Lloyd <aaron.ilift@gmail.com>
To: Jiayuan Chen <jiayuan.chen@linux.dev>,
	Jakub Sitnicki <jakub@cloudflare.com>,
	John Fastabend <john.fastabend@gmail.com>,
	Alexei Starovoitov <ast@kernel.org>
Cc: Jordan Rife <jordan@jrife.io>,
	Yonghong Song <yonghong.song@linux.dev>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Eric Dumazet <edumazet@kernel.org>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	"David S . Miller" <davem@davemloft.net>,
	Jakub Kicinski <kuba@kernel.org>,
	Simon Horman <horms@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	bpf@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	Aaron Lloyd <aaron@iterationlab.io>
Subject: [PATCH bpf 2/2] selftests/bpf: Test resuming the sockhash iterator inside a bucket
Date: Sat, 26 Dec 2026 14:33:41 +0000
Message-ID: <20261226143342.277184-3-aaron.ilift@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261226143342.277184-1-aaron.ilift@gmail.com>
References: <20261226143342.277184-1-aaron.ilift@gmail.com>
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

Read one key per read() from a full sockhash, so that the iterator has to
resume at every element. The map has 64 keys in 64 buckets and a fixed hash
seed, so some buckets always hold several keys.

The first pass expects each key once. Without the fix, it never reaches the
end.

The second pass deletes the key just read and the key to resume from after
every read(). The other keys must still be returned.

Signed-off-by: Aaron Lloyd <aaron@iterationlab.io>
---
 .../selftests/bpf/prog_tests/sockmap_basic.c  | 70 +++++++++++++++++++
 .../selftests/bpf/progs/bpf_iter_sockmap.c    | 10 +++
 2 files changed, 80 insertions(+)

diff --git a/tools/testing/selftests/bpf/prog_tests/sockmap_basic.c b/tools/testing/selftests/bpf/prog_tests/sockmap_basic.c
index 1fef6ec2ba7a..4a88d283918b 100644
--- a/tools/testing/selftests/bpf/prog_tests/sockmap_basic.c
+++ b/tools/testing/selftests/bpf/prog_tests/sockmap_basic.c
@@ -327,6 +327,74 @@ static void test_sockmap_copy(enum bpf_map_type map_type)
 	bpf_iter_sockmap__destroy(skel);
 }
 
+static void test_sockhash_iter_resume(void)
+{
+	DECLARE_LIBBPF_OPTS(bpf_iter_attach_opts, opts);
+	union bpf_iter_link_info linfo = {};
+	struct bpf_iter_sockmap *skel;
+	struct bpf_link *link = NULL;
+	__u32 i, key, order[64];
+	int map_fd, iter_fd = -1;
+	__s64 sock_fd = -1;
+
+	skel = bpf_iter_sockmap__open_and_load();
+	if (!ASSERT_OK_PTR(skel, "bpf_iter_sockmap__open_and_load"))
+		return;
+
+	map_fd = bpf_map__fd(skel->maps.sockhash);
+	sock_fd = connected_socket_v4();
+	if (!ASSERT_OK_FD(sock_fd, "connected_socket_v4"))
+		goto out;
+
+	for (i = 0; i < ARRAY_SIZE(order); i++) {
+		if (!ASSERT_OK(bpf_map_update_elem(map_fd, &i, &sock_fd, BPF_NOEXIST),
+			       "map_update"))
+			goto out;
+	}
+
+	linfo.map.map_fd = map_fd;
+	opts.link_info = &linfo;
+	opts.link_info_len = sizeof(linfo);
+	link = bpf_program__attach_iter(skel->progs.dump_key, &opts);
+	if (!ASSERT_OK_PTR(link, "attach_iter"))
+		goto out;
+
+	iter_fd = bpf_iter_create(bpf_link__fd(link));
+	if (!ASSERT_OK_FD(iter_fd, "create_iter"))
+		goto out;
+
+	/* One key per read(), to stop at every elem of a bucket */
+	for (i = 0; i < ARRAY_SIZE(order); i++) {
+		if (!ASSERT_EQ(read(iter_fd, &order[i], sizeof(key)), sizeof(key), "read"))
+			goto out;
+	}
+	if (!ASSERT_EQ(read(iter_fd, &key, sizeof(key)), 0, "read at the end"))
+		goto out;
+
+	close(iter_fd);
+	iter_fd = bpf_iter_create(bpf_link__fd(link));
+	if (!ASSERT_OK_FD(iter_fd, "create_iter"))
+		goto out;
+
+	/* Delete the key just read and the key to resume from */
+	for (i = 0; i < ARRAY_SIZE(order); i += 2) {
+		if (!ASSERT_EQ(read(iter_fd, &key, sizeof(key)), sizeof(key), "read") ||
+		    !ASSERT_EQ(key, order[i], "key") ||
+		    !ASSERT_OK(bpf_map_delete_elem(map_fd, &order[i]), "delete read key") ||
+		    !ASSERT_OK(bpf_map_delete_elem(map_fd, &order[i + 1]), "delete next key"))
+			goto out;
+	}
+	ASSERT_EQ(read(iter_fd, &key, sizeof(key)), 0, "read at the end");
+
+out:
+	if (iter_fd >= 0)
+		close(iter_fd);
+	bpf_link__destroy(link);
+	if (sock_fd >= 0)
+		close(sock_fd);
+	bpf_iter_sockmap__destroy(skel);
+}
+
 static void test_sockmap_skb_verdict_attach(enum bpf_attach_type first,
 					    enum bpf_attach_type second)
 {
@@ -1380,6 +1448,8 @@ void test_sockmap_basic(void)
 		test_sockmap_copy(BPF_MAP_TYPE_SOCKMAP);
 	if (test__start_subtest("sockhash copy"))
 		test_sockmap_copy(BPF_MAP_TYPE_SOCKHASH);
+	if (test__start_subtest("sockhash iter resume"))
+		test_sockhash_iter_resume();
 	if (test__start_subtest("sockmap skb_verdict attach")) {
 		test_sockmap_skb_verdict_attach(BPF_SK_SKB_VERDICT,
 						BPF_SK_SKB_STREAM_VERDICT);
diff --git a/tools/testing/selftests/bpf/progs/bpf_iter_sockmap.c b/tools/testing/selftests/bpf/progs/bpf_iter_sockmap.c
index 317fe49760cc..483cdebb58a5 100644
--- a/tools/testing/selftests/bpf/progs/bpf_iter_sockmap.c
+++ b/tools/testing/selftests/bpf/progs/bpf_iter_sockmap.c
@@ -57,3 +57,13 @@ int copy(struct bpf_iter__sockmap *ctx)
 	ret = bpf_map_delete_elem(&dst, &tmp);
 	return ret && ret != -ENOENT;
 }
+
+SEC("iter/sockmap")
+int dump_key(struct bpf_iter__sockmap *ctx)
+{
+	__u32 *key = ctx->key;
+
+	if (key)
+		bpf_seq_write(ctx->meta->seq, key, sizeof(*key));
+	return 0;
+}
-- 
2.53.0

