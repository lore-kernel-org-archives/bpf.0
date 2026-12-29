Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798567160;
	b=lalM0MycYbyk1ADNotaGyqU8M1aBMjXlKGeGrMP6QenzyOutAacz9+ErbKUZ1E4V6ofw
	 wMnGw1RdG/kfYaLB6oI7ri4ylLlhrBtQykoIE2vmndHKOZ/GOC+yNRcqElxj/QQ5vjIyD
	 gla5azc5Fwytaz6lnaFPBArYPkcFOKlD0Fy2ht/+40KENy/fkU7u1es2w8IHDAxJv2qNw
	 JLh3BlWO093QKI4zIg1R5XgzxE1RjmoZohEN7z4bJPJHSZ/kx3bah/HewrtYUsrLVT0sX
	 4aAONiT8jTJ1NJqjIb42124f2LucA4CJgirYWc2GeiVFt/5jEdlEKj8PEE4JINyZt4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798567160;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=gwKNA4sAOQjqSTgcqfddjUh312XhlNux5XZvwvLtHDo=;
	b=PxesK6+VxTxY+YfxqtKoJmv5l04FvGYRtCkC5x5Y/HasIsImW8JE9o7nNFLQaq6sUQmA
	 GgqXBs8o39b0JE7lcgxCieygJE0db11HXx2BZAEkDsFg30XKYByJxfkWNnrZpOiON9kbz
	 hWVCpwfGbZnpgHbnD1PwGwnWCSJnna+87Ce4tHqx9QE1gMyqlroQ0RUfKaORvxFa/Qb5G
	 SJ/ti7V88LolshmpYk4OLGBgl2taYHj0egk9+Uwzp8ttEcfjaUO9tq918ChKcJoB8lxOE
	 TPVja1sYrIm/K/2JKY187x3tdDjw1wHZ9xO7HB2hvEcWHyZaGXi+XWfL4KLj+4Onqqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=u7ejnCBq;
	arc=none smtp.remote-ip=91.218.175.226
Received: from out-226.mta0.migadu.com (out-226.mta0.migadu.com [91.218.175.226])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC121606A335
	for <bpf@vger.kernel.org>; Tue, 29 Dec 2026 17:59:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC121606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=u7ejnCBq
X-Envelope-To: bpf@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=/BVN104UXSXZJKCDxutog3Trzaj/D3mhXJH8iOM4uWA=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798567157; v=1; x=1799171957;
 b=u7ejnCBqH9NekK/VJBQxyfOuSsE3HIeJha/QAAvEx22nmFpecjIk9zz55UOG0NbBccI4O+0r
 SlOEbgBIJkEP2K3s31NDSC+oqpP47BIbL2OtKhIJSKECuIR+U5L67mS2lLq755yPySOIab/aLh4
 cp4FkIOSPVUpetNBv0TZCTuU=
X-Envelope-To: bpf@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 69a5f85cf232352e;
	Tue, 29 Dec 2026 17:59:17 +0000
X-Mizu-Trace-ID: 69a5f85cf232352e
X-Migadu-Flow: FLOW_OUT
From: Vineet Gupta <vineet.gupta@linux.dev>
To: bpf@vger.kernel.org
Cc: Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Mykyta Yatsenko <yatsenko@meta.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org,
	Vineet Gupta <vineet.gupta@linux.dev>
Subject: [PATCH bpf-next v2] selftests/bpf: Link sign-file with CRYPTO_LIBS
Date: Tue, 29 Dec 2026 09:59:02 -0800
Message-ID: <20261229175902.1360428-1-vineet.gupta@linux.dev>
X-Mailer: git-send-email 2.98.0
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

In BPF CI, sign-file is built on the host and runs in the test VM.
If the two ship different libcrypto sonames, sign-file fails to start.
This happened [1] when the BPF CI build image moved to OpenSSL 4 and
the VM rootfs stayed at OpenSSL 3, and signed_loader and
verify_pkcs7_sig failed:

  ./sign-file: error while loading shared libraries: libcrypto.so.4: cannot open shared object file: No such file or directory

bpftool also runs in the VM. It takes its libcrypto link flags from
CRYPTO_LIBS, while the sign-file rule always links the output of
pkg-config --libs libcrypto. Make the two consistent: define
CRYPTO_LIBS in the selftests, with the pkg-config output as its
default, link it into sign-file and pass it to the bpftool sub-makes.
bpftool sets CRYPTO_LIBS with :=, which overrides a value from the
environment, so the sub-makes pass it explicitly. They skip it when
SKIP_CRYPTO=1, because the bpftool bootstrap build adds sign.o
whenever CRYPTO_LIBS is set.

This allows a static libcrypto to be linked into both binaries, so the
VM no longer needs the libcrypto of the build host. BPF CI passes
CRYPTO_LIBS="-l:libcrypto.a -lz -lzstd".

With no CRYPTO_LIBS given, bpftool now links the pkg-config output in
place of a plain -lcrypto.

[1] https://github.com/kernel-patches/vmtest/issues/563

Signed-off-by: Vineet Gupta <vineet.gupta@linux.dev>
---
v2: Pass CRYPTO_LIBS to the bpftool sub-makes, so that a value from the
    environment reaches bpftool too (Sashiko).

v1: https://lore.kernel.org/bpf/20261229045308.682819-1-vineet.gupta@linux.dev/
---
 tools/testing/selftests/bpf/Makefile           | 8 ++++++--
 tools/testing/selftests/bpf/Makefile.buildvars | 1 +
 2 files changed, 7 insertions(+), 2 deletions(-)

diff --git a/tools/testing/selftests/bpf/Makefile b/tools/testing/selftests/bpf/Makefile
index ef6736d930e3..ab9cfe47894f 100644
--- a/tools/testing/selftests/bpf/Makefile
+++ b/tools/testing/selftests/bpf/Makefile
@@ -204,8 +204,7 @@ $(OUTPUT)/sign-file: ../../../../scripts/sign-file.c
 	$(call msg,SIGN-FILE,,$@)
 	$(Q)$(CC) $(shell $(PKG_CONFIG) --cflags libcrypto 2> /dev/null) \
 		  -I$(srctree)/tools/include/uapi/ \
-		  $< -o $@ \
-		  $(shell $(PKG_CONFIG) --libs libcrypto 2> /dev/null || echo -lcrypto)
+		  $< -o $@ $(CRYPTO_LIBS)
 
 # This should really be a grouped target, but make versions before 4.3 don't
 # support that for regular rules. However, pattern matching rules are implicitly
@@ -260,6 +259,9 @@ $(OUTPUT)/xsk.o: ../net/lib/xsk/xsk.c
 	$(call msg,CC,,$@)
 	$(Q)$(CC) $(CFLAGS) -c $< $(LDLIBS) -o $@
 
+# The bpftool bootstrap build adds sign.o whenever CRYPTO_LIBS is set.
+BPFTOOL_CRYPTO = $(if $(filter 1,$(SKIP_CRYPTO)),,CRYPTO_LIBS='$(CRYPTO_LIBS)')
+
 $(DEFAULT_BPFTOOL): $(wildcard $(BPFTOOLDIR)/*.[ch] $(BPFTOOLDIR)/Makefile)    \
 		    $(HOST_BPFOBJ) | $(HOST_BUILD_DIR)/bpftool
 	$(Q)$(MAKE) $(submake_extras)  -C $(BPFTOOLDIR)			       \
@@ -272,6 +274,7 @@ $(DEFAULT_BPFTOOL): $(wildcard $(BPFTOOLDIR)/*.[ch] $(BPFTOOLDIR)/Makefile)    \
 		    SKIP_LLVM=$(SKIP_LLVM)				       \
 		    SKIP_LIBBFD=$(SKIP_LIBBFD)				       \
 		    SKIP_CRYPTO=$(SKIP_CRYPTO)				       \
+		    $(BPFTOOL_CRYPTO)				       \
 		    prefix= DESTDIR=$(HOST_SCRATCH_DIR)/ install-bin
 
 ifneq ($(CROSS_COMPILE),)
@@ -287,6 +290,7 @@ $(CROSS_BPFTOOL): $(wildcard $(BPFTOOLDIR)/*.[ch] $(BPFTOOLDIR)/Makefile)	\
 		    SKIP_LLVM=$(SKIP_LLVM)					\
 		    SKIP_LIBBFD=$(SKIP_LIBBFD)					\
 		    SKIP_CRYPTO=$(SKIP_CRYPTO)					\
+		    $(BPFTOOL_CRYPTO)					\
 		    prefix= DESTDIR=$(SCRATCH_DIR)/ install-bin
 endif
 
diff --git a/tools/testing/selftests/bpf/Makefile.buildvars b/tools/testing/selftests/bpf/Makefile.buildvars
index c5f4aee5a3b9..7ef89e5abbcc 100644
--- a/tools/testing/selftests/bpf/Makefile.buildvars
+++ b/tools/testing/selftests/bpf/Makefile.buildvars
@@ -35,6 +35,7 @@ OPT_FLAGS	?= $(if $(RELEASE),-O2,-O0)
 
 LIBELF_CFLAGS	:= $(shell $(PKG_CONFIG) libelf --cflags 2>/dev/null)
 LIBELF_LIBS	:= $(shell $(PKG_CONFIG) libelf --libs 2>/dev/null || echo -lelf)
+CRYPTO_LIBS	?= $(shell $(PKG_CONFIG) --libs libcrypto 2>/dev/null || echo -lcrypto)
 
 # When BPF_STRICT_BUILD is 1, any BPF object, skeleton, test object, or
 # benchmark compilation failure is fatal. Set to 0 to tolerate failures
-- 
2.53.1-Meta

