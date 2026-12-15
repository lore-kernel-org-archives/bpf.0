Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.27
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797330091;
	b=nVxwWTfOhu1yf2i3pcr02sypFoRRUww6HApqtwb8hQhfnpincmuhSJbhzyFsK/ph8CtV
	 frCx/mvUonf0APNEi0xM3Qvqf7HPolN+aeHpN7y8yWsD13nDuMcauJYQVxvWlY5L6osjt
	 fWzNgMfC6uT7uTNXo2jfxUUfhCZxiGvy25mp6so3NNbtGr1ygf6lrY1p5h1BlRybZKjU8
	 BsN5ZxacNhBmuLgHEcTh4rVmYPmzFhqgE3Ns+XheOhh9ULc+ldNjp5Df6jLt1upLcXZ/M
	 KGnwwNjzH3D9m1427RqMFjqgHSO8NQkjA+h/3Jz9kwZy/6GRgpXg07esStoJ6jym3LA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797330091;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=wThq0Z/880t8upqtApDiXSCw12K/p3H/cU6r7wtHbKg=;
	b=UA/yc+rNu10FvGeRQNWbyWzJY08JCaaf+fMq/FpMczo6e7BVNMioPjj9mYdckaX3Mn2L
	 YdMSKUbwfJTiaENWl4qoRGCf1cYJMcCym5ID/vxYM3k3EDhXecImkrLdJfR/nBPPvMXbr
	 Go52Pwqx8um9IwD6OY3Gyh0zGQOByVR/WbXooW6fNEcSAOVY6fBamY54t6Cij2tnWzURt
	 nyRBbZFDGqQlDQBDPwYvnUZ4IckDZOSZmCrXNiQM7qkcKI8YHgmkiAY+XkSuh1Tyv8kRv
	 u7xoZuIzd12NtNEoMRFMD5bkHnhDgqQ8IiIqyI0epbNgt1fsz643gFyyXLJVvy/g7/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=uPmsjvwP;
	arc=none smtp.remote-ip=91.218.175.27
Received: from mta0.migadu.com (out-27.mta0.migadu.com [91.218.175.27])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88C9F606A321
	for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 10:21:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88C9F606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=uPmsjvwP
X-Envelope-To: bpf@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=7HLBVL+i8Phm8uEBhO6RlJP9FVuR+1/oi3nlCOYSeao=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797330088; v=1; x=1797934888;
 b=uPmsjvwPLhUTUqtBdHe5EMlS1MaFQIEvTsf2F9oMYU9RT3qAIqTL5J2VG2qI0bvEzaAw07yf
 SIABEX9M2+YKOADMqxOdTYHKRpipGgy1aMPoIpjbauunnV3WiWZg6UyKrE6Mi72UlF7EwVWaMp/
 AZiPNUrxZEKoMZpFrIOPt1UY=
X-Envelope-To: bpf@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 7e6827361c25d1a3;
	Tue, 15 Dec 2026 10:21:28 +0000
X-Mizu-Trace-ID: 7e6827361c25d1a3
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
Subject: [PATCH bpf-next 4/4] bpftool: Show struct_ops attached to a cgroup
Date: Tue, 15 Dec 2026 18:18:10 +0800
Message-ID: <20261215101923.12874-5-jiayuan.chen@linux.dev>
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

"bpftool cgroup show" and "bpftool cgroup tree" only walk a fixed list
of prog attach types, so a struct_ops map attached to a cgroup (e.g.
bpf_tcp_ops) never shows up. A cgroup with nothing but struct_ops
attached prints nothing at all.

Query BPF_STRUCT_OPS without a type_id to get the maps of all struct_ops
types, and print them after the progs using the same columns: the ID is
the map id, the attach type is struct_ops, the name is the map name and
the struct_ops type comes last. In JSON the key is "map_id" instead of
"id", since it is not a prog id.

Signed-off-by: Jiayuan Chen <jiayuan.chen@linux.dev>
---
 .../bpftool/Documentation/bpftool-cgroup.rst  |  4 +
 tools/bpf/bpftool/cgroup.c                    | 88 +++++++++++++++++++
 2 files changed, 92 insertions(+)

diff --git a/tools/bpf/bpftool/Documentation/bpftool-cgroup.rst b/tools/bpf/bpftool/Documentation/bpftool-cgroup.rst
index d1b8193dc576b..aaf4897315fa3 100644
--- a/tools/bpf/bpftool/Documentation/bpftool-cgroup.rst
+++ b/tools/bpf/bpftool/Documentation/bpftool-cgroup.rst
@@ -55,6 +55,10 @@ bpftool cgroup { show | list } *CGROUP* [effective]
     Output will start with program ID followed by attach type, attach flags and
     program name.
 
+    struct_ops maps attached to the cgroup are listed as well, with attach
+    type **struct_ops**. For those, the ID is the map ID, the name is the map
+    name, and the struct_ops type comes last.
+
     If **effective** is specified retrieve effective programs that will execute
     for events within a cgroup. This includes inherited along with attached
     ones.
diff --git a/tools/bpf/bpftool/cgroup.c b/tools/bpf/bpftool/cgroup.c
index fee1a260f6d1a..1f571fa597111 100644
--- a/tools/bpf/bpftool/cgroup.c
+++ b/tools/bpf/bpftool/cgroup.c
@@ -74,6 +74,8 @@ static const int cgroup_attach_types[] = {
 	"                        cgroup_sysctl | cgroup_getsockopt |\n" \
 	"                        cgroup_setsockopt | cgroup_inet_sock_release }"
 
+#define STRUCT_OPS_VALUE_PREFIX "bpf_struct_ops_"
+
 static unsigned int query_flags;
 static struct btf *btf_vmlinux;
 static __u32 btf_vmlinux_id;
@@ -284,6 +286,87 @@ static int count_attached_bpf_progs(int cgroup_fd, enum bpf_attach_type type)
 	return prog_cnt;
 }
 
+static const char *struct_ops_type_name(const struct bpf_map_info *info)
+{
+	__u32 id = info->btf_vmlinux_value_type_id;
+	const struct btf_type *t;
+
+	if (!btf_vmlinux || id >= btf__type_cnt(btf_vmlinux))
+		return "<unknown>";
+
+	t = btf__type_by_id(btf_vmlinux, id);
+	return btf__name_by_offset(btf_vmlinux, t->name_off) +
+	       strlen(STRUCT_OPS_VALUE_PREFIX);
+}
+
+static int show_struct_ops_map(__u32 id, __u32 attach_flags, int level)
+{
+	const char *attach_type_str = libbpf_bpf_attach_type_str(BPF_STRUCT_OPS);
+	struct bpf_map_info info = {};
+	__u32 info_len = sizeof(info);
+	char attach_flags_str[64];
+	int map_fd;
+
+	map_fd = bpf_map_get_fd_by_id(id);
+	if (map_fd < 0)
+		return -1;
+
+	if (bpf_map_get_info_by_fd(map_fd, &info, &info_len)) {
+		close(map_fd);
+		return -1;
+	}
+	close(map_fd);
+
+	if (json_output) {
+		jsonw_start_object(json_wtr);
+		jsonw_uint_field(json_wtr, "map_id", info.id);
+		jsonw_string_field(json_wtr, "attach_type", attach_type_str);
+		if (!(query_flags & BPF_F_QUERY_EFFECTIVE))
+			show_attach_flags_json(attach_flags);
+		jsonw_string_field(json_wtr, "name", info.name);
+		jsonw_string_field(json_wtr, "kernel_struct_ops",
+				   struct_ops_type_name(&info));
+		jsonw_end_object(json_wtr);
+	} else {
+		printf("%s%-8u %-15s", level ? "    " : "", info.id,
+		       attach_type_str);
+		if (query_flags & BPF_F_QUERY_EFFECTIVE)
+			printf(" %-15s", info.name);
+		else
+			printf(" %-17s %-15s",
+			       format_attach_flags(attach_flags, attach_flags_str,
+						   sizeof(attach_flags_str)),
+			       info.name);
+		printf(" %-15s\n", struct_ops_type_name(&info));
+	}
+
+	return 0;
+}
+
+/* Without a type_id the kernel returns the maps of all struct_ops types. */
+static void show_struct_ops(int cgroup_fd, int level)
+{
+	LIBBPF_OPTS(bpf_prog_query_opts, p);
+	__u32 attach_flags[1024] = {0};
+	__u32 map_ids[1024] = {0};
+	int saved_errno = errno;
+	__u32 iter;
+
+	p.query_flags = query_flags;
+	p.prog_cnt = ARRAY_SIZE(map_ids);
+	p.prog_ids = map_ids;
+	if (!(query_flags & BPF_F_QUERY_EFFECTIVE))
+		p.prog_attach_flags = attach_flags;
+
+	if (!bpf_prog_query_opts(cgroup_fd, BPF_STRUCT_OPS, &p)) {
+		for (iter = 0; iter < p.prog_cnt; iter++)
+			show_struct_ops_map(map_ids[iter], attach_flags[iter],
+					    level);
+	}
+
+	errno = saved_errno;
+}
+
 static int cgroup_has_attached_progs(int cgroup_fd)
 {
 	unsigned int i = 0;
@@ -301,6 +384,9 @@ static int cgroup_has_attached_progs(int cgroup_fd)
 		}
 	}
 
+	if (no_prog && count_attached_bpf_progs(cgroup_fd, BPF_STRUCT_OPS) > 0)
+		no_prog = false;
+
 	return no_prog ? 0 : 1;
 }
 
@@ -432,6 +518,7 @@ static int do_show(int argc, char **argv)
 		if (show_bpf_progs(cgroup_fd, cgroup_attach_types[i], 0) == 0)
 			ret = 0;
 	}
+	show_struct_ops(cgroup_fd, 0);
 
 	if (json_output)
 		jsonw_end_array(json_wtr);
@@ -492,6 +579,7 @@ static int do_show_tree_fn(const char *fpath, const struct stat *sb,
 
 	for (i = 0; i < ARRAY_SIZE(cgroup_attach_types); i++)
 		show_bpf_progs(cgroup_fd, cgroup_attach_types[i], ftw->level);
+	show_struct_ops(cgroup_fd, ftw->level);
 
 	if (errno == EINVAL)
 		/* Last attach type does not support query.
-- 
2.43.0

