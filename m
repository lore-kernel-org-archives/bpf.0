Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797514879;
	b=FxtOhfVOoXtgGASVKimB9Jlxwg5rmA2coSp08wpRk+QhA69JAPJ9waWkotKOZBikTtgr
	 /IGDjE7Bg1jv2uwTm1Z+fUcPQp5REPlNhnTLtG2pftHs5AofX3xLqjTuKSGif2F9ea6Ua
	 Gr2ESlzppZtppUTZEwv32slOwvZwBm43Ps9OqYv8GvrcaipVBht9vsQSbjkUHgA7+lRp5
	 6Y8zNbIycibyOucSdZoocW1//LCZTX0Q9YlSoM7TiOuR9XWVK+wVbejDYQs9xXkeFcgti
	 tptTcQ0CxeEfJjtMKLYdRlulW5SsGnShHeMtXHUDc/CWXZumA/w2quV2lnH0rwMpTdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797514879;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=VFGhBFzaJEB4KGcKmZQoOLohvgwzOxRlC7GHmsg/AB0=;
	b=Z0DiJo62D+9GMLLumF5W7mMijn13c2SMvlBXJNk5a/lVyDaQ2hObjDSDZ2kf/Sb6ibPe
	 xkiRTQkxHCzLB8CoyA05+QBtopWB5Jsn2huFMbxvUIYgP/UTDvKydDFzzqv+lxed8Vb66
	 53VxaZf4bb12PRiYJdP2843f5D5RuLkM6X9WoItZGHPiQLGaliJpOpzeCW/S/mmloDHPJ
	 WLBDuLxKoPwf39ZcON0F+HUEH0YVmaIQhu128TNCl9sK3hH0Zh42fSlHMJSdxOvEwcGFs
	 ff/cDMTgp1FppU7vDeUtdHf51mjDfK9ktw3n0gJpc3F2ginvPAbbvOtGExXQczRQ9ZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=blackwall.org;
	spf=none smtp.mailfrom=blackwall.org;
	dkim=pass header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=m6JABO8n;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99A42606A693
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 13:41:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99A42606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=blackwall.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=blackwall.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=m6JABO8n
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bc3442ac14so4998935e9.0
        for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 05:41:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blackwall.org; s=google; t=1797514877; x=1798119677; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VFGhBFzaJEB4KGcKmZQoOLohvgwzOxRlC7GHmsg/AB0=;
        b=m6JABO8nIkk7K5ciKlxNNzXFNLs5+G1C4m32EiKZ2gKA2wuahoSi5BhL9zwizDHDCO
         IbCPy+dSAEX/ac8hGSaFHgs7IEmiH9zuz3wsto5uAbIii/TWxLxzINHi3bBAcMcPuNSm
         0PO7/+CtlIPLHHB5SB3ZCfuBl4h8cZLUggW25R/ApjALqMAp32NXtbRwOMgFb79rv+CR
         8cyZUHyFSqNQpAjLfWdLzxf5kMqkUPTFlzOFN6vy5MyBROFpDYY1aX+ouIaTg2stWpvp
         NdmipNP2wUlWgzzQ1A544M/HVIDzsm6sB4zJ+BlvMGOxjSGCG8EL5QtERhxb/WZB798P
         A27w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797514877; x=1798119677;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VFGhBFzaJEB4KGcKmZQoOLohvgwzOxRlC7GHmsg/AB0=;
        b=MdKZmaapC/P4+JjKk8HsjK0SVo3DTukk3M1ORuw3lOVHZB6h2X5Q9NHnqFJXQ4Qfah
         UWGZ8VhNvikvGSaFmzvmrnPAOKQ6hpWPg5kWx0jhxxzNsZBZWJcJOzGQQ3aNlMyMHiO6
         Fj4nmAzE+C/CNqS7qD4Ik6p8UO8NRj34hDUF5yV9lirYdvP4aEMAsJx5XY6+JeU2IelG
         EGRbx4YceFt9pHB4P9/rYqrj47zLdvyWb8dnlP7Wel8TzhzBegfPXDxgEbB9G9IVev6d
         HwnGqYYzAevCCzn6aGI7HfvXmQmMS0TOxCHdtgBGfCX8zS/kwvGNwHw/JfLXpsHlgxs6
         SRbg==
X-Gm-Message-State: AB4q+uEi2fnih0sbEb5Js9+qUK/uxNUM5Qc/xopPngdmXLTv7wMzu6SK
	F+L4dXo/kWqvWZ2s1YX2CZU1AFjmp9Xhdhv/cqytAFQcAMEoeUgpM5/Ah0MjPmPbmuPQKRV18FO
	ncysz
X-Gm-Gg: AZFdTZe3CNbRZqZnNlnqtINgzmkn3V57qjMoZs6EuaDjl5nex00Ep5tYuzhrWEUn9Rc
	bHEfhJUzo9UyAlq/yBlVal2vJfB69uHoVX0AnqnxVDRRwq7IYQedEBjbAfT59S3ZYYJ93l8mBJQ
	RLBcIhbNLPPXk6YzyO/MaCqQBaxhWYUzeNCksj3nQ1VW/2FSENAx67Y8+zG5bKo5njRu9ZptCm7
	U9XufWqh6yDzJ1PAr2jwVzkfh/RTr238f6jdamEzbxIbeUmDHkmLqdFzGkVTIZ+tQ9PSsWCMAcW
	vN7mgqktaOAbjZx1tFRxvpWgYUmxq1eiThqnp3d0/xJXXwj3wItEBPKebranW/x5b72YQKQr7QP
	AeUmmsRyHIHJBE6Zt9koFe3UEG1lfeRRmqB3pgS8it585CvEsxCgnNPkQ11IZD9EJczvBwgDnp2
	2+AyIaF6XfKJeKbiHNOzb7kc9QCUabeHYn8Vk/M4mZRmlhSaUM3n6jkD5JQh8e/g6a1SUlxv0zc
	oKtbrrPCAPDwC9NVntn9//E3kBEIzRirWVre2wYRWhLDg0NDG9on599CFa4cL/0Mj+Fp1vGnaD8
	ffivg/a6VoGWtAFrJK3L+udOeAUSZHo4my+hJ7LWcWYopGTmKrqelAzqxjFlqbarlhL5GcfY
X-Received: by 2002:a05:600d:82f2:b0:4bc:1b81:ef5d with SMTP id 5b1f17b1804b1-4bd9e0fb4bdmr32387485e9.31.1797514877050;
        Thu, 17 Dec 2026 05:41:17 -0800 (PST)
Received: from localhost (78-154-14-127.ip.btc-net.bg. [78.154.14.127])
        by smtp.gmail.com with UTF8SMTPSA id 5b1f17b1804b1-4bd8bfd2898sm206796615e9.12.2026.12.17.05.41.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 05:41:16 -0800 (PST)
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
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	Nikolay Aleksandrov <razor@blackwall.org>
Subject: [PATCH bpf-next v3 09/12] libbpf: support XDP multi links
Date: Thu, 17 Dec 2026 15:40:59 +0200
Message-ID: <20261217134102.1002987-10-razor@blackwall.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261217134102.1002987-1-razor@blackwall.org>
References: <20261217134102.1002987-1-razor@blackwall.org>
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
XDP_FLAGS_SKB_MODE or XDP_FLAGS_DRV_MODE in opts. NULL opts leave the
mode zero, which the kernel rejects with EINVAL. Both bpf_xdp_multi_opts
and bpf_link_create_opts place the mode before expected_revision, as the
kernel attribute does, which leaves no padding in bpf_xdp_multi_opts on
LP64.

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
 - NULL opts pass mode 0, which the kernel rejects with EINVAL, and
   there is no pr_warn() for it. The mode is required on purpose, as an
   XDP program carries no mode. bpf_xdp_multi_opts comments only sz, as
   bpf_tcx_opts and bpf_netkit_opts do; the required mode and its values
   are documented in xdp-multi.rst (patch 12).
 - expected_revision does not cover replacing the legacy program. By
   design: the revision guards multi link placement, and the legacy
   program sits at a fixed tail that cannot be a BPF_F_BEFORE or
   BPF_F_AFTER reference; documented in xdp-multi.rst (patch 12).
 - On 32-bit ABIs that align __u64 to 8 bytes the struct keeps 4
   bytes of padding in any field order, before expected_revision in
   this one; OPTS_VALID only checks the bytes after the last field.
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
index e9131190acf5..b7310adc4ff6 100644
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
@@ -15082,11 +15083,11 @@ static int attach_lsm(const struct bpf_program *prog, long cookie, struct bpf_li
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
 
@@ -15101,7 +15102,6 @@ bpf_program_attach_fd(const struct bpf_program *prog,
 		return libbpf_err_ptr(-ENOMEM);
 	link->detach = &bpf_link__detach_fd;
 
-	attach_type = bpf_program__expected_attach_type(prog);
 	link_fd = bpf_link_create(prog_fd, target_fd, attach_type, opts);
 	if (link_fd < 0) {
 		link_fd = -errno;
@@ -15115,6 +15115,17 @@ bpf_program_attach_fd(const struct bpf_program *prog,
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
@@ -15202,6 +15213,42 @@ bpf_program__attach_tcx(const struct bpf_program *prog, int ifindex,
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
index d91512dd521b..1436c6b7685a 100644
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

