Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797550374;
	b=gnNjEAGf9vCqxm/JkkhYbSei5RlOT9Cdi4bcW4KIcpeAaFuobUuMK5ARRbqCUY7evQWc
	 eai/2mLaM/dqM/4x/w6s1liOtpQMEkT1oayPkEH+w1PCj5rSRUYMZJ7AWTC0U4ekBT/st
	 izPuOvnvrgzWp0u+M9jn8bJ4p1uKHEuj9vCVl5Nu3i+mMaBMdk3GqfY3qHu1VeZTX5vN9
	 XP4YcGgaZDQiDc9n6B3LT96Xsqb02syfw5O88gH2tnhO2cD4eAqU6XOc+ppQdC6eB1Jnr
	 gFlIVJSSvLea/D5F3fdGkcZ5/Dixyb29qLCZqIcbMUrlky4vdVzsSn3+aG4+RRV4UaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797550374;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=lEYwQKfYy8joBrFg22/O3eKzFs3/VTwsXM0CDI+45Fk=;
	b=J+7Cv168Edc9MVH9ix3zfFGRjmlh/zDRp9YcNdUpoPTykYSkZdOQUM7nUptwFHsKrl+1
	 De/2/ycLMsulrOGWPlB7CXPL3EINPgAJS0fvGdC54iOIhfEUNrmYJFHt8mF9K42MXtCuq
	 8TahechBxABRp/Lf4dfITYeJX8GToh3tSfnjbQ6nS/a1nfTd18oJulLaCBlFBpA+0Vbwo
	 8uAqD6t/ho6qRQr+lnByLI6ixC6iWO+imCJltMRR4/KTbwvm6wbuZQxMCpQh4kJD/e6ZB
	 dUGIyxyl+5mA6Ht7lA8R6WtAyLbeDjHXyRj4ecjJ7/XvoAQdX1b0ooHd6ali5TLdPeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--bgardon.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=AR9U48tn;
	arc=none smtp.remote-ip=209.85.161.72
Received: from mail-oo1-f72.google.com (mail-oo1-f72.google.com [209.85.161.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FCE860A3810
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 23:32:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9FCE860A3810
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--bgardon.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=AR9U48tn
Received: by mail-oo1-f72.google.com with SMTP id 006d021491bc7-71dfa6a0734so785995eaf.3
        for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 15:32:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797550372; x=1798155172; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lEYwQKfYy8joBrFg22/O3eKzFs3/VTwsXM0CDI+45Fk=;
        b=AR9U48tn/pk+oaMETYZi8xcR2k0Atlc+nswdKG+bReMJMQL6vIWNv6gwGAR1VxSxAs
         eg6gXzF2zQJeTVV9yVrkK4jMsHwh7U7mqYo8O14JCLb+ALkmoLVtO7toDD7ftrlIyvaj
         +YU6VG8XECAT/acOPj+dUjQOe670DbHsV2lBabfK9lY0DPF/8odUP23Wv/aBKVM4iIWh
         Ldl+CMWAtWAXn1bRA4h2CsdbQUYkeVXnGYJKqIknEo1w7sQmw5bgSMgBl4ow3pT6qKsJ
         IJNvhaPsNRZpBYBJdI422sZ6ILsUm0m5IYWI9KTPoTXQJft9zM5WvIDlUEjaYLCycPOi
         4jaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797550372; x=1798155172;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lEYwQKfYy8joBrFg22/O3eKzFs3/VTwsXM0CDI+45Fk=;
        b=PrJuNpODEinlhKZmJf77YWnS1IEemsl1BqbtvEME3L6MC8+/yHWTXe1cjuCHk9pyDf
         Au+RJbLvZvc0Xr0vr4OeGuUz0xfiyfN9iQcZRaT8K7591Fur8sbhRS5bYm6qDdXIvtWc
         /pz7Zio0lkE+Pv4oSEDfg701p1jSrOtjSA3SI02mqxlwjdQNxuC6qcSI5d7YMIV6Pb9x
         Vmn89I9Xkml3cljKfeGlu0wFluF4ivUiQWdKpVPF1m9EfD59VW7rvQ0Ob85BppxtX0dD
         fMsRGY+gC2t4apbn0eFM+AP2EM0yRE05VoqjGXa6WbFQmonrG750scc3m/EBsm7jECZ4
         t9Pg==
X-Forwarded-Encrypted: i=1; AL+hErFsx9ej/3/2R3PEiwm23fC4k7ald5Ru2Q/eGz7zw1os2adteNu+TeT13oUzrwU4QfQ4sNA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHWr07BsMxULeLfbupVAZ4Tmo/yqw2RcxdMyGxyb1DBSop9OlwF
	8rET8wGe7H3c476Qk+rn5JaaDh3bFrDqmdzjVkT99wPzqy4FRaBWH3FWAzvc/tg+Iigen6gO1AC
	SNe3cpJr9vw==
X-Received: from ioxg24.prod.google.com ([2002:a05:6602:738:b0:9c7:7f8f:934f])
 (user=bgardon job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:1b90:b0:580:3b87:91aa
 with SMTP id 5614622812f47-582736d8c85mr2951326b6e.44.1797550371364; Thu, 17
 Dec 2026 15:32:51 -0800 (PST)
Date: Thu, 17 Dec 2026 15:31:53 -0800
In-Reply-To: <cover.1797549893.git.bgardon@google.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <cover.1797549893.git.bgardon@google.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <ff921386d44c608a64a16ea0aa6f528ba02cd4e5.1797549893.git.bgardon@google.com>
Subject: [PATCH bpf-next v6 24/36] bpf, preload, oomd: add bpf_preload_oomd_threshold
 boot loader
From: Ben Gardon <bgardon@google.com>
To: Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Tejun Heo <tj@kernel.org>, Lian Wang <lianux.mm@gmail.com>
Cc: JP Kobryn <jp.kobryn@linux.dev>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	Muchun Song <muchun.song@linux.dev>, David Rientjes <rientjes@google.com>, 
	Suren Baghdasaryan <surenb@google.com>, Josh Don <joshdon@google.com>, 
	Sweet Tea Dorminy <sweettea-kernel@dorminy.me>, Chuyi Zhou <zhouchuyi@bytedance.com>, 
	Yafang Shao <laoar.shao@gmail.com>, Chris Down <chris@chrisdown.name>, 
	Peter Zijlstra <peterz@infradead.org>, Steven Rostedt <rostedt@goodmis.org>, 
	Masami Hiramatsu <mhiramat@kernel.org>, Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, 
	Ingo Molnar <mingo@redhat.com>, benbwgardon@gmail.com, bpf@vger.kernel.org, 
	linux-mm@kvack.org, cgroups@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Ben Gardon <bgardon@google.com>
Content-Type: text/plain; charset="UTF-8"

Add CONFIG_BPF_PRELOAD_OOMD_THRESHOLD to load and start the BPF OOMd
free memory threshold trigger at boot and expose its 2 maps in
init_user_ns bpffs (oomd_threshold_config, oomd_threshold_stats). Also register
oomd_proactive_min_priority and oomd_reactive_decisions from
bpf_preload_oomd_reactive so operators can tune proactive priority
floors and inspect decisions via bpffs.

free_mem_target starts at 0 (safe no-op until configured), and
operators can disable boot startup with
bpf_preload_oomd_threshold.enabled=0. Add a builtin_oomd_threshold
selftest verifying the boot-loaded threshold + reactive pair via
bpffs.

Signed-off-by: Ben Gardon <bgardon@google.com>
---
v5 -> v6:
- New patch adding the boot loader for the lightweight threshold
  trigger (no separate bpf_oom_ops link) and bpffs map pinning for
  oomd_reactive's proactive_min_priority and oomd_decisions maps.
---
 .../admin-guide/kernel-parameters.txt         |   6 +
 kernel/bpf/preload/Kconfig                    |  12 ++
 kernel/bpf/preload/Makefile                   |   3 +
 .../bpf/preload/bpf_preload_oomd_reactive.c   |  44 +++++-
 .../bpf/preload/bpf_preload_oomd_threshold.c  | 118 ++++++++++++++++
 tools/testing/selftests/bpf/config            |   1 +
 .../bpf/prog_tests/test_oomd_threshold.c      | 132 ++++++++++++++++++
 7 files changed, 315 insertions(+), 1 deletion(-)
 create mode 100644 kernel/bpf/preload/bpf_preload_oomd_threshold.c

diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentation/admin-guide/kernel-parameters.txt
index 5e9f5559704f..0e222357029c 100644
--- a/Documentation/admin-guide/kernel-parameters.txt
+++ b/Documentation/admin-guide/kernel-parameters.txt
@@ -682,6 +682,12 @@ Kernel parameters
 			to the root cgroup at boot.
 			Format: <bool> (default: 1)
 
+	bpf_preload_oomd_threshold.enabled=
+			[BPF] Control whether the built-in BPF OOMd free memory
+			threshold trigger (CONFIG_BPF_PRELOAD_OOMD_THRESHOLD) is
+			started at boot.
+			Format: <bool> (default: 1)
+
 	bttv.card=	[HW,V4L] bttv (bt848 + bt878 based grabber cards)
 	bttv.radio=	Most important insmod options are available as
 			kernel args too.
diff --git a/kernel/bpf/preload/Kconfig b/kernel/bpf/preload/Kconfig
index 7bcb67c72860..28a2c91534a7 100644
--- a/kernel/bpf/preload/Kconfig
+++ b/kernel/bpf/preload/Kconfig
@@ -26,4 +26,16 @@ config BPF_PRELOAD_OOMD_REACTIVE
 	  Attach the BPF OOMd reactive policy to the root cgroup at boot.
 	  bpf_preload_oomd_reactive.enabled=0 on the kernel command line
 	  turns it off.
+
+config BPF_PRELOAD_OOMD_THRESHOLD
+	bool "Built-in BPF OOMd free memory threshold trigger"
+	depends on 64BIT && NET && CGROUP_BPF && MEMCG && BPF_JIT && BPF_JIT_DEFAULT_ON && BPF_EVENTS && DEBUG_INFO_BTF && KALLSYMS_ALL
+	help
+	  Start the BPF OOMd proactive free memory threshold trigger at boot.
+	  When free memory drops below free_mem_target, it invokes
+	  bpf_out_of_memory() so attached bpf_oom_ops policies (such as
+	  CONFIG_BPF_PRELOAD_OOMD_REACTIVE) select and terminate a cgroup.
+	  free_mem_target starts at 0 (inactive until configured via bpffs or
+	  bpftool map). bpf_preload_oomd_threshold.enabled=0 on the kernel
+	  command line turns it off.
 endif
diff --git a/kernel/bpf/preload/Makefile b/kernel/bpf/preload/Makefile
index 4556a07e8700..988d1699d2e9 100644
--- a/kernel/bpf/preload/Makefile
+++ b/kernel/bpf/preload/Makefile
@@ -8,3 +8,6 @@ bpf_preload-objs += bpf_preload_kern.o
 
 obj-$(CONFIG_BPF_PRELOAD_OOMD_REACTIVE) += bpf_preload_oomd_reactive.o
 CFLAGS_bpf_preload_oomd_reactive.o += -I$(LIBBPF_INCLUDE)
+
+obj-$(CONFIG_BPF_PRELOAD_OOMD_THRESHOLD) += bpf_preload_oomd_threshold.o
+CFLAGS_bpf_preload_oomd_threshold.o += -I$(LIBBPF_INCLUDE)
diff --git a/kernel/bpf/preload/bpf_preload_oomd_reactive.c b/kernel/bpf/preload/bpf_preload_oomd_reactive.c
index cf4bb3b0876e..847f20fdbf23 100644
--- a/kernel/bpf/preload/bpf_preload_oomd_reactive.c
+++ b/kernel/bpf/preload/bpf_preload_oomd_reactive.c
@@ -4,6 +4,7 @@
 #include <linux/init.h>
 #include <linux/memcontrol.h>
 #include <linux/module.h>
+#include "bpf_preload.h"
 #include "oomd_preload.h"
 #if __BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__
 #include "oomd/oomd_reactive.lskel-little-endian.h"
@@ -15,8 +16,34 @@ static bool enabled = true;
 module_param(enabled, bool, 0444);
 MODULE_PARM_DESC(enabled, "Attach built-in BPF OOMd reactive policy at boot (default: 1)");
 
+static struct bpf_map *proactive_min_priority_map;
+static struct bpf_map *decisions_map;
 static struct bpf_map *pgscan_timer_map;
 
+static int reactive_preload_maps(struct bpf_preload_map_info *maps)
+{
+	strscpy(maps[0].map_name, "oomd_proactive_min_priority",
+		sizeof(maps[0].map_name));
+	maps[0].map = proactive_min_priority_map;
+	strscpy(maps[1].map_name, "oomd_reactive_decisions",
+		sizeof(maps[1].map_name));
+	maps[1].map = decisions_map;
+	return 0;
+}
+
+static struct bpf_preload_map_ops reactive_preload_ops = {
+	.preload = reactive_preload_maps,
+	.owner = THIS_MODULE,
+	.num_maps = 2,
+};
+
+static void free_maps(void)
+{
+	oomd_preload_put_map(&proactive_min_priority_map);
+	oomd_preload_put_map(&decisions_map);
+	oomd_preload_put_map_uref(&pgscan_timer_map);
+}
+
 static int __init bpf_preload_oomd_reactive_init(void)
 {
 	struct oomd_reactive_bpf *skel;
@@ -38,6 +65,16 @@ static int __init bpf_preload_oomd_reactive_init(void)
 	if (err)
 		goto out;
 
+	err = oomd_preload_take_map_ref(skel->maps.proactive_min_priority.map_fd,
+					&proactive_min_priority_map);
+	if (err)
+		goto out_close;
+
+	err = oomd_preload_take_map_ref(skel->maps.oomd_decisions.map_fd,
+					&decisions_map);
+	if (err)
+		goto out_close;
+
 	/*
 	 * Keep usercnt >= 1 on pgscan_timer so the periodic pgscan sampler's
 	 * bpf_timer and bpf_wq stay active after the skeleton fds are closed.
@@ -75,6 +112,10 @@ static int __init bpf_preload_oomd_reactive_init(void)
 	}
 	err = oomd_preload_run_syscall_prog(start_prog);
 	bpf_prog_put(start_prog);
+	if (err)
+		goto out_close;
+
+	bpf_preload_maps_register(&reactive_preload_ops);
 
 out_close:
 	/*
@@ -85,6 +126,7 @@ static int __init bpf_preload_oomd_reactive_init(void)
 	oomd_preload_close_and_clear_fd(&skel->progs.stop.prog_fd);
 	oomd_preload_close_and_clear_fd(&skel->progs.oomd_reactive_oom.prog_fd);
 	oomd_preload_close_and_clear_fd(&skel->maps.pgscan_timer.map_fd);
+	oomd_preload_close_and_clear_fd(&skel->maps.proactive_min_priority.map_fd);
 	oomd_preload_close_and_clear_fd(&skel->maps.oomd_decisions.map_fd);
 	oomd_preload_close_and_clear_fd(&skel->maps.visited_cgroups.map_fd);
 	oomd_preload_close_and_clear_fd(&skel->maps.oomd_pgscan_state.map_fd);
@@ -95,7 +137,7 @@ static int __init bpf_preload_oomd_reactive_init(void)
 	oomd_reactive_bpf__destroy(skel);
 	if (err) {
 		oomd_preload_detach_and_put_link(&link);
-		oomd_preload_put_map_uref(&pgscan_timer_map);
+		free_maps();
 		pr_warn("failed to attach the reactive OOM policy: %d\n", err);
 	}
 	return err;
diff --git a/kernel/bpf/preload/bpf_preload_oomd_threshold.c b/kernel/bpf/preload/bpf_preload_oomd_threshold.c
new file mode 100644
index 000000000000..1719e6380b7e
--- /dev/null
+++ b/kernel/bpf/preload/bpf_preload_oomd_threshold.c
@@ -0,0 +1,118 @@
+// SPDX-License-Identifier: GPL-2.0-only
+#define pr_fmt(fmt) KBUILD_MODNAME ": " fmt
+#include <linux/bpf.h>
+#include <linux/init.h>
+#include <linux/memcontrol.h>
+#include <linux/module.h>
+#include "bpf_preload.h"
+#include "oomd_preload.h"
+#if __BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__
+#include "oomd/oomd_threshold.lskel-little-endian.h"
+#else
+#include "oomd/oomd_threshold.lskel-big-endian.h"
+#endif
+
+static bool enabled = true;
+module_param(enabled, bool, 0444);
+MODULE_PARM_DESC(enabled, "Start built-in BPF OOMd free memory threshold trigger at boot (default: 1)");
+
+static struct bpf_map *config_map;
+static struct bpf_map *stats_map;
+static struct bpf_map *reclaim_timer_map;
+
+static int threshold_preload_maps(struct bpf_preload_map_info *maps)
+{
+	strscpy(maps[0].map_name, "oomd_threshold_config",
+		sizeof(maps[0].map_name));
+	maps[0].map = config_map;
+	strscpy(maps[1].map_name, "oomd_threshold_stats",
+		sizeof(maps[1].map_name));
+	maps[1].map = stats_map;
+	return 0;
+}
+
+static struct bpf_preload_map_ops threshold_preload_ops = {
+	.preload = threshold_preload_maps,
+	.owner = THIS_MODULE,
+	.num_maps = 2,
+};
+
+static void free_maps(void)
+{
+	oomd_preload_put_map(&config_map);
+	oomd_preload_put_map(&stats_map);
+	oomd_preload_put_map_uref(&reclaim_timer_map);
+}
+
+static int __init bpf_preload_oomd_threshold_init(void)
+{
+	struct oomd_threshold_bpf *skel;
+	struct bpf_prog *start_prog = NULL;
+	int err;
+
+	if (!enabled || mem_cgroup_disabled()) {
+		enabled = false;
+		return 0;
+	}
+
+	skel = oomd_threshold_bpf__open();
+	if (!skel) {
+		err = -ENOMEM;
+		goto out;
+	}
+	err = oomd_threshold_bpf__load(skel);
+	if (err)
+		goto out;
+
+	err = oomd_preload_take_map_ref(skel->maps.config.map_fd, &config_map);
+	if (err)
+		goto out_close;
+	err = oomd_preload_take_map_ref(skel->maps.stats.map_fd, &stats_map);
+	if (err)
+		goto out_close;
+
+	/*
+	 * Keep usercnt >= 1 on reclaim_timer so bpf_timer and bpf_wq stay
+	 * active after the skeleton fds are closed.
+	 */
+	reclaim_timer_map = bpf_map_get_with_uref(skel->maps.reclaim_timer.map_fd);
+	if (IS_ERR(reclaim_timer_map)) {
+		err = PTR_ERR(reclaim_timer_map);
+		reclaim_timer_map = NULL;
+		goto out_close;
+	}
+
+	start_prog = bpf_prog_get_type(skel->progs.start.prog_fd,
+				       BPF_PROG_TYPE_SYSCALL);
+	if (IS_ERR(start_prog)) {
+		err = PTR_ERR(start_prog);
+		start_prog = NULL;
+		goto out_close;
+	}
+	err = oomd_preload_run_syscall_prog(start_prog);
+	bpf_prog_put(start_prog);
+	if (err)
+		goto out_close;
+
+	bpf_preload_maps_register(&threshold_preload_ops);
+
+out_close:
+	/*
+	 * Close all temporary fds explicitly because fd 0 may be allocated
+	 * early during init and skel_closenz() skips 0 (see bpf_preload_kern.c).
+	 */
+	oomd_preload_close_and_clear_fd(&skel->progs.start.prog_fd);
+	oomd_preload_close_and_clear_fd(&skel->progs.stop.prog_fd);
+	oomd_preload_close_and_clear_fd(&skel->maps.reclaim_timer.map_fd);
+	oomd_preload_close_and_clear_fd(&skel->maps.config.map_fd);
+	oomd_preload_close_and_clear_fd(&skel->maps.stats.map_fd);
+	oomd_preload_close_and_clear_fd(&skel->maps.bss.map_fd);
+out:
+	oomd_threshold_bpf__destroy(skel);
+	if (err) {
+		free_maps();
+		pr_warn("failed to start threshold OOM trigger: %d\n", err);
+	}
+	return err;
+}
+late_initcall_sync(bpf_preload_oomd_threshold_init);
diff --git a/tools/testing/selftests/bpf/config b/tools/testing/selftests/bpf/config
index bf88ff33d28b..fcf6d71287a9 100644
--- a/tools/testing/selftests/bpf/config
+++ b/tools/testing/selftests/bpf/config
@@ -10,6 +10,7 @@ CONFIG_BPF_LIRC_MODE2=y
 CONFIG_BPF_LSM=y
 CONFIG_BPF_PRELOAD=y
 CONFIG_BPF_PRELOAD_OOMD_REACTIVE=y
+CONFIG_BPF_PRELOAD_OOMD_THRESHOLD=y
 CONFIG_BPF_STREAM_PARSER=y
 CONFIG_BPF_SYSCALL=y
 # CONFIG_BPF_UNPRIV_DEFAULT_OFF is not set
diff --git a/tools/testing/selftests/bpf/prog_tests/test_oomd_threshold.c b/tools/testing/selftests/bpf/prog_tests/test_oomd_threshold.c
index b2f8e3457d1e..4dc3989857fe 100644
--- a/tools/testing/selftests/bpf/prog_tests/test_oomd_threshold.c
+++ b/tools/testing/selftests/bpf/prog_tests/test_oomd_threshold.c
@@ -1,7 +1,9 @@
 // SPDX-License-Identifier: GPL-2.0-only
 #include <errno.h>
+#include <fcntl.h>
 #include <stdio.h>
 #include <string.h>
+#include <sys/mount.h>
 #include <sys/wait.h>
 #include <sys/xattr.h>
 #include <unistd.h>
@@ -800,6 +802,134 @@ static void test_clean_file_cache_credited(void)
 	ctx_cleanup(&ctx);
 }
 
+static bool param_enabled(const char *path)
+{
+	char c = 0;
+	int fd = open(path, O_RDONLY);
+
+	if (fd < 0)
+		return false;
+	if (read(fd, &c, 1) != 1)
+		c = 0;
+	close(fd);
+	return c == 'Y';
+}
+
+static void test_builtin_oomd_threshold(void)
+{
+	char bpffs_dir[] = "/tmp/oomd_thresh_bpffs_XXXXXX";
+	char path_buf[PATH_MAX], limit_buf[32];
+	bool created_bpffs = false, mounted_bpffs = false;
+	int cfg_fd = -1, stats_fd = -1;
+	int min_prio_fd = -1, dec_fd = -1, test_base_fd = -1;
+	unsigned long long test_base_id;
+	struct holder avoid_h, victim_h;
+	struct oomd_threshold_config def_cfg = {
+		.free_mem_target = 1,
+		.base_cgid = 1,
+	};
+	struct oomd_decision dec;
+	__u32 key = 0;
+	__u64 base_oom;
+
+	holder_init(&avoid_h);
+	holder_init(&victim_h);
+
+	if (!param_enabled("/sys/module/bpf_preload_oomd_threshold/parameters/enabled") ||
+	    !param_enabled("/sys/module/bpf_preload_oomd_reactive/parameters/enabled")) {
+		printf("%s:SKIP: built-in threshold/reactive OOMd not enabled\n",
+		       __func__);
+		test__skip();
+		return;
+	}
+
+	if (!ASSERT_OK(setup_cgroup_environment(), "setup_cgroup_env"))
+		goto out;
+
+	test_base_fd = create_and_get_cgroup(TEST_BASE_CG);
+	if (!ASSERT_GE(test_base_fd, 0, "create_base"))
+		goto out;
+	snprintf(limit_buf, sizeof(limit_buf), "%lu", TEST_BASE_LIMIT);
+	if (!ASSERT_OK(write_cgroup_file(TEST_BASE_CG, "memory.max", limit_buf),
+		       "set_base_max") ||
+	    !ASSERT_OK(write_cgroup_file(TEST_BASE_CG, "cgroup.subtree_control",
+					 "+memory"), "enable_memory"))
+		goto out;
+	write_cgroup_file(TEST_BASE_CG, "memory.swap.max", "0");
+	test_base_id = get_cgroup_id(TEST_BASE_CG);
+	if (!ASSERT_GT(test_base_id, 0, "test_base_id"))
+		goto out;
+
+	if (!ASSERT_OK_PTR(mkdtemp(bpffs_dir), "mkdtemp_bpffs"))
+		goto out;
+	created_bpffs = true;
+	if (!ASSERT_OK(mount("bpf", bpffs_dir, "bpf", 0, NULL), "mount_bpffs"))
+		goto out;
+	mounted_bpffs = true;
+
+	snprintf(path_buf, sizeof(path_buf), "%s/oomd_threshold_config", bpffs_dir);
+	cfg_fd = bpf_obj_get(path_buf);
+	snprintf(path_buf, sizeof(path_buf), "%s/oomd_threshold_stats", bpffs_dir);
+	stats_fd = bpf_obj_get(path_buf);
+	snprintf(path_buf, sizeof(path_buf), "%s/oomd_proactive_min_priority", bpffs_dir);
+	min_prio_fd = bpf_obj_get(path_buf);
+	snprintf(path_buf, sizeof(path_buf), "%s/oomd_reactive_decisions", bpffs_dir);
+	dec_fd = bpf_obj_get(path_buf);
+	if (!ASSERT_GE(cfg_fd, 0, "open_config") ||
+	    !ASSERT_GE(stats_fd, 0, "open_stats") ||
+	    !ASSERT_GE(min_prio_fd, 0, "open_proactive_min_prio") ||
+	    !ASSERT_GE(dec_fd, 0, "open_decisions"))
+		goto out;
+
+	if (!ASSERT_OK(bpf_map_lookup_elem_flags(cfg_fd, &key, &def_cfg,
+						 BPF_F_LOCK),
+		       "read_default_config") ||
+	    !ASSERT_EQ(def_cfg.free_mem_target, 0, "default_target_zero") ||
+	    !ASSERT_EQ(def_cfg.base_cgid, 0, "default_base_zero"))
+		goto out;
+
+	if (spawn_holder(&avoid_h, "builtin_avoid", 24 * MB, 0) ||
+	    spawn_holder(&victim_h, "builtin_victim", 24 * MB, 0))
+		goto out;
+	if (!ASSERT_OK(set_cgroup_avoid(avoid_h.fd), "avoid_builtin"))
+		goto out;
+
+	base_oom = read_stat_fd(stats_fd, OOM_THRESHOLD_STAT_OOM_DECLARED);
+	if (!ASSERT_OK(set_proactive_min_priority(min_prio_fd, 0), "set_pinned_min_prio") ||
+	    create_deficit(cfg_fd, test_base_id, 8 * MB))
+		goto out;
+
+	ASSERT_OK(wait_terminated(&victim_h), "builtin_victim_killed");
+	ASSERT_TRUE(wait_stat_above(stats_fd, OOM_THRESHOLD_STAT_OOM_DECLARED,
+				    base_oom),
+		    "builtin_oom_declared");
+	assert_survived(&avoid_h, "builtin_avoid_survived");
+	if (ASSERT_OK(read_decision(dec_fd, &dec), "read_builtin_decision"))
+		ASSERT_EQ(dec.target_cgid, victim_h.id, "builtin_target_cgid");
+out:
+	if (cfg_fd >= 0) {
+		set_threshold_config(cfg_fd, 0, 0);
+		close(cfg_fd);
+	}
+	if (min_prio_fd >= 0) {
+		set_proactive_min_priority(min_prio_fd, 0);
+		close(min_prio_fd);
+	}
+	if (stats_fd >= 0)
+		close(stats_fd);
+	if (dec_fd >= 0)
+		close(dec_fd);
+	if (mounted_bpffs)
+		ASSERT_OK(umount(bpffs_dir), "umount_bpffs");
+	if (created_bpffs)
+		rmdir(bpffs_dir);
+	holder_cleanup(&victim_h);
+	holder_cleanup(&avoid_h);
+	if (test_base_fd >= 0)
+		close(test_base_fd);
+	cleanup_cgroup_environment();
+}
+
 void serial_test_oomd_threshold(void)
 {
 	if (test__start_subtest("no_reclaim_above_target"))
@@ -814,4 +944,6 @@ void serial_test_oomd_threshold(void)
 		test_oom_group_and_reactive_allocation_oom();
 	if (test__start_subtest("clean_file_cache_credited"))
 		test_clean_file_cache_credited();
+	if (test__start_subtest("builtin_oomd_threshold"))
+		test_builtin_oomd_threshold();
 }
-- 
2.98.0.rc1.299.g237ac43ce3-goog

