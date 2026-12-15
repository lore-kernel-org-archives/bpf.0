Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.202
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797330040;
	b=5d5WlNRJlXlXIIk1UBCsvDOT//O1D/c6kLRcKY4X7PKzjPMhoVWblTqBUF7+2Tk5m8pf
	 XHkudO8ysq8LaEVXgMrTIynI2AXYXAZvOqQMX/gtGwxr40Qp0SR7ClU1EAhopArJbA1oc
	 2z8xOIm0JWCDxVikSMJK5o9kFF5BdS3hlH9VkWtuhVUQ9yXGbcYeUIEvQf+A+1osN+R8e
	 5PitDT18VhKei1A/Sf+vIv1Y0doGNYuUEuwL1NME8pJVklUUI+eWR8WmxtJQ+wOP74dGG
	 bCcZJ6RqWAVZhkdCtet+IX7eIcaPY4BX6zJy5+EE5u5Vey7o+iaoRkzsw34/JKA8gsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797330040;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pstijq5X96QL9PsEZv5BNjkBYrEUjCz+RXGKcuCsQV0=;
	b=G5pv8eOl2ulavn3J7bi0L5jsumoJnPpQHSHaNg6LV2/UPmD7GMVWNvBa1vNgALWQ0lYJ
	 lBjHwBMfTp0QHw7hWVx0QK30eNMxzo/uCNczNMhYsQe1mItpjO7OoJXv29z/0G2vYeGnn
	 yfFlGbTf0a01sgSFeEJvuIsC5JAl8CINz9Hf+Mnl1efCjKrN5ydFScBFurZp2eLKZy+nZ
	 FC/DkqLTLrZKBCt0eQdMVnlcoV+jSS8lVc1nwTRqjTg1e4Yk2LT6jGlxK3BSPNZdLH9uR
	 VZhGCg+IU773OuxkUkDUJ2lCGfBggUi+D+orMF0TJGe3ihi3JV53WWl7g73TeBacRjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=VyWTOEKO;
	arc=none smtp.remote-ip=95.215.58.202
Received: from mta1.migadu.com (out-202.mta1.migadu.com [95.215.58.202])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E31EC606A31D
	for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 10:20:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E31EC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=VyWTOEKO
X-Envelope-To: bpf@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=kZSy+lf/oQQ81p6GEVNgpl747ngUmO4PxlauyJ2NNNY=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797330037; v=1; x=1797934837;
 b=VyWTOEKOOjbxo1RlMdWzTBymjPwV4ET1r5UJfccmf9AiN8aukh2/Sirnvzb5fOEOAcMUVgB2
 AhOhqs51y9Moypxau1vb3uezznBoy0u43UcUlxZsTEuk1y2Gnw1Tp84gEKWzk5c8/l7gTwVu/F/
 W1ngb8/TQSTOnvOwVKzkFjUo=
X-Envelope-To: bpf@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 6867d3757b3fb8e7;
	Tue, 15 Dec 2026 10:20:37 +0000
X-Mizu-Trace-ID: 6867d3757b3fb8e7
X-Migadu-Flow: FLOW_OUT
From: Jiayuan Chen <jiayuan.chen@linux.dev>
To: bpf@vger.kernel.org
Cc: Jiayuan Chen <jiayuan.chen@linux.dev>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Quentin Monnet <qmo@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	Hui Su <sh_def@163.com>,
	Amery Hung <ameryhung@gmail.com>,
	linux-kselftest@vger.kernel.org
Subject: [PATCH bpf-next 2/4] bpf: Allow querying all struct_ops attached to a cgroup
Date: Tue, 15 Dec 2026 18:18:08 +0800
Message-ID: <20261215101923.12874-3-jiayuan.chen@linux.dev>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261215101923.12874-1-jiayuan.chen@linux.dev>
References: <20261215101923.12874-1-jiayuan.chen@linux.dev>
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

A BPF_STRUCT_OPS query on a cgroup needs query.type_id to select the
struct_ops type, and returns -ENOENT without it. That is fine when the
caller knows the type, but a generic tool like bpftool has no way to
tell which struct_ops types can be attached to a cgroup, so it cannot
list what is attached.

Treat type_id == 0 as "all struct_ops types" and return the map ids of
every type in one query, same as BPF_LSM_CGROUP does for its attach
types. The type of each map can be found from its map info.

Signed-off-by: Jiayuan Chen <jiayuan.chen@linux.dev>
---
 kernel/bpf/cgroup.c | 20 ++++++++++++++++----
 1 file changed, 16 insertions(+), 4 deletions(-)

diff --git a/kernel/bpf/cgroup.c b/kernel/bpf/cgroup.c
index f195d5fcae6c6..e7bf03290a745 100644
--- a/kernel/bpf/cgroup.c
+++ b/kernel/bpf/cgroup.c
@@ -1492,6 +1492,7 @@ static int __cgroup_bpf_query(struct cgroup *cgrp, const union bpf_attr *attr,
 	enum cgroup_bpf_attach_type from_atype, to_atype;
 	enum cgroup_bpf_attach_type atype;
 	struct bpf_prog_array *effective;
+	bool all_struct_ops = false;
 	int cnt, ret = 0, i;
 	int total_cnt = 0;
 	u64 revision = 0;
@@ -1511,10 +1512,17 @@ static int __cgroup_bpf_query(struct cgroup *cgrp, const union bpf_attr *attr,
 	if (type == BPF_STRUCT_OPS) {
 		u32 type_id = attr->query.type_id;
 
-		atype = find_atype_by_struct_ops_id(type_id);
-		if (atype == CGROUP_BPF_ATTACH_TYPE_INVALID)
-			return -ENOENT;
-		from_atype = to_atype = atype;
+		if (type_id) {
+			atype = find_atype_by_struct_ops_id(type_id);
+			if (atype == CGROUP_BPF_ATTACH_TYPE_INVALID)
+				return -ENOENT;
+			from_atype = to_atype = atype;
+		} else {
+			/* No type_id, query all struct_ops types */
+			all_struct_ops = true;
+			from_atype = 0;
+			to_atype = MAX_CGROUP_BPF_ATTACH_TYPE - 1;
+		}
 		flags = 0;
 	} else if (type == BPF_LSM_CGROUP) {
 		if (!effective_query && attr->query.prog_cnt &&
@@ -1533,6 +1541,8 @@ static int __cgroup_bpf_query(struct cgroup *cgrp, const union bpf_attr *attr,
 	}
 
 	for (atype = from_atype; atype <= to_atype; atype++) {
+		if (all_struct_ops && !cgroup_struct_ops[atype].type_id)
+			continue;
 		if (effective_query) {
 			effective = rcu_dereference_protected(cgrp->bpf.effective[atype],
 							      cgroup_bpf_held());
@@ -1563,6 +1573,8 @@ static int __cgroup_bpf_query(struct cgroup *cgrp, const union bpf_attr *attr,
 	}
 
 	for (atype = from_atype; atype <= to_atype && total_cnt; atype++) {
+		if (all_struct_ops && !cgroup_struct_ops[atype].type_id)
+			continue;
 		if (effective_query) {
 			effective = rcu_dereference_protected(cgrp->bpf.effective[atype],
 							      cgroup_bpf_held());
-- 
2.43.0

