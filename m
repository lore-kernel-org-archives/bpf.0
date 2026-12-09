Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796841197;
	b=UYpDvy/SLxXMkkscVlomZr+QJue1IttMzXpa9rYgdvU9BLI9tQ2qjikwj6Ac6DdK79RQ
	 ybFCpcFYzDJvhnv69ak4kkvSHuFQBhoyuC+e8/X7+2cDFa7/MMr9TB5RZG+l/86TlPCqC
	 kDAqORp4j2mCa5mGenYglNzOYRS9Uuz4X3g0yWiBI6f9NBbEEyZF1RYP4pc4OK/m2/qtZ
	 iG22qTZSTFet8aNKWplQKYOcxGzoFTLU4ASt+1rL1IePJGxZHNFQ7wXqj50lZNKt7HA5O
	 ZXITMz5xTjT6uOmq+Z347jvHDI8N/qOfprKF78uDKueVtv6iaTyjQ+PRjALBH8rQlnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796841197;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=d9hjp5p1OuEf3eqD/n2pkQC4MccH8t5JG70noMhGdyU=;
	b=jrzVL7VsgcmAk1MWyiQAtVEYr84oA9JcbWJdNd5yk3Hao8azFynuLGfBUnR7GHUlZH3C
	 UjyRQP0Ir4qA+w3lfLlbQlMAT4cFVgF5oNbAl+vlkULJKVnNt/TC+/zI7k2+dkmHGt+ZI
	 uZOBG39IAa5BVypOauLimTbpArA82jC1B5690hYLHifyP4x19U2Z6sfw/GXC9XfBm6X9u
	 Pjd8sCraYvLv5zXupX1QZ4BaBPwYTRr7oW5niFPoxjRVn0wJfjkJ88DqJlFD6ZmA09DO1
	 1wAT1RLNaUYGyOrSQ4AQg7S4JVIUBzTF7/ID5JiBnIxUmbWY2rAJIvkS795NVPo4Vwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--bgardon.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mn1EUS61;
	arc=none smtp.remote-ip=209.85.167.197
Received: from mail-oi1-f197.google.com (mail-oi1-f197.google.com [209.85.167.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78F4760A5BE7
	for <bpf@vger.kernel.org>; Wed,  9 Dec 2026 18:33:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78F4760A5BE7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--bgardon.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mn1EUS61
Received: by mail-oi1-f197.google.com with SMTP id 5614622812f47-4ab4f652f9bso890260b6e.0
        for <bpf@vger.kernel.org>; Wed, 09 Dec 2026 10:33:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796841195; x=1797445995; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=d9hjp5p1OuEf3eqD/n2pkQC4MccH8t5JG70noMhGdyU=;
        b=mn1EUS61+Zs1MhsW4buOqXGjwXlzAByJXlmMgtGt42QtsNdR9BnMJgmi6HgLeg9OQG
         qYC37SalUMr2uUYx1e5rzyL/UANaxe48g/zP3wKxLgvclccMbGfjSmceqjRWQD51gELx
         EI5e3gpoaZPyD2OV/GJDGAfaBL5KmgalhJwwnrq4AAmNyc2NiI8/RR2xqW0jpDtliGvm
         YLUE4mRTl0thaiQFdxJ4vnO2QqQhx/EJz8icmy/9WYG24/XUl0kcEZewTasYhHRpK7fu
         r8e+rsGjnfbubV6NtOaZiKLHnfPvoqYazQkBOPgNLl+l64sg8/jMsoEYD4ZWBCXE8vnQ
         qPAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796841195; x=1797445995;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d9hjp5p1OuEf3eqD/n2pkQC4MccH8t5JG70noMhGdyU=;
        b=j/AsMjXRxk5jbJ8lZFkRF3CLNnfGN1qvY7aDHIRhhVI8UR+FjHiilAhbp6Fhy2gY3N
         cwzXKh5QQU6DeQDeX/6dZpnG5ifG9KhSZbk/e/4Vbn2V3dAjBj0O5Lrd8CucKd8YGrXt
         7zhZ1JibpfonBUSqbRxpMEuhT8lY28WkUmHbC8y43QAGW28kBIxuit7WBhA4A68Oc02r
         zndY6jUSpU5mnmX5iRBHEfe8LlA5BpHu1ArCCXaHcbVgHId6BSGrYkDuMfz1RxVkry+o
         iy5zwHuEXsh0P3h4K7vWDpw303w6awYcfo6nDegcOPkBQRxPCR01l6cfBma7pGf3NAcY
         VuEw==
X-Forwarded-Encrypted: i=1; AL+hErHrBn9xA9fOynqy+f1h3V3/lrLnqXPBhxB/D5EAN29wSuWhs8SxAcTfp+dKDAAyjNScWPQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFxgJ07u+VVPDpRQtd5CvuUqPeVLp36k4TjeMVbd7ybJrHQjG1n
	5Wq7pxiWL65MY/60418aECIDIF8iCiI9p288f9c2ULw7dFqBVKyPorcqbDNxMnvftg+jRES0YLF
	Y6T3xsEH7Jg==
X-Received: from jagd19-n1.prod.google.com ([2002:a05:6639:13:10b0:624:431a:23ce])
 (user=bgardon job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:4fde:b0:568:2816:33bc
 with SMTP id 5614622812f47-57f93eacf38mr3165356b6e.66.1796841195115; Wed, 09
 Dec 2026 10:33:15 -0800 (PST)
Date: Wed,  9 Dec 2026 10:32:32 -0800
In-Reply-To: <20261209183232.2129429-1-bgardon@google.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261209183232.2129429-1-bgardon@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261209183232.2129429-14-bgardon@google.com>
Subject: [PATCH bpf-next v5 13/13] Documentation/bpf: Document BPF OOM
 handling and kfuncs
From: Ben Gardon <bgardon@google.com>
To: Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Tejun Heo <tj@kernel.org>
Cc: JP Kobryn <jp.kobryn@linux.dev>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	David Rientjes <rientjes@google.com>, Suren Baghdasaryan <surenb@google.com>, Josh Don <joshdon@google.com>, 
	Sweet Tea Dorminy <sweettea-kernel@dorminy.me>, Chuyi Zhou <zhouchuyi@bytedance.com>, 
	Yafang Shao <laoar.shao@gmail.com>, Lian Wang <lianux.mm@gmail.com>, benbwgardon@gmail.com, 
	bpf@vger.kernel.org, linux-mm@kvack.org, cgroups@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Ben Gardon <bgardon@google.com>
Content-Type: text/plain; charset="UTF-8"

Document reactive BPF OOM policy attachment, execution semantics,
kfuncs, and the built-in CONFIG_BPF_PRELOAD_OOMD policy in
Documentation/bpf/bpf_oom.rst, link it into Documentation/bpf/index.rst,
and add it to the BPF OOM entry in MAINTAINERS.

Signed-off-by: Ben Gardon <bgardon@google.com>
---
 Documentation/bpf/bpf_oom.rst | 117 ++++++++++++++++++++++++++++++++++
 Documentation/bpf/index.rst   |   1 +
 MAINTAINERS                   |   1 +
 3 files changed, 119 insertions(+)
 create mode 100644 Documentation/bpf/bpf_oom.rst

diff --git a/Documentation/bpf/bpf_oom.rst b/Documentation/bpf/bpf_oom.rst
new file mode 100644
index 000000000000..a4a5ac0f05ef
--- /dev/null
+++ b/Documentation/bpf/bpf_oom.rst
@@ -0,0 +1,117 @@
+.. SPDX-License-Identifier: GPL-2.0
+
+================
+BPF OOM Handling
+================
+
+Overview
+========
+
+Linux supports customizing out-of-memory (OOM) handling with BPF via
+``struct bpf_oom_ops`` (cgroup-attached ``struct_ops``) invoked by
+``out_of_memory()`` before the kernel's OOM selector. Policies can choose
+one or more tasks to terminate or back off while an existing OOM target
+exits.
+
+BPF OOM handling requires ``CONFIG_CGROUP_BPF=y`` and ``CONFIG_MEMCG=y``.
+
+Attachment and Execution Order
+==============================
+
+A reactive policy defines a ``struct bpf_oom_ops`` map with
+``SEC(".struct_ops.link")`` and attaches it to a cgroup v2 directory via
+``bpf_map__attach_cgroup_opts()``.
+
+- Attaching to the root cgroup covers system-wide OOMs as well as
+  fallback from descendant memory cgroups.
+- Effective handlers run from the OOMing memory cgroup upward toward the
+  root by default, unless an ancestor attaches with ``BPF_F_PREORDER``.
+- Multiple links on the same cgroup are allowed; relative ordering
+  uses ``BPF_F_BEFORE`` / ``BPF_F_AFTER`` with ``BPF_F_LINK`` (and
+  ``BPF_F_ID`` when specifying ``relative_id``). Do not pass
+  ``BPF_F_ALLOW_MULTI`` (rejected with ``-EINVAL``).
+- Handlers are invoked with ``oom_lock`` held and page faults disabled.
+  Sleepable kfuncs (including dual-mode sleepable kfuncs) are restricted
+  via ``is_kfunc_allowed`` to an explicit OOM-safe allowlist
+  (``bpf_mem_cgroup_flush_stats()`` and ``bpf_oom_kill_process()``) to
+  prevent deadlocks on ``mmap_lock`` or ``oom_lock``.
+- Returning a positive value signals that the OOM event has been
+  handled and stops traversal. Returning ``<= 0`` delegates to the
+  next effective handler and ultimately to the in-kernel OOM handler.
+- ``SysRq-f`` (``is_sysrq_oom(oc)``) always bypasses BPF handlers.
+
+Struct Ops Interface
+====================
+
+``struct bpf_oom_ops`` (``include/linux/bpf_oom.h``):
+
+.. code-block:: c
+
+    struct bpf_oom_ops {
+        int (*handle_out_of_memory)(struct oom_control *oc,
+                                    struct cgroup *cgrp);
+        char name[BPF_OOM_NAME_MAX_LEN];
+    };
+
+- ``handle_out_of_memory(oc, cgrp)``: Sleepable callback
+  (``SEC("struct_ops.s/handle_out_of_memory")``). ``oc`` is a read-only
+  ``struct oom_control *`` whose ``oc->memcg`` field is verified as
+  ``TRUSTED_OR_NULL`` (``NULL`` for global OOMs, trusted pointer for
+  memcg OOMs). ``cgrp`` is the cgroup where this policy instance is
+  attached. ``handle_out_of_memory`` is required and validated when the
+  ``struct_ops`` map is updated/attached.
+- ``name``: Policy name logged in OOM reports (validated via
+  ``bpf_obj_name_cpy()``; defaults to ``"bpf_defined_policy"`` if empty).
+
+BPF Kfuncs
+==========
+
+Kfuncs for ``struct bpf_oom_ops``
+---------------------------------
+
+``int bpf_oom_kill_process(struct oom_control *oc, struct task_struct *task, const char *message__str)``
+  Sleepable kfunc (restricted via default-deny filter to ``bpf_oom_ops``)
+  that terminates ``task`` through ``oom_kill_process()``, preserving OOM
+  logging, memcg ``memory.events`` accounting, asynchronous OOM memory
+  reclamation, and ``memory.oom.group`` recursive behavior.
+
+  Kernel-enforced constraints:
+
+  - Returns ``-EPERM`` for tasks exempt via ``oom_unkillable_task()`` (such
+    as ``init`` and kernel threads).
+  - Returns ``-EINVAL`` if ``task->signal->oom_score_adj == OOM_SCORE_ADJ_MIN``
+    (``-1000``), or if ``oc->memcg`` is non-NULL and ``task`` is outside
+    ``oc->memcg``'s hierarchy.
+  - Returns ``-ESRCH`` if ``task`` has no live ``mm`` or already has
+    ``MMF_OOM_SKIP`` set.
+  - Returns ``-EBUSY`` if ``task`` is in ``vfork()`` (``in_vfork()``).
+
+Memory Cgroup Kfuncs
+--------------------
+
+Handlers commonly pair the above with the kfuncs in ``mm/bpf_memcontrol.c``:
+``bpf_get_root_mem_cgroup()``, ``bpf_get_mem_cgroup()``,
+``bpf_put_mem_cgroup()``, ``bpf_mem_cgroup_usage()``,
+``bpf_mem_cgroup_page_state()``, ``bpf_mem_cgroup_vm_events()``,
+``bpf_mem_cgroup_memory_events()``, and ``bpf_mem_cgroup_flush_stats()``.
+
+To check whether a task is already exiting due to OOM, read
+``BPF_CORE_READ(task, signal, oom_mm) != NULL`` directly via CO-RE.
+
+Built-in Policy (``CONFIG_BPF_PRELOAD_OOMD``)
+=============================================
+
+A precompiled (light skeleton) ``systemd-oomd``-style BPF OOM policy is
+available under ``kernel/bpf/preload/oom/reactive-systemd-oomd/`` via
+``CONFIG_BPF_PRELOAD_OOMD`` (``tristate`` under ``BPF_PRELOAD``):
+
+- Enable at boot with ``bpf_preload_oomd.enabled=1`` or at runtime via
+  ``/sys/module/bpf_preload_oomd/parameters/enabled``.
+- Pins ``oomd_policies`` (optional per-cgroup ``OMIT``/``AVOID``
+  preferences) and ``oomd_decisions`` (last OOM decision) in ``bpffs``
+  when mounted. With an empty ``oomd_policies`` map, it ranks leaf and
+  ``memory.oom.group`` cgroups by ``pgscan`` delta with ``memory.current``
+  as a tie-breaker.
+- Any user-loaded ``bpf_oom_ops`` policy attached to a descendant cgroup
+  or to the root cgroup with ``BPF_F_PREORDER`` runs ahead of the built-in
+  policy.
diff --git a/Documentation/bpf/index.rst b/Documentation/bpf/index.rst
index 638a00d42bc2..f226cfc41dc7 100644
--- a/Documentation/bpf/index.rst
+++ b/Documentation/bpf/index.rst
@@ -22,6 +22,7 @@ that goes into great technical depth about the BPF Architecture.
    kfuncs
    cpumasks
    fs_kfuncs
+   bpf_oom
    programs
    maps
    bpf_prog_run
diff --git a/MAINTAINERS b/MAINTAINERS
index d4ef52c5594b..d363c490604b 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -5177,6 +5177,7 @@ M:	Shakeel Butt <shakeel.butt@linux.dev>
 L:	bpf@vger.kernel.org
 L:	linux-mm@kvack.org
 S:	Maintained
+F:	Documentation/bpf/bpf_oom.rst
 F:	include/linux/bpf_oom.h
 F:	mm/bpf_memcontrol.c
 F:	mm/bpf_oom.c
-- 
2.56.1.987.g2ec0ab4260-goog

