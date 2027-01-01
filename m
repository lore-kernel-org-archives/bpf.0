Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798843224;
	b=vuOJqniU1Eu2asg1Sjn1Na0dO82zJVtMoyKvRkEc7XFvByU4yd33YID7g2QXtNoXWvFl
	 rtZNr9LlLIVIHkMPod5FIHRWFlj72WpFx9gTnNFTONSQbh19QutXb0UvbMfOoR2/eD3Z4
	 Sm4sruYQ6ceu4x8yIiMmXmLdAuFqdmFOpi4Y/Jvbkr7BLyrInJCIgdf7Q3iO/08Sh8R/N
	 +VZ4XbGLpkeQ56pk56R2mGEOAC39aGKQ+uuUyeBivJawbV4fwtzQYhFLXG6eBlH2nYQK4
	 2Ll3pG6+F3oKd2tLTIxSadTflbB4uKbbM229Xu+7zu21lU14eGCyRMLJoXcZLqEoI2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798843224;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wX7hfD3SqR/p6DmfdDrd5gpM7jkGiZoSwxrknQPT8G4=;
	b=V0/JdHSX4u37YallpXHrwxpUu5A71yzlshrWVmwusRDoNjcNEWDnYOZEjI0CorYFDdtE
	 FPapsZiFV+c2RhOC2EIBAwU+/+BLwfgPqqBmSGg8fCUEdOGmYil95nv/nBfQ1t6ce46CG
	 zFz6tPnOZlkpiMzLEPAVg4xXfVd0VDGUe9ivqydHm9kwRXxBNUfJRVqVBzM3uGiGgfJ0C
	 Pu//LpDsNKyFjXLxTlGqLEIs+qLplChWeAYwIzb50zpthELY5RdTRK9hqVGKqFiQ0BLDZ
	 BqB270lrqoLREGDkSwSDybJCNJFIYwHt0xNdR4NFALPfjJrbabZ8O+Qd4CxCsOaj+Hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bg4Smffc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFA02606A31F;
	Fri,  1 Jan 2027 22:40:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bg4Smffc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 53FE41F000C4;
	Fri,  1 Jan 2027 22:40:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798843224;
	bh=wX7hfD3SqR/p6DmfdDrd5gpM7jkGiZoSwxrknQPT8G4=;
	h=From:To:Cc:Subject:Date;
	b=bg4SmffcgomhwOz6YyFzQX7PeiTVSiRVHMv+XkVVYcUnQAyAbuXVzo1DsFo5NLnt1
	 S88kNMe4xMsKIdxjln1W+FnOJ8TW/lZhsKp3XBaM6wPqZ7TknxJo3KtrGeBxKc/YCB
	 SmqhZ26CL5/PymXa/4LVn8Gx8K4VR/mlaWue6oPyTX3psMz+apcc95tnczIv9tNLng
	 lbbUQfk1KD3ccit1/nGP8YmUzaAisfV3Os9TiVuUgqJzOHfcyyQvsJ/1Ba6EgyFRLs
	 WbXRjdyZDTFlJOg0Fvk9+gvnsnEjmGQmWvtFJINkh2zBOxwRl3df5BeVNYNlXFQyQI
	 6yzZI9M+vFyBg==
From: Sasha Levin <sashal@kernel.org>
To: Nathan Chancellor <nathan@kernel.org>,
	Nicolas Schier <nsc@kernel.org>
Cc: =?UTF-8?q?Thomas=20Wei=C3=9Fschuh?= <linux@weissschuh.net>,
	Petr Pavlu <petr.pavlu@suse.com>,
	Andrii Nakryiko <andrii@kernel.org>,
	Alexei Starovoitov <ast@kernel.org>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Lorenzo Stoakes <ljs@kernel.org>,
	linux-kbuild@vger.kernel.org,
	bpf@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Sasha Levin <sashal@kernel.org>,
	stable@vger.kernel.org
Subject: [PATCH v3 1/3] kbuild: Regenerate module BTF when the link command changes
Date: Fri,  1 Jan 2027 17:40:20 -0500
Message-ID: <20270101224022.804008-1-sashal@kernel.org>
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

A module is relinked when one of its prerequisites is newer or when the
link command has changed. BTF generation follows the link, but it only
looks for newer prerequisites. A relink that happens just because the
command changed leaves the module without its .BTF section:

  $ make V=2 modules
  $ make V=2 modules LDFLAGS_MODULE=--no-warn-rwx-segments
    LD [M]  lib/tests/lineinfo_kunit_test.ko - due to command line change

An external module loses .BTF and .BTF.base in the same way, also when
a configuration option changes nothing but the link command. The build
does not report this, and the module then loads without its BTF.

Run both steps from one rule with if_changed_rule, so that the BTF is
generated whenever the module is linked. An unchanged rebuild still runs
neither step, and a newer vmlinux still regenerates the BTF of in-tree
modules.

Fixes: 5f9ae91f7c0d ("kbuild: Build kernel module BTFs if BTF is enabled and pahole supports it")
Cc: stable@vger.kernel.org
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
v3: Run the link and the BTF step from rule_ld_ko_o through if_changed_rule
    instead of calling if-changed-cond in the recipe, as the Sashiko review
    of v1 and v2 suggested.
v2: no change
    https://lore.kernel.org/all/20261231143605.2207987-1-sashal@kernel.org/
v1: https://lore.kernel.org/all/20261227010906.3143020-1-sashal@kernel.org/

 scripts/Makefile.modfinal | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/scripts/Makefile.modfinal b/scripts/Makefile.modfinal
index 458b56620ce70..1cea573700b31 100644
--- a/scripts/Makefile.modfinal
+++ b/scripts/Makefile.modfinal
@@ -66,6 +66,7 @@ quiet_cmd_ld_ko_o = LD [M]  $@
 		$(KBUILD_LDFLAGS_MODULE) $(LDFLAGS_MODULE)		\
 		-T $(objtree)/scripts/module.lds -o $@ $(filter %.o, $^)
 
+ifdef CONFIG_DEBUG_INFO_BTF_MODULES
 quiet_cmd_btf_ko = BTF [M] $@
       cmd_btf_ko = 							\
 	if [ ! -f $(objtree)/vmlinux ]; then				\
@@ -73,6 +74,7 @@ quiet_cmd_btf_ko = BTF [M] $@
 	else	\
 		$(CONFIG_SHELL) $(srctree)/scripts/gen-btf.sh --btf_base $(objtree)/vmlinux $@; \
 	fi;
+endif
 
 # Fold the table generation into the link command rather than running it as a
 # separate $(newer-prereqs) step: if_changed also relinks when only the command
@@ -116,12 +118,15 @@ lineinfo_ldflags_last = $(filter --be8 --build-id --build-id=%,		\
 	rm -f $@.lineinfo_pre $@.lineinfo.o
 endif
 
+# A module that is linked again has lost its BTF
+define rule_ld_ko_o
+	$(call cmd_and_savecmd,ld_ko_o)
+	$(call cmd,btf_ko)
+endef
+
 # Re-generate module BTFs if either module's .ko or vmlinux changed
 %.ko: %.o %.mod.o .module-common.o $(objtree)/scripts/module.lds $(and $(CONFIG_DEBUG_INFO_BTF_MODULES),$(KBUILD_BUILTIN),$(objtree)/vmlinux) $(and $(CONFIG_KALLSYMS_LINEINFO_MODULES),$(objtree)/scripts/gen_lineinfo $(srctree)/scripts/gen-mod-lineinfo.sh) FORCE
-	+$(call if_changed,ld_ko_o)
-ifdef CONFIG_DEBUG_INFO_BTF_MODULES
-	+$(if $(newer-prereqs),$(call cmd,btf_ko))
-endif
+	+$(call if_changed_rule,ld_ko_o)
 	+$(call cmd,check_tracepoint)
 
 ifdef modfinal-first

base-commit: 4282ca8931bb8199f569bb2bb46752b22b6b31f4
-- 
2.53.0

