Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.111
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797460598;
	b=P8tVMf0nAqHC19vys8hfrGBJrOh1fyKVK69fZJIUeD7dL+Jd1538c41VMcsj+75eSAU8
	 g5+NdAlndZbvni9adcFfWMZjoGB4CMJGTNTSOviW5rlVIlFwKj7Kwax6cpbctZAc31eht
	 auQ5drFiS6KhfyaRVbq4C4MCpBwE2y0dELQqjvFbCYal2+hMlUIQnFMVl7ANLk4GICiWl
	 8787g2SGoVLJtLajsomEq8y/Mdraay76cbNdEgn6mu1mADY+k+0yYp4kqw2/Ic6YJzWXK
	 0wWwQjI1I+SVy3FzR+YJHDhX4vEZr/iC39zBWpiscZgLe8t8z5xu7uqDc/S63tlQHZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797460598;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8CSVfB8Mgkyu8/Kd5ns38QYOsyiC3d8mXjPHgdrPUjw=;
	b=qokZ4n9DpfyXMZbd4LDDIACHmPKkA0LAPvhrBMjqBk7IIyqfuSxyEfyp3vEAp4vv5ODS
	 vW4YOehadKbSskDM20XsFLX3l+0lCRSbXKg6Cm75p+c0W2XURP6LGf+DJ8W6u+qaqCoOS
	 z6MjiRYLC7OvWB62WVAX1TkuUCb2b9SvtQi3UCVjl0AGagTj96KhWZp8SWAAAhmCZurp9
	 PSMC+2uCLjTw4U3pmKKChjbtJVFogXthH3vR5Wyha3dvnRCyAjU1aPmNeJAAf5g8WSYc7
	 K4cdjPUEUIubdm5s3gm1t4ALYKoNKRKu1erosE0Kmedkd8dVr6w0ui5jhVjmCyYQeEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=BSX9eFqO;
	arc=none smtp.remote-ip=95.215.58.111
Received: from mta1.migadu.com (out-111.mta1.migadu.com [95.215.58.111])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DFE3606A31D
	for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 22:36:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DFE3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=BSX9eFqO
X-Envelope-To: bpf@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=MHCbTs/tsxVzN9iqMbskjGDNQKeaG+fM0ZIeJ4Vhxc0=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797460596; v=1; x=1798065396;
 b=BSX9eFqOFWBrOgzjJCglk3rIRBxK1mmBXjM3qZeVzSemB0IfovGlFrWtqwrclwAo3gYtnRz9
 E5MsIVA1iadkXTgIF+Uu9KozFS9lucR7We7072V7tE7NbdIQa/IQ+YD+ard1uieTkrj5Uy9THFd
 7JNY+yiQMvnHyoMcQq90F754=
X-Envelope-To: bpf@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id a0ae52c6a3411c53;
	Wed, 16 Dec 2026 22:36:36 +0000
X-Mizu-Trace-ID: a0ae52c6a3411c53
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
Subject: [PATCH bpf-next v2 1/3] libbpf: Set map-in-map slots after all maps are created
Date: Wed, 16 Dec 2026 14:36:21 -0800
Message-ID: <20261216223623.1795514-2-vineet.gupta@linux.dev>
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

bpf_object__create_maps() sets the slots of an outer map right after
creating it. If the inner map comes later in .maps, it does not exist
yet. Its fd is still the placeholder from open time, and the kernel
rejects it:

  libbpf: map 'map_of_maps': failed to initialize slot [0] to map 'inner_map' fd=51: -EINVAL

Clang puts an inner map ahead of the outer map that refers to it. GCC
does not: in linked_list.bpf.o it puts map_of_maps first. The BPF static
linker gives the same order when the outer map is in an earlier object
than its inner map.

Go over the maps twice, and create the outer maps with static slots in
the second round, once their inner maps exist. An outer map still gets
its slots before it is pinned, so a loader that reuses the pinned map
does not see it empty. An inner map cannot have static slots of its own,
as the kernel allows only one level of map-in-map. The light skeleton
records populate_outer_map at the same point, so it follows.

In test_progs-bpf_gcc this fixes 11 tests and 156 sub-tests, 115 of
them in linked_list. None regress:

  before: Summary: 829/8114 PASSED, 812 SKIPPED, 70/283 FAILED
  after:  Summary: 840/8270 PASSED, 812 SKIPPED, 59/127 FAILED

Verdict changes, before -> after (sub-tests as fixed/total):

  btf_map_in_map                         FAIL -> OK
  fd_htab_lookup                         FAIL -> OK
  inner_array_lookup                     FAIL -> OK
  map_btf                                FAIL -> OK
  map_in_map                             FAIL -> OK
  map_uninit_mem_exposure                FAIL -> OK
  ringbuf_multi                          FAIL -> OK
  syscall                                FAIL -> OK
  test_lsm                               FAIL -> OK
  timer_mim                              FAIL -> OK
  verifier_map_lookup_refine             FAIL -> OK

  linked_list/*                 115/133  FAIL -> OK
  spin_lock/*                     24/28  FAIL -> OK
  map_in_map/*                      4/6  FAIL -> OK
  map_kptr/*                       4/26  FAIL -> OK
  verifier_map_lookup_refine/*      3/3  FAIL -> OK
  btf_map_in_map/*                  2/2  FAIL -> OK
  syscall/*                         2/2  FAIL -> OK
  map_btf/*                         1/2  FAIL -> OK
  test_lsm/*                        1/2  FAIL -> OK

linked_list, spin_lock and map_kptr still have 3, 4 and 1 failing
sub-tests, none with a slot error.

Fixes: 646f02ffdd49 ("libbpf: Add BTF-defined map-in-map support")
Signed-off-by: Vineet Gupta <vineet.gupta@linux.dev>
---
Changes in v2:
- Create the outer maps with static slots in a second round, rather than
  set all slots in a second pass, so an outer map has its slots before it
  is auto-pinned (Sashiko).
- Add Fixes.

 tools/lib/bpf/libbpf.c | 33 ++++++++++++++++++++++++++++-----
 1 file changed, 28 insertions(+), 5 deletions(-)

diff --git a/tools/lib/bpf/libbpf.c b/tools/lib/bpf/libbpf.c
index 11768129e5db..7cf7985c3082 100644
--- a/tools/lib/bpf/libbpf.c
+++ b/tools/lib/bpf/libbpf.c
@@ -5858,16 +5858,30 @@ static int map_set_def_max_entries(struct bpf_map *map)
 	return 0;
 }
 
+static bool map_has_static_slots(const struct bpf_map *map)
+{
+	return map->init_slots_sz && map->def.type != BPF_MAP_TYPE_PROG_ARRAY;
+}
+
 static int
 bpf_object__create_maps(struct bpf_object *obj)
 {
 	struct bpf_map *map;
-	unsigned int i, j;
+	unsigned int i, j, k;
 	int err;
 	bool retried;
 
-	for (i = 0; i < obj->nr_maps; i++) {
+	/*
+	 * Go over the maps twice and create the outer maps with static slots
+	 * in the second round, so that the maps in their slots exist by then.
+	 * An inner map has no slots of its own, as the kernel allows only one
+	 * level of map-in-map.
+	 */
+	for (k = 0; k < 2 * obj->nr_maps; k++) {
+		i = k % obj->nr_maps;
 		map = &obj->maps[i];
+		if (map_has_static_slots(map) != (k >= obj->nr_maps))
+			continue;
 
 		/* To support old kernels, we skip creating global data maps
 		 * (.rodata, .data, .kconfig, etc); later on, during program
@@ -5959,7 +5973,7 @@ bpf_object__create_maps(struct bpf_object *obj)
 					relocate_arena_ptrs(obj, map);
 				}
 			}
-			if (map->init_slots_sz && map->def.type != BPF_MAP_TYPE_PROG_ARRAY) {
+			if (map_has_static_slots(map)) {
 				err = init_map_in_map_slots(obj, map);
 				if (err < 0)
 					goto err_out;
@@ -5985,8 +5999,17 @@ bpf_object__create_maps(struct bpf_object *obj)
 err_out:
 	pr_warn("map '%s': failed to create: %s\n", map->name, errstr(err));
 	pr_perm_msg(err);
-	for (j = 0; j < i; j++)
-		zclose(obj->maps[j].fd);
+	/*
+	 * Close the maps gone over so far. The first round has done the maps
+	 * before maps[i] that have no static slots, the second one every map
+	 * without static slots and every map before maps[i].
+	 */
+	for (j = 0; j < obj->nr_maps; j++) {
+		bool slots = map_has_static_slots(&obj->maps[j]);
+
+		if (k < obj->nr_maps ? j < i && !slots : j < i || !slots)
+			zclose(obj->maps[j].fd);
+	}
 	return err;
 }
 
-- 
2.53.1-Meta

