Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797476636;
	b=5pwzqGG2o0nvTu4fLrGrm0/oGsbUCio8v0xv8OTE/tbArbc0aU/Z+4kSohHP95x9/bvx
	 4LRVTVfE7E0Z5FzHgObfctH1lgMB7XSCBSQxWxx491mN7CzK646vXjM8JqpumpXCM3j8D
	 YWok8K6cm3X4NdAOpSE/lzKXwRVrJJQTAfrRUdLaI58Omege1YvpUuBFJcqYN+7sdYQca
	 GSZI7stKetX6a+t1u5547lbztqU37ksHc3roPABr5/gT3kY3TbCTuqIQNGzmFI7v/iEeu
	 tpAudB9bJ4okMAsSC3ml77kATmBtZlgLx+tAvyWaV3pJKBVxlcZXFaAQVfmtW9PNNRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797476636;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=aeOn5r+fzK0Hc2UdHu5SNvhw7RYWYK0s8a9BE4adguQ=;
	b=B2l8rZFdx9UkROhGXZVlPeY5fF8bAASKJmG/VjfUQqFoFfbvYJL4O0aNiEDjmw2KWg42
	 7AwvIkyOcDJ9J8sHM+PTpbZ1xxkjEdz1BfGItSApIRJsP8kkn4wOrQr53uLXD8vQQxQ7l
	 GI8sfAAsmwOxJK1R3R1bILImZGqCeTf0ojNON2xRlV0lnQRts0H+v0jLYU75LAwgJCJ8M
	 9uyAgapUnZW3snQZwv8DXMnLSYDp/8WnJ6YFibQorLjY2PX/kjZlbZzZI5e9PiVpzqKrL
	 a1c4G7blOOfiywr5WD2uhwsfchZfs+erL0+W/jQVMVhGvd5gcc5n0jITImjactfis2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UnNUNMp+;
	arc=none smtp.remote-ip=209.85.221.169
Received: from mail-vk1-f169.google.com (mail-vk1-f169.google.com [209.85.221.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D707C606A31D
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 03:03:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D707C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UnNUNMp+
Received: by mail-vk1-f169.google.com with SMTP id 71dfb90a1353d-5f17c7bea8bso127920e0c.3
        for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 19:03:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797476635; x=1798081435; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=aeOn5r+fzK0Hc2UdHu5SNvhw7RYWYK0s8a9BE4adguQ=;
        b=UnNUNMp+zcDLfBCwc/CBtKQctnSZXlF2A1RdwgZsawFYKXRZFEqBUUw4cgCmlmrOLk
         GOrnKEhubsBbuhy1Z86JAEa8QwSfFyYNDOBnpVdTQB4RX/dpa4t5wts+EaCeMrQO4MP3
         Abe6Ky/SEQajBNfHNJItNTw3MfvALtFDTxg2eDP2mhFsqDSkVxSm85mSjF0YJR+3iCUl
         q8N+cgCUyt2yXpYPx4s68NH04saHln2LX96/azE46STMyN1TnmZ8Im1oplixQ+5B+/6W
         O0UgrIMQwZyPU8hq5VFHiKgNAoPLlbigbY5XPpRolMA3sNwME4B8DVD5uadsA97cWZ4G
         i+OQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797476635; x=1798081435;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aeOn5r+fzK0Hc2UdHu5SNvhw7RYWYK0s8a9BE4adguQ=;
        b=2JxuSZxBPlf69SrZTrKlkmhw58icE+IoXvJMMlfk+r4I1bf/t9wPPee4iCUrU86xvM
         ZvXt0KXU1WnjnEIc6q7fGH+gv9KS0/R1QbIbMKB93Y+WxwEa7bWHQ3CVMTGdRPSe2xmL
         NHRCHJGzpQsLnkMa1R0m9SSXeHhmP2z+Ouc9Mnj/k8oyBVDnoNU1pxn5BNQmqLg54JPv
         SwliPDy6CsUm+s03GoPOSPF1h2XbMrvpAUGiQQCYQqSaMKtgm2pbfbvaeS9HzUAHeUd3
         YV/LgCIbH8TJLOjf1+hwvn8FKu919fnbdJHlYbA937mQJCXpiwcFMFROOgO1bWi9mYSQ
         G5Ag==
X-Forwarded-Encrypted: i=1; AL+hErHxW/XFui9kSIxjWK3YHHhyDluujVkCZEA8zVDm/NEHwdf2fcUa4d6zBS4UToZjrIaYmPI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHdzrUI+cEsRINaeOS1e4QiweO763fAWWewyfwuKoewcfUOlP3I
	vPAULcSlNvvFd0hni/zqq7fRbhWNLPCM9pyM59s7EtFsW/zAfpOuCX0v
X-Gm-Gg: AZFdTZdGJJ1OcLQSBhGd0xXnPGmTO50oKF9NOY9LJ8eVZ7OkYJUI6NAFw10PSBGSQn9
	KOnqJphCvAJ63hWwEkjzEowCZoAMjhh9ZTXUn4WVWp2e7lXLzYIiTUD8j6i+WYGPcefKJgdN3q0
	v000829tOdiNnMMV5FkFwkDP5ja0Ju/1F6qNgyskcuYRIaKcFvP4u7LIfDme4wAEqhvSk6aaG65
	ChCbMx41tD1oyHUS6jO3qiChNr9ZqSPUDNK93F8f4cipjP6slRddQTfhp0k61ukcKkDdzOROhAD
	yyZudssxAHKv3OQL2o80m336p5IosVD1wC3qs/ooXDzKNB3e2eLCkhsISnacqW/bwKKDATMAkOi
	o+fD62tFviTq8pIWpDwsBiosYuKcl/tvOYISSQKM7hHwpkrtPMulXxkPfADgqkQDFItplIk/T57
	7A/yzW+Q6wD4Pat9wAqvFNjYtP1RdXJ96CI1dl5txVMFIi5Ea3gt2VGH3IL8MGShzGs1OkzPBhP
	Q7/tNX+f/u4p2UFoq0weFRHimcFibntME+BeDwQKBSeeLHOfGaHDGrMwvARXH41mOBaxn/E0f35
	QMpyLNe5ql9fSDWfZOC75Vsmluqrp4089tq4iRj10fef5ic8vJu+L7sqVt+DKlGryInOLY1QYMV
	6uKKLkQNFdSeNSnii+myu8XAhTJ6SKJU2vT7gkpnng6gx67BAWGv+e8QyxVstO95NY+Arp7+j4+
	Ev
X-Received: by 2002:a05:6122:3a06:b0:5f0:5036:2fe3 with SMTP id 71dfb90a1353d-5f1bfaaea88mr157519e0c.1.1797476634519;
        Wed, 16 Dec 2026 19:03:54 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1a1ae88d0sm2027892e0c.4.2026.12.16.19.03.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 19:03:53 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Wed, 16 Dec 2026 19:03:49 -0800
Message-Id: <DNMOABT0RT0X.1576OWVK4RBVG@gmail.com>
Cc: "Daniel Borkmann" <daniel@iogearbox.net>, "Andrii Nakryiko"
 <andrii@kernel.org>, "Eduard Zingerman" <eddyz87@gmail.com>, "Kumar
 Kartikeya Dwivedi" <memxor@gmail.com>, "Martin KaFai Lau"
 <martin.lau@linux.dev>, "Song Liu" <song@kernel.org>, "Yonghong Song"
 <yonghong.song@linux.dev>, "Jiri Olsa" <jolsa@kernel.org>, "Emil
 Tsalapatis" <emil@etsalapatis.com>, "Ihor Solodrai"
 <ihor.solodrai@linux.dev>, "Quentin Monnet" <qmo@kernel.org>, "Shuah Khan"
 <shuah@kernel.org>, "Hui Su" <sh_def@163.com>, "Amery Hung"
 <ameryhung@gmail.com>, <linux-kselftest@vger.kernel.org>
Subject: Re: [PATCH bpf-next v2 4/4] bpftool: Show struct_ops attached to a
 cgroup
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Jiayuan Chen" <jiayuan.chen@linux.dev>, <bpf@vger.kernel.org>
In-Reply-To: <20261217015817.189369-5-jiayuan.chen@linux.dev>
References: <20261217015817.189369-1-jiayuan.chen@linux.dev> <20261217015817.189369-5-jiayuan.chen@linux.dev>
Content-Transfer-Encoding: 8bit
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Wed, Dec 16, 2026 at 05:57 PM Jiayuan Chen <jiayuan.chen@linux.dev> wrote:
> +	map_fd = bpf_map_get_fd_by_id(id);
> +	if (map_fd < 0)
> +		return -1;

This hides a map that an LSM protects from writes:

  bpf_map_get_fd_by_id()
    bpf_get_file_flag(0)    O_RDWR
    bpf_map_new_fd()
      security_bpf_map()    denies FMODE_WRITE

"cgroup show" prints no row for it and exits with 0.
Use BPF_F_RDONLY, like "map show" does.

> +static void show_struct_ops(int cgroup_fd, int level)
> +{
> +	LIBBPF_OPTS(bpf_prog_query_opts, p);
> +	__u32 attach_flags[1024] = {0};
> +	__u32 map_ids[1024] = {0};
> +	int saved_errno = errno;

This repeats show_attached_bpf_progs() and show_effective_bpf_progs().
Like them, it prints nothing above 1024 ids.
Let's use those two. They pass type_id == 0 already.
Then no need for show_struct_ops(), saved_errno and the extra query in
cgroup_has_attached_progs().

The diff has all three changes and replaces this patch, except the doc.

diff --git a/tools/bpf/bpftool/cgroup.c b/tools/bpf/bpftool/cgroup.c
index fee1a26..8710eae 100644
--- a/tools/bpf/bpftool/cgroup.c
+++ b/tools/bpf/bpftool/cgroup.c
@@ -52,7 +52,8 @@ static const int cgroup_attach_types[] = {
 	BPF_CGROUP_SYSCTL,
 	BPF_CGROUP_GETSOCKOPT,
 	BPF_CGROUP_SETSOCKOPT,
-	BPF_LSM_CGROUP
+	BPF_LSM_CGROUP,
+	BPF_STRUCT_OPS,
 };
 
 #define HELP_SPEC_ATTACH_FLAGS						\
@@ -196,6 +197,51 @@ static void show_attach_flags_json(__u32 flags)
 	jsonw_end_array(json_wtr);
 }
 
+static int show_struct_ops_map(__u32 id, __u32 attach_flags, int level)
+{
+	const char *attach_type_str = libbpf_bpf_attach_type_str(BPF_STRUCT_OPS);
+	LIBBPF_OPTS(bpf_get_fd_by_id_opts, opts, .open_flags = BPF_F_RDONLY);
+	struct bpf_map_info info = {};
+	__u32 info_len = sizeof(info);
+	char attach_flags_str[64];
+	int map_fd;
+
+	map_fd = bpf_map_get_fd_by_id_opts(id, &opts);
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
+				   struct_ops_type_name(btf_vmlinux, &info));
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
+		printf(" %-15s\n", struct_ops_type_name(btf_vmlinux, &info));
+	}
+
+	return 0;
+}
+
 static int show_bpf_prog(int id, enum bpf_attach_type attach_type,
 			 __u32 attach_flags, int level)
 {
@@ -207,6 +253,9 @@ static int show_bpf_prog(int id, enum bpf_attach_type attach_type,
 	__u32 info_len = sizeof(info);
 	int prog_fd;
 
+	if (attach_type == BPF_STRUCT_OPS)
+		return show_struct_ops_map(id, attach_flags, level);
+
 	prog_fd = bpf_prog_get_fd_by_id(id);
 	if (prog_fd < 0)
 		return -1;
@@ -292,7 +341,8 @@ static int cgroup_has_attached_progs(int cgroup_fd)
 	for (i = 0; i < ARRAY_SIZE(cgroup_attach_types); i++) {
 		int count = count_attached_bpf_progs(cgroup_fd, cgroup_attach_types[i]);
 
-		if (count < 0 && errno != EINVAL)
+		/* 7.4 returns ENOENT for BPF_STRUCT_OPS without a type_id */
+		if (count < 0 && errno != EINVAL && errno != ENOENT)
 			return -1;
 
 		if (count > 0) {
diff --git a/tools/bpf/bpftool/main.h b/tools/bpf/bpftool/main.h
index b1eb4b5..3198b6c 100644
--- a/tools/bpf/bpftool/main.h
+++ b/tools/bpf/bpftool/main.h
@@ -149,6 +149,8 @@ int cmd_select(const struct cmd *cmds, int argc, char **argv,
 #define MAX_PROG_FULL_NAME 128
 void get_prog_full_name(const struct bpf_prog_info *prog_info, int prog_fd,
 			char *name_buff, size_t buff_len);
+const char *struct_ops_type_name(const struct btf *kern_btf,
+				 const struct bpf_map_info *info);
 
 int get_fd_type(int fd);
 const char *get_fd_type_name(enum bpf_obj_type type);
diff --git a/tools/bpf/bpftool/struct_ops.c b/tools/bpf/bpftool/struct_ops.c
index 835e5e5..87ae6c2 100644
--- a/tools/bpf/bpftool/struct_ops.c
+++ b/tools/bpf/bpftool/struct_ops.c
@@ -38,23 +38,30 @@ static const struct btf *get_btf_vmlinux(void)
 	return btf_vmlinux;
 }
 
-static const char *get_kern_struct_ops_name(const struct bpf_map_info *info)
+const char *struct_ops_type_name(const struct btf *kern_btf,
+				 const struct bpf_map_info *info)
 {
-	const struct btf *kern_btf;
 	const struct btf_type *t;
 	const char *st_ops_name;
 
-	kern_btf = get_btf_vmlinux();
 	if (!kern_btf)
 		return "<btf_vmlinux_not_found>";
 
 	t = btf__type_by_id(kern_btf, info->btf_vmlinux_value_type_id);
+	if (!t) /* the type is in module BTF */
+		return "<unknown>";
+
 	st_ops_name = btf__name_by_offset(kern_btf, t->name_off);
 	st_ops_name += strlen(STRUCT_OPS_VALUE_PREFIX);
 
 	return st_ops_name;
 }
 
+static const char *get_kern_struct_ops_name(const struct bpf_map_info *info)
+{
+	return struct_ops_type_name(get_btf_vmlinux(), info);
+}
+
 static __s32 get_map_info_type_id(void)
 {
 	const struct btf *kern_btf;
@@ -372,6 +379,10 @@ static int __do_dump(int fd, const struct bpf_map_info *info, void *data,
 	 */
 	struct_ops_type = btf__type_by_id(kern_btf,
 					  info->btf_vmlinux_value_type_id);
+	if (!struct_ops_type) {
+		p_err("can't find the type of %s id %u", info->name, info->id);
+		return -1;
+	}
 	struct_ops_name = btf__name_by_offset(kern_btf,
 					      struct_ops_type->name_off);
 	value = calloc(1, info->value_size);
