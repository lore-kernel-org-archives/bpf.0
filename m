Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.119
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797460609;
	b=toosGG0v5dUZChwXWYYiyvue1+65Oa/LM4tIhQzwtuqmX/f59lRrQW1HC2nLDoLGZUub
	 L09/PWFo8IGI1iCZ12l6pGyYNun8iLLj68zCrwNlRPOlzgaYZz4ApxSQ0+qxDJZhXMWtI
	 /4O7HusYu1fx1ROXA8VINPeoi0Sdx+msKWAsg3DbVnkNFLEanOvs334pSSqeBHhi9tn+B
	 Gg21oIyE6a7ZBB0Zma0jNiRcoSFu4kMzczESrkJqJbpqUnXhsS7OVvdlXB0l7vbenPlYb
	 ij9d8mXfaQ0bn8Q/OKFr1DZ+kwOSJCSLK+qsNTSjMbFsNwTe1cbVZE2wJqX/mhiyRlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797460609;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=DpQT5hIb9RKA3PUaGqx6D/lBXn8/jveUFDShInS54Bo=;
	b=IXgHNsPBpQNOqDivsaL6s77qj9EGPK9z7guZF030Qk7KyRKHySxvMfdUONcsDVADOoFE
	 n1WsBOVC3yp6E6cwyJznUDug2qNSQC7V0Qn8E2CggkgqW2YdhoSB6ZjOXYIDx4WInRpT9
	 u6jpUl5jgULE0k2UOPOoeXuzXZ0vIPoDd+Q6TkmLnJKMhujsoAxTyVwMs7OsR/bhaH6VE
	 cRI4I/+1DInAdlcaUQ2C02T32941CAVJRhMlvUMFDr2e5TkrGgEPRUGGmLQCeTD+XXQqB
	 fW0zBRjJw10uYOQZhysgAG1lzBst+RgrQHx6hL0iu3SJZsvqhXYbpixXaeOiLs7kO2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=b5iRxo0p;
	arc=none smtp.remote-ip=95.215.58.119
Received: from mta1.migadu.com (out-119.mta1.migadu.com [95.215.58.119])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF7DB606A31D
	for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 22:36:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF7DB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=b5iRxo0p
X-Envelope-To: bpf@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=0aSkjPCjz4qy2/wXVRiB/jMCEMyeL+EKFyo7Kn3De8I=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797460607; v=1; x=1798065407;
 b=b5iRxo0poCYPFYgdDU70VOheS5fxn9D0H07PHjpb3htDK1Fl3P67nPFBJ9K0GQGrVqtXJFYs
 wfveOIUOvxPAhXZ+ek4H+kPJuLcCga2q7OutkJePYFtGRj9ZEgBDPYPaBtRT9EQtCUpo55e/z/d
 NWh8dWEKFLgPFhzAeAbE7R6U=
X-Envelope-To: bpf@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 61ed026dc9f08b30;
	Wed, 16 Dec 2026 22:36:47 +0000
X-Mizu-Trace-ID: 61ed026dc9f08b30
X-Migadu-Flow: FLOW_OUT
From: Vineet Gupta <vineet.gupta@linux.dev>
To: bpf@vger.kernel.org
Cc: ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	martin.lau@linux.dev,
	eddyz87@gmail.com,
	memxor@gmail.com,
	song@kernel.org,
	yonghong.song@linux.dev,
	jolsa@kernel.org,
	emil@etsalapatis.com,
	ihor.solodrai@linux.dev,
	andrey.grodzovsky@crowdstrike.com,
	jemarch@gnu.org,
	david.faust@oss.qualcomm.com,
	Vineet Gupta <vineet.gupta@linux.dev>
Subject: [PATCH bpf-next v2 3/3] selftests/bpf: Link an outer map ahead of its inner map
Date: Wed, 16 Dec 2026 14:36:23 -0800
Message-ID: <20261216223623.1795514-4-vineet.gupta@linux.dev>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216223623.1795514-1-vineet.gupta@linux.dev>
References: <20261216223623.1795514-1-vineet.gupta@linux.dev>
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
whichever compiler builds it. Check that it does, and that the slot
holds map2.

Without the first patch the skeleton fails to load.
linked_externs/relink_maps links the same two objects and fails the
same way.

Signed-off-by: Vineet Gupta <vineet.gupta@linux.dev>
---
Changes in v2:
- Check that the outer map comes ahead of map2 (Andrey).
- Changelog: refer to the first patch, not the previous one, as the fix.

 .../selftests/bpf/prog_tests/linked_maps.c    | 19 ++++++++++++++++++-
 .../selftests/bpf/progs/linked_maps1.c        | 13 +++++++++++++
 2 files changed, 31 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/bpf/prog_tests/linked_maps.c b/tools/testing/selftests/bpf/prog_tests/linked_maps.c
index 85dcaaaf2775..76de0a597891 100644
--- a/tools/testing/selftests/bpf/prog_tests/linked_maps.c
+++ b/tools/testing/selftests/bpf/prog_tests/linked_maps.c
@@ -7,13 +7,30 @@
 
 void test_linked_maps(void)
 {
-	int err;
+	struct bpf_map_info info = {};
+	__u32 len = sizeof(info), id;
+	int err, key = 0;
 	struct linked_maps *skel;
+	struct bpf_map *map;
 
 	skel = linked_maps__open_and_load();
 	if (!ASSERT_OK_PTR(skel, "skel_open"))
 		return;
 
+	bpf_object__for_each_map(map, skel->obj)
+		if (map == skel->maps.outer_map || map == skel->maps.map2)
+			break;
+	if (!ASSERT_EQ(map, skel->maps.outer_map, "outer_map_first"))
+		goto cleanup;
+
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

