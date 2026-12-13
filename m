Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797196438;
	b=ZHU0xAjT8KLD81MOyUPOFbPcLHeQjK6FqkVwDI4iCS13rpqlMrq2fuks4FuZvMnAV/dJ
	 FXnjRfgmxLZ4VLkC4iRcBZU3uYhmPzfSpulXcONIHDV4Z5M+ity8Z6leT1wy8j0vD7Mwc
	 KTziqnqh7KhQGGHeOieRPPQUATZF9w/adLbbJ2AjU7YQCcRf5UdOdRFquFVzhRYD8ROMK
	 OPCJO48PGAqiAGcR55fLiiLKwa1wsOba2CG4K7cahE2ct2UF4gLu1vny7O4xRy/IPsq3x
	 yktWM6lzzju/Z1XtMQF3/MxsuPQaKFRozoZrkzE8xCVhV02QmpyDAjX7lMhzAw7ia6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797196438;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=vtMhVx96l5qZE8lX0VhWw7oTq1TLgv0BKcQ1mp6nmyE=;
	b=WbS/XvLOPFN09Jt2/4Rd0BOP10cWkJri3eJoQQj7D6ptygIKscUMdgMaglnSoG+ZCHto
	 M6Bx+KpgmnLUNXo/FA1nJiODi1O7p15TQbThKOo+WvW9GVIX2sPANcmZiwtonoSdzXGfO
	 Tq21c/sN9Hl8XePdBv6vxGkVaQh3iPR3E7G/XQczRrgpKGaCRFCNgbSqE0R5eauLBMxd/
	 6CYsvon7nmcwKhxIXIh1mfyhL67zKVfS7glDO+d2dgX6IlDVRSbELxLbbVEwS4J2rDWRZ
	 Fy2A3udFH+XbFoV7OBcxsi5yG+zS/MhhFPcPFhBmZbEE8726fwvCcJRL++pKVk1WybA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=blackwall.org;
	spf=none smtp.mailfrom=blackwall.org;
	dkim=pass header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=PzRL6+BQ;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE7D8606A68E
	for <bpf@vger.kernel.org>; Sun, 13 Dec 2026 21:13:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE7D8606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=blackwall.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=blackwall.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=PzRL6+BQ
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4a2000d5fb1so13894405e9.1
        for <bpf@vger.kernel.org>; Sun, 13 Dec 2026 13:13:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blackwall.org; s=google; t=1797196436; x=1797801236; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vtMhVx96l5qZE8lX0VhWw7oTq1TLgv0BKcQ1mp6nmyE=;
        b=PzRL6+BQ8dgxqpwzbFJPMmH2mmzhB8z16R0YpClPT+6ZKEvSDcrAPJT7qcfBbCkTto
         gYJLVJ9fgllcjLrpIofG7LVNGgd8LoKL0Qf9zycaxLFo0CMDrZXBaDAIeqfBYkDsrV2V
         8DqNISjPp2WAsLP2PuxufCwnWj57a/1FsYseGwcKgTxeZ722fs5Mp3EpyIxadAaXnndD
         99o3mH77Ol8pCfq7kYZ2I1sOMY0hTUIB9SiKbkYPknW2N+zLnKz2oupT9UQVveU2+flS
         967XlqcUqiHLDoTCtk54EpGypmcGDMNpHl9194v44GFMY8ycIUQNdHS0vY3VqfjQzMjQ
         nQGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797196436; x=1797801236;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vtMhVx96l5qZE8lX0VhWw7oTq1TLgv0BKcQ1mp6nmyE=;
        b=2RhXzsnCWjyxQJg7Ivvvh62qlzglw5ro9ODQctO82c9ntHJ7dU24klYLKO46ws0fFp
         oSebQN/ukKsi2BEsVJ7IOQiinYrFRa2cWFaqItgGGEDbfaFwcpWOPgkBkPKuKhc5raBD
         yok42+HSqpZLKN5pb3yLDmwuNTcMlDy6crIAwsUeDzP4bZWyOpLSMg+f+5s9n3byLFYe
         2Jrk3R3s7ltQgkheOur8rI6LJWgrtGmQ4wgF6xoqS4CL65vUeeMsFmMN8sZS+uxiVW/O
         HAcG1QirZ9sHv+7JX0szN8+mt7p2qDIr7oO1ceURI9/BOfbBlv4mhBHA+CdYcyKowd5Z
         R8Yw==
X-Gm-Message-State: APuU4Z9h+1F8tWhOTJH4ElIvVPpdyOk3CW9OFRpNYIWfg3HX9/yFWt0y
	zGUjPNlMo5U1I5cYvQfC4KQwWWLxjMiYdnaqI/+w+97Z0CECEXheDFFeh1oVebP7+d9AVJ9fi+a
	GY9bZneY=
X-Gm-Gg: AZFdTZeq4FrYoBg6Fz54gn0OHxb1W9zy0BRWBcgfUMvQScADxooBtJ4ZLbe/vxJMkbJ
	r/RzYvj6p7+gb9BPBBVWTh3PgiJH1iizQF3Rku8limYja06FOexLVclsjOMGZN+EGsdfHvPYPqW
	5Xi2lz3gXC/LHsRoZ2h38Dr2MA+mZdSHyH1JWeqH4Ph83G7YJQ221ycRNDWHhqoHrI5Qn0nE9Wf
	auKve/c6vl9tXTIHZDJCBYSUtR27V/3OxisN2J2EGp3Jxi4SajXFeFJWEyCXFBATxzySKG9086z
	hxEXWfqtHB8R1I1pdRl1mMHRu39cGWQZJO6n658vznz/fvE6PWCqOcLHIE7OzStqP6QanIngzd1
	WyXu7SgpXQrccUZXJp1wKjXWIS8Bt8MBeysbRMLFlgB39DDYyv/YeourB0+Qy6LFVkR6INmfXvA
	CIgnE4WR5I7w3QbHnxv1Prre17Mv/9Rd06HTtX9m6fKo1rxJcQ8jkXOHK26pXthI5eC2FqQ1Y63
	3cvhEF5lt4yG8u+oqhOdaD3HN4Ty3IuFrnJv896R4anEY32Mo/4/CIbpjRpdbT3TxMY9YgGp3nt
	CYR8smPIfD0Zr2niJ0ID9rtnpEgYjrteC7Ozx0zn4A/tc3kVhwk=
X-Received: by 2002:a05:600c:a312:b0:4bc:39a6:e418 with SMTP id 5b1f17b1804b1-4bc39a6e5d1mr47994575e9.28.1797196436227;
        Sun, 13 Dec 2026 13:13:56 -0800 (PST)
Received: from localhost (78-154-14-127.ip.btc-net.bg. [78.154.14.127])
        by smtp.gmail.com with UTF8SMTPSA id 5b1f17b1804b1-4bd8000526bsm53901895e9.5.2026.12.13.13.13.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 13:13:55 -0800 (PST)
From: Nikolay Aleksandrov <razor@blackwall.org>
To: bpf@vger.kernel.org
Cc: Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Jakub Kicinski <kuba@kernel.org>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	Stanislav Fomichev <sdf@fomichev.me>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Mykola Lysenko <mykolal@meta.com>,
	Willem de Bruijn <willemb@google.com>,
	Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org,
	Nikolay Aleksandrov <razor@blackwall.org>
Subject: [PATCH bpf-next v2 09/12] libbpf: support XDP multi links
Date: Sun, 13 Dec 2026 23:13:31 +0200
Message-ID: <20261213211334.3483437-10-razor@blackwall.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261213211334.3483437-1-razor@blackwall.org>
References: <20261213211334.3483437-1-razor@blackwall.org>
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

Applications need a way to create XDP multi links without building
BPF_LINK_CREATE by hand, as bpf_program__attach_tcx() provides for tcx.
Add bpf_program__attach_xdp_multi() and pass the relative program or
link, expected revision and mode for BPF_XDP_INGRESS link creation.
Name the new attach type.

SEC("xdp") programs are loaded with expected_attach_type BPF_XDP, but a
multi link is created with BPF_XDP_INGRESS, so split
bpf_program_attach_fd() into bpf_program_attach_fd_type(), which takes
the attach type explicitly.

The mode is required. A tcx program gets its direction from its attach
type, but an XDP program carries no mode, so the caller passes
XDP_FLAGS_SKB_MODE or XDP_FLAGS_DRV_MODE in opts. The kernel rejects
NULL opts or a zero mode with EINVAL. Both bpf_xdp_multi_opts and
bpf_link_create_opts place the mode before expected_revision, as the
kernel attribute does, which leaves no padding in
bpf_xdp_multi_opts on LP64.

Signed-off-by: Nikolay Aleksandrov <razor@blackwall.org>
---
v2:
 - Place the mode before expected_revision, as in the kernel
   attribute, so bpf_xdp_multi_opts has no padding hole and no
   trailing padding after its last field on LP64 (sashiko)
 - Add the sz comment that the other libbpf opts structs carry (sashiko)

Notes to Sashiko:
 - A NULL prog with ifindex 0 dereferences prog->name in the warning.
   Same as bpf_program__attach_tcx(); libbpf attach APIs do not take
   NULL programs.
 - NULL opts pass mode 0, which the kernel rejects with EINVAL. The
   mode is required on purpose, as an XDP program carries no mode;
   documented in xdp-multi.rst (patch 12).
 - No pr_warn() for mode 0; the kernel's EINVAL is deliberate and the
   mode requirement is documented in xdp-multi.rst (patch 12).
 - expected_revision does not cover replacing the legacy program. By
   design: the revision guards multi link placement, and the legacy
   program sits at a fixed tail that cannot be a BPF_F_BEFORE or
   BPF_F_AFTER reference; documented in xdp-multi.rst (patch 12).
 - On 32-bit ABIs that align __u64 to 8 bytes a 4-byte hole stays
   before expected_revision in any field order; OPTS_VALID only checks
   the bytes after the last field.
 - bpf_xdp_multi_opts comments only sz, as bpf_tcx_opts and
   bpf_netkit_opts do; the required mode and its values are documented
   in xdp-multi.rst (patch 12).
---
 tools/lib/bpf/bpf.c      | 17 ++++++++++++
 tools/lib/bpf/bpf.h      |  6 +++++
 tools/lib/bpf/libbpf.c   | 57 ++++++++++++++++++++++++++++++++++++----
 tools/lib/bpf/libbpf.h   | 16 +++++++++++
 tools/lib/bpf/libbpf.map |  1 +
 5 files changed, 92 insertions(+), 5 deletions(-)

diff --git a/tools/lib/bpf/bpf.c b/tools/lib/bpf/bpf.c
index 363e997b327a..447f758497ea 100644
--- a/tools/lib/bpf/bpf.c
+++ b/tools/lib/bpf/bpf.c
@@ -953,6 +953,23 @@ int bpf_link_create(int prog_fd, int target_fd,
 		if (!OPTS_ZEROED(opts, tcx))
 			return libbpf_err(-EINVAL);
 		break;
+	case BPF_XDP_INGRESS:
+		relative_fd = OPTS_GET(opts, xdp.relative_fd, 0);
+		relative_id = OPTS_GET(opts, xdp.relative_id, 0);
+		if (relative_fd && relative_id)
+			return libbpf_err(-EINVAL);
+		if (relative_id) {
+			attr.link_create.xdp.relative_id = relative_id;
+			attr.link_create.flags |= BPF_F_ID;
+		} else {
+			attr.link_create.xdp.relative_fd = relative_fd;
+		}
+		attr.link_create.xdp.expected_revision =
+			OPTS_GET(opts, xdp.expected_revision, 0);
+		attr.link_create.xdp.mode = OPTS_GET(opts, xdp.mode, 0);
+		if (!OPTS_ZEROED(opts, xdp))
+			return libbpf_err(-EINVAL);
+		break;
 	case BPF_NETKIT_PRIMARY:
 	case BPF_NETKIT_PEER:
 		relative_fd = OPTS_GET(opts, netkit.relative_fd, 0);
diff --git a/tools/lib/bpf/bpf.h b/tools/lib/bpf/bpf.h
index dcda58ea9cb2..2af93be88f24 100644
--- a/tools/lib/bpf/bpf.h
+++ b/tools/lib/bpf/bpf.h
@@ -474,6 +474,12 @@ struct bpf_link_create_opts {
 			__u32 relative_id;
 			__u64 expected_revision;
 		} tcx;
+		struct {
+			__u32 relative_fd;
+			__u32 relative_id;
+			__u32 mode;
+			__u64 expected_revision;
+		} xdp;
 		struct {
 			__u32 relative_fd;
 			__u32 relative_id;
diff --git a/tools/lib/bpf/libbpf.c b/tools/lib/bpf/libbpf.c
index 11768129e5db..15507dab65d9 100644
--- a/tools/lib/bpf/libbpf.c
+++ b/tools/lib/bpf/libbpf.c
@@ -123,6 +123,7 @@ static const char * const attach_type_name[] = {
 	[BPF_XDP_DEVMAP]		= "xdp_devmap",
 	[BPF_XDP_CPUMAP]		= "xdp_cpumap",
 	[BPF_XDP]			= "xdp",
+	[BPF_XDP_INGRESS]		= "xdp_ingress",
 	[BPF_SK_REUSEPORT_SELECT]	= "sk_reuseport_select",
 	[BPF_SK_REUSEPORT_SELECT_OR_MIGRATE]	= "sk_reuseport_select_or_migrate",
 	[BPF_PERF_EVENT]		= "perf_event",
@@ -15050,11 +15051,11 @@ static int attach_lsm(const struct bpf_program *prog, long cookie, struct bpf_li
 }
 
 static struct bpf_link *
-bpf_program_attach_fd(const struct bpf_program *prog,
-		      int target_fd, const char *target_name,
-		      const struct bpf_link_create_opts *opts)
+bpf_program_attach_fd_type(const struct bpf_program *prog, int target_fd,
+			   const char *target_name,
+			   enum bpf_attach_type attach_type,
+			   const struct bpf_link_create_opts *opts)
 {
-	enum bpf_attach_type attach_type;
 	struct bpf_link *link;
 	int prog_fd, link_fd;
 
@@ -15069,7 +15070,6 @@ bpf_program_attach_fd(const struct bpf_program *prog,
 		return libbpf_err_ptr(-ENOMEM);
 	link->detach = &bpf_link__detach_fd;
 
-	attach_type = bpf_program__expected_attach_type(prog);
 	link_fd = bpf_link_create(prog_fd, target_fd, attach_type, opts);
 	if (link_fd < 0) {
 		link_fd = -errno;
@@ -15083,6 +15083,17 @@ bpf_program_attach_fd(const struct bpf_program *prog,
 	return link;
 }
 
+static struct bpf_link *
+bpf_program_attach_fd(const struct bpf_program *prog,
+		      int target_fd, const char *target_name,
+		      const struct bpf_link_create_opts *opts)
+{
+	enum bpf_attach_type type = bpf_program__expected_attach_type(prog);
+
+	return bpf_program_attach_fd_type(prog, target_fd, target_name, type,
+					  opts);
+}
+
 struct bpf_link *
 bpf_program__attach_cgroup(const struct bpf_program *prog, int cgroup_fd)
 {
@@ -15170,6 +15181,42 @@ bpf_program__attach_tcx(const struct bpf_program *prog, int ifindex,
 	return bpf_program_attach_fd(prog, ifindex, "tcx", &link_create_opts);
 }
 
+struct bpf_link *
+bpf_program__attach_xdp_multi(const struct bpf_program *prog, int ifindex,
+			      const struct bpf_xdp_multi_opts *opts)
+{
+	LIBBPF_OPTS(bpf_link_create_opts, link_create_opts);
+	__u32 relative_id;
+	int relative_fd;
+
+	if (!OPTS_VALID(opts, bpf_xdp_multi_opts))
+		return libbpf_err_ptr(-EINVAL);
+
+	relative_id = OPTS_GET(opts, relative_id, 0);
+	relative_fd = OPTS_GET(opts, relative_fd, 0);
+
+	if (!ifindex) {
+		pr_warn("prog '%s': target netdevice ifindex cannot be zero\n",
+			prog->name);
+		return libbpf_err_ptr(-EINVAL);
+	}
+	if (relative_fd && relative_id) {
+		pr_warn("prog '%s': relative_fd and relative_id cannot be set at the same time\n",
+			prog->name);
+		return libbpf_err_ptr(-EINVAL);
+	}
+
+	link_create_opts.xdp.expected_revision =
+		OPTS_GET(opts, expected_revision, 0);
+	link_create_opts.xdp.relative_fd = relative_fd;
+	link_create_opts.xdp.relative_id = relative_id;
+	link_create_opts.xdp.mode = OPTS_GET(opts, mode, 0);
+	link_create_opts.flags = OPTS_GET(opts, flags, 0);
+
+	return bpf_program_attach_fd_type(prog, ifindex, "xdp_multi",
+					  BPF_XDP_INGRESS, &link_create_opts);
+}
+
 struct bpf_link *
 bpf_program__attach_netkit(const struct bpf_program *prog, int ifindex,
 			   const struct bpf_netkit_opts *opts)
diff --git a/tools/lib/bpf/libbpf.h b/tools/lib/bpf/libbpf.h
index 56300be81016..bd0825b3172c 100644
--- a/tools/lib/bpf/libbpf.h
+++ b/tools/lib/bpf/libbpf.h
@@ -973,6 +973,22 @@ LIBBPF_API struct bpf_link *
 bpf_program__attach_netkit(const struct bpf_program *prog, int ifindex,
 			   const struct bpf_netkit_opts *opts);
 
+struct bpf_xdp_multi_opts {
+	/* size of this struct, for forward/backward compatibility */
+	size_t sz;
+	__u32 flags;
+	__u32 relative_fd;
+	__u32 relative_id;
+	__u32 mode;
+	__u64 expected_revision;
+	size_t :0;
+};
+#define bpf_xdp_multi_opts__last_field expected_revision
+
+LIBBPF_API struct bpf_link *
+bpf_program__attach_xdp_multi(const struct bpf_program *prog, int ifindex,
+			      const struct bpf_xdp_multi_opts *opts);
+
 struct bpf_cgroup_opts {
 	/* size of this struct, for forward/backward compatibility */
 	size_t sz;
diff --git a/tools/lib/bpf/libbpf.map b/tools/lib/bpf/libbpf.map
index 2f257707db6c..e666d942d87f 100644
--- a/tools/lib/bpf/libbpf.map
+++ b/tools/lib/bpf/libbpf.map
@@ -477,6 +477,7 @@ LIBBPF_1.8.0 {
 LIBBPF_1.9.0 {
 	global:
 		bpf_get_next_id_opts;
+		bpf_program__attach_xdp_multi;
 		bpf_program__load;
 		bpf_program__load_strategy;
 		bpf_program__set_load_strategy;
-- 
2.47.3

