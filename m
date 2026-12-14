Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.245
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797283723;
	b=a6cZqf95d+EHOdFArS/pP5SlDvhfWK1G0pWnwJaWgxelwqnTsluJGNnrGOsPrTxrGnLB
	 /RSScymrzZ144cJSh53S7mbWUyJEvLYWd0E+qkhUx8naid4+J/JRJb/QBu1G5MCH/+Dg2
	 xQA/gkSWHn75uhlH7na7JuWM03yx2DWV3t2ja/5ivJrVfb4sQu6joKxBxfBcC9YAEafWP
	 N76ky7oNweHZrIA8nsZCbQmBjt9mivChM8j4gxXncYA91nmWeSfR27AquNhz0R+QT62nK
	 nFreDp9ncEr5xnXR5zjSwG3v6jijv4LE2BYZNywbcqc/rNSE36NQXSiXuQdDovjK1JA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797283723;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=x1W0xVUQ7hQFAVHN+8VfoPW/SmLMjgkJd/+EI7EmRm4=;
	b=2LdcYQm8rK7e8dyMJBdfvOd0gcHH7lTwqa5FK3eNwtrME65+hgJaR33yYCCKJx7Yqh/w
	 Tabx5LAQ3AYLzWs4DR8kA0a343L70JeX9ZK16uMOKlIUJvCwZfydhD8DDSrTfKs6r0EDS
	 ivUuvgN8Aubwg3/hyLX+Wv1UAtT5m06r/U3KwQdhOCh1RXzZ4AuhpXNRlAVELY6mfqr8G
	 GNiStzbgzg1964RCGwLYoLid2LY1N0zPb8VN03lWP2Q7fgMt9FOMngH34QnmPTawj1o0i
	 v18VzjUgKPT2lOzv02OxFu227/xZ/TspGuOQ/QkZuXOAff4NNlCt2cLYaPOPSUzhcxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=E5PmiaH4;
	arc=none smtp.remote-ip=95.215.58.245
Received: from mta1.migadu.com (out-245.mta1.migadu.com [95.215.58.245])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B699606A31D
	for <bpf@vger.kernel.org>; Mon, 14 Dec 2026 21:28:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B699606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=E5PmiaH4
X-Envelope-To: bpf@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=TDapv8A/G8UjeExVwufWFarNCZjTMCbMYediW8RzfKk=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797283720; v=1; x=1797888520;
 b=E5PmiaH4h3ebF1AVSZ+alkQSCaIhLgX0IysHzfjzZ3F0fjonDXPZf5JsdkC/yfINbUPu1kS7
 4pCVaWx9AbThhNEaY0/s6/eXDLKX+YAp3Bmol3h4qIW9wzlWChWW8XkZF6veNIyHIegnnzh11fq
 I1Sckv+XTOuUHgyWXoiQvWyg=
X-Envelope-To: bpf@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id c90fae316c382345;
	Mon, 14 Dec 2026 21:28:40 +0000
X-Mizu-Trace-ID: c90fae316c382345
X-Migadu-Flow: FLOW_OUT
From: Vineet Gupta <vineet.gupta@linux.dev>
To: bpf@vger.kernel.org
Cc: Vineet Gupta <vineet.gupta@linux.dev>
Subject: [PATCH bpf-next 1/2] libbpf: Set map-in-map slots after all maps are created
Date: Mon, 14 Dec 2026 13:28:15 -0800
Message-ID: <20261214212818.2845650-2-vineet.gupta@linux.dev>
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

bpf_object__create_maps() sets the slots of an outer map right after
creating it. If the inner map comes later in .maps, it does not exist
yet. Its fd is still the placeholder from open time, and the kernel
rejects it:

  libbpf: map 'map_of_maps': failed to initialize slot [0] to map 'inner_map' fd=51: -EINVAL

Clang puts an inner map ahead of the outer map that refers to it. GCC
does not: in linked_list.bpf.o it puts map_of_maps first. The BPF static
linker gives the same order when the outer map is in an earlier object
than its inner map.

Set the slots in a second pass, once every map exists. The light
skeleton records populate_outer_map at the same point, so it follows.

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

Signed-off-by: Vineet Gupta <vineet.gupta@linux.dev>
---
 tools/lib/bpf/libbpf.c | 21 ++++++++++++++++-----
 1 file changed, 16 insertions(+), 5 deletions(-)

diff --git a/tools/lib/bpf/libbpf.c b/tools/lib/bpf/libbpf.c
index 11768129e5db..c8739b801328 100644
--- a/tools/lib/bpf/libbpf.c
+++ b/tools/lib/bpf/libbpf.c
@@ -5959,11 +5959,6 @@ bpf_object__create_maps(struct bpf_object *obj)
 					relocate_arena_ptrs(obj, map);
 				}
 			}
-			if (map->init_slots_sz && map->def.type != BPF_MAP_TYPE_PROG_ARRAY) {
-				err = init_map_in_map_slots(obj, map);
-				if (err < 0)
-					goto err_out;
-			}
 		}
 
 		if (map->pin_path && !map->pinned) {
@@ -5980,6 +5975,22 @@ bpf_object__create_maps(struct bpf_object *obj)
 		}
 	}
 
+	/*
+	 * An inner map can come after its outer map in .maps, so set the
+	 * slots only once every map has been created.
+	 */
+	for (i = 0; i < obj->nr_maps; i++) {
+		map = &obj->maps[i];
+		if (!map->autocreate || map->reused || !map->init_slots_sz ||
+		    map->def.type == BPF_MAP_TYPE_PROG_ARRAY)
+			continue;
+		err = init_map_in_map_slots(obj, map);
+		if (err < 0) {
+			i = obj->nr_maps;
+			goto err_out;
+		}
+	}
+
 	return 0;
 
 err_out:

base-commit: 54e3802a0d7f58b8f0c0a79a58d01814961da899
-- 
2.53.1-Meta

