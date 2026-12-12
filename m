Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=104.207.68.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797097594;
	b=n3t9xibRMtPDy8pG5g762r6jOTSWuTJspIq+TkKYNLzNzv/6D3bph9DRPN/O01+NVQUm
	 S4qFPEBzHAGOOascJChASGE55bKDA1tsRSF9UQ6rcU+oWXvuBNTHPYsp1wTkaHF+3iWy4
	 U/K4RFHOEvW53n+I5f6G8MpakuOjcyNr5j1xHmF4H+m2cxyRMgo/DlpxzX61LADjCUh4i
	 l9ASEdDxy4C3fcYeqjTHgR1EvgJfReRDDcM/xlgRIqR/dvjR9G/u4jk2bWkKoopJEzBjm
	 7oWqM/namSYfEmgbntlKAnWoAJVjSSP1K70oA3IAX7QsuyMgZoJqVPfP64VnxpzmtEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797097594;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:From:Date:Subject:To:
	 Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Envelope-From;
	bh=yvtNjqGnkajZdmZIx6RLoVO+MiRZ2FOD5fk4H3hEnSk=;
	b=XK6mRffEp1n96Wn/yUq3qENfJCl5zkpNQc2G8LDZt59pgbae1c9PE3Ebfv4sRpohAJAN
	 1tSOSQLxq+Yzkdk535Bmr6oR0PG9rZ16rmw4DLJDcaXG8wA1FS+hXtvpYdwYEufDZRq+a
	 YpMVGFMeW5Fr1A7pc8T+UaEDqTRrmFciBVNEQaQhmzswDh+Ya1gfls7SpGmBBDbZv2kjU
	 oQmEnaFSck36pt8f1Ew9KiPnPWuom0cnRbetR4sk5iwz0+jBKi5Io1UT/UczsxenNpwhk
	 wYtIzCagMSSerz73+b8LC46ioyXPUsPvFTYYtGqOl3FR562EwvvnPBSlujiXqx/P74g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=tychen.cc;
	spf=pass smtp.mailfrom=tychen.cc;
	dkim=pass header.d=tychen.cc header.i=@tychen.cc header.a=rsa-sha256 header.s=spacemail header.b=BBoj6bjm;
	arc=none smtp.remote-ip=104.207.68.21
Received: from out-93wp-a21.jellyfish.systems (out-93wp-a21.jellyfish.systems [104.207.68.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18CD2606A329
	for <bpf@vger.kernel.org>; Sat, 12 Dec 2026 17:46:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18CD2606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=tychen.cc
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tychen.cc
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tychen.cc header.i=@tychen.cc header.a=rsa-sha256 header.s=spacemail header.b=BBoj6bjm
Received: from [10.18.116.108] (unknown [151.145.76.168])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail.spacemail.com (Postfix) with ESMTPSA id 4jmv4c3hbRz8sWP;
	Sat, 12 Dec 2026 17:46:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=tychen.cc;
	s=spacemail; t=1797097577;
	bh=yvtNjqGnkajZdmZIx6RLoVO+MiRZ2FOD5fk4H3hEnSk=;
	h=From:Date:Subject:To:Cc:From;
	b=BBoj6bjmaosh8yR/KXHEafKsGHpjJGk0aJp3jHkWxeJfEFYsU7NZiMPrY3TOeDLGL
	 YU+YnncZwb5DDc6Z0z8F5/HDC2ZB5KkZ1lkZxk5FC7bEaKcUeem4ZvJe1jwiuHWtCC
	 zNrWVdFfvhxZ8LgTpeqh7DybEnV81DDXZ9hqGJrBTQ2wGAYa3hQXv7CHIke4jMuDtz
	 6lVNhxfbRgkFnTnst3G1w+/MJCX7E+fD8oAIT81ZWzbROyL6sbZj3MN/jQU4E100Zt
	 wG6JmHWCxO0M7PEgRU8d5059F7bKonzEkSbf1kj2txEQtD7axU/RVYPTKYBjM4qgQ+
	 4/oXio/HrRjBw==
Message-ID:
 <0510f6c5530a4e6b9f7f3a9d01798f56a23f5b40.1797095364.git.hi@tychen.cc>
From: Tianyi Chen <hi@tychen.cc>
Date: Sun, 13 Dec 2026 02:09:24 +0900
Subject: [PATCH bpf v4] selftests/bpf: Check returned keys in map batch
 validators
To: bpf@vger.kernel.org
Cc: andrii@kernel.org,
    eddyz87@gmail.com,
    ihor.solodrai@linux.dev,
    yonghong.song@linux.dev,
    brianvv@google.com,
    pctammela@mojatatu.com,
    shuah@kernel.org,
    linux-kselftest@vger.kernel.org,
    hi@tychen.cc
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Envelope-From: hi@tychen.cc

The array, hash and LPM trie batch tests mark each output slot in
visited[] instead of the key returned there. The final loop always
finds every slot marked. For example, an array lookup can replace
(1, 2) with a second (0, 1) and still pass all the checks.

Check each key against the populated range before using it to index
visited[]. The tests already check the entry count, so rejecting
duplicates also catches missing keys without relying on lookup order.

For the LPM trie, check the /32 prefix and use the address offset
from 192.168.1.0 as the key number instead of parsing the last octet.

Fixes: 30ff3c59137d ("selftests/bpf: Add batch ops testing for htab and htab_percpu map")
Fixes: f0fac2cec286 ("selftests/bpf: Add batch ops testing to array bpf map")
Fixes: e9bd8cbd970b ("bpf: selftests: Add tests for batched ops in LPM trie maps")
Assisted-by: LLM
Signed-off-by: Tianyi Chen <hi@tychen.cc>
---
Changes in v4:
- Report the duplicate key instead of scanning for missing keys.
- Use the same IPv4 base to populate and check the LPM trie.

v3: https://lore.kernel.org/r/20260911025036.190487-1-diannaaav@gmail.com

I kept CHECK() because test_maps.h has no ASSERT_*() helpers. CHECK()
stops the test before an out-of-range key can index visited[].

The five affected test_maps cases passed before and after the change
in an x86-64 KVM guest running 7.4.0-rc5-rhash+.

I also called each validator with shuffled key/value pairs, then
replaced one pair with a copy of another. The unpatched validators
accepted both inputs. With the patch, they accepted the shuffle and
rejected the duplicate with both GCC 16 and Clang 23.

 .../bpf/map_tests/array_map_batch_ops.c       | 11 +++----
 .../bpf/map_tests/htab_map_batch_ops.c        | 12 ++++----
 .../bpf/map_tests/lpm_trie_map_batch_ops.c    | 29 +++++++++----------
 3 files changed, 24 insertions(+), 28 deletions(-)

diff --git a/tools/testing/selftests/bpf/map_tests/array_map_batch_ops.c b/tools/testing/selftests/bpf/map_tests/array_map_batch_ops.c
index b595556315bc..ed73336db61b 100644
--- a/tools/testing/selftests/bpf/map_tests/array_map_batch_ops.c
+++ b/tools/testing/selftests/bpf/map_tests/array_map_batch_ops.c
@@ -45,6 +45,12 @@ static void map_batch_verify(int *visited, __u32 max_entries, int *keys,
 
 	memset(visited, 0, max_entries * sizeof(*visited));
 	for (i = 0; i < max_entries; i++) {
+		CHECK(keys[i] < 0 || keys[i] >= max_entries, "key checking",
+		      "error: i %d key %d out of range\n", i, keys[i]);
+		CHECK(visited[keys[i]], "visited checking",
+		      "error: i %d duplicate key %d\n", i, keys[i]);
+		visited[keys[i]] = 1;
+
 		if (is_pcpu) {
 			cpu_offset = i * nr_cpus;
 			for (j = 0; j < nr_cpus; j++) {
@@ -59,11 +65,6 @@ static void map_batch_verify(int *visited, __u32 max_entries, int *keys,
 			      "error: i %d key %d value %lld\n", i, keys[i],
 			      values[i]);
 		}
-		visited[i] = 1;
-	}
-	for (i = 0; i < max_entries; i++) {
-		CHECK(visited[i] != 1, "visited checking",
-		      "error: keys array at index %d missing\n", i);
 	}
 }
 
diff --git a/tools/testing/selftests/bpf/map_tests/htab_map_batch_ops.c b/tools/testing/selftests/bpf/map_tests/htab_map_batch_ops.c
index 5da493b94ae2..edffd4f72496 100644
--- a/tools/testing/selftests/bpf/map_tests/htab_map_batch_ops.c
+++ b/tools/testing/selftests/bpf/map_tests/htab_map_batch_ops.c
@@ -50,6 +50,11 @@ static void map_batch_verify(int *visited, __u32 max_entries,
 
 	memset(visited, 0, max_entries * sizeof(*visited));
 	for (i = 0; i < max_entries; i++) {
+		CHECK(keys[i] < 1 || keys[i] > max_entries, "key checking",
+		      "error: i %d key %d out of range\n", i, keys[i]);
+		CHECK(visited[keys[i] - 1], "visited checking",
+		      "error: i %d duplicate key %d\n", i, keys[i]);
+		visited[keys[i] - 1] = 1;
 
 		if (is_pcpu) {
 			for (j = 0; j < bpf_num_possible_cpus(); j++) {
@@ -64,13 +69,6 @@ static void map_batch_verify(int *visited, __u32 max_entries,
 			      "error: i %d key %d value %d\n", i, keys[i],
 			      ((int *)values)[i]);
 		}
-
-		visited[i] = 1;
-
-	}
-	for (i = 0; i < max_entries; i++) {
-		CHECK(visited[i] != 1, "visited checking",
-		      "error: keys array at index %d missing\n", i);
 	}
 }
 
diff --git a/tools/testing/selftests/bpf/map_tests/lpm_trie_map_batch_ops.c b/tools/testing/selftests/bpf/map_tests/lpm_trie_map_batch_ops.c
index fe3e19f96244..1fa7e7ce29c6 100644
--- a/tools/testing/selftests/bpf/map_tests/lpm_trie_map_batch_ops.c
+++ b/tools/testing/selftests/bpf/map_tests/lpm_trie_map_batch_ops.c
@@ -14,6 +14,8 @@
 
 #include <test_maps.h>
 
+#define IPV4_BASE 0xc0a80100 /* 192.168.1.0 */
+
 struct test_lpm_key {
 	__u32 prefix;
 	struct in_addr ipv4;
@@ -24,7 +26,6 @@ static void map_batch_update(int map_fd, __u32 max_entries,
 {
 	__u32 i;
 	int err;
-	char buff[16] = { 0 };
 	DECLARE_LIBBPF_OPTS(bpf_map_batch_opts, opts,
 		.elem_flags = 0,
 		.flags = 0,
@@ -32,8 +33,7 @@ static void map_batch_update(int map_fd, __u32 max_entries,
 
 	for (i = 0; i < max_entries; i++) {
 		keys[i].prefix = 32;
-		snprintf(buff, 16, "192.168.1.%d", i + 1);
-		inet_pton(AF_INET, buff, &keys[i].ipv4);
+		keys[i].ipv4.s_addr = htonl(IPV4_BASE + i + 1);
 		values[i] = i + 1;
 	}
 
@@ -44,22 +44,19 @@ static void map_batch_update(int map_fd, __u32 max_entries,
 static void map_batch_verify(int *visited, __u32 max_entries,
 			     struct test_lpm_key *keys, int *values)
 {
-	char buff[16] = { 0 };
-	int lower_byte = 0;
-	__u32 i;
+	__u32 i, key;
 
 	memset(visited, 0, max_entries * sizeof(*visited));
 	for (i = 0; i < max_entries; i++) {
-		inet_ntop(AF_INET, &keys[i].ipv4, buff, 32);
-		CHECK(sscanf(buff, "192.168.1.%d", &lower_byte) == EOF,
-		      "sscanf()", "error: i %d\n", i);
-		CHECK(lower_byte != values[i], "key/value checking",
-		      "error: i %d key %s value %d\n", i, buff, values[i]);
-		visited[i] = 1;
-	}
-	for (i = 0; i < max_entries; i++) {
-		CHECK(visited[i] != 1, "visited checking",
-		      "error: keys array at index %d missing\n", i);
+		key = ntohl(keys[i].ipv4.s_addr) - IPV4_BASE;
+		CHECK(keys[i].prefix != 32 || !key || key > max_entries,
+		      "key checking", "error: i %u key %#x/%u\n", i,
+		      ntohl(keys[i].ipv4.s_addr), keys[i].prefix);
+		CHECK(key != values[i], "key/value checking",
+		      "error: i %u key %u value %d\n", i, key, values[i]);
+		CHECK(visited[key - 1], "visited checking",
+		      "error: i %u duplicate key %u\n", i, key);
+		visited[key - 1] = 1;
 	}
 }
 

base-commit: d14d00a5fea1ee2540be6a2238314b7ba1e41f86
-- 
2.56.1

