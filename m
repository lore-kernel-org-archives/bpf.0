Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796246897;
	b=HpfDEbOi/yvUNd9kXqwPRi5fmdDBE98CnS3KNwiLAvOse99yzMGYnhiEptAGpDjIb6pL
	 Ze/yRvFf5dI7m9FCoDtNmciQCHOap6IJzA4PPq4iiBT9Q5szcSkLiGS8HPNAzG9c2BdP4
	 rfSdVCvkMhd07IkT83HF6kNk4A3I0OPfi1rp1FdxZtjU5tgQ7IyJgCRGSsESSKrKETe04
	 x5Vhf2XNTC7qVuP3fsM4LTkJ4zermDZ93qx6clRIwUctKIS8OhXERN8b0HaHLQpBECLO0
	 ZXCnw8gZfTPzSDj7wg/WG0xHCWUG+RX8NIHkaLPHca7ILPUDrt2+VqfROjxtgEhVEXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796246897;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=AzyF4eIl+1pHTwk/s2+PLcqwcwTRW7ofahAUfcXVr1w=;
	b=AmGsxSP21SGJnqhGy4Gzqrcvctqb7GuGQiwr4dC2iHdnJHnxbaNGCBvzomkjHA134PV3
	 6LMJ6EspUZT8h7UlXw6uS9tuxkh2SlBP+kfv9qpuw36xHcRWmEGXpBXemPWif9FVHBfgv
	 5ZB+b/h1rFprUmILtMu6tocDnYD+pW1qdH1hzPKYwZUmF9+Zu9qmIa57NDL5Nhd//omgJ
	 R5gXY0OlZqT27iG0JrAIVIdZk4WejFfUXD3+28WP10XwZTNE9Zk1e62buzRFB6xeZ7HBA
	 8hccbUoR46B/SIe0k4d7yPn0VcMgC18Il7E7MiN3b8pIk5tilXrg0dA4bBJbVP40kvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0ibsBC6B;
	arc=none smtp.remote-ip=209.85.210.182
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CA1D606A322
	for <bpf@vger.kernel.org>; Wed,  2 Dec 2026 21:28:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CA1D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0ibsBC6B
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8d9a1df134eso1403256b3a.2
        for <bpf@vger.kernel.org>; Wed, 02 Dec 2026 13:28:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796246896; x=1796851696; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AzyF4eIl+1pHTwk/s2+PLcqwcwTRW7ofahAUfcXVr1w=;
        b=0ibsBC6Br/8PKeFrKhK8ywqfxs3PxC/7l4bCP4ELX1LytY5U7/2ADMz9WvYHIPiOWv
         7pRovMF6xk8XGjGqmpafvSpvC9k8Oc0Ur45u/ikb+dh9HipszdvPu2vKpSXecXDf+1Ux
         E2mM5X8sva+GCF+0/YSo1I/fPcZQ2bPGgWTp6nrxldEj7y678ZxmgWtiQjdYmq7B8V7J
         +kjnGCbKKmklarKTLDJAHHWcKS0C2dh9DuHJLEZiHnn1yC5rHUYV1ugLPohb2/5gPKHX
         sqKjng0w0RKrGEx152IHoYyAObtENQQ27Tw8Q0n1fp0TmOy669zXOSG3tRo4CAf8zG31
         1F3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796246896; x=1796851696;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AzyF4eIl+1pHTwk/s2+PLcqwcwTRW7ofahAUfcXVr1w=;
        b=MKf3OqHNX6uNimdEzXq2LJTQa5zmWiCu/9p+RO1lw4wWcgZ2fly1wGc/dnvweokVnc
         Xe4tNHv39dyFBYAUykge8Wv2dq1y/LtWfQJ3acMpx/+gM2lbHSa1X0z1TunU2GBVGr9e
         p4ozGZcXYUQWmVG4+IZSO4bCNKdaeroYXCMOQc5rAp6ZnZOzXJZSKlysPQ8+Ex0s8BSO
         /V09WpXHvbt1DhDUZegBQ/LUo7+JY4jFwws1U8Wmw1n4XQxu1FJhaZMeK6wiBLhkZMQ3
         hyhXWvMfVYXSOrhZ16kbwDNqx+InY/KelvLbqAhQu25Tbfes9nUSmcyfxpEldDUTaqV6
         HgEw==
X-Gm-Message-State: APuU4Z8ybsZK066UbOWe+xJeHSrJt3qF2FJwVRNukbylEgmnIygLKvc2
	YFlSMfHJJYHUWD0ZJiUVAzNiL9sFpSKCnCDapyn6VR946zZ/zrIEChfl5xf76g==
X-Gm-Gg: AZFdTZcORUOQqgzezOm/c1VbqGVf3IitrI+3dlulcIIy/LJhgEUNQ3PnQWeLLs7w2Vs
	lnO0bVk1CAOigE/keA5HILOCSJA6J4Y81wanN8qDXPHaJkBokamzYGAVGVp7GIcgA8XtDF6KY0A
	52Q16XXyo106H5StwchRoJkD0d1o4LldfrytzNUm+jAhAJQOPHjzvlUVvzXeaZQT0eZvf9y4Jvs
	2CHlfwO6ot/Ir41QZrzGi/idIIXNJxfO1BHdFS9oU8B7T4qFgwhMNVFXfimqbJWnnb3XX+8ZuNE
	nl8Xsv1XvVNgVn4ECyq/ueo+dO3z9KYy+zCL/Jae2kvUg9DeVQ3YUBizHcv/61GrUJrFnz8FuGU
	5472T1V3Uo1Uer5uhz8KCFzEyIkHmDZfFhMPZA3A5ie8SDVbxnlQvjBz3PKGFN9Qymz+VMqes0D
	NO9A3s5plaaI1WaPhz9cdjJgao/I2bYnmGH19OLXPqfuF3BdHCPHvHDRAC8jc9KSqnQAblCYV94
	x8eKX7FNqfzkaZNr6rdHTaTVJnKZYy5kbcOXKfVhjkDT7qUmuKnOPogoWjBCca0EvB0Ia41bHuF
	tq8P4ZAMXF7M+W3LGvL+7S1rP2P+slmPpVeTBcJWL5wiya9Ls9Z/2r0J0Jzie01lXsHZ32lmpBA
	JVpLvzbUu0dSglbwkSY32sSr1bbQfY1MtwoOyMyOPC7AzQMgg9mKPoiXISjA5jCigNDTIFOvpow
	==
X-Received: by 2002:a05:6a20:6a03:b0:3eb:acc3:1a4e with SMTP id adf61e73a8af0-4014e25bbf2mr45565715637.82.1796246895384;
        Wed, 02 Dec 2026 13:28:15 -0800 (PST)
Received: from coder-ast-ast-dev-ml-0.tail2dda0.ts.net ([153.61.198.243])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde6cea770asm23263070a12.3.2026.12.02.13.28.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 13:28:15 -0800 (PST)
From: Alexei Starovoitov <alexei.starovoitov@gmail.com>
To: bpf@vger.kernel.org
Cc: daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com
Subject: [PATCH v2 bpf-next 5/7] libbpf, bpftool: Share subprogs between programs
Date: Wed,  2 Dec 2026 21:27:41 +0000
Message-ID: <20261202212743.647706-6-alexei.starovoitov@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261202212743.647706-1-alexei.starovoitov@gmail.com>
References: <20261202212743.647706-1-alexei.starovoitov@gmail.com>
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

From: Alexei Starovoitov <ast@kernel.org>

libbpf appends a copy of each called function to each main program.
Load the programs of one type and attach type, or of one struct_ops map,
that call the same functions together, with one copy. It's on by default.
A program with BPF_PROG_LOAD_STRATEGY_MANUAL keeps its copies.

Each program is relocated with its copies as before. At load time merge
the images and try that first. When the kernel has no entries, or rejects
the load, load the programs one by one. When a log level is set, print
the verifier log of the rejected load as a debug message.

What users can see: an extension cannot replace a shared function, and
a tracing program sees the calls of it from all programs. Programs that
share hold the maps of each other, have one associated struct_ops map and
one tag. Adjust three selftests that depend on copies.

A map that holds a program and is used by its sibling would never be
freed. So keep copies for cpumap and devmap programs, and for objects with
a BPF_F_PRESERVE_ELEMS map.

                        x86-64 code, bytes     verified insns
              progs     copies    shared       copies   shared
  scx_qmap       26     109732     50129        36855    36855
  scx_lavd       36     118101     68345        51763    54574
  scx_rusty      14      42107     25912        12697    12697
  scx_chaos      24      76758     57123        16299    16342
  scx_p2dq       23      56888     48299        12531    12531
  scx_layered    24      58401     52662        26795    26626

One copy takes less cache. 32 pairs of tasks ping-pong over pipes on
8 cpus. To evict the scheduler from the caches each task jumps through
1 MB or 2 MB of code per message, L2 is 1 MB. For hot cache it spins as
long as 1 MB takes. run_time_ns of all struct_ops programs per round trip,
copies -> shared:

              hot cache            1 MB of code         2 MB of code
  scx_lavd    2326 -> 2332  0 %    2940 -> 2812 -4 %    10075 -> 9133 -9 %
  scx_rusty   1476 -> 1469  0 %    1741 -> 1731 -1 %     5936 -> 5530 -7 %
  scx_p2dq    2014 -> 2006  0 %    2354 -> 2308 -2 %     7054 -> 6551 -7 %

Round trips per second change from 0 % to +2.8 %, noise is 3 %.

bpftool prints owner_prog_id, and finds the calls of an entry in dumps.

Signed-off-by: Alexei Starovoitov <ast@kernel.org>
---
 tools/bpf/bpftool/cfg.c                       |   4 +
 tools/bpf/bpftool/common.c                    |  26 +-
 tools/bpf/bpftool/prog.c                      |  37 +++
 tools/lib/bpf/bpf.c                           |  40 ++-
 tools/lib/bpf/bpf.h                           |   9 +-
 tools/lib/bpf/libbpf.c                        | 305 +++++++++++++++++-
 .../selftests/bpf/prog_tests/call_rcu.c       |   2 +-
 .../selftests/bpf/prog_tests/unwind_attach.c  |   4 +-
 .../selftests/bpf/progs/pro_epilogue.c        |   4 +-
 9 files changed, 406 insertions(+), 25 deletions(-)

diff --git a/tools/bpf/bpftool/cfg.c b/tools/bpf/bpftool/cfg.c
index e3785f9a697d..788109113d64 100644
--- a/tools/bpf/bpftool/cfg.c
+++ b/tools/bpf/bpftool/cfg.c
@@ -132,6 +132,7 @@ static bool cfg_partition_funcs(struct cfg *cfg, struct bpf_insn *cur,
 				struct bpf_insn *end)
 {
 	struct func_node *func, *last_func;
+	struct bpf_insn *start = cur;
 
 	func = cfg_append_func(cfg, cur);
 	if (!func)
@@ -142,6 +143,9 @@ static bool cfg_partition_funcs(struct cfg *cfg, struct bpf_insn *cur,
 			continue;
 		if (cur->src_reg != BPF_PSEUDO_CALL)
 			continue;
+		/* an entry calls functions of its owner */
+		if (cur + cur->off + 1 < start || cur + cur->off + 1 >= end)
+			continue;
 		func = cfg_append_func(cfg, cur + cur->off + 1);
 		if (!func)
 			return true;
diff --git a/tools/bpf/bpftool/common.c b/tools/bpf/bpftool/common.c
index ca5fa2f0bf9b..8af3e0b2ae91 100644
--- a/tools/bpf/bpftool/common.c
+++ b/tools/bpf/bpftool/common.c
@@ -860,6 +860,30 @@ print_all_levels(__maybe_unused enum libbpf_print_level level,
 	return vfprintf(stderr, format, args);
 }
 
+/* The owner of entries has their tag. Only the entries can be used. */
+static int drop_prog_owners(int *fds, int nb_fds)
+{
+	struct bpf_prog_info a, b;
+	__u32 len = sizeof(a);
+	int i, j;
+
+	for (i = 0; i < nb_fds; i++) {
+		memset(&a, 0, sizeof(a));
+		if (bpf_prog_get_info_by_fd(fds[i], &a, &len) || !a.owner_prog_id)
+			continue;
+		for (j = 0; j < nb_fds; j++) {
+			memset(&b, 0, sizeof(b));
+			if (bpf_prog_get_info_by_fd(fds[j], &b, &len) || b.id != a.owner_prog_id)
+				continue;
+			close(fds[j]);
+			memmove(fds + j, fds + j + 1, (--nb_fds - j) * sizeof(*fds));
+			i -= j < i;
+			break;
+		}
+	}
+	return nb_fds;
+}
+
 static int prog_fd_by_nametag(void *nametag, int **fds, bool tag)
 {
 	char prog_name[MAX_PROG_FULL_NAME];
@@ -878,7 +902,7 @@ static int prog_fd_by_nametag(void *nametag, int **fds, bool tag)
 				p_err("%s", strerror(errno));
 				goto err_close_fds;
 			}
-			return nb_fds;
+			return drop_prog_owners(*fds, nb_fds);
 		}
 
 		fd = bpf_prog_get_fd_by_id(id);
diff --git a/tools/bpf/bpftool/prog.c b/tools/bpf/bpftool/prog.c
index 15efc6eebffb..1d048f194ba0 100644
--- a/tools/bpf/bpftool/prog.c
+++ b/tools/bpf/bpftool/prog.c
@@ -483,6 +483,9 @@ static void print_prog_json(struct bpf_prog_info *info, int fd, bool orphaned)
 	if (info->btf_id)
 		jsonw_int_field(json_wtr, "btf_id", info->btf_id);
 
+	if (info->owner_prog_id)
+		jsonw_uint_field(json_wtr, "owner_prog_id", info->owner_prog_id);
+
 	if (!hashmap__empty(prog_table)) {
 		struct hashmap_entry *entry;
 
@@ -572,6 +575,9 @@ static void print_prog_plain(struct bpf_prog_info *info, int fd, bool orphaned)
 	if (info->btf_id)
 		printf("\n\tbtf_id %u", info->btf_id);
 
+	if (info->owner_prog_id)
+		printf("\n\towner_prog_id %u", info->owner_prog_id);
+
 	emit_obj_refs_plain(refs_table, info->id, "\n\tpids ");
 
 	printf("\n");
@@ -698,6 +704,28 @@ static int do_show(int argc, char **argv)
 	return err;
 }
 
+static int get_owner_info(__u32 id, struct bpf_prog_info *info, void **data)
+{
+	__u32 len = sizeof(*info), cnt;
+	int fd, err;
+
+	fd = bpf_prog_get_fd_by_id(id);
+	if (fd < 0)
+		return -1;
+
+	err = bpf_prog_get_info_by_fd(fd, info, &len);
+	cnt = info->nr_jited_ksyms;
+	*data = err ? NULL : calloc(cnt, sizeof(__u64));
+	if (*data) {
+		memset(info, 0, sizeof(*info));
+		info->nr_jited_ksyms = cnt;
+		info->jited_ksyms = ptr_to_u64(*data);
+		err = bpf_prog_get_info_by_fd(fd, info, &len);
+	}
+	close(fd);
+	return *data ? err : -1;
+}
+
 static int
 prog_dump(struct bpf_prog_info *info, enum dump_mode mode,
 	  char *filepath, bool opcodes, bool visual, bool linum)
@@ -853,9 +881,17 @@ prog_dump(struct bpf_prog_info *info, enum dump_mode mode,
 				goto exit_free;
 		}
 	} else {
+		struct bpf_prog_info owner = {};
+		void *data = NULL;
+
 		kernel_syms_load(&dd);
 		dd.nr_jited_ksyms = info->nr_jited_ksyms;
 		dd.jited_ksyms = u64_to_ptr(info->jited_ksyms);
+		/* it calls functions of its owner */
+		if (info->owner_prog_id && !get_owner_info(info->owner_prog_id, &owner, &data)) {
+			dd.nr_jited_ksyms = owner.nr_jited_ksyms;
+			dd.jited_ksyms = u64_to_ptr(owner.jited_ksyms);
+		}
 		dd.btf = btf;
 		dd.func_info = func_info;
 		dd.finfo_rec_size = info->func_info_rec_size;
@@ -868,6 +904,7 @@ prog_dump(struct bpf_prog_info *info, enum dump_mode mode,
 		else
 			dump_xlated_plain(&dd, buf, member_len, opcodes, linum);
 		kernel_syms_destroy(&dd);
+		free(data);
 	}
 
 	err = 0;
diff --git a/tools/lib/bpf/bpf.c b/tools/lib/bpf/bpf.c
index ad6b356cc48c..d61f1cd0585d 100644
--- a/tools/lib/bpf/bpf.c
+++ b/tools/lib/bpf/bpf.c
@@ -122,15 +122,45 @@ static inline int sys_bpf_fd(enum bpf_cmd cmd, union bpf_attr *attr,
 	return ensure_good_fd(fd);
 }
 
+/* All FDs of a load are good, or none is left */
+static int ensure_good_prog_fds(int fd, void *entries, __u32 cnt, size_t rec_size)
+{
+	struct bpf_prog_entry *entry;
+	int err;
+	__u32 i;
+
+	fd = ensure_good_fd(fd);
+	err = fd < 0 ? errno : 0;
+	for (i = 0; i < cnt && !err; i++) {
+		entry = entries + i * rec_size;
+		entry->prog_fd = ensure_good_fd(entry->prog_fd);
+		if ((int)entry->prog_fd < 0)
+			err = errno;
+	}
+	if (!err)
+		return fd;
+
+	for (i = 0; i < cnt; i++) {
+		entry = entries + i * rec_size;
+		close(entry->prog_fd);
+	}
+	close(fd);
+	errno = err;
+	return -1;
+}
+
 int sys_bpf_prog_load(union bpf_attr *attr, unsigned int size, int attempts)
 {
 	int fd;
 
 	do {
-		fd = sys_bpf_fd(BPF_PROG_LOAD, attr, size);
+		fd = sys_bpf(BPF_PROG_LOAD, attr, size);
 	} while (fd < 0 && errno == EAGAIN && --attempts > 0);
 
-	return fd;
+	if (fd < 0 || size < offsetofend(union bpf_attr, entry_rec_size))
+		return ensure_good_fd(fd);
+	return ensure_good_prog_fds(fd, (void *)(unsigned long)attr->entries, attr->entry_cnt,
+				    attr->entry_rec_size);
 }
 
 /* Probe whether kernel switched from memlock-based (RLIMIT_MEMLOCK) to
@@ -304,7 +334,7 @@ int bpf_prog_load(enum bpf_prog_type prog_type,
 		  const struct bpf_insn *insns, size_t insn_cnt,
 		  struct bpf_prog_load_opts *opts)
 {
-	const size_t attr_sz = offsetofend(union bpf_attr, keyring_id);
+	const size_t attr_sz = offsetofend(union bpf_attr, entry_rec_size);
 	void *finfo = NULL, *linfo = NULL;
 	const char *func_info, *line_info;
 	__u32 log_size, log_level, attach_prog_fd, attach_btf_obj_fd;
@@ -379,6 +409,10 @@ int bpf_prog_load(enum bpf_prog_type prog_type,
 	attr.fd_array = ptr_to_u64(OPTS_GET(opts, fd_array, NULL));
 	attr.fd_array_cnt = OPTS_GET(opts, fd_array_cnt, 0);
 
+	attr.entries = ptr_to_u64(OPTS_GET(opts, entries, NULL));
+	attr.entry_cnt = OPTS_GET(opts, entry_cnt, 0);
+	attr.entry_rec_size = OPTS_GET(opts, entry_rec_size, 0);
+
 	if (log_level) {
 		attr.log_buf = ptr_to_u64(log_buf);
 		attr.log_size = log_size;
diff --git a/tools/lib/bpf/bpf.h b/tools/lib/bpf/bpf.h
index 2ac143fd1102..afad5f491b05 100644
--- a/tools/lib/bpf/bpf.h
+++ b/tools/lib/bpf/bpf.h
@@ -83,6 +83,8 @@ LIBBPF_API int bpf_map_create(enum bpf_map_type map_type,
 			      __u32 max_entries,
 			      const struct bpf_map_create_opts *opts);
 
+struct bpf_prog_entry;
+
 struct bpf_prog_load_opts {
 	size_t sz; /* size of this struct for forward/backward compatibility */
 
@@ -128,9 +130,14 @@ struct bpf_prog_load_opts {
 
 	/* if set, provides the length of fd_array */
 	__u32 fd_array_cnt;
+
+	/* more main programs in the same insns, the kernel sets their prog_fd */
+	struct bpf_prog_entry *entries;
+	__u32 entry_cnt;
+	__u32 entry_rec_size;
 	size_t :0;
 };
-#define bpf_prog_load_opts__last_field fd_array_cnt
+#define bpf_prog_load_opts__last_field entry_rec_size
 
 LIBBPF_API int bpf_prog_load(enum bpf_prog_type prog_type,
 			     const char *prog_name, const char *license,
diff --git a/tools/lib/bpf/libbpf.c b/tools/lib/bpf/libbpf.c
index e66e848eb463..54bebd9215c3 100644
--- a/tools/lib/bpf/libbpf.c
+++ b/tools/lib/bpf/libbpf.c
@@ -521,6 +521,11 @@ struct bpf_program {
 
 	struct bpf_light_subprog *subprogs;
 	__u32 subprog_cnt;
+
+	bool can_share;
+	/* only in the image of many programs, see bpf_object_load_shared() */
+	struct bpf_prog_entry *entries;
+	__u32 entry_cnt;
 };
 
 struct bpf_struct_ops {
@@ -8688,6 +8693,25 @@ static int bpf_object__bind_arena(struct bpf_object *obj, struct bpf_program *pr
 	return 0;
 }
 
+static void bpf_object__bind_rodata(struct bpf_object *obj, struct bpf_program *prog, int prog_fd)
+{
+	struct bpf_map *map;
+
+	if (!obj->has_rodata || !kernel_supports(obj, FEAT_PROG_BIND_MAP))
+		return;
+
+	bpf_object__for_each_map(map, obj) {
+		if (map->libbpf_type != LIBBPF_MAP_RODATA)
+			continue;
+
+		if (bpf_prog_bind_map(prog_fd, map->fd, NULL)) {
+			pr_warn("prog '%s': failed to bind map '%s': %s\n",
+				prog->name, map->real_name, errstr(errno));
+			/* Don't fail hard if can't bind rodata. */
+		}
+	}
+}
+
 static int bpf_object_load_prog(struct bpf_object *obj, struct bpf_program *prog,
 				struct bpf_insn *insns, int insns_cnt,
 				const char *license, __u32 kern_version, int *prog_fd)
@@ -8747,6 +8771,9 @@ static int bpf_object_load_prog(struct bpf_object *obj, struct bpf_program *prog
 	}
 	load_attr.log_level = log_level;
 	load_attr.prog_flags = prog->prog_flags;
+	load_attr.entries = prog->entries;
+	load_attr.entry_cnt = prog->entry_cnt;
+	load_attr.entry_rec_size = prog->entry_cnt ? sizeof(*prog->entries) : 0;
 	load_attr.fd_array = obj->fd_array;
 	err = bpf_object__bind_arena(obj, prog, &load_attr);
 	if (err)
@@ -8815,28 +8842,16 @@ static int bpf_object_load_prog(struct bpf_object *obj, struct bpf_program *prog
 				 prog->name, log_buf);
 		}
 
-		if (obj->has_rodata && kernel_supports(obj, FEAT_PROG_BIND_MAP)) {
-			struct bpf_map *map;
-			int i;
-
-			for (i = 0; i < obj->nr_maps; i++) {
-				map = &prog->obj->maps[i];
-				if (map->libbpf_type != LIBBPF_MAP_RODATA)
-					continue;
-
-				if (bpf_prog_bind_map(ret, map->fd, NULL)) {
-					pr_warn("prog '%s': failed to bind map '%s': %s\n",
-						prog->name, map->real_name, errstr(errno));
-					/* Don't fail hard if can't bind rodata. */
-				}
-			}
-		}
+		bpf_object__bind_rodata(obj, prog, ret);
 
 		*prog_fd = ret;
 		ret = 0;
 		goto out;
 	}
 
+	if (prog->entry_cnt && !load_attr.log_true_size)
+		goto out;
+
 	if (log_level == 0) {
 		log_level = 1;
 		goto retry_load;
@@ -8856,6 +8871,13 @@ static int bpf_object_load_prog(struct bpf_object *obj, struct bpf_program *prog
 	/* post-process verifier log to improve error descriptions */
 	fixup_verifier_log(prog, log_buf, log_buf_size);
 
+	/* the loads of the copies overwrite it */
+	if (prog->entry_cnt) {
+		pr_debug("prog '%s': -- BEGIN SHARED LOAD LOG --\n%s-- END SHARED LOAD LOG --\n",
+			 prog->name, log_buf);
+		goto out;
+	}
+
 	pr_warn("prog '%s': BPF program load failed: %s\n", prog->name, errstr(errno));
 	pr_perm_msg(ret);
 
@@ -9119,6 +9141,248 @@ static int bpf_program_record_relos(struct bpf_program *prog)
 	return 0;
 }
 
+/* The struct_ops map that has the program. NULL if there is none, or more than one. */
+static struct bpf_map *find_prog_st_ops_map(struct bpf_object *obj, struct bpf_program *prog)
+{
+	struct bpf_map *map, *found = NULL;
+	int i, vlen;
+
+	bpf_object__for_each_map(map, obj) {
+		if (!bpf_map__is_struct_ops(map) || !map->autocreate)
+			continue;
+		vlen = btf_vlen(btf__type_by_id(obj->btf, map->st_ops->type_id));
+		for (i = 0; i < vlen; i++) {
+			if (map->st_ops->progs[i] != prog)
+				continue;
+			if (found)
+				return NULL;
+			found = map;
+		}
+	}
+	return found;
+}
+
+static bool prog_can_share(struct bpf_object *obj, struct bpf_program *prog)
+{
+	const struct bpf_sec_def *def = prog->sec_def;
+	LIBBPF_OPTS(bpf_prog_load_opts, opts);
+	struct bpf_insn *insn = prog->insns;
+	struct reloc_desc *relo;
+	struct bpf_map *map;
+	size_t i;
+
+	if (!prog->subprog_cnt || !prog->func_info || prog->prog_ifindex ||
+	    prog->load_strategy != BPF_PROG_LOAD_STRATEGY_AUTO || prog->exception_cb_idx >= 0)
+		return false;
+	if (prog->type == BPF_PROG_TYPE_TRACING || prog->type == BPF_PROG_TYPE_LSM ||
+	    prog->type == BPF_PROG_TYPE_EXT)
+		return false;
+	if (prog->type == BPF_PROG_TYPE_STRUCT_OPS && !find_prog_st_ops_map(obj, prog))
+		return false;
+	/* It would hold the maps of all. A map that holds it until it's freed would never go. */
+	if (prog->type == BPF_PROG_TYPE_XDP && (prog->expected_attach_type == BPF_XDP_CPUMAP ||
+						prog->expected_attach_type == BPF_XDP_DEVMAP))
+		return false;
+	bpf_object__for_each_map(map, obj)
+		if (map->excl_prog == prog || (map->def.map_flags & BPF_F_PRESERVE_ELEMS))
+			return false;
+	for (i = 0; i < prog->insns_cnt; i++, insn++)
+		if (insn->code == (BPF_JMP | BPF_CALL) && !insn->src_reg &&
+		    (insn->imm == BPF_FUNC_tail_call || insn->imm == BPF_FUNC_override_return))
+			return false;
+	/* it has its own copy of the map with pointers to functions */
+	for (i = 0, relo = prog->reloc_desc; i < prog->nr_reloc && prog->has_callx; i++, relo++)
+		if (relo->type == RELO_DATA && obj->maps[relo->map_idx].func_ptr_cnt)
+			return false;
+	if (!def || !def->prog_prepare_load_fn)
+		return true;
+	/* Another callback can change anything. This one sets the attach type of USDT. */
+	return def->prog_prepare_load_fn == libbpf_prepare_prog_load &&
+	       !libbpf_prepare_prog_load(prog, &opts, def->cookie);
+}
+
+static struct bpf_program *prog_subprog(struct bpf_program *prog, int idx)
+{
+	return find_prog_by_sec_insn(prog->obj, prog->obj->efile.text_shndx,
+				     prog->subprogs[idx].sec_insn_off);
+}
+
+static bool prog_can_be_entry(struct bpf_program *first, struct bpf_program *prog)
+{
+	__u32 i, flags = prog->prog_flags ^ first->prog_flags;
+	struct bpf_object *obj = prog->obj;
+
+	if (prog->type != first->type || prog->log_level != first->log_level ||
+	    (prog->log_level && prog->log_buf != first->log_buf))
+		return false;
+	if (prog->type == BPF_PROG_TYPE_STRUCT_OPS) {
+		if ((flags & ~BPF_F_SLEEPABLE) ||
+		    find_prog_st_ops_map(obj, prog) != find_prog_st_ops_map(obj, first))
+			return false;
+	} else if (flags || prog->expected_attach_type != first->expected_attach_type) {
+		return false;
+	}
+	for (i = 0; i < prog->subprog_cnt; i++)
+		if (prog_subprog(prog, i)->sub_insn_off)
+			return true;
+	return false;
+}
+
+/* Records of func_info and line_info start with insn_off */
+static int append_btf_ext_info(void **dst, __u32 *dst_cnt, const void *src, __u32 src_cnt,
+			       __u32 rec_sz, __u32 from, __u32 to, __u32 off)
+{
+	__u32 i, cnt = 0, *rec;
+	void *tmp;
+
+	for (; src_cnt && *(__u32 *)src < from; src_cnt--)
+		src += rec_sz;
+	while (cnt < src_cnt && *(__u32 *)(src + cnt * rec_sz) < to)
+		cnt++;
+	if (!cnt)
+		return 0;
+	tmp = libbpf_reallocarray(*dst, *dst_cnt + cnt, rec_sz);
+	if (!tmp)
+		return -ENOMEM;
+	*dst = tmp;
+	rec = memcpy(tmp + *dst_cnt * rec_sz, src, cnt * rec_sz);
+	for (i = 0; i < cnt; i++, rec = (void *)rec + rec_sz)
+		*rec += off - from;
+	*dst_cnt += cnt;
+	return 0;
+}
+
+/* Copies function @func, insns [from, to) of @prog, to func->sub_insn_off of @img */
+static int append_shared_func(struct bpf_program *img, struct bpf_program *prog,
+			      struct bpf_program *func, size_t from, size_t to)
+{
+	size_t i, off = func->sub_insn_off;
+	struct bpf_insn *insn = img->insns + off;
+	struct reloc_desc relo;
+	int idx, tgt, err;
+
+	memcpy(insn, prog->insns + from, (to - from) * sizeof(*insn));
+	for (i = from; i < to; i++, insn++) {
+		if (!insn_is_subprog_call(insn) && !insn_is_pseudo_func(insn))
+			continue;
+		tgt = i + insn->imm + 1;
+		idx = find_subprog_idx(prog, tgt);
+		if (idx < 0)
+			return -EINVAL;
+		tgt += prog_subprog(prog, idx)->sub_insn_off - prog->subprogs[idx].sub_insn_off;
+		insn->imm = tgt - (insn - img->insns) - 1;
+	}
+	err = save_subprog_offsets(img, func);
+	for (i = 0; i < prog->nr_reloc && !err; i++) {
+		relo = prog->reloc_desc[i];
+		if (relo.type != RELO_INSN_ARRAY || relo.insn_idx < from || relo.insn_idx >= to)
+			continue;
+		relo.insn_idx += off - from;
+		err = create_jt_map(prog->obj, img, &relo);
+		img->insns[relo.insn_idx].imm = err;
+		err = min(err, 0);
+	}
+	err = err ?: append_btf_ext_info(&img->func_info, &img->func_info_cnt,
+					 prog->func_info, prog->func_info_cnt,
+					 prog->func_info_rec_size, from, to, off);
+	return err ?: append_btf_ext_info(&img->line_info, &img->line_info_cnt,
+					  prog->line_info, prog->line_info_cnt,
+					  prog->line_info_rec_size, from, to, off);
+}
+
+/* Appends @prog and the subprogs that @img does not have yet */
+static int append_shared_prog(struct bpf_program *img, struct bpf_program *prog)
+{
+	size_t old_cnt = img->insns_cnt, cnt = old_cnt + prog->subprogs[0].sub_insn_off, end;
+	struct bpf_program *subprog;
+	struct bpf_insn *insns;
+	int i, err;
+
+	prog->sub_insn_off = old_cnt;
+	for (i = 0; i < prog->subprog_cnt; i++) {
+		subprog = prog_subprog(prog, i);
+		if (subprog->sub_insn_off)
+			continue;
+		subprog->sub_insn_off = cnt;
+		cnt += subprog->insns_cnt;
+	}
+	insns = libbpf_reallocarray(img->insns, cnt, sizeof(*insns));
+	if (!insns)
+		return -ENOMEM;
+	img->insns = insns;
+	img->insns_cnt = cnt;
+
+	err = append_shared_func(img, prog, prog, 0, prog->subprogs[0].sub_insn_off);
+	for (i = 0; i < prog->subprog_cnt && !err; i++) {
+		subprog = prog_subprog(prog, i);
+		end = prog->subprogs[i].sub_insn_off + subprog->insns_cnt;
+		if (subprog->sub_insn_off > old_cnt)
+			err = append_shared_func(img, prog, subprog, end - subprog->insns_cnt, end);
+	}
+	return err;
+}
+
+/*
+ * Load @first and the programs that call the same functions with one copy of them.
+ * When it fails they are loaded one by one, each of them has all its code.
+ */
+static void bpf_object_load_shared(struct bpf_object *obj, struct bpf_program *first)
+{
+	struct bpf_program img = *first, *prog, **progs = NULL;
+	struct bpf_prog_entry *entry;
+	size_t jt_cnt = obj->jumptable_map_cnt;
+	__u32 i, cnt;
+	int err;
+
+	if (!first->can_share)
+		return;
+	first->can_share = false;
+	img.insns = img.func_info = img.line_info = img.subprogs = NULL;
+	img.insns_cnt = img.func_info_cnt = img.line_info_cnt = img.subprog_cnt = 0;
+	for (i = 0; i < obj->nr_programs; i++)
+		obj->programs[i].sub_insn_off = 0;
+
+	progs = calloc(obj->nr_programs, sizeof(*progs));
+	img.entries = calloc(obj->nr_programs, sizeof(*img.entries));
+	err = progs && img.entries ? append_shared_prog(&img, first) : -ENOMEM;
+	do {
+		cnt = img.entry_cnt;
+		bpf_object__for_each_program(prog, obj) {
+			if (err || !prog->can_share || !prog_can_be_entry(first, prog))
+				continue;
+			prog->can_share = false;
+			err = append_shared_prog(&img, prog);
+			progs[img.entry_cnt] = prog;
+			entry = &img.entries[img.entry_cnt++];
+			entry->insn_off = prog->sub_insn_off;
+			entry->prog_type = prog->type;
+			entry->prog_flags = prog->prog_flags | (obj->token_fd ? BPF_F_TOKEN_FD : 0);
+			entry->expected_attach_type = prog->expected_attach_type;
+			entry->attach_btf_id = prog->attach_btf_id;
+			entry->attach_btf_obj_fd = prog->attach_btf_obj_fd;
+			libbpf_strlcpy(entry->prog_name, prog->name, sizeof(entry->prog_name));
+		}
+	} while (cnt != img.entry_cnt);
+
+	if (!err && cnt)
+		err = bpf_object_load_prog(obj, &img, img.insns, img.insns_cnt,
+					   obj->license, obj->kern_version, &first->fd);
+	if (cnt)
+		pr_debug("prog '%s': load with %u entries: %s\n", first->name, cnt, errstr(err));
+	for (i = 0; i < cnt && !err; i++) {
+		progs[i]->fd = img.entries[i].prog_fd;
+		bpf_object__bind_rodata(obj, progs[i], progs[i]->fd);
+	}
+	while (obj->jumptable_map_cnt > jt_cnt)
+		close(obj->jumptable_maps[--obj->jumptable_map_cnt].fd);
+	free(progs);
+	free(img.entries);
+	free(img.insns);
+	free(img.func_info);
+	free(img.line_info);
+	free(img.subprogs);
+}
+
 static int
 bpf_object__load_progs(struct bpf_object *obj, int log_level)
 {
@@ -9126,6 +9390,9 @@ bpf_object__load_progs(struct bpf_object *obj, int log_level)
 	size_t i;
 	int err;
 
+	bpf_object__for_each_program(prog, obj)
+		prog->can_share = !obj->gen_loader && !log_level && prog_can_share(obj, prog);
+
 	for (i = 0; i < obj->nr_programs; i++) {
 		prog = &obj->programs[i];
 		if (prog_is_subprog(obj, prog))
@@ -9136,6 +9403,10 @@ bpf_object__load_progs(struct bpf_object *obj, int log_level)
 		}
 		prog->log_level |= log_level;
 
+		bpf_object_load_shared(obj, prog);
+		if (prog->fd >= 0)
+			continue;
+
 		if (obj->gen_loader)
 			bpf_program_record_relos(prog);
 
@@ -10767,6 +11038,8 @@ int bpf_program__set_insns(struct bpf_program *prog,
 
 	prog->insns = insns;
 	prog->insns_cnt = new_insn_cnt;
+	/* it's not known any more where they are */
+	prog->subprog_cnt = 0;
 	return 0;
 }
 
diff --git a/tools/testing/selftests/bpf/prog_tests/call_rcu.c b/tools/testing/selftests/bpf/prog_tests/call_rcu.c
index e4d271d43d87..fbd967ae63ed 100644
--- a/tools/testing/selftests/bpf/prog_tests/call_rcu.c
+++ b/tools/testing/selftests/bpf/prog_tests/call_rcu.c
@@ -115,7 +115,7 @@ static void test_call_rcu_teardown(void)
 	if (!ASSERT_OK(bpf_prog_get_info_by_fd(bpf_program__fd(skel->progs.arm), &pinfo, &len),
 		       "prog_info"))
 		goto out;
-	prog_id = pinfo.id;
+	prog_id = pinfo.owner_prog_id ?: pinfo.id;
 
 	len = sizeof(minfo);
 	if (!ASSERT_OK(bpf_map_get_info_by_fd(bpf_map__fd(skel->maps.bss), &minfo, &len),
diff --git a/tools/testing/selftests/bpf/prog_tests/unwind_attach.c b/tools/testing/selftests/bpf/prog_tests/unwind_attach.c
index 6e3733aef105..376f3a5709e4 100644
--- a/tools/testing/selftests/bpf/prog_tests/unwind_attach.c
+++ b/tools/testing/selftests/bpf/prog_tests/unwind_attach.c
@@ -83,7 +83,9 @@ void test_unwind_attach(void)
 						prog == tgt->progs.shared_pad ||
 						prog == tgt->progs.tail_call_in_subprog ||
 						prog == tgt->progs.exception_callback_unwinds);
-	err = verifier_unwind__load(tgt);
+	/* an extension cannot replace a shared function */
+	bpf_program__set_load_strategy(tgt->progs.shared_pad, BPF_PROG_LOAD_STRATEGY_MANUAL);
+	err = verifier_unwind__load(tgt) ?: bpf_program__load(tgt->progs.shared_pad);
 	if (err == -ENOTSUPP) {
 		printf("%s:SKIP:JIT does not support unwinding\n", __func__);
 		test__skip();
diff --git a/tools/testing/selftests/bpf/progs/pro_epilogue.c b/tools/testing/selftests/bpf/progs/pro_epilogue.c
index d97d6e07ef5c..6050f975623f 100644
--- a/tools/testing/selftests/bpf/progs/pro_epilogue.c
+++ b/tools/testing/selftests/bpf/progs/pro_epilogue.c
@@ -56,7 +56,7 @@ __xlated("1: r1 = *(u64 *)(r1 +0)")
 __xlated("2: r6 = r1")
 __xlated("3: call kernel-function")
 __xlated("4: r1 = r6")
-__xlated("5: call pc+")
+__xlated("5: call pc")
 /* epilogue */
 __xlated("6: r1 = *(u64 *)(r10 -8)")
 __xlated("7: r1 = *(u64 *)(r1 +0)")
@@ -94,7 +94,7 @@ __xlated("5: r1 = *(u64 *)(r1 +0)")
 __xlated("6: r6 = r1")
 __xlated("7: call kernel-function")
 __xlated("8: r1 = r6")
-__xlated("9: call pc+")
+__xlated("9: call pc")
 /* epilogue */
 __xlated("10: r1 = *(u64 *)(r10 -8)")
 __xlated("11: r1 = *(u64 *)(r1 +0)")
-- 
2.55.0

