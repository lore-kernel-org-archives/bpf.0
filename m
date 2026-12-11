Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796952790;
	b=Bk+9jgh2JKAwWun9d0q/Zb+VF7dg/10jc9qgQUDHai7SImpCG6ERIXLdBKcDThjJTVzN
	 k+tvj1GCAIRFuKRmD8lUTnGHbJJnKOa9JpzSIlU5b8vYT0g0zCUgf4Z4LVsj4Ob8zGHe8
	 2DqmbNXu4TDnMrNaXc9XrQOx3VDvfxN4V5sovAm9WGB6MxIjZbeeFz8e2k+RxGIJ6kJwP
	 C4OR1YIpZ4ZPLPup3MLvq2DPi1WcrxfkEDlpA4NE2KR5C6zFQqNIrtavXvoPqAKBtHVxT
	 XTg+SA7+5SSkysYt50PFKDA08+BB9QslHeaopru5Vx6Pq0dWpRMZExJht1z59Xe/mhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796952790;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=YOwZ+sVz7+b0r3M/b3KfBUMHhM0vkhQsVtw4Y4kQ9QM=;
	b=qL8iZYB5N2a0PDMuu1HW9dho76xZQ5RPUf3PVEuGP563Vk6RlqpT3LKzhZSNjXkQaLUy
	 FTMpYtQ4pNxo2Xb6f9RspjSfJ6tqmS5JNSOVyTXCOvup8socDK/ayeOEAH26kHa95jkAT
	 4vzzIBM+CoWaF9pkCf847j2atbsDHs2eexc7/RJ/eJyKowplqoyY7KUy0V9f7Sb/kNfgG
	 h7DMEK214q5Y39UeboF2YgjU23A34FPYMadRnAkH3POWwPacHqYZ5m3FU5rLJjldPmVPb
	 kxfF/qdVGmh5rdVQJRQWyI0mLxA8QbJC/sak/TIvUx/JWUCIzikQ86UtQT5FtuMbXNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--wusamuel.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Nc5RYnIE;
	arc=none smtp.remote-ip=74.125.82.200
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 829D7606A32F
	for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 01:33:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 829D7606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--wusamuel.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Nc5RYnIE
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-384c78aa0dbso429432eec.0
        for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 17:33:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796952789; x=1797557589; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YOwZ+sVz7+b0r3M/b3KfBUMHhM0vkhQsVtw4Y4kQ9QM=;
        b=Nc5RYnIEs9tp8Yu3pd9RhTSXJfqZaPGwukdSOxJgWLeMwdnxihqlNidPuMNsTTXPfU
         0In0Igyxrb7DDSSBrOkT6qznGFttwuW9DY56VoK+kHqUPfmEVfGh0YhY2rbvNcyMVwdx
         d7Eh+as1AiITmNjGlWSVX1UcJYbRYKp9m7/ZKvI0i4zhFzLIVIsxjm85CzhhC4Ekswso
         HJ06fDYr5ZWvtPTLa6gAOJOfrFIK0qF2yBVntgZQD6BDWQ32HTjivHmgjS+lqFycOkWV
         q0x9VSIvVCpRF481GQwInpD9DPmYmmz8eWms4u1s6SHB2AAUWfEYl0GRvsNV15avWfNp
         y0Pg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796952789; x=1797557589;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YOwZ+sVz7+b0r3M/b3KfBUMHhM0vkhQsVtw4Y4kQ9QM=;
        b=YoAlAUAjZSsAKevb896Wlz2fNXOtbRkx7Wwouo4j2AjqM1LvXvQLPOtlNY0isk837Q
         GbOJgzimBipf3+CQ4qSKf3pj9ccC5bpudj7RTBzmzRO3WMKtgg1oy6mmHGmoTpkCOLUf
         HQnCDl54+xwCPA9stz3NrmarECp6KipK4DOseVAKMr7zeSP9gUKH6yZ42yrM6msIixPn
         8JyjU35BoPAGKufwFOoaSXcvQ2qEpEVIQrG4jCMAcaMLvwlnjw7v78x3nhLdnVkjMhWb
         BsUZvoIHwV+PbGB+lgO6AJhIl60xqtzhamDHQLt5yMmq1G36el8oFwW5i9Rl/0eLvvJa
         7YBA==
X-Forwarded-Encrypted: i=1; AL+hErE6fsdK6W4jsb+orOAywxoZhrTe/5hRQfUO89giDnDQsFFv0o/MDBReoTntlpgesCIqNDo=@vger.kernel.org
X-Gm-Message-State: AB4q+uEOkdcZv3zD1+Zth6gAdNgFr37y3I3RmtTshn2Bp5h1YJbZ4HlV
	5wNMdOTO0cYrtq3So10lHn+WhwEwmjokNyuq6Iobmp1ZWY9RxCxSYF5jQxOlhV9D9XXTlkh+BRt
	zLTHZatOv0vf5eg==
X-Received: from dyblz41.prod.google.com ([2002:a05:7301:1629:b0:36a:209:2e4])
 (user=wusamuel job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7300:ca1:b0:386:acf5:b4b5 with SMTP id 5a478bee46e88-389e3639548mr985784eec.23.1796952788215;
 Thu, 10 Dec 2026 17:33:08 -0800 (PST)
Date: Thu, 10 Dec 2026 17:32:12 -0800
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261211013215.2443888-10-wusamuel@google.com>
Subject: [PATCH v5 0/8] kallsyms: Add KALLSYMS_QUERY_BY_NAME and
 KALLSYMS_QUERY_BY_ADDR ioctls
From: Samuel Wu <wusamuel@google.com>
To: Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Alexei Starovoitov <ast@kernel.org>, 
	Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, 
	Eduard Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>, 
	Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	John Fastabend <john.fastabend@gmail.com>, Luis Chamberlain <mcgrof@kernel.org>, 
	Petr Pavlu <petr.pavlu@suse.com>, Daniel Gomez <da.gomez@kernel.org>, 
	Sami Tolvanen <samitolvanen@google.com>, Aaron Tomlin <atomlin@atomlin.com>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>
Cc: Samuel Wu <wusamuel@google.com>, kernel-team@android.com, 
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	linux-doc@vger.kernel.org, bpf@vger.kernel.org, linux-modules@vger.kernel.org, 
	linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

/proc/kallsyms is the primary interface for userspace to query the kernel
symbol table. However, resolving even a handful of symbols or addresses
requires reading and parsing the entire text file, which is often several
megabytes and takes thousands of read() syscalls.

This series (rebased onto vfs-7.5.procfs) adds two ioctl() commands to
/proc/kallsyms:
1. KALLSYMS_QUERY_BY_NAME: Finds a symbol by name, or by prefix with the
   KALLSYMS_QUERY_NAME_PREFIX flag. The default is to search vmlinux
   followed by modules, but userspace can specify a specific section with
   the optional query_module. Each call returns one match along with the
   match position, such that subsequent ioctl() calls can continue with a
   (position + 1) call.
2. KALLSYMS_QUERY_BY_ADDR: Finds the symbol that covers query_addr. A
   caller that needs an exact match can compare input, query_addr, with
   the output, sym_addr.

Both commands fill a shared struct kallsyms_query_sym, with fields:
address, size, and optional name and module buffers. Buffer lengths are
in/out; on -ENAMETOOLONG the required sizes are still returned. As with
the text file, return values adhere to the same permissions (such as at
open() time), otherwise the ioctls fails with -EPERM.

For version compatibility, each struct carries its own size, so the
command values do not change when the structs grow.

1. libbpf typeless ksym (8CPU Cuttlefish VM, BPF):
   Metric                      Text parse  KALLSYMS_QUERY   Change
   --------------------------  ----------  ---------------  ------------
   Resolve 11 typeless ksyms   152.6 ms    4.41 ms          ~35x

2. Perfetto symbolization (8CPU x86-64 VM, 175k-line):
   Metric                      Text parse  KALLSYMS_QUERY   Change
   --------------------------  ----------  ---------------  -------
   Init                        131.0 ms    0.04 ms          ~3000x
   50k symbolizations          28.6 ms     3.5 ms           ~8x
   traced_probes VmRSS         15.0 MB     4.5 MB           -70%
   traced_probes VmHWM         23.7 MB     4.5 MB           -81%

Patch overview:
- Patch 1: register existing PROCFS_IOCTL range in ioctl-number.rst
- Patch 2-3: Add linear scan for modules and BPF JIT symbols
- Patch 4-5: Add ioctls to QUERY_BY_NAME and QUERY_BY_ADDR
- Patch 6: Document new ioctls
- Patch 7: Sync new ioctl UAPI definitions into tools
- Patch 8: Add proc selftest for both ioctls

Per Christian's suggestion, this v5 splits out kernel changes for rebasing
onto vfs-7.5.procfs (includes dependency patch 7 to sync proc selftest
in patch 8). The libbpf and selftests/bpf patches (patches 9-10 from v4)
will be sent to bpf-next once this series lands.

Changes in v5:
- Split out patches 1-8 and rebased onto vfs-7.5.procfs (Christian)
- Adapted patch 4 to /proc/kallsyms's new file_operations
- Added Andrii's Acked-by to all 8 patches
- Patches 9-10 (libbpf + selftests/bpf) deferred to bpf-next once the
  VFS branch lands in mainline
- v4 link: https://lore.kernel.org/all/20261202001344.2721429-12-wusamuel@google.com/

Changes in v4:
- Added linear scan in bpf_kallsyms_query_name() and cond_resched() in
  ftrace/kprobe loop (per bpf-ci)
- Renamed functions and variables for consistency with existing
  conventions (per Andrii and Petr)
- Preserved first error in kallsyms_copy_sym_to_user() (per Andrii)
- v3 link: https://lore.kernel.org/all/20261113221248.3535369-11-wusamuel@google.com/

Changes in v3:
- Add new and missing ioctls in ioctl-number.rst (Randy)
- Split into two ioctls() BY_NAME and BY_ADDR (Andrii, David)
- Add shared struct for both commands (Andrii)
- Add optional name and module inputs (Andrii)
- Encode size 0 in commands and keep the sizes in structs (Andrii)
- Add an optional module_filter (Andrii)
- BY_NAME searches vmlinux, modules, ftrace, BPF JIT and kprobes (Andrii)
- Add one-by-one pagination for BY_NAME (Andrii, David)
- Add prefix matching (David)
- Do not return hidden BPF JIT symbols (bpf-ci)
- Added module_kallsyms_find_name() as a separate patch
- Selftests: report skips with a reason (sashiko)
- v2 link: https://lore.kernel.org/all/20261023001603.560210-8-wusamuel@google.com/

Changes in v2:
- Replaced the BPF syscall approach in libbpf with the more generalizable
  KALLSYMS_QUERY ioctl() on /proc/kallsyms, per Andrii
- Added KALLSYMS_QUERY_BY_ADDR for address-to-symbol lookup
- Added proc and bpf selftests and procfs documentation
- v1 link: https://lore.kernel.org/all/20261009130708.1370675-1-wusamuel@google.com/

Samuel Wu (8):
  Documentation: ioctl-number: Add PROCFS_IOCTL_MAGIC range 0x10-0x11
  module: Add module_kallsyms_query_name()
  bpf: Add bpf_kallsyms_query_name()
  kallsyms: Add KALLSYMS_QUERY_BY_NAME ioctl to /proc/kallsyms
  kallsyms: Add KALLSYMS_QUERY_BY_ADDR ioctl to /proc/kallsyms
  docs/procfs: Document KALLSYMS_QUERY_* ioctls on /proc/kallsyms
  tools: Copy KALLSYMS_QUERY_* definitions to linux/fs.h
  selftests/proc: Add KALLSYMS_QUERY_* ioctl tests

 Documentation/filesystems/proc.rst            |   9 +
 .../userspace-api/ioctl/ioctl-number.rst      |   2 +
 include/linux/filter.h                        |  11 +
 include/linux/kallsyms.h                      |  10 +
 include/linux/module.h                        |  13 +
 include/uapi/linux/fs.h                       |  58 +++
 kernel/bpf/core.c                             |  25 ++
 kernel/kallsyms.c                             | 355 ++++++++++++++++++
 kernel/module/kallsyms.c                      |  57 +++
 tools/include/uapi/linux/fs.h                 |  58 +++
 tools/testing/selftests/proc/.gitignore       |   1 +
 tools/testing/selftests/proc/Makefile         |   1 +
 .../selftests/proc/proc-kallsyms-query.c      | 248 ++++++++++++
 13 files changed, 848 insertions(+)
 create mode 100644 tools/testing/selftests/proc/proc-kallsyms-query.c


base-commit: 9cf8c00eb41ff7cbedf3a3ee9ba77fd49d7dfb06
-- 
2.56.1.987.g2ec0ab4260-goog

