Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.39
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797472748;
	b=r5jEbKfQvmn85Co24ya5x7mBGOhqwQHB2riUvQ90mQ7HPycTW6V0yNx3FnMwYkAHdMeO
	 DhSe7F6w1w5jxuLV7Og7BlXS8vGfgL9uLcz9uK6+Alx0vQgWw6BbtwfbiDsHPRU5UQLNk
	 Pp3C6fX6CpnpcLwmvkHC7myExbw9zwTjf5TqKNYQPaLo11pd5nJeJoalAgpBab13gVhZf
	 kXEjfIYWdgwlL3BfBZHqnV5A6iDl6EPmFA8p8Hwwgin6yjNPT3xkS4g1OGaiitRC/nTcJ
	 YChKkuZsNhHJ68BVs1Biycl3PvEmCPjlQ61yPX+0znpq/EY7T+YFGtU22XhchMapX1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797472748;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=OMuXBN8v9GB7m3szseNehzxhZLrlR8i+ef2HgS8/IOA=;
	b=LAOIh2S+uuUPp0ADVY76zi0PhGn7LGSLt1Agl26g+iqw9M0gYQoe4kX4w0T8xjcUbx9R
	 bRUrCgX01AtWm5eBRyhj61rkY2iv7fn6GrMZ6nqNFz2SNuMj32rOHJHtXLhVpDf/J3VGT
	 gXfjEzkN7/8ccz22EMBujhQ+qSqsUQhccSpVIKoCbizhHFifQsvdL5Np8oK92KTd5BptA
	 3pfn2hTarVqQDySRMUxpNe+epW/1SoJfWRhJ3HS/RP0W+wcvORt8AGofr73ICkarBPNoN
	 fI/2WMXhidvwywXPfnxY+1fQ2EXpLqWQPh+s75IF6vzvgdNGzndsq2mOfQArzGRtZTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=DKzJ5ELM;
	arc=none smtp.remote-ip=95.215.58.39
Received: from mta1.migadu.com (out-39.mta1.migadu.com [95.215.58.39])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5897A606A31D
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 01:59:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5897A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=DKzJ5ELM
X-Envelope-To: bpf@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=H559mdsIynONVRtg22lxPR+7rPGUJaPTBhe50hch2Zc=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797472745; v=1; x=1798077545;
 b=DKzJ5ELMqTO/PUVqrOJ9UGvDQG8hczYZJNdkUVAdoRqKHUwUuz6X+QCXEtWiWAPsQOqWvmyl
 1md1i5eJLGFtOAMlBERMEq/4J4NhAMnuip3FqaIaOAq9wF3pvX3pPosrEbzEb/EFJUI4IIei1oz
 uAh9y+Rgs3Eq8IOlMcg7qzBM=
X-Envelope-To: bpf@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id be766e05c7a18768;
	Thu, 17 Dec 2026 01:59:05 +0000
X-Mizu-Trace-ID: be766e05c7a18768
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
Subject: [PATCH bpf-next v2 1/4] bpftool: Show the cgroups a struct_ops is attached to
Date: Thu, 17 Dec 2026 09:57:01 +0800
Message-ID: <20261217015817.189369-2-jiayuan.chen@linux.dev>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261217015817.189369-1-jiayuan.chen@linux.dev>
References: <20261217015817.189369-1-jiayuan.chen@linux.dev>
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

"bpftool struct_ops show" lists the struct_ops maps but does not tell
where they are attached, so a map attached to a cgroup (e.g. bpf_tcp_ops)
looks the same as a global one, and there is no way to see which cgroup
it is on.

There is no way to get the cgroups from a map: the map info does not have
them, only the link info has both the map id and the cgroup id. So do
what "bpftool btf show" does for its prog and map ids: walk all the links
once to build a table first, then print the cgroup ids under each map.

Printing cgroup_id in "bpftool link show" would be simpler, but people
look at struct_ops, not links, to see what is running, so show it here.

Only the id is printed. Turning it into a path takes a lot more code,
and the id is the inode number of the cgroup directory, so find(1) can
do it.

  # bpftool struct_ops show
  6: cubic           tcp_congestion_ops
  26: tcp_ops1        bpf_tcp_ops
  	cgroup_id 2698
  27: tcp_ops2        bpf_tcp_ops
  	cgroup_id 2698

  # bpftool -j struct_ops show id 26
  [{"id":26,"name":"tcp_ops1","kernel_struct_ops":"bpf_tcp_ops","cgroup_ids":[2698]}]

  # find /sys/fs/cgroup -inum 2698
  /sys/fs/cgroup/demo

Signed-off-by: Jiayuan Chen <jiayuan.chen@linux.dev>
---
 .../Documentation/bpftool-struct_ops.rst      |  3 +-
 tools/bpf/bpftool/struct_ops.c                | 92 +++++++++++++++++++
 2 files changed, 94 insertions(+), 1 deletion(-)

diff --git a/tools/bpf/bpftool/Documentation/bpftool-struct_ops.rst b/tools/bpf/bpftool/Documentation/bpftool-struct_ops.rst
index e871b9539ac75..bc7c19da863ac 100644
--- a/tools/bpf/bpftool/Documentation/bpftool-struct_ops.rst
+++ b/tools/bpf/bpftool/Documentation/bpftool-struct_ops.rst
@@ -43,7 +43,8 @@ bpftool struct_ops { show | list } [*STRUCT_OPS_MAP*]
     system.
 
     Output will start with struct_ops map ID, followed by its map name and its
-    struct_ops's kernel type.
+    struct_ops's kernel type. If the struct_ops is attached to cgroups, their
+    IDs are listed as well.
 
 bpftool struct_ops dump [*STRUCT_OPS_MAP*]
     Dump details information about the struct_ops in the system. If
diff --git a/tools/bpf/bpftool/struct_ops.c b/tools/bpf/bpftool/struct_ops.c
index 835e5e561f7fc..05b6d1f85d343 100644
--- a/tools/bpf/bpftool/struct_ops.c
+++ b/tools/bpf/bpftool/struct_ops.c
@@ -3,6 +3,8 @@
 
 #include <errno.h>
 #include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
 #include <unistd.h>
 
 #include <linux/err.h>
@@ -16,6 +18,14 @@
 
 #define STRUCT_OPS_VALUE_PREFIX "bpf_struct_ops_"
 
+struct cgroup_attach {
+	__u64 cgroup_id;
+	__u32 map_id;
+};
+
+static struct cgroup_attach *cgroup_attachs;
+static unsigned int nr_cgroup_attachs;
+
 static const struct btf_type *map_info_type;
 static __u32 map_info_alloc_len;
 static struct btf *btf_vmlinux;
@@ -316,6 +326,81 @@ static struct res do_work_on_struct_ops(const char *search_type,
 	return do_search(search_term, func, data, wtr);
 }
 
+static void free_cgroup_attach_table(void)
+{
+	free(cgroup_attachs);
+	cgroup_attachs = NULL;
+	nr_cgroup_attachs = 0;
+}
+
+/*
+ * A struct_ops map does not know the cgroups it is attached to, its links
+ * do. Collect them from all struct_ops links.
+ */
+static int build_cgroup_attach_table(void)
+{
+	struct cgroup_attach *tmp;
+	struct bpf_link_info info;
+	__u32 len, id = 0;
+	int fd, err;
+
+	while (!bpf_link_get_next_id(id, &id)) {
+		fd = bpf_link_get_fd_by_id(id);
+		if (fd < 0)
+			continue;
+
+		memset(&info, 0, sizeof(info));
+		len = sizeof(info);
+		err = bpf_link_get_info_by_fd(fd, &info, &len);
+		close(fd);
+		if (err || info.type != BPF_LINK_TYPE_STRUCT_OPS ||
+		    !info.struct_ops.cgroup_id)
+			continue;
+
+		tmp = realloc(cgroup_attachs,
+			      (nr_cgroup_attachs + 1) * sizeof(*tmp));
+		if (!tmp) {
+			p_err("mem alloc failed");
+			free_cgroup_attach_table();
+			return -1;
+		}
+
+		cgroup_attachs = tmp;
+		cgroup_attachs[nr_cgroup_attachs].cgroup_id = info.struct_ops.cgroup_id;
+		cgroup_attachs[nr_cgroup_attachs].map_id = info.struct_ops.map_id;
+		nr_cgroup_attachs++;
+	}
+
+	return 0;
+}
+
+static void show_cgroups(__u32 map_id, struct json_writer *wtr)
+{
+	bool first = true;
+	unsigned int i;
+
+	for (i = 0; i < nr_cgroup_attachs; i++) {
+		if (cgroup_attachs[i].map_id != map_id)
+			continue;
+
+		if (!wtr) {
+			printf("\tcgroup_id %llu\n",
+			       (unsigned long long)cgroup_attachs[i].cgroup_id);
+			continue;
+		}
+
+		if (first) {
+			jsonw_name(wtr, "cgroup_ids");
+			jsonw_start_array(wtr);
+			first = false;
+		}
+		jsonw_lluint(wtr, cgroup_attachs[i].cgroup_id);
+	}
+
+	if (!first)
+		jsonw_end_array(wtr);
+}
+
 static int __do_show(int fd, const struct bpf_map_info *info, void *data,
 		     struct json_writer *wtr)
 {
@@ -325,10 +410,12 @@ static int __do_show(int fd, const struct bpf_map_info *info, void *data,
 		jsonw_string_field(wtr, "name", info->name);
 		jsonw_string_field(wtr, "kernel_struct_ops",
 				   get_kern_struct_ops_name(info));
+		show_cgroups(info->id, wtr);
 		jsonw_end_object(wtr);
 	} else {
 		printf("%u: %-15s %-32s\n", info->id, info->name,
 		       get_kern_struct_ops_name(info));
+		show_cgroups(info->id, NULL);
 	}
 
 	return 0;
@@ -347,9 +434,14 @@ static int do_show(int argc, char **argv)
 		search_term = GET_ARG();
 	}
 
+	if (build_cgroup_attach_table())
+		return -1;
+
 	res = do_work_on_struct_ops(search_type, search_term, __do_show,
 				    NULL, json_wtr);
 
+	free_cgroup_attach_table();
+
 	return cmd_retval(&res, !!search_term);
 }
 
-- 
2.43.0

