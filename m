Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796992518;
	b=n/M4q5BhDEvjmjKdMts5GQ0cyHNs5mi4poIcb73GbdjYi6vWBZHtSzIxy0Oe8BO0hw8u
	 CCm0GKwMtVre+mhuwU+ONvfrDPFxfZVPqObwYy0oBk0ANhXUDSzrg99gKNyFHFHkuZ7zD
	 BSylQ+G9L+DlpIo9Atqm0zOnj5yKSYa4hhIGXNjERYEvzUeFvMnj2KNNDozXvfTjbjF7M
	 JPe+xfF95Wdso8DuAi3uOZ/cIBuTPFhuFysGkYbsmfMS5Xcf5yV/P+D3A7BOlmYvmVb6e
	 Pa5UrVdgGqheAACXuZM49L6730GEH0dzFDRkplT76P9NHcs1O2pWqE/F66LbM3MGAdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796992518;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=HrZnvxdOK2XWJ0Fsl21tx18WX5fj51lkVjFEZorqHhg=;
	b=ZeqnRZ9tvYAHba8ZNB2Mmac67rXmUH81M+lLm3qDN1t/IwDKUXxDzYMDzU4S99MYaIhK
	 CVZ+f7JUD/1OONxkF6mxWAczwEZ4gnR4U1NM0eDWZePqpU8AB/CMh6E8ZeibCewW4wQFW
	 +R6LEvixUAXl++diD8Hw8Zlom8TfFZxQDZzSX0bBLbP5F0I/JORygjkFms1jNfwzpsEie
	 H164G9aHC/8W2nCWfC7kQhX13sGhmDtsL+S8vpAulasghs3U+mmZZgf2ISJptppCIfIRD
	 wMYzmzWzubTdoFTg606VAZf5Wq1UT2a0S/xXyB43xc3LAep6cjVgD4umPCK56QgOsug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=blackwall.org;
	spf=none smtp.mailfrom=blackwall.org;
	dkim=pass header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=TeZ14dTo;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9339606A6B4
	for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 12:35:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9339606A6B4
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=blackwall.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=blackwall.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=TeZ14dTo
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bc2532ec42so7167705e9.1
        for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 04:35:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blackwall.org; s=google; t=1796992516; x=1797597316; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HrZnvxdOK2XWJ0Fsl21tx18WX5fj51lkVjFEZorqHhg=;
        b=TeZ14dTo8zEz0ZCkdDNwOHfhBpNUXfJVipvDFxo1pSIq88kz6sHeCSNm1HMS+FHJRE
         4xCIFiHYBXawT3uBeGlDsnTcSwqvl2ctirVq78EKwMPlH1A7V65LbKKpKdM1mcIhQMUj
         gPUfrdibbvL7GDo5rESm/WNXaRhejXNs9oScAEyzKByPnpkkYb94iqYHYRh+40OdVOkY
         Z5vW1jZcfjqjWKJqU6AT5iTrwycuBeVRye5AcGGNGbtBx1pageUpFEgtJK75PaK3w8q4
         kPSmMlP5UMoGEJoH4SfqEpm2wA5C+6lAwMEIr4QiY7R3U9WPRqgkD2nK05XvEfnMv9Zj
         0jQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796992516; x=1797597316;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HrZnvxdOK2XWJ0Fsl21tx18WX5fj51lkVjFEZorqHhg=;
        b=cqSo6ucJVM//YEk7/020zk/bWJ4C2XForJGQ4QJvZ6Zj0H5/TTm0DXwwS5SqL063gP
         A1WP/mH60yJAihJbNJvZl2f2LuVqpGQLgO/wWguMAh7hRAodQUDHGUoiFOYoOTOIrc5T
         WZSbwUppLaCvxxnVQfLSVWuVQqX4C6cKQONmqnll7d+DXqVIDVh60SZ/kGdavsYGviGf
         vP2rjFggN9lI7Jd2SGERgQgr3fui087fLMNlHfN2hQFIwYOUUHHYsJqjsYfabQC3EHBr
         n2euo0jzCNIGNAgGZRKMir0MmP/IMnjeiy4IYujTndEb72RAHotFYrmttcbjbtHxnTbR
         hH6w==
X-Gm-Message-State: APuU4Z/TFeAHOJiPF4CY/1gy95MocoFR+7zNHP2dreDt9ibpcrU8zDFj
	ntGF/N3Bj69qAOtjYp69ZJ115h4Mce7hrtvpMVn7wCliF5fHPrUt9zePRcQJBLJAnNU3PCbS2I4
	vkQP5saY=
X-Gm-Gg: AZFdTZeMCrjln2v8spndkkS/FviRFQMSyDPGQ0KMSbYlKk3HIQusNcPL+Vn7AkfKgfd
	d3X7C+h4zdBloY4W3zABXPaLSInLO1EmiZ9gvP1kfgGE0xM180e15PmLdV7BCQnN1NaYxR7mo+c
	tw65cangKPcYz3HCNg9O6/egfIKL7x1ihLArce82nni+HleN6/DmwwbYzEWQ+E/kLBaeviCEGyC
	BsujXPK7hVBH/5QuZ2iFM0gS4Z9juM+lCn+aBbw71UDM6HtfuM7jGoJy90mfSaNxwSQ0CE/JAQM
	vcuChRwPUPPfFSQGoUtqWtmPpqjWndJ/WJN6rpzhD1YGUxkNHATzGW+7HVD5iqpa/IcvRHz49x9
	T+JGH9Uu0niKGN3BQGEwAc0ZMJxzgvWbqIKiKX5w2QuaPRNvJIAD8l/SwbQf/TKa/WKU9psd2yf
	1BbCJhEKXlVq1nGnJxQUC1/iFOtWedItXz8oLLEXQauk9mnkmlXGEWKuWEeKhm6msGuvfrGzlIw
	UfkWhR2iV4WyFqdccFZYbzQN7m8MekVM9Ilzw/VaJ2Fh2zrn7RT0upkfPPx7CJnhxysGOqT8EXM
	CIS2ejxjPoTKkvWBHMf4q+Pi5/RLgWVOY/F1DtneiHuBpg1atco=
X-Received: by 2002:a05:600c:8b0e:b0:4bc:2bf9:ed2c with SMTP id 5b1f17b1804b1-4bc2bf9eeb5mr28133465e9.4.1796992516068;
        Fri, 11 Dec 2026 04:35:16 -0800 (PST)
Received: from localhost (78-154-14-127.ip.btc-net.bg. [78.154.14.127])
        by smtp.gmail.com with UTF8SMTPSA id ffacd0b85a97d-4e341f72807sm4892426f8f.30.2026.12.11.04.35.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 04:35:15 -0800 (PST)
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
Subject: [PATCH bpf-next 12/15] libbpf: support XDP multi links
Date: Fri, 11 Dec 2026 14:30:41 +0200
Message-ID: <20261211123044.4037985-13-razor@blackwall.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261211123044.4037985-1-razor@blackwall.org>
References: <20261211123044.4037985-1-razor@blackwall.org>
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
NULL opts or a zero mode with EINVAL. Placing the mode last in
bpf_xdp_multi_opts matches bpf_link_create_opts.

Signed-off-by: Nikolay Aleksandrov <razor@blackwall.org>
---
Notes to Sashiko:
 - A NULL prog with ifindex 0 dereferences prog->name in the warning.
   Same as bpf_program__attach_tcx(); libbpf attach APIs do not take
   NULL programs.
 - NULL opts pass mode 0, which the kernel rejects with EINVAL. The
   mode is required on purpose, as an XDP program carries no mode;
   documented in xdp-multi.rst.
 - No pr_warn() for mode 0; the kernel's EINVAL is deliberate and the
   mode requirement is documented in xdp-multi.rst.
 - expected_revision does not cover replacing the legacy program. By
   design: the revision guards multi link placement, and the legacy
   program sits at a fixed tail that cannot be a BPF_F_BEFORE or
   BPF_F_AFTER reference; documented in xdp-multi.rst.

 tools/lib/bpf/bpf.c      | 17 ++++++++++++
 tools/lib/bpf/bpf.h      |  6 +++++
 tools/lib/bpf/libbpf.c   | 57 ++++++++++++++++++++++++++++++++++++----
 tools/lib/bpf/libbpf.h   | 15 +++++++++++
 tools/lib/bpf/libbpf.map |  1 +
 5 files changed, 91 insertions(+), 5 deletions(-)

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
index dcda58ea9cb2..23993a222001 100644
--- a/tools/lib/bpf/bpf.h
+++ b/tools/lib/bpf/bpf.h
@@ -474,6 +474,12 @@ struct bpf_link_create_opts {
 			__u32 relative_id;
 			__u64 expected_revision;
 		} tcx;
+		struct {
+			__u32 relative_fd;
+			__u32 relative_id;
+			__u64 expected_revision;
+			__u32 mode;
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
index 56300be81016..23e310617cbf 100644
--- a/tools/lib/bpf/libbpf.h
+++ b/tools/lib/bpf/libbpf.h
@@ -973,6 +973,21 @@ LIBBPF_API struct bpf_link *
 bpf_program__attach_netkit(const struct bpf_program *prog, int ifindex,
 			   const struct bpf_netkit_opts *opts);
 
+struct bpf_xdp_multi_opts {
+	size_t sz;
+	__u32 flags;
+	__u32 relative_fd;
+	__u32 relative_id;
+	__u64 expected_revision;
+	__u32 mode;
+	size_t :0;
+};
+#define bpf_xdp_multi_opts__last_field mode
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

