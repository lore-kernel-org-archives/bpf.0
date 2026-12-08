Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.152.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796765205;
	b=uP9EVRJ4Fpfxm53D3SdQBT8Z8YBC9aFijNZDfECvwyRq6XXQuumbWo75vBiHg+7oQ83v
	 ccxsr2hZdLwutD7gFIHzx+EjbNl1neETPeZXW/ciWKzOlmXTDqKGdweDHq59y6ub77Tft
	 Jwb90OepTfFCPpgeQvVV0uGMojTdIWGJFjmKioJjPibspxz+WA+TBZ7dZbQZnzCrcD73j
	 2HK/zIm5yW1LNrfqTB3uACcicslVQTrx3mRsI4Xl3ebEyxyxSgmcZr2bL5tJfYYWsLFxx
	 c8X0k7vqUwfCZVJw4hiZd6OG0cNEQTf8ax//NQvgnMJwILJoaflGWsxV9TfrYcqTLNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796765205;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=KM6pv0gkZ5w2w3sn5JbNmpD7w3wtLnh9woF0nkunlso=;
	b=sxkdJ2DinJwCLJzEv7rhLSoqvDH3PE59a9Adnf+1OcSK7u7fauCeoBgDAUqI2UuLJS6t
	 62nT0qJQ4hZZcQzu458qNG2xAWKRgtCHVVW3u9/52YFMYfYC3WUOTXIKnpEeLr84k97AD
	 I9j+Vh7ysAiGgk6HM7o0UjHtjYWcMKi0POGQ22O5wGgRgaS4S/GNNXKOk6iOlX5xURZ3K
	 TfBfNDJ+IxiNsn87/x4bweIihWPdMf2TDNOoE3NowHSRC0Y7ZKConeq3os0tVV3e9e6ZZ
	 nQQW73x0TUiECMRdRk5z75HufhxdJwv5Ub3I/JW/Mu+1F7VcLEVytisqkUKIpcniDAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=crowdstrike.com;
	spf=pass smtp.mailfrom=crowdstrike.com;
	dkim=pass header.d=crowdstrike.com header.i=@crowdstrike.com header.a=rsa-sha256 header.s=default header.b="rc/X3fxY";
	arc=none smtp.remote-ip=148.163.152.16
Received: from mx0b-00206402.pphosted.com (mx0b-00206402.pphosted.com [148.163.152.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC66E606A68F
	for <bpf@vger.kernel.org>; Tue,  8 Dec 2026 21:26:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC66E606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=crowdstrike.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=crowdstrike.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=crowdstrike.com header.i=@crowdstrike.com header.a=rsa-sha256 header.s=default header.b=rc/X3fxY
Received: from pps.filterd (m0354653.ppops.net [127.0.0.1])
	by mx0b-00206402.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8HhKIi2108964;
	Tue, 8 Dec 2026 21:26:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=crowdstrike.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	default; bh=KM6pv0gkZ5w2w3sn5JbNmpD7w3wtLnh9woF0nkunlso=; b=rc/X
	3fxYVtqOZjgUm/mWiRyC/NdfKT+GftD5F0vIX4aEcFqbnmy3RsvLsVgy0zHJho80
	OTpIqacEiaK0P+ajfdll4EBz5GsU7geL+d4k0nS075xRJ0IuwW43ho3fqCcnhJox
	PukO4RIFYBqgwlN4R6OozdYeT9i2HuS+5RYeVUiTRXI8IHvFssNO+KBtga9zm41t
	H8wJTVTJk653AOi5O7NB4inl6+B/bZ1nQYl6RiVvugrCVQEek2IgkBX4ZJuP3QbT
	F2trGo3+bY+263Rnd98u+7pJtBkO4HsZve2jGK37YTDrkDr2Y4IcKQqHvaFx++OW
	Z0UM9wNAS30lsMrOyw==
Received: from mail.crowdstrike.com (dragosx.crowdstrike.com [208.42.231.60] (may be forged))
	by mx0b-00206402.pphosted.com (PPS) with ESMTPS id 4je8bcmp17-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 21:26:26 +0000 (GMT)
Received: from LL-DJCZ134.crowdstrike.sys (10.100.11.122) by
 04WPEXCH007.crowdstrike.sys (10.100.11.74) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.53; Tue, 8 Dec 2026 21:26:24 +0000
From: Andrey Grodzovsky <andrey.grodzovsky@crowdstrike.com>
To: <bpf@vger.kernel.org>
CC: <andrii@kernel.org>, <ast@kernel.org>, <slava.imameev@crowdstrike.com>,
        <martin.kelly@crowdstrike.com>, <linux-open-source@crowdstrike.com>,
        <jp.kobryn@crowdstrike.com>
Subject: [PATCH bpf-next 2/5] libbpf: BPF map create strategy enum
Date: Tue, 8 Dec 2026 16:26:18 -0500
Message-ID: <20261208212621.1900721-3-andrey.grodzovsky@crowdstrike.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA3OCBTYWx0ZWRfX9DZC3A7LrBPn
 RdK0nUa4w3CO4rniR9bUtn8aAqzZ8WvhXMQxrUpvHEegsVMB4hOsp+xEkN4wdH78Hec0ob9TmEQ
 J8w4zRUikUcvXm/saRa1TohjNK4mCsX7Inm1LlbU47XUvhhWc0NLqU7FXQQY4w01FICPdQGCCc2
 pNGMA2Xwzvl+LMBcbfl4cZc2MG6lxLxdWaKy8MkDm6jhVVsD4jd848NWvAbqAlEt+bB2WG3F29d
 RchN7Q3DNkpqNC2BmPA4/KkQqp+C35HGK9kqrHh7vcFFT/vz4OAtKjs1BV+nPSteIAIfVfPHmpN
 wV3Z0XmYwQ4o9C+xxjL96J77uA5paV1cbgAl1ECfkJ3EZWiOA7QNb+cnzgDZF5HBy1WDZg33tI6
 YUnIWl6YU6UVHbGyt+d3w1t244/0SOkG2oCx5tlJa/l1kfm4Cm1+bgwuXalmHjhJOmTShdClCjX
 FSWq2q9xVFH6vydN4Ag==
X-Authority-Analysis: v=2.4 cv=KKbPn1Fo c=1 sm=1 tr=0 ts=6b187602 cx=c_pps
 a=1d8vc5iZWYKGYgMGCdbIRA==:117 a=1d8vc5iZWYKGYgMGCdbIRA==:17
 a=EjBHVkixTFsA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=T2KQ53IYiC3MXPrxx8bB:22 a=GCXdLZfFv8EKBZhKOxZ5:22 a=pl6vuDidAAAA:8
 a=NZFjVeHfv1gZ85RvuqcA:9 a=0rGb-D_Y0j3VgcWN:21
X-Proofpoint-GUID: KQqgnSxyHsU5PLC-xnentNARBnZFy1ug
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA3OCBTYWx0ZWRfX62SPuHfX7ya4
 flFKU4tX8w1ATyuoszruZGXMh5dl5H6B84/1klnCNwypctztxP5Jz0j7TwD7UptL1ODvHZb1//l
 966729vlc0zbynWPG4fgPMMixw87w8a2kXdUNBPYMjqaCyu5Albh
X-Proofpoint-ORIG-GUID: KQqgnSxyHsU5PLC-xnentNARBnZFy1ug
X-Proofpoint-Virus-Version: vendor=nai engine=6900 definitions=11990
 signatures=596817
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 lowpriorityscore=0 impostorscore=0 adultscore=0
 bulkscore=0 phishscore=0 malwarescore=0 clxscore=1015 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080078

This is in preparation for the "libbpf: BPF maps manual creation"
commit, which lets libbpf create a map when a program that uses it is
loaded. Today the bpf_map structure tells whether libbpf creates a map
with a boolean autocreate field. The field is replaced with an enum, so
that new strategies can be added by extending its value range, as
bpf_program does with its load strategy.

Add bpf_map__set_create_strategy() and bpf_map__create_strategy().
bpf_map__set_autocreate() and bpf_map__autocreate() keep their meaning
and are now wrappers, in the same way as bpf_program__set_autoload().

Move the creation of a single map out of bpf_object__create_maps() into
map_create_impl(), and track the creation of a map with a 'created'
flag.

Add bpf_map__created(). It replaces map_is_created(), which looked at
the state of the whole object; while now 'map is created' is told by
its own 'created' flag.

Co-developed-by: Slava Imameev <slava.imameev@crowdstrike.com>
Signed-off-by: Slava Imameev <slava.imameev@crowdstrike.com>
Signed-off-by: Andrey Grodzovsky <andrey.grodzovsky@crowdstrike.com>
---
 tools/lib/bpf/libbpf.c   | 306 ++++++++++++++++++++++++---------------
 tools/lib/bpf/libbpf.h   |  46 +++++-
 tools/lib/bpf/libbpf.map |   3 +
 3 files changed, 235 insertions(+), 120 deletions(-)

diff --git a/tools/lib/bpf/libbpf.c b/tools/lib/bpf/libbpf.c
index 70f74d0b6459..ea0765801cbb 100644
--- a/tools/lib/bpf/libbpf.c
+++ b/tools/lib/bpf/libbpf.c
@@ -616,7 +616,8 @@ struct bpf_map {
 	char *pin_path;
 	bool pinned;
 	bool reused;
-	bool autocreate;
+	bool created;
+	enum bpf_map_create_strategy create_strategy;
 	bool autoattach;
 	__u64 map_extra;
 	struct bpf_program *excl_prog;
@@ -1206,8 +1207,8 @@ static bool is_valid_st_ops_program(struct bpf_object *obj,
 }
 
 /* For each struct_ops program P, referenced from some struct_ops map M,
- * enable P.autoload if there are Ms for which M.autocreate is true,
- * disable P.autoload if for all Ms M.autocreate is false.
+ * enable P.autoload if there are Ms for which M is created at load (AUTO),
+ * disable P.autoload if for all Ms M is not created at load.
  * Don't change P.autoload for programs that are not referenced from any maps.
  */
 static int bpf_object_adjust_struct_ops_autoload(struct bpf_object *obj)
@@ -1247,7 +1248,7 @@ static int bpf_object_adjust_struct_ops_autoload(struct bpf_object *obj)
 					continue;
 
 				use_cnt++;
-				if (map->autocreate)
+				if (map->create_strategy == BPF_MAP_CREATE_STRATEGY_AUTO)
 					should_load = true;
 			}
 		}
@@ -1533,7 +1534,7 @@ static int bpf_object__init_kern_struct_ops_maps(struct bpf_object *obj)
 		if (!bpf_map__is_struct_ops(map))
 			continue;
 
-		if (!map->autocreate)
+		if (map->create_strategy != BPF_MAP_CREATE_STRATEGY_AUTO)
 			continue;
 
 		if (obj->gen_loader)
@@ -1616,7 +1617,7 @@ static int init_struct_ops_maps(struct bpf_object *obj, const char *sec_name,
 		map->btf_value_type_id = type_id;
 
 		if (optional)
-			map->autocreate = false;
+			map->create_strategy = BPF_MAP_CREATE_STRATEGY_DISABLED;
 
 		map->def.type = BPF_MAP_TYPE_STRUCT_OPS;
 		map->def.key_size = sizeof(int);
@@ -1980,7 +1981,7 @@ static struct bpf_map *bpf_object__add_map(struct bpf_object *obj)
 	if (map->fd < 0)
 		return ERR_PTR(map->fd);
 	map->inner_map_fd = -1;
-	map->autocreate = true;
+	map->create_strategy = BPF_MAP_CREATE_STRATEGY_AUTO;
 
 	return map;
 }
@@ -5210,22 +5211,41 @@ static int bpf_get_map_info_from_fdinfo(int fd, struct bpf_map_info *info)
 	return 0;
 }
 
-static bool map_is_created(const struct bpf_map *map)
+bool bpf_map__created(const struct bpf_map *map)
 {
-	return map->obj->state >= OBJ_PREPARED || map->reused;
+	return map->created || map->reused;
 }
 
 bool bpf_map__autocreate(const struct bpf_map *map)
 {
-	return map->autocreate;
+	return map->create_strategy == BPF_MAP_CREATE_STRATEGY_AUTO;
 }
 
 int bpf_map__set_autocreate(struct bpf_map *map, bool autocreate)
 {
-	if (map_is_created(map))
+	return bpf_map__set_create_strategy(map, autocreate ? BPF_MAP_CREATE_STRATEGY_AUTO :
+							      BPF_MAP_CREATE_STRATEGY_DISABLED);
+}
+
+enum bpf_map_create_strategy bpf_map__create_strategy(const struct bpf_map *map)
+{
+	return map->create_strategy;
+}
+
+int bpf_map__set_create_strategy(struct bpf_map *map, enum bpf_map_create_strategy strategy)
+{
+	if (map->obj->state >= OBJ_PREPARED || bpf_map__created(map))
 		return libbpf_err(-EBUSY);
 
-	map->autocreate = autocreate;
+	switch (strategy) {
+	case BPF_MAP_CREATE_STRATEGY_DISABLED:
+	case BPF_MAP_CREATE_STRATEGY_AUTO:
+		break;
+	default:
+		return libbpf_err(-EINVAL);
+	}
+
+	map->create_strategy = strategy;
 	return 0;
 }
 
@@ -5316,7 +5336,7 @@ struct bpf_map *bpf_map__inner_map(struct bpf_map *map)
 
 int bpf_map__set_max_entries(struct bpf_map *map, __u32 max_entries)
 {
-	if (map_is_created(map))
+	if (bpf_map__created(map))
 		return libbpf_err(-EBUSY);
 
 	map->def.max_entries = max_entries;
@@ -5858,13 +5878,119 @@ static int map_set_def_max_entries(struct bpf_map *map)
 	return 0;
 }
 
+static int
+map_create_impl(struct bpf_map *map)
+{
+	struct bpf_object *obj = map->obj;
+	int err;
+	bool retried;
+
+	if (map->created)
+		return 0;
+
+	/*
+	 * A failed creation closes the map's fd (see err_out below), after
+	 * which the map cannot be created anymore.
+	 */
+	if (map->fd < 0)
+		return libbpf_err(-EBADF);
+
+	err = map_set_def_max_entries(map);
+	if (err)
+		goto err_out;
+
+	retried = false;
+retry:
+	if (map->pin_path) {
+		err = bpf_object__reuse_map(map);
+		if (err) {
+			pr_warn("map '%s': error reusing pinned map\n",
+				map->name);
+			goto err_out;
+		}
+		if (retried && map->fd < 0) {
+			pr_warn("map '%s': cannot find pinned map\n",
+				map->name);
+			err = -ENOENT;
+			goto err_out;
+		}
+	}
+
+	if (map->reused && obj->gen_loader) {
+		pr_warn("map '%s': gen_loader does not support reused maps\n", map->name);
+		err = -EOPNOTSUPP;
+		goto err_out;
+	}
+
+	if (map->reused) {
+		pr_debug("map '%s': skipping creation (preset fd=%d)\n",
+			 map->name, map->fd);
+	} else {
+		err = bpf_object__create_map(obj, map, false);
+		if (err)
+			goto err_out;
+
+		pr_debug("map '%s': created successfully, fd=%d\n",
+			 map->name, map->fd);
+
+		if (bpf_map__is_internal(map)) {
+			err = bpf_object__populate_internal_map(obj, map);
+			if (err < 0)
+				goto err_out;
+		} else if (map->def.type == BPF_MAP_TYPE_ARENA && !obj->gen_loader) {
+			map->mmaped = mmap((void *)(long)map->map_extra,
+					   bpf_map_mmap_sz(map), PROT_READ | PROT_WRITE,
+					   map->map_extra ? MAP_SHARED | MAP_FIXED : MAP_SHARED,
+					   map->fd, 0);
+			if (map->mmaped == MAP_FAILED) {
+				err = -errno;
+				map->mmaped = NULL;
+				pr_warn("map '%s': failed to mmap arena: %s\n",
+					map->name, errstr(err));
+				goto err_out;
+			}
+			if (obj->arena_data) {
+				memcpy(map->mmaped + obj->arena_data_off, obj->arena_data,
+				       obj->arena_data_sz);
+				zfree(&obj->arena_data);
+				relocate_arena_ptrs(obj, map);
+			}
+		}
+		if (map->init_slots_sz && map->def.type != BPF_MAP_TYPE_PROG_ARRAY) {
+			err = init_map_in_map_slots(obj, map);
+			if (err < 0)
+				goto err_out;
+		}
+	}
+
+	if (map->pin_path && !map->pinned) {
+		err = bpf_map__pin(map, NULL);
+		if (err) {
+			if (!retried && err == -EEXIST) {
+				retried = true;
+				goto retry;
+			}
+			pr_warn("map '%s': failed to auto-pin at '%s': %s\n",
+				map->name, map->pin_path, errstr(err));
+			goto err_out;
+		}
+	}
+
+	map->created = true;
+
+	return 0;
+
+err_out:
+	zclose(map->fd);
+	return libbpf_err(err);
+}
+
 static int
 bpf_object__create_maps(struct bpf_object *obj)
 {
 	struct bpf_map *map;
 	unsigned int i, j;
 	int err;
-	bool retried;
 
 	for (i = 0; i < obj->nr_maps; i++) {
 		map = &obj->maps[i];
@@ -5890,94 +6016,17 @@ bpf_object__create_maps(struct bpf_object *obj)
 
 			feat_id = is_percpu ? FEAT_PERCPU_DATA : FEAT_GLOBAL_DATA;
 			if (!kernel_supports(obj, feat_id))
-				map->autocreate = false;
+				map->create_strategy = BPF_MAP_CREATE_STRATEGY_DISABLED;
 		}
 
-		if (!map->autocreate) {
+		if (map->create_strategy != BPF_MAP_CREATE_STRATEGY_AUTO) {
 			pr_debug("map '%s': skipped auto-creating...\n", map->name);
 			continue;
 		}
 
-		err = map_set_def_max_entries(map);
+		err = map_create_impl(map);
 		if (err)
 			goto err_out;
-
-		retried = false;
-retry:
-		if (map->pin_path) {
-			err = bpf_object__reuse_map(map);
-			if (err) {
-				pr_warn("map '%s': error reusing pinned map\n",
-					map->name);
-				goto err_out;
-			}
-			if (retried && map->fd < 0) {
-				pr_warn("map '%s': cannot find pinned map\n",
-					map->name);
-				err = -ENOENT;
-				goto err_out;
-			}
-		}
-
-		if (map->reused && obj->gen_loader) {
-			pr_warn("map '%s': gen_loader does not support reused maps\n", map->name);
-			err = -EOPNOTSUPP;
-			goto err_out;
-		}
-
-		if (map->reused) {
-			pr_debug("map '%s': skipping creation (preset fd=%d)\n",
-				 map->name, map->fd);
-		} else {
-			err = bpf_object__create_map(obj, map, false);
-			if (err)
-				goto err_out;
-
-			pr_debug("map '%s': created successfully, fd=%d\n",
-				 map->name, map->fd);
-
-			if (bpf_map__is_internal(map)) {
-				err = bpf_object__populate_internal_map(obj, map);
-				if (err < 0)
-					goto err_out;
-			} else if (map->def.type == BPF_MAP_TYPE_ARENA && !obj->gen_loader) {
-				map->mmaped = mmap((void *)(long)map->map_extra,
-						   bpf_map_mmap_sz(map), PROT_READ | PROT_WRITE,
-						   map->map_extra ? MAP_SHARED | MAP_FIXED : MAP_SHARED,
-						   map->fd, 0);
-				if (map->mmaped == MAP_FAILED) {
-					err = -errno;
-					map->mmaped = NULL;
-					pr_warn("map '%s': failed to mmap arena: %s\n",
-						map->name, errstr(err));
-					return err;
-				}
-				if (obj->arena_data) {
-					memcpy(map->mmaped + obj->arena_data_off, obj->arena_data,
-						obj->arena_data_sz);
-					zfree(&obj->arena_data);
-					relocate_arena_ptrs(obj, map);
-				}
-			}
-			if (map->init_slots_sz && map->def.type != BPF_MAP_TYPE_PROG_ARRAY) {
-				err = init_map_in_map_slots(obj, map);
-				if (err < 0)
-					goto err_out;
-			}
-		}
-
-		if (map->pin_path && !map->pinned) {
-			err = bpf_map__pin(map, NULL);
-			if (err) {
-				if (!retried && err == -EEXIST) {
-					retried = true;
-					goto retry;
-				}
-				pr_warn("map '%s': failed to auto-pin at '%s': %s\n",
-					map->name, map->pin_path, errstr(err));
-				goto err_out;
-			}
-		}
 	}
 
 	return 0;
@@ -5985,8 +6034,10 @@ bpf_object__create_maps(struct bpf_object *obj)
 err_out:
 	pr_warn("map '%s': failed to create: %s\n", map->name, errstr(err));
 	pr_perm_msg(err);
-	for (j = 0; j < i; j++)
+	for (j = 0; j < i; j++) {
 		zclose(obj->maps[j].fd);
+		obj->maps[j].created = false;
+	}
 	return err;
 }
 
@@ -6892,10 +6943,11 @@ bpf_object__relocate_data(struct bpf_object *obj, struct bpf_program *prog)
 		switch (relo->type) {
 		case RELO_LD64:
 			map = &obj->maps[relo->map_idx];
-			if (obj->gen_loader && map->autocreate) {
+			if (obj->gen_loader &&
+			    map->create_strategy == BPF_MAP_CREATE_STRATEGY_AUTO) {
 				insn[0].src_reg = BPF_PSEUDO_MAP_IDX;
 				insn[0].imm = relo->map_idx;
-			} else if (map->autocreate) {
+			} else if (map->create_strategy == BPF_MAP_CREATE_STRATEGY_AUTO) {
 				insn[0].src_reg = BPF_PSEUDO_MAP_FD;
 				insn[0].imm = map->fd;
 			} else {
@@ -6910,7 +6962,8 @@ bpf_object__relocate_data(struct bpf_object *obj, struct bpf_program *prog)
 			if (relo->map_idx == obj->arena_map_idx)
 				insn[1].imm += obj->arena_data_off;
 
-			if (map->autocreate && map->func_ptr_cnt && prog->has_callx) {
+			if (map->create_strategy == BPF_MAP_CREATE_STRATEGY_AUTO &&
+			    map->func_ptr_cnt && prog->has_callx) {
 				int map_fd;
 
 				/* the program gets its own map with pointers to its functions */
@@ -6923,10 +6976,11 @@ bpf_object__relocate_data(struct bpf_object *obj, struct bpf_program *prog)
 				insn[0].src_reg = obj->gen_loader ? BPF_PSEUDO_MAP_IDX_VALUE :
 								    BPF_PSEUDO_MAP_VALUE;
 				insn[0].imm = map_fd;
-			} else if (obj->gen_loader && map->autocreate) {
+			} else if (obj->gen_loader &&
+				   map->create_strategy == BPF_MAP_CREATE_STRATEGY_AUTO) {
 				insn[0].src_reg = BPF_PSEUDO_MAP_IDX_VALUE;
 				insn[0].imm = relo->map_idx;
-			} else if (map->autocreate) {
+			} else if (map->create_strategy == BPF_MAP_CREATE_STRATEGY_AUTO) {
 				insn[0].src_reg = BPF_PSEUDO_MAP_VALUE;
 				insn[0].imm = map->fd;
 			} else {
@@ -8678,8 +8732,8 @@ static int bpf_object__bind_arena(struct bpf_object *obj, struct bpf_program *pr
 	 * for an offloaded program, which the kernel does not let near an
 	 * arena.
 	 */
-	if (!map->autocreate || map->fd < 0 || (map->excl_prog && map->excl_prog != prog) ||
-	    load_attr->prog_ifindex)
+	if (map->create_strategy != BPF_MAP_CREATE_STRATEGY_AUTO || map->fd < 0 ||
+	    (map->excl_prog && map->excl_prog != prog) || load_attr->prog_ifindex)
 		return 0;
 	/*
 	 * An arena exclusive to the program itself needs a kernel that checks
@@ -9171,7 +9225,8 @@ static struct bpf_map *find_prog_st_ops_map(struct bpf_object *obj, struct bpf_p
 	int i, vlen;
 
 	bpf_object__for_each_map(map, obj) {
-		if (!bpf_map__is_struct_ops(map) || !map->autocreate)
+		if (!bpf_map__is_struct_ops(map) ||
+		    map->create_strategy != BPF_MAP_CREATE_STRATEGY_AUTO)
 			continue;
 		vlen = btf_vlen(btf__type_by_id(obj->btf, map->st_ops->type_id));
 		for (i = 0; i < vlen; i++) {
@@ -9706,6 +9761,7 @@ static int bpf_object_unload(struct bpf_object *obj)
 
 	for (i = 0; i < obj->nr_maps; i++) {
 		zclose(obj->maps[i].fd);
+		obj->maps[i].created = false;
 		if (obj->maps[i].st_ops)
 			zfree(&obj->maps[i].st_ops->kern_vdata);
 	}
@@ -10175,7 +10231,7 @@ static int bpf_object_prepare_struct_ops(struct bpf_object *obj)
 		if (!bpf_map__is_struct_ops(map))
 			continue;
 
-		if (!map->autocreate)
+		if (map->create_strategy != BPF_MAP_CREATE_STRATEGY_AUTO)
 			continue;
 
 		if (obj->gen_loader)
@@ -10255,7 +10311,8 @@ static int bpf_object_check_gen_loader(struct bpf_object *obj)
 
 	/* nobody maps an arena before the programs are loaded */
 	bpf_object__for_each_map(map, obj) {
-		if (map->def.type != BPF_MAP_TYPE_ARENA || !map->autocreate ||
+		if (map->def.type != BPF_MAP_TYPE_ARENA ||
+		    map->create_strategy != BPF_MAP_CREATE_STRATEGY_AUTO ||
 		    (map->map_extra && !obj->arena_data))
 			continue;
 		pr_warn("map '%s': gen_loader needs an arena with map_extra and no variables\n",
@@ -10339,7 +10396,8 @@ static int bpf_object_load(struct bpf_object *obj, int extra_log_level, const ch
 		 * Nor is it known which programs struct_ops maps turn on.
 		 */
 		for (i = 0; i < obj->nr_maps; i++)
-			if (obj->maps[i].autocreate && obj->maps[i].func_ptr_cnt)
+			if (obj->maps[i].create_strategy == BPF_MAP_CREATE_STRATEGY_AUTO &&
+			    obj->maps[i].func_ptr_cnt)
 				nr_func_ptr_maps++;
 		for (i = 0; i < obj->nr_programs; i++)
 			if (prog_is_subprog(obj, &obj->programs[i]) &&
@@ -10651,7 +10709,7 @@ int bpf_object__pin_maps(struct bpf_object *obj, const char *path)
 		char *pin_path = NULL;
 		char buf[PATH_MAX];
 
-		if (!map->autocreate)
+		if (map->create_strategy != BPF_MAP_CREATE_STRATEGY_AUTO)
 			continue;
 
 		if (path) {
@@ -12099,7 +12157,7 @@ int bpf_map__fd(const struct bpf_map *map)
 {
 	if (!map)
 		return libbpf_err(-EINVAL);
-	if (!map_is_created(map))
+	if (!bpf_map__created(map))
 		return -1;
 	return map->fd;
 }
@@ -12142,7 +12200,7 @@ enum bpf_map_type bpf_map__type(const struct bpf_map *map)
 
 int bpf_map__set_type(struct bpf_map *map, enum bpf_map_type type)
 {
-	if (map_is_created(map))
+	if (bpf_map__created(map))
 		return libbpf_err(-EBUSY);
 	/* The static slots point to maps or to programs, depending on the type. */
 	if (map->init_slots_sz)
@@ -12158,7 +12216,7 @@ __u32 bpf_map__map_flags(const struct bpf_map *map)
 
 int bpf_map__set_map_flags(struct bpf_map *map, __u32 flags)
 {
-	if (map_is_created(map))
+	if (bpf_map__created(map))
 		return libbpf_err(-EBUSY);
 	map->def.map_flags = flags;
 	return 0;
@@ -12171,7 +12229,7 @@ __u64 bpf_map__map_extra(const struct bpf_map *map)
 
 int bpf_map__set_map_extra(struct bpf_map *map, __u64 map_extra)
 {
-	if (map_is_created(map))
+	if (bpf_map__created(map))
 		return libbpf_err(-EBUSY);
 	map->map_extra = map_extra;
 	return 0;
@@ -12184,7 +12242,7 @@ __u32 bpf_map__numa_node(const struct bpf_map *map)
 
 int bpf_map__set_numa_node(struct bpf_map *map, __u32 numa_node)
 {
-	if (map_is_created(map))
+	if (bpf_map__created(map))
 		return libbpf_err(-EBUSY);
 	map->numa_node = numa_node;
 	return 0;
@@ -12197,7 +12255,7 @@ __u32 bpf_map__key_size(const struct bpf_map *map)
 
 int bpf_map__set_key_size(struct bpf_map *map, __u32 size)
 {
-	if (map_is_created(map))
+	if (bpf_map__created(map))
 		return libbpf_err(-EBUSY);
 	map->def.key_size = size;
 	return 0;
@@ -12281,7 +12339,12 @@ static int map_btf_datasec_resize(struct bpf_map *map, __u32 size)
 
 int bpf_map__set_value_size(struct bpf_map *map, __u32 size)
 {
-	if (map_is_created(map))
+	/*
+	 * The value layout is fixed once the object is prepared: prepare loads
+	 * the BTF that describes it into the kernel, and the skeleton holds
+	 * map->mmaped. This holds for a map that is created later too.
+	 */
+	if (map->obj->state >= OBJ_PREPARED || bpf_map__created(map))
 		return libbpf_err(-EBUSY);
 
 	if (map->mmaped) {
@@ -12328,7 +12391,12 @@ int bpf_map__set_initial_value(struct bpf_map *map,
 {
 	size_t actual_sz;
 
-	if (map_is_created(map))
+	/*
+	 * Initial values are fixed once the object is prepared, which is when
+	 * libbpf writes them into the maps. This holds for a map that is created
+	 * later too.
+	 */
+	if (map->obj->state >= OBJ_PREPARED || bpf_map__created(map))
 		return libbpf_err(-EBUSY);
 
 	if (!map->mmaped || map->libbpf_type == LIBBPF_MAP_KCONFIG)
@@ -12376,7 +12444,7 @@ __u32 bpf_map__ifindex(const struct bpf_map *map)
 
 int bpf_map__set_ifindex(struct bpf_map *map, __u32 ifindex)
 {
-	if (map_is_created(map))
+	if (bpf_map__created(map))
 		return libbpf_err(-EBUSY);
 	map->map_ifindex = ifindex;
 	return 0;
@@ -12402,7 +12470,7 @@ int bpf_map__set_inner_map_fd(struct bpf_map *map, int fd)
 
 int bpf_map__set_exclusive_program(struct bpf_map *map, struct bpf_program *prog)
 {
-	if (map_is_created(map)) {
+	if (bpf_map__created(map)) {
 		pr_warn("exclusive programs must be set before map creation\n");
 		return libbpf_err(-EINVAL);
 	}
@@ -12502,7 +12570,7 @@ bpf_object__find_map_fd_by_name(const struct bpf_object *obj, const char *name)
 static int validate_map_op(const struct bpf_map *map, size_t key_sz,
 			   size_t value_sz, bool check_value_sz, __u64 flags)
 {
-	if (!map_is_created(map)) /* map is not yet created */
+	if (!bpf_map__created(map)) /* map is not yet created */
 		return -ENOENT;
 
 	if (map->def.key_size != key_sz) {
@@ -16471,7 +16539,7 @@ int bpf_object__attach_skeleton(struct bpf_object_skeleton *s)
 		struct bpf_map *map = *map_skel->map;
 		struct bpf_link **link;
 
-		if (!map->autocreate || !map->autoattach)
+		if (map->create_strategy != BPF_MAP_CREATE_STRATEGY_AUTO || !map->autoattach)
 			continue;
 
 		/* only struct_ops maps can be attached */
diff --git a/tools/lib/bpf/libbpf.h b/tools/lib/bpf/libbpf.h
index 56300be81016..19cde9d7c60b 100644
--- a/tools/lib/bpf/libbpf.h
+++ b/tools/lib/bpf/libbpf.h
@@ -1176,6 +1176,35 @@ bpf_object__next_map(const struct bpf_object *obj, const struct bpf_map *map);
 LIBBPF_API struct bpf_map *
 bpf_object__prev_map(const struct bpf_object *obj, const struct bpf_map *map);
 
+/**
+ * The map create strategy:
+ *
+ * - BPF_MAP_CREATE_STRATEGY_DISABLED: the map is never created. The verifier
+ *   rejects any program accessing a disabled map.
+ * - BPF_MAP_CREATE_STRATEGY_AUTO: the map is created when the bpf_object is
+ *   prepared.
+ *
+ * Every map starts as AUTO, except for struct_ops maps declared in a "?"
+ * section, which start as DISABLED.
+ */
+enum bpf_map_create_strategy {
+	BPF_MAP_CREATE_STRATEGY_DISABLED = 0,
+	BPF_MAP_CREATE_STRATEGY_AUTO,
+};
+
+/**
+ * @brief **bpf_map__set_create_strategy()** sets when libbpf creates the map.
+ * @param map the BPF map instance
+ * @param strategy the new create strategy
+ * @return 0 on success; -EBUSY if BPF object was already prepared or loaded,
+ * or if the map already exists, including a map that reuses an existing one
+ * (see bpf_map__reuse_fd()), so set the create strategy first; -EINVAL if the
+ * strategy is not a valid one
+ */
+LIBBPF_API int bpf_map__set_create_strategy(struct bpf_map *map,
+					    enum bpf_map_create_strategy strategy);
+LIBBPF_API enum bpf_map_create_strategy bpf_map__create_strategy(const struct bpf_map *map);
+
 /**
  * @brief **bpf_map__set_autocreate()** sets whether libbpf has to auto-create
  * BPF map during BPF object load phase.
@@ -1183,6 +1212,11 @@ bpf_object__prev_map(const struct bpf_object *obj, const struct bpf_map *map);
  * @param autocreate whether to create BPF map during BPF object load
  * @return 0 on success; -EBUSY if BPF object was already loaded
  *
+ * **bpf_map__set_autocreate(map, true)** is
+ * **bpf_map__set_create_strategy(map, BPF_MAP_CREATE_STRATEGY_AUTO)** and
+ * **bpf_map__set_autocreate(map, false)** is
+ * **bpf_map__set_create_strategy(map, BPF_MAP_CREATE_STRATEGY_DISABLED)**.
+ *
  * **bpf_map__set_autocreate()** allows to opt-out from libbpf auto-creating
  * BPF map. By default, libbpf will attempt to create every single BPF map
  * defined in BPF object file using BPF_MAP_CREATE command of bpf() syscall
@@ -1194,6 +1228,8 @@ bpf_object__prev_map(const struct bpf_object *obj, const struct bpf_map *map);
  * a map in the first place. User is still responsible to make sure that their
  * BPF-side code that expects to use such missing BPF map is recognized by BPF
  * verifier as dead code, otherwise BPF verifier will reject such BPF program.
+ *
+ * **bpf_map__autocreate()** returns true for an AUTO map only.
  */
 LIBBPF_API int bpf_map__set_autocreate(struct bpf_map *map, bool autocreate);
 LIBBPF_API bool bpf_map__autocreate(const struct bpf_map *map);
@@ -1219,10 +1255,18 @@ LIBBPF_API bool bpf_map__autoattach(const struct bpf_map *map);
  * @brief **bpf_map__fd()** gets the file descriptor of the passed
  * BPF map
  * @param map the BPF map instance
- * @return the file descriptor; or -EINVAL in case of an error
+ * @return the file descriptor; -1 if the map is not created (see
+ * **bpf_map__created()**); or -EINVAL in case of an error
  */
 LIBBPF_API int bpf_map__fd(const struct bpf_map *map);
 LIBBPF_API int bpf_map__reuse_fd(struct bpf_map *map, int fd);
+/**
+ * @brief **bpf_map__created()** tells whether the passed BPF map exists.
+ * @param map the BPF map instance
+ * @return true, if the map is created by libbpf or reuses an existing map
+ * (see bpf_map__reuse_fd()); false, otherwise
+ */
+LIBBPF_API bool bpf_map__created(const struct bpf_map *map);
 /* get map name */
 LIBBPF_API const char *bpf_map__name(const struct bpf_map *map);
 /* get/set map type */
diff --git a/tools/lib/bpf/libbpf.map b/tools/lib/bpf/libbpf.map
index a45666f546fa..c33bf8b956ba 100644
--- a/tools/lib/bpf/libbpf.map
+++ b/tools/lib/bpf/libbpf.map
@@ -476,6 +476,9 @@ LIBBPF_1.8.0 {
 
 LIBBPF_1.9.0 {
 	global:
+		bpf_map__create_strategy;
+		bpf_map__created;
+		bpf_map__set_create_strategy;
 		bpf_program__load;
 		bpf_program__load_strategy;
 		bpf_program__set_load_strategy;
-- 
2.34.1

