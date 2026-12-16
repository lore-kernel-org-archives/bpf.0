Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797451337;
	b=GuZti9dRlyxZ+iZeie7VsdTFzNvtlDbpWiaRP4GPePaAWBmCEHFwLo1a/58l3dFvM/st
	 ajvllfXc00Kq3Vj3qYXQdBQzhnUU6xb5D2a/TWW4WFqgCmCwe+odkwb96nVHuB8qp/e30
	 qKwOs7+jKV9MOG93HbE+pNuz3M2kAi/hT6oXdyp5aUiaqt1EtQu0u9RcsTn1PSMWUVNYH
	 pBhZUtgysv7Xl2xMsqSQdqsUwtaT2yAsNxWha0quqf0ejbXpOs/F00SCHqiXJ5VUY3zu1
	 /U6odmBCYEdPrH3XNFbBWcL3eXLCwaaO1jEG1+Irrq2iM+JpZbCaPC9AJ63GQ29eThQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797451337;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=taoDTs1rmL/xd9vyEYXk+ieglbJ7OW9f1OEcdYQ5qkw=;
	b=DsNOgUTi8/F+PeJo2T4g8hGRea/d8a9Qal4q7LgCo4xMrFzQZQe5+QvsLf/L60CIzNkS
	 kyYXOa1V3hokT4G500/5k9ikhWG+Z4qKhOydPFcSIpmtqRPpFZCED4wm2B/PlR2Q9ro1X
	 0EoATNh5NFsQgiROht41cSXcCzdSv45ma4n9R+kdXAw/NV0ZaCfd2bwmI5wHGZtMn0Mfe
	 /3ZpsPteGD4M3zbFccwdMApAqxPIHBpt7ksGmd2V4HmoM78GkKFqe5IJFkLJujm6z0eLD
	 MQNwoTif7VCqtrhcehf+QvBG3PDWX6qiNFEIL85o/2sldzoiRG62WvkDaSQ2NydAXGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kKr3OSLM;
	arc=none smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C738606A332
	for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 20:02:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C738606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kKr3OSLM
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-170135e43c7so3116731c88.0
        for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 12:02:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797451336; x=1798056136; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=taoDTs1rmL/xd9vyEYXk+ieglbJ7OW9f1OEcdYQ5qkw=;
        b=kKr3OSLMxXATgree/O1WMsHs6xvFafRGboFJa5/+WRe/TbVjA5hUVAqcq/8DLY9JzZ
         OEu0UqlGJCQmRV8xcKMNzwtq7U7cQ8mNu4c+gmQptT58zCBEE5C8PQR5emVWxa21pscn
         PAjbp4vp87S4BBVuLas2IxTkj4ouY9LLCsmzCsWIpTBoOYb0pVffI+WHITiapwyXgLo3
         1Qxm3RdEmMEjuMdaCEO9s2sIWScT4q4eQFsV+mNjOlukypJxJK6sUKRMwSmSh/Jk3Pnk
         G3GJke9Ul/adleaOJ1RzbZfnH0NSwGoQBd0hbcDMMumYZPZPi4BiLDsInx/iqBa5pozc
         R4Ow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797451336; x=1798056136;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=taoDTs1rmL/xd9vyEYXk+ieglbJ7OW9f1OEcdYQ5qkw=;
        b=ZeP527DfEoWbG4HjjUdbbQUpH96VCtN1IS1YNZKDPdOaNEdwZyXqWLaoCmZbbFdr5D
         TBgrXgYDCQAelx+9t54suuvMNAi1fpWxX6riHJtM6feBw+3c6kgwdXV9AW7PW0KjLeuU
         9Xtm9/p3AONIcvPPrMte9atkSnPEKpfind1CJYcIH1HNCIHuMoOulU6rB/uKQ5y7WKcd
         m7cLNDXXx7joyMR4blOF0kyJp/4SNCIZgczP2Yw1pwPRcylTFMAsKouG1O4E6aM9r1dH
         ruGhxqwSMnFQkTXB8HkpYqkzqDPaDHJxMd0ynLWbyV8CN8l8KtWFQsBcrZORGIH7PFaO
         N04g==
X-Forwarded-Encrypted: i=1; AL+hErFqKKEHzjGTMgjD66TfS66US44pWyZMJc2hUWoXgjKCaGHrERxRKhCxCIBmCkreMuY7vBo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGUVD48vNIdaUN0DIbvRcUZnL0YjUvgG37pw9SVylzALBWUFeui
	qHViEOYxLe5jZ2qJEMTN+UjnFTrC8/VUnSOZkQad9OP9wYv0AEW0naIr
X-Gm-Gg: AZFdTZcxED574WyWWyCuS5kOxzdUEl74lsnMPRSbP9PdQq4UGPYlRu5X/8TLFKEMntN
	p/Y9smBRDQM9KlA+80TXxTB3MQr9lMcaSFySWej+0+xxjSSofHlQ2vHlpaQqAT3tyKLg90fwNIM
	8Mf2Dl2eZYH0FYeF70i1sLB6VZOzejXHuTVJLFVozA66bn2u436SkqGG8u28MCqAWx2n5PH9Wxw
	Xj7j63Vy5ttn+SdU6rO8javl22ioPUSud6DnIYTNtallx75aUncedW8u9z9rHo2tGeQvYIXfNdM
	xyfvX/+9Snt9W4kWHKMTRjnC8ugha/zE/2EWtMSqFuewhJB/fKlxUkZGxUzhHZNcEwV+GDlsr9l
	0HU2taji5vi5Hv0iPxmWaWW0+oSIw+MnYgKsksfU8pkvbC2AdqcdgdsZYXpmv2XHtc6OEWwaHUc
	IXTvDQOfyRVsmX0SWWhSWlHtLYZRIGMY/D0BiDfIdXcbxPkU1AI/Hf/Dkf6QuZaTk0oQrg3+tdV
	kpm1mBQaBxgTHLyONlZQogN3+EYzsx4iKrS7m1GHspBbeX6iOEA+UxkpJXYfXhON1jANzVx9fXF
	cXBh2O8RGnhe3jzuopXktS6Uk7FHawDK8UwBEfmKnn0DVQfQ3J4CzODBd9c/v039qMIuWkHPMtQ
	TamTLX/DSEgvJd+3Pr7J6wrsi3J9hmPcmLENC8ayfvREcCI580hIq6blfnK0he1LlGCdh0OgLVj
	2j3kabar8=
X-Received: by 2002:a05:701a:cc8c:20b0:1b3:a8a3:c6de with SMTP id a92af1059eb24-1b8ebdf260emr3446930c88.5.1797451336084;
        Wed, 16 Dec 2026 12:02:16 -0800 (PST)
Received: from mx0b-00164701.pphosted.com (68-181-17-225.usc.edu. [68.181.17.225])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b78409a627sm12955554c88.1.2026.12.16.12.02.15
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 16 Dec 2026 12:02:15 -0800 (PST)
From: Mahdi Alizadeh <alizademhdi@gmail.com>
To: Tejun Heo <tj@kernel.org>,
	David Vernet <void@manifault.com>,
	Andrea Righi <arighi@nvidia.com>,
	Changwoo Min <changwoo@igalia.com>
Cc: Justin Suess <utilityemal77@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Josh Don <joshdon@google.com>,
	Barret Rhoden <brho@google.com>,
	Hao Luo <haoluo@google.com>,
	Tao Cui <cui.tao@linux.dev>,
	sched-ext@lists.linux.dev,
	bpf@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/2] tools/sched_ext: scx_flatcg: Free the stashed cgv_node on cgroup exit
Date: Wed, 16 Dec 2026 12:01:45 -0800
Message-ID: <20261216200145.99303-3-alizademhdi@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261216200145.99303-1-alizademhdi@gmail.com>
References: <20261216200145.99303-1-alizademhdi@gmail.com>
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

Since commit a3a81d247651 ("bpf: Cancel special fields on map value
recycle"), deleting an element of a preallocated hash map no longer
frees its kptrs. free_htab_elem() only cancels timer, workqueue and
task_work fields, and the element goes back on the free list with its
kptrs still attached.

cgv_node_stash is such a map. fcg_cgroup_exit() deletes the cgroup's
element without taking the node out, and the node is still there
whenever the cgroup isn't on cgv_tree. A later fcg_cgroup_init() that
gets the recycled element finds that node, and flatcg exits. On Linux
7.3:

  scx_bpf_error (scx_flatcg.bpf.c:901: unexpected !NULL cgv_node stash)

Creating and removing empty cgroups, with the cpu controller enabled at
the root, is enough to trigger it:

  i=0; while :; do mkdir /sys/fs/cgroup/t$i; rmdir /sys/fs/cgroup/t$i
                   i=$((i + 1)); sleep 0.02; done

stopped flatcg on the sixth cycle in four of four runs. With this
change, the loop ran for 60 s (about 2,160 cycles) in each of three
runs without an error.

Take the node out of the stash and free it in fcg_cgroup_exit() before
deleting the element. Also drop a node found in a fresh element in
fcg_cgroup_init() instead of failing: try_pick_next_cgroup() can still
put a node back into the element right after fcg_cgroup_exit() deleted
it, which the commit above mentions as parallel users recreating freed
fields.

Fixes: a3a81d247651 ("bpf: Cancel special fields on map value recycle")
Signed-off-by: Mahdi Alizadeh <alizademhdi@gmail.com>
---
 tools/sched_ext/scx_flatcg.bpf.c | 29 ++++++++++++++++++++++-------
 1 file changed, 22 insertions(+), 7 deletions(-)

diff --git a/tools/sched_ext/scx_flatcg.bpf.c b/tools/sched_ext/scx_flatcg.bpf.c
index e08b73fb02..02b5658685 100644
--- a/tools/sched_ext/scx_flatcg.bpf.c
+++ b/tools/sched_ext/scx_flatcg.bpf.c
@@ -899,17 +899,19 @@ int BPF_STRUCT_OPS_SLEEPABLE(fcg_cgroup_init, struct cgroup *cgrp,
 	cgv_node->cgid = cgid;
 	cgv_node->cvtime = cvtime_now;
 
+	/*
+	 * A recycled stash element can still hold a node. Deleting a
+	 * preallocated hash map element does not free its kptrs, and a
+	 * dispatcher can put a node back into an element right after
+	 * fcg_cgroup_exit() deleted it. Such a node belongs to a removed
+	 * cgroup and is on no tree. Drop it.
+	 */
 	cgv_node = bpf_kptr_xchg(&stash->node, cgv_node);
-	if (cgv_node) {
-		scx_bpf_error("unexpected !NULL cgv_node stash");
-		ret = -EBUSY;
-		goto err_drop;
-	}
+	if (cgv_node)
+		bpf_obj_drop(cgv_node);
 
 	return 0;
 
-err_drop:
-	bpf_obj_drop(cgv_node);
 err_del_cgv_node:
 	bpf_map_delete_elem(&cgv_node_stash, &cgid);
 err_destroy_dsq:
@@ -919,8 +921,21 @@ int BPF_STRUCT_OPS_SLEEPABLE(fcg_cgroup_init, struct cgroup *cgrp,
 
 void BPF_STRUCT_OPS(fcg_cgroup_exit, struct cgroup *cgrp)
 {
+	struct cgv_node_stash *stash;
+	struct cgv_node *cgv_node;
 	u64 cgid = cgrp->kn->id;
 
+	/*
+	 * Deleting the stash element doesn't free the node it holds. The
+	 * element is recycled with the node still attached. Free it here.
+	 */
+	stash = bpf_map_lookup_elem(&cgv_node_stash, &cgid);
+	if (stash) {
+		cgv_node = bpf_kptr_xchg(&stash->node, NULL);
+		if (cgv_node)
+			bpf_obj_drop(cgv_node);
+	}
+
 	/*
 	 * For now, there's no way find and remove the cgv_node if it's on the
 	 * cgv_tree. Let's drain them in the dispatch path as they get popped
-- 
2.43.0

