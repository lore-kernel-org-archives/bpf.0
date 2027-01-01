Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798843226;
	b=5q3nzmgrC3dwC4eh9yR1O1ERgnL9FxMDQPPEYiPcjQxdTZcE3L2Ff682p9MwUXJAwGI3
	 OizJeBS9IJb7YDRZfpgaaLw5Uo/OUqZJNvLobdjHcaCyXiqTsLG+pI1iJezKxY4sawQNL
	 XZT4lKZ4BL6Rr4HyIKYwtWn/3vuf4RSgACIkxYMIrFmYcmwqxWE3llOvKkfOsMz3KkFHG
	 MhYDVk7hQ3EMrcxxJAiqheLV2EtFnrTh16hr1iVBBK8bzkMqaNquHsFPr/v2PEoaGlKTt
	 TxuWh6l4P8YYlxrDPlam8LWdSUb2/xDvWn/HjnahN0qbJcR9vAjkHlzVc8h9RfXZMTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798843226;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=nCE4w8UGxZ4jiRKYtlO3Dkn+OQZgYvCWPsKWlR9Uj/k=;
	b=qTNefWKeNywGb/CzDwL1CiUtFqCtxXuk0gWbWNQcZVjJyVpsh/IHV9K2MFGON9wiVqVh
	 ZJ7I6kvRdQg/Mt7UDp95QrABhFHW+E4zLqpRdk3ucooTMieO80xpYFuzEikElOsMfZpf4
	 p7hAb6XTvugLpFItU0wl+OnL1T1qPshCGCxQmqse3zrRURkdA1AGNcLUjd6514IU+ONXW
	 XcjwDu70kNdU1Mn/mYUUYL9LH7clBX+xKsOfAc9HKhrKGHPazeIGlVXZ59PfTg1HPlx7i
	 g0YNKeuxCPaXnK0hvbViu8WX34Njul0NdHdiL2VeCHg833tVk3RgnSHbBmxEAqH8LRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Akuloejs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B258606A686;
	Fri,  1 Jan 2027 22:40:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Akuloejs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DB9451F000D0;
	Fri,  1 Jan 2027 22:40:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798843226;
	bh=nCE4w8UGxZ4jiRKYtlO3Dkn+OQZgYvCWPsKWlR9Uj/k=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=AkuloejsUBmX4aPyHQv7bX/igXyFg/VsYR+dNl5W7dSJUFvx4srdKfPZIKkv+9QXk
	 GoiuX77voXJw0pbsGYEzYvUVVUPnfsQJkBlY2WYlymFj2+BDrz40zti8FeOaWSBTDy
	 /YtDjwLQ7BwygA3Oa96qJY2Z8p7B6eyrr509ezxmPctilG6F9EF2HnpPPS2on/ATxT
	 2Jin1muUjSEn4971Z4qy3QwOumY9X2pokBuKqSsKPlX6wn9GliNErqI+hz1viUg5Pg
	 au53cs0tQ3MNm4FgsWUhvJ4e4wC7Q6/IIfWqcbPTrvWuSjoze0CoNyLxCDhY3MdmWe
	 ZkcDyp94WFsXg==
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
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH v3 2/3] kbuild: Collect the optional prerequisites of a module in a variable
Date: Fri,  1 Jan 2027 17:40:21 -0500
Message-ID: <20270101224022.804008-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20270101224022.804008-1-sashal@kernel.org>
References: <20270101224022.804008-1-sashal@kernel.org>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The rule that links a module names all of its prerequisites on one line,
and wraps those that depend on the configuration in $(and ...). Collect
these in ko-deps instead, each next to the command that needs it.

No functional change.

Suggested-by: Thomas Weißschuh <linux@weissschuh.net>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
New in v3.

 scripts/Makefile.modfinal | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/scripts/Makefile.modfinal b/scripts/Makefile.modfinal
index 1cea573700b31..c57e7e1a8c751 100644
--- a/scripts/Makefile.modfinal
+++ b/scripts/Makefile.modfinal
@@ -66,6 +66,8 @@ quiet_cmd_ld_ko_o = LD [M]  $@
 		$(KBUILD_LDFLAGS_MODULE) $(LDFLAGS_MODULE)		\
 		-T $(objtree)/scripts/module.lds -o $@ $(filter %.o, $^)
 
+ko-deps :=
+
 ifdef CONFIG_DEBUG_INFO_BTF_MODULES
 quiet_cmd_btf_ko = BTF [M] $@
       cmd_btf_ko = 							\
@@ -74,6 +76,9 @@ quiet_cmd_btf_ko = BTF [M] $@
 	else	\
 		$(CONFIG_SHELL) $(srctree)/scripts/gen-btf.sh --btf_base $(objtree)/vmlinux $@; \
 	fi;
+
+# Re-generate module BTFs if either module's .ko or vmlinux changed
+ko-deps += $(if $(KBUILD_BUILTIN),$(objtree)/vmlinux)
 endif
 
 # Fold the table generation into the link command rather than running it as a
@@ -116,6 +121,8 @@ lineinfo_ldflags_last = $(filter --be8 --build-id --build-id=%,		\
 		$$(test -f $@.lineinfo.o && echo $@.lineinfo.o)		\
 		$@.lineinfo_pre;					\
 	rm -f $@.lineinfo_pre $@.lineinfo.o
+
+ko-deps += $(objtree)/scripts/gen_lineinfo $(srctree)/scripts/gen-mod-lineinfo.sh
 endif
 
 # A module that is linked again has lost its BTF
@@ -124,8 +131,7 @@ define rule_ld_ko_o
 	$(call cmd,btf_ko)
 endef
 
-# Re-generate module BTFs if either module's .ko or vmlinux changed
-%.ko: %.o %.mod.o .module-common.o $(objtree)/scripts/module.lds $(and $(CONFIG_DEBUG_INFO_BTF_MODULES),$(KBUILD_BUILTIN),$(objtree)/vmlinux) $(and $(CONFIG_KALLSYMS_LINEINFO_MODULES),$(objtree)/scripts/gen_lineinfo $(srctree)/scripts/gen-mod-lineinfo.sh) FORCE
+%.ko: %.o %.mod.o .module-common.o $(objtree)/scripts/module.lds $(ko-deps) FORCE
 	+$(call if_changed_rule,ld_ko_o)
 	+$(call cmd,check_tracepoint)
 
-- 
2.53.0

