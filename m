Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.140
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797283729;
	b=vwi8OcWdC9izKjVtXXGPZtTTwkfdc7VHZcSxdAOVE9pcSk0PQStk//oCBu/n/qZVmRJl
	 xbHZvyW+8g23r3lBHpti+Kc6gsqBqIlFanhnmkmcV5AwnJ9EclCZlxc8cGz7EPE4RTojB
	 ubtIRrLE2w/tPrB37HD7gch/k05T+9x+/mWHgK++mCYcbWmnGvi3XbJM95iPEhizS8xUe
	 RDSfMyUrQB9yBPpkUn/w+DOCZbgZBFDIx8q5nT8ibiSQ+buZ2VAuktSmGxIji+mMnM1U9
	 JS6J7kDQn2HlQKuYZ+DRdsiotvAxAA8PIY7wROJNVorrq81B52walePCHaTHebF1lzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797283729;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=uq1B4hB4K8lUaMoRLZThwZiRssTxMRjd1NMUbk/sccg=;
	b=COKqWtp7qb5suuYfSdCjo8gpt+Y05uVWQkXESkaR2pkejsoClHYkPhaxPwWZRBXwi2e/
	 I8KiWudagYKYpYyzIJQ91ksmv5qaaHb/BuiZ+0v62GHR6RAa5HFl3GPELS5o17glelpFK
	 dyRuQf2dTuJEPFSr2fwB+NQI061795G5d/ZDrlFl1laMfoDiIuuzRnLO122WBHsT/tjP/
	 gfN5n8WmgUaHyunHgtuaplXeN7cM55OoMzZv+TRQkOBTP5USZjCaCmH/jSsT5KU+2F4LQ
	 suvJJ9mb8AOawWDrNHPx/3gHviBTxEayXT/HdPzikZlF+/k74nT7r0mhtS7uWNQZX5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=N9zL8L3o;
	arc=none smtp.remote-ip=91.218.175.140
Received: from mta0.migadu.com (out-140.mta0.migadu.com [91.218.175.140])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2226606A31D
	for <bpf@vger.kernel.org>; Mon, 14 Dec 2026 21:28:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2226606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=N9zL8L3o
X-Envelope-To: bpf@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=GCfi2eA99UKv/5NC+Y1lF36JwLX3wsCB9vggtUq+ngo=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797283726; v=1; x=1797888526;
 b=N9zL8L3oriN9gwMjfQM7UsAnhp+nNVUcRe3AjoWFCBnQj6BRH5UZYC/ffur9Q3+4yhLLQ9OX
 v1y3CVnrYYOnPvUNIbXmeSjZGdJ+rGf9+cJCmYBhIY6xErS52x1epTAnNM8Ox4f77hFpUbWI0lJ
 byyj9FdXWrvuue/fz/cW8epE=
X-Envelope-To: bpf@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 22b65e65ce13ae91;
	Mon, 14 Dec 2026 21:28:46 +0000
X-Mizu-Trace-ID: 22b65e65ce13ae91
X-Migadu-Flow: FLOW_OUT
From: Vineet Gupta <vineet.gupta@linux.dev>
To: bpf@vger.kernel.org
Cc: Vineet Gupta <vineet.gupta@linux.dev>
Subject: [PATCH bpf-next 2/2] selftests/bpf: Link an outer map ahead of its inner map
Date: Mon, 14 Dec 2026 13:28:16 -0800
Message-ID: <20261214212818.2845650-3-vineet.gupta@linux.dev>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214212818.2845650-1-vineet.gupta@linux.dev>
References: <20261214212818.2845650-1-vineet.gupta@linux.dev>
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

Add an array of maps to linked_maps1.c with map2 in slot 0. map2 is
defined in linked_maps2.c, so the linked object has the outer map first
whichever compiler builds it. Check that the slot holds map2.

Without the previous patch the skeleton fails to load.
linked_externs/relink_maps links the same two objects and fails the
same way.

Signed-off-by: Vineet Gupta <vineet.gupta@linux.dev>
---
 .../testing/selftests/bpf/prog_tests/linked_maps.c  | 12 +++++++++++-
 tools/testing/selftests/bpf/progs/linked_maps1.c    | 13 +++++++++++++
 2 files changed, 24 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/bpf/prog_tests/linked_maps.c b/tools/testing/selftests/bpf/prog_tests/linked_maps.c
index 85dcaaaf2775..09a01961b17d 100644
--- a/tools/testing/selftests/bpf/prog_tests/linked_maps.c
+++ b/tools/testing/selftests/bpf/prog_tests/linked_maps.c
@@ -7,13 +7,23 @@
 
 void test_linked_maps(void)
 {
-	int err;
+	struct bpf_map_info info = {};
+	__u32 len = sizeof(info), id;
+	int err, key = 0;
 	struct linked_maps *skel;
 
 	skel = linked_maps__open_and_load();
 	if (!ASSERT_OK_PTR(skel, "skel_open"))
 		return;
 
+	err = bpf_map_lookup_elem(bpf_map__fd(skel->maps.outer_map), &key, &id);
+	if (!ASSERT_OK(err, "outer_map_lookup"))
+		goto cleanup;
+	err = bpf_map_get_info_by_fd(bpf_map__fd(skel->maps.map2), &info, &len);
+	if (!ASSERT_OK(err, "map2_info"))
+		goto cleanup;
+	ASSERT_EQ(id, info.id, "outer_map_slot");
+
 	err = linked_maps__attach(skel);
 	if (!ASSERT_OK(err, "skel_attach"))
 		goto cleanup;
diff --git a/tools/testing/selftests/bpf/progs/linked_maps1.c b/tools/testing/selftests/bpf/progs/linked_maps1.c
index 00bf1ca95986..b551d89ced74 100644
--- a/tools/testing/selftests/bpf/progs/linked_maps1.c
+++ b/tools/testing/selftests/bpf/progs/linked_maps1.c
@@ -27,6 +27,19 @@ typedef struct {
 
 extern map2_t map2 SEC(".maps");
 
+/*
+ * map2 is defined in linked_maps2.c, so the linked object has this outer
+ * map ahead of its inner map in .maps.
+ */
+struct {
+	__uint(type, BPF_MAP_TYPE_ARRAY_OF_MAPS);
+	__uint(max_entries, 1);
+	__type(key, int);
+	__array(values, map2_t);
+} outer_map SEC(".maps") = {
+	.values = { [0] = &map2 },
+};
+
 /* This should be the winning map definition, but we have no way of verifying,
  * so we just make sure that it links and works without errors
  */
-- 
2.53.1-Meta

