Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=5.45.100.158
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797522441;
	b=Wz28XkbfUX6wM2bgOKfdEq54JOqBf/Ykk2smIvXFq98Z7BaCcQStXblJCuKcE5m0zmBM
	 j1BSZVypcLGt9Wjl6W9CKZ1LHfs6Y6V9Do1pFU4EpwSa7Xrw7STGTHlhtc3skzezNO4u7
	 aDVcEBCq3ZtNs3Dgeny/OmTiMDc2gXmz4WGJcKi7b6fhPOevjoi7n5FnBSJx5i+YzQjXd
	 0is4ulxGz+B9KN6G7ke/MglmBKiwL2spuG1k3AmiTNhgq1E4FcFCxYd68R3OGUfMDUK12
	 E02CaYmf0/E8XKDHEBdykomrh874eZ1VAGt2+BzDIW8hXoQt3BUF+IUkxjv5K/lMGpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797522441;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=+dMbG1t1C420JPLt7k1b1X51YDFZmUpS3GVkxWmtUi8=;
	b=uUdhsDXP/A3jSpd1oyoORNBLv1UJXdYmblK97TGm5BAIbbtJGkfVVr2nPHgBqqMcmeps
	 nM9k9Mo0SytORYt/sk+zPmV/3aOdRKEgwp9VlZkh5HOJuVr19AxxyD8I+ttmulVMFRU4n
	 g31S4o5lQHY15sUW7SFhYdBjfAh+mVBvf79+QHCoAk8WEWiLZZLVAAxedV5aZe1LSzQjr
	 g4bHrabozQFfWgFyFIgtSwEkSkRrw+ppZyi5nC1kBtrF5zUwZxsyCE7fMDZUEK14PXo1K
	 nqcP9rxShSHdOWByawrCSn/e+EFnVFRPEEbmUFOKffdtAJVtZFVaPcBIGdCQCQMVqxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=geekplace.eu;
	spf=pass smtp.mailfrom=geekplace.eu;
	dkim=pass header.d=geekplace.eu header.i=@geekplace.eu header.a=rsa-sha256 header.s=202612 header.b=IDdTtaLX;
	arc=none smtp.remote-ip=5.45.100.158
Received: from zulu.geekplace.eu (zulu.geekplace.eu [5.45.100.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E430C606A31D;
	Thu, 17 Dec 2026 15:47:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E430C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=geekplace.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=geekplace.eu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=geekplace.eu header.i=@geekplace.eu header.a=rsa-sha256 header.s=202612 header.b=IDdTtaLX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=geekplace.eu;
	s=202612; t=1797522437;
	bh=+dMbG1t1C420JPLt7k1b1X51YDFZmUpS3GVkxWmtUi8=;
	h=From:Date:Subject:To:Cc:From;
	b=IDdTtaLX0MYhe4GFVxp3rGzXjiVHZJqmM8o1CAD+NG9/0NFtPDZTYAt5oH+IdSDqR
	 zhZdb7lRcrrezMEJHSq91UAxOxNKdleq9O71X0gP2sr0Mab52DaMbLf4YsaF9YAOhb
	 Cl9S4biJug2XGLQeoxmMLZpYMF6iw/sfjEaJfDXK+sexbmWytHOweBegQvteEXDtEa
	 jBpWBBfIJDdWhFnXksiuGFRa5eY8t9LQufXh6Q/Evk62ytiCuvz4NHIXE0Exw6LBle
	 wiMFuH7FDb8fhDkgaAaW1P+Z3nY9EFch03fQn8S/lBkx3ZmyHqdXaix0QeKR8CPJXz
	 i/NvASsuOC94A==
Received: from neo-pc.sch (unknown [IPv6:2001:4090:a245:86a3:34fb:50ff:feac:591b])
	by zulu.geekplace.eu (Postfix) with ESMTPSA id 7D9944A059D;
	Thu, 17 Dec 2026 16:47:15 +0100 (CET)
From: Florian Schmaus <flo@geekplace.eu>
Date: Thu, 17 Dec 2026 16:47:11 +0100
Subject: [PATCH v2] selftests: do not preserve ownership when installing
 files with rsync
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
Message-Id: <20261217-kselftest-rsync-right-v2-1-b7f2ab88bfe1@geekplace.eu>
X-B4-Tracking: v=1; b=H4sIAP4DJGsC/4WNwQ5DQBRFf0Vm3dfMUAar/kdjwXjDK0HmDamIf
 y/6AV2e5NxzN8HoCFnkwSYcLsQ0DgeEt0CYthwaBKoPFqEME6lVDB1jbz2yB8frYMBR03ooY11
 ZiWmsMimO7eTQ0ufqvoof81y90fgzdhotsR/deh0v6vT+fSwKFKS1TYzW0SNKs2eD2E19afCOs
 yj2ff8CqOiHSc8AAAA=
X-Change-ID: 20260715-kselftest-rsync-right-a57bf0e85190
To: Alexei Starovoitov <ast@kernel.org>, 
 Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, 
 Eduard Zingerman <eddyz87@gmail.com>, 
 Kumar Kartikeya Dwivedi <memxor@gmail.com>, 
 Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
 Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
 Emil Tsalapatis <emil@etsalapatis.com>, Shuah Khan <shuah@kernel.org>, 
 Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
 Peter Zijlstra <peterz@infradead.org>, Darren Hart <dvhart@infradead.org>, 
 Davidlohr Bueso <dave@stgolabs.net>, 
 =?utf-8?q?Andr=C3=A9_Almeida?= <andrealmeid@igalia.com>
Cc: bpf@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Martin Kaiser <martin@kaiser.cx>, 
 Florian Schmaus <flo@geekplace.eu>, Ihor Solodrai <ihor.solodrai@linux.dev>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=7631; i=flo@geekplace.eu;
 h=from:subject:message-id; bh=8FW0fHxo+DQgLo4ADlA6pcAxn6ySVvmQQpZwcEZPly4=;
 b=owGbwMvMwMWoZLn8xddWhSDG02pJDNkqLMxajIIsLNUNZ372pzsG1+/aM/No5KpbIaWXbMJMx
 erS3Vw7GdezMDByMcwUU2SZXso630rxzsPsJ7/XwQxiZQKZIi3SwAAELAx8uYl5pUY6Rnqm2oZ6
 hkCGjlE8RE6PQSOzuLg0tUg3raDIIS+/JLEkMz+vWC+/IDWvIL1ALy0zrSQjI7+oOBVohF5eaom
 lubmpgamlm7GjkaGLs6uhmZOriZuTo6uRkbGlo7mrhZuphamRgakRAxenAMw1Dw+z/486uXvZg+
 qMM8xCj5a/X3e4+nF193w/D9fp73Vjsq9N/710c5RY8/Xmm+EMiw4EKV78u//Em7DalU97nph3n
 TcVb5DY/OHfb56l4cdm3WC0/2Hv7MRttM5GTbK/8oHigw3b++T0dlvNrptzs7hmcYtIQ4wYg+o3
 Psselr+HdP32xp9uWFl9ma+Ul9PdgPfi46cMW1Yc1ekpd4g/fJh38Qan9lP672t7rE632am4MKU
 4nt72nuOT1Zoctxfdn63MZyzym3/vW019j/7vz4nbfq2yF001PHPrXPfZ2A+ba9pz26R0M3b3BM
 9d9vNL6abzm8o3LfI7Vz3v0GPRkKex+9dwdpw6fUw+eUXZkn4+jTAA
X-Developer-Key: i=flo@geekplace.eu; a=openpgp;
 fpr=1357B01865B2503C18453D208CAC2A9678548E35

When kselftests are built and installed using "make install" or
integrated into other build systems (such as Yocto's "devtool
modify"), the source tree might be owned by a non-root developer user.

Because the installation scripts use "rsync -a", which implies -o and
-g, the installed test binaries and scripts are explicitly assigned
the UID/GID of the source tree owner instead of the user running the
install command. This results in UID leaks into the root filesystem.

Fix this by explicitly adding --no-owner --no-group to all rsync
invocations across the selftests Makefiles so that the installed files
are owned by the installing user (typically root).

Reviewed-by: Martin Kaiser <martin@kaiser.cx>
Acked-by: Thomas Gleixner <tglx@kernel.org>
Signed-off-by: Florian Schmaus <flo@geekplace.eu>
---
The kselftest Makefiles copy files with "rsync -a", which implies
-o/-g. When the source tree belongs to a regular user and the tests are
installed as root (e.g. with "make install" or by build systems like
Yocto's devtool), the installed files keep the developer's UID/GID
instead of belonging to the installing user.

Shuah, as this touches lib.mk and several kselftest Makefiles, could
this go through the kselftest tree? It carries an Ack from Thomas for
the futex part.
---
Changes in v2:
- Rebase onto v7.4-rc7.
- Also add --no-owner --no-group to the bpftool and BTF install rules
  that selftests/bpf gained since v1.
- Collect Reviewed-by from Martin and Acked-by from Thomas.
- Link to v1: https://patch.msgid.link/20260715-kselftest-rsync-right-v1-1-8df6c7734389@geekplace.eu

To: Andrii Nakryiko <andrii@kernel.org>
To: Eduard Zingerman <eddyz87@gmail.com>
To: Ihor Solodrai <ihor.solodrai@linux.dev>
To: Alexei Starovoitov <ast@kernel.org>
To: Daniel Borkmann <daniel@iogearbox.net>
To: Kumar Kartikeya Dwivedi <memxor@gmail.com>
To: Martin KaFai Lau <martin.lau@linux.dev>
To: Song Liu <song@kernel.org>
To: Yonghong Song <yonghong.song@linux.dev>
To: Jiri Olsa <jolsa@kernel.org>
To: Emil Tsalapatis <emil@etsalapatis.com>
To: Shuah Khan <shuah@kernel.org>
To: Thomas Gleixner <tglx@kernel.org>
To: Ingo Molnar <mingo@redhat.com>
To: Peter Zijlstra <peterz@infradead.org>
To: Darren Hart <dvhart@infradead.org>
To: Davidlohr Bueso <dave@stgolabs.net>
To: André Almeida <andrealmeid@igalia.com>
Cc: bpf@vger.kernel.org
Cc: linux-kselftest@vger.kernel.org
Cc: linux-kernel@vger.kernel.org
---
 tools/testing/selftests/bpf/Makefile     | 10 +++++-----
 tools/testing/selftests/futex/Makefile   |  2 +-
 tools/testing/selftests/lib.mk           |  8 ++++----
 tools/testing/selftests/sparc64/Makefile |  2 +-
 4 files changed, 11 insertions(+), 11 deletions(-)

diff --git a/tools/testing/selftests/bpf/Makefile b/tools/testing/selftests/bpf/Makefile
index c99e0f623e10..fe8cf51aca7d 100644
--- a/tools/testing/selftests/bpf/Makefile
+++ b/tools/testing/selftests/bpf/Makefile
@@ -489,7 +489,7 @@ RUNNER_EXTRAS := $(addsuffix /runner-extras,$(RUNNER_EXTRA_DIRS))
 .PHONY: $(RUNNER_EXTRAS)
 $(RUNNER_EXTRAS): $(RUNNER_EXTRA_FILES)
 	$(Q)mkdir -p $(@D)
-	$(Q)rsync -aq $(if $(PERMISSIVE),--ignore-missing-args)	\
+	$(Q)rsync -aq --no-owner --no-group $(if $(PERMISSIVE),--ignore-missing-args)	\
 		$(RUNNER_EXTRA_FILES) $(@D)/
 
 all: $(RUNNER_EXTRAS)
@@ -675,7 +675,7 @@ EXTRA_CLEAN := $(SCRATCH_DIR) $(HOST_SCRATCH_DIR)			\
 ifneq ($(PERMISSIVE),)
 override define INSTALL_SINGLE_RULE
 	$(if $(INSTALL_LIST),@mkdir -p $(INSTALL_PATH))
-	$(if $(INSTALL_LIST),rsync -a --copy-unsafe-links --ignore-missing-args $(INSTALL_LIST) $(INSTALL_PATH)/)
+	$(if $(INSTALL_LIST),rsync -a --no-owner --no-group --copy-unsafe-links --ignore-missing-args $(INSTALL_LIST) $(INSTALL_PATH)/)
 endef
 endif
 
@@ -683,11 +683,11 @@ DEFAULT_INSTALL_RULE := $(INSTALL_RULE)
 override define INSTALL_RULE
 	$(DEFAULT_INSTALL_RULE)
 	@mkdir -p $(INSTALL_PATH)/tools/sbin
-	@rsync -a $(if $(PERMISSIVE),--ignore-missing-args) $(TRUNNER_BPFTOOL) $(INSTALL_PATH)/tools/sbin/
-	@rsync -a $(if $(PERMISSIVE),--ignore-missing-args) $(OUTPUT)/*.BTF $(INSTALL_PATH)/
+	@rsync -a --no-owner --no-group $(if $(PERMISSIVE),--ignore-missing-args) $(TRUNNER_BPFTOOL) $(INSTALL_PATH)/tools/sbin/
+	@rsync -a --no-owner --no-group $(if $(PERMISSIVE),--ignore-missing-args) $(OUTPUT)/*.BTF $(INSTALL_PATH)/
 	@for DIR in $(TEST_INST_SUBDIRS); do				  \
 		mkdir -p $(INSTALL_PATH)/$$DIR;				  \
-		rsync -a $(if $(PERMISSIVE),--ignore-missing-args)	  \
+		rsync -a --no-owner --no-group $(if $(PERMISSIVE),--ignore-missing-args)	  \
 			$(OUTPUT)/$$DIR/*.bpf.o $(OUTPUT)/$$DIR/*.BTF \
 			$(INSTALL_PATH)/$$DIR;				  \
 	done
diff --git a/tools/testing/selftests/futex/Makefile b/tools/testing/selftests/futex/Makefile
index 78ab2cd111f6..c59f40b837e8 100644
--- a/tools/testing/selftests/futex/Makefile
+++ b/tools/testing/selftests/futex/Makefile
@@ -11,7 +11,7 @@ all:
 		mkdir $$BUILD_TARGET  -p;	\
 		$(MAKE) OUTPUT=$$BUILD_TARGET -C $$DIR $@;\
 		if [ -e $$DIR/$(TEST_PROGS) ]; then \
-			rsync -a $$DIR/$(TEST_PROGS) $$BUILD_TARGET/; \
+			rsync -a --no-owner --no-group $$DIR/$(TEST_PROGS) $$BUILD_TARGET/; \
 		fi \
 	done
 
diff --git a/tools/testing/selftests/lib.mk b/tools/testing/selftests/lib.mk
index 506cb26510e4..49c8d3ef0331 100644
--- a/tools/testing/selftests/lib.mk
+++ b/tools/testing/selftests/lib.mk
@@ -123,14 +123,14 @@ define INSTALL_INCLUDES
 			fi; \
 			relative_files="$$relative_files $$relative_dir/$$entry_name"; \
 		done; \
-		cd $(SRC_PATH) && rsync -aR $$relative_files $(OBJ_PATH)/ \
+		cd $(SRC_PATH) && rsync -aR --no-owner --no-group $$relative_files $(OBJ_PATH)/ \
 	)
 endef
 
 run_tests: all
 ifdef building_out_of_srctree
 	@if [ "X$(TEST_PROGS)$(TEST_PROGS_EXTENDED)$(TEST_FILES)$(TEST_GEN_MODS_DIR)" != "X" ]; then \
-		rsync -aq --copy-unsafe-links $(TEST_PROGS) $(TEST_PROGS_EXTENDED) $(TEST_FILES) $(TEST_GEN_MODS_DIR) $(OUTPUT); \
+		rsync -aq --no-owner --no-group --copy-unsafe-links $(TEST_PROGS) $(TEST_PROGS_EXTENDED) $(TEST_FILES) $(TEST_GEN_MODS_DIR) $(OUTPUT); \
 	fi
 	@$(INSTALL_INCLUDES)
 	@if [ "X$(TEST_PROGS)" != "X" ]; then \
@@ -151,12 +151,12 @@ clean_mods_dir:
 
 define INSTALL_SINGLE_RULE
 	$(if $(INSTALL_LIST),@mkdir -p $(INSTALL_PATH))
-	$(if $(INSTALL_LIST),rsync -a --copy-unsafe-links $(INSTALL_LIST) $(INSTALL_PATH)/)
+	$(if $(INSTALL_LIST),rsync -a --no-owner --no-group --copy-unsafe-links $(INSTALL_LIST) $(INSTALL_PATH)/)
 endef
 
 define INSTALL_MODS_RULE
 	$(if $(INSTALL_LIST),@mkdir -p $(INSTALL_PATH)/$(INSTALL_LIST))
-	$(if $(wildcard $(INSTALL_LIST)/*.ko),rsync -a --copy-unsafe-links $(INSTALL_LIST)/*.ko $(INSTALL_PATH)/$(INSTALL_LIST))
+	$(if $(wildcard $(INSTALL_LIST)/*.ko),rsync -a --no-owner --no-group --copy-unsafe-links $(INSTALL_LIST)/*.ko $(INSTALL_PATH)/$(INSTALL_LIST))
 endef
 
 define INSTALL_RULE
diff --git a/tools/testing/selftests/sparc64/Makefile b/tools/testing/selftests/sparc64/Makefile
index 88f7be76f962..001b68e6354b 100644
--- a/tools/testing/selftests/sparc64/Makefile
+++ b/tools/testing/selftests/sparc64/Makefile
@@ -25,7 +25,7 @@ all:
 		#SUBDIR test prog name should be in the form: SUBDIR_test.sh \
 		TEST=$$DIR"_test.sh"; \
 		if [ -e $$DIR/$$TEST ]; then \
-			rsync -a $$DIR/$$TEST $$BUILD_TARGET/; \
+			rsync -a --no-owner --no-group $$DIR/$$TEST $$BUILD_TARGET/; \
 		fi \
 	done
 

---
base-commit: db76e4b3b62c3466ba829ce49da26324be6ae1f2
change-id: 20260715-kselftest-rsync-right-a57bf0e85190

Best regards,
--  
Florian Schmaus <flo@geekplace.eu>

