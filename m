Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797595205;
	b=2vIyvf7cD5xBmSpua6lFzbkXBAyeEa6bLlG7ZYNWnzvToLxUYFoDnASc55u82AeFiAeo
	 gxrFk/z3Jt/Nql/vBgVnfbxoOKcyBxBlRUT8rG//2JP70ldtZVkCoBzzy3wXM6iA2QwkO
	 d7EBXcGJEHbrLOT98yjkfxU6DYKhQ9WUBNQjC/WrnESq46LFi2pW0b+msRrahb8ibMgnL
	 AJvYFwD1elUtqEopkogrgy1XBaLIly9mPYFw889Ahrsp5nJeMXR4ggHo35q0g0kPTGykD
	 VO2Q26bdxVuOUJr4JuUcEqSaJK5ZpHuGZC2G5QqGf4ChzXaEAfjoUIC5iPim1lW5xxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797595205;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=tWX16Owr0o3D+xB2XEyyUKHxJ90332fQtzPxUSxgCKg=;
	b=puWEGKUHcJ0aG7xo5AipIHnfLlfukdxDjd44NQE+GV07MCKVjtcRxTjqnSMi5X2g00dX
	 y8x5vRonI7AOI6oSmL6GwsomLLMA6AZP8/JNHv99OVt9xYmUiwxUgxONlhrmvHClRrIr+
	 ohpZoUPsmPs9LaaA+rEweGoBRnKSmPDSZYo2xfecfKni66RGHebg+8vtKc9G9DbHcBDSv
	 E+25QbKR+igq3Trt53ZlZArHzGg8hPd4a6DuESirE6Tq52QuxddIwGVfTXVfDJ4hcWmxC
	 huqsd5z6ltBvhB4HHD6m4U3eEBmoar46L+BmxscHjJGwFf4oV8axKYINs61eNy6l4cA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=armoriq.io;
	spf=pass smtp.mailfrom=armoriq.io;
	dkim=pass header.d=armoriq-io.20260707.gappssmtp.com header.i=@armoriq-io.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=CBySlWBE;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 745B0606A331
	for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 12:00:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 745B0606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=armoriq.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=armoriq.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=armoriq-io.20260707.gappssmtp.com header.i=@armoriq-io.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=CBySlWBE
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38a456f1491so5287836eec.1
        for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 04:00:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=armoriq-io.20260707.gappssmtp.com; s=20260707; t=1797595205; x=1798200005; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=tWX16Owr0o3D+xB2XEyyUKHxJ90332fQtzPxUSxgCKg=;
        b=CBySlWBEttpLIHwdI1/HVjmtW7LFriu2cSdyN8fxugNtVV+F8dYzuXLxlY+z+uruKS
         0wcvJHn7QNjH+srgxttW+HrIPL0y05Q+nbiBFmW+T+rlD0p6dDGmL12D2EGXXfoNScxJ
         YFPzNlcQmJuu+rq6yNQHIXjG0qH3vH6VxvuVh75ZhLOjAETrVLpMOkxwXpKTwG03BDyx
         yMP3WczeYXEn0gwcRvPNBKpjq9EBofVI7sRdChm30MDP9OkLJE+6k94cozg4Fz56vZh/
         G8kqPex4uJDFhI5DUeUgRx1K7yDfogIOpTbcbrzprqgfXOGBX7XMRAd6eKhA36/OCHd1
         9Jxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797595205; x=1798200005;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tWX16Owr0o3D+xB2XEyyUKHxJ90332fQtzPxUSxgCKg=;
        b=SgjIZclgh7dCOOa9ytdtK2sRXbbbMTLi/q/NAjyPlhUfAeKqok/5LLIRZ96BxfVeA0
         QOqqaExDw50UAh30BAAbOwO4gjU44TAXoVpWIx58fd0bsUW+IirlZHUGX9wGZ5nbeRQu
         R0kcyZ54sp55kSVpIJjQG5Npz+JmiyWyixbsdVieiPZDzIstlJ00mOauDYI0/76vkfNk
         Y/7v5/H0MeyFBlAoGTIQx4Sbw4dUTHiKB6JSyUGGY96+44c4H0T/oXbt3Tt92IgUfvnd
         y9gKaxiwPpq8fgqGeiP56Dm4Cw1CP8IZNCgdyL36AEO5AsWRIl96D/cJggs2YpUEyXjv
         kHew==
X-Gm-Message-State: AB4q+uGACCsm8MwgQL0MI6EfDTO82AgVeLMnCe4cJMIMGPswRBrEyvSM
	z1LE//YB1PZsmg8qHaqaP5DQeUODB+RQQ+JGcaEqR+WVAvzUkqxToxA/0AjORYE/L4sXPG/smwd
	IqWFYNxHV0Xc=
X-Gm-Gg: AZFdTZfeWwss18vNWKA/TeMnlv91T6yv22K3nHScS2gIcdbWkMowaRkqapPq8WbPyk7
	m8B7LSNrRywfromN4mmo5+JyYDYH+HntgiW0DhoU1ekcaRDyH2ok5XL/WcP5EL5nbYsmR/q+ThC
	+6qh2b1boyXHxr6Rl2/KkOhXjo8Ay59Jh3LUbesh25ZyGGZlc2FOOK7rG7SwNohWpSlaobXhLsz
	aKm4LE1wn6ugAdhOnWWCCFx1sb+WYvYB8VyQtcaGbost5jlFJ26/Q0ggm/i/t9ECsuMKYGKq88n
	u7QFhq3QjvWVt6EtBkEiNK5cupOLSK2KDce8nzrHn6VX/27i8Btqlx6vdgrY69OZ3BJTPZ0Xj7I
	Rl44jr1M58REPg5hfk0b7oxF7nSkR6TKzq+WIKSovbt2OiNIpkkGe1/h8SGZiMqak1g1MNiqxrw
	tI7u8ECn3kEJlv7fHoy7JFQNXM6FNDh0BFuceq1WJsShWe662mBpsQwYtrM3FdJD6Dvkqbrwpft
	Zm5na49Kz8TAh+nm17iOHRB8hnR9bJnVA1yBr4GKm/4roJoLxeplMZIX4p3f/3/3+pgm2/7Y4ha
	xxM4D3lvJSzbT0hjxoCvF27z8fwkXHkzM/UBQ/fs5y3nkQAlFLVVI7udgW8+rEn1J55WsWH5fXF
	AGkG1/3+j0RI9rtnmbeDL9lHjZo8VOx3L3ctLI2w8UUNnQNCZIJ22yozx0YzhK8Kf0DhxZI0VC1
	ArjlQu1AGsVSI9s6swy5gnaBp4y3XAUPROvrWF353YGkKcpNd7mHEA9QCj
X-Received: by 2002:a05:7300:7fac:b0:38a:43eb:5cfd with SMTP id 5a478bee46e88-38a72598f19mr7432405eec.10.1797595203971;
        Fri, 18 Dec 2026 04:00:03 -0800 (PST)
Received: from localhost.localdomain ([2409:40f4:404a:aad2:c1ea:adf2:e4c7:32ea])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a619ea61esm26496707eec.2.2026.12.18.03.59.52
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 18 Dec 2026 04:00:03 -0800 (PST)
From: "HARIHARA SUDHAN. R" <harisudhan@armoriq.io>
To: bpf@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	linux-security-module@vger.kernel.org
Cc: "HARIHARA SUDHAN. R" <harisudhan@armoriq.io>,
	"Liam R. Howlett" <liam@infradead.org>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Ben Segall <bsegall@google.com>,
	David Hildenbrand <david@kernel.org>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Ingo Molnar <mingo@redhat.com>,
	James Morris <jmorris@namei.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Juri Lelli <juri.lelli@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	Kees Cook <kees@kernel.org>,
	Ketan Bhardwaj <ketan@armoriq.io>,
	Lorenzo Stoakes <ljs@kernel.org>,
	Mel Gorman <mgorman@suse.de>,
	Michal Hocko <mhocko@suse.com>,
	Mike Rapoport <rppt@kernel.org>,
	Paul Moore <paul@paul-moore.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Valentin Schneider <vschneid@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Vlastimil Babka <vbabka@kernel.org>
Subject: [RFC PATCH v5 0/6] security: introduce Kernel Assurance Plane
Date: Fri, 18 Dec 2026 17:29:41 +0530
Message-ID: <20261218115947.11385-1-harisudhan@armoriq.io>
X-Mailer: git-send-email 2.53.0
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

Kernel Assurance Plane (KAP) adds an objective-scoped authority context as a
kernel object. An Intent Lineage Group (igroup) is that object: an externally
managed authority whose lifetime is tied to an objective rather than to a
process, a thread group or a sandbox, that a trusted controller can update or
revoke in place while unmodified worker tasks keep running.

v1 [1] was the design document. v2 added the implementation and moved the
control plane under securityfs. v3 [2] reworked the design document to answer
the v2 review, and v4 [3] folded in the v3 review. This version fixes what the
automated review of v4 found. The design, the model and the commit messages
are unchanged from v4, and all three fixes are in 3/6.

Changes since v4:

* Do not let an exec deny be slipped by unlinking the target first. v4
  stripped the " (deleted)" suffix that d_path adds to an unlinked file, but
  only for file predicates. Exec and execmem targets kept the suffix, so
  executing an unlinked binary through its file descriptor missed an
  exact-path deny under a broader allow. Strip the suffix for exec and
  execmem too, still matching an exact path or a trailing-star glob rather
  than a directory prefix.
* Do not let a short IPv6 connect() skip the decision. v4 required addrlen
  to cover the whole struct sockaddr_in6, but the kernel accepts the 24-byte
  RFC 2133 form, so a connect() with an addrlen of 24 to 27 reached the
  protocol without a KAP decision. Require only the bytes the target render
  reads: up to sin_addr for IPv4 and up to sin6_addr for IPv6.
* Make kap_blob_sizes static. It is only used in kap_lsm.c (W=1 warning).

Findings in the v4 review that v4 had already fixed, or that did not
reproduce, were left alone. The ones deferred are listed under known gaps.

The mm CI bot reported a build failure on v4: an implicit declaration of
swap_entry_synchronous() in mm/shmem.c, a file this series does not touch.
This version stays on Linux 7.3-rc7, where each patch builds.

The prototype runs as the guest kernel of Kata microVMs (Linux 6.18) and of
Docker Sandboxes (Linux 7.0). In a Kata guest under nested virtualization,
running the same binary unbound and then bound, enforcement adds 154 ns to a
read and 787 ns to an open, while the unhooked getpid control does not move. On
Docker Sandboxes, allow, deny and revoke were exercised on a real agent.

Known gaps, where feedback is welcome:

* Whether KAP should keep its own mediation or compose with Landlock and
  existing hooks is open and is question 1; the current series is the
  self-contained form.
* The authority wire form is a strict subset of JSON and is experimental.
* Decisions are serialized by one spinlock, and those that resolve a path
  allocate a PATH_MAX buffer before taking it. Both are prototype choices.
* igroups cannot be removed yet, and kap.procs keeps the pids written to it
  after those tasks exit. A task's binding lives in its task blob and is
  released with it.
* A thread created while its process is being bound can miss the binding.
  cgroups closes the same race with cgroup_threadgroup_rwsem; KAP does not yet.
* Control writes need CAP_SYS_ADMIN. CAP_MAC_ADMIN may be the better fit.
* unshare and setns call KAP directly because they have no LSM hook in this
  base (question 5 in the document).
* Deferred from the v4 review, each needing a design choice: memfd mappings
  are recognised by path name rather than by inode; file-backed PROT_EXEC
  mappings are checked at open but not again as execmem; ftruncate() is not
  mediated; PTRACE_TRACEME is checked against the tracee's own authority; and
  /proc/thread-self and /proc/self/task/<tid> are not normalised the way
  /proc/self is.
* There are no selftests in this series yet. Each patch was built in turn
  with KAP enabled, and the series was also built with KAP disabled, and with
  KAP enabled but networking and io_uring, or namespaces, disabled. It was
  boot tested in QEMU with lock debugging (PROVE_LOCKING and
  DEBUG_ATOMIC_SLEEP): the control plane, file, exec and IPv6 connect()
  decisions, epoch revocation of a running task and kap.default. The two new
  checks, exec of an unlinked binary through its descriptor and a 24-byte
  IPv6 connect() to a denied address, fail on v4 and pass on this version.
* The LSM ID is provisional and is for the LSM maintainers to confirm.

[1] https://lore.kernel.org/linux-security-module/20261021165748.19304-1-ketan@armoriq.io/
[2] https://lore.kernel.org/linux-security-module/20261110202246.274-1-harisudhan@armoriq.io/
[3] https://lore.kernel.org/linux-security-module/20261123114308.8103-1-harisudhan@armoriq.io/


HARIHARA SUDHAN. R (6):
  docs: security: Describe the Kernel Assurance Plane design
  security: kap: add the LSM ID and internal headers
  security: add the Kernel Assurance Plane LSM
  security: kap: add the securityfs control plane
  kernel: add KAP checks for unshare and setns
  MAINTAINERS: add an entry for the Kernel Assurance Plane

 Documentation/ABI/testing/securityfs-kap |  111 +++
 Documentation/security/index.rst         |    1 +
 Documentation/security/kap.rst           |  341 ++++++++
 MAINTAINERS                              |   10 +
 include/linux/kap.h                      |   16 +
 include/linux/lsm_count.h                |    9 +-
 include/uapi/linux/lsm.h                 |    1 +
 kernel/fork.c                            |    4 +
 kernel/nsproxy.c                         |    5 +
 security/Kconfig                         |    1 +
 security/Makefile                        |    1 +
 security/kap/Kconfig                     |   14 +
 security/kap/Makefile                    |    2 +
 security/kap/igroup.c                    | 1001 ++++++++++++++++++++++
 security/kap/kap.h                       |  160 ++++
 security/kap/kap_lsm.c                   |  908 ++++++++++++++++++++
 security/kap/kapfs.c                     |  530 ++++++++++++
 17 files changed, 3114 insertions(+), 1 deletion(-)
 create mode 100644 Documentation/ABI/testing/securityfs-kap
 create mode 100644 Documentation/security/kap.rst
 create mode 100644 include/linux/kap.h
 create mode 100644 security/kap/Kconfig
 create mode 100644 security/kap/Makefile
 create mode 100644 security/kap/igroup.c
 create mode 100644 security/kap/kap.h
 create mode 100644 security/kap/kap_lsm.c
 create mode 100644 security/kap/kapfs.c


base-commit: 24a19b953e2a3d0ea5a8c4951a0ab8f32720c907
-- 
2.43.0

