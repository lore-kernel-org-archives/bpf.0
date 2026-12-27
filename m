Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798333748;
	b=eK2NCV8rqak5zzoQeH2MrgbzHYOflbcAGonvjLKTGeBg4IqSRCo1ZRGH5glyQmvIXWkQ
	 jTjA1MwFAfNTIaKcsXuQ+sMakphtmvJa5a1I/gYkZ5QFw/QHXIG3U//DhJs2rtFhTk+mV
	 SXF1R6WUoQ+bhyGgFu2G6T46w9tGs2FQcUZgqsN4SO82H4B5cMWH+ffhNzgXRsQQfcEi/
	 NQSPRknMPYB49j0WnmcDA8UYotdOA3z9Z21pVsskq/bj2+50bQrrJM4CGIY3BxOvU0+fn
	 Tal1Mitb7o7A3OR6rVDo8bM0QA2gikcOsmFMzvG3mQyRE9s8mRXfJak6rN/A7m0zheA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798333748;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=c1VQz3YsG5t79ESo0y5MBCiW1ctjn3kqTEkdbs4xRFc=;
	b=RRW0Wnbe/XauZc/E9GdUtoAjTVKutA3+rJuMOPeRK0HGs7NX4YSRDkS+DnEUd1Bf19XU
	 g2ZPQpAtMK4c0Q4fZad3yXwQmYEUpr8CWtr1DXgXHjkg151J/LdQ4fTAigm4VmLQhPQIi
	 rrtkYvTSyZUCZFMdoHZ25Wi857m7IkdpVeTPJrOOdJbpMNmbSx9sXtB7WUg2Udo5hDQBV
	 TMXsGMQcrMa9T1P2RrWofw7FnLSNM9Bfp+A9vZnikoibCERAlit4EiHYATS7G3EHtXmi2
	 QHuvl/b5oC26jEMnB3R10Dm002j7XLx07mA0DwdHz2gOeCeAs6AL7oWQoFYCskSbwxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QllLYqa3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8361606A31F;
	Sun, 27 Dec 2026 01:09:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QllLYqa3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 699791F000D9;
	Sun, 27 Dec 2026 01:09:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798333748;
	bh=c1VQz3YsG5t79ESo0y5MBCiW1ctjn3kqTEkdbs4xRFc=;
	h=From:To:Cc:Subject:Date;
	b=QllLYqa3hAhictDZ9gkeOMgzorIzLueTHzyrab+UtWI3Uly8YH++SXO/JeyGKfOQD
	 mWMeK9Df0lwvwxqLJNvvau41zmfcMLH7zkUIoGcdAkjG5AWds3SwGBkX+x79qrvtWf
	 Z1KIPcxbxLrmFghyXLbePkE55bRo8qBsOgenlmRwsssk3XAJdE48hTs0y1pZ9K5/zU
	 BT9NRuJwGeS12GWV9k2YkdLlh6Rug5MhRuVBv0KFdhesG3Te8vSwRdSoFdJf2dsGV2
	 txvhjTe23JCRqI3adXrAecUv6G5m37Mrvj9TEgO89sLY9F/ad0N8/kby13VpeTrwqL
	 ZveXNJrwu55bw==
From: Sasha Levin <sashal@kernel.org>
To: Nathan Chancellor <nathan@kernel.org>,
	Nicolas Schier <nsc@kernel.org>
Cc: Andrii Nakryiko <andrii@kernel.org>,
	Alexei Starovoitov <ast@kernel.org>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Petr Pavlu <petr.pavlu@suse.com>,
	Lorenzo Stoakes <ljs@kernel.org>,
	linux-kbuild@vger.kernel.org,
	bpf@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Sasha Levin <sashal@kernel.org>,
	stable@vger.kernel.org
Subject: [PATCH] kbuild: Regenerate module BTF when the link command changes
Date: Sat, 26 Dec 2026 20:09:06 -0500
Message-ID: <20261227010906.3143020-1-sashal@kernel.org>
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

Use the condition of if_changed for the BTF step as well. An unchanged
rebuild still runs neither step, and a newer vmlinux still regenerates
the BTF of in-tree modules.

Fixes: 5f9ae91f7c0d ("kbuild: Build kernel module BTFs if BTF is enabled and pahole supports it")
Cc: stable@vger.kernel.org
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 scripts/Makefile.modfinal | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/scripts/Makefile.modfinal b/scripts/Makefile.modfinal
index 458b56620ce70..e1692fe94c175 100644
--- a/scripts/Makefile.modfinal
+++ b/scripts/Makefile.modfinal
@@ -120,7 +120,7 @@ endif
 %.ko: %.o %.mod.o .module-common.o $(objtree)/scripts/module.lds $(and $(CONFIG_DEBUG_INFO_BTF_MODULES),$(KBUILD_BUILTIN),$(objtree)/vmlinux) $(and $(CONFIG_KALLSYMS_LINEINFO_MODULES),$(objtree)/scripts/gen_lineinfo $(srctree)/scripts/gen-mod-lineinfo.sh) FORCE
 	+$(call if_changed,ld_ko_o)
 ifdef CONFIG_DEBUG_INFO_BTF_MODULES
-	+$(if $(newer-prereqs),$(call cmd,btf_ko))
+	+$(if $(call if-changed-cond,ld_ko_o),$(call cmd,btf_ko))
 endif
 	+$(call cmd,check_tracepoint)
 
-- 
2.53.0

