Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.152.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796765204;
	b=Md7mrXFI/i6BQEHnnDLIfJJt/Co6Hb4w7MBIaKu6VSe1Ap+XYBcMEqpg1sd0Nkhmu8Uf
	 I1cxHMRWYaGWYYhnyIbT7EMFqQ+mGjowTuvasngwRu6n2E4ZY+ZTOrAzQWIb9rBXWUypo
	 6BschkIMGSA/c3Mi85hmaFh5U3opC+jgvGRGPFiJ5ECmAbRU8/ZHoPaXGQ60SQoEAvfjE
	 drQz60AsSJrMu6u9uoKlTrz3qefsA6cFedWO82wmWtOhA8NoXOgSb0PmSSOOns7hHj5IN
	 Raufzpf26J9vm2be7HtlRxx3MFmfEsxOsC5/nwC9ZT9BDiXkkouwjG7Ef58NIT3ixbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796765204;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=yxuT3btr9G5mS3k1qjcLA2T24CHpCqNpIcbPjp58QfQ=;
	b=Z3nofB2SliY3gxA2ZweU27Ult60UHYShKotqecWd2utvjfknmygG4+ggwK9fdxoRRUuC
	 82vLi6S/idA2RU4CTGvjLp7S5QJDVyT9q4gS0DAnICPHRAR0/HJVVKe3fyrdfdYWYMJFk
	 dk1H6azoJDjFzY9VsdvlARLFPm96VZ3JxsoR1XOqS9JLWxUJ4LuJxm8WZPMqz5dgsb3EO
	 kBwGsjBNT6neTGKw3pf4Qc/t4ARxq1U/8QdBXh1zoNQupGG+y9wxCDYowD3jKOwNDO397
	 aL+mp5XJaTkkJUvIcpg3t582yMIu8Osg07L+e2gSNet0OZyOc+WRXO7WVvymfEtx5uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=crowdstrike.com;
	spf=pass smtp.mailfrom=crowdstrike.com;
	dkim=pass header.d=crowdstrike.com header.i=@crowdstrike.com header.a=rsa-sha256 header.s=default header.b=S8W1dpfB;
	arc=none smtp.remote-ip=148.163.152.16
Received: from mx0b-00206402.pphosted.com (mx0b-00206402.pphosted.com [148.163.152.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC6A8606A690
	for <bpf@vger.kernel.org>; Tue,  8 Dec 2026 21:26:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC6A8606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=crowdstrike.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=crowdstrike.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=crowdstrike.com header.i=@crowdstrike.com header.a=rsa-sha256 header.s=default header.b=S8W1dpfB
Received: from pps.filterd (m0354653.ppops.net [127.0.0.1])
	by mx0b-00206402.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8HhKIl2108964;
	Tue, 8 Dec 2026 21:26:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=crowdstrike.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	default; bh=yxuT3btr9G5mS3k1qjcLA2T24CHpCqNpIcbPjp58QfQ=; b=S8W1
	dpfB38IHxxFiYT+/yEylBYP7VnE3lMAc/gsMVt/fqUyomthVJFPAHT/C7/PEItfR
	bgnjj6ihU4kvA5z+SMVVFJilisbywY6RVeD4lxlE24chbx5XmIxFIYjksfS9Xp9F
	NbUi1GufSgQ4uEIPVzaXzF/KUwUj6wFbku1xCCql6EljO//tsu3Bf5/buqLG0uEO
	ZaHG9oM1In1OgLYN3YQSl7WJKomgprSPy8HNBqo0zzfM6IYOc/zXukBam9y3djik
	pzYQD+Xn30SDJHaxvytXbsLLJ9ltyshZxf0pfM+7yfoh17OtHoHEDYswPdFEndia
	K/tiHxmtWz1biq5rJg==
Received: from mail.crowdstrike.com (dragosx.crowdstrike.com [208.42.231.60] (may be forged))
	by mx0b-00206402.pphosted.com (PPS) with ESMTPS id 4je8bcmp17-4
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 21:26:28 +0000 (GMT)
Received: from LL-DJCZ134.crowdstrike.sys (10.100.11.122) by
 04WPEXCH007.crowdstrike.sys (10.100.11.74) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.53; Tue, 8 Dec 2026 21:26:27 +0000
From: Andrey Grodzovsky <andrey.grodzovsky@crowdstrike.com>
To: <bpf@vger.kernel.org>
CC: <andrii@kernel.org>, <ast@kernel.org>, <slava.imameev@crowdstrike.com>,
        <martin.kelly@crowdstrike.com>, <linux-open-source@crowdstrike.com>,
        <jp.kobryn@crowdstrike.com>
Subject: [PATCH bpf-next 4/5] libbpf: BPF maps manual creation
Date: Tue, 8 Dec 2026 16:26:20 -0500
Message-ID: <20261208212621.1900721-5-andrey.grodzovsky@crowdstrike.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA3OCBTYWx0ZWRfX5Dz1fKwyx/yE
 c8L9rQ/bsrcVt65679k1rv1NbBkvQL69zQwcrLSsqf1d91XP/emncFzrHZwfaC4fnmA9s3+9XbS
 ji4CJIQVXGxYHey6ktca9dwDkYOR3paOGT2rejp3H76qe2rizjt8qrGaGVcFXBgtOa/1LWr07aZ
 9NXKtKUPTAp81B6ob03v/N0t9zAFB9B9BVEZKsL/g1lv3wBVYR9Is/R7qyUGR9L5Q+aP3LBIxrw
 bVLT6P7AGkBkrGD8WRwG8O0k5CuU4GfdF7f8KwLo0mi/+PkdJaupTsYLx1KA5FKmzMg1kyxx4eg
 abCiThnaY2KwBPoIwwceIu81+KNadGzmYG8+RY6gdIJJhhhkS4pvwqlXEieqvW8+/6/r14Lzmdg
 d1we0XCobsUi8hEc8dwV+dntS6li3blwEjF66LktsMuD0fG+zBH2jUDS7rKAYRCZQ+OqH0ctSlE
 HmOK8VVgNHnpDhwAKYA==
X-Authority-Analysis: v=2.4 cv=KKbPn1Fo c=1 sm=1 tr=0 ts=6b187604 cx=c_pps
 a=1d8vc5iZWYKGYgMGCdbIRA==:117 a=1d8vc5iZWYKGYgMGCdbIRA==:17
 a=EjBHVkixTFsA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=T2KQ53IYiC3MXPrxx8bB:22 a=GCXdLZfFv8EKBZhKOxZ5:22 a=pl6vuDidAAAA:8
 a=wMemgyyotz6YRR3_pdoA:9 a=sPkOiUjzm82uQ0ny:21
X-Proofpoint-GUID: RG0mZBiii7O1ABBumjSNHFb980lsIIjt
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA3OCBTYWx0ZWRfXzac/COWkb1ZB
 YgCtW/P65gu6PpT2ISwt6/Z1VbELVhXPYQN+s7soR9vxu25LfBGM6TREXrgOKwXgjwLNsGXd+f5
 +dhWjpB1JgpKnC8/5h0vLxR/bMZb7N69JDPi5d2R8U+QXiDDh7aE
X-Proofpoint-ORIG-GUID: RG0mZBiii7O1ABBumjSNHFb980lsIIjt
X-Proofpoint-Virus-Version: vendor=nai engine=6900 definitions=11990
 signatures=596817
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 lowpriorityscore=0 impostorscore=0 adultscore=0
 bulkscore=0 phishscore=0 malwarescore=0 clxscore=1015 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080078

From: Slava Imameev <slava.imameev@crowdstrike.com>

Add the MANUAL create strategy for a BPF map. libbpf doesn't create a
MANUAL map when a bpf_object is loaded. It creates the map when a
program that references it is loaded with bpf_program__load() or
bpf_program__clone(), or when the caller asks with bpf_map__create(), so
that the kernel memory of the maps of programs that are never loaded
isn't spent.

The maps to create are found from the relocations of the program, which
libbpf keeps for MANUAL programs, and which include the ones of the
subprograms it calls.

A MANUAL map that an AUTO program references, or that is a static slot
target of an AUTO map-in-map, is created at load as an AUTO map, because
the program is loaded and the slots are populated right after. Internal,
arena and struct_ops maps and maps with static slots can't be MANUAL.
A bpf_object with a MANUAL map can't be loaded by a gen_loader, and
bpf_object__pin_maps() creates the MANUAL maps it pins.

Signed-off-by: Slava Imameev <slava.imameev@crowdstrike.com>
Co-developed-by: Andrey Grodzovsky <andrey.grodzovsky@crowdstrike.com>
Signed-off-by: Andrey Grodzovsky <andrey.grodzovsky@crowdstrike.com>
---
 tools/lib/bpf/libbpf.c   | 218 +++++++++++++++++++++++++++++++++++----
 tools/lib/bpf/libbpf.h   |  44 +++++++-
 tools/lib/bpf/libbpf.map |   1 +
 3 files changed, 237 insertions(+), 26 deletions(-)

diff --git a/tools/lib/bpf/libbpf.c b/tools/lib/bpf/libbpf.c
index 513213908f4c..db6b78996074 100644
--- a/tools/lib/bpf/libbpf.c
+++ b/tools/lib/bpf/libbpf.c
@@ -5232,6 +5232,25 @@ enum bpf_map_create_strategy bpf_map__create_strategy(const struct bpf_map *map)
 	return map->create_strategy;
 }
 
+/*
+ * These maps must be created when the object is prepared:
+ *
+ * - Internal maps (.data, .bss, .rodata, .kconfig) and arena maps: the
+ *   skeleton is handed map->mmaped when the object is loaded, but it only
+ *   points to the map's memory once the map is created. For the arena the
+ *   address also changes at creation, leaving the skeleton a stale pointer.
+ * - struct_ops maps: no program references them, so loading a program never
+ *   creates one, and libbpf fills their value with the fds of their programs
+ *   only during bpf_object__load().
+ * - Maps with static slots (a map-in-map or a PROG_ARRAY with .values):
+ *   libbpf fills the slots once, during bpf_object__load().
+ */
+static bool map_can_be_manual(const struct bpf_map *map, enum bpf_map_type type)
+{
+	return !bpf_map__is_internal(map) && type != BPF_MAP_TYPE_ARENA &&
+	       type != BPF_MAP_TYPE_STRUCT_OPS && !map->init_slots_sz;
+}
+
 int bpf_map__set_create_strategy(struct bpf_map *map, enum bpf_map_create_strategy strategy)
 {
 	if (map->obj->state >= OBJ_PREPARED || bpf_map__created(map))
@@ -5241,6 +5260,10 @@ int bpf_map__set_create_strategy(struct bpf_map *map, enum bpf_map_create_strate
 	case BPF_MAP_CREATE_STRATEGY_DISABLED:
 	case BPF_MAP_CREATE_STRATEGY_AUTO:
 		break;
+	case BPF_MAP_CREATE_STRATEGY_MANUAL:
+		if (!map_can_be_manual(map, map->def.type))
+			return libbpf_err(-EINVAL);
+		break;
 	default:
 		return libbpf_err(-EINVAL);
 	}
@@ -5908,6 +5931,8 @@ static int map_set_def_max_entries(struct bpf_map *map)
 	return 0;
 }
 
+static int map_pin_impl(struct bpf_map *map, const char *path);
+
 static int
 map_create_impl(struct bpf_map *map)
 {
@@ -5989,7 +6014,7 @@ map_create_impl(struct bpf_map *map)
 	}
 
 	if (map->pin_path && !map->pinned) {
-		err = bpf_map__pin(map, NULL);
+		err = map_pin_impl(map, NULL);
 		if (err) {
 			if (!retried && err == -EEXIST) {
 				retried = true;
@@ -6010,6 +6035,67 @@ map_create_impl(struct bpf_map *map)
 	return libbpf_err(err);
 }
 
+int bpf_map__create(struct bpf_map *map)
+{
+	if (!map || !map->obj)
+		return libbpf_err(-EINVAL);
+
+	/*
+	 * Before the object is prepared there is no loaded BTF and the maps are
+	 * not sanitized yet, so a map created now would lack both.
+	 */
+	if (map->obj->state < OBJ_PREPARED) {
+		pr_warn("map '%s': can't be created before the object is prepared\n",
+			map->name);
+		return libbpf_err(-EINVAL);
+	}
+
+	/*
+	 * A disabled map is opted out of creation altogether, at object load as
+	 * well as on demand.
+	 */
+	if (map->create_strategy == BPF_MAP_CREATE_STRATEGY_DISABLED) {
+		pr_warn("map '%s': can't be created, creation is disabled\n",
+			map->name);
+		return libbpf_err(-EINVAL);
+	}
+
+	return map_create_impl(map);
+}
+
+/*
+ * For each map-in-map M created at load that has static slots, make sure the
+ * maps its slots point to are created at load too: the slots are populated
+ * with the fds of the target maps right after all the maps are created, so a
+ * target can't be left to be created later.
+ * One pass is enough: the kernel does not nest map-in-maps, so a slot target has
+ * no slots of its own.
+ */
+static int bpf_object_adjust_map_in_map_create_strategy(struct bpf_object *obj)
+{
+	struct bpf_map *map, *targ_map;
+	size_t i, j;
+
+	for (i = 0; i < obj->nr_maps; i++) {
+		map = &obj->maps[i];
+
+		if (map->create_strategy != BPF_MAP_CREATE_STRATEGY_AUTO ||
+		    !map->init_slots_sz ||
+		    !bpf_map_type__is_map_in_map(map->def.type))
+			continue;
+
+		for (j = 0; j < map->init_slots_sz; j++) {
+			targ_map = map->init_slots[j];
+
+			if (targ_map &&
+			    targ_map->create_strategy == BPF_MAP_CREATE_STRATEGY_MANUAL)
+				targ_map->create_strategy = BPF_MAP_CREATE_STRATEGY_AUTO;
+		}
+	}
+
+	return 0;
+}
+
 static int
 bpf_object__create_maps(struct bpf_object *obj)
 {
@@ -6949,6 +7035,17 @@ static int create_func_ptr_map(struct bpf_object *obj, struct bpf_program *prog,
 	return err;
 }
 
+/*
+ * An AUTO program is loaded right after the maps are created, so the maps it
+ * references have to exist then, even if they are MANUAL.
+ */
+static void map_adjust_create_strategy(const struct bpf_program *prog, struct bpf_map *map)
+{
+	if (prog->load_strategy == BPF_PROG_LOAD_STRATEGY_AUTO &&
+	    map->create_strategy == BPF_MAP_CREATE_STRATEGY_MANUAL)
+		map->create_strategy = BPF_MAP_CREATE_STRATEGY_AUTO;
+}
+
 /* Relocate data references within program code:
  *  - map references;
  *  - global variable references;
@@ -6962,7 +7059,7 @@ bpf_object__relocate_data(struct bpf_object *obj, struct bpf_program *prog)
 	for (i = 0; i < prog->nr_reloc; i++) {
 		struct reloc_desc *relo = &prog->reloc_desc[i];
 		struct bpf_insn *insn = &prog->insns[relo->insn_idx];
-		const struct bpf_map *map;
+		struct bpf_map *map;
 		struct extern_desc *ext;
 
 		switch (relo->type) {
@@ -6972,9 +7069,10 @@ bpf_object__relocate_data(struct bpf_object *obj, struct bpf_program *prog)
 			    map->create_strategy == BPF_MAP_CREATE_STRATEGY_AUTO) {
 				insn[0].src_reg = BPF_PSEUDO_MAP_IDX;
 				insn[0].imm = relo->map_idx;
-			} else if (map->create_strategy == BPF_MAP_CREATE_STRATEGY_AUTO) {
+			} else if (map->create_strategy != BPF_MAP_CREATE_STRATEGY_DISABLED) {
 				insn[0].src_reg = BPF_PSEUDO_MAP_FD;
 				insn[0].imm = map->fd;
+				map_adjust_create_strategy(prog, map);
 			} else {
 				poison_map_ldimm64(prog, i, relo->insn_idx, insn,
 						   relo->map_idx, map);
@@ -7005,9 +7103,10 @@ bpf_object__relocate_data(struct bpf_object *obj, struct bpf_program *prog)
 				   map->create_strategy == BPF_MAP_CREATE_STRATEGY_AUTO) {
 				insn[0].src_reg = BPF_PSEUDO_MAP_IDX_VALUE;
 				insn[0].imm = relo->map_idx;
-			} else if (map->create_strategy == BPF_MAP_CREATE_STRATEGY_AUTO) {
+			} else if (map->create_strategy != BPF_MAP_CREATE_STRATEGY_DISABLED) {
 				insn[0].src_reg = BPF_PSEUDO_MAP_VALUE;
 				insn[0].imm = map->fd;
+				map_adjust_create_strategy(prog, map);
 			} else {
 				poison_map_ldimm64(prog, i, relo->insn_idx, insn,
 						   relo->map_idx, map);
@@ -10350,12 +10449,25 @@ static int bpf_object_check_gen_loader(struct bpf_object *obj)
 	 * which skips MANUAL ones.
 	 */
 	bpf_object__for_each_program(prog, obj) {
-		if (prog->load_strategy != BPF_PROG_LOAD_STRATEGY_MANUAL)
-			continue;
-		pr_warn("prog '%s': gen_loader does not support manually-loaded programs\n",
-			prog->name);
-		return -EOPNOTSUPP;
+		if (prog->load_strategy == BPF_PROG_LOAD_STRATEGY_MANUAL) {
+			pr_warn("prog '%s': gen_loader does not support manually-loaded programs\n",
+				prog->name);
+			return -EOPNOTSUPP;
+		}
 	}
+
+	/*
+	 * gen_loader only records the maps created by bpf_object__create_maps(),
+	 * which skips MANUAL ones.
+	 */
+	bpf_object__for_each_map(map, obj) {
+		if (map->create_strategy == BPF_MAP_CREATE_STRATEGY_MANUAL) {
+			pr_warn("map '%s': gen_loader does not support manually-created maps\n",
+				map->name);
+			return -EOPNOTSUPP;
+		}
+	}
+
 	return 0;
 }
 
@@ -10378,6 +10490,7 @@ static int bpf_object_prepare(struct bpf_object *obj, const char *target_btf_pat
 	err = err ? : bpf_object_adjust_struct_ops_autoload(obj);
 	err = err ? : bpf_object__relocate(obj, obj->btf_custom_path ? : target_btf_path);
 	err = err ? : bpf_object__sanitize_and_load_btf(obj);
+	err = err ? : bpf_object_adjust_map_in_map_create_strategy(obj);
 	err = err ? : bpf_object__create_maps(obj);
 	err = err ? : bpf_object_init_map_in_map_slots(obj);
 	err = err ? : bpf_object_prepare_progs(obj);
@@ -10580,20 +10693,10 @@ int bpf_program__unpin(struct bpf_program *prog, const char *path)
 	return 0;
 }
 
-int bpf_map__pin(struct bpf_map *map, const char *path)
+static int map_pin_impl(struct bpf_map *map, const char *path)
 {
 	int err;
 
-	if (map == NULL) {
-		pr_warn("invalid map pointer\n");
-		return libbpf_err(-EINVAL);
-	}
-
-	if (map->fd < 0) {
-		pr_warn("map '%s': can't pin BPF map without FD (was it created?)\n", map->name);
-		return libbpf_err(-EINVAL);
-	}
-
 	if (map->pin_path) {
 		if (path && strcmp(path, map->pin_path)) {
 			pr_warn("map '%s' already has pin path '%s' different from '%s'\n",
@@ -10644,6 +10747,27 @@ int bpf_map__pin(struct bpf_map *map, const char *path)
 	return libbpf_err(err);
 }
 
+int bpf_map__pin(struct bpf_map *map, const char *path)
+{
+	if (map == NULL) {
+		pr_warn("invalid map pointer\n");
+		return libbpf_err(-EINVAL);
+	}
+
+	if (map->fd < 0) {
+		pr_warn("map '%s': can't pin BPF map without FD (was it created?)\n", map->name);
+		return libbpf_err(-EINVAL);
+	}
+
+	/* Until the map is created its fd is a placeholder, not a BPF map */
+	if (!bpf_map__created(map)) {
+		pr_warn("map '%s': can't pin BPF map that is not created\n", map->name);
+		return libbpf_err(-EINVAL);
+	}
+
+	return map_pin_impl(map, path);
+}
+
 int bpf_map__unpin(struct bpf_map *map, const char *path)
 {
 	int err;
@@ -10735,7 +10859,7 @@ int bpf_object__pin_maps(struct bpf_object *obj, const char *path)
 		char *pin_path = NULL;
 		char buf[PATH_MAX];
 
-		if (map->create_strategy != BPF_MAP_CREATE_STRATEGY_AUTO)
+		if (map->create_strategy == BPF_MAP_CREATE_STRATEGY_DISABLED)
 			continue;
 
 		if (path) {
@@ -10748,6 +10872,13 @@ int bpf_object__pin_maps(struct bpf_object *obj, const char *path)
 			continue;
 		}
 
+		/* The caller asks for the map to be pinned, so it has to exist. */
+		if (!bpf_map__created(map)) {
+			err = bpf_map__create(map);
+			if (err)
+				goto err_unpin_maps;
+		}
+
 		err = bpf_map__pin(map, pin_path);
 		if (err)
 			goto err_unpin_maps;
@@ -11322,6 +11453,40 @@ __u32 bpf_program__line_info_cnt(const struct bpf_program *prog)
 	return prog->line_info_cnt;
 }
 
+/*
+ * The instructions of a program embed the fds of the maps it references, and
+ * the fd of a MANUAL map is a placeholder until the map is created. Create the
+ * maps the program references, as recorded by relocation, before it is loaded.
+ * The relocations of a MANUAL program are kept for that, and subprogram
+ * relocations are already part of the main program's.
+ */
+static int bpf_program_create_maps(struct bpf_program *prog)
+{
+	struct bpf_object *obj = prog->obj;
+	int i, err;
+
+	for (i = 0; i < prog->nr_reloc; i++) {
+		struct reloc_desc *relo = &prog->reloc_desc[i];
+		struct bpf_map *map;
+
+		if (relo->type != RELO_LD64 && relo->type != RELO_DATA)
+			continue;
+
+		map = &obj->maps[relo->map_idx];
+		if (map->create_strategy != BPF_MAP_CREATE_STRATEGY_MANUAL)
+			continue;
+
+		err = map_create_impl(map);
+		if (err) {
+			pr_warn("prog '%s': failed to create map '%s': %s\n",
+				prog->name, map->name, errstr(err));
+			return err;
+		}
+	}
+
+	return 0;
+}
+
 int bpf_program__clone(struct bpf_program *prog, const struct bpf_prog_load_opts *opts)
 {
 	LIBBPF_OPTS(bpf_prog_load_opts, attr);
@@ -11340,6 +11505,10 @@ int bpf_program__clone(struct bpf_program *prog, const struct bpf_prog_load_opts
 	if (obj->state < OBJ_PREPARED)
 		return libbpf_err(-EINVAL);
 
+	err = bpf_program_create_maps(prog);
+	if (err)
+		return libbpf_err(err);
+
 	/*
 	 * Caller-provided opts take priority; fall back to
 	 * prog/object defaults when the caller leaves them zero.
@@ -12231,6 +12400,9 @@ int bpf_map__set_type(struct bpf_map *map, enum bpf_map_type type)
 	/* The static slots point to maps or to programs, depending on the type. */
 	if (map->init_slots_sz)
 		return libbpf_err(-EINVAL);
+	if (map->create_strategy == BPF_MAP_CREATE_STRATEGY_MANUAL &&
+	    !map_can_be_manual(map, type))
+		return libbpf_err(-EINVAL);
 	map->def.type = type;
 	return 0;
 }
@@ -16686,6 +16858,10 @@ int bpf_program__load(struct bpf_program *prog)
 	if (prog->fd >= 0)
 		return libbpf_err(-EBUSY);
 
+	err = bpf_program_create_maps(prog);
+	if (err)
+		return libbpf_err(err);
+
 	err = bpf_object_load_prog(obj, prog, prog->insns, prog->insns_cnt,
 				   obj->license, obj->kern_version, &prog->fd);
 	if (err) {
diff --git a/tools/lib/bpf/libbpf.h b/tools/lib/bpf/libbpf.h
index 19cde9d7c60b..d6be96b232a8 100644
--- a/tools/lib/bpf/libbpf.h
+++ b/tools/lib/bpf/libbpf.h
@@ -319,6 +319,9 @@ LIBBPF_API void bpf_object__close(struct bpf_object *obj);
  * If `path` is NULL `bpf_map__pin` (which is being used on each map)
  * will use the pin_path attribute of each map. In this case, maps that
  * don't have a pin_path set will be ignored.
+ *
+ * A MANUAL map that is not created yet is created first, and a DISABLED map
+ * is skipped.
  */
 LIBBPF_API int bpf_object__pin_maps(struct bpf_object *obj, const char *path);
 
@@ -1183,13 +1186,21 @@ bpf_object__prev_map(const struct bpf_object *obj, const struct bpf_map *map);
  *   rejects any program accessing a disabled map.
  * - BPF_MAP_CREATE_STRATEGY_AUTO: the map is created when the bpf_object is
  *   prepared.
+ * - BPF_MAP_CREATE_STRATEGY_MANUAL: the map is created when a program that
+ *   references it is loaded manually, with **bpf_program__load()**, or on
+ *   demand with **bpf_map__create()**. If an AUTO program references it, or it
+ *   is a static slot target of an AUTO map-in-map, libbpf promotes it to AUTO
+ *   and creates it when the bpf_object is prepared.
+ *
+ * A map can't be MANUAL if it is an internal map (.data, .bss, .rodata,
+ * .kconfig), an arena map, a struct_ops map, or a map with static slots.
  *
- * Every map starts as AUTO, except for struct_ops maps declared in a "?"
- * section, which start as DISABLED.
+ * A failed creation of a map is final: libbpf never creates a map again.
  */
 enum bpf_map_create_strategy {
 	BPF_MAP_CREATE_STRATEGY_DISABLED = 0,
 	BPF_MAP_CREATE_STRATEGY_AUTO,
+	BPF_MAP_CREATE_STRATEGY_MANUAL,
 };
 
 /**
@@ -1199,7 +1210,8 @@ enum bpf_map_create_strategy {
  * @return 0 on success; -EBUSY if BPF object was already prepared or loaded,
  * or if the map already exists, including a map that reuses an existing one
  * (see bpf_map__reuse_fd()), so set the create strategy first; -EINVAL if the
- * strategy is not a valid one
+ * strategy is not a valid one, or if it is MANUAL and the map can't be MANUAL
+ * (see **enum bpf_map_create_strategy**)
  */
 LIBBPF_API int bpf_map__set_create_strategy(struct bpf_map *map,
 					    enum bpf_map_create_strategy strategy);
@@ -1210,7 +1222,8 @@ LIBBPF_API enum bpf_map_create_strategy bpf_map__create_strategy(const struct bp
  * BPF map during BPF object load phase.
  * @param map the BPF map instance
  * @param autocreate whether to create BPF map during BPF object load
- * @return 0 on success; -EBUSY if BPF object was already loaded
+ * @return 0 on success; -EBUSY if BPF object was already prepared or loaded,
+ * or if the map reuses an existing one.
  *
  * **bpf_map__set_autocreate(map, true)** is
  * **bpf_map__set_create_strategy(map, BPF_MAP_CREATE_STRATEGY_AUTO)** and
@@ -1229,7 +1242,8 @@ LIBBPF_API enum bpf_map_create_strategy bpf_map__create_strategy(const struct bp
  * BPF-side code that expects to use such missing BPF map is recognized by BPF
  * verifier as dead code, otherwise BPF verifier will reject such BPF program.
  *
- * **bpf_map__autocreate()** returns true for an AUTO map only.
+ * **bpf_map__autocreate()** returns true for an AUTO map only, so it is false
+ * for a MANUAL map.
  */
 LIBBPF_API int bpf_map__set_autocreate(struct bpf_map *map, bool autocreate);
 LIBBPF_API bool bpf_map__autocreate(const struct bpf_map *map);
@@ -1260,6 +1274,19 @@ LIBBPF_API bool bpf_map__autoattach(const struct bpf_map *map);
  */
 LIBBPF_API int bpf_map__fd(const struct bpf_map *map);
 LIBBPF_API int bpf_map__reuse_fd(struct bpf_map *map, int fd);
+/**
+ * @brief **bpf_map__create()** creates a single map.
+ * @param map the BPF map instance
+ * @return 0, on success or if the map is already created; negative error,
+ * otherwise
+ *
+ * The BPF object of the map must be prepared (see bpf_object__prepare()) or
+ * loaded, and the map must not be disabled (see
+ * bpf_map__set_create_strategy()); otherwise -EINVAL is returned. A failed
+ * creation is final: the map is left unusable and any further call for it
+ * returns -EBADF.
+ */
+LIBBPF_API int bpf_map__create(struct bpf_map *map);
 /**
  * @brief **bpf_map__created()** tells whether the passed BPF map exists.
  * @param map the BPF map instance
@@ -2204,6 +2231,10 @@ LIBBPF_API int libbpf_unregister_prog_handler(int handler_id);
  *
  * The returned FD is owned by the caller and must be closed with close().
  *
+ * MANUAL maps that @prog references and that are not created yet are created
+ * first. They belong to the BPF object, not to the returned FD, and stay
+ * created even if loading @prog fails.
+ *
  * @param prog BPF program from a prepared object
  * @param opts Optional load options; non-zero fields override defaults
  * @return program FD (>= 0) on success; negative error code on failure
@@ -2252,6 +2283,9 @@ LIBBPF_API enum bpf_prog_load_strategy bpf_program__load_strategy(const struct b
  * @brief **bpf_program__load()** loads a MANUAL BPF program. The enclosing
  * bpf_object must already be prepared.
  *
+ * MANUAL maps that @prog references and that are not created yet are created
+ * first. They stay created even if loading @prog fails.
+ *
  * @param prog BPF program to load; non MANUAL programs, already loaded
  * programs and subprograms are rejected.
  * @return 0 on success; negative error code otherwise
diff --git a/tools/lib/bpf/libbpf.map b/tools/lib/bpf/libbpf.map
index c33bf8b956ba..4e41711ae7dc 100644
--- a/tools/lib/bpf/libbpf.map
+++ b/tools/lib/bpf/libbpf.map
@@ -476,6 +476,7 @@ LIBBPF_1.8.0 {
 
 LIBBPF_1.9.0 {
 	global:
+		bpf_map__create;
 		bpf_map__create_strategy;
 		bpf_map__created;
 		bpf_map__set_create_strategy;
-- 
2.34.1

