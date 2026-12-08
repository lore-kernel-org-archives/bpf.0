Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.145.95.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796753102;
	b=09N6F8ECKZEQZMas4dz/YMGyQiVgAEad9L8bToomd6QaWv+CPZ8wR0Cc/f4pkWfEEl6V
	 +s2Fzajtethf6Ifmbe7EDQYdqlFOwrVTqSCURLB6F5cbZ5loti+h7070xYJVzEOS0aTTk
	 ckPsoQaq3KVwaWjSE1Bk5Fz0xikjSvOf8yPEKaxuSY2wxcoyI788s/+oI67cLNunhQw4k
	 AezJ6zUdACFGZ8QcSUNE6e/iA4FumEtj8vyYEgX2WQyeLd5PDjl35FzVTs/bWy5+o2R9m
	 56wJqjMMtFvXYVgBAJPxN3AlWZcrOZwRFqIH8MzmRWGpmTyovnmt0aN1BGBWwK8Ir/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796753102;
	h=DMARC-Filter:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc;
	bh=4WwrD4eFRzKITqyYCyeNz51jvJ8OINOATwhNZaRKqtE=;
	b=NehnZK+g6fg69pylZaDjGy+yD6u/UpRURM5YN9Z7Z/OVfVCfpG8iVFT/Om3vhCxXxft6
	 ceqinrnsViKlfUuqjxDVU/S91erfDsJ1r9Irc2YhGSb199G+d4ARfSKMSYc95Rd+TMY5q
	 yk7hB3w8eyltNGucHe2lsq0v7WK/eB3q0EboLpz6OUQESG3AUBu/4IkC8Pj6Qy1GqLVYt
	 eT8PiOonE8bbb3Sz8I4+2c+ayMRJBcYQGmOSPBZoLtFp5uZ7kn8i1EpUKYCnYOJ9bHV8e
	 QKmx+w1PddTGXmp1zB77xH8Q35ZLZXgr0hNbJhwg7EDX8pMYx0MUqvpXVhbkiHn/d4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=toke.dk;
	spf=pass smtp.mailfrom=toke.dk;
	dkim=pass header.d=toke.dk header.i=@toke.dk header.a=rsa-sha256 header.s=20161023 header.b=gUJHlpih;
	arc=none smtp.remote-ip=45.145.95.4
Received: from mail.toke.dk (mail.toke.dk [45.145.95.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2150606A330
	for <bpf@vger.kernel.org>; Tue,  8 Dec 2026 18:05:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2150606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=toke.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=toke.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=toke.dk header.i=@toke.dk header.a=rsa-sha256 header.s=20161023 header.b=gUJHlpih
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=toke.dk; s=20161023;
	t=1796753100; bh=JkhbsbcaFu/hDNAAggJ9zfx8f833lPwYl3RkdN2rvuk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=gUJHlpihRUOlAkyd7hc+nyCWXT9XTRJxsNwKe6/U9EbmF/PRfFbHZjuf9Lxqp4cO5
	 O4UKSecP3jRAA/xzbGDZnVWTl/tQx7PFsWU+9DrjP/FpondqOf+Klr27W/95MarZhd
	 mSlkipowLyLHRDey6Itbfo9Nr4DlBzxfbXSz/ARkFk9nCIXhEGI2FZXqO88WzDvPlX
	 opeC1E0BfLcotUrDKFGsff3oz09XAAqti9yszFvJISMP27DYCwNSr1Nt2OLluWBAGi
	 BvgIZZqk+CGBISp8nIN/anYwL7UbOL7prMzG6+811NK/Q277zVYBHf2+SJ5e/X+fqC
	 X6RPMKlexnkVg==
From: =?utf-8?q?Toke_H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>
Date: Tue, 08 Dec 2026 19:05:01 +0100
Subject: [PATCH bpf-next v7 6/6] selftests/bpf: Add test for attaching
 fentry to a module with bpf_token
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261208-bpf-relax-get-next-id-v7-6-92919eb64f08@toke.dk>
References: <20261208-bpf-relax-get-next-id-v7-0-92919eb64f08@toke.dk>
In-Reply-To: <20261208-bpf-relax-get-next-id-v7-0-92919eb64f08@toke.dk>
To: Alexei Starovoitov <ast@kernel.org>, 
 Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, 
 Eduard Zingerman <eddyz87@gmail.com>, 
 Kumar Kartikeya Dwivedi <memxor@gmail.com>, 
 Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
 Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
 Emil Tsalapatis <emil@etsalapatis.com>, 
 Ihor Solodrai <ihor.solodrai@linux.dev>, 
 John Fastabend <john.fastabend@gmail.com>
Cc: bpf@vger.kernel.org, 
 =?utf-8?q?Toke_H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>

Add a new subtest to the token prog_test which attaches an fentry
program to a module function. This requires libbpf to read the module
BTF information using a bpf_token, which is only possible with the
fixes in the previous commits.

Signed-off-by: Toke Høiland-Jørgensen <toke@toke.dk>
---
 tools/testing/selftests/bpf/prog_tests/token.c  | 37 +++++++++++++++++++++++++
 tools/testing/selftests/bpf/progs/priv_module.c | 15 ++++++++++
 2 files changed, 52 insertions(+)

diff --git a/tools/testing/selftests/bpf/prog_tests/token.c b/tools/testing/selftests/bpf/prog_tests/token.c
index 6499db1704bb..b16b9b4d3d45 100644
--- a/tools/testing/selftests/bpf/prog_tests/token.c
+++ b/tools/testing/selftests/bpf/prog_tests/token.c
@@ -26,6 +26,7 @@
 #include "token_kallsyms.skel.h"
 #include "token_lsm.skel.h"
 #include "priv_freplace_prog.skel.h"
+#include "priv_module.skel.h"
 
 static inline int sys_mount(const char *dev_name, const char *dir_name,
 			    const char *type, unsigned long flags,
@@ -1099,6 +1100,34 @@ static int userns_obj_priv_prog_kallsyms(int mnt_fd, struct token_lsm *lsm_skel)
 	return err;
 }
 
+static int userns_obj_priv_fentry_module(int mnt_fd, struct token_lsm *lsm_skel)
+{
+	LIBBPF_OPTS(bpf_object_open_opts, opts);
+	struct priv_module *skel = NULL;
+	char buf[256];
+	int err;
+
+	/* use bpf_token_path to provide BPF FS path */
+	snprintf(buf, sizeof(buf), "/proc/self/fd/%d", mnt_fd);
+	opts.bpf_token_path = buf;
+	skel = priv_module__open_opts(&opts);
+	if (!ASSERT_OK_PTR(skel, "priv_module__open_opts"))
+		return -EINVAL;
+
+	err = priv_module__load(skel);
+	if (!ASSERT_OK(err, "priv_module__load"))
+		goto out;
+
+	err = priv_module__attach(skel);
+	if (!ASSERT_OK(err, "priv_module__attach"))
+		goto out;
+
+out:
+	priv_module__destroy(skel);
+	return err;
+}
+
+
 #define bit(n) (1ULL << (n))
 
 static int userns_bpf_token_info(int mnt_fd, struct token_lsm *lsm_skel)
@@ -1195,6 +1224,14 @@ void serial_test_token(void)
 		};
 		subtest_userns(&opts, userns_obj_priv_freplace_prog_fail);
 	}
+	if (test__start_subtest("obj_priv_fentry_module")) {
+		struct bpffs_opts opts = {
+			.cmds = bit(BPF_BTF_LOAD) | bit(BPF_PROG_LOAD) | bit(BPF_BTF_GET_FD_BY_ID) | bit(BPF_BTF_GET_NEXT_ID),
+			.progs = bit(BPF_PROG_TYPE_TRACING),
+			.attachs = ~0ULL,
+		};
+		subtest_userns(&opts, userns_obj_priv_fentry_module);
+	}
 	if (test__start_subtest("obj_priv_btf_fail")) {
 		struct bpffs_opts opts = {
 			/* disallow BTF loading */
diff --git a/tools/testing/selftests/bpf/progs/priv_module.c b/tools/testing/selftests/bpf/progs/priv_module.c
new file mode 100644
index 000000000000..3743ceb43c42
--- /dev/null
+++ b/tools/testing/selftests/bpf/progs/priv_module.c
@@ -0,0 +1,15 @@
+// SPDX-License-Identifier: GPL-2.0
+
+#include "vmlinux.h"
+#include <bpf/bpf_helpers.h>
+#include <bpf/bpf_tracing.h>
+#include <bpf/bpf_core_read.h>
+#include "../test_kmods/bpf_testmod.h"
+
+SEC("fentry/bpf_testmod_test_read")
+int BPF_PROG(handle_fentry)
+{
+	return 0;
+}
+
+char _license[] SEC("license") = "GPL";

-- 
2.56.1

