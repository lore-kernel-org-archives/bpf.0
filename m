Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.186
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797548016;
	b=Y6fhtBS0kgpTKYYyeYk3kqXYLldEOs5wEUYfOukwNOD7CMo7yZRmtgG8jwLy7n4VABMs
	 y63JuKDaE6qxFLLhfTDpyBpk2xzVTIhW87dmU/3h4foI5AnxnB77iwTGmmV4rP4fnQk2k
	 rUV8xlQN1ceOC7WgkHU3fFG+lfeXE/e4B9FgezcL8wQykC8u+8actoy5aX5AkuZaKZnSG
	 uFOP7FFdHrYU0grBGohGPbn0vL8yflNQBQGXP7DjFz7SQxfKVYbHHhN2o6jsyb4lglxQB
	 niU9Hsqs0TmAUYU1L8d3P1V4ehMCj1ZVKleRrMMYH5baQVVZn2gacDr47qd3rpj57Zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797548016;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=7gUgZVn0e5kuDr39NPkLS4Hf4LAwld+GOwOQLtQDzNE=;
	b=LxqwxsCc1Z9aQZdi1L9HqsTegnKctNP07+9Ek2OmyGWIgEos0EXAwtzlCtdLr7qxru01
	 SXkdflDo/zlSvwPDmDAHpXJOc0it7ejwGgBwQ5n7tydCkYrxqCKSVM5YOVMpOV2vzZ+YA
	 Ev8rAKbB12dPPKFcGIzK2hd4bmtQqb0noqHCIT728R8xFpGMwVProxW18cgvqjD7z+4uZ
	 DSG5uUqJ8LZGaQ4ze1AZZYPIHzLJZcwNxWbWc+fUKsekj4i1iednkOmItGUNFwg7/cfyH
	 puqpVmGUvbu/CsfFg5Ck241DX7t8y49Gw3pWx5R/Li3Oa11G1BRbcFprt2nGCoYYvVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=LzYONaFR;
	arc=none smtp.remote-ip=91.218.175.186
Received: from mta0.migadu.com (out-186.mta0.migadu.com [91.218.175.186])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BE76606A31D
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 22:53:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BE76606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=LzYONaFR
X-Envelope-To: bpf@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=7HVMFzhRN/l48wfb4cHasAaZJiS+OfR0MzOh06+eH0w=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797548013; v=1; x=1798152813;
 b=LzYONaFRQB6Iuyy7l/BF7TcPOjsEFU1ueZelt0nhppONTAeE2GXl6IiPZ9s4Fgw0OFzWS6bf
 YtizeD3EyJQ5s496ClebZti6DUTaIkrOZ3H+dc+4a/cZkZhxfMIdNSXujAK1dy9My9iH1iFOryV
 PfL+lJNZP+yCOuykpSBvtWx4=
X-Envelope-To: bpf@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 9902f18368072dd5;
	Thu, 17 Dec 2026 22:53:33 +0000
X-Mizu-Trace-ID: 9902f18368072dd5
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
Subject: [PATCH bpf-next v3 2/4] bpf: Allow querying all struct_ops attached to a cgroup
Date: Fri, 18 Dec 2026 06:51:02 +0800
Message-ID: <20261217225220.14115-3-jiayuan.chen@linux.dev>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261217225220.14115-1-jiayuan.chen@linux.dev>
References: <20261217225220.14115-1-jiayuan.chen@linux.dev>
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
index e4e680dfb63dd..edf0ee32e0cca 100644
--- a/kernel/bpf/cgroup.c
+++ b/kernel/bpf/cgroup.c
@@ -1537,6 +1537,7 @@ static int __cgroup_bpf_query(struct cgroup *cgrp, const union bpf_attr *attr,
 	enum cgroup_bpf_attach_type from_atype, to_atype;
 	enum cgroup_bpf_attach_type atype;
 	struct bpf_prog_array *effective;
+	bool all_struct_ops = false;
 	int cnt, ret = 0, i;
 	int total_cnt = 0;
 	u64 revision = 0;
@@ -1556,10 +1557,17 @@ static int __cgroup_bpf_query(struct cgroup *cgrp, const union bpf_attr *attr,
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
@@ -1578,6 +1586,8 @@ static int __cgroup_bpf_query(struct cgroup *cgrp, const union bpf_attr *attr,
 	}
 
 	for (atype = from_atype; atype <= to_atype; atype++) {
+		if (all_struct_ops && !cgroup_struct_ops[atype].type_id)
+			continue;
 		if (effective_query) {
 			effective = rcu_dereference_protected(cgrp->bpf.effective[atype],
 							      cgroup_bpf_held());
@@ -1608,6 +1618,8 @@ static int __cgroup_bpf_query(struct cgroup *cgrp, const union bpf_attr *attr,
 	}
 
 	for (atype = from_atype; atype <= to_atype && total_cnt; atype++) {
+		if (all_struct_ops && !cgroup_struct_ops[atype].type_id)
+			continue;
 		if (effective_query) {
 			effective = rcu_dereference_protected(cgrp->bpf.effective[atype],
 							      cgroup_bpf_held());
-- 
2.43.0

