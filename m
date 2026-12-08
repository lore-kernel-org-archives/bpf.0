Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.152.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796765203;
	b=xoz9lnNtXTi3X5mTd5e1RazIDpF8dSaf8NJDA7PwZhkIR2Ta2Sf67Wat23DXAavXh9U5
	 9tNJXJyImyzJmLpzkDXa5L5CkwpIA1ssSYB3UiUMd7tyzyj880YVwbGDOVg3C4sumnABh
	 NYnnyfonwx5d/NKAsl5HpKrt7rRT039I5hxDwwfEVHB6zth9m5ai3YpnZrX1tIKwabE6o
	 suTmt4UaKmg6nZmBZ6i2CUXOXw3WpHUM+qoTW+KRy8X5A28CfQvZJhwDG73F2qLn0dJf5
	 Lf/AmPCi5W3L62WQ7Q5dVhxNFIOuUDriP+TlXvo/FzETJELY634wMCfJFIVquVqbcOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796765203;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=H++syoTSJxo7x7Q3hehCp2vg3exmvWNfGhT15X97msY=;
	b=3+C55mKkdC5a9l6YKTWmb2Wo1UWtp13mmCgZ9c6bdwEBcZjv1n6ge8zdJOXuMdihMGVG
	 iv6YTXNWdqyLor6q3DnFKfUSqRcOua8COBKFIF/1YVy+Sjra7r0zNPpKfOKiB1pupMcvq
	 qvDeWGGJ2O6fXpQNEXHPiXsWBVMjuXKIZFuYGVF++9/GBV1WXiLIQzKj3f6G93M6hT4ld
	 GvFGV3Op6HLSglp2UqsEUls0Op3ipyKYilUKf9u5dZ+mVlIbIQ+nUoJAhl7tEAAzrb0Kx
	 YsmjCvkYh+vmBwI7xMT8PFeIaUl8zBi0pcrtHQeg6s/EMdCsFWR83W39jtWCjl9rfzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=crowdstrike.com;
	spf=pass smtp.mailfrom=crowdstrike.com;
	dkim=pass header.d=crowdstrike.com header.i=@crowdstrike.com header.a=rsa-sha256 header.s=default header.b=h2RMEGLP;
	arc=none smtp.remote-ip=148.163.152.16
Received: from mx0b-00206402.pphosted.com (mx0b-00206402.pphosted.com [148.163.152.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85803606A33A
	for <bpf@vger.kernel.org>; Tue,  8 Dec 2026 21:26:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85803606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=crowdstrike.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=crowdstrike.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=crowdstrike.com header.i=@crowdstrike.com header.a=rsa-sha256 header.s=default header.b=h2RMEGLP
Received: from pps.filterd (m0354653.ppops.net [127.0.0.1])
	by mx0b-00206402.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8HhKIj2108964;
	Tue, 8 Dec 2026 21:26:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=crowdstrike.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	default; bh=H++syoTSJxo7x7Q3hehCp2vg3exmvWNfGhT15X97msY=; b=h2RM
	EGLPtuuLEcI51SykRHF3QTwgemz6AQ1zbhpSY9ClSj+xl36qLrfY1tvUA5NZcnEP
	dmj8HjEaFSrIX3NaeI+w53ABT4wtrs9Y5rD5aCBnSfkM1mTEBJWIWKYOvP/LEULn
	bWMcCOm6iRGPVx+RDqi+saqQEhQpuUk39fYVWzy+dSY5FBrbLWia9aZfIJIZA7rV
	KamLz5iZ5wH7xkXDR+RwDPv0NUkOQw5pw3pHmL87U1fBb+VgGFPzNG+EvgbtwBiH
	KPJkj+zYVuJuT+au+0bhH8M7KzuE2CWNJ/81xA1hj8poyzu8sxFboTE7H0fbG7U3
	2TVm0mh64JVCMD34AA==
Received: from mail.crowdstrike.com (dragosx.crowdstrike.com [208.42.231.60] (may be forged))
	by mx0b-00206402.pphosted.com (PPS) with ESMTPS id 4je8bcmp17-2
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 21:26:27 +0000 (GMT)
Received: from LL-DJCZ134.crowdstrike.sys (10.100.11.122) by
 04WPEXCH007.crowdstrike.sys (10.100.11.74) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.53; Tue, 8 Dec 2026 21:26:26 +0000
From: Andrey Grodzovsky <andrey.grodzovsky@crowdstrike.com>
To: <bpf@vger.kernel.org>
CC: <andrii@kernel.org>, <ast@kernel.org>, <slava.imameev@crowdstrike.com>,
        <martin.kelly@crowdstrike.com>, <linux-open-source@crowdstrike.com>,
        <jp.kobryn@crowdstrike.com>
Subject: [PATCH bpf-next 3/5] libbpf: Populate map-in-map slots after all maps are created
Date: Tue, 8 Dec 2026 16:26:19 -0500
Message-ID: <20261208212621.1900721-4-andrey.grodzovsky@crowdstrike.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261208212621.1900721-1-andrey.grodzovsky@crowdstrike.com>
References: <20261208212621.1900721-1-andrey.grodzovsky@crowdstrike.com>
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
Content-Type: text/plain
X-ClientProxiedBy: 04WPEXCH016.crowdstrike.sys (10.100.11.68) To
 04WPEXCH007.crowdstrike.sys (10.100.11.74)
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA3OCBTYWx0ZWRfX9IB2AZtOBopI
 IucEflUKMA/py4Qg4ykE+VAwA2FQruDuchE7PHeukXhryFYoBbnvk8PaoZL1eYU28ms2VoNHnOr
 xI8moUEQT+jf3gL0CURABa1dHSNbIGGXZ1CT9lgYZTxmv3g6D0HGssSQ9s3Yxo6PezFdn694Uc0
 S77AVDlBxdOLfi4P3pMna3d0gqBDtzGVIxV0mFXnO8kXylu6xWIrz1I2QqqVEfz8TymQvznRSbs
 VoAjVDsR0qA1Qpev1o7ykTLzuO7YhzAb23ZORQ9TOKrXB80b2+Sp23uPQtYd78RhyeKpxoa3w3z
 QGoUHs4etteXaOFjGab0Z4e0eKE2kwrQhrZJbNBPH9SYjV0bdMxcMHXTI9tmm5sFXr8HUkG8tqh
 mMeW/K8WjfZOY96oYpL1O7nOD10p0jesjPsGpN0w95rb7APmldonrweVExIEOgcEnyuBxhTwudv
 dRbwLGepnspBxrTx9PA==
X-Authority-Analysis: v=2.4 cv=KKbPn1Fo c=1 sm=1 tr=0 ts=6b187603 cx=c_pps
 a=1d8vc5iZWYKGYgMGCdbIRA==:117 a=1d8vc5iZWYKGYgMGCdbIRA==:17
 a=EjBHVkixTFsA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=T2KQ53IYiC3MXPrxx8bB:22 a=GCXdLZfFv8EKBZhKOxZ5:22 a=pl6vuDidAAAA:8
 a=r-lkFPuveNj2H0AnIvsA:9
X-Proofpoint-GUID: ngi3sVSFZ2hs9kDaot-xsvgQqJIqyAJs
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA3OCBTYWx0ZWRfX0UCGRv1Sjhbv
 NTKOXokByo2T2RNDOLljwPtDWynoWJhrf3DBAKo2Ln059U7YDNC9BOWAE1yv6Ul0UMpOj/ihCzQ
 Ixg7UODfPs+UqMNul6L5T+8X1YzbOJRAh4xUyLgrROLTP6ko3gj7
X-Proofpoint-ORIG-GUID: ngi3sVSFZ2hs9kDaot-xsvgQqJIqyAJs
X-Proofpoint-Virus-Version: vendor=nai engine=6900 definitions=11990
 signatures=596817
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 lowpriorityscore=0 impostorscore=0 adultscore=0
 bulkscore=0 phishscore=0 malwarescore=0 clxscore=1015 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080078

libbpf creates the maps in the order they come in .maps, and populates
the static slots of a map-in-map right after creating it. A map in a
slot target that comes after its outer map-in-map is not created yet at
that point and only has a placeholder fd, so the kernel rejects the slot
update with -EINVAL and the object fails to load.

Which comes first is up to the compiler and the linker. Clang emits the
map in a slot first, but GCC BPF emits the map-in-map first. The same
reverse order can be triggered by the BPF linker, depending on the link
order, if the outer and inner maps are defined in separate BPF objects.

Populate the slots after all the maps are created, as is done for the
slots of program arrays after the programs are loaded. A slot that
points to a map which is not created now fails loudly, with a clear
message, rather than with the cryptic -EINVAL of the kernel.

A test case covering this scenario is also added.

Fixes: 646f02ffdd49 ("libbpf: Add BTF-defined map-in-map support")
Signed-off-by: Andrey Grodzovsky <andrey.grodzovsky@crowdstrike.com>
---
 tools/lib/bpf/libbpf.c                        | 36 ++++++++++++++++---
 tools/testing/selftests/bpf/Makefile.skel     |  2 ++
 .../selftests/bpf/prog_tests/btf_map_in_map.c | 36 +++++++++++++++++++
 .../selftests/bpf/progs/linked_map_in_map1.c  | 28 +++++++++++++++
 .../selftests/bpf/progs/linked_map_in_map2.c  | 15 ++++++++
 5 files changed, 112 insertions(+), 5 deletions(-)
 create mode 100644 tools/testing/selftests/bpf/progs/linked_map_in_map1.c
 create mode 100644 tools/testing/selftests/bpf/progs/linked_map_in_map2.c

diff --git a/tools/lib/bpf/libbpf.c b/tools/lib/bpf/libbpf.c
index ea0765801cbb..513213908f4c 100644
--- a/tools/lib/bpf/libbpf.c
+++ b/tools/lib/bpf/libbpf.c
@@ -5770,6 +5770,12 @@ static int init_map_in_map_slots(struct bpf_object *obj, struct bpf_map *map)
 			continue;
 
 		targ_map = map->init_slots[i];
+		/* The fd of a map that is not created is not a BPF map */
+		if (!bpf_map__created(targ_map)) {
+			pr_warn("map '%s': slot [%u] map '%s' is not created\n",
+				map->name, i, targ_map->name);
+			return -EINVAL;
+		}
 		fd = targ_map->fd;
 
 		if (obj->gen_loader) {
@@ -5795,6 +5801,30 @@ static int init_map_in_map_slots(struct bpf_object *obj, struct bpf_map *map)
 	return 0;
 }
 
+/*
+ * Slots are populated once all the maps are created, since the map in a slot
+ * can come after its map-in-map in the object
+ */
+static int bpf_object_init_map_in_map_slots(struct bpf_object *obj)
+{
+	struct bpf_map *map;
+	int i, err;
+
+	for (i = 0; i < obj->nr_maps; i++) {
+		map = &obj->maps[i];
+
+		/* A reused map keeps the slots it has */
+		if (!map->init_slots_sz || map->def.type == BPF_MAP_TYPE_PROG_ARRAY ||
+		    !map->created || map->reused)
+			continue;
+
+		err = init_map_in_map_slots(obj, map);
+		if (err < 0)
+			return err;
+	}
+	return 0;
+}
+
 static int init_prog_array_slots(struct bpf_object *obj, struct bpf_map *map)
 {
 	const struct bpf_program *targ_prog;
@@ -5956,11 +5986,6 @@ map_create_impl(struct bpf_map *map)
 				relocate_arena_ptrs(obj, map);
 			}
 		}
-		if (map->init_slots_sz && map->def.type != BPF_MAP_TYPE_PROG_ARRAY) {
-			err = init_map_in_map_slots(obj, map);
-			if (err < 0)
-				goto err_out;
-		}
 	}
 
 	if (map->pin_path && !map->pinned) {
@@ -10354,6 +10379,7 @@ static int bpf_object_prepare(struct bpf_object *obj, const char *target_btf_pat
 	err = err ? : bpf_object__relocate(obj, obj->btf_custom_path ? : target_btf_path);
 	err = err ? : bpf_object__sanitize_and_load_btf(obj);
 	err = err ? : bpf_object__create_maps(obj);
+	err = err ? : bpf_object_init_map_in_map_slots(obj);
 	err = err ? : bpf_object_prepare_progs(obj);
 
 	if (err) {
diff --git a/tools/testing/selftests/bpf/Makefile.skel b/tools/testing/selftests/bpf/Makefile.skel
index 84f12e9a008f..ad855eda051c 100644
--- a/tools/testing/selftests/bpf/Makefile.skel
+++ b/tools/testing/selftests/bpf/Makefile.skel
@@ -25,6 +25,7 @@ SKEL_BLACKLIST := btf__% test_pinning_invalid.c test_sk_assign.c	\
 
 LINKED_SKELS := test_static_linked.skel.h linked_funcs.skel.h		\
 		linked_vars.skel.h linked_maps.skel.h linked_arena.skel.h \
+		linked_map_in_map.skel.h				\
 		test_subskeleton.skel.h test_subskeleton_lib.skel.h	\
 		test_usdt.skel.h tracing_multi.skel.h			\
 		tracing_multi_module.skel.h				\
@@ -51,6 +52,7 @@ linked_funcs.skel.h-deps := linked_funcs1.bpf.o linked_funcs2.bpf.o
 linked_vars.skel.h-deps := linked_vars1.bpf.o linked_vars2.bpf.o
 linked_maps.skel.h-deps := linked_maps1.bpf.o linked_maps2.bpf.o
 linked_arena.skel.h-deps := linked_arena1.bpf.o linked_arena2.bpf.o
+linked_map_in_map.skel.h-deps := linked_map_in_map1.bpf.o linked_map_in_map2.bpf.o
 # In the subskeleton case, we want the test_subskeleton_lib.subskel.h file
 # but that's created as a side-effect of the skel.h generation.
 test_subskeleton.skel.h-deps := test_subskeleton_lib2.bpf.o test_subskeleton_lib.bpf.o test_subskeleton.bpf.o
diff --git a/tools/testing/selftests/bpf/prog_tests/btf_map_in_map.c b/tools/testing/selftests/bpf/prog_tests/btf_map_in_map.c
index f2cbb97bd8e6..62c8e02c3d77 100644
--- a/tools/testing/selftests/bpf/prog_tests/btf_map_in_map.c
+++ b/tools/testing/selftests/bpf/prog_tests/btf_map_in_map.c
@@ -4,6 +4,7 @@
 #include <test_progs.h>
 
 #include "test_btf_map_in_map.skel.h"
+#include "linked_map_in_map.skel.h"
 
 static int duration;
 
@@ -151,6 +152,38 @@ static void test_set_type_static_slots(void)
 	test_btf_map_in_map__destroy(skel);
 }
 
+/*
+ * The static slot of an outer map points to a map that comes after it in the
+ * object, so the outer map is created before the map in its slot
+ */
+static void test_slot_target_after_outer(void)
+{
+	struct linked_map_in_map *skel;
+	struct bpf_map *first;
+	int err, key = 0;
+	__u32 id;
+
+	skel = linked_map_in_map__open();
+	if (!ASSERT_OK_PTR(skel, "skel_open"))
+		return;
+
+	first = bpf_object__next_map(skel->obj, NULL);
+	if (!ASSERT_EQ(first, skel->maps.outer_first, "outer_map_first"))
+		goto cleanup;
+
+	if (!ASSERT_OK(linked_map_in_map__load(skel), "skel_load"))
+		goto cleanup;
+
+	err = bpf_map__lookup_elem(skel->maps.outer_first, &key, sizeof(key),
+				   &id, sizeof(id), 0);
+	if (!ASSERT_OK(err, "lookup_slot"))
+		goto cleanup;
+	ASSERT_EQ(id, bpf_map_id(skel->maps.inner_last), "slot_holds_inner_last");
+
+cleanup:
+	linked_map_in_map__destroy(skel);
+}
+
 void test_btf_map_in_map(void)
 {
 	if (test__start_subtest("lookup_update"))
@@ -161,4 +194,7 @@ void test_btf_map_in_map(void)
 
 	if (test__start_subtest("set_type_static_slots"))
 		test_set_type_static_slots();
+
+	if (test__start_subtest("slot_target_after_outer"))
+		test_slot_target_after_outer();
 }
diff --git a/tools/testing/selftests/bpf/progs/linked_map_in_map1.c b/tools/testing/selftests/bpf/progs/linked_map_in_map1.c
new file mode 100644
index 000000000000..c17fe9475a7d
--- /dev/null
+++ b/tools/testing/selftests/bpf/progs/linked_map_in_map1.c
@@ -0,0 +1,28 @@
+// SPDX-License-Identifier: GPL-2.0
+#include <linux/bpf.h>
+#include <bpf/bpf_helpers.h>
+
+struct inner_map {
+	__uint(type, BPF_MAP_TYPE_ARRAY);
+	__uint(max_entries, 1);
+	__type(key, int);
+	__type(value, int);
+};
+
+/* Defined in linked_map_in_map2.c, which is linked after this file */
+extern struct inner_map inner_last SEC(".maps");
+
+/*
+ * The linker places .maps of this file first, so the outer map comes before
+ * the map its static slot points to, and libbpf creates it first
+ */
+struct {
+	__uint(type, BPF_MAP_TYPE_ARRAY_OF_MAPS);
+	__uint(max_entries, 1);
+	__type(key, int);
+	__array(values, struct inner_map);
+} outer_first SEC(".maps") = {
+	.values = { [0] = &inner_last },
+};
+
+char _license[] SEC("license") = "GPL";
diff --git a/tools/testing/selftests/bpf/progs/linked_map_in_map2.c b/tools/testing/selftests/bpf/progs/linked_map_in_map2.c
new file mode 100644
index 000000000000..05849bac3693
--- /dev/null
+++ b/tools/testing/selftests/bpf/progs/linked_map_in_map2.c
@@ -0,0 +1,15 @@
+// SPDX-License-Identifier: GPL-2.0
+#include <linux/bpf.h>
+#include <bpf/bpf_helpers.h>
+
+struct inner_map {
+	__uint(type, BPF_MAP_TYPE_ARRAY);
+	__uint(max_entries, 1);
+	__type(key, int);
+	__type(value, int);
+};
+
+/* The static slot of outer_first in linked_map_in_map1.c points to it */
+struct inner_map inner_last SEC(".maps");
+
+char _license[] SEC("license") = "GPL";
-- 
2.34.1

