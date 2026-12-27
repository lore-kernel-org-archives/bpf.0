Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798333445;
	b=LwMnpwmsonstuaz2enr/LPP/k5DVmgMBtJBVHv5aMHwW8z0eAdEeIozGBSXnVsuPS7xd
	 1rhLF2cKO8pT2fKmBuGP+zaw43PICVoshg4x1v0UBWwxC6gt26v1lR00Qs2Aa7AYPD6Re
	 TrI9uQwO1LvJaQ/SfQ9IF+PKIyTPZMk7VFGsRzkcE4IDNlcca9BFTby+qdGvPJFbKFQnM
	 +foJLjIdvJszkMxJd0rCumbikXSbfU+Anxrr1ijMKt+HIXPLRsW2qEKA4xSytwiGrI0s7
	 DQ/gVcTuAYseDa3oP7TleFDrYz2VNiO+nEJzfQVyUbmNnDgyQlfsBw052DGoKGdxmNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798333445;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=09T09+ieaQgihXGJV6oNPD4GifE4LRspOM905KNl02Q=;
	b=jJ8tWFltKTdutozS3RR2pKq3RxxJPQcKPNCEyfyiI0vrKYOe/wDsH3B7/76waNHq7QOl
	 cAZBk5UHD1byFZbNpEBMxH6JjQ7LrdaxwOcg3DuBeM8ksbEF5GY4xhnE7XQCRF2naQzsa
	 gCUth1CuwNvxUHjx0LSQShRNKUCck6J2y2gspx22WtWUnLGeT6gVy/FZmPQGZezjmusNt
	 vgEdv5xpMNflq2zJ1qtPrjmYAWEEZqmF7doaPWpzdM8jRDniYnGivpTjLcdetFq6+Lq1Y
	 tAtifjtFoov2VORCxcmgpZ7Pf5RiHg1h8jVilqJye8a70xXg7KLrpwhuH5b0lA26eKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RYtjTnJP;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3517606A68E
	for <bpf@vger.kernel.org>; Sun, 27 Dec 2026 01:04:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3517606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RYtjTnJP
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38af265f23cso9321491eec.1
        for <bpf@vger.kernel.org>; Sat, 26 Dec 2026 17:04:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798333444; x=1798938244; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=09T09+ieaQgihXGJV6oNPD4GifE4LRspOM905KNl02Q=;
        b=RYtjTnJPiGSoNUxUYM/+Aoig2eJhrJNlVCHFsCoCccbalPUiF0RWGpB9qCn7ZxSidq
         KRJvxtHGT1U8dlhkd8xssu6gZuqAADDKh7du2MSqT1v7NInG5DERxoS7qhfJhur4aODa
         ikwYgecYMD3uK1hPDWFKHmxNbNyrYFTqddX0YGw55nnLQE6L+7t/xPPMS23c+CbyqVAI
         gcfZI3gJegodVEm02dd2MLzd0Cgyee2IBtRyPEJ0WETEi4jfO31r9bO4eFBtK1JeYbGq
         6iqj+zLDyOdIA843ih5boRIVmtp4QUmJQuiqxtF189xQSmZGG86vTkZBLhgB4yowU7dm
         thrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798333444; x=1798938244;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=09T09+ieaQgihXGJV6oNPD4GifE4LRspOM905KNl02Q=;
        b=t9E6nW8tNDQ2U4G4S1FHBqYtgKQzex24aF+TJV7j8HcJxcBgFo9SBBTbj0eYLCnpxb
         HtyT8S/GoSt0gKowv3Ic7HuYIesbE3eNcJs1XMVpkFnOBX7bWN3IESelUuoZjDG6kRWX
         ok2o1HfU5CNkicbz20oSsN4Lr7zbI56QVopUq6KD/ICJ2yZFuo3OKWQme2TVQi9/MbEv
         1YiZx9A8FKARXUi4hUdP2Fjkqm/MswF7QVbb+D/4p8cwvDkw+k5rwZbGcRuZY898tDUi
         Ri8VytN9zmdOLvJOsmptmblyUGvklfPcMCSEG0Nbf83OuNZ7xRBBscOJzxBaWg4cAXbX
         viiw==
X-Forwarded-Encrypted: i=1; AL+hErHiLyIld1vs59/W9Rnb7DyzFVZsUeX/3y6Yx+m6t1FxxenXacsrD3x+z7SaL0jOAxcLQMo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGS37ZR7zb7MCO7pELvx07oW5NEb0Z54yOC+5YW/CNdRZTR8xlv
	fdm4bEc2Jyepb72dgyFWQF/gsRV0KlaOI8hAC4Alk60gpyRIcSdhDWMd
X-Gm-Gg: AZFdTZfvppWyEGmtk8sF5EC5LQFHAx+STprygz3c/3us3lQEGcvSi8rmNbNCqXxyybH
	W9wFMyjcvfH2EMYd3sdG7OxElf/SlCgaT9lzxZx6o51bU5SPOutmi/X754lh+5lGgCJuCF5DabD
	uAv13/iQnFFHxUxq9ICQ15LQJDczzG2JBSZEl8vVpRyRRhxKtZVbK9FDrcQmeVcRQGC0HTZoYyq
	Cs6LwWzSbnoHxBMKOZhhKEwFRj00kEApMsU3YjaScwcIhhxUU25KeQMzUA3GUkMGDGO5D4FdG/2
	Kvq7xt8mVv14/hgoFXC9MNJQiyLCcSh8D+j8/FiaChO9kblHKoIeeu2kPKCvbULAAiJg/HFZ8kK
	6/YJi2iwUocJBXwbOqqplkSmp4Tezs7zRO476zYPyp+SNDxFECUcJA3HwC+h161T09Og/NmeDSW
	OecWhPujinNW8wNIEDWme5pEho0LfiUA7y1vuChnb6QKMMaiOWhO/a35Qwf/3iPGbZFtke4QNz3
	yf7t4DWaaEa2OX3ldDj+yXg+U+AwJ/4ZSavaD4NBrmQiah/yWVHbdPdxYYZis5QlFBarbtyb74t
	y/18ax08ufzNMrSW6AO2uf/IM+JDekhr4XR6GmFHSHp+nbxeKSfiCscm3jDf7Ug5SoyRrvfJJ7O
	M+omDWrBXdhu1oWRGx/eV8z/1++j69dKghdtM
X-Received: by 2002:a05:701a:8149:20b0:1b7:796b:290a with SMTP id a92af1059eb24-1c9b3831faemr13355421c88.1.1798333443882;
        Sat, 26 Dec 2026 17:04:03 -0800 (PST)
Received: from MacBookAir.net ([2603:8000:bb00:6468:295c:251:151c:e556])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb472absm77334295c88.8.2026.12.26.17.04.03
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 26 Dec 2026 17:04:03 -0800 (PST)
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
Subject: [PATCH v2 2/2] tools/sched_ext: scx_flatcg: Free the stashed cgv_node on cgroup exit
Date: Sat, 26 Dec 2026 17:03:57 -0800
Message-ID: <20261227010357.231-3-alizademhdi@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261227010357.231-1-alizademhdi@gmail.com>
References: <20261227010357.231-1-alizademhdi@gmail.com>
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

stopped flatcg in each of 17 runs, after 5 to 296 cycles. With this
change, the loop ran for 60 s (about 2,160 cycles) in each of three
runs without an error.

Turning the cpu controller of cgroups off and on again hits it at
once, as that runs fcg_cgroup_exit() and then fcg_cgroup_init() for
the same cgroups. With two busy loops in each of four child cgroups
of /sys/fs/cgroup/t,

  echo -cpu > /sys/fs/cgroup/t/cgroup.subtree_control
  echo +cpu > /sys/fs/cgroup/t/cgroup.subtree_control

stopped flatcg on the first try in two of two runs. With this change,
three runs of 30 tries each passed without an error.

Take the node out of the stash and free it in fcg_cgroup_exit() before
deleting the element. Also drop a node found in a fresh element in
fcg_cgroup_init() instead of failing: try_pick_next_cgroup() can still
put a node back into the element after fcg_cgroup_exit() deleted it,
which the commit above mentions as parallel users recreating freed
fields.

This doesn't cover every reuse of an element. If another cgroup's
fcg_cgroup_init() installs its node before try_pick_next_cgroup() puts
the old one back, the dispatcher gets the new node and still reports
"unexpected !NULL cgv_node stash". That race predates the commit above.
The dispatcher, which runs with the rq lock held, has to stall between
scx_bpf_dsq_nr_queued() and the xchg until ops.cgroup_exit() has run
for the cgroup and another cgroup has been initialized in the recycled
element. ops.cgroup_exit() runs two RCU grace periods after the css is
killed, so the stall has to be long. Tao spotted the race in the code.
I could trigger it only with test code that keeps the cgroup on the
tree until its css is dying and then stalls the dispatcher there for
300 ms. Describe it in a comment there.

Fixes: a3a81d247651 ("bpf: Cancel special fields on map value recycle")
Signed-off-by: Mahdi Alizadeh <alizademhdi@gmail.com>
---
 tools/sched_ext/scx_flatcg.bpf.c | 37 ++++++++++++++++++++++++++------
 1 file changed, 30 insertions(+), 7 deletions(-)

diff --git a/tools/sched_ext/scx_flatcg.bpf.c b/tools/sched_ext/scx_flatcg.bpf.c
index 9849306..29956d1 100644
--- a/tools/sched_ext/scx_flatcg.bpf.c
+++ b/tools/sched_ext/scx_flatcg.bpf.c
@@ -718,6 +718,14 @@ out_stash:
 		bpf_spin_unlock(&cgv_tree_lock);
 		stat_inc(FCG_STAT_PNC_RACE);
 	} else {
+		/*
+		 * If the cgroup is exiting, fcg_cgroup_exit() may already have
+		 * deleted @stash, and fcg_cgroup_init() may have reused it for
+		 * another cgroup and put that cgroup's node in it. The xchg
+		 * then returns that node and the error below triggers. The
+		 * window is narrow and flatcg is an example scheduler, so the
+		 * race is left alone.
+		 */
 		cgv_node = bpf_kptr_xchg(&stash->node, cgv_node);
 		if (cgv_node) {
 			scx_bpf_error("unexpected !NULL cgv_node stash");
@@ -898,17 +906,19 @@ int BPF_STRUCT_OPS_SLEEPABLE(fcg_cgroup_init, struct cgroup *cgrp,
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
@@ -918,8 +928,21 @@ err_destroy_dsq:
 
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
