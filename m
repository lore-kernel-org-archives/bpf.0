Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796878163;
	b=oH0v8VZEWLchHqvIq9BRd/VW2uYDFeMvOCJJRBa9XAjy2N0AgT90xrkKZvP9WKzqk/r3
	 sdvwixHpeEp8JRCyG2Y1nA6sZJHY06LNiTaygxJyrDAC1IPnSEByg8T+2f1+ZqUBCByoY
	 Zyz4UUB032RVuIRFZ/9kZUcnAPOIpH1YdhUXX3W3o+IIx3OCvy9qzkBlqTWhBYfY280wV
	 Wm80p8DEiQ/cMEfaA7TlGgEUGiMV67X1mMb6eZZoTD9EJdBg1WIaJzNFCMFHyau6PNWB2
	 6OBEy1NcgyGHRskCm8Bu4uqWxFLXjiGqULxYqLRZ4FrU+I47aRveLxx0EftIozGilTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796878163;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=VbOq3aq8ncxfd/JElw9S3S/JdXVJVJYfwU5U9Abz8xI=;
	b=KIebd/lygzJfdwulEssHS8b21PE/FR9A7FNEKe5ZMfITGYLANVtouaTpBFHfV6jhOoCp
	 PUqNXiWdHxsiz2qqJOQoWqAFdWFhJU7m920Nj3g28e0xlKo9j09nonx+s1R9t8D1+d0jU
	 H7IrjeQtqfyRUgPlggLBF5sIQuqdL1vzMLY+SCcrHJ9zuTQQlctokR9I0ZHggh141LgFL
	 2lQPj7hVEiSI3GK9nxPB1r8REAPffI5z8s9eG7j3VvIZexskr1MYsYSwaw+Rrm5t+Awcr
	 X/O7KGKim+bVSydryZ8Comtbrrr+rtzCW5cPKAkrwO0KLki6SiZvXdG7Wa8zNI8zWCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lu7E+Mq6;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6125F606A327
	for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 04:49:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6125F606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lu7E+Mq6
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f02f04a426so15550335ad.1
        for <bpf@vger.kernel.org>; Wed, 09 Dec 2026 20:49:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796878163; x=1797482963; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VbOq3aq8ncxfd/JElw9S3S/JdXVJVJYfwU5U9Abz8xI=;
        b=lu7E+Mq6iqEVE/tdQHCx7MuyT5xrQBqdGki5je0ADiFdLTjQe+iaUG6Ph1/s4prDs5
         5x02pSLWVX2J1V3Cgm++wXLS5CkPw9UXHk+kv9gge+KGNgpJ40KpyKdsXAF1AdIWOzEJ
         JmFRjenpgaXjVSRPJX079Dxa2Yq62M84t2TlJBb52ZL9wRZjQvuNCAQ3x87QTGVp+EMV
         GW490n8VjEtb+yU95FIq/uR9GFeRQ7ulKqqVXcJONB9MDVT5qJIH+3P4J3DlCWeUPDmT
         04jO2fS3QOJ9+Id4GTdjqIWhMOP5T07DeN1jo6lFA+zvdkIz0CEpcrZX2XFel/+sfIAG
         cFVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796878163; x=1797482963;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VbOq3aq8ncxfd/JElw9S3S/JdXVJVJYfwU5U9Abz8xI=;
        b=xd2ofWxSCh6wyCGZcJ+diSGzcYGVJ4vBncoC4XyCt0MVli5FfCcI77jstReEUfa6yo
         3wJTqgJxrCPtOPNzPqobXL2hZ1VlWqWlENOXzpP9KEwZ4tQLW41d2UtTJn63UvgzXHwI
         slsU0jSptyHNiRKwHtdsBJjbLocos87uWj/bdP2t5tG9VsACKcsnoHr6p6d8nXs0o7xI
         LX+30Caa9JhllSa5M/JlBl1tHvibjezWTJ8gDt9zoYq0UEdkcdKRLxl9UoUtYXO3puYf
         yaXMwYODP3/rT3CYIlcG8zLMgiJ/FxzDdbL717LyVubTbFxgQg6JYQQpoDd/P7sApX6W
         s/iw==
X-Forwarded-Encrypted: i=1; AL+hErGJiLn89+Q8nV8U+VaXO6BPQ6GcpcOgtv+BdXMinE/PtCUZIEwZ7fmA6KWCdiXWiOzHbCA=@vger.kernel.org
X-Gm-Message-State: AB4q+uER519h9UawGYeQGdZ5JMLVwaTBZpYULsOQyAYbctmRT/G3hL1V
	In61ur2CfWyCc0xXcxEKK+/PGryOihz+TnYaLGHd60Un2+b1tgyVb2fB
X-Gm-Gg: AZFdTZdBj0/6qWBhZOMQWbKyR9Nak/GJwEroa0oHCTJrs+mMubR7hjRl/rZcPQrPmzJ
	C11NSBiS/C+uMyQkeJ3Aew2+DsbUlhuCRCBBl2GASz5TdzaX7/tQOEX+F0YEqISy+goya36tD6n
	tGgzLAp84D5Psfun5h80OwzAMh43xNlGghDlGwXql0wAAYxIZL75SZ+2boMY/hakhuedAtbSxaB
	z+bnh0U+XjtYzmNfVitsUSlv3YiiJbdjs9diXAXLR/gVLBzcygZ3TRfI5IVucyGHZsv+8QMbKU+
	hZo5vGqc2EperSJq5I35aL4eByZ15kD8oqeri3b0vN3wYK21jO80k8Jy2rDaUqLxeuyeRWp6n22
	luHf8SAUbe6oIaxnBafyrnpWLgqWkIshNATRaWDyTJsEnRtDsCxRuCN5ZXjgvo8NdCJZiRWqBxB
	cLwEGSQEfGgO49ROXgbPIIoLIXWTPLWo/SYNeGGTOmMY9N0DKPmlz0wnrZ3gQjjbqnOHxNDFQRl
	zQwZexJfD0Ql7k7SMnmx85bJnIC61wZnKMTPJ4HGvnJg8Js7ttFEGrotyucoT2OGVnIqblTWwPD
	q93IsGf/5/XqwM1hiTHkEY25bFep+0/C77qFMMELQzi2HBs5OwrDbDGsE5Au3Zgp/j3oqiUX5/D
	gXZr/6aYdGm23LhyUDzER7fmXDOF/f3az0Q==
X-Received: by 2002:a17:902:c405:b0:2e2:c283:354f with SMTP id d9443c01a7336-2f42c53fb80mr50789435ad.28.1796878162476;
        Wed, 09 Dec 2026 20:49:22 -0800 (PST)
Received: from localhost ([153.61.198.250])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3f7c65sm30221105ad.67.2026.12.09.20.49.21
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 20:49:22 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Thu, 10 Dec 2026 04:49:21 +0000
Message-Id: <DNGS5BHFVOCI.3MUJ9QDFC4NVE@gmail.com>
Cc: "JP Kobryn" <jp.kobryn@linux.dev>, "Eduard Zingerman"
 <eddyz87@gmail.com>, "Kumar Kartikeya Dwivedi" <memxor@gmail.com>, "Martin
 KaFai Lau" <martin.lau@linux.dev>, "Song Liu" <song@kernel.org>, "Yonghong
 Song" <yonghong.song@linux.dev>, "Jiri Olsa" <jolsa@kernel.org>, "Emil
 Tsalapatis" <emil@etsalapatis.com>, "Ihor Solodrai"
 <ihor.solodrai@linux.dev>, "David Rientjes" <rientjes@google.com>, "Suren
 Baghdasaryan" <surenb@google.com>, "Josh Don" <joshdon@google.com>, "Sweet
 Tea Dorminy" <sweettea-kernel@dorminy.me>, "Chuyi Zhou"
 <zhouchuyi@bytedance.com>, "Yafang Shao" <laoar.shao@gmail.com>, "Lian
 Wang" <lianux.mm@gmail.com>, <benbwgardon@gmail.com>,
 <bpf@vger.kernel.org>, <linux-mm@kvack.org>, <cgroups@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH bpf-next v5 00/13] mm: BPF OOM
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Ben Gardon" <bgardon@google.com>, "Daniel Borkmann"
 <daniel@iogearbox.net>, "Andrii Nakryiko" <andrii@kernel.org>, "Andrew
 Morton" <akpm@linux-foundation.org>, "Johannes Weiner"
 <hannes@cmpxchg.org>, "Michal Hocko" <mhocko@kernel.org>, "Shakeel Butt"
 <shakeel.butt@linux.dev>, "Roman Gushchin" <roman.gushchin@linux.dev>,
 "Tejun Heo" <tj@kernel.org>
In-Reply-To: <20261209183232.2129429-1-bgardon@google.com>
References: <20261209183232.2129429-1-bgardon@google.com>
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

On Wed, Dec 09, 2026 at 10:32 AM Ben Gardon <bgardon@google.com> wrote:
> To make BPF OOM immediately usable without requiring clang or kernel
> sources on target machines, patches 8-12 provide a built-in
> systemd-oomd style policy compiled as an lskel. It is disabled and
> unloaded by default, can be enabled at boot via
> bpf_preload_oomd.enabled=1 or at runtime via
> /sys/module/bpf_preload_oomd/parameters/enabled, and can always be
> overridden by user-loaded bpf_oom_ops policies.

Thanks. It's getting there,
but it's not quite out-of-the-box experience I was talking about.

To protect one service from the OOM killer the admin has to:

  1. build with BPF_PRELOAD=y and BPF_PRELOAD_OOMD=y
  2. echo 1 > /sys/module/bpf_preload_oomd/parameters/enabled
  3. mount one more bpffs. populate_bpffs() pins the maps at mount time
     only, and /sys/fs/bpf is mounted before step 2.
  4. find the id of the cgroup and write it into oomd_policies
  5. do step 4 again after a restart of the service.
     The new cgroup has a new id.

quite cumbersome.

Steps 2-5 can go away.

For example

iirc systemd keeps ManagedOOMPreference= in the user.oomd_omit and
user.oomd_avoid xattrs of the cgroup, so bpf_cgroup_read_xattr()
can read them and do its thing.

The unit files that people have today will start to work.

Here is what to aim for:

  the user wants to         the user does
  ------------------------  ------------------------------------------
  see the policy            bpftool link
  turn it off               BPF_LINK_DETACH, or the boot param
  load a different policy   BPF_LINK_UPDATE to another bpf_oom_ops map

Whether to default bpf-oom on/off at boot time is arguable,
but if people selected BPF_PRELOAD_OOMD=y, I think default=on is expected
and bpf_preload_oomd.enabled=0 will turn it off.

Also pls rebase

diff --git a/kernel/bpf/cgroup.c b/kernel/bpf/cgroup.c
index e4e680d..ecb5698 100644
--- a/kernel/bpf/cgroup.c
+++ b/kernel/bpf/cgroup.c
@@ -3265,7 +3265,11 @@ int cgroup_bpf_struct_ops_attach(struct bpf_map *map, const union bpf_attr *attr
 		return err;
 	}

-	cgrp = cgroup_get_from_fd(attr->link_create.target_fd);
+	/* No target_fd: the root of the cgroup namespace of the caller */
+	if (attr->link_create.target_fd)
+		cgrp = cgroup_get_from_fd(attr->link_create.target_fd);
+	else
+		cgrp = cgroup_get_from_path("/");
 	if (IS_ERR(cgrp)) {
 		err = PTR_ERR(cgrp);
 		goto cleanup;
diff --git a/kernel/bpf/preload/Kconfig b/kernel/bpf/preload/Kconfig
index aef7b0b..f7b4fe5 100644
--- a/kernel/bpf/preload/Kconfig
+++ b/kernel/bpf/preload/Kconfig
@@ -18,4 +18,11 @@ config BPF_PRELOAD_UMD
 	help
 	  This builds bpf_preload kernel module with embedded BPF programs for
 	  introspection in bpffs.
+
+config BPF_PRELOAD_OOMD
+	bool "Built-in systemd-oomd style BPF OOM policy"
+	depends on CGROUP_BPF && MEMCG && BPF_JIT && BPF_LSM && DEBUG_INFO_BTF
+	help
+	  Attach a systemd-oomd style BPF OOM policy to the root cgroup at boot.
+	  bpf_preload_oomd.enabled=0 on the kernel command line turns it off.
 endif

diff --git a/kernel/bpf/preload/bpf_preload_oomd.c b/kernel/bpf/preload/bpf_preload_oomd.c
new file mode 100644
index 0000000..ab78684
--- /dev/null
+++ b/kernel/bpf/preload/bpf_preload_oomd.c
@@ -0,0 +1,46 @@
+// SPDX-License-Identifier: GPL-2.0-only
+#define pr_fmt(fmt) KBUILD_MODNAME ": " fmt
+#include <linux/init.h>
+#include <linux/module.h>
+#if __BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__
+#include "oom/reactive-systemd-oomd/oomd.lskel-little-endian.h"
+#else
+#include "oom/reactive-systemd-oomd/oomd.lskel-big-endian.h"
+#endif
+
+static bool enabled = true;
+module_param(enabled, bool, 0444);
+
+static int __init load(void)
+{
+	struct oomd_bpf *skel;
+	int err;
+
+	if (!enabled)
+		return 0;
+
+	skel = oomd_bpf__open_and_load();
+	if (!skel) {
+		err = -ENOMEM;
+		goto out;
+	}
+	/* bpftool generates it with target_fd == 0 */
+	err = oomd_bpf__attach(skel);
+	if (err)
+		goto out;
+	/*
+	 * This reference keeps the policy attached. The link has an ID. The user
+	 * sees it, detaches it or updates it to another bpf_oom_ops map.
+	 */
+	err = PTR_ERR_OR_ZERO(bpf_link_get_from_fd(skel->links.bpf_oomd_ops_fd));
+	/* The fd can be 0 this early and skel_closenz() skips 0, see bpf_preload_kern.c */
+	close_fd(skel->links.bpf_oomd_ops_fd);
+	skel->links.bpf_oomd_ops_fd = 0;
+out:
+	oomd_bpf__destroy(skel);
+	if (err)
+		pr_warn("failed to attach the OOM policy: %d\n", err);
+	enabled = !err;
+	return err;
+}
+late_initcall_sync(load);

pw-bot: cr
